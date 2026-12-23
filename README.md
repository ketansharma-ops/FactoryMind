# FactoryMind

> **Agentic AI for Resilient Industrial Operations** — EchoVerse 2026 Open Innovation Hackathon  
> **Tagline:** Predict. Simulate. Recover.

FactoryMind is a full-stack industrial operations and decision-support platform built with **Flutter Web**, **Serverpod (Dart)**, and **PostgreSQL**. It simulates an 8-machine production line, detects anomalies statistically, traces cascading disruptions through a directed dependency graph, coordinates **five specialized AI agents**, tests candidate recovery strategies on isolated counterfactual snapshots, and enforces **human supervisor approval** before applying any disruptive action.

> **Safety Notice:** All machinery, sensors, orders, and inventory are 100% simulated using synthetic engineering data. FactoryMind never connects to or controls physical industrial equipment.

---

## Core Architecture

```mermaid
flowchart TB
  UI["Flutter Web Dashboard\n14 Retro-Editorial Views"] <-->|"Generated Typed Client"| API["Serverpod 4.2 (Dart)\nSingle-Origin API & Web Host"]
  API --> Sim["Deterministic Simulation Engine\n(Seeded Physics + Z-Score/EWMA)"]
  API --> Graph["Cascading Impact Graph\n(BFS / DFS / Topological Sort)"]
  API --> Orch["Central 5-Agent Orchestrator\n(+ Optional Gemini / OpenAI LLM)"]
  Orch --> Opt["Constrained Recovery Optimizer\n+ Counterfactual Snapshot Runner"]
  Sim & Orch & Opt <--> DB[("PostgreSQL\n19 Relational Tables")]
```

### Five Specialized Agents
1. **Monitoring Agent** — Evaluates telemetry rolling Z-scores, EWMA trends, threshold breaches, and cascading blast radius.
2. **Maintenance Agent** — Inspects repair history, diagnoses likely root cause, estimates MTTR and labor/tooling cost.
3. **Inventory Agent** — Checks spare-part free/reserved stock, identifies shortages and compatible alternative SKUs (never reserves until approval).
4. **Production Agent** — Traces affected jobs, urgent order exposure (including 1,000-unit `ORD-1001`), and healthy backup routing capacity (`CNC-02`).
5. **Quality Agent** — Scans exposed batches, computes risk scores, enforces quarantine/inspection gates before release.

### AI Modes (Transparent Labeling)
- **LLM-Assisted Mode:** Optional server-side Gemini or OpenAI-compatible provider summarizing verified deterministic tool outputs as strict validated JSON (timeouts, bounded retries, rate limits, secret-safe logging).
- **Deterministic Fallback Mode:** Built-in Dart reasoning engine requiring **zero external API keys**. The UI always labels the active mode truthfully.

---

## Technology Stack

| Layer | Technology |
|---|---|
| Frontend | Flutter Web (`3.50.4`), Dart (`3.14.4`), Riverpod (`2.6.1`), custom `CustomPainter` charts & interactive schematic |
| Backend | Serverpod (`4.2.0`), typed RPC endpoints, single-origin `FlutterRoute` static host |
| Database | PostgreSQL (embedded PostgreSQL for local zero-Docker dev; managed PostgreSQL on Serverpod Cloud), 19 indexed relational tables |
| AI | Optional Gemini / OpenAI-compatible HTTP adapter with strict JSON schema validation + deterministic Dart fallback |
| Simulation | Custom seeded Mulberry32 PRNG, AR(1) load-coupled telemetry physics, rolling Z-score + EWMA anomaly detector, BFS/DFS/Kahn topological graph engine |
| Typography | Locally bundled static fonts: `Barlow Condensed`, `Barlow`, `IBM Plex Mono` (~1.1 MB total) |

---

## Application Views (14 Functional Pages)

1. **Landing Page** — Retro-editorial overview with one-click demo launchers
2. **Operations Overview** — 9 live backend-computed KPIs, machine status matrix, trend chart, incident timeline, approval callouts
3. **Factory Digital Twin** — Zoom/pan 8-machine schematic, cascading impact overlay, Original vs Proposed recovery switcher
4. **Machine Monitoring** — Rolling Z-score/EWMA trends, load/health charts with threshold lines, anomaly contributors, maintenance history
5. **Incident Center & Fault Injection** — 6 one-click judge scenarios + custom fault injector with optional spare-part depletion
6. **AI Agent Activity Center** — Orchestrator summary, conflict resolution, and structured tool/evidence panels for all 5 agents
7. **Recovery Planning & Counterfactuals** — Side-by-side comparison, hard constraint checks, infeasibility reasons, live weight sliders
8. **Production & Order Management** — Urgent 1,000-unit `ORD-1001`, create order dialog, priority editor, Gantt-style operation strip
9. **Inventory & Maintenance** — Searchable spare catalog, non-negative stock controls, alt SKU mapping, maintenance ticket log
10. **Quality Control** — Batch risk tracking, quarantine/rework workflow, server-enforced inspection release gate
11. **Approval Center** — `SIMULATE → APPROVE → ACT → VERIFY` lifecycle, role-guarded decisions, idempotent execution receipts
12. **Audit History** — Filterable append-oriented event log with JSON evidence
13. **Analytics & Benchmarks** — 3-strategy seeded evaluation (`Reactive Manual` vs `Fixed-Rule` vs `FactoryMind`) with CSV/JSON export
14. **Settings & Scenario Config** — Clock play/pause/speed, deterministic seed reset, role authorization tester, session isolation metadata

