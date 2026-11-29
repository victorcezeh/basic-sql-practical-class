-- LESSON 7: Show information that is stored in more than one table.
-- BEFORE YOU RUN: insert the sample data first.
-- A JOIN matches rows using their related ID numbers.
-- AS gives a short nickname to a table so the query is easier to read:
-- students AS s means we can write s instead of the full table name.

-- INNER JOIN keeps only rows where a match exists in every joined table.
-- We match each student to their registration, then the registration to a course.
-- EXPECT: four rows. John and Mary each appear twice because each takes two
-- courses. Repeated names are expected; each row is one student-course match.
SELECT s.first_name, s.last_name, c.course_name
FROM academic.students AS s
INNER JOIN academic.student_courses AS sc ON s.student_id = sc.student_id
INNER JOIN academic.courses AS c ON sc.course_id = c.course_id
ORDER BY s.student_id;

-- LEFT JOIN keeps every row from the table named first (students), even when
-- it has no matching registration. In that case, course_name will show NULL.
-- EXPECT: all four students are included. The current sample has courses only
-- for John and Mary. Try adding a new student without a registration to see NULL.
SELECT s.first_name, s.last_name, c.course_name
FROM academic.students AS s
LEFT JOIN academic.student_courses AS sc ON s.student_id = sc.student_id
LEFT JOIN academic.courses AS c ON sc.course_id = c.course_id
ORDER BY s.student_id;

-- INNER and LEFT JOIN are the best ones to learn first. Other join types can
-- be explored later when you are comfortable matching the ID columns.
