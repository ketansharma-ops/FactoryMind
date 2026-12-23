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

abstract class AgentRun
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentRun._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.orchestratorRunId,
    required this.aiMode,
    required this.llmProvider,
    required this.status,
    required this.conflictResolution,
    required this.summary,
    required this.totalDurationMs,
    required this.startedAt,
    this.completedAt,
  });

  factory AgentRun({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String orchestratorRunId,
    required String aiMode,
    required String llmProvider,
    required String status,
    required String conflictResolution,
    required String summary,
    required int totalDurationMs,
    required DateTime startedAt,
    DateTime? completedAt,
  }) = _AgentRunImpl;

  factory AgentRun.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentRun(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      orchestratorRunId: jsonSerialization['orchestratorRunId'] as String,
      aiMode: jsonSerialization['aiMode'] as String,
      llmProvider: jsonSerialization['llmProvider'] as String,
      status: jsonSerialization['status'] as String,
      conflictResolution: jsonSerialization['conflictResolution'] as String,
      summary: jsonSerialization['summary'] as String,
      totalDurationMs: jsonSerialization['totalDurationMs'] as int,
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int factoryId;

  String incidentCode;

  String orchestratorRunId;

  String aiMode;

  String llmProvider;

  String status;

  String conflictResolution;

  String summary;

  int totalDurationMs;

  DateTime startedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [AgentRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentRun copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? orchestratorRunId,
    String? aiMode,
    String? llmProvider,
    String? status,
    String? conflictResolution,
    String? summary,
    int? totalDurationMs,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentRun',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'orchestratorRunId': orchestratorRunId,
      'aiMode': aiMode,
      'llmProvider': llmProvider,
      'status': status,
      'conflictResolution': conflictResolution,
      'summary': summary,
      'totalDurationMs': totalDurationMs,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentRun',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'orchestratorRunId': orchestratorRunId,
      'aiMode': aiMode,
      'llmProvider': llmProvider,
      'status': status,
      'conflictResolution': conflictResolution,
      'summary': summary,
      'totalDurationMs': totalDurationMs,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AgentRunImpl extends AgentRun {
  _AgentRunImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String orchestratorRunId,
    required String aiMode,
    required String llmProvider,
    required String status,
    required String conflictResolution,
    required String summary,
    required int totalDurationMs,
    required DateTime startedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         orchestratorRunId: orchestratorRunId,
         aiMode: aiMode,
         llmProvider: llmProvider,
         status: status,
         conflictResolution: conflictResolution,
         summary: summary,
         totalDurationMs: totalDurationMs,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [AgentRun]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentRun copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? orchestratorRunId,
    String? aiMode,
    String? llmProvider,
    String? status,
    String? conflictResolution,
    String? summary,
    int? totalDurationMs,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return AgentRun(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      orchestratorRunId: orchestratorRunId ?? this.orchestratorRunId,
      aiMode: aiMode ?? this.aiMode,
      llmProvider: llmProvider ?? this.llmProvider,
      status: status ?? this.status,
      conflictResolution: conflictResolution ?? this.conflictResolution,
      summary: summary ?? this.summary,
      totalDurationMs: totalDurationMs ?? this.totalDurationMs,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
