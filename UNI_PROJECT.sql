BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "courses" (
	"course_id"	INTEGER,
	"course_code"	TEXT NOT NULL UNIQUE,
	"title"	TEXT NOT NULL,
	"credits"	INTEGER NOT NULL CHECK("credits" BETWEEN 1 AND 10),
	"department_id"	INTEGER NOT NULL,
	"instructor_id"	INTEGER,
	PRIMARY KEY("course_id" AUTOINCREMENT),
	FOREIGN KEY("department_id") REFERENCES "departments"("department_id") ON DELETE RESTRICT ON UPDATE CASCADE,
	FOREIGN KEY("instructor_id") REFERENCES "instructors"("instructor_id") ON DELETE SET NULL ON UPDATE CASCADE
);
CREATE TABLE IF NOT EXISTS "departments" (
	"department_id"	INTEGER,
	"department_name"	TEXT NOT NULL UNIQUE,
	"building"	TEXT NOT NULL,
	PRIMARY KEY("department_id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "enrollments" (
	"enrollment_id"	INTEGER,
	"student_id"	INTEGER NOT NULL,
	"course_id"	INTEGER NOT NULL,
	"semester"	TEXT NOT NULL,
	"grade"	REAL CHECK("grade" IS NULL OR ("grade" >= 1.0 AND "grade" <= 5.0)),
	PRIMARY KEY("enrollment_id" AUTOINCREMENT),
	UNIQUE("student_id","course_id","semester"),
	FOREIGN KEY("course_id") REFERENCES "courses"("course_id") ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY("student_id") REFERENCES "students"("student_id") ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE IF NOT EXISTS "instructors" (
	"instructor_id"	INTEGER,
	"full_name"	TEXT NOT NULL,
	"email"	TEXT NOT NULL UNIQUE,
	"department_id"	INTEGER NOT NULL,
	PRIMARY KEY("instructor_id" AUTOINCREMENT),
	FOREIGN KEY("department_id") REFERENCES "departments"("department_id") ON DELETE RESTRICT ON UPDATE CASCADE
);
CREATE TABLE IF NOT EXISTS "students" (
	"student_id"	INTEGER,
	"full_name"	TEXT NOT NULL,
	"email"	TEXT NOT NULL UNIQUE,
	"enrollment_year"	INTEGER NOT NULL CHECK("enrollment_year" >= 2000),
	PRIMARY KEY("student_id" AUTOINCREMENT)
);
INSERT INTO "courses" VALUES (1,'CS101','Intro to Databases',5,1,1);
INSERT INTO "courses" VALUES (2,'BUS102','Digital Business',5,2,2);
INSERT INTO "departments" VALUES (1,'Computer Science','Building A');
INSERT INTO "departments" VALUES (2,'Business','Building B');
INSERT INTO "enrollments" VALUES (1,1,1,'2026-Spring',1.3);
INSERT INTO "enrollments" VALUES (2,2,1,'2026-Spring',2.0);
INSERT INTO "enrollments" VALUES (3,2,2,'2026-Spring',1.3);
INSERT INTO "instructors" VALUES (1,'Dr. Weber','weber@uni.edu',1);
INSERT INTO "instructors" VALUES (2,'Prof. Schmidt','schmidt@uni.edu',2);
INSERT INTO "students" VALUES (1,'Alex Meyer','alex.meyer@uni.edu',2025);
INSERT INTO "students" VALUES (2,'Nina Patel','nina.patel@uni.edu',2026);
CREATE INDEX IF NOT EXISTS "idx_courses_department" ON "courses" (
	"department_id"
);
CREATE INDEX IF NOT EXISTS "idx_courses_instructor" ON "courses" (
	"instructor_id"
);
CREATE INDEX IF NOT EXISTS "idx_enrollments_course" ON "enrollments" (
	"course_id"
);
CREATE INDEX IF NOT EXISTS "idx_enrollments_student" ON "enrollments" (
	"student_id"
);
CREATE INDEX IF NOT EXISTS "idx_instructors_department" ON "instructors" (
	"department_id"
);
COMMIT;
