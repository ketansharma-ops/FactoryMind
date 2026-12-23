# FactoryMind — Serverpod Cloud Deployment Guide

## Prerequisites

- Flutter SDK `>= 3.44.4` (tested with `3.50.4` stable)
- Dart SDK `>= 3.12.2`
- `serverpod_cli` matching the project version (`4.2.x`)
- A Serverpod Cloud account (for live deployment)

## Local Development (Zero Docker Required)

Serverpod 4 includes an **embedded PostgreSQL** server for local development and testing (`dataPath: .serverpod/development/pgdata` in `factorymind_server/config/development.yaml`).

```bash
# 1. Generate Serverpod models & typed client
cd factorymind_server
serverpod generate

# 2. Build Flutter Web into serverpod web/app directory
cd ../factorymind_flutter
flutter build web --release --base-href / --output ../factorymind_server/web/app

# 3. Apply migrations & start Serverpod (embedded Postgres starts automatically)
cd ../factorymind_server
dart bin/main.dart --apply-migrations
```

Open `http://localhost:8082` in a browser (Web server hosts the Flutter Web app and API from the same origin).

## Configuring Optional LLM Secrets

Never commit API keys or put them in Flutter code.

### Local (`factorymind_server/config/passwords.yaml`)
```yaml
shared:
  llmProvider: gemini # gemini | openai | none
  geminiApiKey: YOUR_GEMINI_KEY
  geminiModel: gemini-2.5-flash
```

### Serverpod Cloud
```bash
serverpod cloud variable set --secret --project=factorymind GEMINI_API_KEY "YOUR_GEMINI_KEY"
serverpod cloud variable set --project=factorymind FACTORYMIND_LLM_PROVIDER "gemini"
```

When no LLM key is configured, FactoryMind runs cleanly in **Deterministic Fallback Mode** and displays the active mode explicitly in the UI.

## Serverpod Cloud Deployment

From the `factorymind_server` directory:

### First-Time Launch
```bash
serverpod cloud launch --timeout 600s
```
This authenticates your Serverpod Cloud CLI, provisions the cloud project & managed PostgreSQL database, runs migrations, and deploys both the Serverpod backend API and the compiled Flutter Web frontend.

### Subsequent Updates
```bash
# 1. Regenerate client & rebuild Flutter Web release bundle
serverpod generate
cd ../factorymind_flutter
flutter build web --release --base-href / --output ../factorymind_server/web/app

# 2. Deploy update
cd ../factorymind_server
serverpod cloud deploy
```

## Verification Checklist

1. Open the public URL printed by `serverpod cloud launch`.
2. Confirm `/health` or landing page loads with HTTP 200.
3. Click **Launch Demo** — verify an isolated `DemoSession` is created.
4. Trigger **DRL-01 Overheat** scenario.
5. Verify all 5 agents run and populate structured outputs.
6. Verify counterfactual plans compare cleanly and weight sliders re-rank.
7. Approve & execute a feasible plan; verify state updates, quality gate, and audit trail.
8. Open in a second incognito tab — confirm session isolation (separate `factoryId`).
