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

abstract class MaintenanceTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaintenanceTicket._({
    this.id,
    required this.factoryId,
    required this.ticketCode,
    required this.machineCode,
    this.incidentCode,
    required this.issueSummary,
    required this.rootCause,
    this.requiredPartSku,
    required this.requiredPartQty,
    required this.estimatedMinutes,
    required this.estimatedCost,
    required this.status,
    required this.createdAt,
    this.completedAt,
  });

  factory MaintenanceTicket({
    int? id,
    required int factoryId,
    required String ticketCode,
    required String machineCode,
    String? incidentCode,
    required String issueSummary,
    required String rootCause,
    String? requiredPartSku,
    required int requiredPartQty,
    required double estimatedMinutes,
    required double estimatedCost,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) = _MaintenanceTicketImpl;

  factory MaintenanceTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaintenanceTicket(
      id: jsonSerialization['id'] as int?,
      factoryId: jsonSerialization['factoryId'] as int,
      ticketCode: jsonSerialization['ticketCode'] as String,
      machineCode: jsonSerialization['machineCode'] as String,
      incidentCode: jsonSerialization['incidentCode'] as String?,
      issueSummary: jsonSerialization['issueSummary'] as String,
      rootCause: jsonSerialization['rootCause'] as String,
      requiredPartSku: jsonSerialization['requiredPartSku'] as String?,
      requiredPartQty: jsonSerialization['requiredPartQty'] as int,
      estimatedMinutes: (jsonSerialization['estimatedMinutes'] as num)
          .toDouble(),
      estimatedCost: (jsonSerialization['estimatedCost'] as num).toDouble(),
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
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

  String ticketCode;

  String machineCode;

  String? incidentCode;

  String issueSummary;

  String rootCause;

  String? requiredPartSku;

  int requiredPartQty;

  double estimatedMinutes;

  double estimatedCost;

  String status;

  DateTime createdAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [MaintenanceTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaintenanceTicket copyWith({
    int? id,
    int? factoryId,
    String? ticketCode,
    String? machineCode,
    String? incidentCode,
    String? issueSummary,
    String? rootCause,
    String? requiredPartSku,
    int? requiredPartQty,
    double? estimatedMinutes,
    double? estimatedCost,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaintenanceTicket',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'ticketCode': ticketCode,
      'machineCode': machineCode,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'issueSummary': issueSummary,
      'rootCause': rootCause,
      if (requiredPartSku != null) 'requiredPartSku': requiredPartSku,
      'requiredPartQty': requiredPartQty,
      'estimatedMinutes': estimatedMinutes,
      'estimatedCost': estimatedCost,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaintenanceTicket',
      if (id != null) 'id': id,
      'factoryId': factoryId,
      'ticketCode': ticketCode,
      'machineCode': machineCode,
      if (incidentCode != null) 'incidentCode': incidentCode,
      'issueSummary': issueSummary,
      'rootCause': rootCause,
      if (requiredPartSku != null) 'requiredPartSku': requiredPartSku,
      'requiredPartQty': requiredPartQty,
      'estimatedMinutes': estimatedMinutes,
      'estimatedCost': estimatedCost,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaintenanceTicketImpl extends MaintenanceTicket {
  _MaintenanceTicketImpl({
    int? id,
    required int factoryId,
    required String ticketCode,
    required String machineCode,
    String? incidentCode,
    required String issueSummary,
    required String rootCause,
    String? requiredPartSku,
    required int requiredPartQty,
    required double estimatedMinutes,
    required double estimatedCost,
    required String status,
    required DateTime createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         factoryId: factoryId,
         ticketCode: ticketCode,
         machineCode: machineCode,
         incidentCode: incidentCode,
         issueSummary: issueSummary,
         rootCause: rootCause,
         requiredPartSku: requiredPartSku,
         requiredPartQty: requiredPartQty,
         estimatedMinutes: estimatedMinutes,
         estimatedCost: estimatedCost,
         status: status,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [MaintenanceTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaintenanceTicket copyWith({
    Object? id = _Undefined,
    int? factoryId,
    String? ticketCode,
    String? machineCode,
    Object? incidentCode = _Undefined,
    String? issueSummary,
    String? rootCause,
    Object? requiredPartSku = _Undefined,
    int? requiredPartQty,
    double? estimatedMinutes,
    double? estimatedCost,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return MaintenanceTicket(
      id: id is int? ? id : this.id,
      factoryId: factoryId ?? this.factoryId,
      ticketCode: ticketCode ?? this.ticketCode,
      machineCode: machineCode ?? this.machineCode,
      incidentCode: incidentCode is String? ? incidentCode : this.incidentCode,
      issueSummary: issueSummary ?? this.issueSummary,
      rootCause: rootCause ?? this.rootCause,
      requiredPartSku: requiredPartSku is String?
          ? requiredPartSku
          : this.requiredPartSku,
      requiredPartQty: requiredPartQty ?? this.requiredPartQty,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
