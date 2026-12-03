/// A reading sent by a device to `POST /api/telemetry`.
///
/// Example:
/// ```json
/// {
///   "serialNumber": "AUT-001",
///   "apiKey": "demo-key-AUT-001",
///   "temperature": 4.6,
///   "stockPercent": 72,
///   "doorOpen": false,
///   "errorCode": null
/// }
/// ```
class TelemetryPayload {
  const TelemetryPayload({
    required this.serialNumber,
    required this.apiKey,
    required this.temperature,
    required this.stockPercent,
    required this.doorOpen,
    this.errorCode,
  });

  final String serialNumber;
  final String apiKey;
  final double temperature;
  final int stockPercent;
  final bool doorOpen;
  final String? errorCode;

  /// Validates the JSON from a device. On error it throws a [FormatException]
  /// whose message goes into the 400 response.
  static TelemetryPayload parse(Object? json) {
    if (json is! Map<String, dynamic>) {
      throw const FormatException('Oczekiwano obiektu JSON');
    }

    final serial = json['serialNumber'];
    if (serial is! String || serial.trim().isEmpty) {
      throw const FormatException('Brak pola serialNumber');
    }

    final apiKey = json['apiKey'];
    if (apiKey is! String || apiKey.isEmpty) {
      throw const FormatException('Brak pola apiKey');
    }

    final temperature = json['temperature'];
    if (temperature is! num || temperature < -40 || temperature > 80) {
      throw const FormatException('temperature must be a number from -40 to 80');
    }

    final stock = json['stockPercent'];
    if (stock is! num || stock < 0 || stock > 100) {
      throw const FormatException('stockPercent must be a number from 0 to 100');
    }

    final doorOpen = json['doorOpen'] ?? false;
    if (doorOpen is! bool) {
      throw const FormatException('doorOpen must be true or false');
    }

    final errorCode = json['errorCode'];
    if (errorCode != null && errorCode is! String) {
      throw const FormatException('errorCode must be a string or null');
    }

    final trimmedError = (errorCode as String?)?.trim();

    return TelemetryPayload(
      serialNumber: serial.trim(),
      apiKey: apiKey,
      temperature: temperature.toDouble(),
      stockPercent: stock.round(),
      doorOpen: doorOpen,
      errorCode:
          (trimmedError == null || trimmedError.isEmpty) ? null : trimmedError,
    );
  }
}
