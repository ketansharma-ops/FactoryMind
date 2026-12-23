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
import 'package:factorymind_client/src/protocol/protocol.dart' as _ifr2x2ar;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ai_status_dto.dart' as _ig94ll83;

abstract class SessionBootstrapDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SessionBootstrapDto._({
    required this.sessionToken,
    required this.factoryId,
    required this.factoryCode,
    required this.displayLabel,
    required this.activeRole,
    required this.aiStatus,
  });

  factory SessionBootstrapDto({
    required String sessionToken,
    required int factoryId,
    required String factoryCode,
    required String displayLabel,
    required String activeRole,
    required _ig94ll83.AiStatusDto aiStatus,
  }) = _SessionBootstrapDtoImpl;

  factory SessionBootstrapDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return SessionBootstrapDto(
      sessionToken: jsonSerialization['sessionToken'] as String,
      factoryId: jsonSerialization['factoryId'] as int,
      factoryCode: jsonSerialization['factoryCode'] as String,
      displayLabel: jsonSerialization['displayLabel'] as String,
      activeRole: jsonSerialization['activeRole'] as String,
      aiStatus: _ifr2x2ar.Protocol().deserialize<_ig94ll83.AiStatusDto>(
        jsonSerialization['aiStatus'],
      ),
    );
  }

  String sessionToken;

  int factoryId;

  String factoryCode;

  String displayLabel;

  String activeRole;

  _ig94ll83.AiStatusDto aiStatus;

  /// Returns a shallow copy of this [SessionBootstrapDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SessionBootstrapDto copyWith({
    String? sessionToken,
    int? factoryId,
    String? factoryCode,
    String? displayLabel,
    String? activeRole,
    _ig94ll83.AiStatusDto? aiStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SessionBootstrapDto',
      'sessionToken': sessionToken,
      'factoryId': factoryId,
      'factoryCode': factoryCode,
      'displayLabel': displayLabel,
      'activeRole': activeRole,
      'aiStatus': aiStatus.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SessionBootstrapDto',
      'sessionToken': sessionToken,
      'factoryId': factoryId,
      'factoryCode': factoryCode,
      'displayLabel': displayLabel,
      'activeRole': activeRole,
      'aiStatus': aiStatus.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SessionBootstrapDtoImpl extends SessionBootstrapDto {
  _SessionBootstrapDtoImpl({
    required String sessionToken,
    required int factoryId,
    required String factoryCode,
    required String displayLabel,
    required String activeRole,
    required _ig94ll83.AiStatusDto aiStatus,
  }) : super._(
         sessionToken: sessionToken,
         factoryId: factoryId,
         factoryCode: factoryCode,
         displayLabel: displayLabel,
         activeRole: activeRole,
         aiStatus: aiStatus,
       );

  /// Returns a shallow copy of this [SessionBootstrapDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SessionBootstrapDto copyWith({
    String? sessionToken,
    int? factoryId,
    String? factoryCode,
    String? displayLabel,
    String? activeRole,
    _ig94ll83.AiStatusDto? aiStatus,
  }) {
    return SessionBootstrapDto(
      sessionToken: sessionToken ?? this.sessionToken,
      factoryId: factoryId ?? this.factoryId,
      factoryCode: factoryCode ?? this.factoryCode,
      displayLabel: displayLabel ?? this.displayLabel,
      activeRole: activeRole ?? this.activeRole,
      aiStatus: aiStatus ?? this.aiStatus.copyWith(),
    );
  }
}
