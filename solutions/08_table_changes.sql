-- Solutions: 08_table_changes
ALTER TABLE academic.courses ADD COLUMN website VARCHAR(200);
ALTER TABLE academic.courses RENAME COLUMN website TO course_website;
\d academic.courses
