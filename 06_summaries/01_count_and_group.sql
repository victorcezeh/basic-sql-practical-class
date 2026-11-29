-- LESSON 6: Ask for totals and summaries instead of listing every student.
-- BEFORE YOU RUN: insert the sample data first. These SELECT statements only
-- display results; they do not change your tables.

-- COUNT(*) counts rows. AS gives the result column a friendly label.
-- EXPECT: 4, because there are four sample students.
SELECT COUNT(*) AS total_students FROM academic.students;

-- MAX finds the largest year. EXPECT: 2025, the newest admission year.
SELECT MAX(admission_year) AS newest_admission FROM academic.students;

-- MIN finds the smallest year. EXPECT: 2023, the earliest admission year.
SELECT MIN(admission_year) AS earliest_admission FROM academic.students;

-- AVG calculates an average. The answer may include decimal places.
SELECT AVG(admission_year) AS average_admission_year FROM academic.students;

-- SUM adds the credit units of all three sample courses. EXPECT: 8.
SELECT SUM(credit_unit) AS total_course_credits FROM academic.courses;

-- GROUP BY collects rows with the same department into a group.
-- COUNT then counts how many students are in each department.
-- EXPECT: Computer Science has 3; Information Systems has 1.
SELECT department, COUNT(*) AS total_students
FROM academic.students
GROUP BY department;

-- HAVING filters groups after the count has been made.
-- EXPECT: only Computer Science appears because its count is more than 1.
SELECT department, COUNT(*) AS total_students
FROM academic.students
GROUP BY department
HAVING COUNT(*) > 1;

-- Remember: WHERE chooses individual rows before grouping; HAVING chooses
-- completed groups after GROUP BY.
