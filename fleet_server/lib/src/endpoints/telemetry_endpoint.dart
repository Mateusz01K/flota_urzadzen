import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../telemetry/channels.dart';

/// Reading history of one device. In the app: `client.telemetry`.
class TelemetryEndpoint extends Endpoint {
  /// The last [limit] readings (120 by default), oldest first,
  /// which is the order the chart needs. The query uses the
  /// (deviceId, recordedAt) index.
  Future<List<TelemetryReading>> history(
    Session session,
    int deviceId, {
    int? limit,
  }) async {
    final rows = await TelemetryReading.db.find(
      session,
      where: (t) => t.deviceId.equals(deviceId),
      orderBy: (t) => t.recordedAt.desc(),
      limit: (limit ?? 120).clamp(1, 1000),
    );
    return rows.reversed.toList();
  }

  /// Hourly stats for the last [hours] hours (24 by default).
  ///
  /// The aggregation runs in PostgreSQL (`date_trunc` + `GROUP BY`),
  /// so the app does not have to download thousands of raw readings.
  Future<List<HourlyStat>> hourlyStats(
    Session session,
    int deviceId, {
    int? hours,
  }) async {
    final since = DateTime.now()
        .toUtc()
        .subtract(Duration(hours: (hours ?? 24).clamp(1, 24 * 7)));

    final result = await session.db.unsafeQuery(
      '''
      SELECT date_trunc('hour', "recordedAt") AS hour,
             avg("temperature")::float8      AS avg_temp,
             min("temperature")::float8      AS min_temp,
             max("temperature")::float8      AS max_temp,
             min("stockPercent")::int        AS min_stock,
             count(*)::int                   AS readings
        FROM telemetry_reading
       WHERE "deviceId" = @deviceId
         AND "recordedAt" >= @since
       GROUP BY 1
       ORDER BY 1
      ''',
      parameters: QueryParameters.named({
        'deviceId': deviceId,
        'since': since,
      }),
    );

    return [
      for (final row in result)
        HourlyStat(
          hour: row[0] as DateTime,
          avgTemperature: row[1] as double,
          minTemperature: row[2] as double,
          maxTemperature: row[3] as double,
          minStockPercent: row[4] as int,
          readings: row[5] as int,
        ),
    ];
  }

  /// New device readings, live (for the chart in the details view).
  Stream<TelemetryReading> watch(Session session, int deviceId) async* {
    yield* session.messages
        .createStream<TelemetryReading>(deviceChannel(deviceId));
  }
}
