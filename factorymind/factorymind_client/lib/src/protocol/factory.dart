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

abstract class Factory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Factory._({
    this.id,
    required this.name,
    required this.code,
    required this.seed,
    required this.simTick,
    required this.simMinutes,
    required this.isRunning,
    required this.speedMultiplier,
    required this.stateVersion,
    required this.weightDowntime,
    required this.weightCost,
    required this.weightDelay,
    required this.weightThroughput,
    required this.weightQuality,
    this.activeScenarioKey,
    required this.llmEnabled,
    required this.updatedAt,
  });

  factory Factory({
    int? id,
    required String name,
    required String code,
    required int seed,
    required int simTick,
    required double simMinutes,
    required bool isRunning,
    required double speedMultiplier,
    required int stateVersion,
    required double weightDowntime,
    required double weightCost,
    required double weightDelay,
    required double weightThroughput,
    required double weightQuality,
    String? activeScenarioKey,
    required bool llmEnabled,
    required DateTime updatedAt,
  }) = _FactoryImpl;

  factory Factory.fromJson(Map<String, dynamic> jsonSerialization) {
    return Factory(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      code: jsonSerialization['code'] as String,
      seed: jsonSerialization['seed'] as int,
      simTick: jsonSerialization['simTick'] as int,
      simMinutes: (jsonSerialization['simMinutes'] as num).toDouble(),
      isRunning: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isRunning'],
      ),
      speedMultiplier: (jsonSerialization['speedMultiplier'] as num).toDouble(),
      stateVersion: jsonSerialization['stateVersion'] as int,
      weightDowntime: (jsonSerialization['weightDowntime'] as num).toDouble(),
      weightCost: (jsonSerialization['weightCost'] as num).toDouble(),
      weightDelay: (jsonSerialization['weightDelay'] as num).toDouble(),
      weightThroughput: (jsonSerialization['weightThroughput'] as num)
          .toDouble(),
      weightQuality: (jsonSerialization['weightQuality'] as num).toDouble(),
      activeScenarioKey: jsonSerialization['activeScenarioKey'] as String?,
      llmEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['llmEnabled'],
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

  String name;

  String code;

  int seed;

  int simTick;

  double simMinutes;

  bool isRunning;

  double speedMultiplier;

  int stateVersion;

  double weightDowntime;

  double weightCost;

  double weightDelay;

  double weightThroughput;

  double weightQuality;

  String? activeScenarioKey;

  bool llmEnabled;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Factory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Factory copyWith({
    int? id,
    String? name,
    String? code,
    int? seed,
    int? simTick,
    double? simMinutes,
    bool? isRunning,
    double? speedMultiplier,
    int? stateVersion,
    double? weightDowntime,
    double? weightCost,
    double? weightDelay,
    double? weightThroughput,
    double? weightQuality,
    String? activeScenarioKey,
    bool? llmEnabled,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Factory',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'seed': seed,
      'simTick': simTick,
      'simMinutes': simMinutes,
      'isRunning': isRunning,
      'speedMultiplier': speedMultiplier,
      'stateVersion': stateVersion,
      'weightDowntime': weightDowntime,
      'weightCost': weightCost,
      'weightDelay': weightDelay,
      'weightThroughput': weightThroughput,
      'weightQuality': weightQuality,
      if (activeScenarioKey != null) 'activeScenarioKey': activeScenarioKey,
      'llmEnabled': llmEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Factory',
      if (id != null) 'id': id,
      'name': name,
      'code': code,
      'seed': seed,
      'simTick': simTick,
      'simMinutes': simMinutes,
      'isRunning': isRunning,
      'speedMultiplier': speedMultiplier,
      'stateVersion': stateVersion,
      'weightDowntime': weightDowntime,
      'weightCost': weightCost,
      'weightDelay': weightDelay,
      'weightThroughput': weightThroughput,
      'weightQuality': weightQuality,
      if (activeScenarioKey != null) 'activeScenarioKey': activeScenarioKey,
      'llmEnabled': llmEnabled,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FactoryImpl extends Factory {
  _FactoryImpl({
    int? id,
    required String name,
    required String code,
    required int seed,
    required int simTick,
    required double simMinutes,
    required bool isRunning,
    required double speedMultiplier,
    required int stateVersion,
    required double weightDowntime,
    required double weightCost,
    required double weightDelay,
    required double weightThroughput,
    required double weightQuality,
    String? activeScenarioKey,
    required bool llmEnabled,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         name: name,
         code: code,
         seed: seed,
         simTick: simTick,
         simMinutes: simMinutes,
         isRunning: isRunning,
         speedMultiplier: speedMultiplier,
         stateVersion: stateVersion,
         weightDowntime: weightDowntime,
         weightCost: weightCost,
         weightDelay: weightDelay,
         weightThroughput: weightThroughput,
         weightQuality: weightQuality,
         activeScenarioKey: activeScenarioKey,
         llmEnabled: llmEnabled,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Factory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Factory copyWith({
    Object? id = _Undefined,
    String? name,
    String? code,
    int? seed,
    int? simTick,
    double? simMinutes,
    bool? isRunning,
    double? speedMultiplier,
    int? stateVersion,
    double? weightDowntime,
    double? weightCost,
    double? weightDelay,
    double? weightThroughput,
    double? weightQuality,
    Object? activeScenarioKey = _Undefined,
    bool? llmEnabled,
    DateTime? updatedAt,
  }) {
    return Factory(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      seed: seed ?? this.seed,
      simTick: simTick ?? this.simTick,
      simMinutes: simMinutes ?? this.simMinutes,
      isRunning: isRunning ?? this.isRunning,
      speedMultiplier: speedMultiplier ?? this.speedMultiplier,
      stateVersion: stateVersion ?? this.stateVersion,
      weightDowntime: weightDowntime ?? this.weightDowntime,
      weightCost: weightCost ?? this.weightCost,
      weightDelay: weightDelay ?? this.weightDelay,
      weightThroughput: weightThroughput ?? this.weightThroughput,
      weightQuality: weightQuality ?? this.weightQuality,
      activeScenarioKey: activeScenarioKey is String?
          ? activeScenarioKey
          : this.activeScenarioKey,
      llmEnabled: llmEnabled ?? this.llmEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
