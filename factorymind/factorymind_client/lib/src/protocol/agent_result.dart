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

abstract class AgentResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentResult._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.orchestratorRunId,
    required this.agentName,
    required this.agentIndex,
    required this.roleLabel,
    required this.status,
    required this.taskSummary,
    required this.decisionSummary,
    required this.evidenceJson,
    required this.toolCallsJson,
    required this.confidence,
    required this.durationMs,
    this.errorMessage,
    required this.createdAt,
  });

  factory AgentResult({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String orchestratorRunId,
    required String agentName,
    required int agentIndex,
    required String roleLabel,
    required String status,
    required String taskSummary,
    required String decisionSummary,
    required String evidenceJson,
    required String toolCallsJson,
    required double confidence,
    required int durationMs,
    String? errorMessage,
    required DateTime createdAt,
  }) = _AgentResultImpl;

  factory AgentResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentResult(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      orchestratorRunId: jsonSerialization['orchestratorRunId'] as String,
      agentName: jsonSerialization['agentName'] as String,
      agentIndex: jsonSerialization['agentIndex'] as int,
      roleLabel: jsonSerialization['roleLabel'] as String,
      status: jsonSerialization['status'] as String,
      taskSummary: jsonSerialization['taskSummary'] as String,
      decisionSummary: jsonSerialization['decisionSummary'] as String,
      evidenceJson: jsonSerialization['evidenceJson'] as String,
      toolCallsJson: jsonSerialization['toolCallsJson'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      durationMs: jsonSerialization['durationMs'] as int,
      errorMessage: jsonSerialization['errorMessage'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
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

  String agentName;

  int agentIndex;

  String roleLabel;

  String status;

  String taskSummary;

  String decisionSummary;

  String evidenceJson;

  String toolCallsJson;

  double confidence;

  int durationMs;

  String? errorMessage;

  DateTime createdAt;

  /// Returns a shallow copy of this [AgentResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentResult copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? orchestratorRunId,
    String? agentName,
    int? agentIndex,
    String? roleLabel,
    String? status,
    String? taskSummary,
    String? decisionSummary,
    String? evidenceJson,
    String? toolCallsJson,
    double? confidence,
    int? durationMs,
    String? errorMessage,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentResult',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'orchestratorRunId': orchestratorRunId,
      'agentName': agentName,
      'agentIndex': agentIndex,
      'roleLabel': roleLabel,
      'status': status,
      'taskSummary': taskSummary,
      'decisionSummary': decisionSummary,
      'evidenceJson': evidenceJson,
      'toolCallsJson': toolCallsJson,
      'confidence': confidence,
      'durationMs': durationMs,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentResult',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'orchestratorRunId': orchestratorRunId,
      'agentName': agentName,
      'agentIndex': agentIndex,
      'roleLabel': roleLabel,
      'status': status,
      'taskSummary': taskSummary,
      'decisionSummary': decisionSummary,
      'evidenceJson': evidenceJson,
      'toolCallsJson': toolCallsJson,
      'confidence': confidence,
      'durationMs': durationMs,
      if (errorMessage != null) 'errorMessage': errorMessage,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AgentResultImpl extends AgentResult {
  _AgentResultImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String orchestratorRunId,
    required String agentName,
    required int agentIndex,
    required String roleLabel,
    required String status,
    required String taskSummary,
    required String decisionSummary,
    required String evidenceJson,
    required String toolCallsJson,
    required double confidence,
    required int durationMs,
    String? errorMessage,
    required DateTime createdAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         orchestratorRunId: orchestratorRunId,
         agentName: agentName,
         agentIndex: agentIndex,
         roleLabel: roleLabel,
         status: status,
         taskSummary: taskSummary,
         decisionSummary: decisionSummary,
         evidenceJson: evidenceJson,
         toolCallsJson: toolCallsJson,
         confidence: confidence,
         durationMs: durationMs,
         errorMessage: errorMessage,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AgentResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentResult copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? orchestratorRunId,
    String? agentName,
    int? agentIndex,
    String? roleLabel,
    String? status,
    String? taskSummary,
    String? decisionSummary,
    String? evidenceJson,
    String? toolCallsJson,
    double? confidence,
    int? durationMs,
    Object? errorMessage = _Undefined,
    DateTime? createdAt,
  }) {
    return AgentResult(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      orchestratorRunId: orchestratorRunId ?? this.orchestratorRunId,
      agentName: agentName ?? this.agentName,
      agentIndex: agentIndex ?? this.agentIndex,
      roleLabel: roleLabel ?? this.roleLabel,
      status: status ?? this.status,
      taskSummary: taskSummary ?? this.taskSummary,
      decisionSummary: decisionSummary ?? this.decisionSummary,
      evidenceJson: evidenceJson ?? this.evidenceJson,
      toolCallsJson: toolCallsJson ?? this.toolCallsJson,
      confidence: confidence ?? this.confidence,
      durationMs: durationMs ?? this.durationMs,
      errorMessage: errorMessage is String? ? errorMessage : this.errorMessage,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
