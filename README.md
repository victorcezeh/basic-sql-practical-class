# PostgreSQL Practical Class: Beginner SQL Practice

Welcome! These folders are a set of small practice lessons for people who are completely new to SQL. We will pretend we are helping a university keep track of students, courses, and course registrations.

## The four things to remember

- A **database** is a place that holds related information.
- A **table** is like a grid: it has columns and rows.
- **SQL** is the language used to ask the database to do things.
- **PostgreSQL** is the database program that understands SQL.

You can send SQL to PostgreSQL using **pgAdmin** (a graphical application with buttons and windows) or **psql** (a text terminal where you type commands). The SQL files in this course work in either tool. The psql command lesson is only for the psql terminal.

## Before the first lesson

1. Install PostgreSQL, or use the PostgreSQL server supplied by your instructor.
2. Open pgAdmin or psql and connect to your PostgreSQL server.
3. You need permission to create a practice database. Ask your instructor if you are unsure.
4. Go slowly. Read the comments that start with `--` before running each SQL command. Comments are notes for people; PostgreSQL ignores them.

## Run the lessons in order

### Step 1: Create the practice database

Connect to the existing database called `postgres`. Open and run `01_setup/01_create_database.sql` once. This creates an empty database called `university`. It does not automatically connect you to that database.

If PostgreSQL says `university` already exists, the database has already been created. Do not try to create it again; connect to it and continue.

### Step 2: Connect to university

In pgAdmin, select the `university` database and open its Query Tool. In psql, type `\\c university` and press Enter.

### Step 3: Run the practice files

Open the `.sql` files and run them in this order, one at a time. After each one, read the result before moving on.

| Order | File | What happens |
| --- | --- | --- |
| 1 | `02_tables/01_create_tables.sql` | Makes the academic schema and three empty tables |
| 2 | `03_data/01_insert_sample_data.sql` | Adds four students, three courses, and four registrations |
| 3 | `04_queries/01_read_and_filter.sql` | Shows ways to look at and filter the data |
| 4 | `05_changes/01_update_delete_truncate.sql` | Changes one student's department; deletion examples stay off |
| 5 | `06_summaries/01_count_and_group.sql` | Counts and summarizes the data |
| 6 | `07_joins/01_inner_and_left_join.sql` | Shows students together with course information |
| 7 | `08_table_changes/01_alter_table.sql` | Adds and renames a column |
| 8 | `09_transactions/01_transactions.sql` | Cancels one change, then saves another |
| Optional | `10_roles/01_roles_and_permissions.sql` | Instructor or database administrator practice only |

`01_setup/01_create_database.sql` is run while connected to `postgres`, before connecting to `university`. Every other SQL lesson is run while connected to `university`.

### Running files in pgAdmin

Use pgAdmin's browser panel to select the right database. Open a `.sql` file in the Query Tool, then click the Run button (often shown as a lightning bolt). The result or a success message appears below the editor. Do not type psql backslash commands into the Query Tool.

### Running files in psql

At your computer's terminal, connect to the default database. The exact username depends on your installation:

```text
psql -U postgres -d postgres
```

At the `postgres=#` prompt, run the database creation file with psql's `\\i` command. Replace the example path with the actual folder location on your computer:

```text
\\i 'C:/path/to/basic-sql-practical-class/01_setup/01_create_database.sql'
```

Then connect to the new database:

```text
\\c university
```

Use `\\i` again to run each later file. Example:

```text
\\i 'C:/path/to/basic-sql-practical-class/02_tables/01_create_tables.sql'
```

See `11_psql/commands.md` for a friendly list of psql commands.

## Beginner reminders

- A semicolon (`;`) tells PostgreSQL that an SQL instruction has ended.
- Text values go inside single quotes, like `'John'`. Numbers do not need quotes.
- `--` starts a comment. PostgreSQL skips that note when it runs the file.
- A table is written as `schema_name.table_name`, for example `academic.students`.
- Read-only `SELECT` examples show data and do not change it.
- `UPDATE` changes existing data. `DELETE` removes matching rows. `TRUNCATE` empties a whole table. Be careful with all three.
- The example `DELETE`, `TRUNCATE`, and column removal commands are commented out, so they will not run unless you deliberately remove the comment marks.
- Run the sample data file once. If you run it again, PostgreSQL may report that an email or course code already exists. This is because the examples prevent duplicate emails and course codes.
- The roles lesson is optional and needs administrator access. Do not create login passwords or superusers for this beginner practice.

If a command gives an error, read it carefully. Check which database you are connected to, that you ran lessons in order, and whether you are using SQL in the Query Tool or psql commands in the psql terminal. Ask your instructor before dropping or resetting a database.
