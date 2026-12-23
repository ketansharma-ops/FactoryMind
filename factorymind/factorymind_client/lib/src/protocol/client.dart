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
import 'dart:async' as _ida;
import 'package:factorymind_client/src/protocol/action_result_dto.dart'
    as _i7naib3a;
import 'package:factorymind_client/src/protocol/ai_status_dto.dart'
    as _ifr829at;
import 'package:factorymind_client/src/protocol/audit_event.dart' as _i35zouxv;
import 'package:factorymind_client/src/protocol/dashboard_snapshot_dto.dart'
    as _iv5pfuwy;
import 'package:factorymind_client/src/protocol/evaluation_report_dto.dart'
    as _i0rji3fq;
import 'package:factorymind_client/src/protocol/factory.dart' as _igt4i1ak;
import 'package:factorymind_client/src/protocol/greetings/greeting.dart'
    as _ik64ywcl;
import 'package:factorymind_client/src/protocol/impact_graph_result_dto.dart'
    as _i3t9ptjw;
import 'package:factorymind_client/src/protocol/inventory_item.dart'
    as _izklrpyq;
import 'package:factorymind_client/src/protocol/production_order.dart'
    as _ip57aiij;
import 'package:factorymind_client/src/protocol/recovery_plan.dart'
    as _izkkup7h;
import 'package:factorymind_client/src/protocol/score_weights_dto.dart'
    as _i6wnrmgf;
import 'package:factorymind_client/src/protocol/session_bootstrap_dto.dart'
    as _iy9i107b;
import 'package:factorymind_client/src/protocol/telemetry_reading.dart'
    as _ifpkta6t;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Typed Serverpod RPC Endpoint exposing all FactoryMind operations with
/// strict session isolation, validation, and supervisor authorization gates.
/// {@category Endpoint}
class EndpointFactory extends _isc.EndpointRef {
  EndpointFactory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'factory';

  /// Creates or resumes an isolated judge demo session.
  _ida.Future<_iy9i107b.SessionBootstrapDto> bootstrapSession(
    String? existingToken,
    String? displayLabel,
  ) => caller.callServerEndpoint<_iy9i107b.SessionBootstrapDto>(
    'factory',
    'bootstrapSession',
    {
      'existingToken': existingToken,
      'displayLabel': displayLabel,
    },
  );

  /// Returns a consolidated, zero-N+1 snapshot for the dashboard & views.
  _ida.Future<_iv5pfuwy.DashboardSnapshotDto> getDashboard(
    String sessionToken,
  ) => caller.callServerEndpoint<_iv5pfuwy.DashboardSnapshotDto>(
    'factory',
    'getDashboard',
    {'sessionToken': sessionToken},
  );

  /// Fetches downsampled telemetry history for a specific machine (or all).
  _ida.Future<List<_ifpkta6t.TelemetryReading>> getTelemetry(
    String sessionToken,
    String machineCode,
    int limit,
  ) => caller.callServerEndpoint<List<_ifpkta6t.TelemetryReading>>(
    'factory',
    'getTelemetry',
    {
      'sessionToken': sessionToken,
      'machineCode': machineCode,
      'limit': limit,
    },
  );

  /// Advances the discrete-event factory simulation clock.
  _ida.Future<_iv5pfuwy.DashboardSnapshotDto> stepSimulation(
    String sessionToken,
    int ticks,
  ) => caller.callServerEndpoint<_iv5pfuwy.DashboardSnapshotDto>(
    'factory',
    'stepSimulation',
    {
      'sessionToken': sessionToken,
      'ticks': ticks,
    },
  );

  /// Toggles play/pause, speed multiplier, seed, or LLM assistance preference.
  _ida.Future<_igt4i1ak.Factory> updateSettings(
    String sessionToken,
    bool? isRunning,
    double? speedMultiplier,
    int? seed,
    bool? llmEnabled,
    String? activeRole,
  ) => caller.callServerEndpoint<_igt4i1ak.Factory>(
    'factory',
    'updateSettings',
    {
      'sessionToken': sessionToken,
      'isRunning': isRunning,
      'speedMultiplier': speedMultiplier,
      'seed': seed,
      'llmEnabled': llmEnabled,
      'activeRole': activeRole,
    },
  );

  /// Resets the isolated demo factory cleanly (does NOT touch other visitors).
  _ida.Future<_iv5pfuwy.DashboardSnapshotDto> resetFactory(
    String sessionToken,
    int? newSeed,
  ) => caller.callServerEndpoint<_iv5pfuwy.DashboardSnapshotDto>(
    'factory',
    'resetFactory',
    {
      'sessionToken': sessionToken,
      'newSeed': newSeed,
    },
  );

  /// Injects a fault into a machine and runs the complete 5-agent workflow.
  _ida.Future<_i7naib3a.ActionResultDto> injectFault(
    String sessionToken,
    String machineCode,
    String faultType,
    bool depletePartForShortage,
  ) => caller.callServerEndpoint<_i7naib3a.ActionResultDto>(
    'factory',
    'injectFault',
    {
      'sessionToken': sessionToken,
      'machineCode': machineCode,
      'faultType': faultType,
      'depletePartForShortage': depletePartForShortage,
    },
  );

