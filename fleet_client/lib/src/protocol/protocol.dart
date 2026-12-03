/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:fleet_client/src/protocol/device.dart' as _iq44avx7;
import 'package:fleet_client/src/protocol/device_alert.dart' as _iilvpsg1;
import 'package:fleet_client/src/protocol/hourly_stat.dart' as _i5v3oqcq;
import 'package:fleet_client/src/protocol/telemetry_reading.dart' as _ie8torm3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'alert_severity.dart' as _iqxe8ntr;
import 'device.dart' as _ilo09f9g;
import 'device_alert.dart' as _i1dd54yp;
import 'device_credentials.dart' as _i4n1fzam;
import 'device_status.dart' as _itelkmrb;
import 'fleet_exception.dart' as _i0cgnmsr;
import 'hourly_stat.dart' as _iamv6als;
import 'telemetry_reading.dart' as _iottbqbr;
export 'alert_severity.dart';
export 'device.dart';
export 'device_alert.dart';
export 'device_credentials.dart';
export 'device_status.dart';
export 'fleet_exception.dart';
export 'hourly_stat.dart';
export 'telemetry_reading.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iqxe8ntr.AlertSeverity>,
          _isc.getType<_ilo09f9g.Device>,
          _isc.getType<_i1dd54yp.DeviceAlert>,
          _isc.getType<_i4n1fzam.DeviceCredentials>,
          _isc.getType<_itelkmrb.DeviceStatus>,
          _isc.getType<_i0cgnmsr.FleetException>,
          _isc.getType<_iamv6als.HourlyStat>,
          _isc.getType<_iottbqbr.TelemetryReading>,
          _isc.getType<_iqxe8ntr.AlertSeverity?>,
          _isc.getType<_ilo09f9g.Device?>,
          _isc.getType<_i1dd54yp.DeviceAlert?>,
          _isc.getType<_i4n1fzam.DeviceCredentials?>,
          _isc.getType<_itelkmrb.DeviceStatus?>,
          _isc.getType<_i0cgnmsr.FleetException?>,
          _isc.getType<_iamv6als.HourlyStat?>,
          _isc.getType<_iottbqbr.TelemetryReading?>,
          _isc.getType<List<_iilvpsg1.DeviceAlert>>,
          _isc.getType<List<_iq44avx7.Device>>,
          _isc.getType<List<_ie8torm3.TelemetryReading>>,
          _isc.getType<List<_i5v3oqcq.HourlyStat>>,
        ],
        modules: const [],
        classNames: const [
          'AlertSeverity',
          'Device',
          'DeviceAlert',
          'DeviceCredentials',
          'DeviceStatus',
          'FleetException',
          'HourlyStat',
          'TelemetryReading',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iqxe8ntr.AlertSeverity) {
      return _iqxe8ntr.AlertSeverity.fromJson(data) as T;
    }
    if (t == _ilo09f9g.Device) {
      return _ilo09f9g.Device.fromJson(data) as T;
    }
    if (t == _i1dd54yp.DeviceAlert) {
      return _i1dd54yp.DeviceAlert.fromJson(data) as T;
    }
    if (t == _i4n1fzam.DeviceCredentials) {
      return _i4n1fzam.DeviceCredentials.fromJson(data) as T;
    }
    if (t == _itelkmrb.DeviceStatus) {
      return _itelkmrb.DeviceStatus.fromJson(data) as T;
    }
    if (t == _i0cgnmsr.FleetException) {
      return _i0cgnmsr.FleetException.fromJson(data) as T;
    }
    if (t == _iamv6als.HourlyStat) {
      return _iamv6als.HourlyStat.fromJson(data) as T;
    }
    if (t == _iottbqbr.TelemetryReading) {
      return _iottbqbr.TelemetryReading.fromJson(data) as T;
    }
    if (t == _isc.getType<_iqxe8ntr.AlertSeverity?>()) {
      return (data != null ? _iqxe8ntr.AlertSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilo09f9g.Device?>()) {
      return (data != null ? _ilo09f9g.Device.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1dd54yp.DeviceAlert?>()) {
      return (data != null ? _i1dd54yp.DeviceAlert.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4n1fzam.DeviceCredentials?>()) {
      return (data != null ? _i4n1fzam.DeviceCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itelkmrb.DeviceStatus?>()) {
      return (data != null ? _itelkmrb.DeviceStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0cgnmsr.FleetException?>()) {
      return (data != null ? _i0cgnmsr.FleetException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iamv6als.HourlyStat?>()) {
      return (data != null ? _iamv6als.HourlyStat.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iottbqbr.TelemetryReading?>()) {
      return (data != null ? _iottbqbr.TelemetryReading.fromJson(data) : null)
          as T;
    }
    if (t == List<_iilvpsg1.DeviceAlert>) {
      return (data as List)
              .map((e) => deserialize<_iilvpsg1.DeviceAlert>(e))
              .toList()
          as T;
    }
    if (t == List<_iq44avx7.Device>) {
      return (data as List)
              .map((e) => deserialize<_iq44avx7.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_ie8torm3.TelemetryReading>) {
      return (data as List)
              .map((e) => deserialize<_ie8torm3.TelemetryReading>(e))
              .toList()
          as T;
    }
    if (t == List<_i5v3oqcq.HourlyStat>) {
      return (data as List)
              .map((e) => deserialize<_i5v3oqcq.HourlyStat>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iqxe8ntr.AlertSeverity => 'AlertSeverity',
      _ilo09f9g.Device => 'Device',
      _i1dd54yp.DeviceAlert => 'DeviceAlert',
      _i4n1fzam.DeviceCredentials => 'DeviceCredentials',
      _itelkmrb.DeviceStatus => 'DeviceStatus',
      _i0cgnmsr.FleetException => 'FleetException',
      _iamv6als.HourlyStat => 'HourlyStat',
      _iottbqbr.TelemetryReading => 'TelemetryReading',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('fleet.', '');
    }

    switch (data) {
      case _iqxe8ntr.AlertSeverity():
        return 'AlertSeverity';
      case _ilo09f9g.Device():
        return 'Device';
      case _i1dd54yp.DeviceAlert():
        return 'DeviceAlert';
      case _i4n1fzam.DeviceCredentials():
        return 'DeviceCredentials';
      case _itelkmrb.DeviceStatus():
        return 'DeviceStatus';
      case _i0cgnmsr.FleetException():
        return 'FleetException';
      case _iamv6als.HourlyStat():
        return 'HourlyStat';
      case _iottbqbr.TelemetryReading():
        return 'TelemetryReading';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AlertSeverity') {
      return deserialize<_iqxe8ntr.AlertSeverity>(data['data']);
    }
    if (dataClassName == 'Device') {
      return deserialize<_ilo09f9g.Device>(data['data']);
    }
    if (dataClassName == 'DeviceAlert') {
      return deserialize<_i1dd54yp.DeviceAlert>(data['data']);
    }
    if (dataClassName == 'DeviceCredentials') {
      return deserialize<_i4n1fzam.DeviceCredentials>(data['data']);
    }
    if (dataClassName == 'DeviceStatus') {
      return deserialize<_itelkmrb.DeviceStatus>(data['data']);
    }
    if (dataClassName == 'FleetException') {
      return deserialize<_i0cgnmsr.FleetException>(data['data']);
    }
    if (dataClassName == 'HourlyStat') {
      return deserialize<_iamv6als.HourlyStat>(data['data']);
    }
    if (dataClassName == 'TelemetryReading') {
      return deserialize<_iottbqbr.TelemetryReading>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'fleet';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
