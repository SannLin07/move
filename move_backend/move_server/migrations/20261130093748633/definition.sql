BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AssignmentExercise as table move_assignment_exercise
--
CREATE TABLE "move_assignment_exercise" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "assignmentId" uuid NOT NULL,
    "position" bigint NOT NULL,
    "name" text NOT NULL,
    "exerciseId" uuid,
    "instructions" text,
    "equipment" text,
    "mediaUrl" text,
    "sets" bigint NOT NULL,
    "target" bigint NOT NULL,
    "unit" text NOT NULL,
    "restSeconds" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_assignment_exercise_position" ON "move_assignment_exercise" USING btree ("assignmentId", "position");
CREATE UNIQUE INDEX "move_assignment_exercise_scope" ON "move_assignment_exercise" USING btree ("organizationId", "assignmentId", "id");

--
-- Class Exercise as table move_exercise
--
CREATE TABLE "move_exercise" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "authorMembershipId" uuid,
    "categoryId" uuid,
    "name" text NOT NULL,
    "instructions" text NOT NULL,
    "equipment" text NOT NULL,
    "mediaUrl" text,
    "archived" boolean NOT NULL,
    "revision" bigint NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_exercise_tenant_id" ON "move_exercise" USING btree ("organizationId", "id");
CREATE INDEX "move_exercise_catalog" ON "move_exercise" USING btree ("organizationId", "archived", "name", "id");

--
-- Class ExerciseCategory as table move_exercise_category
--
CREATE TABLE "move_exercise_category" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "name" text NOT NULL,
    "nameKey" text NOT NULL,
    "archived" boolean NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_exercise_category_tenant_id" ON "move_exercise_category" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_category_name" ON "move_exercise_category" USING btree ("organizationId", "nameKey");

--
-- Class Organization as table move_organization
--
CREATE TABLE "move_organization" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "name" text NOT NULL,
    "description" text NOT NULL,
    "kind" text NOT NULL,
    "active" boolean NOT NULL,
    "personalOwnerId" uuid,
    "logo" bytea,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_org_personal_owner_unique" ON "move_organization" USING btree ("personalOwnerId");

--
-- Class OrganizationInvitation as table move_organization_invitation
--
CREATE TABLE "move_organization_invitation" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "email" text NOT NULL,
    "role" text NOT NULL,
    "status" text NOT NULL,
    "tokenHash" text,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_invite_org_email_unique" ON "move_organization_invitation" USING btree ("organizationId", "email");
CREATE UNIQUE INDEX "move_invite_token_unique" ON "move_organization_invitation" USING btree ("tokenHash");
CREATE INDEX "move_invite_email_status" ON "move_organization_invitation" USING btree ("email", "status");

--
-- Class OrganizationMembership as table move_organization_membership
--
CREATE TABLE "move_organization_membership" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "userProfileId" uuid NOT NULL,
    "role" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_membership_org_profile_unique" ON "move_organization_membership" USING btree ("organizationId", "userProfileId");
CREATE UNIQUE INDEX "move_membership_org_id_unique" ON "move_organization_membership" USING btree ("organizationId", "id");
CREATE INDEX "move_membership_profile_status" ON "move_organization_membership" USING btree ("userProfileId", "status");

--
-- Class OrganizationSettings as table move_organization_settings
--
CREATE TABLE "move_organization_settings" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "planningTimezone" text NOT NULL,
    "memberInfoVisible" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_settings_org_unique" ON "move_organization_settings" USING btree ("organizationId");

--
-- Class SyncScopeHead as table move_sync_scope_head
--
CREATE TABLE "move_sync_scope_head" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "sequence" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_sync_head_scope" ON "move_sync_scope_head" USING btree ("organizationId");

--
-- Class TemplateExercise as table move_template_exercise
--
CREATE TABLE "move_template_exercise" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "versionId" uuid NOT NULL,
    "exerciseId" uuid NOT NULL,
    "position" bigint NOT NULL,
    "name" text NOT NULL,
    "instructions" text NOT NULL,
    "equipment" text NOT NULL,
    "mediaUrl" text,
    "sets" bigint NOT NULL,
    "target" bigint NOT NULL,
    "unit" text NOT NULL,
    "restSeconds" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_template_exercise_tenant_id" ON "move_template_exercise" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_template_exercise_position" ON "move_template_exercise" USING btree ("versionId", "position");

