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
import 'package:factorymind_client/src/protocol/protocol.dart' as _ifr2x2ar;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'simulation_run.dart' as _isxawg7j;

abstract class EvaluationReportDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EvaluationReportDto._({
    required this.scenarioKey,
    required this.seed,
    required this.generatedAt,
    required this.runs,
    required this.csvContent,
    required this.jsonContent,
    required this.summary,
  });

  factory EvaluationReportDto({
    required String scenarioKey,
    required int seed,
    required DateTime generatedAt,
    required List<_isxawg7j.SimulationRun> runs,
    required String csvContent,
    required String jsonContent,
    required String summary,
  }) = _EvaluationReportDtoImpl;

  factory EvaluationReportDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return EvaluationReportDto(
      scenarioKey: jsonSerialization['scenarioKey'] as String,
      seed: jsonSerialization['seed'] as int,
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
      runs: _ifr2x2ar.Protocol().deserialize<List<_isxawg7j.SimulationRun>>(
        jsonSerialization['runs'],
      ),
      csvContent: jsonSerialization['csvContent'] as String,
      jsonContent: jsonSerialization['jsonContent'] as String,
      summary: jsonSerialization['summary'] as String,
    );
  }

  String scenarioKey;

  int seed;

  DateTime generatedAt;

  List<_isxawg7j.SimulationRun> runs;

  String csvContent;

  String jsonContent;

  String summary;

  /// Returns a shallow copy of this [EvaluationReportDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EvaluationReportDto copyWith({
    String? scenarioKey,
    int? seed,
    DateTime? generatedAt,
    List<_isxawg7j.SimulationRun>? runs,
    String? csvContent,
    String? jsonContent,
    String? summary,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EvaluationReportDto',
      'scenarioKey': scenarioKey,
      'seed': seed,
      'generatedAt': generatedAt.toJson(),
      'runs': runs.toJson(valueToJson: (v) => v.toJson()),
      'csvContent': csvContent,
      'jsonContent': jsonContent,
      'summary': summary,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EvaluationReportDto',
      'scenarioKey': scenarioKey,
      'seed': seed,
      'generatedAt': generatedAt.toJson(),
      'runs': runs.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'csvContent': csvContent,
      'jsonContent': jsonContent,
      'summary': summary,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EvaluationReportDtoImpl extends EvaluationReportDto {
  _EvaluationReportDtoImpl({
    required String scenarioKey,
    required int seed,
    required DateTime generatedAt,
    required List<_isxawg7j.SimulationRun> runs,
    required String csvContent,
    required String jsonContent,
    required String summary,
  }) : super._(
         scenarioKey: scenarioKey,
         seed: seed,
         generatedAt: generatedAt,
         runs: runs,
         csvContent: csvContent,
         jsonContent: jsonContent,
         summary: summary,
       );

  /// Returns a shallow copy of this [EvaluationReportDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EvaluationReportDto copyWith({
    String? scenarioKey,
    int? seed,
    DateTime? generatedAt,
    List<_isxawg7j.SimulationRun>? runs,
    String? csvContent,
    String? jsonContent,
    String? summary,
  }) {
    return EvaluationReportDto(
      scenarioKey: scenarioKey ?? this.scenarioKey,
      seed: seed ?? this.seed,
      generatedAt: generatedAt ?? this.generatedAt,
      runs: runs ?? this.runs.map((e0) => e0.copyWith()).toList(),
      csvContent: csvContent ?? this.csvContent,
      jsonContent: jsonContent ?? this.jsonContent,
      summary: summary ?? this.summary,
    );
  }
}
