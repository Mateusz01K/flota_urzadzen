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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'device_status.dart' as _itelkmrb;

abstract class Device
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Device._({
    this.id,
    required this.serialNumber,
    required this.name,
    required this.location,
    required this.firmwareVersion,
    required this.status,
    this.lastSeenAt,
    this.temperature,
    this.stockPercent,
    required this.doorOpen,
    this.errorCode,
    required this.minTemperature,
    required this.maxTemperature,
  });

  factory Device({
    int? id,
    required String serialNumber,
    required String name,
    required String location,
    required String firmwareVersion,
    required _itelkmrb.DeviceStatus status,
    DateTime? lastSeenAt,
    double? temperature,
    int? stockPercent,
    required bool doorOpen,
    String? errorCode,
    required double minTemperature,
    required double maxTemperature,
  }) = _DeviceImpl;

  factory Device.fromJson(Map<String, dynamic> jsonSerialization) {
    return Device(
      id: jsonSerialization['id'] as int?,
      serialNumber: jsonSerialization['serialNumber'] as String,
      name: jsonSerialization['name'] as String,
      location: jsonSerialization['location'] as String,
      firmwareVersion: jsonSerialization['firmwareVersion'] as String,
      status: _itelkmrb.DeviceStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastSeenAt'],
            ),
      temperature: (jsonSerialization['temperature'] as num?)?.toDouble(),
      stockPercent: jsonSerialization['stockPercent'] as int?,
      doorOpen: _isc.BoolJsonExtension.fromJson(jsonSerialization['doorOpen']),
      errorCode: jsonSerialization['errorCode'] as String?,
      minTemperature: (jsonSerialization['minTemperature'] as num).toDouble(),
      maxTemperature: (jsonSerialization['maxTemperature'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Serial number given at the factory, e.g. AUT-001.
  String serialNumber;

  String name;

  String location;

  String firmwareVersion;

  _itelkmrb.DeviceStatus status;

  DateTime? lastSeenAt;

  double? temperature;

  int? stockPercent;

  bool doorOpen;

  String? errorCode;

  /// Allowed temperature range inside the device (°C).
  double minTemperature;

  double maxTemperature;

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Device copyWith({
    int? id,
    String? serialNumber,
    String? name,
    String? location,
    String? firmwareVersion,
    _itelkmrb.DeviceStatus? status,
    DateTime? lastSeenAt = const _isc.$UndefinedDateTime(),
    double? temperature,
    int? stockPercent,
    bool? doorOpen,
    String? errorCode,
    double? minTemperature,
    double? maxTemperature,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'serialNumber': serialNumber,
      'name': name,
      'location': location,
      'firmwareVersion': firmwareVersion,
      'status': status.toJson(),
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
      if (temperature != null) 'temperature': temperature,
      if (stockPercent != null) 'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Device',
      if (id != null) 'id': id,
      'serialNumber': serialNumber,
      'name': name,
      'location': location,
      'firmwareVersion': firmwareVersion,
      'status': status.toJson(),
      if (lastSeenAt != null) 'lastSeenAt': lastSeenAt?.toJson(),
      if (temperature != null) 'temperature': temperature,
      if (stockPercent != null) 'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeviceImpl extends Device {
  _DeviceImpl({
    int? id,
    required String serialNumber,
    required String name,
    required String location,
    required String firmwareVersion,
    required _itelkmrb.DeviceStatus status,
    DateTime? lastSeenAt,
    double? temperature,
    int? stockPercent,
    required bool doorOpen,
    String? errorCode,
    required double minTemperature,
    required double maxTemperature,
  }) : super._(
         id: id,
         serialNumber: serialNumber,
         name: name,
         location: location,
         firmwareVersion: firmwareVersion,
         status: status,
         lastSeenAt: lastSeenAt,
         temperature: temperature,
         stockPercent: stockPercent,
         doorOpen: doorOpen,
         errorCode: errorCode,
         minTemperature: minTemperature,
         maxTemperature: maxTemperature,
       );

  /// Returns a shallow copy of this [Device]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Device copyWith({
    Object? id = _Undefined,
    String? serialNumber,
    String? name,
    String? location,
    String? firmwareVersion,
    _itelkmrb.DeviceStatus? status,
    DateTime? lastSeenAt = const _isc.$UndefinedDateTime(),
    Object? temperature = _Undefined,
    Object? stockPercent = _Undefined,
    bool? doorOpen,
    Object? errorCode = _Undefined,
    double? minTemperature,
    double? maxTemperature,
  }) {
    return Device(
      id: id is int? ? id : this.id,
      serialNumber: serialNumber ?? this.serialNumber,
      name: name ?? this.name,
      location: location ?? this.location,
      firmwareVersion: firmwareVersion ?? this.firmwareVersion,
      status: status ?? this.status,
      lastSeenAt: lastSeenAt is _isc.UndefinedSentinel
          ? this.lastSeenAt
          : lastSeenAt,
      temperature: temperature is double? ? temperature : this.temperature,
      stockPercent: stockPercent is int? ? stockPercent : this.stockPercent,
      doorOpen: doorOpen ?? this.doorOpen,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
      minTemperature: minTemperature ?? this.minTemperature,
      maxTemperature: maxTemperature ?? this.maxTemperature,
    );
  }
}
