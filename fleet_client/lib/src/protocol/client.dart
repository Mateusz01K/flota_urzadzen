/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:fleet_client/src/protocol/device.dart' as _iq44avx7;
import 'package:fleet_client/src/protocol/device_alert.dart' as _iilvpsg1;
import 'package:fleet_client/src/protocol/device_credentials.dart' as _izm139ys;
import 'package:fleet_client/src/protocol/hourly_stat.dart' as _i5v3oqcq;
import 'package:fleet_client/src/protocol/telemetry_reading.dart' as _ie8torm3;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Device alerts. In the app: `client.alert`.
/// {@category Endpoint}
class EndpointAlert extends _isc.EndpointRef {
  EndpointAlert(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'alert';

  /// All unacknowledged fleet alerts, newest first.
  /// Loaded with the device (JOIN through `include`) to show its name.
  _ida.Future<List<_iilvpsg1.DeviceAlert>> listOpen() => caller
      .callServerEndpoint<List<_iilvpsg1.DeviceAlert>>('alert', 'listOpen', {});

  /// Latest alerts of one device (open and acknowledged).
  _ida.Future<List<_iilvpsg1.DeviceAlert>> forDevice(int deviceId) =>
      caller.callServerEndpoint<List<_iilvpsg1.DeviceAlert>>(
        'alert',
        'forDevice',
        {'deviceId': deviceId},
      );

  /// A technician confirms they handled the alert.
  _ida.Future<_iilvpsg1.DeviceAlert> acknowledge(int alertId) =>
      caller.callServerEndpoint<_iilvpsg1.DeviceAlert>('alert', 'acknowledge', {
        'alertId': alertId,
      });

  /// New and acknowledged alerts, live.
  _ida.Stream<_iilvpsg1.DeviceAlert> watch() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iilvpsg1.DeviceAlert>,
        _iilvpsg1.DeviceAlert
      >('alert', 'watch', {}, {});
}

/// Device list, registration of new devices and threshold settings.
/// Available in the app as `client.fleet`.
/// {@category Endpoint}
class EndpointFleet extends _isc.EndpointRef {
  EndpointFleet(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'fleet';

  /// The whole fleet, sorted by serial number. Filtering and search happen
  /// in the panel, because it keeps a live list anyway.
  _ida.Future<List<_iq44avx7.Device>> devices() =>
      caller.callServerEndpoint<List<_iq44avx7.Device>>('fleet', 'devices', {});

  _ida.Future<_iq44avx7.Device?> device(int deviceId) =>
      caller.callServerEndpoint<_iq44avx7.Device?>('fleet', 'device', {
        'deviceId': deviceId,
      });

  /// Registers a new device. The API key is returned only once;
  /// the database keeps only its hash.
  _ida.Future<_izm139ys.DeviceCredentials> registerDevice(
    String serialNumber,
    String name,
    String location,
    double minTemperature,
    double maxTemperature,
  ) => caller.callServerEndpoint<_izm139ys.DeviceCredentials>(
    'fleet',
    'registerDevice',
    {
      'serialNumber': serialNumber,
      'name': name,
      'location': location,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
    },
  );

  /// Changes the allowed temperature range. The new thresholds apply
  /// from the next reading.
  _ida.Future<_iq44avx7.Device> updateThresholds(
    int deviceId,
    double minTemperature,
    double maxTemperature,
  ) =>
      caller.callServerEndpoint<_iq44avx7.Device>('fleet', 'updateThresholds', {
        'deviceId': deviceId,
        'minTemperature': minTemperature,
        'maxTemperature': maxTemperature,
      });

  /// Stream of device changes (new reading, offline, new thresholds).
  /// The panel gets the whole device and replaces it in its list.
  _ida.Stream<_iq44avx7.Device> watch() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iq44avx7.Device>,
        _iq44avx7.Device
      >('fleet', 'watch', {}, {});
}

/// Reading history of one device. In the app: `client.telemetry`.
/// {@category Endpoint}
class EndpointTelemetry extends _isc.EndpointRef {
  EndpointTelemetry(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'telemetry';

  /// The last [limit] readings (120 by default), oldest first,
  /// which is the order the chart needs. The query uses the
  /// (deviceId, recordedAt) index.
  _ida.Future<List<_ie8torm3.TelemetryReading>> history(
    int deviceId, {
    int? limit,
  }) => caller.callServerEndpoint<List<_ie8torm3.TelemetryReading>>(
    'telemetry',
    'history',
    {'deviceId': deviceId, 'limit': limit},
  );

  /// Hourly stats for the last [hours] hours (24 by default).
  ///
  /// The aggregation runs in PostgreSQL (`date_trunc` + `GROUP BY`),
  /// so the app does not have to download thousands of raw readings.
  _ida.Future<List<_i5v3oqcq.HourlyStat>> hourlyStats(
    int deviceId, {
    int? hours,
  }) => caller.callServerEndpoint<List<_i5v3oqcq.HourlyStat>>(
    'telemetry',
    'hourlyStats',
    {'deviceId': deviceId, 'hours': hours},
  );

  /// New device readings, live (for the chart in the details view).
  _ida.Stream<_ie8torm3.TelemetryReading> watch(int deviceId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ie8torm3.TelemetryReading>,
        _ie8torm3.TelemetryReading
      >('telemetry', 'watch', {'deviceId': deviceId}, {});
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    alert = EndpointAlert(this);
    fleet = EndpointFleet(this);
    telemetry = EndpointTelemetry(this);
  }

  late final EndpointAlert alert;

  late final EndpointFleet fleet;

  late final EndpointTelemetry telemetry;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'alert': alert,
    'fleet': fleet,
    'telemetry': telemetry,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
