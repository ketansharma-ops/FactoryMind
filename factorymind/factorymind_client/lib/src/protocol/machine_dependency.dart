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

abstract class MachineDependency
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MachineDependency._({
    this.id,
    required this.factoryId,
    required this.fromMachineCode,
    required this.toMachineCode,
    required this.dependencyType,
    required this.speedFactor,
    required this.isActive,
  });

  factory MachineDependency({
    int? id,
    required int factoryId,
    required String fromMachineCode,
    required String toMachineCode,
    required String dependencyType,
    required double speedFactor,
    required bool isActive,
  }) = _MachineDependencyImpl;

  factory MachineDependency.fromJson(Map<String, dynamic> jsonSerialization) {
    return MachineDependency(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      fromMachineCode: jsonSerialization['fromMachineCode'] as String,
      toMachineCode: jsonSerialization['toMachineCode'] as String,
      dependencyType: jsonSerialization['dependencyType'] as String,
      speedFactor: (jsonSerialization['speedFactor'] as num).toDouble(),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int factoryId;

  String fromMachineCode;

  String toMachineCode;

  String dependencyType;

  double speedFactor;

  bool isActive;

  /// Returns a shallow copy of this [MachineDependency]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MachineDependency copyWith({
    int? id,
    int? factoryId,
    String? fromMachineCode,
    String? toMachineCode,
    String? dependencyType,
    double? speedFactor,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MachineDependency',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'fromMachineCode': fromMachineCode,
      'toMachineCode': toMachineCode,
      'dependencyType': dependencyType,
      'speedFactor': speedFactor,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MachineDependency',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'fromMachineCode': fromMachineCode,
      'toMachineCode': toMachineCode,
      'dependencyType': dependencyType,
      'speedFactor': speedFactor,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MachineDependencyImpl extends MachineDependency {
  _MachineDependencyImpl({
    int? id,
    required int factoryId,
    required String fromMachineCode,
    required String toMachineCode,
    required String dependencyType,
    required double speedFactor,
    required bool isActive,
  }) : super._(
         id: id,
         factoryId: factoryId,
         fromMachineCode: fromMachineCode,
         toMachineCode: toMachineCode,
         dependencyType: dependencyType,
         speedFactor: speedFactor,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [MachineDependency]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MachineDependency copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? fromMachineCode,
    String? toMachineCode,
    String? dependencyType,
    double? speedFactor,
    bool? isActive,
  }) {
    return MachineDependency(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      fromMachineCode: fromMachineCode ?? this.fromMachineCode,
      toMachineCode: toMachineCode ?? this.toMachineCode,
      dependencyType: dependencyType ?? this.dependencyType,
      speedFactor: speedFactor ?? this.speedFactor,
      isActive: isActive ?? this.isActive,
    );
  }
}
