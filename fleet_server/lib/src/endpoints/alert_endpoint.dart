import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../telemetry/channels.dart';

/// Device alerts. In the app: `client.alert`.
class AlertEndpoint extends Endpoint {
  /// All unacknowledged fleet alerts, newest first.
  /// Loaded with the device (JOIN through `include`) to show its name.
  Future<List<DeviceAlert>> listOpen(Session session) {
    return DeviceAlert.db.find(
      session,
      where: (t) => t.acknowledgedAt.equals(null),
      orderBy: (t) => t.createdAt.desc(),
      include: DeviceAlert.include(device: Device.include()),
    );
  }

  /// Latest alerts of one device (open and acknowledged).
  Future<List<DeviceAlert>> forDevice(Session session, int deviceId) {
    return DeviceAlert.db.find(
      session,
      where: (t) => t.deviceId.equals(deviceId),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  /// A technician confirms they handled the alert.
  Future<DeviceAlert> acknowledge(Session session, int alertId) async {
    final alert = await DeviceAlert.db.findById(
      session,
      alertId,
      include: DeviceAlert.include(device: Device.include()),
    );
    if (alert == null) {
      throw FleetException(message: 'Nie ma alertu o id $alertId');
    }
    if (alert.acknowledgedAt != null) return alert;

    alert.acknowledgedAt = DateTime.now().toUtc();
    await DeviceAlert.db.updateRow(
      session,
      alert,
      columns: (t) => [t.acknowledgedAt],
    );

    // Other open panels should remove this alert from their list too.
    await session.messages.postMessage(alertsChannel, alert);
    return alert;
  }

  /// New and acknowledged alerts, live.
  Stream<DeviceAlert> watch(Session session) async* {
    yield* session.messages.createStream<DeviceAlert>(alertsChannel);
  }
}