--
-- Class TrainerMemberAssignment as table move_trainer_member_assignment
--
CREATE TABLE "move_trainer_member_assignment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "trainerMembershipId" uuid NOT NULL,
    "memberMembershipId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_trainer_assignment_unique" ON "move_trainer_member_assignment" USING btree ("organizationId", "trainerMembershipId", "memberMembershipId");

--
-- Class UserProfile as table move_user_profile
--
CREATE TABLE "move_user_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "authUserId" uuid NOT NULL,
    "email" text NOT NULL,
    "displayName" text NOT NULL,
    "locale" text NOT NULL,
    "planningTimezone" text NOT NULL,
    "image" bytea,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_profile_auth_unique" ON "move_user_profile" USING btree ("authUserId");

--
-- Class WorkoutAssignment as table move_workout_assignment
--
CREATE TABLE "move_workout_assignment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "membershipId" uuid NOT NULL,
    "workoutId" uuid NOT NULL,
    "assignedByMembershipId" uuid,
    "templateVersionId" uuid,
    "programId" uuid,
    "sourceSlotId" uuid,
    "title" text NOT NULL,
    "day" text NOT NULL,
    "status" text NOT NULL,
    "planningTimezone" text NOT NULL,
    "timezoneInferred" boolean NOT NULL,
    "tutorial" text,
    "revision" bigint NOT NULL,
    "deleted" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_org_id" ON "move_workout_assignment" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_workout_org_workout" ON "move_workout_assignment" USING btree ("organizationId", "workoutId");
CREATE INDEX "move_workout_history" ON "move_workout_assignment" USING btree ("organizationId", "membershipId", "day");
CREATE UNIQUE INDEX "move_workout_program_slot" ON "move_workout_assignment" USING btree ("organizationId", "programId", "sourceSlotId");

--
-- Class ChangeEvent as table move_workout_change_event
--
CREATE TABLE "move_workout_change_event" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "assignmentId" uuid NOT NULL,
    "workoutId" uuid NOT NULL,
    "sequence" bigint NOT NULL,
    "revision" bigint NOT NULL,
    "payload" text,
    "recordedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_change_scope" ON "move_workout_change_event" USING btree ("organizationId", "sequence");
CREATE UNIQUE INDEX "move_workout_change_assignment" ON "move_workout_change_event" USING btree ("assignmentId", "revision");

--
-- Class MutationReceipt as table move_workout_mutation_receipt
--
CREATE TABLE "move_workout_mutation_receipt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "operationId" uuid NOT NULL,
    "requestHash" text NOT NULL,
    "result" text NOT NULL,
    "revision" bigint
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_receipt_operation" ON "move_workout_mutation_receipt" USING btree ("organizationId", "operationId");

--
-- Class WorkoutPlan as table move_workout_plan
--
CREATE TABLE "move_workout_plan" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "authorMembershipId" uuid,
    "title" text NOT NULL,
    "version" bigint NOT NULL,
    "archived" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_plan_tenant_id" ON "move_workout_plan" USING btree ("organizationId", "id");
CREATE INDEX "move_workout_plan_catalog" ON "move_workout_plan" USING btree ("organizationId", "archived", "title", "id");

--
-- Class WorkoutPlanItem as table move_workout_plan_item
--
CREATE TABLE "move_workout_plan_item" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "versionId" uuid NOT NULL,
    "slotId" uuid NOT NULL,
    "templateVersionId" uuid,
    "title" text NOT NULL,
    "dayOffset" bigint NOT NULL,
    "position" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_plan_item_tenant_id" ON "move_workout_plan_item" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_plan_item_position" ON "move_workout_plan_item" USING btree ("versionId", "position");
