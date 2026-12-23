BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "agent_result" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text NOT NULL,
    "orchestratorRunId" text NOT NULL,
    "agentName" text NOT NULL,
    "agentIndex" bigint NOT NULL,
    "roleLabel" text NOT NULL,
    "status" text NOT NULL,
    "taskSummary" text NOT NULL,
    "decisionSummary" text NOT NULL,
    "evidenceJson" text NOT NULL,
    "toolCallsJson" text NOT NULL,
    "confidence" double precision NOT NULL,
    "durationMs" bigint NOT NULL,
    "errorMessage" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "agent_result_factory_run_idx" ON "agent_result" USING btree ("factoryId", "orchestratorRunId", "agentIndex");
CREATE INDEX "agent_result_factory_incident_idx" ON "agent_result" USING btree ("factoryId", "incidentCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "agent_run" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text NOT NULL,
    "orchestratorRunId" text NOT NULL,
    "aiMode" text NOT NULL,
    "llmProvider" text NOT NULL,
    "status" text NOT NULL,
    "conflictResolution" text NOT NULL,
    "summary" text NOT NULL,
    "totalDurationMs" bigint NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "agent_run_factory_runid_idx" ON "agent_run" USING btree ("factoryId", "orchestratorRunId");
CREATE INDEX "agent_run_factory_incident_idx" ON "agent_run" USING btree ("factoryId", "incidentCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "role" text NOT NULL,
    "badgeCode" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_email_idx" ON "app_user" USING btree ("email");
CREATE UNIQUE INDEX "app_user_badge_idx" ON "app_user" USING btree ("badgeCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "approval" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text NOT NULL,
    "planCode" text NOT NULL,
    "executionKey" text NOT NULL,
    "decision" text NOT NULL,
    "actorName" text NOT NULL,
    "actorRole" text NOT NULL,
    "reason" text NOT NULL,
    "stateVersionApproved" bigint NOT NULL,
    "isExecuted" boolean NOT NULL,
    "verificationPassed" boolean,
    "verificationNote" text,
    "decidedAt" timestamp without time zone,
    "executedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "approval_execution_key_idx" ON "approval" USING btree ("executionKey");
CREATE INDEX "approval_factory_incident_idx" ON "approval" USING btree ("factoryId", "incidentCode");
CREATE INDEX "approval_factory_decision_idx" ON "approval" USING btree ("factoryId", "decision");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "audit_event" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text,
    "eventType" text NOT NULL,
    "actor" text NOT NULL,
    "title" text NOT NULL,
    "detail" text NOT NULL,
    "evidenceJson" text,
    "simMinutes" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "audit_event_factory_created_idx" ON "audit_event" USING btree ("factoryId", "createdAt");
CREATE INDEX "audit_event_factory_incident_idx" ON "audit_event" USING btree ("factoryId", "incidentCode");
CREATE INDEX "audit_event_factory_type_idx" ON "audit_event" USING btree ("factoryId", "eventType");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "demo_session" (
    "id" bigserial PRIMARY KEY,
    "tokenHash" text NOT NULL,
    "displayLabel" text NOT NULL,
    "factoryId" bigint NOT NULL,
    "activeRole" text NOT NULL,
    "aiMode" text NOT NULL,
    "llmProvider" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "lastActiveAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "demo_session_token_hash_idx" ON "demo_session" USING btree ("tokenHash");
CREATE INDEX "demo_session_factory_idx" ON "demo_session" USING btree ("factoryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "factory" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "code" text NOT NULL,
    "seed" bigint NOT NULL,
    "simTick" bigint NOT NULL,
    "simMinutes" double precision NOT NULL,
    "isRunning" boolean NOT NULL,
    "speedMultiplier" double precision NOT NULL,
    "stateVersion" bigint NOT NULL,
    "weightDowntime" double precision NOT NULL,
    "weightCost" double precision NOT NULL,
    "weightDelay" double precision NOT NULL,
    "weightThroughput" double precision NOT NULL,
    "weightQuality" double precision NOT NULL,
    "activeScenarioKey" text,
    "llmEnabled" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "factory_code_idx" ON "factory" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "incident" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text NOT NULL,
    "machineCode" text NOT NULL,
    "faultType" text NOT NULL,
    "severity" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "status" text NOT NULL,
    "stateVersionAtCreate" bigint NOT NULL,
    "impactedMachinesJson" text NOT NULL,
    "impactedOrdersJson" text NOT NULL,
    "impactedBatchesJson" text NOT NULL,
    "aiModeUsed" text NOT NULL,
    "scenarioKey" text,
    "detectedAtSimMin" double precision NOT NULL,
    "resolvedAtSimMin" double precision,
    "resolutionSummary" text,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "incident_factory_code_idx" ON "incident" USING btree ("factoryId", "incidentCode");
CREATE INDEX "incident_factory_status_idx" ON "incident" USING btree ("factoryId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "inventory_item" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "sku" text NOT NULL,
    "name" text NOT NULL,
    "category" text NOT NULL,
    "compatibleMachines" text NOT NULL,
    "availableQty" bigint NOT NULL,
    "reservedQty" bigint NOT NULL,
    "minThreshold" bigint NOT NULL,
    "unitCost" double precision NOT NULL,
    "leadTimeMinutes" bigint NOT NULL,
    "alternativeSku" text,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "inventory_factory_sku_idx" ON "inventory_item" USING btree ("factoryId", "sku");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "job_operation" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "orderCode" text NOT NULL,
    "sequenceIndex" bigint NOT NULL,
    "operationName" text NOT NULL,
    "requiredType" text NOT NULL,
    "assignedMachineCode" text NOT NULL,
    "backupMachineCode" text,
    "durationMinutes" double precision NOT NULL,
    "remainingMinutes" double precision NOT NULL,
    "status" text NOT NULL,
    "batchCode" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "job_op_factory_order_seq_idx" ON "job_operation" USING btree ("factoryId", "orderCode", "sequenceIndex");
CREATE INDEX "job_op_factory_machine_idx" ON "job_operation" USING btree ("factoryId", "assignedMachineCode", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "machine" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "machineCode" text NOT NULL,
    "name" text NOT NULL,
    "machineType" text NOT NULL,
    "zone" text NOT NULL,
    "status" text NOT NULL,
    "temperature" double precision NOT NULL,
    "nominalTemp" double precision NOT NULL,
    "maxTemp" double precision NOT NULL,
    "vibration" double precision NOT NULL,
    "nominalVibration" double precision NOT NULL,
    "maxVibration" double precision NOT NULL,
    "loadPercent" double precision NOT NULL,
    "energyKw" double precision NOT NULL,
    "healthScore" double precision NOT NULL,
    "riskScore" double precision NOT NULL,
    "processingCapacity" double precision NOT NULL,
    "currentCapacity" double precision NOT NULL,
    "queueLength" bigint NOT NULL,
    "currentJobId" text,
    "downtimeMinutes" double precision NOT NULL,
    "backupForCode" text,
    "posX" double precision NOT NULL,
    "posY" double precision NOT NULL,
    "activeFaultType" text,
    "anomalyReason" text,
    "ewmaTemp" double precision NOT NULL,
    "ewmaVibration" double precision NOT NULL,
    "wearFactor" double precision NOT NULL,
    "lastMaintenanceAt" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "machine_factory_code_idx" ON "machine" USING btree ("factoryId", "machineCode");
CREATE INDEX "machine_factory_status_idx" ON "machine" USING btree ("factoryId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "machine_dependency" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "fromMachineCode" text NOT NULL,
    "toMachineCode" text NOT NULL,
    "dependencyType" text NOT NULL,
    "speedFactor" double precision NOT NULL,
    "isActive" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "machine_dep_factory_edge_idx" ON "machine_dependency" USING btree ("factoryId", "fromMachineCode", "toMachineCode", "dependencyType");
CREATE INDEX "machine_dep_factory_idx" ON "machine_dependency" USING btree ("factoryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "maintenance_ticket" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "ticketCode" text NOT NULL,
    "machineCode" text NOT NULL,
    "incidentCode" text,
    "issueSummary" text NOT NULL,
    "rootCause" text NOT NULL,
    "requiredPartSku" text,
    "requiredPartQty" bigint NOT NULL,
    "estimatedMinutes" double precision NOT NULL,
    "estimatedCost" double precision NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "maint_ticket_factory_code_idx" ON "maintenance_ticket" USING btree ("factoryId", "ticketCode");
CREATE INDEX "maint_ticket_factory_machine_idx" ON "maintenance_ticket" USING btree ("factoryId", "machineCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "production_order" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "orderCode" text NOT NULL,
    "productType" text NOT NULL,
    "quantity" bigint NOT NULL,
    "completedQty" bigint NOT NULL,
    "priority" text NOT NULL,
    "deadlineMinutes" double precision NOT NULL,
    "estimatedCompletionMinutes" double precision NOT NULL,
    "currentStage" text NOT NULL,
    "status" text NOT NULL,
    "progressPercent" double precision NOT NULL,
    "affectedByMachine" text,
    "isUrgentDemo" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "prod_order_factory_code_idx" ON "production_order" USING btree ("factoryId", "orderCode");
CREATE INDEX "prod_order_factory_status_idx" ON "production_order" USING btree ("factoryId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quality_batch" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "batchCode" text NOT NULL,
    "orderCode" text NOT NULL,
    "machineCode" text NOT NULL,
    "unitCount" bigint NOT NULL,
    "riskScore" double precision NOT NULL,
    "status" text NOT NULL,
    "flaggedReason" text,
    "inspectionNote" text,
    "inspectedBy" text,
    "inspectedAt" timestamp without time zone,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "quality_batch_factory_code_idx" ON "quality_batch" USING btree ("factoryId", "batchCode");
CREATE INDEX "quality_batch_factory_status_idx" ON "quality_batch" USING btree ("factoryId", "status");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recovery_plan" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text NOT NULL,
    "planCode" text NOT NULL,
    "strategyType" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "targetMachineCode" text NOT NULL,
    "backupMachineCode" text,
    "requiredPartSku" text,
    "requiredPartQty" bigint NOT NULL,
    "isFeasible" boolean NOT NULL,
    "infeasibilityReasonsJson" text NOT NULL,
    "hardChecksJson" text NOT NULL,
    "estimatedDowntimeMin" double precision NOT NULL,
    "estimatedCost" double precision NOT NULL,
    "estimatedDelayMin" double precision NOT NULL,
    "estimatedThroughputLoss" double precision NOT NULL,
    "estimatedQualityRisk" double precision NOT NULL,
    "normalizedScore" double precision NOT NULL,
    "scoreBreakdownJson" text NOT NULL,
    "rankOrder" bigint NOT NULL,
    "isRecommended" boolean NOT NULL,
    "stateVersionSnapshot" bigint NOT NULL,
    "actionsJson" text NOT NULL,
    "rationale" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "recovery_plan_factory_code_idx" ON "recovery_plan" USING btree ("factoryId", "planCode");
CREATE INDEX "recovery_plan_factory_incident_idx" ON "recovery_plan" USING btree ("factoryId", "incidentCode", "rankOrder");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "simulation_metric" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "runCode" text NOT NULL,
    "metricKey" text NOT NULL,
    "metricLabel" text NOT NULL,
    "value" double precision NOT NULL,
    "unit" text NOT NULL,
    "baselineValue" double precision
);

-- Indexes
CREATE INDEX "sim_metric_factory_run_idx" ON "simulation_metric" USING btree ("factoryId", "runCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "simulation_run" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "incidentCode" text,
    "runCode" text NOT NULL,
    "strategyLabel" text NOT NULL,
    "planCode" text,
    "seed" bigint NOT NULL,
    "isBaseline" boolean NOT NULL,
    "isCounterfactual" boolean NOT NULL,
    "snapshotStateVersion" bigint NOT NULL,
    "downtimeMinutes" double precision NOT NULL,
    "recoveryCost" double precision NOT NULL,
    "orderCompletionMinutes" double precision NOT NULL,
    "throughputUnitsPerHr" double precision NOT NULL,
    "lateOrdersCount" bigint NOT NULL,
    "qualityRiskScore" double precision NOT NULL,
    "affectedOrdersCount" bigint NOT NULL,
    "batchesFlaggedPercent" double precision NOT NULL,
    "summary" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "sim_run_factory_code_idx" ON "simulation_run" USING btree ("factoryId", "runCode");
CREATE INDEX "sim_run_factory_incident_idx" ON "simulation_run" USING btree ("factoryId", "incidentCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "telemetry_reading" (
    "id" bigserial PRIMARY KEY,
    "factoryId" bigint NOT NULL,
    "machineCode" text NOT NULL,
    "simTick" bigint NOT NULL,
    "simMinutes" double precision NOT NULL,
    "temperature" double precision NOT NULL,
    "vibration" double precision NOT NULL,
    "loadPercent" double precision NOT NULL,
    "energyKw" double precision NOT NULL,
    "healthScore" double precision NOT NULL,
    "riskScore" double precision NOT NULL,
    "zScoreTemp" double precision NOT NULL,
    "zScoreVibration" double precision NOT NULL,
    "isAnomaly" boolean NOT NULL,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "telemetry_factory_machine_tick_idx" ON "telemetry_reading" USING btree ("factoryId", "machineCode", "simTick");
CREATE INDEX "telemetry_factory_tick_idx" ON "telemetry_reading" USING btree ("factoryId", "simTick");


--
-- MIGRATION VERSION FOR factorymind
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('factorymind', '20261223094235615', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223094235615', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
