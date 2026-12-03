import '../generated/protocol.dart';

/// Below this stock level the device needs a refill.
const lowStockPercent = 20;

/// How many degrees out of range before an alert becomes critical.
const criticalTemperatureMargin = 2.0;

/// Alert raised by one reading (not saved to the database yet).
class RuleAlert {
  const RuleAlert(this.code, this.severity, this.message);

  final String code;
  final AlertSeverity severity;
  final String message;

  @override
  String toString() => '$code ($severity): $message';
}

class RuleResult {
  const RuleResult(this.status, this.alerts);

  final DeviceStatus status;
  final List<RuleAlert> alerts;
}

/// Evaluates a device reading: computes its status and the list of alerts.
///
/// A pure function without the database, so the rules are easy to test
/// (test/unit/telemetry_rules_test.dart).
RuleResult evaluateReading({
  required double temperature,
  required int stockPercent,
  required bool doorOpen,
  String? errorCode,
  required double minTemperature,
  required double maxTemperature,
}) {
  final alerts = <RuleAlert>[];

  if (errorCode != null && errorCode.isNotEmpty) {
    alerts.add(RuleAlert(
      'DEVICE_ERROR',
      AlertSeverity.critical,
      'Urządzenie zgłosiło błąd $errorCode',
    ));
  }

  if (temperature > maxTemperature) {
    final critical = temperature - maxTemperature >= criticalTemperatureMargin;
    alerts.add(RuleAlert(
      'TEMP_HIGH',
      critical ? AlertSeverity.critical : AlertSeverity.warning,
      'Za wysoka temperatura: ${_t(temperature)} °C (maks. ${_t(maxTemperature)} °C)',
    ));
  } else if (temperature < minTemperature) {
    final critical = minTemperature - temperature >= criticalTemperatureMargin;
    alerts.add(RuleAlert(
      'TEMP_LOW',
      critical ? AlertSeverity.critical : AlertSeverity.warning,
      'Za niska temperatura: ${_t(temperature)} °C (min. ${_t(minTemperature)} °C)',
    ));
  }

  if (stockPercent <= 0) {
    alerts.add(const RuleAlert(
      'STOCK_EMPTY',
      AlertSeverity.critical,
      'Brak towaru w urządzeniu',
    ));
  } else if (stockPercent < lowStockPercent) {
    alerts.add(RuleAlert(
      'STOCK_LOW',
      AlertSeverity.warning,
      'Mało towaru: $stockPercent%',
    ));
  }

  if (doorOpen) {
    alerts.add(const RuleAlert(
      'DOOR_OPEN',
      AlertSeverity.info,
      'Drzwi serwisowe są otwarte',
    ));
  }

  return RuleResult(_statusFor(alerts), alerts);
}

DeviceStatus _statusFor(List<RuleAlert> alerts) {
  if (alerts.any((a) => a.severity == AlertSeverity.critical)) {
    return DeviceStatus.error;
  }
  if (alerts.any((a) => a.severity == AlertSeverity.warning)) {
    return DeviceStatus.warning;
  }
  return DeviceStatus.online;
}

/// Number with a decimal comma, as in the panel: 8,3.
String _t(double value) => value.toStringAsFixed(1).replaceAll('.', ',');
