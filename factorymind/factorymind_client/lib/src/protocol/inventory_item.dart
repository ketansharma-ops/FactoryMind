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

abstract class InventoryItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InventoryItem._({
    this.id,
    required this.factoryId,
    required this.sku,
    required this.name,
    required this.category,
    required this.compatibleMachines,
    required this.availableQty,
    required this.reservedQty,
    required this.minThreshold,
    required this.unitCost,
    required this.leadTimeMinutes,
    this.alternativeSku,
    required this.updatedAt,
  });

  factory InventoryItem({
    int? id,
    required int factoryId,
    required String sku,
    required String name,
    required String category,
    required String compatibleMachines,
    required int availableQty,
    required int reservedQty,
    required int minThreshold,
    required double unitCost,
    required int leadTimeMinutes,
    String? alternativeSku,
    required DateTime updatedAt,
  }) = _InventoryItemImpl;

  factory InventoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return InventoryItem(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      sku: jsonSerialization['sku'] as String,
      name: jsonSerialization['name'] as String,
      category: jsonSerialization['category'] as String,
      compatibleMachines: jsonSerialization['compatibleMachines'] as String,
      availableQty: jsonSerialization['availableQty'] as int,
      reservedQty: jsonSerialization['reservedQty'] as int,
      minThreshold: jsonSerialization['minThreshold'] as int,
      unitCost: (jsonSerialization['unitCost'] as num).toDouble(),
      leadTimeMinutes: jsonSerialization['leadTimeMinutes'] as int,
      alternativeSku: jsonSerialization['alternativeSku'] as String?,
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

  String sku;

  String name;

  String category;

  String compatibleMachines;

  int availableQty;

  int reservedQty;

  int minThreshold;

  double unitCost;

  int leadTimeMinutes;

  String? alternativeSku;

  DateTime updatedAt;

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InventoryItem copyWith({
    int? id,
    int? factoryId,
    String? sku,
    String? name,
    String? category,
    String? compatibleMachines,
    int? availableQty,
    int? reservedQty,
    int? minThreshold,
    double? unitCost,
    int? leadTimeMinutes,
    String? alternativeSku,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'sku': sku,
      'name': name,
      'category': category,
      'compatibleMachines': compatibleMachines,
      'availableQty': availableQty,
      'reservedQty': reservedQty,
      'minThreshold': minThreshold,
      'unitCost': unitCost,
      'leadTimeMinutes': leadTimeMinutes,
      if (alternativeSku != null) 'alternativeSku': alternativeSku,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InventoryItem',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'sku': sku,
      'name': name,
      'category': category,
      'compatibleMachines': compatibleMachines,
      'availableQty': availableQty,
      'reservedQty': reservedQty,
      'minThreshold': minThreshold,
      'unitCost': unitCost,
      'leadTimeMinutes': leadTimeMinutes,
      if (alternativeSku != null) 'alternativeSku': alternativeSku,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InventoryItemImpl extends InventoryItem {
  _InventoryItemImpl({
    int? id,
    required int factoryId,
    required String sku,
    required String name,
    required String category,
    required String compatibleMachines,
    required int availableQty,
    required int reservedQty,
    required int minThreshold,
    required double unitCost,
    required int leadTimeMinutes,
    String? alternativeSku,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         sku: sku,
         name: name,
         category: category,
         compatibleMachines: compatibleMachines,
         availableQty: availableQty,
         reservedQty: reservedQty,
         minThreshold: minThreshold,
         unitCost: unitCost,
         leadTimeMinutes: leadTimeMinutes,
         alternativeSku: alternativeSku,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [InventoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InventoryItem copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? sku,
    String? name,
    String? category,
    String? compatibleMachines,
    int? availableQty,
    int? reservedQty,
    int? minThreshold,
    double? unitCost,
    int? leadTimeMinutes,
    Object? alternativeSku = _Undefined,
    DateTime? updatedAt,
  }) {
    return InventoryItem(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      category: category ?? this.category,
      compatibleMachines: compatibleMachines ?? this.compatibleMachines,
      availableQty: availableQty ?? this.availableQty,
      reservedQty: reservedQty ?? this.reservedQty,
      minThreshold: minThreshold ?? this.minThreshold,
      unitCost: unitCost ?? this.unitCost,
      leadTimeMinutes: leadTimeMinutes ?? this.leadTimeMinutes,
      alternativeSku: alternativeSku is String?
          ? alternativeSku
          : this.alternativeSku,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
