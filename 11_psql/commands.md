# SQL Shell (psql) commands

This guide is for **SQL Shell (psql)**, installed with PostgreSQL. Open it from the Windows Start menu by searching for **SQL Shell (psql)**. You do not need to open Command Prompt or PowerShell.

When SQL Shell asks for Server, Database, Port, and Username, press Enter to accept the values in square brackets, or type the values your instructor gave you. Enter your PostgreSQL password when asked. The password might not appear as you type; that is normal.

Once connected, the prompt shows the current database. For example, `postgres=#` means you are connected to `postgres`; `university=#` means you are connected to `university`.

## Switch databases

Type one backslash followed by `c`, then the database name. Press Enter:

```text
\c university
```

psql should say that you are connected to `university`. If it says the database does not exist, create it while connected to `postgres` by entering this SQL command (including the semicolon), then try `\c university` again:

```sql
CREATE DATABASE university;
```

## Handy commands

These are psql commands, not SQL. They start with one backslash and do not need a semicolon.

- `\list` lists databases.
- `\c university` connects to the university database.
- `\dn` lists schemas. After the table lesson, you should see `academic`.
- `\dt` lists tables visible in the current search path.
- `\dt academic.*` lists tables in the academic schema. After the table lesson, expect `students`, `courses`, and `student_courses`.
- `\du` lists PostgreSQL roles.
- `\d academic.students` shows the students table's columns and keys.
- `\conninfo` shows which database you are connected to.
- `\q` exits SQL Shell.

## Run a lesson file

The `\i` command tells psql to read and run a file. Type one backslash, a space, and the file's full location in single quotes. Replace the example with the actual location of your project folder:

```text
\i 'C:/Users/YourName/path-to-project/02_tables/01_create_tables.sql'
```

Keep the single quotes around the path. After running a file, psql shows a response for each command. Make sure the prompt says `university=#` before running lessons about tables and data.

## Optional: choose a default schema

Our tables are in the `academic` schema, so `academic.students` always names the correct table. This SQL command lets you leave off `academic.` for the rest of the current connection:

```sql
SET search_path TO academic, public;
```

This is SQL, so it ends with a semicolon. Beginners can simply keep using full table names like `academic.students` instead.
