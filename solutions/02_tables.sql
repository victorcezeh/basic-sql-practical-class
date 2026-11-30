-- Solutions: 02_tables
CREATE SCHEMA practice;
CREATE TABLE practice.books (
    book_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(100) NOT NULL
);
\dt academic.*
\d academic.students
