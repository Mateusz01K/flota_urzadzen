import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'alerts_service.dart';
import 'channels.dart';

/// Marks devices that stopped sending readings as offline.
///
/// A device cannot report that it lost power or internet, so every [interval]
/// the server looks for devices that have been silent longer than [timeout].
class OfflineMonitor {
  OfflineMonitor(
    this.pod, {
    this.interval = const Duration(seconds: 15),
    this.timeout = const Duration(seconds: 60),
  });

  final Serverpod pod;
  final Duration interval;
  final Duration timeout;

  Timer? _timer;
  bool _checking = false;

  void start() {
    _timer ??= Timer.periodic(interval, (_) => _check());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _check() async {
    // The previous check is still running (e.g. a slow database), so skip this round.
    if (_checking) return;
    _checking = true;

    final session = await pod.createSession();
    try {
      final now = DateTime.now().toUtc();
      final cutoff = now.subtract(timeout);

      final silent = await Device.db.find(
        session,
        where: (t) =>
            (t.lastSeenAt < cutoff) & t.status.notEquals(DeviceStatus.offline),
      );

      for (final device in silent) {
        device.status = DeviceStatus.offline;
        final updated = await Device.db.updateRow(
          session,
          device,
          columns: (t) => [t.status],
        );

        final alert = await openAlertIfNew(
          session,
          deviceId: updated.id!,
          code: 'OFFLINE',
          severity: AlertSeverity.warning,
          message: 'Brak kontaktu z urządzeniem od ponad '
              '${timeout.inSeconds} s',
          now: now,
        );

        await session.messages.postMessage(fleetChannel, updated);
        if (alert != null) {
          alert.device = updated;
          await session.messages.postMessage(alertsChannel, alert);
        }
      }
    } catch (e, stackTrace) {
      session.log(
        'Offline device check failed',
        level: LogLevel.error,
        exception: e,
        stackTrace: stackTrace,
      );
    } finally {
      await session.close();
      _checking = false;
    }
  }
}
