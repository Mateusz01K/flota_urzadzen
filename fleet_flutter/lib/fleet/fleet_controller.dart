import 'package:fleet_client/fleet_client.dart';
import 'package:flutter/foundation.dart';

import '../api.dart';
import '../util/live_subscription.dart';

/// Fleet state in the app: the device list, updated live.
///
/// Loads the whole list at start, then listens to the `fleet.watch()` stream
/// and replaces single devices when a change arrives.
class FleetController extends ChangeNotifier {
  final Map<int, Device> _devices = {};
  late final LiveSubscription<Device> _live = LiveSubscription(
    open: client.fleet.watch,
    onData: _onDevice,
    onReconnect: load,
    onLiveChanged: (live) {
      isLive = live;
      _notify();
    },
  );

  bool isLoading = true;
  bool isLive = false;
  String? error;
  bool _disposed = false;

  List<Device> get devices => _devices.values.toList()
    ..sort((a, b) => a.serialNumber.compareTo(b.serialNumber));

  Device? byId(int id) => _devices[id];

  int countWhere(DeviceStatus status) =>
      _devices.values.where((d) => d.status == status).length;

  Future<void> start() async {
    await load();
    _live.start();
  }

  /// Loads the whole fleet. Returns `true` on success.
  Future<bool> load() async {
    try {
      final list = await client.fleet.devices();
      _devices
        ..clear()
        ..addEntries(list.map((d) => MapEntry(d.id!, d)));
      error = null;
    } catch (e) {
      error = errorMessage(e);
    }
    isLoading = false;
    _notify();
    return error == null;
  }

  void _onDevice(Device device) {
    _devices[device.id!] = device;
    _notify();
  }

  /// Inserts a device right after registration, without waiting for the stream.
  void upsert(Device device) => _onDevice(device);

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
