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

abstract class QualityBatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QualityBatch._({
    this.id,
    required this.factoryId,
    required this.batchCode,
    required this.orderCode,
    required this.machineCode,
    required this.unitCount,
    required this.riskScore,
    required this.status,
    this.flaggedReason,
    this.inspectionNote,
    this.inspectedBy,
    this.inspectedAt,
    required this.updatedAt,
  });

  factory QualityBatch({
    int? id,
    required int factoryId,
    required String batchCode,
    required String orderCode,
    required String machineCode,
    required int unitCount,
    required double riskScore,
    required String status,
    String? flaggedReason,
    String? inspectionNote,
    String? inspectedBy,
    DateTime? inspectedAt,
    required DateTime updatedAt,
  }) = _QualityBatchImpl;

  factory QualityBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return QualityBatch(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      batchCode: jsonSerialization['batchCode'] as String,
      orderCode: jsonSerialization['orderCode'] as String,
      machineCode: jsonSerialization['machineCode'] as String,
      unitCount: jsonSerialization['unitCount'] as int,
      riskScore: (jsonSerialization['riskScore'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      flaggedReason: jsonSerialization['flaggedReason'] as String?,
      inspectionNote: jsonSerialization['inspectionNote'] as String?,
      inspectedBy: jsonSerialization['inspectedBy'] as String?,
      inspectedAt: jsonSerialization['inspectedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['inspectedAt'],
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

  String batchCode;

  String orderCode;

  String machineCode;

  int unitCount;

  double riskScore;

  String status;

  String? flaggedReason;

  String? inspectionNote;

  String? inspectedBy;

  DateTime? inspectedAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [QualityBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QualityBatch copyWith({
    int? id,
    int? factoryId,
    String? batchCode,
    String? orderCode,
    String? machineCode,
    int? unitCount,
    double? riskScore,
    String? status,
    String? flaggedReason,
    String? inspectionNote,
    String? inspectedBy,
    DateTime? inspectedAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QualityBatch',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'batchCode': batchCode,
      'orderCode': orderCode,
      'machineCode': machineCode,
      'unitCount': unitCount,
      'riskScore': riskScore,
      'status': status,
      if (flaggedReason != null) 'flaggedReason': flaggedReason,
      if (inspectionNote != null) 'inspectionNote': inspectionNote,
      if (inspectedBy != null) 'inspectedBy': inspectedBy,
      if (inspectedAt != null) 'inspectedAt': inspectedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QualityBatch',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'batchCode': batchCode,
      'orderCode': orderCode,
      'machineCode': machineCode,
      'unitCount': unitCount,
      'riskScore': riskScore,
      'status': status,
      if (flaggedReason != null) 'flaggedReason': flaggedReason,
      if (inspectionNote != null) 'inspectionNote': inspectionNote,
      if (inspectedBy != null) 'inspectedBy': inspectedBy,
      if (inspectedAt != null) 'inspectedAt': inspectedAt?.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QualityBatchImpl extends QualityBatch {
  _QualityBatchImpl({
    int? id,
    required int factoryId,
    required String batchCode,
    required String orderCode,
    required String machineCode,
    required int unitCount,
    required double riskScore,
    required String status,
    String? flaggedReason,
    String? inspectionNote,
    String? inspectedBy,
    DateTime? inspectedAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         batchCode: batchCode,
         orderCode: orderCode,
         machineCode: machineCode,
         unitCount: unitCount,
         riskScore: riskScore,
         status: status,
         flaggedReason: flaggedReason,
         inspectionNote: inspectionNote,
         inspectedBy: inspectedBy,
         inspectedAt: inspectedAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [QualityBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QualityBatch copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? batchCode,
    String? orderCode,
    String? machineCode,
    int? unitCount,
    double? riskScore,
    String? status,
    Object? flaggedReason = _Undefined,
    Object? inspectionNote = _Undefined,
    Object? inspectedBy = _Undefined,
    DateTime? inspectedAt = const _isc.$UndefinedDateTime(),
    DateTime? updatedAt,
  }) {
    return QualityBatch(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      batchCode: batchCode ?? this.batchCode,
      orderCode: orderCode ?? this.orderCode,
      machineCode: machineCode ?? this.machineCode,
      unitCount: unitCount ?? this.unitCount,
      riskScore: riskScore ?? this.riskScore,
      status: status ?? this.status,
      flaggedReason: flaggedReason is String?
          ? flaggedReason
          : this.flaggedReason,
      inspectionNote: inspectionNote is String?
          ? inspectionNote
          : this.inspectionNote,
      inspectedBy: inspectedBy is String? ? inspectedBy : this.inspectedBy,
      inspectedAt: inspectedAt is _isc.UndefinedSentinel
          ? this.inspectedAt
          : inspectedAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
