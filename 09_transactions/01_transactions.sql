-- LESSON 9: Practice saving and cancelling a change.
-- BEFORE YOU RUN: load the sample data. Run statements in order.
-- BEGIN starts a transaction: a temporary work period for database changes.
-- ROLLBACK cancels changes in that work period. COMMIT saves them.

-- First, see student 1's current department (John in the sample data).
SELECT student_id, department FROM academic.students WHERE student_id = 1;

-- Start a transaction and make a temporary change.
BEGIN;
UPDATE academic.students
SET department = 'Data Science'
WHERE student_id = 1;
-- Within the transaction, you can see the changed value.
SELECT student_id, department FROM academic.students WHERE student_id = 1;
-- ROLLBACK cancels the update. EXPECT: the department returns to its old value.
ROLLBACK;
-- Check: the department should be the same as before BEGIN.
SELECT student_id, department FROM academic.students WHERE student_id = 1;

-- Now try a change that you want to keep. This section ends with COMMIT.
BEGIN;
UPDATE academic.students
SET department = 'Data Science'
WHERE student_id = 1;
-- COMMIT saves the change. You cannot undo a committed change with ROLLBACK.
COMMIT;
-- EXPECT: Data Science is now shown for student 1.
SELECT student_id, department FROM academic.students WHERE student_id = 1;
