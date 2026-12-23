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

abstract class Incident
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Incident._({
    this.id,
    required this.factoryId,
    required this.incidentCode,
    required this.machineCode,
    required this.faultType,
    required this.severity,
    required this.title,
    required this.description,
    required this.status,
    required this.stateVersionAtCreate,
    required this.impactedMachinesJson,
    required this.impactedOrdersJson,
    required this.impactedBatchesJson,
    required this.aiModeUsed,
    this.scenarioKey,
    required this.detectedAtSimMin,
    this.resolvedAtSimMin,
    this.resolutionSummary,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Incident({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String machineCode,
    required String faultType,
    required String severity,
    required String title,
    required String description,
    required String status,
    required int stateVersionAtCreate,
    required String impactedMachinesJson,
    required String impactedOrdersJson,
    required String impactedBatchesJson,
    required String aiModeUsed,
    String? scenarioKey,
    required double detectedAtSimMin,
    double? resolvedAtSimMin,
    String? resolutionSummary,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _IncidentImpl;

  factory Incident.fromJson(Map<String, dynamic> jsonSerialization) {
    return Incident(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      incidentCode: jsonSerialization['incidentCode'] as String,
      machineCode: jsonSerialization['machineCode'] as String,
      faultType: jsonSerialization['faultType'] as String,
      severity: jsonSerialization['severity'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String,
      stateVersionAtCreate: jsonSerialization['stateVersionAtCreate'] as int,
      impactedMachinesJson: jsonSerialization['impactedMachinesJson'] as String,
      impactedOrdersJson: jsonSerialization['impactedOrdersJson'] as String,
      impactedBatchesJson: jsonSerialization['impactedBatchesJson'] as String,
      aiModeUsed: jsonSerialization['aiModeUsed'] as String,
      scenarioKey: jsonSerialization['scenarioKey'] as String?,
      detectedAtSimMin: (jsonSerialization['detectedAtSimMin'] as num)
          .toDouble(),
      resolvedAtSimMin: (jsonSerialization['resolvedAtSimMin'] as num?)
          ?.toDouble(),
      resolutionSummary: jsonSerialization['resolutionSummary'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int factoryId;

  String incidentCode;

  String machineCode;

  String faultType;

  String severity;

  String title;

  String description;

  String status;

  int stateVersionAtCreate;

  String impactedMachinesJson;

  String impactedOrdersJson;

  String impactedBatchesJson;

  String aiModeUsed;

  String? scenarioKey;

  double detectedAtSimMin;

  double? resolvedAtSimMin;

  String? resolutionSummary;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Incident copyWith({
    int? id,
    int? factoryId,
    String? incidentCode,
    String? machineCode,
    String? faultType,
    String? severity,
    String? title,
    String? description,
    String? status,
    int? stateVersionAtCreate,
    String? impactedMachinesJson,
    String? impactedOrdersJson,
    String? impactedBatchesJson,
    String? aiModeUsed,
    String? scenarioKey,
    double? detectedAtSimMin,
    double? resolvedAtSimMin,
    String? resolutionSummary,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'machineCode': machineCode,
      'faultType': faultType,
      'severity': severity,
      'title': title,
      'description': description,
      'status': status,
      'stateVersionAtCreate': stateVersionAtCreate,
      'impactedMachinesJson': impactedMachinesJson,
      'impactedOrdersJson': impactedOrdersJson,
      'impactedBatchesJson': impactedBatchesJson,
      'aiModeUsed': aiModeUsed,
      if (scenarioKey != null) 'scenarioKey': scenarioKey,
      'detectedAtSimMin': detectedAtSimMin,
      if (resolvedAtSimMin != null) 'resolvedAtSimMin': resolvedAtSimMin,
      if (resolutionSummary != null) 'resolutionSummary': resolutionSummary,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'incidentCode': incidentCode,
      'machineCode': machineCode,
      'faultType': faultType,
      'severity': severity,
      'title': title,
      'description': description,
      'status': status,
      'stateVersionAtCreate': stateVersionAtCreate,
      'impactedMachinesJson': impactedMachinesJson,
      'impactedOrdersJson': impactedOrdersJson,
      'impactedBatchesJson': impactedBatchesJson,
      'aiModeUsed': aiModeUsed,
      if (scenarioKey != null) 'scenarioKey': scenarioKey,
      'detectedAtSimMin': detectedAtSimMin,
      if (resolvedAtSimMin != null) 'resolvedAtSimMin': resolvedAtSimMin,
      if (resolutionSummary != null) 'resolutionSummary': resolutionSummary,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IncidentImpl extends Incident {
  _IncidentImpl({
    int? id,
    required int factoryId,
    required String incidentCode,
    required String machineCode,
    required String faultType,
    required String severity,
    required String title,
    required String description,
    required String status,
    required int stateVersionAtCreate,
    required String impactedMachinesJson,
    required String impactedOrdersJson,
    required String impactedBatchesJson,
    required String aiModeUsed,
    String? scenarioKey,
    required double detectedAtSimMin,
    double? resolvedAtSimMin,
    String? resolutionSummary,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         incidentCode: incidentCode,
         machineCode: machineCode,
         faultType: faultType,
         severity: severity,
         title: title,
         description: description,
         status: status,
         stateVersionAtCreate: stateVersionAtCreate,
         impactedMachinesJson: impactedMachinesJson,
         impactedOrdersJson: impactedOrdersJson,
         impactedBatchesJson: impactedBatchesJson,
         aiModeUsed: aiModeUsed,
         scenarioKey: scenarioKey,
         detectedAtSimMin: detectedAtSimMin,
         resolvedAtSimMin: resolvedAtSimMin,
         resolutionSummary: resolutionSummary,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Incident copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? incidentCode,
    String? machineCode,
    String? faultType,
    String? severity,
    String? title,
    String? description,
    String? status,
    int? stateVersionAtCreate,
    String? impactedMachinesJson,
    String? impactedOrdersJson,
    String? impactedBatchesJson,
    String? aiModeUsed,
    Object? scenarioKey = _Undefined,
    double? detectedAtSimMin,
    Object? resolvedAtSimMin = _Undefined,
    Object? resolutionSummary = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      incidentCode: incidentCode ?? this.incidentCode,
      machineCode: machineCode ?? this.machineCode,
      faultType: faultType ?? this.faultType,
      severity: severity ?? this.severity,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      stateVersionAtCreate: stateVersionAtCreate ?? this.stateVersionAtCreate,
      impactedMachinesJson: impactedMachinesJson ?? this.impactedMachinesJson,
      impactedOrdersJson: impactedOrdersJson ?? this.impactedOrdersJson,
      impactedBatchesJson: impactedBatchesJson ?? this.impactedBatchesJson,
      aiModeUsed: aiModeUsed ?? this.aiModeUsed,
      scenarioKey: scenarioKey is String? ? scenarioKey : this.scenarioKey,
      detectedAtSimMin: detectedAtSimMin ?? this.detectedAtSimMin,
      resolvedAtSimMin: resolvedAtSimMin is double?
          ? resolvedAtSimMin
          : this.resolvedAtSimMin,
      resolutionSummary: resolutionSummary is String?
          ? resolutionSummary
          : this.resolutionSummary,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
