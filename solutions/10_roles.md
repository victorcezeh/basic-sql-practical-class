-- Solutions: 10_roles
-- USAGE permits resolving/accessing objects in the schema; table permissions
-- such as SELECT are separate and must also be granted.
-- The student group receives SELECT on students and courses, and SELECT, INSERT
-- on student_courses.
SELECT has_table_privilege(current_user, 'academic.students', 'SELECT');
