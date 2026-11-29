-- LESSON 3: Put practice information into our empty tables.
-- BEFORE YOU RUN THIS FILE: connect to university and first run the table lesson.
-- Run this file once. Running it again tries to add the same emails and codes,
-- which are UNIQUE, so PostgreSQL will show an error instead of making copies.
-- The names and email addresses below are made up for this classroom exercise.

-- Add four student rows. Text goes inside single quotes. Commas separate values.
-- We leave out student_id because PostgreSQL generates it for us.
INSERT INTO academic.students
    (first_name, last_name, email, gender, department, admission_year)
VALUES
    ('John', 'Doe', 'john@example.com', 'Male', 'Computer Science', 2024),
    ('Mary', 'James', 'mary@example.com', 'Female', 'Computer Science', 2023),
    ('Peter', 'Smith', 'peter@example.com', 'Male', 'Information Systems', 2025),
    ('Sarah', 'David', 'sarah@example.com', 'Female', 'Computer Science', 2024);
-- RESULT: PostgreSQL reports that 4 rows were inserted. Their IDs are 1 to 4
-- if these are the first student rows in this new practice database.

-- Add three courses. Their course IDs will be 1, 2, and 3 in a fresh database.
INSERT INTO academic.courses (course_name, course_code, credit_unit)
VALUES
    ('Database Systems', 'COSC701', 3),
    ('Operating Systems', 'COSC702', 3),
    ('Computer Networks', 'COSC703', 2);
-- RESULT: PostgreSQL reports that 3 rows were inserted.

-- Register students by using their numbers and course numbers.
-- For example, (1, 1) connects student 1 to course 1. The names are in the
-- other tables; this table only needs the matching ID numbers.
INSERT INTO academic.student_courses (student_id, course_id)
VALUES
    (1, 1), -- John takes Database Systems.
    (1, 2), -- John also takes Operating Systems.
    (2, 1), -- Mary takes Database Systems.
    (2, 3); -- Mary also takes Computer Networks.
-- RESULT: there are four registrations. We did not list a date, so today's
-- date is filled in automatically for each registration.
