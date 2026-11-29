-- LESSON 2: Make the place where our tables will live.
-- BEFORE YOU RUN THIS FILE: connect to the university database.
-- Run this file once, from top to bottom. It creates the schema and three tables.
-- A schema is like a labeled folder inside a database. Our folder is academic.
CREATE SCHEMA academic;

-- TABLE 1: students stores one row for each student.
CREATE TABLE academic.students (
    -- INTEGER means a whole number. IDENTITY asks PostgreSQL to make the next
    -- number for us. PRIMARY KEY means this number identifies one student only.
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    -- VARCHAR(50) stores text up to 50 characters. NOT NULL means this is required.
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    -- UNIQUE prevents two students from using the same email address.
    email VARCHAR(100) UNIQUE NOT NULL,
    -- These details are optional because they do not say NOT NULL.
    gender VARCHAR(10),
    department VARCHAR(100),
    admission_year INTEGER
);
-- When PostgreSQL finishes, you have an empty students table.

-- TABLE 2: courses stores one row for each course offered.
CREATE TABLE academic.courses (
    -- PostgreSQL automatically assigns a different course number to each row.
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    credit_unit INTEGER NOT NULL
);

-- TABLE 3: student_courses records which student takes which course.
-- Why is this a separate table? One student can take many courses and each
-- course can have many students. This table connects those two lists.
CREATE TABLE academic.student_courses (
    -- REFERENCES means the student number must already exist in students.
    student_id INTEGER REFERENCES academic.students(student_id),
    -- This course number must already exist in courses.
    course_id INTEGER REFERENCES academic.courses(course_id),
    -- If we do not enter a date, PostgreSQL fills in today's date.
    registration_date DATE DEFAULT CURRENT_DATE,
    -- These two numbers together identify a registration. This stops a student
    -- from registering for the same course twice.
    PRIMARY KEY (student_id, course_id)
);

-- RESULT: there are now three empty tables. The next lesson fills them with rows.
-- In psql, \dt academic.* lists these tables. In pgAdmin, look under Schemas.
