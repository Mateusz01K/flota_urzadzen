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
import 'package:fleet_client/src/protocol/protocol.dart' as _if7dk1ts;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'alert_severity.dart' as _iqxe8ntr;
import 'device.dart' as _ilo09f9g;

abstract class DeviceAlert
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeviceAlert._({
    this.id,
    required this.deviceId,
    this.device,
    required this.code,
    required this.severity,
    required this.message,
    required this.createdAt,
    this.acknowledgedAt,
  });

  factory DeviceAlert({
    int? id,
    required int deviceId,
    _ilo09f9g.Device? device,
    required String code,
    required _iqxe8ntr.AlertSeverity severity,
    required String message,
    required DateTime createdAt,
    DateTime? acknowledgedAt,
  }) = _DeviceAlertImpl;

  factory DeviceAlert.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceAlert(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int,
      device: jsonSerialization['device'] == null
          ? null
          : _if7dk1ts.Protocol().deserialize<_ilo09f9g.Device>(
              jsonSerialization['device'],
            ),
      code: jsonSerialization['code'] as String,
      severity: _iqxe8ntr.AlertSeverity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      message: jsonSerialization['message'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      acknowledgedAt: jsonSerialization['acknowledgedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['acknowledgedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int deviceId;

  _ilo09f9g.Device? device;

  /// Short rule code, e.g. TEMP_HIGH. Used to avoid duplicate open alerts.
  String code;

  _iqxe8ntr.AlertSeverity severity;

  String message;

  DateTime createdAt;

  DateTime? acknowledgedAt;

  /// Returns a shallow copy of this [DeviceAlert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeviceAlert copyWith({
    int? id,
    int? deviceId,
    _ilo09f9g.Device? device = const _UndefinedDeviceAlert$device(),
    String? code,
    _iqxe8ntr.AlertSeverity? severity,
    String? message,
    DateTime? createdAt,
    DateTime? acknowledgedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceAlert',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJson(),
      'code': code,
      'severity': severity.toJson(),
      'message': message,
      'createdAt': createdAt.toJson(),
      if (acknowledgedAt != null) 'acknowledgedAt': acknowledgedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceAlert',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      if (device != null) 'device': device?.toJsonForProtocol(),
      'code': code,
      'severity': severity.toJson(),
      'message': message,
      'createdAt': createdAt.toJson(),
      if (acknowledgedAt != null) 'acknowledgedAt': acknowledgedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedDeviceAlert$device extends _isc.UndefinedSentinel
    implements _ilo09f9g.Device {
  const _UndefinedDeviceAlert$device();
}

class _DeviceAlertImpl extends DeviceAlert {
  _DeviceAlertImpl({
    int? id,
    required int deviceId,
    _ilo09f9g.Device? device,
    required String code,
    required _iqxe8ntr.AlertSeverity severity,
    required String message,
    required DateTime createdAt,
    DateTime? acknowledgedAt,
  }) : super._(
         id: id,
         deviceId: deviceId,
         device: device,
         code: code,
         severity: severity,
         message: message,
         createdAt: createdAt,
         acknowledgedAt: acknowledgedAt,
       );

  /// Returns a shallow copy of this [DeviceAlert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeviceAlert copyWith({
    Object? id = _Undefined,
    int? deviceId,
    _ilo09f9g.Device? device = const _UndefinedDeviceAlert$device(),
    String? code,
    _iqxe8ntr.AlertSeverity? severity,
    String? message,
    DateTime? createdAt,
    DateTime? acknowledgedAt = const _isc.$UndefinedDateTime(),
  }) {
    return DeviceAlert(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      device: device is _isc.UndefinedSentinel
          ? this.device?.copyWith()
          : device,
      code: code ?? this.code,
      severity: severity ?? this.severity,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      acknowledgedAt: acknowledgedAt is _isc.UndefinedSentinel
          ? this.acknowledgedAt
          : acknowledgedAt,
    );
  }
}
