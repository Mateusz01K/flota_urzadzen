import 'package:fleet_server/src/generated/protocol.dart';
import 'package:fleet_server/src/telemetry/telemetry_rules.dart';
import 'package:test/test.dart';

RuleResult _evaluate({
  double temperature = 5,
  int stockPercent = 80,
  bool doorOpen = false,
  String? errorCode,
}) =>
    evaluateReading(
      temperature: temperature,
      stockPercent: stockPercent,
      doorOpen: doorOpen,
      errorCode: errorCode,
      minTemperature: 2,
      maxTemperature: 8,
    );

List<String> _codes(RuleResult r) => [for (final a in r.alerts) a.code];

void main() {
  test('normal reading: online, no alerts', () {
    final result = _evaluate();
    expect(result.status, DeviceStatus.online);
    expect(result.alerts, isEmpty);
  });

  group('temperature', () {
    test('slightly too high is a warning', () {
      final result = _evaluate(temperature: 9);
      expect(result.status, DeviceStatus.warning);
      expect(_codes(result), ['TEMP_HIGH']);
      expect(result.alerts.single.severity, AlertSeverity.warning);
      expect(result.alerts.single.message, contains('9,0 °C'));
    });

    test('2 °C above the range is critical', () {
      final result = _evaluate(temperature: 10);
      expect(result.status, DeviceStatus.error);
      expect(result.alerts.single.severity, AlertSeverity.critical);
    });

    test('temperature too low', () {
      final result = _evaluate(temperature: 1.5);
      expect(_codes(result), ['TEMP_LOW']);
      expect(result.status, DeviceStatus.warning);
    });

    test('values on the range limits are fine', () {
      expect(_evaluate(temperature: 2).alerts, isEmpty);
      expect(_evaluate(temperature: 8).alerts, isEmpty);
    });
  });

  group('stock', () {
    test('below 20% is a warning', () {
      final result = _evaluate(stockPercent: 15);
      expect(_codes(result), ['STOCK_LOW']);
      expect(result.status, DeviceStatus.warning);
    });

    test('0% is out of stock and an error', () {
      final result = _evaluate(stockPercent: 0);
      expect(_codes(result), ['STOCK_EMPTY']);
      expect(result.status, DeviceStatus.error);
    });

    test('exactly 20% gives no alert', () {
      expect(_evaluate(stockPercent: 20).alerts, isEmpty);
    });
  });

  test('an open door is info, status stays online', () {
    final result = _evaluate(doorOpen: true);
    expect(_codes(result), ['DOOR_OPEN']);
    expect(result.status, DeviceStatus.online);
  });

  test('an error code from the device is critical', () {
    final result = _evaluate(errorCode: 'E12');
    expect(_codes(result), ['DEVICE_ERROR']);
    expect(result.status, DeviceStatus.error);
  });

  test('an empty error code is ignored', () {
    expect(_evaluate(errorCode: '').alerts, isEmpty);
  });

  test('several problems at once: status follows the worst one', () {
    final result = _evaluate(temperature: 9, stockPercent: 0, doorOpen: true);
    expect(_codes(result), ['TEMP_HIGH', 'STOCK_EMPTY', 'DOOR_OPEN']);
    expect(result.status, DeviceStatus.error);
  });
}
