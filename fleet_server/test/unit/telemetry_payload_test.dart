import 'package:fleet_server/src/telemetry/telemetry_payload.dart';
import 'package:test/test.dart';

Map<String, dynamic> _valid() => {
      'serialNumber': 'AUT-001',
      'apiKey': 'demo-key-AUT-001',
      'temperature': 4.5,
      'stockPercent': 70,
      'doorOpen': false,
      'errorCode': null,
    };

void main() {
  test('valid JSON', () {
    final p = TelemetryPayload.parse(_valid());
    expect(p.serialNumber, 'AUT-001');
    expect(p.temperature, 4.5);
    expect(p.stockPercent, 70);
    expect(p.doorOpen, isFalse);
    expect(p.errorCode, isNull);
  });

  test('an integer temperature also passes', () {
    final p = TelemetryPayload.parse(_valid()..['temperature'] = 5);
    expect(p.temperature, 5.0);
  });

  test('missing doorOpen means a closed door', () {
    final p = TelemetryPayload.parse(_valid()..remove('doorOpen'));
    expect(p.doorOpen, isFalse);
  });

  test('empty errorCode becomes null', () {
    final p = TelemetryPayload.parse(_valid()..['errorCode'] = '  ');
    expect(p.errorCode, isNull);
  });

  test('rejects a non-object', () {
    expect(() => TelemetryPayload.parse([1, 2]), throwsFormatException);
  });

  test('rejects a missing serial number', () {
    expect(
      () => TelemetryPayload.parse(_valid()..remove('serialNumber')),
      throwsFormatException,
    );
  });

  test('rejects a temperature outside the sensor range', () {
    expect(
      () => TelemetryPayload.parse(_valid()..['temperature'] = 120),
      throwsFormatException,
    );
  });

  test('rejects stock above 100%', () {
    expect(
      () => TelemetryPayload.parse(_valid()..['stockPercent'] = 101),
      throwsFormatException,
    );
  });

  test('rejects text instead of a number', () {
    expect(
      () => TelemetryPayload.parse(_valid()..['temperature'] = '4.5'),
      throwsFormatException,
    );
  });
}
