BEGIN;

--
-- Class AgentResult as table agent_result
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
-- Class AgentRun as table agent_run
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
-- Class AppUser as table app_user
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
-- Class Approval as table approval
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
-- Class AuditEvent as table audit_event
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
-- Class DemoSession as table demo_session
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
-- Class Factory as table factory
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
-- Class Incident as table incident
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
-- Class InventoryItem as table inventory_item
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
-- Class JobOperation as table job_operation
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
-- Class Machine as table machine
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
-- Class MachineDependency as table machine_dependency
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
-- Class MaintenanceTicket as table maintenance_ticket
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
-- Class ProductionOrder as table production_order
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
-- Class QualityBatch as table quality_batch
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
-- Class RecoveryPlan as table recovery_plan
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
-- Class SimulationMetric as table simulation_metric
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
-- Class SimulationRun as table simulation_run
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
-- Class TelemetryReading as table telemetry_reading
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
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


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
