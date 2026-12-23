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

abstract class AiStatusDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AiStatusDto._({
    required this.mode,
    required this.provider,
    required this.model,
    required this.isConfigured,
    required this.note,
  });

  factory AiStatusDto({
    required String mode,
    required String provider,
    required String model,
    required bool isConfigured,
    required String note,
  }) = _AiStatusDtoImpl;

  factory AiStatusDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiStatusDto(
      mode: jsonSerialization['mode'] as String,
      provider: jsonSerialization['provider'] as String,
      model: jsonSerialization['model'] as String,
      isConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isConfigured'],
      ),
      note: jsonSerialization['note'] as String,
    );
  }

  String mode;

  String provider;

  String model;

  bool isConfigured;

  String note;

  /// Returns a shallow copy of this [AiStatusDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AiStatusDto copyWith({
    String? mode,
    String? provider,
    String? model,
    bool? isConfigured,
    String? note,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiStatusDto',
      'mode': mode,
      'provider': provider,
      'model': model,
      'isConfigured': isConfigured,
      'note': note,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiStatusDto',
      'mode': mode,
      'provider': provider,
      'model': model,
      'isConfigured': isConfigured,
      'note': note,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AiStatusDtoImpl extends AiStatusDto {
  _AiStatusDtoImpl({
    required String mode,
    required String provider,
    required String model,
    required bool isConfigured,
    required String note,
  }) : super._(
         mode: mode,
         provider: provider,
         model: model,
         isConfigured: isConfigured,
         note: note,
       );

  /// Returns a shallow copy of this [AiStatusDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AiStatusDto copyWith({
    String? mode,
    String? provider,
    String? model,
    bool? isConfigured,
    String? note,
  }) {
    return AiStatusDto(
      mode: mode ?? this.mode,
      provider: provider ?? this.provider,
      model: model ?? this.model,
      isConfigured: isConfigured ?? this.isConfigured,
      note: note ?? this.note,
    );
  }
}
