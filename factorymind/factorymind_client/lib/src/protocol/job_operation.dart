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

abstract class JobOperation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JobOperation._({
    this.id,
    required this.factoryId,
    required this.orderCode,
    required this.sequenceIndex,
    required this.operationName,
    required this.requiredType,
    required this.assignedMachineCode,
    this.backupMachineCode,
    required this.durationMinutes,
    required this.remainingMinutes,
    required this.status,
    required this.batchCode,
  });

  factory JobOperation({
    int? id,
    required int factoryId,
    required String orderCode,
    required int sequenceIndex,
    required String operationName,
    required String requiredType,
    required String assignedMachineCode,
    String? backupMachineCode,
    required double durationMinutes,
    required double remainingMinutes,
    required String status,
    required String batchCode,
  }) = _JobOperationImpl;

  factory JobOperation.fromJson(Map<String, dynamic> jsonSerialization) {
    return JobOperation(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      orderCode: jsonSerialization['orderCode'] as String,
      sequenceIndex: jsonSerialization['sequenceIndex'] as int,
      operationName: jsonSerialization['operationName'] as String,
      requiredType: jsonSerialization['requiredType'] as String,
      assignedMachineCode: jsonSerialization['assignedMachineCode'] as String,
      backupMachineCode: jsonSerialization['backupMachineCode'] as String?,
      durationMinutes: (jsonSerialization['durationMinutes'] as num).toDouble(),
      remainingMinutes: (jsonSerialization['remainingMinutes'] as num)
          .toDouble(),
      status: jsonSerialization['status'] as String,
      batchCode: jsonSerialization['batchCode'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int factoryId;

  String orderCode;

  int sequenceIndex;

  String operationName;

  String requiredType;

  String assignedMachineCode;

  String? backupMachineCode;

  double durationMinutes;

  double remainingMinutes;

  String status;

  String batchCode;

  /// Returns a shallow copy of this [JobOperation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JobOperation copyWith({
    int? id,
    int? factoryId,
    String? orderCode,
    int? sequenceIndex,
    String? operationName,
    String? requiredType,
    String? assignedMachineCode,
    String? backupMachineCode,
    double? durationMinutes,
    double? remainingMinutes,
    String? status,
    String? batchCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JobOperation',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'sequenceIndex': sequenceIndex,
      'operationName': operationName,
      'requiredType': requiredType,
      'assignedMachineCode': assignedMachineCode,
      if (backupMachineCode != null) 'backupMachineCode': backupMachineCode,
      'durationMinutes': durationMinutes,
      'remainingMinutes': remainingMinutes,
      'status': status,
      'batchCode': batchCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JobOperation',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'sequenceIndex': sequenceIndex,
      'operationName': operationName,
      'requiredType': requiredType,
      'assignedMachineCode': assignedMachineCode,
      if (backupMachineCode != null) 'backupMachineCode': backupMachineCode,
      'durationMinutes': durationMinutes,
      'remainingMinutes': remainingMinutes,
      'status': status,
      'batchCode': batchCode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JobOperationImpl extends JobOperation {
  _JobOperationImpl({
    int? id,
    required int factoryId,
    required String orderCode,
    required int sequenceIndex,
    required String operationName,
    required String requiredType,
    required String assignedMachineCode,
    String? backupMachineCode,
    required double durationMinutes,
    required double remainingMinutes,
    required String status,
    required String batchCode,
  }) : super._(
         id: id,
         factoryId: factoryId,
         orderCode: orderCode,
         sequenceIndex: sequenceIndex,
         operationName: operationName,
         requiredType: requiredType,
         assignedMachineCode: assignedMachineCode,
         backupMachineCode: backupMachineCode,
         durationMinutes: durationMinutes,
         remainingMinutes: remainingMinutes,
         status: status,
         batchCode: batchCode,
       );

  /// Returns a shallow copy of this [JobOperation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JobOperation copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? orderCode,
    int? sequenceIndex,
    String? operationName,
    String? requiredType,
    String? assignedMachineCode,
    Object? backupMachineCode = _Undefined,
    double? durationMinutes,
    double? remainingMinutes,
    String? status,
    String? batchCode,
  }) {
    return JobOperation(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      orderCode: orderCode ?? this.orderCode,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
      operationName: operationName ?? this.operationName,
      requiredType: requiredType ?? this.requiredType,
      assignedMachineCode: assignedMachineCode ?? this.assignedMachineCode,
      backupMachineCode: backupMachineCode is String?
          ? backupMachineCode
          : this.backupMachineCode,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      remainingMinutes: remainingMinutes ?? this.remainingMinutes,
      status: status ?? this.status,
      batchCode: batchCode ?? this.batchCode,
    );
  }
}
