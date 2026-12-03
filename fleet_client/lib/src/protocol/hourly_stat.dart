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

abstract class HourlyStat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HourlyStat._({
    required this.hour,
    required this.avgTemperature,
    required this.minTemperature,
    required this.maxTemperature,
    required this.minStockPercent,
    required this.readings,
  });

  factory HourlyStat({
    required DateTime hour,
    required double avgTemperature,
    required double minTemperature,
    required double maxTemperature,
    required int minStockPercent,
    required int readings,
  }) = _HourlyStatImpl;

  factory HourlyStat.fromJson(Map<String, dynamic> jsonSerialization) {
    return HourlyStat(
      hour: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['hour']),
      avgTemperature: (jsonSerialization['avgTemperature'] as num).toDouble(),
      minTemperature: (jsonSerialization['minTemperature'] as num).toDouble(),
      maxTemperature: (jsonSerialization['maxTemperature'] as num).toDouble(),
      minStockPercent: jsonSerialization['minStockPercent'] as int,
      readings: jsonSerialization['readings'] as int,
    );
  }

  DateTime hour;

  double avgTemperature;

  double minTemperature;

  double maxTemperature;

  int minStockPercent;

  int readings;

  /// Returns a shallow copy of this [HourlyStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HourlyStat copyWith({
    DateTime? hour,
    double? avgTemperature,
    double? minTemperature,
    double? maxTemperature,
    int? minStockPercent,
    int? readings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HourlyStat',
      'hour': hour.toJson(),
      'avgTemperature': avgTemperature,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
      'minStockPercent': minStockPercent,
      'readings': readings,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HourlyStat',
      'hour': hour.toJson(),
      'avgTemperature': avgTemperature,
      'minTemperature': minTemperature,
      'maxTemperature': maxTemperature,
      'minStockPercent': minStockPercent,
      'readings': readings,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HourlyStatImpl extends HourlyStat {
  _HourlyStatImpl({
    required DateTime hour,
    required double avgTemperature,
    required double minTemperature,
    required double maxTemperature,
    required int minStockPercent,
    required int readings,
  }) : super._(
         hour: hour,
         avgTemperature: avgTemperature,
         minTemperature: minTemperature,
         maxTemperature: maxTemperature,
         minStockPercent: minStockPercent,
         readings: readings,
       );

  /// Returns a shallow copy of this [HourlyStat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HourlyStat copyWith({
    DateTime? hour,
    double? avgTemperature,
    double? minTemperature,
    double? maxTemperature,
    int? minStockPercent,
    int? readings,
  }) {
    return HourlyStat(
      hour: hour ?? this.hour,
      avgTemperature: avgTemperature ?? this.avgTemperature,
      minTemperature: minTemperature ?? this.minTemperature,
      maxTemperature: maxTemperature ?? this.maxTemperature,
      minStockPercent: minStockPercent ?? this.minStockPercent,
      readings: readings ?? this.readings,
    );
  }
}
