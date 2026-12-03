import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../telemetry/api_keys.dart';
import '../telemetry/channels.dart';

/// Device list, registration of new devices and threshold settings.
/// Available in the app as `client.fleet`.
class FleetEndpoint extends Endpoint {
  /// The whole fleet, sorted by serial number. Filtering and search happen
  /// in the panel, because it keeps a live list anyway.
  Future<List<Device>> devices(Session session) {
    return Device.db.find(session, orderBy: (t) => t.serialNumber);
  }

  Future<Device?> device(Session session, int deviceId) {
    return Device.db.findById(session, deviceId);
  }

  /// Registers a new device. The API key is returned only once;
  /// the database keeps only its hash.
  Future<DeviceCredentials> registerDevice(
    Session session,
    String serialNumber,
    String name,
    String location,
    double minTemperature,
    double maxTemperature,
  ) async {
    final serial = serialNumber.trim().toUpperCase();
    if (serial.isEmpty || name.trim().isEmpty) {
      throw FleetException(message: 'Numer seryjny i nazwa są wymagane');
    }
    _checkThresholds(minTemperature, maxTemperature);

    final taken = await Device.db.findFirstRow(
      session,
      where: (t) => t.serialNumber.equals(serial),
    );
    if (taken != null) {
      throw FleetException(message: 'Urządzenie $serial już istnieje');
    }

    final apiKey = generateApiKey();
    final device = await Device.db.insertRow(
      session,
      Device(
        serialNumber: serial,
        name: name.trim(),
        location: location.trim(),
        firmwareVersion: 'nieznana',
        status: DeviceStatus.offline,
        doorOpen: false,
        minTemperature: minTemperature,
        maxTemperature: maxTemperature,
        apiKeyHash: hashApiKey(apiKey),
      ),
    );

    await session.messages.postMessage(fleetChannel, device);
    return DeviceCredentials(device: device, apiKey: apiKey);
  }

  /// Changes the allowed temperature range. The new thresholds apply
  /// from the next reading.
  Future<Device> updateThresholds(
    Session session,
    int deviceId,
    double minTemperature,
    double maxTemperature,
  ) async {
    _checkThresholds(minTemperature, maxTemperature);

    final device = await Device.db.findById(session, deviceId);
    if (device == null) {
      throw FleetException(message: 'Nie ma urządzenia o id $deviceId');
    }

    device
      ..minTemperature = minTemperature
      ..maxTemperature = maxTemperature;
    final updated = await Device.db.updateRow(
      session,
      device,
      columns: (t) => [t.minTemperature, t.maxTemperature],
    );

    await session.messages.postMessage(fleetChannel, updated);
    return updated;
  }

  /// Stream of device changes (new reading, offline, new thresholds).
  /// The panel gets the whole device and replaces it in its list.
  Stream<Device> watch(Session session) async* {
    yield* session.messages.createStream<Device>(fleetChannel);
  }

  void _checkThresholds(double min, double max) {
    if (min >= max) {
      throw FleetException(
        message: 'Minimalna temperatura musi być niższa od maksymalnej',
      );
    }
    if (min < -40 || max > 80) {
      throw FleetException(message: 'Dozwolony zakres to od -40 do 80 °C');
    }
  }
}
