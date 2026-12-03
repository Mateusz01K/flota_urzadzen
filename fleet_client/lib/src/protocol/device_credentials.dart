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
import 'device.dart' as _ilo09f9g;

abstract class DeviceCredentials
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeviceCredentials._({required this.device, required this.apiKey});

  factory DeviceCredentials({
    required _ilo09f9g.Device device,
    required String apiKey,
  }) = _DeviceCredentialsImpl;

  factory DeviceCredentials.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceCredentials(
      device: _if7dk1ts.Protocol().deserialize<_ilo09f9g.Device>(
        jsonSerialization['device'],
      ),
      apiKey: jsonSerialization['apiKey'] as String,
    );
  }

  _ilo09f9g.Device device;

  String apiKey;

  /// Returns a shallow copy of this [DeviceCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeviceCredentials copyWith({_ilo09f9g.Device? device, String? apiKey});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceCredentials',
      'device': device.toJson(),
      'apiKey': apiKey,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceCredentials',
      'device': device.toJsonForProtocol(),
      'apiKey': apiKey,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DeviceCredentialsImpl extends DeviceCredentials {
  _DeviceCredentialsImpl({
    required _ilo09f9g.Device device,
    required String apiKey,
  }) : super._(device: device, apiKey: apiKey);

  /// Returns a shallow copy of this [DeviceCredentials]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeviceCredentials copyWith({_ilo09f9g.Device? device, String? apiKey}) {
    return DeviceCredentials(
      device: device ?? this.device.copyWith(),
      apiKey: apiKey ?? this.apiKey,
    );
  }
}
