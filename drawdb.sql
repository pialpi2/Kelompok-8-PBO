CREATE TABLE IF NOT EXISTS "user" (
	"user_id" SERIAL NOT NULL UNIQUE,
	"name" VARCHAR(255),
	"email" VARCHAR(255),
	"phone" VARCHAR(255),
	"password_hash" TEXT,
	"role" VARCHAR(255),
	"is_anonymous" BOOLEAN,
	"created_at" TIMESTAMP,
	PRIMARY KEY("user_id")
);


CREATE INDEX "users_index_0"
ON "user" ();
CREATE INDEX "users_index_1"
ON "user" ();

CREATE TABLE IF NOT EXISTS "counselors" (
	"counselors_id" SERIAL NOT NULL UNIQUE,
	"user_id" INTEGER,
	"license" INTEGER,
	"specialization" VARCHAR(20),
	"bio" TEXT,
	"rating_avg" NUMERIC,
	"availability" VARCHAR(200),
	"created_at" TIMESTAMP,
	PRIMARY KEY("counselors_id")
);




CREATE TABLE IF NOT EXISTS "sessions" (
	"sessions_id" SERIAL NOT NULL UNIQUE,
	"user_id" INTEGER,
	"counselor_id" INTEGER,
	"type" VARCHAR(20),
	"scheduled_at" TIMESTAMP,
	"started_at" TIMESTAMP,
	"ended_at" TIMESTAMP,
	"status" VARCHAR(30),
	PRIMARY KEY("sessions_id")
);




CREATE TABLE IF NOT EXISTS "message" (
	"message_id" SERIAL NOT NULL UNIQUE,
	"sessions_id" INTEGER,
	"sender_user_id " INTEGER,
	"content " TEXT,
	"sent_at " TIMESTAMP,
	"encrypted_flag" BOOLEAN,
	PRIMARY KEY("message_id")
);




CREATE TABLE IF NOT EXISTS "counsoler_note" (
	"note_id" SERIAL NOT NULL UNIQUE,
	"sessions_id" INTEGER,
	"counselor_id " INTEGER,
	"user_id " INTEGER,
	"note_text" TEXT,
	"private_flag" BOOLEAN,
	"created_at" TIMESTAMP,
	PRIMARY KEY("note_id")
);




CREATE TABLE IF NOT EXISTS "rating" (
	"rating_id" SERIAL NOT NULL UNIQUE,
	"session_id " INTEGER,
	"user_id" INTEGER,
	"counselor_id" INTEGER,
	"score" SMALLINT,
	"review" TEXT(65535),
	"created_at" TIMESTAMP,
	PRIMARY KEY("rating_id")
);




CREATE TABLE IF NOT EXISTS "admin" (
	"admin_id" SERIAL NOT NULL UNIQUE,
	"user_id" INTEGER,
	"permissions" JSON,
	PRIMARY KEY("admin_id")
);




CREATE TABLE IF NOT EXISTS "article" (
	"article_id" SERIAL NOT NULL UNIQUE,
	"title" TEXT,
	"body" TEXT,
	"admin_id" INTEGER,
	"tags" TEXT,
	"published_at" TIMESTAMP,
	PRIMARY KEY("article_id")
);




CREATE TABLE IF NOT EXISTS "comment" (
	"comment_id" SERIAL NOT NULL UNIQUE,
	"article_id" INTEGER,
	"user_id " INTEGER,
	"content" TEXT,
	"created_at " TIMESTAMP,
	"is_anonymous" BOOLEAN,
	PRIMARY KEY("comment_id")
);




CREATE TABLE IF NOT EXISTS "prescriptions" (
	"prescription_id" SERIAL,
	"session_id" INTEGER,
	"issued_by" INTEGER,
	"issued_to" INTEGER,
	"prescription" TEXT,
	"created_at" TIMESTAMP DEFAULT NOW(),
	PRIMARY KEY("prescription_id")
);




CREATE TABLE IF NOT EXISTS "pharmacies" (
	"pharmacy_id" SERIAL,
	"name" VARCHAR(200),
	"address" TEXT,
	"phone" VARCHAR(30),
	"user_id" INTEGER,
	PRIMARY KEY("pharmacy_id")
);




CREATE TABLE IF NOT EXISTS "payments" (
	"payment_id" SERIAL,
	"user_id" INTEGER,
	"session_id" INTEGER,
	"amount" NUMERIC(12,2),
	"method" VARCHAR(50),
	"status" VARCHAR(30),
	"created_at" TIMESTAMP DEFAULT NOW(),
	PRIMARY KEY("payment_id")
);




CREATE TABLE IF NOT EXISTS "medications" (
	"medications_id" SERIAL,
	"user_id" INTEGER NOT NULL,
	"name" VARCHAR(100) NOT NULL,
	"dosage" VARCHAR(50),
	"instructions" TEXT,
	"start_date" DATE,
	"end_date" DATE,
	"created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("medications_id")
);




CREATE TABLE IF NOT EXISTS "medication_schedules" (
	"user_id" SERIAL,
	"medication_id" INTEGER NOT NULL,
	"time" TIME NOT NULL,
	"frequency" VARCHAR(50) NOT NULL,
	"created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY("user_id")
);




CREATE TABLE IF NOT EXISTS "medication_logs" (
	"user_id" SERIAL,
	"schedule_id" INTEGER NOT NULL,
	"log_time" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	"status" VARCHAR(20) CHECK("[object Object]" IN taken AND missed),
	"note" TEXT,
	PRIMARY KEY("user_id")
);



ALTER TABLE "counselors"
ADD FOREIGN KEY("counselors_id") REFERENCES "rating"("counselor_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "counselors"
ADD FOREIGN KEY("counselors_id") REFERENCES "sessions"("counselor_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "sessions"
ADD FOREIGN KEY("sessions_id") REFERENCES "message"("sessions_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "counselors"
ADD FOREIGN KEY("counselors_id") REFERENCES "counsoler_note"("counselor_id ")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "admin"
ADD FOREIGN KEY("admin_id") REFERENCES "article"("admin_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "article"
ADD FOREIGN KEY("article_id") REFERENCES "comment"("article_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "sessions"
ADD FOREIGN KEY("sessions_id") REFERENCES "prescriptions"("session_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "sessions"
ADD FOREIGN KEY("sessions_id") REFERENCES "payments"("session_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "user"
ADD FOREIGN KEY("user_id") REFERENCES "pharmacies"("user_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "medication_schedules"
ADD FOREIGN KEY("medication_id") REFERENCES "medications"("medications_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "medication_logs"
ADD FOREIGN KEY("schedule_id") REFERENCES "medication_schedules"("user_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;
ALTER TABLE "user"
ADD FOREIGN KEY("user_id") REFERENCES "medications"("user_id")
ON UPDATE NO ACTION ON DELETE NO ACTION;