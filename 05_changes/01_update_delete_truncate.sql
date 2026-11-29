-- LESSON 5: Change or remove rows. Read this whole file before running it.
-- BEFORE YOU RUN: load the sample data. These commands change the database.
-- UPDATE and DELETE can affect many rows if their WHERE line is missing.

-- First look at student 3. In the fresh sample data this is Peter.
-- Previewing helps us check the row before changing it.
SELECT * FROM academic.students WHERE student_id = 3;

-- UPDATE changes the department value for student 3 only.
-- WHERE identifies which row to change. Without WHERE, every student's
-- department would be changed. EXPECT: PostgreSQL says UPDATE 1.
UPDATE academic.students
SET department = 'Software Engineering'
WHERE student_id = 3;

-- Look again to confirm the new department.
SELECT * FROM academic.students WHERE student_id = 3;

-- DELETE removes rows permanently from this table.
-- This example is turned off (commented) so it will NOT run with this file.
-- To practice later, remove the two dashes at the start, select just this
-- statement, and run it. EXPECT: student 4 is removed.
-- DELETE FROM academic.students WHERE student_id = 4;

-- TRUNCATE empties the entire registrations table but leaves the table itself.
-- This example is also turned off. If run, all students' course registrations
-- disappear. Be sure you intend that before removing the comment marks.
-- TRUNCATE TABLE academic.student_courses;
