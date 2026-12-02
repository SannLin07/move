BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "move_assignment_exercise" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "assignmentId" uuid NOT NULL,
    "position" bigint NOT NULL,
    "name" text NOT NULL,
    "sets" bigint NOT NULL,
    "target" bigint NOT NULL,
    "unit" text NOT NULL,
    "restSeconds" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_assignment_exercise_position" ON "move_assignment_exercise" USING btree ("assignmentId", "position");
CREATE UNIQUE INDEX "move_assignment_exercise_scope" ON "move_assignment_exercise" USING btree ("organizationId", "assignmentId", "id");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "move_sync_scope_head" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "sequence" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "move_sync_head_scope" ON "move_sync_scope_head" USING btree ("organizationId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "move_workout_assignment" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "membershipId" uuid NOT NULL,
    "workoutId" uuid NOT NULL,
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

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "move_workout_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    "organizationId" uuid NOT NULL,
    "assignmentId" uuid NOT NULL,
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "move_sync_scope_head"
    ADD CONSTRAINT "move_sync_scope_head_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "move_workout_mutation_receipt"
    ADD CONSTRAINT "move_workout_mutation_receipt_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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

--
-- MIGRATION VERSION FOR move
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('move', '20261129174040116', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261129174040116', "timestamp" = now();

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


COMMIT;
