import 'src/generated/serverpod.dart';
import 'src/seed/demo_fleet.dart';
import 'src/telemetry/offline_monitor.dart';
import 'src/telemetry/telemetry_route.dart';

/// Starts the Serverpod server.
///
/// Besides the endpoints for the Flutter app it registers a plain HTTP route,
/// `POST /api/telemetry`, where devices (here: the Python simulator) send
/// their readings. Devices do not use the Serverpod client, only JSON.
void run(List<String> args) async {
  final pod = Serverpod(args);

  pod.webServer.addRoute(TelemetryRoute(), '/api/telemetry');

  await pod.start();

  // Demo data: a few machines when the database is empty.
  final session = await pod.createSession();
  try {
    await seedDemoFleet(session);
  } finally {
    await session.close();
  }

  // Every 15 s checks whether any device went silent.
  OfflineMonitor(pod).start();
}
