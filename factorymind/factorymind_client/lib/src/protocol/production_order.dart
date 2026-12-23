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

abstract class ProductionOrder
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProductionOrder._({
    this.id,
    required this.factoryId,
    required this.orderCode,
    required this.productType,
    required this.quantity,
    required this.completedQty,
    required this.priority,
    required this.deadlineMinutes,
    required this.estimatedCompletionMinutes,
    required this.currentStage,
    required this.status,
    required this.progressPercent,
    this.affectedByMachine,
    required this.isUrgentDemo,
    required this.updatedAt,
  });

  factory ProductionOrder({
    int? id,
    required int factoryId,
    required String orderCode,
    required String productType,
    required int quantity,
    required int completedQty,
    required String priority,
    required double deadlineMinutes,
    required double estimatedCompletionMinutes,
    required String currentStage,
    required String status,
    required double progressPercent,
    String? affectedByMachine,
    required bool isUrgentDemo,
    required DateTime updatedAt,
  }) = _ProductionOrderImpl;

  factory ProductionOrder.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProductionOrder(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      orderCode: jsonSerialization['orderCode'] as String,
      productType: jsonSerialization['productType'] as String,
      quantity: jsonSerialization['quantity'] as int,
      completedQty: jsonSerialization['completedQty'] as int,
      priority: jsonSerialization['priority'] as String,
      deadlineMinutes: (jsonSerialization['deadlineMinutes'] as num).toDouble(),
      estimatedCompletionMinutes:
          (jsonSerialization['estimatedCompletionMinutes'] as num).toDouble(),
      currentStage: jsonSerialization['currentStage'] as String,
      status: jsonSerialization['status'] as String,
      progressPercent: (jsonSerialization['progressPercent'] as num).toDouble(),
      affectedByMachine: jsonSerialization['affectedByMachine'] as String?,
      isUrgentDemo: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isUrgentDemo'],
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

  String orderCode;

  String productType;

  int quantity;

  int completedQty;

  String priority;

  double deadlineMinutes;

  double estimatedCompletionMinutes;

  String currentStage;

  String status;

  double progressPercent;

  String? affectedByMachine;

  bool isUrgentDemo;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ProductionOrder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProductionOrder copyWith({
    int? id,
    int? factoryId,
    String? orderCode,
    String? productType,
    int? quantity,
    int? completedQty,
    String? priority,
    double? deadlineMinutes,
    double? estimatedCompletionMinutes,
    String? currentStage,
    String? status,
    double? progressPercent,
    String? affectedByMachine,
    bool? isUrgentDemo,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProductionOrder',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'productType': productType,
      'quantity': quantity,
      'completedQty': completedQty,
      'priority': priority,
      'deadlineMinutes': deadlineMinutes,
      'estimatedCompletionMinutes': estimatedCompletionMinutes,
      'currentStage': currentStage,
      'status': status,
      'progressPercent': progressPercent,
      if (affectedByMachine != null) 'affectedByMachine': affectedByMachine,
      'isUrgentDemo': isUrgentDemo,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProductionOrder',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'orderCode': orderCode,
      'productType': productType,
      'quantity': quantity,
      'completedQty': completedQty,
      'priority': priority,
      'deadlineMinutes': deadlineMinutes,
      'estimatedCompletionMinutes': estimatedCompletionMinutes,
      'currentStage': currentStage,
      'status': status,
      'progressPercent': progressPercent,
      if (affectedByMachine != null) 'affectedByMachine': affectedByMachine,
      'isUrgentDemo': isUrgentDemo,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProductionOrderImpl extends ProductionOrder {
  _ProductionOrderImpl({
    int? id,
    required int factoryId,
    required String orderCode,
    required String productType,
    required int quantity,
    required int completedQty,
    required String priority,
    required double deadlineMinutes,
    required double estimatedCompletionMinutes,
    required String currentStage,
    required String status,
    required double progressPercent,
    String? affectedByMachine,
    required bool isUrgentDemo,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         orderCode: orderCode,
         productType: productType,
         quantity: quantity,
         completedQty: completedQty,
         priority: priority,
         deadlineMinutes: deadlineMinutes,
         estimatedCompletionMinutes: estimatedCompletionMinutes,
         currentStage: currentStage,
         status: status,
         progressPercent: progressPercent,
         affectedByMachine: affectedByMachine,
         isUrgentDemo: isUrgentDemo,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ProductionOrder]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProductionOrder copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? orderCode,
    String? productType,
    int? quantity,
    int? completedQty,
    String? priority,
    double? deadlineMinutes,
    double? estimatedCompletionMinutes,
    String? currentStage,
    String? status,
    double? progressPercent,
    Object? affectedByMachine = _Undefined,
    bool? isUrgentDemo,
    DateTime? updatedAt,
  }) {
    return ProductionOrder(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      orderCode: orderCode ?? this.orderCode,
      productType: productType ?? this.productType,
      quantity: quantity ?? this.quantity,
      completedQty: completedQty ?? this.completedQty,
      priority: priority ?? this.priority,
      deadlineMinutes: deadlineMinutes ?? this.deadlineMinutes,
      estimatedCompletionMinutes:
          estimatedCompletionMinutes ?? this.estimatedCompletionMinutes,
      currentStage: currentStage ?? this.currentStage,
      status: status ?? this.status,
      progressPercent: progressPercent ?? this.progressPercent,
      affectedByMachine: affectedByMachine is String?
          ? affectedByMachine
          : this.affectedByMachine,
      isUrgentDemo: isUrgentDemo ?? this.isUrgentDemo,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
