import 'package:fleet_client/fleet_client.dart';
import 'package:flutter/foundation.dart';

import '../api.dart';
import '../util/live_subscription.dart';

/// Open (unacknowledged) alerts of the whole fleet, updated live.
class AlertsController extends ChangeNotifier {
  final Map<int, DeviceAlert> _open = {};
  late final LiveSubscription<DeviceAlert> _live = LiveSubscription(
    open: client.alert.watch,
    onData: _onAlert,
    onReconnect: load,
    onLiveChanged: (_) {},
  );

  String? error;
  bool _disposed = false;

  /// Changes on every new or acknowledged alert.
  /// The device screen uses it to reload its alert history.
  int revision = 0;

  List<DeviceAlert> get open => _open.values.toList()
    ..sort((a, b) {
      final bySeverity = b.severity.index.compareTo(a.severity.index);
      return bySeverity != 0 ? bySeverity : b.createdAt.compareTo(a.createdAt);
    });

  int get openCount => _open.length;

  int openCountFor(int deviceId) =>
      _open.values.where((a) => a.deviceId == deviceId).length;

  Future<void> start() async {
    await load();
    _live.start();
  }

  /// Loads the open alerts. Returns `true` on success.
  Future<bool> load() async {
    try {
      final list = await client.alert.listOpen();
      _open
        ..clear()
        ..addEntries(list.map((a) => MapEntry(a.id!, a)));
      error = null;
    } catch (e) {
      error = errorMessage(e);
    }
    revision++;
    _notify();
    return error == null;
  }

  void _onAlert(DeviceAlert alert) {
    if (alert.acknowledgedAt == null) {
      _open[alert.id!] = alert;
    } else {
      _open.remove(alert.id);
    }
    revision++;
    _notify();
  }

  /// Acknowledges an alert. Returns an error message, or null on success.
  Future<String?> acknowledge(DeviceAlert alert) async {
    try {
      _onAlert(await client.alert.acknowledge(alert.id!));
      return null;
    } catch (e) {
      return errorMessage(e);
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _live.close();
    super.dispose();
  }
}
