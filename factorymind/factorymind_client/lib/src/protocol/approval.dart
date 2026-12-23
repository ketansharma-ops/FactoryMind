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

abstract class Approval
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Approval._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.planCode,
    required this.executionKey,
    required this.decision,
    required this.actorName,
    required this.actorRole,
    required this.reason,
    required this.stateVersionApproved,
    required this.isExecuted,
    this.verificationPassed,
    this.verificationNote,
    this.decidedAt,
    this.executedAt,
    required this.createdAt,
  });

  factory Approval({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String planCode,
    required String executionKey,
    required String decision,
    required String actorName,
    required String actorRole,
    required String reason,
    required int stateVersionApproved,
    required bool isExecuted,
    bool? verificationPassed,
    String? verificationNote,
    DateTime? decidedAt,
    DateTime? executedAt,
    required DateTime createdAt,
  }) = _ApprovalImpl;

  factory Approval.fromJson(Map<String, dynamic> jsonSerialization) {
    return Approval(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      planCode: jsonSerialization['planCode'] as String,
      executionKey: jsonSerialization['executionKey'] as String,
      decision: jsonSerialization['decision'] as String,
      actorName: jsonSerialization['actorName'] as String,
      actorRole: jsonSerialization['actorRole'] as String,
      reason: jsonSerialization['reason'] as String,
      stateVersionApproved: jsonSerialization['stateVersionApproved'] as int,
      isExecuted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isExecuted'],
      ),
      verificationPassed: jsonSerialization['verificationPassed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['verificationPassed'],
            ),
      verificationNote: jsonSerialization['verificationNote'] as String?,
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
      executedAt: jsonSerialization['executedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['executedAt'],
            ),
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

  String planCode;

  String executionKey;

  String decision;

  String actorName;

  String actorRole;

  String reason;

  int stateVersionApproved;

  bool isExecuted;

  bool? verificationPassed;

  String? verificationNote;

  DateTime? decidedAt;

  DateTime? executedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [Approval]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Approval copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? planCode,
    String? executionKey,
    String? decision,
    String? actorName,
    String? actorRole,
    String? reason,
    int? stateVersionApproved,
    bool? isExecuted,
    bool? verificationPassed,
    String? verificationNote,
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
    DateTime? executedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Approval',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'planCode': planCode,
      'executionKey': executionKey,
      'decision': decision,
      'actorName': actorName,
      'actorRole': actorRole,
      'reason': reason,
      'stateVersionApproved': stateVersionApproved,
      'isExecuted': isExecuted,
      if (verificationPassed != null) 'verificationPassed': verificationPassed,
      if (verificationNote != null) 'verificationNote': verificationNote,
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
      if (executedAt != null) 'executedAt': executedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Approval',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'planCode': planCode,
      'executionKey': executionKey,
      'decision': decision,
      'actorName': actorName,
      'actorRole': actorRole,
      'reason': reason,
      'stateVersionApproved': stateVersionApproved,
      'isExecuted': isExecuted,
      if (verificationPassed != null) 'verificationPassed': verificationPassed,
      if (verificationNote != null) 'verificationNote': verificationNote,
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
      if (executedAt != null) 'executedAt': executedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApprovalImpl extends Approval {
  _ApprovalImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String planCode,
    required String executionKey,
    required String decision,
    required String actorName,
    required String actorRole,
    required String reason,
    required int stateVersionApproved,
    required bool isExecuted,
    bool? verificationPassed,
    String? verificationNote,
    DateTime? decidedAt,
    DateTime? executedAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         planCode: planCode,
         executionKey: executionKey,
         decision: decision,
         actorName: actorName,
         actorRole: actorRole,
         reason: reason,
         stateVersionApproved: stateVersionApproved,
         isExecuted: isExecuted,
         verificationPassed: verificationPassed,
         verificationNote: verificationNote,
         decidedAt: decidedAt,
         executedAt: executedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Approval]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Approval copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? planCode,
    String? executionKey,
    String? decision,
    String? actorName,
    String? actorRole,
    String? reason,
    int? stateVersionApproved,
    bool? isExecuted,
    Object? verificationPassed = _Undefined,
    Object? verificationNote = _Undefined,
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
    DateTime? executedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return Approval(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      planCode: planCode ?? this.planCode,
      executionKey: executionKey ?? this.executionKey,
      decision: decision ?? this.decision,
      actorName: actorName ?? this.actorName,
      actorRole: actorRole ?? this.actorRole,
      reason: reason ?? this.reason,
      stateVersionApproved: stateVersionApproved ?? this.stateVersionApproved,
      isExecuted: isExecuted ?? this.isExecuted,
      verificationPassed: verificationPassed is bool?
          ? verificationPassed
          : this.verificationPassed,
      verificationNote: verificationNote is String?
          ? verificationNote
          : this.verificationNote,
      decidedAt: decidedAt is _isc.UndefinedSentinel
          ? this.decidedAt
          : decidedAt,
      executedAt: executedAt is _isc.UndefinedSentinel
          ? this.executedAt
          : executedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
