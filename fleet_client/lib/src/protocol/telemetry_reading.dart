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

abstract class TelemetryReading
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TelemetryReading._({
    this.id,
    required this.deviceId,
    required this.recordedAt,
    required this.temperature,
    required this.stockPercent,
    required this.doorOpen,
    this.errorCode,
  });

  factory TelemetryReading({
    int? id,
    required int deviceId,
    required DateTime recordedAt,
    required double temperature,
    required int stockPercent,
    required bool doorOpen,
    String? errorCode,
  }) = _TelemetryReadingImpl;

  factory TelemetryReading.fromJson(Map<String, dynamic> jsonSerialization) {
    return TelemetryReading(
      id: jsonSerialization['id'] as int?,
      deviceId: jsonSerialization['deviceId'] as int,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      temperature: (jsonSerialization['temperature'] as num).toDouble(),
      stockPercent: jsonSerialization['stockPercent'] as int,
      doorOpen: _isc.BoolJsonExtension.fromJson(jsonSerialization['doorOpen']),
      errorCode: jsonSerialization['errorCode'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int deviceId;

  DateTime recordedAt;

  double temperature;

  int stockPercent;

  bool doorOpen;

  String? errorCode;

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TelemetryReading copyWith({
    int? id,
    int? deviceId,
    DateTime? recordedAt,
    double? temperature,
    int? stockPercent,
    bool? doorOpen,
    String? errorCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TelemetryReading',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'recordedAt': recordedAt.toJson(),
      'temperature': temperature,
      'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TelemetryReading',
      if (id != null) 'id': id,
      'deviceId': deviceId,
      'recordedAt': recordedAt.toJson(),
      'temperature': temperature,
      'stockPercent': stockPercent,
      'doorOpen': doorOpen,
      if (errorCode != null) 'errorCode': errorCode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TelemetryReadingImpl extends TelemetryReading {
  _TelemetryReadingImpl({
    int? id,
    required int deviceId,
    required DateTime recordedAt,
    required double temperature,
    required int stockPercent,
    required bool doorOpen,
    String? errorCode,
  }) : super._(
         id: id,
         deviceId: deviceId,
         recordedAt: recordedAt,
         temperature: temperature,
         stockPercent: stockPercent,
         doorOpen: doorOpen,
         errorCode: errorCode,
       );

  /// Returns a shallow copy of this [TelemetryReading]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TelemetryReading copyWith({
    Object? id = _Undefined,
    int? deviceId,
    DateTime? recordedAt,
    double? temperature,
    int? stockPercent,
    bool? doorOpen,
    Object? errorCode = _Undefined,
  }) {
    return TelemetryReading(
      id: id is int? ? id : this.id,
      deviceId: deviceId ?? this.deviceId,
      recordedAt: recordedAt ?? this.recordedAt,
      temperature: temperature ?? this.temperature,
      stockPercent: stockPercent ?? this.stockPercent,
      doorOpen: doorOpen ?? this.doorOpen,
      errorCode: errorCode is String? ? errorCode : this.errorCode,
    );
  }
}
