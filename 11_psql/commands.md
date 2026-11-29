# psql commands: directions for the terminal

This lesson is for the `psql` terminal only. These commands start with a backslash (`\`). They are special instructions understood by psql, not SQL statements. Do not put a semicolon after them.

First, open psql and connect to the practice database. Type one command, press Enter, and look at the response.

- `\l` lists databases. Look for `university` in the list.
- `\c university` connects to the university database. psql should confirm the new connection.
- `\dn` lists schemas. After the table lesson, you should see `academic`.
- `\dt` lists tables visible in the current search path. It may show none if `academic` is not in that path.
- `\dt academic.*` lists tables in the academic schema. After the table lesson, expect `students`, `courses`, and `student_courses`.
- `\du` lists PostgreSQL roles. Your list may differ depending on who created them.
- `\d academic.students` describes the students table: columns, types, and keys.
- `\conninfo` tells you which database and server you are connected to.
- `\q` exits psql.

## Run an SQL file from psql

Use psql's `\i` command followed by the full path to a file. Replace the example path with the real path on your computer. Use forward slashes in the path:

```text
\i 'C:/path/to/basic-sql-practical-class/02_tables/01_create_tables.sql'
```

psql will run the statements in the file and show a response for each one. If you use pgAdmin, open the `.sql` file in Query Tool and use its Run button instead; do not type `\i` into the Query Tool.

## Optional: choose a default schema

A schema is a folder for tables. Our tables are in `academic`, so writing `academic.students` always identifies the right table. You can also tell PostgreSQL to look in `academic` automatically for this connection:

```sql
SET search_path TO academic, public;
```

This is SQL, so it ends with a semicolon. It only changes the current connection's lookup path; the tables are still inside the academic schema.
