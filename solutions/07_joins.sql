-- Solutions: 07_joins
SELECT s.first_name, s.last_name, c.course_name
FROM academic.students AS s
JOIN academic.student_courses AS sc ON sc.student_id = s.student_id
JOIN academic.courses AS c ON c.course_id = sc.course_id
ORDER BY s.student_id, c.course_id;
SELECT c.course_name, COUNT(sc.student_id) AS registration_count
FROM academic.courses AS c
LEFT JOIN academic.student_courses AS sc ON sc.course_id = c.course_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_name;
SELECT s.student_id, s.first_name, s.last_name, c.course_name
FROM academic.students AS s
LEFT JOIN academic.student_courses AS sc ON sc.student_id = s.student_id
LEFT JOIN academic.courses AS c ON c.course_id = sc.course_id
ORDER BY s.student_id;