  /// Launches a one-click hackathon demo scenario.
  _ida.Future<_i7naib3a.ActionResultDto> launchScenario(
    String sessionToken,
    String scenarioKey,
  ) => caller.callServerEndpoint<_i7naib3a.ActionResultDto>(
    'factory',
    'launchScenario',
    {
      'sessionToken': sessionToken,
      'scenarioKey': scenarioKey,
    },
  );

  /// Computes cascading impact graph (BFS/DFS/topological) from any machine node.
  _ida.Future<_i3t9ptjw.ImpactGraphResultDto> getImpactGraph(
    String sessionToken,
    String sourceMachineCode,
  ) => caller.callServerEndpoint<_i3t9ptjw.ImpactGraphResultDto>(
    'factory',
    'getImpactGraph',
    {
      'sessionToken': sessionToken,
      'sourceMachineCode': sourceMachineCode,
    },
  );

  /// Adjusts normalized scoring weights and re-ranks feasible recovery plans.
  _ida.Future<List<_izkkup7h.RecoveryPlan>> rerankPlans(
    String sessionToken,
    _i6wnrmgf.ScoreWeightsDto weights,
    String? incidentCode,
  ) => caller.callServerEndpoint<List<_izkkup7h.RecoveryPlan>>(
    'factory',
    'rerankPlans',
    {
      'sessionToken': sessionToken,
      'weights': weights,
      'incidentCode': incidentCode,
    },
  );

  /// Supervisor approval, rejection, revision request, or transactional execution.
  _ida.Future<_i7naib3a.ActionResultDto> submitApprovalDecision(
    String sessionToken,
    String incidentCode,
    String planCode,
    String decision,
    String reason,
  ) => caller.callServerEndpoint<_i7naib3a.ActionResultDto>(
    'factory',
    'submitApprovalDecision',
    {
      'sessionToken': sessionToken,
      'incidentCode': incidentCode,
      'planCode': planCode,
      'decision': decision,
      'reason': reason,
    },
  );

  /// Creates a simulated production order and queues its operations.
  _ida.Future<_ip57aiij.ProductionOrder> createOrder(
    String sessionToken,
    String productType,
    int quantity,
    String priority,
    double deadlineMinutes,
  ) => caller.callServerEndpoint<_ip57aiij.ProductionOrder>(
    'factory',
    'createOrder',
    {
      'sessionToken': sessionToken,
      'productType': productType,
      'quantity': quantity,
      'priority': priority,
      'deadlineMinutes': deadlineMinutes,
    },
  );

  /// Updates an order's priority.
  _ida.Future<_ip57aiij.ProductionOrder> updateOrderPriority(
    String sessionToken,
    String orderCode,
    String priority,
  ) => caller.callServerEndpoint<_ip57aiij.ProductionOrder>(
    'factory',
    'updateOrderPriority',
    {
      'sessionToken': sessionToken,
      'orderCode': orderCode,
      'priority': priority,
    },
  );

  /// Restocks or adjusts spare-part quantity (never allowing negative stock).
  _ida.Future<_izklrpyq.InventoryItem> adjustInventoryStock(
    String sessionToken,
    String sku,
    int deltaQty,
  ) => caller.callServerEndpoint<_izklrpyq.InventoryItem>(
    'factory',
    'adjustInventoryStock',
    {
      'sessionToken': sessionToken,
      'sku': sku,
      'deltaQty': deltaQty,
    },
  );

  /// Performs simulated quality inspection, quarantine, rework, or release gate check.
  _ida.Future<_i7naib3a.ActionResultDto> updateQualityBatch(
    String sessionToken,
    String batchCode,
    String action,
    String note,
  ) => caller.callServerEndpoint<_i7naib3a.ActionResultDto>(
    'factory',
    'updateQualityBatch',
    {
      'sessionToken': sessionToken,
      'batchCode': batchCode,
      'action': action,
      'note': note,
    },
  );

  /// Paginated, filterable audit event query.
  _ida.Future<List<_i35zouxv.AuditEvent>> getAuditEvents(
    String sessionToken,
    String? eventType,
    String? incidentCode,
    int limit,
    int offset,
  ) => caller.callServerEndpoint<List<_i35zouxv.AuditEvent>>(
    'factory',
    'getAuditEvents',
    {
      'sessionToken': sessionToken,
      'eventType': eventType,
      'incidentCode': incidentCode,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Runs identical seeded 3-strategy evaluation benchmark (Reactive vs Fixed-Rule vs FactoryMind).
  _ida.Future<_i0rji3fq.EvaluationReportDto> runEvaluationBenchmark(
    String sessionToken,
    String scenarioKey,
  ) => caller.callServerEndpoint<_i0rji3fq.EvaluationReportDto>(
    'factory',
    'runEvaluationBenchmark',
    {
      'sessionToken': sessionToken,
      'scenarioKey': scenarioKey,
    },
  );

  /// Lightweight health probe for Serverpod Cloud verification.
  _ida.Future<_ifr829at.AiStatusDto> getHealth() =>
      caller.callServerEndpoint<_ifr829at.AiStatusDto>(
        'factory',
        'getHealth',
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_ik64ywcl.Greeting> hello(String name) =>
      caller.callServerEndpoint<_ik64ywcl.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointFactory factory = EndpointFactory(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'factory': factory,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
