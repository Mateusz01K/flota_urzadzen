import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import 'telemetry_ingest.dart';
import 'telemetry_payload.dart';

/// `POST /api/telemetry`: a plain REST API for devices.
///
/// The machine controller has no Serverpod client and sends plain JSON
/// (see [TelemetryPayload]). Responses:
/// - 200: accepted, the body has the device status and codes of new or raised alerts,
/// - 400: invalid JSON or values out of range,
/// - 401: unknown serial number or wrong key.
class TelemetryRoute extends Route {
  TelemetryRoute() : super(methods: {Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final Object? json;
    try {
      json = jsonDecode(await request.readAsString());
    } on FormatException {
      return _json(400, {'error': 'Request body is not valid JSON'});
    }

    final TelemetryPayload payload;
    try {
      payload = TelemetryPayload.parse(json);
    } on FormatException catch (e) {
      return _json(400, {'error': e.message});
    }

    final result = await ingestTelemetry(session, payload);
    if (result == null) {
      return _json(401, {'error': 'Unknown device or wrong key'});
    }

    return _json(200, {
      'status': result.device.status.name,
      'newAlerts': [for (final a in result.newAlerts) a.code],
    });
  }

  Response _json(int statusCode, Map<String, Object?> body) => Response(
        statusCode,
        body: Body.fromString(jsonEncode(body), mimeType: MimeType.json),
      );
}
