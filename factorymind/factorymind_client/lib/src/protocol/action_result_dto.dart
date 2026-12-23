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

abstract class ActionResultDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActionResultDto._({
    required this.ok,
    required this.code,
    required this.message,
    required this.stateVersion,
    this.incidentCode,
    this.planCode,
  });

  factory ActionResultDto({
    required bool ok,
    required String code,
    required String message,
    required int stateVersion,
    String? incidentCode,
    String? planCode,
  }) = _ActionResultDtoImpl;

  factory ActionResultDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActionResultDto(
      ok: _isc.BoolJsonExtension.fromJson(jsonSerialization['ok']),
      code: jsonSerialization['code'] as String,
      message: jsonSerialization['message'] as String,
      stateVersion: jsonSerialization['stateVersion'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String?,
      planCode: jsonSerialization['planCode'] as String?,
    );
  }

  bool ok;

  String code;

  String message;

  int stateVersion;

  String? incidentCode;

  String? planCode;

  /// Returns a shallow copy of this [ActionResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActionResultDto copyWith({
    bool? ok,
    String? code,
    String? message,
    int? stateVersion,
    String? incidentCode,
    String? planCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActionResultDto',
      'ok': ok,
      'code': code,
      'message': message,
      'stateVersion': stateVersion,
      if (incidentCode != null) 'incidentCode': incidentCode,
      if (planCode != null) 'planCode': planCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActionResultDto',
      'ok': ok,
      'code': code,
      'message': message,
      'stateVersion': stateVersion,
      if (incidentCode != null) 'incidentCode': incidentCode,
      if (planCode != null) 'planCode': planCode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActionResultDtoImpl extends ActionResultDto {
  _ActionResultDtoImpl({
    required bool ok,
    required String code,
    required String message,
    required int stateVersion,
    String? incidentCode,
    String? planCode,
  }) : super._(
         ok: ok,
         code: code,
         message: message,
         stateVersion: stateVersion,
         incidentCode: incidentCode,
         planCode: planCode,
       );

  /// Returns a shallow copy of this [ActionResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActionResultDto copyWith({
    bool? ok,
    String? code,
    String? message,
    int? stateVersion,
    Object? incidentCode = _Undefined,
    Object? planCode = _Undefined,
  }) {
    return ActionResultDto(
      ok: ok ?? this.ok,
      code: code ?? this.code,
      message: message ?? this.message,
      stateVersion: stateVersion ?? this.stateVersion,
      incidentCode: incidentCode is String? ? incidentCode : this.incidentCode,
      planCode: planCode is String? ? planCode : this.planCode,
    );
  }
}