---

## Local Quickstart (Zero Docker Required)

Serverpod 4.2 includes an **embedded PostgreSQL** server configured via `dataPath: .serverpod/development/pgdata` in `factorymind/factorymind_server/config/development.yaml`.

```bash
# 1. Resolve workspace packages
cd factorymind
dart pub get

# 2. Generate Serverpod models & typed client
cd factorymind_server
serverpod generate

# 3. Build Flutter Web release bundle
cd ../factorymind_flutter
flutter build web --release --base-href /
# Copy build/web -> ../factorymind_server/web/app (or run `serverpod run flutter_build`)

# 4. Start Serverpod + apply migrations (embedded Postgres starts automatically)
cd ../factorymind_server
dart bin/main.dart --apply-migrations
```

Open **`http://localhost:8082`** in your browser. Health check: `http://localhost:8082/health`.

---

## Environment & Optional LLM Secrets

See [`.env.example`](.env.example). Never commit secrets or put API keys in Flutter client code.

- `FACTORYMIND_LLM_PROVIDER` — `gemini` | `openai` | `none`
- `GEMINI_API_KEY` / `GEMINI_MODEL` (default `gemini-2.5-flash`)
- `OPENAI_API_KEY` / `OPENAI_BASE_URL` / `OPENAI_MODEL`

---

## Testing

```bash
# Server simulation, anomaly detection, graph, optimizer & benchmark unit tests
cd factorymind/factorymind_server
dart test test/simulation_and_optimizer_test.dart --reporter expanded

# Flutter widget test
cd ../factorymind_flutter
flutter test
```

---

## Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md) — System design, topology, safety invariants, synthetic data assumptions
- [DEMO_SCENARIOS.md](DEMO_SCENARIOS.md) — 6 preset judge scenarios & 3–5 minute walkthrough script
- [DEPLOYMENT.md](DEPLOYMENT.md) — Serverpod Cloud launch & verification guide

---

## Measured Test & Performance Results

Environment: Windows 10 Home (x64, ~8 GB RAM), Flutter `3.50.4` stable, Dart `3.14.4`, Serverpod `4.2.0`, Embedded PostgreSQL.

- **Server unit tests** (`simulation_and_optimizer_test.dart`): **8/8 passed**
- **Flutter widget test** (`widget_test.dart`): **1/1 passed**
- **Live E2E API verification** (against running Serverpod + Embedded PostgreSQL): **11/11 passed**
  - Session bootstrap & full 8-machine seeding (2 isolated sessions): **404 ms**
  - Consolidated dashboard query (13 parallel DB queries, zero N+1): **116 ms**
  - `DRL-01` Overheat fault + cascading graph + 5 agents + 6 counterfactual plans + transactional DB persist: **1,353 ms**
  - `/health` HTTP probe: **HTTP 200 in 84 ms**
  - 3-strategy seeded benchmark (`DRL-01` overheating, seed `20260401`): **82.4%** projected downtime reduction and **45.7%** recovery cost reduction vs. Reactive Manual baseline, **100%** suspect batch flagging
- **Flutter Web release bundle (`web/app`)**:
  - `main.dart.js`: **2,997.7 KB** uncompressed (~2.93 MB; Wasm dry run succeeded)
  - `flutter_bootstrap.js`: **13.8 KB** | `index.html`: **4.0 KB**
  - `MaterialIcons-Regular.otf`: **7.8 KB** (99.5% tree-shaken) | `CupertinoIcons.ttf`: **844 B** (99.7% tree-shaken)
  - Locally bundled fonts (`Barlow Condensed`, `Barlow`, `IBM Plex Mono`): **1.11 MB** total

---

## Limitations & Transparency

- Synthetic telemetry and heuristic risk scores demonstrate agentic workflows rather than calibrated real-world predictive maintenance models.
- Public demo sessions use anonymous server-issued opaque tokens stored in browser `localStorage` for isolation; full enterprise SSO is out of MVP scope.
- Built-in LLM synthesis uses graceful deterministic fallback when no API key is configured.
