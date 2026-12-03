import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../telemetry/api_keys.dart';

/// Demo keys have a fixed format, `demo-key-<serial number>`,
/// so the simulator (simulator/devices.json) can connect right away.
/// Devices added in the panel get random keys.
String demoApiKey(String serialNumber) => 'demo-key-$serialNumber';

const _demoDevices = [
  // serial, name, location, min °C, max °C
  ('AUT-001', 'Automat Dworzec', 'Rzeszów, dworzec – hala główna', 2.0, 8.0),
  ('AUT-002', 'Automat Kampus', 'Rzeszów, kampus – budynek A', 2.0, 8.0),
  ('AUT-003', 'Automat Szpital', 'Rzeszów, szpital – hol główny', 2.0, 8.0),
  ('AUT-004', 'Automat Biurowiec', 'Rzeszów, biurowiec – parter', 2.0, 8.0),
  ('AUT-005', 'Automat Lotnisko', 'Jasionka, terminal pasażerski', 2.0, 8.0),
  ('AUT-006', 'Automat Galeria', 'Rzeszów, centrum handlowe – poziom 0', 5.0, 30.0),
];

/// Adds a few machines when the devices table is empty.
Future<void> seedDemoFleet(Session session) async {
  if (await Device.db.count(session) > 0) return;

  await Device.db.insert(session, [
    for (final (serial, name, location, minT, maxT) in _demoDevices)
      Device(
        serialNumber: serial,
        name: name,
        location: location,
        firmwareVersion: '1.4.2',
        status: DeviceStatus.offline,
        doorOpen: false,
        minTemperature: minT,
        maxTemperature: maxT,
        apiKeyHash: hashApiKey(demoApiKey(serial)),
      ),
  ]);

  session.log('Added ${_demoDevices.length} demo devices');
}
