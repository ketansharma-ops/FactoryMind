# FactoryMind Architecture

> **Agentic AI for Resilient Industrial Operations** — EchoVerse 2026 (Open Innovation Hackathon)
> Tagline: **Predict. Simulate. Recover.**

## 1. System Overview

FactoryMind is a full-stack, self-contained **Dart + Serverpod + Flutter Web + PostgreSQL** industrial operations and decision-support platform. Every simulation, anomaly detector, graph algorithm, multi-agent workflow, counterfactual evaluation, and approval check executes inside Serverpod on the server against isolated, session-scoped factory state stored in PostgreSQL.

```mermaid
flowchart TB
  subgraph Client["Flutter Web Client (Retro-Editorial Control Center)"]
    UI["14 Responsive Views\n(Riverpod + CustomPainter + Charts)"]
  end

  subgraph Server["Serverpod (Dart) — Single Origin Host"]
    API["Typed RPC Endpoints\n+ Web/FlutterRoute Static Host"]
    Session["Session Isolation & Rate Limiting"]
    Orch["Central Agent Orchestrator"]
    Sim["Discrete-Event Factory Simulation Engine\n(Seeded, Deterministic)"]
    Graph["Cascading Impact Graph\n(BFS / DFS / Topological / Alt Routes)"]
    Opt["Constrained Recovery Optimizer\n(Hard Constraints + Normalized Scoring)"]
    CF["Counterfactual Simulator\n(Cloned Isolated Snapshots)"]
    LLM["Configurable LLM Adapter\n(Gemini / OpenAI-Compatible + Fallback)"]
  end

  subgraph Agents["Five Specialized Agents"]
    A1["01 Monitoring Agent\n(Z-Score, EWMA, Risk)"]
    A2["02 Maintenance Agent\n(Diagnostics, MTTR, Cost)"]
    A3["03 Inventory Agent\n(Stock, Shortages, Alt Parts)"]
    A4["04 Production Agent\n(Jobs, Backups, Schedules)"]
    A5["05 Quality Agent\n(Batch Risk, Quarantine, Verify)"]
  end

  subgraph DB["PostgreSQL (Serverpod ORM + Migrations)"]
    Tables["19 Relational Tables\n(Indexed, Transactional, Audit-Oriented)"]
  end

  UI <-->|"Generated Typed Client\n(+ Polling / Live Refresh)"| API
  API --> Session --> Orch
  Session --> Sim
  Orch --> A1 & A2 & A3 & A4 & A5
  Orch <--> LLM
  A1 --> Sim
  A2 & A3 & A4 & A5 --> Graph
  Orch --> Opt --> CF
  Sim & Orch & CF <--> DB
```

## 2. Production Line Topology (8 Virtual Machines)

```mermaid
flowchart LR
  CNC01["CNC-01\nCNC Milling\n(Primary)"] --> DRL01["DRL-01\nDrilling"]
  CNC02["CNC-02\nCNC Milling\n(Backup)"] -.->|"Backup Route"| DRL01
  DRL01 --> WLD01["WLD-01\nWelding"]
  WLD01 --> CNV01["CNV-01\nConveyor"]
  CNV01 --> ASM01["ASM-01\nAssembly"]
  ASM01 --> QLT01["QLT-01\nQuality Inspection"]
  QLT01 --> PCK01["PCK-01\nPackaging"]
```

Backup routing capabilities are explicitly modeled:
- `CNC-02` can absorb jobs from `CNC-01` (milling) and provide auxiliary drilling/slotting capacity for `DRL-01` at reduced throughput (0.72× speed multiplier) when drilling fails or overheats.
- `ASM-01` can perform limited manual verification only if `QLT-01` is throttled (with elevated inspection duration).

## 3. Core Safety & Lifecycle Invariants

```mermaid
stateDiagram-v2
  [*] --> detected
  detected --> investigating
  investigating --> planning
  planning --> awaitingApproval
  awaitingApproval --> approved: Supervisor Approves
  awaitingApproval --> rejected: Supervisor Rejects
  rejected --> planning: Request Revised Plan
  approved --> executing: Pre-exec State Check Passes
  approved --> rePlanning: State Invalidated / New Fault
  executing --> verifying: Actions Applied Transactionally
  verifying --> resolved: Checks Pass
  verifying --> rePlanning: Verification Failed
  rePlanning --> planning
  planning --> failed: No Safe Feasible Plan
```

1. **Snapshot isolation**: Counterfactual simulations clone factory state into memory snapshots and never mutate live tables or consume inventory.
2. **Backend-enforced approval**: No disruptive recovery action executes without a valid, unexpired, unconsumed `Approval` record matching the current factory state version.
3. **Optimistic concurrency / state hash check**: Each factory maintains a monotonically increasing `stateVersion` (incremented on fault injection, recovery execution, or manual stock/order change). If `stateVersion` changes between approval and execution, execution is halted and re-planning is triggered.
4. **Idempotency**: Approvals carry an `executionKey`; duplicate approval or execution requests return the existing outcome without re-applying mutations.
5. **Non-negative inventory**: Spare-part reservations run inside PostgreSQL transactions and assert `availableQty - reservedQty >= requiredQty`.
6. **Quality release gate**: Any `QualityBatch` flagged `quarantined` or `inspectionRequired` cannot transition to `released` until a simulated inspection record passes.
7. **Session isolation**: Public visitors create/resume an isolated `DemoSession` keyed by a server-issued opaque token. Every query and mutation filters by `factoryId` owned by that session.
8. **LLM safety boundary**: LLM calls run strictly server-side with timeouts, bounded retries, structured JSON schema validation, rate limiting, and explicit read-only tool outputs. When no API key is configured, the platform operates transparently in `deterministic-fallback` mode.

## 4. Synthetic Data Assumptions

All telemetry, failure rates, repair durations, costs, and throughput figures are **synthetic engineering estimates** built for demonstration:
- Nominal thermal ranges: CNC (`48–62°C`), DRL (`46–58°C`), WLD (`65–82°C`), ASM (`36–46°C`), QLT (`28–36°C`), PCK (`32–42°C`), CNV (`34–48°C`).
- Nominal vibration RMS: `1.2–2.8 mm/s` depending on station load.
- Telemetry evolves smoothly via AR(1) / load-coupled physics + wear drift + injected fault bias (never uniform random noise per tick).
- Anomaly detection combines rolling mean/std Z-score, EWMA smoothing, threshold checks, and trend-slope degradation into a bounded `0–100` risk score.
- Normalized recovery plan scoring maps each criterion (`downtime`, `cost`, `delay`, `throughputLoss`, `qualityRisk`) onto `[0, 1]` across feasible candidates (with fixed reference bounds when only one candidate is feasible) so incompatible units are never summed directly.

## 5. Evaluation Framework

Identical seeded fault scenarios are executed against three strategies on cloned snapshots:
1. **Reactive Manual Recovery**: Delayed detection (human report lag), serial diagnosis, no counterfactual search, fixed repair-first reaction.
2. **Fixed-Rule Recovery**: Threshold alarm triggers immediate machine shutdown and static backup switch without stock/quality co-optimization.
3. **FactoryMind Intelligent Recovery**: Multi-signal anomaly detection + 5-agent coordinated diagnosis + constraint-checked counterfactual optimization + quality quarantine + supervised execution.

All comparison charts and CSV/JSON exports report values computed directly from executed simulation runs.
