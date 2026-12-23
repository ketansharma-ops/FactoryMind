# FactoryMind — Demo Scenarios & Judge Walkthrough

> Estimated walkthrough time: **3–5 minutes**

## Preset One-Click Scenarios

| # | Scenario | Fault(s) Injected | What It Demonstrates |
|---|----------|-------------------|----------------------|
| 1 | **DRL-01 Overheat (Flagship Demo)** | Thermal runaway on `DRL-01` while urgent 1,000-unit order `ORD-1001` is active | Full EchoVerse PPT flow: anomaly detection → cascading impact across `WLD-01 → CNV-01 → ASM-01 → QLT-01 → PCK-01` → 5 agents → counterfactual comparison (Repair vs Reroute to CNC-02 vs Combined) → Supervisor Approval → Execution → Quality Verification → Audit Trail |
| 2 | **Spare-Part Shortage & Re-Planning** | `DRL-01` bearing vibration fault + `SP-DRL-BRG` shortage (0 available) → optional secondary fault `CNC-02` degradation | Inventory agent flags shortage, optimizer rejects direct repair as infeasible with explicit reason, recommends fallback/hybrid plan, and mid-approval second fault invalidates approval and triggers automatic re-planning |
| 3 | **Backup Machine Failure** | `CNC-01` spindle breakdown followed by `CNC-02` overheating during recovery | Stale approval guard (`stateVersion` mismatch), automatic re-planning, safe production pause option when capacity is insufficient |
| 4 | **Cascading Conveyor Blockage** | `CNV-01` jam causing upstream backpressure on `WLD-01`/`DRL-01` and downstream starvation on `ASM-01`/`QLT-01`/`PCK-01` | BFS/DFS cascading impact graph highlighting blocked upstream & starved downstream routes |
| 5 | **Quality Excursion & Quarantine** | `WLD-01` calibration drift + weld seam variance producing suspect batch | Quality Agent flags affected batch for quarantine, blocks premature release, requires simulated inspection pass before release |
| 6 | **Multi-Fault Stress Test** | Simultaneous `DRL-01` overheating + `PCK-01` excessive vibration + low sensor stock | Multi-incident orchestration, constrained optimization under compound resource limits |

## 3–5 Minute Judge Walkthrough Script

1. **Landing Page (20 sec)**: Highlight FactoryMind's retro-industrial editorial design, EchoVerse 2026 alignment, and click **Launch Demo**. Each judge automatically gets an isolated simulation session.
2. **Operations Overview (30 sec)**: Show the healthy 8-machine production line (`CNC-01`, `CNC-02`, `DRL-01`, `WLD-01`, `ASM-01`, `QLT-01`, `PCK-01`, `CNV-01`) and pending **1,000-unit urgent order (`ORD-1001`)**. Point out active AI mode badge (`Deterministic Fallback` or `LLM-Assisted`).
3. **Trigger Flagship Scenario (40 sec)**: Click **Run DRL-01 Overheat Demo** (or go to **Incident Center → Inject Fault**). Watch:
   - `DRL-01` temperature and vibration climb smoothly.
   - Anomaly detector triggers Z-score / EWMA alert.
   - **Digital Twin** highlights `DRL-01` (Critical) and downstream impacted path (`WLD-01 → CNV-01 → ASM-01 → QLT-01 → PCK-01`).
4. **AI Agent Activity Center (45 sec)**: Show all **5 specialized agents** executing with structured outputs, evidence, tool summaries, durations, and statuses:
   - Monitoring Agent → Risk score & anomaly contributors
   - Maintenance Agent → Root cause, repair history, MTTR & cost
   - Inventory Agent → `SP-DRL-CLG` coolant module availability
   - Production Agent → `ORD-1001` delay exposure & `CNC-02` backup capacity
   - Quality Agent → Affected batch risk & quarantine recommendation
5. **Recovery Planning & Counterfactual Simulation (60 sec)**: Open **Recovery Planning** to view candidate plans side-by-side (`Repair DRL-01`, `Reroute to CNC-02`, `Combined Repair + Reroute`, `Temporary Reschedule`, `Pause Line`), constraint validation checks, normalized score breakdown, and interactive **weight sliders**. Adjust **Delivery Delay** weight to demonstrate live re-ranking!
6. **Supervisor Approval & Safe Execution (45 sec)**: Open **Approval Center**, inspect estimated impact, enter supervisor approval rationale, and click **Approve & Execute**. Show transactional execution, stock reservation, order rerouting, quality inspection gate, and recovery verification.
7. **Re-Planning Test (30 sec)**: Launch **Spare-Part Shortage & Re-Planning** to prove infeasible plans are rejected with explicit reasons and stale approvals halt execution when a second fault occurs.
8. **Analytics & Audit History (30 sec)**: Open **Analytics** to run the **3-Strategy Benchmark** (Reactive Manual vs Fixed-Rule vs FactoryMind) on identical seeded scenarios and download the CSV/JSON report. Check **Audit History** for the complete append-only record.
