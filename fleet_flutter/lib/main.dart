import 'package:fleet_client/fleet_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

import 'api.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Server URL: --dart-define=SERVER_URL=..., then assets/config.json,
  // and http://localhost:8080/ by default (overridden to 8180 in config.json).
  final serverUrl = await getServerUrl();
  client = Client(serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor();

  runApp(const FleetApp());
}
