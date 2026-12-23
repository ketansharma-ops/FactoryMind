import 'dart:async';
import 'package:factorymind_client/factorymind_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../client.dart';
import '../utils/token_storage.dart';

/// All 14 application views in FactoryMind.
enum FmPage {
  landing,
  overview,
  digitalTwin,
  monitoring,
  incidents,
  agents,
  recovery,
  orders,
  inventory,
  quality,
  approvals,
  audit,
  analytics,
  settings,
}

class FmAppState {
  final bool initializing;
  final bool busy;
  final String? error;
  final String? toast;
  final String? sessionToken;
  final SessionBootstrapDto? bootstrap;
  final DashboardSnapshotDto? dashboard;
  final List<TelemetryReading> selectedTelemetry;
  final String selectedMachineCode;
  final ImpactGraphResultDto? impactGraph;
  final EvaluationReportDto? evaluationReport;
  final List<AuditEvent> auditEvents;
  final String auditFilterType;
  final FmPage currentPage;
  final bool showProposedTwin;

  const FmAppState({
    this.initializing = true,
    this.busy = false,
    this.error,
    this.toast,
    this.sessionToken,
    this.bootstrap,
    this.dashboard,
    this.selectedTelemetry = const [],
    this.selectedMachineCode = 'DRL-01',
    this.impactGraph,
    this.evaluationReport,
    this.auditEvents = const [],
    this.auditFilterType = 'all',
    this.currentPage = FmPage.landing,
    this.showProposedTwin = false,
  });

  FmAppState copyWith({
    bool? initializing,
    bool? busy,
    String? error,
    bool clearError = false,
    String? toast,
    bool clearToast = false,
    String? sessionToken,
    SessionBootstrapDto? bootstrap,
    DashboardSnapshotDto? dashboard,
    List<TelemetryReading>? selectedTelemetry,
    String? selectedMachineCode,
    ImpactGraphResultDto? impactGraph,
    EvaluationReportDto? evaluationReport,
    List<AuditEvent>? auditEvents,
    String? auditFilterType,
    FmPage? currentPage,
    bool? showProposedTwin,
  }) {
    return FmAppState(
      initializing: initializing ?? this.initializing,
      busy: busy ?? this.busy,
      error: clearError ? null : (error ?? this.error),
      toast: clearToast ? null : (toast ?? this.toast),
      sessionToken: sessionToken ?? this.sessionToken,
      bootstrap: bootstrap ?? this.bootstrap,
      dashboard: dashboard ?? this.dashboard,
      selectedTelemetry: selectedTelemetry ?? this.selectedTelemetry,
      selectedMachineCode: selectedMachineCode ?? this.selectedMachineCode,
      impactGraph: impactGraph ?? this.impactGraph,
      evaluationReport: evaluationReport ?? this.evaluationReport,
      auditEvents: auditEvents ?? this.auditEvents,
      auditFilterType: auditFilterType ?? this.auditFilterType,
      currentPage: currentPage ?? this.currentPage,
      showProposedTwin: showProposedTwin ?? this.showProposedTwin,
    );
  }
}

class FactoryController extends StateNotifier<FmAppState> {
  static const _tokenPrefKey = 'factorymind_session_token_v1';
  Timer? _simTimer;
  bool _disposed = false;
  bool _tickInFlight = false;

  FactoryController() : super(const FmAppState()) {
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    try {
      final savedToken = await TokenStorage.read(_tokenPrefKey);
      final boot = await client.factory.bootstrapSession(savedToken, null);
      await TokenStorage.write(_tokenPrefKey, boot.sessionToken);

      final dash = await client.factory.getDashboard(boot.sessionToken);
      final tel = await client.factory.getTelemetry(boot.sessionToken, 'DRL-01', 40);
      final impact = await client.factory.getImpactGraph(boot.sessionToken, 'DRL-01');
      final audits = await client.factory.getAuditEvents(boot.sessionToken, null, null, 60, 0);

      if (_disposed) return;
      state = state.copyWith(
        initializing: false,
        sessionToken: boot.sessionToken,
        bootstrap: boot,
        dashboard: dash,
        selectedTelemetry: tel,
        impactGraph: impact,
        auditEvents: audits,
        clearError: true,
      );
      _syncTimer(dash.factoryState);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(
        initializing: false,
        error: 'Unable to connect to FactoryMind Serverpod backend. Please ensure the server is running.',
      );
    }
  }

