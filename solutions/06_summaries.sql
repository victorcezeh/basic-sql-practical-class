-- Solutions: 06_summaries
SELECT COUNT(*) AS total_courses FROM academic.courses;
SELECT AVG(credit_unit) AS average_credit_units FROM academic.courses;
SELECT department, COUNT(*) AS total_students
FROM academic.students GROUP BY department ORDER BY total_students DESC;
SELECT department, COUNT(*) AS total_students
FROM academic.students GROUP BY department HAVING COUNT(*) >= 2;
