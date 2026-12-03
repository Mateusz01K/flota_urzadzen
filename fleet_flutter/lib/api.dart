import 'package:fleet_client/fleet_client.dart';

/// Serverpod client, created once in main().
late final Client client;

/// Error message for the user: a business error from the server or a generic one.
String errorMessage(Object error) {
  if (error is FleetException) return error.message;
  return 'Brak połączenia z serwerem. Spróbuj ponownie.';
}