CREATE UNIQUE INDEX "move_plan_item_slot" ON "move_workout_plan_item" USING btree ("versionId", "slotId");

--
-- Class WorkoutPlanVersion as table move_workout_plan_version
--
CREATE TABLE "move_workout_plan_version" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "authorMembershipId" uuid,
    "sourceId" uuid NOT NULL,
    "number" bigint NOT NULL,
    "title" text NOT NULL,
    "notes" text NOT NULL,
    "publishedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_plan_version_tenant_id" ON "move_workout_plan_version" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_workout_plan_version_number" ON "move_workout_plan_version" USING btree ("sourceId", "number");

--
-- Class WorkoutProgram as table move_workout_program
--
CREATE TABLE "move_workout_program" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "authorMembershipId" uuid,
    "memberMembershipId" uuid NOT NULL,
    "planId" uuid NOT NULL,
    "planVersionId" uuid NOT NULL,
    "requestId" uuid NOT NULL,
    "startDay" text NOT NULL,
    "planningTimezone" text NOT NULL,
    "revision" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_program_tenant_id" ON "move_workout_program" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_program_request" ON "move_workout_program" USING btree ("organizationId", "requestId");
CREATE INDEX "move_program_member" ON "move_workout_program" USING btree ("organizationId", "memberMembershipId", "startDay");

--
-- Class WorkoutSession as table move_workout_session
--
CREATE TABLE "move_workout_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "assignmentId" uuid NOT NULL,
    "memberMembershipId" uuid,
    "active" boolean NOT NULL,
    "startedAt" timestamp without time zone,
    "endedAt" timestamp without time zone,
    "restUntil" timestamp without time zone,
    "setUntil" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_session_assignment" ON "move_workout_session" USING btree ("assignmentId");
CREATE UNIQUE INDEX "move_workout_session_scope" ON "move_workout_session" USING btree ("organizationId", "assignmentId", "id");

--
-- Class WorkoutSet as table move_workout_set
--
CREATE TABLE "move_workout_set" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "assignmentId" uuid NOT NULL,
    "sessionId" uuid NOT NULL,
    "exerciseId" uuid NOT NULL,
    "ordinal" bigint NOT NULL,
    "legacy" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_set_ordinal" ON "move_workout_set" USING btree ("sessionId", "exerciseId", "ordinal");

--
-- Class WorkoutTemplate as table move_workout_template
--
CREATE TABLE "move_workout_template" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "authorMembershipId" uuid,
    "title" text NOT NULL,
    "version" bigint NOT NULL,
    "archived" boolean NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_template_tenant_id" ON "move_workout_template" USING btree ("organizationId", "id");
CREATE INDEX "move_workout_template_catalog" ON "move_workout_template" USING btree ("organizationId", "archived", "title", "id");

--
-- Class WorkoutTemplateVersion as table move_workout_template_version
--
CREATE TABLE "move_workout_template_version" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "authorMembershipId" uuid,
    "sourceId" uuid NOT NULL,
    "number" bigint NOT NULL,
    "title" text NOT NULL,
    "notes" text NOT NULL,
    "publishedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_workout_template_version_tenant_id" ON "move_workout_template_version" USING btree ("organizationId", "id");
CREATE UNIQUE INDEX "move_workout_template_version_number" ON "move_workout_template_version" USING btree ("sourceId", "number");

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
    "scheduling" json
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
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Foreign relations for "move_assignment_exercise" table
--
ALTER TABLE ONLY "move_assignment_exercise"
    ADD CONSTRAINT "move_assignment_exercise_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_assignment_exercise"
    ADD CONSTRAINT "move_assignment_exercise_fk_1"
    FOREIGN KEY("assignmentId")
    REFERENCES "move_workout_assignment"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_assignment_exercise"
    ADD CONSTRAINT "move_assignment_exercise_fk_2"
    FOREIGN KEY("exerciseId")
    REFERENCES "move_exercise"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_exercise" table
