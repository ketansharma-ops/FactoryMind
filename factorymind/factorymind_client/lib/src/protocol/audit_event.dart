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

abstract class AuditEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditEvent._({
    this.id,
    required this.factoryId,
    this.incidentCode,
    required this.eventType,
    required this.actor,
    required this.title,
    required this.detail,
    this.evidenceJson,
    required this.simMinutes,
    required this.createdAt,
  });

  factory AuditEvent({
    int? id,
    required int factoryId,
    String? incidentCode,
    required String eventType,
    required String actor,
    required String title,
    required String detail,
    String? evidenceJson,
    required double simMinutes,
    required DateTime createdAt,
  }) = _AuditEventImpl;

  factory AuditEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditEvent(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String?,
      eventType: jsonSerialization['eventType'] as String,
      actor: jsonSerialization['actor'] as String,
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
      evidenceJson: jsonSerialization['evidenceJson'] as String?,
      simMinutes: (jsonSerialization['simMinutes'] as num).toDouble(),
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

  String? incidentCode;

  String eventType;

  String actor;

  String title;

  String detail;

  String? evidenceJson;

  double simMinutes;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditEvent copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? eventType,
    String? actor,
    String? title,
    String? detail,
    String? evidenceJson,
    double? simMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditEvent',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'eventType': eventType,
      'actor': actor,
      'title': title,
      'detail': detail,
      if (evidenceJson != null) 'evidenceJson': evidenceJson,
      'simMinutes': simMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditEvent',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'eventType': eventType,
      'actor': actor,
      'title': title,
      'detail': detail,
      if (evidenceJson != null) 'evidenceJson': evidenceJson,
      'simMinutes': simMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditEventImpl extends AuditEvent {
  _AuditEventImpl({
    int? id,
    required int factoryId,
    String? incidentCode,
    required String eventType,
    required String actor,
    required String title,
    required String detail,
    String? evidenceJson,
    required double simMinutes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         eventType: eventType,
         actor: actor,
         title: title,
         detail: detail,
         evidenceJson: evidenceJson,
         simMinutes: simMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditEvent copyWith({
    Object? id = _Undefined,
    int? factoryId,
    Object? incidentCode = _Undefined,
    String? eventType,
    String? actor,
    String? title,
    String? detail,
    Object? evidenceJson = _Undefined,
    double? simMinutes,
    DateTime? createdAt,
  }) {
    return AuditEvent(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode is String? ? incidentCode : this.incidentCode,
      eventType: eventType ?? this.eventType,
      actor: actor ?? this.actor,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      evidenceJson: evidenceJson is String? ? evidenceJson : this.evidenceJson,
      simMinutes: simMinutes ?? this.simMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
