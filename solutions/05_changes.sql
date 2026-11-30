-- Solutions: 05_changes
UPDATE academic.students SET department = 'Mathematics' WHERE email = 'sarah@example.com';
SELECT * FROM academic.students WHERE email = 'peter@example.com';
BEGIN;
UPDATE academic.courses SET credit_unit = 3 WHERE course_code = 'COSC703';
SELECT * FROM academic.courses WHERE course_code = 'COSC703';
ROLLBACK;