--
ALTER TABLE ONLY "move_exercise"
    ADD CONSTRAINT "move_exercise_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_exercise"
    ADD CONSTRAINT "move_exercise_fk_1"
    FOREIGN KEY("authorMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_exercise"
    ADD CONSTRAINT "move_exercise_fk_2"
    FOREIGN KEY("categoryId")
    REFERENCES "move_exercise_category"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_exercise_category" table
--
ALTER TABLE ONLY "move_exercise_category"
    ADD CONSTRAINT "move_exercise_category_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_organization" table
--
ALTER TABLE ONLY "move_organization"
    ADD CONSTRAINT "move_organization_fk_0"
    FOREIGN KEY("personalOwnerId")
    REFERENCES "move_user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_organization_invitation" table
--
ALTER TABLE ONLY "move_organization_invitation"
    ADD CONSTRAINT "move_organization_invitation_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_organization_membership" table
--
ALTER TABLE ONLY "move_organization_membership"
    ADD CONSTRAINT "move_organization_membership_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_organization_membership"
    ADD CONSTRAINT "move_organization_membership_fk_1"
    FOREIGN KEY("userProfileId")
    REFERENCES "move_user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_organization_settings" table
--
ALTER TABLE ONLY "move_organization_settings"
    ADD CONSTRAINT "move_organization_settings_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_sync_scope_head" table
--
ALTER TABLE ONLY "move_sync_scope_head"
    ADD CONSTRAINT "move_sync_scope_head_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_template_exercise" table
--
ALTER TABLE ONLY "move_template_exercise"
    ADD CONSTRAINT "move_template_exercise_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_template_exercise"
    ADD CONSTRAINT "move_template_exercise_fk_1"
    FOREIGN KEY("versionId")
    REFERENCES "move_workout_template_version"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_template_exercise"
    ADD CONSTRAINT "move_template_exercise_fk_2"
    FOREIGN KEY("exerciseId")
    REFERENCES "move_exercise"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_trainer_member_assignment" table
--
ALTER TABLE ONLY "move_trainer_member_assignment"
    ADD CONSTRAINT "move_trainer_member_assignment_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_trainer_member_assignment"
    ADD CONSTRAINT "move_trainer_member_assignment_fk_1"
    FOREIGN KEY("trainerMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_trainer_member_assignment"
    ADD CONSTRAINT "move_trainer_member_assignment_fk_2"
    FOREIGN KEY("memberMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_user_profile" table
--
ALTER TABLE ONLY "move_user_profile"
    ADD CONSTRAINT "move_user_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_assignment" table
--
ALTER TABLE ONLY "move_workout_assignment"
    ADD CONSTRAINT "move_workout_assignment_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_assignment"
    ADD CONSTRAINT "move_workout_assignment_fk_1"
    FOREIGN KEY("membershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_assignment"
    ADD CONSTRAINT "move_workout_assignment_fk_2"
    FOREIGN KEY("assignedByMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_assignment"
    ADD CONSTRAINT "move_workout_assignment_fk_3"
    FOREIGN KEY("templateVersionId")
    REFERENCES "move_workout_template_version"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_assignment"
    ADD CONSTRAINT "move_workout_assignment_fk_4"
    FOREIGN KEY("programId")
    REFERENCES "move_workout_program"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_change_event" table
--
ALTER TABLE ONLY "move_workout_change_event"
    ADD CONSTRAINT "move_workout_change_event_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_change_event"
    ADD CONSTRAINT "move_workout_change_event_fk_1"
    FOREIGN KEY("assignmentId")
    REFERENCES "move_workout_assignment"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_mutation_receipt" table
--
ALTER TABLE ONLY "move_workout_mutation_receipt"
    ADD CONSTRAINT "move_workout_mutation_receipt_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_plan" table
--
ALTER TABLE ONLY "move_workout_plan"
    ADD CONSTRAINT "move_workout_plan_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_plan"
    ADD CONSTRAINT "move_workout_plan_fk_1"
    FOREIGN KEY("authorMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_plan_item" table
--
ALTER TABLE ONLY "move_workout_plan_item"
    ADD CONSTRAINT "move_workout_plan_item_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_plan_item"
    ADD CONSTRAINT "move_workout_plan_item_fk_1"
    FOREIGN KEY("versionId")
    REFERENCES "move_workout_plan_version"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_plan_item"
    ADD CONSTRAINT "move_workout_plan_item_fk_2"
    FOREIGN KEY("templateVersionId")
    REFERENCES "move_workout_template_version"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_plan_version" table
--
ALTER TABLE ONLY "move_workout_plan_version"
    ADD CONSTRAINT "move_workout_plan_version_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_plan_version"
    ADD CONSTRAINT "move_workout_plan_version_fk_1"
    FOREIGN KEY("authorMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_plan_version"
    ADD CONSTRAINT "move_workout_plan_version_fk_2"
    FOREIGN KEY("sourceId")
    REFERENCES "move_workout_plan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_program" table
--
ALTER TABLE ONLY "move_workout_program"
    ADD CONSTRAINT "move_workout_program_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_program"
    ADD CONSTRAINT "move_workout_program_fk_1"
    FOREIGN KEY("authorMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_program"
    ADD CONSTRAINT "move_workout_program_fk_2"
    FOREIGN KEY("memberMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_program"
    ADD CONSTRAINT "move_workout_program_fk_3"
    FOREIGN KEY("planId")
    REFERENCES "move_workout_plan"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_program"
    ADD CONSTRAINT "move_workout_program_fk_4"
    FOREIGN KEY("planVersionId")
    REFERENCES "move_workout_plan_version"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_session" table
--
ALTER TABLE ONLY "move_workout_session"
    ADD CONSTRAINT "move_workout_session_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_session"
    ADD CONSTRAINT "move_workout_session_fk_1"
    FOREIGN KEY("assignmentId")
    REFERENCES "move_workout_assignment"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_set" table
--
ALTER TABLE ONLY "move_workout_set"
    ADD CONSTRAINT "move_workout_set_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_set"
    ADD CONSTRAINT "move_workout_set_fk_1"
    FOREIGN KEY("assignmentId")
    REFERENCES "move_workout_assignment"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_set"
    ADD CONSTRAINT "move_workout_set_fk_2"
    FOREIGN KEY("sessionId")
    REFERENCES "move_workout_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_set"
    ADD CONSTRAINT "move_workout_set_fk_3"
    FOREIGN KEY("exerciseId")
    REFERENCES "move_assignment_exercise"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_template" table
--
ALTER TABLE ONLY "move_workout_template"
    ADD CONSTRAINT "move_workout_template_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_template"
    ADD CONSTRAINT "move_workout_template_fk_1"
    FOREIGN KEY("authorMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "move_workout_template_version" table
--
ALTER TABLE ONLY "move_workout_template_version"
    ADD CONSTRAINT "move_workout_template_version_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_template_version"
    ADD CONSTRAINT "move_workout_template_version_fk_1"
    FOREIGN KEY("authorMembershipId")
    REFERENCES "move_organization_membership"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "move_workout_template_version"
    ADD CONSTRAINT "move_workout_template_version_fk_2"
    FOREIGN KEY("sourceId")
    REFERENCES "move_workout_template"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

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
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR move
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('move', '20261130093748633', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261130093748633', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260824182354731', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182354731', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260910193913364-string-rate-limit-keys', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260910193913364-string-rate-limit-keys', "timestamp" = now();



-- MOVE tenant integrity constraints. Serverpod 4.0.2 model relations emit single-column FKs.
ALTER TABLE "move_trainer_member_assignment"
    ADD CONSTRAINT "move_trainer_assignment_trainer_tenant_fk"
        FOREIGN KEY ("organizationId", "trainerMembershipId")
        REFERENCES "move_organization_membership" ("organizationId", "id")
        ON DELETE CASCADE,
    ADD CONSTRAINT "move_trainer_assignment_member_tenant_fk"
        FOREIGN KEY ("organizationId", "memberMembershipId")
        REFERENCES "move_organization_membership" ("organizationId", "id")
        ON DELETE CASCADE,
    ADD CONSTRAINT "move_trainer_assignment_distinct_members_ck"
        CHECK ("trainerMembershipId" <> "memberMembershipId");

ALTER TABLE "move_organization"
    ADD CONSTRAINT "move_organization_personal_owner_ck"
        CHECK (("kind" = 'personal' AND "personalOwnerId" IS NOT NULL)
            OR ("kind" = 'team' AND "personalOwnerId" IS NULL));

ALTER TABLE "move_organization_invitation"
    ADD CONSTRAINT "move_invitation_pending_token_ck"
        CHECK (("status" = 'pending') = ("tokenHash" IS NOT NULL));

-- MOVE tenant constraints for Serverpod's generated single-column relations.
ALTER TABLE "move_workout_assignment"
  ADD CONSTRAINT "move_workout_member_same_tenant" FOREIGN KEY ("organizationId", "membershipId")
    REFERENCES "move_organization_membership" ("organizationId", "id") ON DELETE CASCADE,
  ADD CONSTRAINT "move_workout_revision_positive" CHECK ("revision" > 0);
ALTER TABLE "move_assignment_exercise"
  ADD CONSTRAINT "move_exercise_same_tenant" FOREIGN KEY ("organizationId", "assignmentId")
    REFERENCES "move_workout_assignment" ("organizationId", "id") ON DELETE CASCADE;
ALTER TABLE "move_workout_session"
  ADD CONSTRAINT "move_session_same_tenant" FOREIGN KEY ("organizationId", "assignmentId")
    REFERENCES "move_workout_assignment" ("organizationId", "id") ON DELETE CASCADE;
ALTER TABLE "move_workout_change_event"
  ADD CONSTRAINT "move_event_same_tenant" FOREIGN KEY ("organizationId", "assignmentId")
    REFERENCES "move_workout_assignment" ("organizationId", "id") ON DELETE CASCADE;
ALTER TABLE "move_workout_set"
  ADD CONSTRAINT "move_set_session_same_assignment"
    FOREIGN KEY ("organizationId", "assignmentId", "sessionId")
    REFERENCES "move_workout_session" ("organizationId", "assignmentId", "id") ON DELETE CASCADE,
  ADD CONSTRAINT "move_set_exercise_same_assignment"
    FOREIGN KEY ("organizationId", "assignmentId", "exerciseId")
    REFERENCES "move_assignment_exercise" ("organizationId", "assignmentId", "id") ON DELETE CASCADE,
  ADD CONSTRAINT "move_workout_set_positive_ordinal" CHECK ("ordinal" > 0);
CREATE UNIQUE INDEX "move_workout_one_active_session"
  ON "move_workout_session" ("organizationId") WHERE "active";

-- MOVE team-workout integrity constraints.

ALTER TABLE "move_exercise" ADD CONSTRAINT "move_exercise_category_tenant_fk"
  FOREIGN KEY ("organizationId", "categoryId") REFERENCES "move_exercise_category" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_template_version" ADD CONSTRAINT "move_workout_template_version_template_tenant_fk"
  FOREIGN KEY ("organizationId", "sourceId") REFERENCES "move_workout_template" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_template_exercise" ADD CONSTRAINT "move_template_exercise_version_tenant_fk"
  FOREIGN KEY ("organizationId", "versionId") REFERENCES "move_workout_template_version" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_template_exercise" ADD CONSTRAINT "move_template_exercise_exercise_tenant_fk"
  FOREIGN KEY ("organizationId", "exerciseId") REFERENCES "move_exercise" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_plan_version" ADD CONSTRAINT "move_workout_plan_version_plan_tenant_fk"
  FOREIGN KEY ("organizationId", "sourceId") REFERENCES "move_workout_plan" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_plan_item" ADD CONSTRAINT "move_workout_plan_item_version_tenant_fk"
  FOREIGN KEY ("organizationId", "versionId") REFERENCES "move_workout_plan_version" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_plan_item" ADD CONSTRAINT "move_workout_plan_item_template_tenant_fk"
  FOREIGN KEY ("organizationId", "templateVersionId") REFERENCES "move_workout_template_version" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_program" ADD CONSTRAINT "move_workout_program_member_tenant_fk"
  FOREIGN KEY ("organizationId", "memberMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_program" ADD CONSTRAINT "move_workout_program_plan_tenant_fk"
  FOREIGN KEY ("organizationId", "planId") REFERENCES "move_workout_plan" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_assignment_exercise" ADD CONSTRAINT "move_assignment_exercise_exercise_tenant_fk"
  FOREIGN KEY ("organizationId", "exerciseId") REFERENCES "move_exercise" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_assignment" ADD CONSTRAINT "move_workout_assignment_template_tenant_fk"
  FOREIGN KEY ("organizationId", "templateVersionId") REFERENCES "move_workout_template_version" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_assignment" ADD CONSTRAINT "move_workout_assignment_assigner_tenant_fk"
  FOREIGN KEY ("organizationId", "assignedByMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_exercise" ADD CONSTRAINT "move_exercise_author_tenant_fk"
  FOREIGN KEY ("organizationId", "authorMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_template" ADD CONSTRAINT "move_workout_template_author_tenant_fk"
  FOREIGN KEY ("organizationId", "authorMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_template_version" ADD CONSTRAINT "move_workout_template_version_author_tenant_fk"
  FOREIGN KEY ("organizationId", "authorMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_plan" ADD CONSTRAINT "move_workout_plan_author_tenant_fk"
  FOREIGN KEY ("organizationId", "authorMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_plan_version" ADD CONSTRAINT "move_workout_plan_version_author_tenant_fk"
  FOREIGN KEY ("organizationId", "authorMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "move_workout_program" ADD CONSTRAINT "move_workout_program_author_tenant_fk"
  FOREIGN KEY ("organizationId", "authorMembershipId") REFERENCES "move_organization_membership" ("organizationId", "id")
  DEFERRABLE INITIALLY DEFERRED;

CREATE UNIQUE INDEX "move_plan_version_scope_parent"
  ON "move_workout_plan_version" ("organizationId", "sourceId", "id");
ALTER TABLE "move_workout_program" ADD CONSTRAINT "move_program_version_plan_fk"
  FOREIGN KEY ("organizationId", "planId", "planVersionId")
  REFERENCES "move_workout_plan_version" ("organizationId", "sourceId", "id")
  DEFERRABLE INITIALLY DEFERRED;

CREATE UNIQUE INDEX "move_program_scope_member"
  ON "move_workout_program" ("organizationId", "memberMembershipId", "id");
ALTER TABLE "move_workout_assignment" ADD CONSTRAINT "move_workout_program_member_fk"
  FOREIGN KEY ("organizationId", "membershipId", "programId")
  REFERENCES "move_workout_program" ("organizationId", "memberMembershipId", "id")
  DEFERRABLE INITIALLY DEFERRED;
ALTER TABLE "move_workout_assignment" ADD CONSTRAINT "move_workout_program_slot_pair"
  CHECK (("programId" IS NULL) = ("sourceSlotId" IS NULL));

UPDATE "move_workout_session" AS session
  SET "memberMembershipId" = assignment."membershipId"
  FROM "move_workout_assignment" AS assignment
  WHERE session."assignmentId" = assignment."id";
CREATE UNIQUE INDEX "move_workout_scope_subject"
  ON "move_workout_assignment" ("organizationId", "id", "membershipId");
ALTER TABLE "move_workout_session" ADD CONSTRAINT "move_session_member_assignment_fk"
  FOREIGN KEY ("organizationId", "assignmentId", "memberMembershipId")
  REFERENCES "move_workout_assignment" ("organizationId", "id", "membershipId")
  DEFERRABLE INITIALLY DEFERRED;
ALTER TABLE "move_workout_session" ADD CONSTRAINT "move_session_requires_member"
  CHECK ("memberMembershipId" IS NOT NULL);
DROP INDEX "move_workout_one_active_session";
CREATE UNIQUE INDEX "move_workout_one_active_member_session"
  ON "move_workout_session" ("memberMembershipId") WHERE "active";

COMMIT;
