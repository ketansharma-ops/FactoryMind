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

abstract class ImpactGraphResultDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ImpactGraphResultDto._({
    required this.sourceMachineCode,
    required this.directlyAffected,
    required this.indirectlyAffected,
    required this.upstreamBlocked,
    required this.blockedJobs,
    required this.affectedOrders,
    required this.missingParts,
    required this.bottlenecks,
    required this.alternativeRoutes,
    required this.topologicalOrder,
    required this.summary,
  });

  factory ImpactGraphResultDto({
    required String sourceMachineCode,
    required List<String> directlyAffected,
    required List<String> indirectlyAffected,
    required List<String> upstreamBlocked,
    required List<String> blockedJobs,
    required List<String> affectedOrders,
    required List<String> missingParts,
    required List<String> bottlenecks,
    required List<String> alternativeRoutes,
    required List<String> topologicalOrder,
    required String summary,
  }) = _ImpactGraphResultDtoImpl;

  factory ImpactGraphResultDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ImpactGraphResultDto(
      sourceMachineCode: jsonSerialization['sourceMachineCode'] as String,
      directlyAffected: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['directlyAffected'],
      ),
      indirectlyAffected: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['indirectlyAffected'],
      ),
      upstreamBlocked: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['upstreamBlocked'],
      ),
      blockedJobs: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['blockedJobs'],
      ),
      affectedOrders: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['affectedOrders'],
      ),
      missingParts: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['missingParts'],
      ),
      bottlenecks: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['bottlenecks'],
      ),
      alternativeRoutes: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['alternativeRoutes'],
      ),
      topologicalOrder: _ifr2x2ar.Protocol().deserialize<List<String>>(
        jsonSerialization['topologicalOrder'],
      ),
      summary: jsonSerialization['summary'] as String,
    );
  }

  String sourceMachineCode;

  List<String> directlyAffected;

  List<String> indirectlyAffected;

  List<String> upstreamBlocked;

  List<String> blockedJobs;

  List<String> affectedOrders;

  List<String> missingParts;

  List<String> bottlenecks;

  List<String> alternativeRoutes;

  List<String> topologicalOrder;

  String summary;

  /// Returns a shallow copy of this [ImpactGraphResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ImpactGraphResultDto copyWith({
    String? sourceMachineCode,
    List<String>? directlyAffected,
    List<String>? indirectlyAffected,
    List<String>? upstreamBlocked,
    List<String>? blockedJobs,
    List<String>? affectedOrders,
    List<String>? missingParts,
    List<String>? bottlenecks,
    List<String>? alternativeRoutes,
    List<String>? topologicalOrder,
    String? summary,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImpactGraphResultDto',
      'sourceMachineCode': sourceMachineCode,
      'directlyAffected': directlyAffected.toJson(),
      'indirectlyAffected': indirectlyAffected.toJson(),
      'upstreamBlocked': upstreamBlocked.toJson(),
      'blockedJobs': blockedJobs.toJson(),
      'affectedOrders': affectedOrders.toJson(),
      'missingParts': missingParts.toJson(),
      'bottlenecks': bottlenecks.toJson(),
      'alternativeRoutes': alternativeRoutes.toJson(),
      'topologicalOrder': topologicalOrder.toJson(),
      'summary': summary,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ImpactGraphResultDto',
      'sourceMachineCode': sourceMachineCode,
      'directlyAffected': directlyAffected.toJson(),
      'indirectlyAffected': indirectlyAffected.toJson(),
      'upstreamBlocked': upstreamBlocked.toJson(),
      'blockedJobs': blockedJobs.toJson(),
      'affectedOrders': affectedOrders.toJson(),
      'missingParts': missingParts.toJson(),
      'bottlenecks': bottlenecks.toJson(),
      'alternativeRoutes': alternativeRoutes.toJson(),
      'topologicalOrder': topologicalOrder.toJson(),
      'summary': summary,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ImpactGraphResultDtoImpl extends ImpactGraphResultDto {
  _ImpactGraphResultDtoImpl({
    required String sourceMachineCode,
    required List<String> directlyAffected,
    required List<String> indirectlyAffected,
    required List<String> upstreamBlocked,
    required List<String> blockedJobs,
    required List<String> affectedOrders,
    required List<String> missingParts,
    required List<String> bottlenecks,
    required List<String> alternativeRoutes,
    required List<String> topologicalOrder,
    required String summary,
  }) : super._(
         sourceMachineCode: sourceMachineCode,
         directlyAffected: directlyAffected,
         indirectlyAffected: indirectlyAffected,
         upstreamBlocked: upstreamBlocked,
         blockedJobs: blockedJobs,
         affectedOrders: affectedOrders,
         missingParts: missingParts,
         bottlenecks: bottlenecks,
         alternativeRoutes: alternativeRoutes,
         topologicalOrder: topologicalOrder,
         summary: summary,
       );

  /// Returns a shallow copy of this [ImpactGraphResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ImpactGraphResultDto copyWith({
    String? sourceMachineCode,
    List<String>? directlyAffected,
    List<String>? indirectlyAffected,
    List<String>? upstreamBlocked,
    List<String>? blockedJobs,
    List<String>? affectedOrders,
    List<String>? missingParts,
    List<String>? bottlenecks,
    List<String>? alternativeRoutes,
    List<String>? topologicalOrder,
    String? summary,
  }) {
    return ImpactGraphResultDto(
      sourceMachineCode: sourceMachineCode ?? this.sourceMachineCode,
      directlyAffected:
          directlyAffected ?? this.directlyAffected.map((e0) => e0).toList(),
      indirectlyAffected:
          indirectlyAffected ??
          this.indirectlyAffected.map((e0) => e0).toList(),
      upstreamBlocked:
          upstreamBlocked ?? this.upstreamBlocked.map((e0) => e0).toList(),
      blockedJobs: blockedJobs ?? this.blockedJobs.map((e0) => e0).toList(),
      affectedOrders:
          affectedOrders ?? this.affectedOrders.map((e0) => e0).toList(),
      missingParts: missingParts ?? this.missingParts.map((e0) => e0).toList(),
      bottlenecks: bottlenecks ?? this.bottlenecks.map((e0) => e0).toList(),
      alternativeRoutes:
          alternativeRoutes ?? this.alternativeRoutes.map((e0) => e0).toList(),
      topologicalOrder:
          topologicalOrder ?? this.topologicalOrder.map((e0) => e0).toList(),
      summary: summary ?? this.summary,
    );
  }
}
