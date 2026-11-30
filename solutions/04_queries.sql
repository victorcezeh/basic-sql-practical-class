-- Solutions: 04_queries
SELECT first_name, last_name FROM academic.students WHERE department = 'Information Systems';
SELECT course_name, credit_unit FROM academic.courses ORDER BY credit_unit DESC;
SELECT first_name FROM academic.students WHERE first_name ILIKE 'S%';
SELECT DISTINCT department FROM academic.students;
