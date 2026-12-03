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
import 'package:fleet_server/src/generated/device.dart' as _ijrkftun;
import 'package:fleet_server/src/generated/device_alert.dart' as _i5kc7zai;
import 'package:fleet_server/src/generated/hourly_stat.dart' as _i4a0bhs8;
import 'package:fleet_server/src/generated/telemetry_reading.dart' as _igoh1vjp;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iqxe8ntr.AlertSeverity>,
          _is.getType<_ilo09f9g.Device>,
          _is.getType<_i1dd54yp.DeviceAlert>,
          _is.getType<_i4n1fzam.DeviceCredentials>,
          _is.getType<_itelkmrb.DeviceStatus>,
          _is.getType<_i0cgnmsr.FleetException>,
          _is.getType<_iamv6als.HourlyStat>,
          _is.getType<_iottbqbr.TelemetryReading>,
          _is.getType<_iqxe8ntr.AlertSeverity?>,
          _is.getType<_ilo09f9g.Device?>,
          _is.getType<_i1dd54yp.DeviceAlert?>,
          _is.getType<_i4n1fzam.DeviceCredentials?>,
          _is.getType<_itelkmrb.DeviceStatus?>,
          _is.getType<_i0cgnmsr.FleetException?>,
          _is.getType<_iamv6als.HourlyStat?>,
          _is.getType<_iottbqbr.TelemetryReading?>,
          _is.getType<List<_i5kc7zai.DeviceAlert>>,
          _is.getType<List<_ijrkftun.Device>>,
          _is.getType<List<_igoh1vjp.TelemetryReading>>,
          _is.getType<List<_i4a0bhs8.HourlyStat>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'device',
      dartName: 'Device',
      schema: 'public',
      module: 'fleet',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'serialNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'firmwareVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DeviceStatus',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'temperature',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'stockPercent',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'doorOpen',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'errorCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'minTemperature',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'maxTemperature',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'apiKeyHash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'device_serial_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'serialNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'device_alert',
      dartName: 'DeviceAlert',
      schema: 'public',
      module: 'fleet',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'deviceId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AlertSeverity',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'acknowledgedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'device_alert_fk_0',
          columns: ['deviceId'],
          referenceTable: 'device',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'device_alert_open_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deviceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'acknowledgedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'telemetry_reading',
      dartName: 'TelemetryReading',
      schema: 'public',
      module: 'fleet',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'deviceId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'temperature',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'stockPercent',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'doorOpen',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'errorCode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'telemetry_reading_fk_0',
          columns: ['deviceId'],
          referenceTable: 'device',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'telemetry_device_time_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'deviceId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recordedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iqxe8ntr.AlertSeverity?>()) {
      return (data != null ? _iqxe8ntr.AlertSeverity.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilo09f9g.Device?>()) {
      return (data != null ? _ilo09f9g.Device.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i1dd54yp.DeviceAlert?>()) {
      return (data != null ? _i1dd54yp.DeviceAlert.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4n1fzam.DeviceCredentials?>()) {
      return (data != null ? _i4n1fzam.DeviceCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_itelkmrb.DeviceStatus?>()) {
      return (data != null ? _itelkmrb.DeviceStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0cgnmsr.FleetException?>()) {
      return (data != null ? _i0cgnmsr.FleetException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iamv6als.HourlyStat?>()) {
      return (data != null ? _iamv6als.HourlyStat.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iottbqbr.TelemetryReading?>()) {
      return (data != null ? _iottbqbr.TelemetryReading.fromJson(data) : null)
          as T;
    }
    if (t == List<_i5kc7zai.DeviceAlert>) {
      return (data as List)
              .map((e) => deserialize<_i5kc7zai.DeviceAlert>(e))
              .toList()
          as T;
    }
    if (t == List<_ijrkftun.Device>) {
      return (data as List)
              .map((e) => deserialize<_ijrkftun.Device>(e))
              .toList()
          as T;
    }
    if (t == List<_igoh1vjp.TelemetryReading>) {
      return (data as List)
              .map((e) => deserialize<_igoh1vjp.TelemetryReading>(e))
              .toList()
          as T;
    }
    if (t == List<_i4a0bhs8.HourlyStat>) {
      return (data as List)
              .map((e) => deserialize<_i4a0bhs8.HourlyStat>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ilo09f9g.Device:
        return _ilo09f9g.Device.t;
      case _i1dd54yp.DeviceAlert:
        return _i1dd54yp.DeviceAlert.t;
      case _iottbqbr.TelemetryReading:
        return _iottbqbr.TelemetryReading.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
