BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "move_assignment_exercise" ADD COLUMN "exerciseId" uuid;
ALTER TABLE "move_assignment_exercise" ADD COLUMN "instructions" text;
ALTER TABLE "move_assignment_exercise" ADD COLUMN "equipment" text;
ALTER TABLE "move_assignment_exercise" ADD COLUMN "mediaUrl" text;
--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "move_workout_assignment" ADD COLUMN "assignedByMembershipId" uuid;
ALTER TABLE "move_workout_assignment" ADD COLUMN "templateVersionId" uuid;
ALTER TABLE "move_workout_assignment" ADD COLUMN "programId" uuid;
ALTER TABLE "move_workout_assignment" ADD COLUMN "sourceSlotId" uuid;
CREATE UNIQUE INDEX "move_workout_program_slot" ON "move_workout_assignment" USING btree ("organizationId", "programId", "sourceSlotId");
--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION ALTER TABLE
--
ALTER TABLE "move_workout_session" ADD COLUMN "memberMembershipId" uuid;
--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "move_assignment_exercise"
    ADD CONSTRAINT "move_assignment_exercise_fk_2"
    FOREIGN KEY("exerciseId")
    REFERENCES "move_exercise"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;
--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "move_exercise_category"
    ADD CONSTRAINT "move_exercise_category_fk_0"
    FOREIGN KEY("organizationId")
    REFERENCES "move_organization"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
