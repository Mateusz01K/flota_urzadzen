import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'alerts_service.dart';
import 'api_keys.dart';
import 'channels.dart';
import 'telemetry_payload.dart';
import 'telemetry_rules.dart';

class IngestResult {
  const IngestResult(this.device, this.reading, this.newAlerts);

  final Device device;
  final TelemetryReading reading;
  final List<DeviceAlert> newAlerts;
}

/// Accepts a reading from a device.
///
/// One transaction: save the reading, update the device state
/// and create alerts. After the commit the changes go to the open panels
/// (Serverpod streams), so the panel never has to poll the server.
///
/// Returns `null` when the device does not exist or the key does not match.
Future<IngestResult?> ingestTelemetry(
  Session session,
  TelemetryPayload payload,
) async {
  final device = await Device.db.findFirstRow(
    session,
    where: (t) => t.serialNumber.equals(payload.serialNumber),
  );
  final keyHash = device?.apiKeyHash;
  if (device == null ||
      keyHash == null ||
      !apiKeyMatches(payload.apiKey, keyHash)) {
    return null;
  }
  final deviceId = device.id!;

  final now = DateTime.now().toUtc();
  final evaluation = evaluateReading(
    temperature: payload.temperature,
    stockPercent: payload.stockPercent,
    doorOpen: payload.doorOpen,
    errorCode: payload.errorCode,
    minTemperature: device.minTemperature,
    maxTemperature: device.maxTemperature,
  );

  final result = await session.db.transaction((transaction) async {
    final reading = await TelemetryReading.db.insertRow(
      session,
      TelemetryReading(
        deviceId: deviceId,
        recordedAt: now,
        temperature: payload.temperature,
        stockPercent: payload.stockPercent,
        doorOpen: payload.doorOpen,
        errorCode: payload.errorCode,
      ),
      transaction: transaction,
    );

    device
      ..status = evaluation.status
      ..lastSeenAt = now
      ..temperature = payload.temperature
      ..stockPercent = payload.stockPercent
      ..doorOpen = payload.doorOpen
      ..errorCode = payload.errorCode;
    final updated =
        await Device.db.updateRow(session, device, transaction: transaction);

    final newAlerts = <DeviceAlert>[];
    for (final alert in evaluation.alerts) {
      final saved = await openAlertIfNew(
        session,
        deviceId: deviceId,
        code: alert.code,
        severity: alert.severity,
        message: alert.message,
        now: now,
        transaction: transaction,
      );
      if (saved != null) newAlerts.add(saved);
    }

    return IngestResult(updated, reading, newAlerts);
  });

  await session.messages.postMessage(fleetChannel, result.device);
  await session.messages.postMessage(deviceChannel(deviceId), result.reading);
  for (final alert in result.newAlerts) {
    alert.device = result.device;
    await session.messages.postMessage(alertsChannel, alert);
  }

  return result;
}
