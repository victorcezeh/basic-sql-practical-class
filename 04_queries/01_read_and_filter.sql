-- LESSON 4: Ask questions about the information in our tables.
-- BEFORE YOU RUN THIS FILE: insert the sample data first.
-- These are read-only examples: SELECT shows results and does not change data.

-- The star (*) is a shortcut meaning "show every column".
-- EXPECT: four student rows, with all their details.
SELECT * FROM academic.students;

-- Name only the columns you want to see, separated by commas.
-- EXPECT: the same students, but only their first name, last name, and email.
SELECT first_name, last_name, email
FROM academic.students;

-- WHERE means "only show rows that match this condition".
-- Text comparisons use single quotes. EXPECT: John, Mary, and Sarah.
SELECT * FROM academic.students
WHERE department = 'Computer Science';

-- AND means both conditions must be true on the same row.
-- EXPECT: Computer Science students admitted in 2024 (John and Sarah).
SELECT first_name, last_name, admission_year
FROM academic.students
WHERE department = 'Computer Science'
  AND admission_year = 2024;

-- OR means either condition can be true.
-- EXPECT: students from either of these two departments.
SELECT first_name, last_name, department
FROM academic.students
WHERE department = 'Computer Science'
   OR department = 'Information Systems';

-- ORDER BY sorts the results. ASC means A-to-Z or smallest-to-largest.
-- EXPECT: names in alphabetical order.
SELECT first_name, last_name
FROM academic.students
ORDER BY first_name ASC;

-- DESC means reverse order. EXPECT: newest admission year appears first.
SELECT first_name, admission_year
FROM academic.students
ORDER BY admission_year DESC;

-- LIMIT caps how many rows are shown. EXPECT: only two students.
SELECT * FROM academic.students LIMIT 2;

-- LIKE searches for a text pattern. % means "any characters can come here".
-- 'J%' means the name starts with J. LIKE checks the same letter case.
SELECT first_name FROM academic.students WHERE first_name LIKE 'J%';

-- ILIKE is PostgreSQL's case-insensitive version. Lowercase j still finds John.
SELECT first_name FROM academic.students WHERE first_name ILIKE 'j%';

-- DISTINCT removes repeated values in the displayed result.
-- EXPECT: each department appears once even if many students share it.
SELECT DISTINCT department FROM academic.students;

-- NULL means no value was entered. Use IS NULL (not = NULL) to find it.
-- EXPECT: no rows currently, because every sample student has a gender value.
SELECT first_name, gender
FROM academic.students
WHERE gender IS NULL;
