-- Solutions: 03_data
INSERT INTO academic.students (first_name, last_name, email, department, admission_year)
VALUES ('Amina', 'Yusuf', 'amina.yusuf@example.com', 'Mathematics', 2025);
INSERT INTO academic.courses (course_name, course_code, credit_unit)
VALUES ('Data Fundamentals', 'COSC704', 3);
-- Look up IDs by unique email and code, then register their matching IDs.
INSERT INTO academic.student_courses (student_id, course_id)
SELECT s.student_id, c.course_id
FROM academic.students AS s
CROSS JOIN academic.courses AS c
WHERE s.email = 'amina.yusuf@example.com'
  AND c.course_code = 'COSC704';
