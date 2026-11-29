-- OPTIONAL LESSON 10: Roles and permissions.
-- Ask your instructor before using this file. It is intended for an instructor
-- or database administrator because normal student accounts may not have access.
-- Run while connected to university. Run this file only once: a role name can
-- only be created once. If a role already exists, CREATE ROLE will report an error.

-- A role is an account or permission group. NOLOGIN makes these roles groups:
-- they cannot be used to sign in directly. We will give them different abilities.
CREATE ROLE analyst NOLOGIN;
CREATE ROLE student NOLOGIN;
CREATE ROLE lecturer NOLOGIN;
-- EXPECT: three permission groups are created.

-- CONNECT allows each group to connect to the university database.
GRANT CONNECT ON DATABASE university TO analyst, student, lecturer;

-- USAGE lets a role access names inside the academic schema. It does not by
-- itself allow reading table rows; table permissions are granted separately.
GRANT USAGE ON SCHEMA academic TO analyst, student, lecturer;

-- Analysts can read (SELECT) all academic tables that exist right now.
GRANT SELECT ON ALL TABLES IN SCHEMA academic TO analyst;

-- Students can read students and courses. They may read and add registrations.
-- INSERT means add a new row; it does not allow changing or deleting rows.
GRANT SELECT ON academic.students, academic.courses TO student;
GRANT SELECT, INSERT ON academic.student_courses TO student;

-- Lecturers can read student rows and update existing student values.
GRANT SELECT, UPDATE ON academic.students TO lecturer;

-- Show the name of the account currently connected to the database.
SELECT current_user;

-- This returns true or false: does the current account have SELECT permission?
-- The answer describes the current account, not necessarily the analyst group.
SELECT has_table_privilege(current_user, 'academic.students', 'SELECT');

-- Role membership lets a login inherit a group's permissions. These commands
-- are examples only. The example_login role does not exist, so leave commented.
-- An instructor can replace it with a real login role if one has been created.
-- GRANT analyst TO example_login;
-- REVOKE analyst FROM example_login;

-- Default privileges can give analysts SELECT on future tables too. This setting
-- belongs to the role that runs it; it does not change tables made by everyone.
-- ALTER DEFAULT PRIVILEGES IN SCHEMA academic GRANT SELECT ON TABLES TO analyst;

-- Password creation and superuser privileges are administrator topics.
-- Do not add passwords or make practice accounts superusers for this lesson.
