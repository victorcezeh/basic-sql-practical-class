-- Solutions: 09_transactions
BEGIN;
UPDATE academic.students SET department = 'Mathematics' WHERE student_id = 2;
ROLLBACK;
SELECT student_id, department FROM academic.students WHERE student_id = 2;
BEGIN;
UPDATE academic.students SET department = 'Mathematics' WHERE student_id = 2;
COMMIT;
