import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Saves an alert, unless the device already has an open alert with the same code.
/// This way a reading every few seconds does not flood the technician with duplicates.
///
/// When the open alert has a lower severity (e.g. the temperature keeps rising
/// and a warning becomes critical), its severity and message are raised.
///
/// Returns the new or raised alert, or `null` when nothing changed.
Future<DeviceAlert?> openAlertIfNew(
  Session session, {
  required int deviceId,
  required String code,
  required AlertSeverity severity,
  required String message,
  required DateTime now,
  Transaction? transaction,
}) async {
  final existing = await DeviceAlert.db.findFirstRow(
    session,
    where: (t) =>
        t.deviceId.equals(deviceId) &
        t.code.equals(code) &
        t.acknowledgedAt.equals(null),
    transaction: transaction,
  );
  if (existing != null) {
    if (severity.index <= existing.severity.index) return null;
    existing
      ..severity = severity
      ..message = message;
    return DeviceAlert.db.updateRow(
      session,
      existing,
      columns: (t) => [t.severity, t.message],
      transaction: transaction,
    );
  }

  return DeviceAlert.db.insertRow(
    session,
    DeviceAlert(
      deviceId: deviceId,
      code: code,
      severity: severity,
      message: message,
      createdAt: now,
    ),
    transaction: transaction,
  );
}
