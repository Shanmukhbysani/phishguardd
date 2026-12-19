BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "tokenHash" text NOT NULL,
    "pairingCode" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user_pairing_code_idx" ON "app_user" USING btree ("pairingCode");
CREATE UNIQUE INDEX "app_user_token_hash_idx" ON "app_user" USING btree ("tokenHash");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "chat_message" (
    "id" bigserial PRIMARY KEY,
    "caseId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "role" text NOT NULL,
    "kind" text NOT NULL,
    "text" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "chat_message_case_created_idx" ON "chat_message" USING btree ("caseId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "confirmed_scam" (
    "id" bigserial PRIMARY KEY,
    "indicatorType" text NOT NULL,
    "indicatorValue" text NOT NULL,
    "scamType" text,
    "verifiedBy" text NOT NULL,
    "verifiedAt" timestamp without time zone NOT NULL,
    "seenCount" bigint NOT NULL,
    "lastSeenAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "confirmed_scam_indicator_idx" ON "confirmed_scam" USING btree ("indicatorType", "indicatorValue");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "device_token" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "tokenHash" text NOT NULL,
    "kind" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "device_token_hash_idx" ON "device_token" USING btree ("tokenHash");
CREATE INDEX "device_token_user_idx" ON "device_token" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scam_case" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "source" text NOT NULL,
    "inputType" text NOT NULL,
    "status" text NOT NULL,
    "maskedText" text,
    "urls" json NOT NULL,
    "domains" json NOT NULL,
    "upiIds" json NOT NULL,
    "score" bigint,
    "verdict" text,
    "scamType" text,
    "language" text,
    "reasons" json NOT NULL,
    "userReason" text,
    "nextSteps" json NOT NULL,
    "whatHappensNext" text,
    "actions" json NOT NULL,
    "urgentSteps" json NOT NULL,
    "breakdown" json NOT NULL,
    "checksCompleted" text,
    "disagreement" boolean NOT NULL,
    "matchedConfirmed" boolean NOT NULL,
    "verifiedBy" text,
    "reviewerDecision" text,
    "published" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "scam_case_user_created_idx" ON "scam_case" USING btree ("userId", "createdAt");
CREATE INDEX "scam_case_published_idx" ON "scam_case" USING btree ("published");


--
-- MIGRATION VERSION FOR phishguard
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('phishguard', '20261219160604049', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219160604049', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
