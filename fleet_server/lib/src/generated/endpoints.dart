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
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/alert_endpoint.dart' as _i7qz57d6;
import '../endpoints/fleet_endpoint.dart' as _ieaqyt3q;
import '../endpoints/telemetry_endpoint.dart' as _i34lh6ht;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'alert': _i7qz57d6.AlertEndpoint()..initialize(server, 'alert', null),
      'fleet': _ieaqyt3q.FleetEndpoint()..initialize(server, 'fleet', null),
      'telemetry': _i34lh6ht.TelemetryEndpoint()
        ..initialize(server, 'telemetry', null),
    };
    connectors['alert'] = _is.EndpointConnector(
      name: 'alert',
      endpoint: endpoints['alert']!,
      methodConnectors: {
        'listOpen': _is.MethodConnector(
          name: 'listOpen',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['alert'] as _i7qz57d6.AlertEndpoint).listOpen(session),
        ),
        'forDevice': _is.MethodConnector(
          name: 'forDevice',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['alert'] as _i7qz57d6.AlertEndpoint).forDevice(
                session,
                params['deviceId'],
              ),
        ),
        'acknowledge': _is.MethodConnector(
          name: 'acknowledge',
          params: {
            'alertId': _is.ParameterDescription(
              name: 'alertId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['alert'] as _i7qz57d6.AlertEndpoint).acknowledge(
                session,
                params['alertId'],
              ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['alert'] as _i7qz57d6.AlertEndpoint).watch(
                session,
              ),
        ),
      },
    );
    connectors['fleet'] = _is.EndpointConnector(
      name: 'fleet',
      endpoint: endpoints['fleet']!,
      methodConnectors: {
        'devices': _is.MethodConnector(
          name: 'devices',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['fleet'] as _ieaqyt3q.FleetEndpoint).devices(session),
        ),
        'device': _is.MethodConnector(
          name: 'device',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['fleet'] as _ieaqyt3q.FleetEndpoint).device(
                session,
                params['deviceId'],
              ),
        ),
        'registerDevice': _is.MethodConnector(
          name: 'registerDevice',
          params: {
            'serialNumber': _is.ParameterDescription(
              name: 'serialNumber',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'minTemperature': _is.ParameterDescription(
              name: 'minTemperature',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'maxTemperature': _is.ParameterDescription(
              name: 'maxTemperature',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['fleet'] as _ieaqyt3q.FleetEndpoint).registerDevice(
                session,
                params['serialNumber'],
                params['name'],
                params['location'],
                params['minTemperature'],
                params['maxTemperature'],
              ),
        ),
        'updateThresholds': _is.MethodConnector(
          name: 'updateThresholds',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'minTemperature': _is.ParameterDescription(
              name: 'minTemperature',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'maxTemperature': _is.ParameterDescription(
              name: 'maxTemperature',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['fleet'] as _ieaqyt3q.FleetEndpoint).updateThresholds(
                session,
                params['deviceId'],
                params['minTemperature'],
                params['maxTemperature'],
              ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['fleet'] as _ieaqyt3q.FleetEndpoint).watch(
                session,
              ),
        ),
      },
    );
    connectors['telemetry'] = _is.EndpointConnector(
      name: 'telemetry',
      endpoint: endpoints['telemetry']!,
      methodConnectors: {
        'history': _is.MethodConnector(
          name: 'history',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['telemetry'] as _i34lh6ht.TelemetryEndpoint).history(
                session,
                params['deviceId'],
                limit: params['limit'],
              ),
        ),
        'hourlyStats': _is.MethodConnector(
          name: 'hourlyStats',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'hours': _is.ParameterDescription(
              name: 'hours',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['telemetry'] as _i34lh6ht.TelemetryEndpoint)
                  .hourlyStats(
                    session,
                    params['deviceId'],
                    hours: params['hours'],
                  ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['telemetry'] as _i34lh6ht.TelemetryEndpoint)
                  .watch(session, params['deviceId']),
        ),
      },
    );
  }
}