  void _syncTimer(Factory f) {
    _simTimer?.cancel();
    if (!f.isRunning) return;
    final intervalMs = (5500 / f.speedMultiplier.clamp(0.5, 4.0)).round().clamp(1600, 10000);
    _simTimer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (!_disposed && !state.busy && !_tickInFlight && state.currentPage != FmPage.landing) {
        stepSimulation(1, silent: true);
      }
    });
  }

  void navigateTo(FmPage page) {
    state = state.copyWith(currentPage: page, clearToast: true);
    if (page == FmPage.audit) {
      refreshAuditEvents();
    } else if (page == FmPage.monitoring || page == FmPage.digitalTwin) {
      selectMachine(state.selectedMachineCode);
    }
  }

  void clearToast() => state = state.copyWith(clearToast: true);
  void clearError() => state = state.copyWith(clearError: true);
  void setShowProposedTwin(bool value) => state = state.copyWith(showProposedTwin: value);

  Future<void> launchDemo({String scenarioKey = 'drl01_overheat', bool stayOnOverview = true}) async {
    if (state.sessionToken == null) {
      await _bootstrap();
    }
    if (state.sessionToken == null) return;
    if (stayOnOverview) {
      state = state.copyWith(currentPage: FmPage.overview);
    }
    if (scenarioKey == 'explore') return;
    await launchScenario(scenarioKey);
  }

  Future<void> refreshAll() async {
    final token = state.sessionToken;
    if (token == null) {
      await _bootstrap();
      return;
    }
    try {
      final dash = await client.factory.getDashboard(token);
      final tel = await client.factory.getTelemetry(token, state.selectedMachineCode, 40);
      final impact = await client.factory.getImpactGraph(token, state.selectedMachineCode);
      final audits = await client.factory.getAuditEvents(
        token,
        state.auditFilterType == 'all' ? null : state.auditFilterType,
        null,
        60,
        0,
      );
      if (_disposed) return;
      state = state.copyWith(
        dashboard: dash,
        selectedTelemetry: tel,
        impactGraph: impact,
        auditEvents: audits,
        clearError: true,
      );
      _syncTimer(dash.factoryState);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(error: 'Refresh failed: ${_cleanErr(e)}');
    }
  }

  Future<void> selectMachine(String machineCode) async {
    final token = state.sessionToken;
    state = state.copyWith(selectedMachineCode: machineCode);
    if (token == null) return;
    try {
      final tel = await client.factory.getTelemetry(token, machineCode, 48);
      final impact = await client.factory.getImpactGraph(token, machineCode);
      if (_disposed) return;
      state = state.copyWith(selectedTelemetry: tel, impactGraph: impact);
    } catch (_) {}
  }

  Future<void> stepSimulation(int ticks, {bool silent = false}) async {
    final token = state.sessionToken;
    if (token == null) return;
    if (silent && _tickInFlight) return;
    _tickInFlight = true;
    if (!silent) state = state.copyWith(busy: true, clearError: true);
    try {
      final dash = await client.factory.stepSimulation(token, ticks);
      final tel = await client.factory.getTelemetry(token, state.selectedMachineCode, 48);
      if (_disposed) return;
      state = state.copyWith(
        busy: silent ? state.busy : false,
        dashboard: dash,
        selectedTelemetry: tel,
        toast: silent ? state.toast : 'Simulation advanced +$ticks tick(s) (t=${dash.factoryState.simMinutes.toStringAsFixed(0)}m)',
      );
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: silent ? null : _cleanErr(e));
    } finally {
      _tickInFlight = false;
    }
  }

  Future<void> injectFault({
    required String machineCode,
    required String faultType,
    bool depletePart = false,
  }) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true, selectedMachineCode: machineCode);
    try {
      final res = await client.factory.injectFault(token, machineCode, faultType, depletePart);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(
        busy: false,
        toast: res.message,
        error: res.ok ? null : res.message,
      );
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  Future<void> launchScenario(String scenarioKey) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final res = await client.factory.launchScenario(token, scenarioKey);
      final focusMachine = scenarioKey == 'conveyor_blockage'
          ? 'CNV-01'
          : (scenarioKey == 'quality_excursion'
              ? 'WLD-01'
              : (scenarioKey == 'backup_failure' ? 'CNC-02' : 'DRL-01'));
      state = state.copyWith(selectedMachineCode: focusMachine);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(busy: false, toast: res.message);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  Future<void> rerankPlans(ScoreWeightsDto weights, {String? incidentCode}) async {
    final token = state.sessionToken;
    if (token == null) return;
    try {
      await client.factory.rerankPlans(token, weights, incidentCode);
      final dash = await client.factory.getDashboard(token);
      if (_disposed) return;
      state = state.copyWith(dashboard: dash, toast: 'Recovery plans re-ranked with updated weights.');
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(error: _cleanErr(e));
    }
  }

  Future<ActionResultDto?> submitDecision({
    required String incidentCode,
    required String planCode,
    required String decision,
    required String reason,
  }) async {
    final token = state.sessionToken;
    if (token == null) return null;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final res = await client.factory.submitApprovalDecision(
        token,
        incidentCode,
        planCode,
        decision,
        reason,
      );
      await refreshAll();
      if (_disposed) return null;
      state = state.copyWith(
        busy: false,
        toast: res.ok ? res.message : null,
        error: res.ok ? null : res.message,
      );
      return res;
    } catch (e) {
      if (_disposed) return null;
      state = state.copyWith(busy: false, error: _cleanErr(e));
      return null;
    }
  }

  Future<void> createOrder({
    required String productType,
    required int quantity,
    required String priority,
    required double deadlineMinutes,
  }) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final o = await client.factory.createOrder(token, productType, quantity, priority, deadlineMinutes);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(busy: false, toast: 'Order ${o.orderCode} created (${o.quantity} units).');
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  Future<void> updateOrderPriority(String orderCode, String priority) async {
    final token = state.sessionToken;
    if (token == null) return;
    try {
      await client.factory.updateOrderPriority(token, orderCode, priority);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(toast: '$orderCode priority set to ${priority.toUpperCase()}.');
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(error: _cleanErr(e));
    }
  }

  Future<void> adjustStock(String sku, int deltaQty) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final item = await client.factory.adjustInventoryStock(token, sku, deltaQty);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(busy: false, toast: '$sku stock updated → ${item.availableQty} available.');
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  Future<void> updateQuality(String batchCode, String action, String note) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final res = await client.factory.updateQualityBatch(token, batchCode, action, note);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(
        busy: false,
        toast: res.ok ? res.message : null,
        error: res.ok ? null : res.message,
      );
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  Future<void> updateSettings({
    bool? isRunning,
    double? speedMultiplier,
    int? seed,
    bool? llmEnabled,
    String? activeRole,
  }) async {
    final token = state.sessionToken;
    if (token == null) return;
    try {
      final f = await client.factory.updateSettings(
        token,
        isRunning,
        speedMultiplier,
        seed,
        llmEnabled,
        activeRole,
      );
      _syncTimer(f);
      final boot = state.bootstrap;
      SessionBootstrapDto? nextBoot = boot;
      if (activeRole != null && boot != null) {
        nextBoot = boot.copyWith(activeRole: activeRole);
      }
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(
        bootstrap: nextBoot,
        toast: 'Settings updated.',
      );
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(error: _cleanErr(e));
    }
  }

  Future<void> resetFactory({int? newSeed}) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final dash = await client.factory.resetFactory(token, newSeed);
      final tel = await client.factory.getTelemetry(token, 'DRL-01', 40);
      final impact = await client.factory.getImpactGraph(token, 'DRL-01');
      final audits = await client.factory.getAuditEvents(token, null, null, 60, 0);
      if (_disposed) return;
      state = state.copyWith(
        busy: false,
        dashboard: dash,
        selectedMachineCode: 'DRL-01',
        selectedTelemetry: tel,
        impactGraph: impact,
        auditEvents: audits,
        showProposedTwin: false,
        toast: 'Isolated virtual factory reset to healthy baseline (seed ${dash.factoryState.seed}).',
      );
      _syncTimer(dash.factoryState);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  Future<void> refreshAuditEvents({String? eventType}) async {
    final token = state.sessionToken;
    if (token == null) return;
    final filter = eventType ?? state.auditFilterType;
    state = state.copyWith(auditFilterType: filter);
    try {
      final list = await client.factory.getAuditEvents(
        token,
        filter == 'all' ? null : filter,
        null,
        80,
        0,
      );
      if (_disposed) return;
      state = state.copyWith(auditEvents: list);
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(error: _cleanErr(e));
    }
  }

  Future<void> runBenchmark(String scenarioKey) async {
    final token = state.sessionToken;
    if (token == null) return;
    state = state.copyWith(busy: true, clearError: true);
    try {
      final report = await client.factory.runEvaluationBenchmark(token, scenarioKey);
      await refreshAll();
      if (_disposed) return;
      state = state.copyWith(
        busy: false,
        evaluationReport: report,
        toast: 'Evaluation benchmark completed (${report.runs.length} strategies compared).',
      );
    } catch (e) {
      if (_disposed) return;
      state = state.copyWith(busy: false, error: _cleanErr(e));
    }
  }

  String _cleanErr(Object e) {
    final s = e.toString();
    return s.length > 220 ? s.substring(0, 220) : s;
  }

  @override
  void dispose() {
    _disposed = true;
    _simTimer?.cancel();
    super.dispose();
  }
}

final factoryControllerProvider =
    StateNotifierProvider<FactoryController, FmAppState>((ref) {
  return FactoryController();
});
