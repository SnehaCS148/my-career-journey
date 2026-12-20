# Module 07 — INSERT, UPDATE, DELETE and Data Manipulation Engineering 🛠️

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Module:** 07 of 36  
> **Previous Module:** 06 — Data Types and Type Selection Engineering  
> **Next Module:** 08 — SELECT, Filtering and Data Retrieval Engineering

---

# 🎯 1. Mission Briefing — Make Your Database Do Something!

So far, we have learned how to create a database, create schemas, define roles, create tables, add constraints and choose appropriate data types. 🧠

But imagine building a university database with 20 tables and absolutely zero students. 😂

Your database would look professionally designed but have the population of a deserted island. 🏝️

We need to learn how to manipulate actual records.

This is where **DML — Data Manipulation Language** enters the picture. 🚀

Our primary operations are:

```text
              DATA MANIPULATION
                     |
          +----------+----------+
          |          |          |
          v          v          v
        INSERT     UPDATE     DELETE
          |          |          |
          v          v          v
       Add new    Modify     Remove
       records    records    records
```

Think of a university office:

- A new student takes admission → INSERT.
- A student changes their email address → UPDATE.
- An incorrect temporary record is removed → DELETE.

These are everyday database operations.

## 1.1 Learning Outcomes

By completing this module, you should be able to:

1. Understand DML and CRUD.
2. Insert individual records.
3. Insert multiple records.
4. Insert data using another query.
5. Retrieve generated values using RETURNING.
6. Update existing records.
7. Perform conditional updates.
8. Delete specific records.
9. Understand DELETE versus TRUNCATE versus DROP.
10. Implement UPSERT.
11. Use ON CONFLICT.
12. Manipulate data safely with transactions.
13. Avoid accidental mass updates and deletions.
14. Build a practical CRUD workflow.
15. Debug common data manipulation errors.

---

# 🧠 2. First Understand CRUD

Before writing SQL, understand one fundamental concept.

Most applications perform four basic operations on stored data.

They are collectively known as CRUD.

```text
                   CRUD
                     |
        +------------+------------+
        |            |            |
        v            v            v
      CREATE       READ         UPDATE       DELETE
        |            |            |            |
        v            v            v            v
      INSERT       SELECT       UPDATE       DELETE
```

CRUD stands for:

| Operation | Meaning | PostgreSQL command |
|---|---|---|
| C — Create | Add new records | INSERT |
| R — Read | Retrieve records | SELECT |
| U — Update | Modify existing records | UPDATE |
| D — Delete | Remove records | DELETE |

We will study SELECT in detail in Module 08.

For now, our focus is on INSERT, UPDATE and DELETE.

## 2.1 Imagine a Student Record

Initially:

```text
+------------+-------------+---------+
| student_id | name        | semester|
+------------+-------------+---------+
|            |             |         |
+------------+-------------+---------+
```

After INSERT:

```text
+------------+-------------+---------+
| student_id | name        | semester|
+------------+-------------+---------+
| 101        | Aman Singh  | 3       |
+------------+-------------+---------+
```

After UPDATE:

```text
+------------+-------------+---------+
| student_id | name        | semester|
+------------+-------------+---------+
| 101        | Aman Singh  | 4       |
+------------+-------------+---------+
```

After DELETE:

```text
+------------+-------------+---------+
| student_id | name        | semester|
+------------+-------------+---------+
|            |             |         |
+------------+-------------+---------+
```

That is the basic idea of data manipulation.

---

# 🧱 3. Prepare Our Practice Environment

Let's build a small university database.

We will use the database created in earlier modules.

Connect to:

```sql
\c database_engineering_lab
```

Create a schema:

```sql
CREATE SCHEMA IF NOT EXISTS university;
```

Create a students table:

```sql
CREATE TABLE IF NOT EXISTS university.students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name VARCHAR(100) NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE,

    phone_number VARCHAR(30),

    semester SMALLINT NOT NULL
        CHECK (semester BETWEEN 1 AND 8),

    marks NUMERIC(5,2)
        CHECK (marks BETWEEN 0 AND 100),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Let's understand the structure.

| Column | Purpose |
|---|---|
| student_id | Automatically generated identifier |
| full_name | Student's name |
| email | Unique email address |
| phone_number | Student contact number |
| semester | Current semester |
| marks | Examination marks |
| is_active | Account status |
| created_at | Record creation timestamp |

Notice that we did not manually provide a student ID.

PostgreSQL will generate it using the identity mechanism.

---

# ➕ 4. INSERT — Adding New Records

INSERT adds new rows to a table.

Imagine a new student taking admission.

The university needs to create a database record.

That is an INSERT operation.

## 4.1 Basic INSERT Syntax

```sql
INSERT INTO table_name (
    column1,
    column2,
    column3
)
VALUES (
    value1,
    value2,
    value3
);
```

Let's break it down.

```text
INSERT INTO students
       |
       v
Which table receives the data?
       |
       v
(column1, column2, ...)
       |
       v
Which columns are receiving values?
       |
       v
VALUES (...)
       |
       v
What values should be inserted?
```

## 4.2 Insert One Student

```sql
INSERT INTO university.students (
    full_name,
    email,
    phone_number,
    semester,
    marks
)
VALUES (
    'Aman Singh',
    'aman@example.com',
    '+91-9876543210',
    3,
    87.50
);
```

PostgreSQL creates a new row.

Because `student_id` has an identity definition, PostgreSQL generates it automatically.

Because `is_active` has a default value, it becomes TRUE.

Because `created_at` has a default value, PostgreSQL supplies the current transaction timestamp.

Conceptually:

```text
NEW RECORD
    |
    +-- student_id  → Generated automatically
    |
    +-- full_name   → Aman Singh
    |
    +-- email       → aman@example.com
    |
    +-- semester    → 3
    |
    +-- marks       → 87.50
    |
    +-- is_active   → TRUE (default)
    |
    +-- created_at  → Current transaction timestamp
```

## 4.3 Why Should We Specify Column Names?

Consider:

```sql
INSERT INTO university.students
VALUES (
    'Aman Singh',
    'aman@example.com',
    '+91-9876543210',
    3,
    87.50
);
```

This is not appropriate for our table.

The table has more columns than the supplied values, and the first column is an identity column.

When the column list is omitted, PostgreSQL expects values for the table's columns in their defined order, subject to identity and default-value rules.

The safer approach is:

```sql
INSERT INTO university.students (
    full_name,
    email,
    phone_number,
    semester,
    marks
)
VALUES (
    'Aman Singh',
    'aman@example.com',
    '+91-9876543210',
    3,
    87.50
);
```

**Engineering rule:** Specify the target columns explicitly in application SQL.

It makes the query easier to maintain and protects it from many schema-order assumptions.

---

# 🔢 5. INSERT with Default Values

What if you want PostgreSQL to supply a column's default value?

You have several options.

## 5.1 Omit the Column

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester
)
VALUES (
    'Riya Sharma',
    'riya@example.com',
    3
);
```

Here:

- `student_id` is generated.
- `is_active` receives its default.
- `created_at` receives its default.
- `marks` and `phone_number` become NULL because they have no supplied value and are nullable.

## 5.2 Use DEFAULT Explicitly

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester,
    is_active
)
VALUES (
    'Rahul Verma',
    'rahul@example.com',
    2,
    DEFAULT
);
```

The DEFAULT keyword asks PostgreSQL to use the column's default expression.

## 5.3 Insert DEFAULT VALUES

Suppose a table has defaults for every required column.

You can write:

```sql
CREATE TABLE university.system_events (
    event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    event_name TEXT NOT NULL DEFAULT 'system_started',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Now:

```sql
INSERT INTO university.system_events
DEFAULT VALUES;
```

PostgreSQL supplies all the default values.

---

# 📦 6. Multi-Row INSERT

Suppose the university wants to register five students.

Should we execute five separate INSERT commands?

We could, but PostgreSQL supports inserting multiple rows in one statement.

## 6.1 Syntax

```sql
INSERT INTO table_name (
    column1,
    column2
)
VALUES
    (value1, value2),
    (value3, value4),
    (value5, value6);
```

## 6.2 Practical Example

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester,
    marks
)
VALUES
    ('Neha Gupta', 'neha@example.com', 3, 91.50),
    ('Arjun Mehta', 'arjun@example.com', 4, 85.00),
    ('Priya Singh', 'priya@example.com', 2, 89.75),
    ('Kabir Sharma', 'kabir@example.com', 5, 78.50),
    ('Ananya Verma', 'ananya@example.com', 3, 94.25);
```

One statement inserts five records.

## 6.3 Visualisation

```text
              ONE INSERT STATEMENT
                       |
             +---------+---------+
             |         |         |
             v         v         v
          Student 1  Student 2  Student 3
             |         |         |
             v         v         v
          Student 4  Student 5  ...
                       |
                       v
               DATABASE TABLE
```

## 6.4 Why Is This Useful?

Multi-row insertion is useful for:

- Bulk registration.
- Importing datasets.
- Initialising test databases.
- Loading application seed data.
- Batch operations.

For very large datasets, PostgreSQL also provides COPY, which we will examine in a later module.

---

# 🎯 7. RETURNING — Get the Result of Your INSERT

This is one of PostgreSQL's most useful features.

Imagine an application creates a new student.

The database generates the student ID.

How will the application know that ID?

We could execute another SELECT query.

But PostgreSQL provides a better solution.

Meet:

```sql
RETURNING
```

## 7.1 Basic Example

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester,
    marks
)
VALUES (
    'Aman Kumar',
    'aman.kumar@example.com',
    3,
    88.50
)
RETURNING student_id;
```

PostgreSQL inserts the record and returns the generated ID.

## 7.2 Return Multiple Columns

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester,
    marks
)
VALUES (
    'Sneha Patel',
    'sneha@example.com',
    4,
    92.50
)
RETURNING
    student_id,
    full_name,
    email,
    created_at;
```

## 7.3 Return Everything

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester
)
VALUES (
    'Dev Malhotra',
    'dev@example.com',
    2
)
RETURNING *;
```

The `*` returns all columns of the inserted row.

## 7.4 Why Does Industry Use RETURNING?

Imagine a backend API:

```text
Frontend
   |
   v
POST /students
   |
   v
Backend API
   |
   v
PostgreSQL INSERT
   |
   v
RETURNING student_id
   |
   v
Backend receives generated ID
   |
   v
Frontend receives response
```

This avoids an unnecessary follow-up query just to retrieve generated values.

RETURNING also works with UPDATE and DELETE.

We will use that shortly.

---

# 🔄 8. INSERT FROM SELECT

Sometimes data already exists in another table.

You want to copy selected records into a new table.

You do not need to manually type every value.

PostgreSQL supports:

```sql
INSERT INTO ... SELECT ...
```

## 8.1 Create an Archive Table

```sql
CREATE TABLE university.student_archive (
    archive_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    original_student_id BIGINT NOT NULL,

    full_name TEXT NOT NULL,

    email TEXT NOT NULL,

    archived_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

## 8.2 Copy Existing Data

```sql
INSERT INTO university.student_archive (
    original_student_id,
    full_name,
    email
)
SELECT
    student_id,
    full_name,
    email
FROM university.students
WHERE is_active = FALSE;
```

What happened?

```text
SOURCE TABLE
    university.students
           |
           v
       SELECT
           |
           v
    Filter inactive users
           |
           v
   Selected rows transferred
           |
           v
DESTINATION TABLE
 university.student_archive
```

This operation is useful for:

- Archiving.
- Data migration.
- Data transformation.
- Creating reporting tables.
- Moving selected records between datasets.

---

# ✏️ 9. UPDATE — Modify Existing Records

Now suppose a student changes their email address.

Should we delete the student and create a new record?

Absolutely not. 😂

The student is the same person.

Only one attribute has changed.

We use UPDATE.

## 9.1 Basic UPDATE Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

Let's understand each component.

```text
UPDATE students
       |
       v
Which table should change?
       |
       v
SET email = new_email
       |
       v
What should change?
       |
       v
WHERE student_id = 101
       |
       v
Which specific record should change?
```

## 9.2 Update One Student

```sql
UPDATE university.students
SET email = 'aman.new@example.com'
WHERE student_id = 1;
```

This updates the email of the student whose ID is 1.

The ID is illustrative; use an actual ID from your database.

## 9.3 Update Multiple Columns

```sql
UPDATE university.students
SET
    semester = 4,
    marks = 91.50,
    is_active = TRUE
WHERE student_id = 1;
```

Multiple columns can be modified in one UPDATE statement.

## 9.4 Update Using an Expression

Suppose you want to increase marks by 5.

```sql
UPDATE university.students
SET marks = marks + 5
WHERE student_id = 1;
```

The new value is calculated using the existing column value.

However, our table has a CHECK constraint limiting marks to 100.

If the result exceeds 100, PostgreSQL rejects the update.

## 9.5 Update All Records

Consider:

```sql
UPDATE university.students
SET is_active = TRUE;
```

There is no WHERE clause.

Therefore, every row in the table is affected.

Sometimes that is intentional, but in production it can be dangerous.

Imagine accidentally changing the semester of every student.

Congratulations, the entire university is now in semester 8. 😂

---

# 🚨 10. WHERE — Your Safety Guard

The WHERE clause determines which rows are affected.

Think of it as a security gate.

```text
                UPDATE COMMAND
                      |
                      v
                WHERE CONDITION
                      |
            +---------+---------+
            |                   |
            v                   v
         MATCHES             DOES NOT MATCH
            |                   |
            v                   v
       ROW UPDATED           NO CHANGE
```

Example:

```sql
UPDATE university.students
SET semester = 5
WHERE student_id = 101;
```

Only the matching record is updated.

## 10.1 Update Using Multiple Conditions

```sql
UPDATE university.students
SET is_active = FALSE
WHERE semester = 1
  AND marks < 35;
```

This deactivates students matching both conditions.

## 10.2 Update Using IN

```sql
UPDATE university.students
SET is_active = FALSE
WHERE semester IN (1, 2);
```

## 10.3 Update Using BETWEEN

```sql
UPDATE university.students
SET is_active = FALSE
WHERE marks BETWEEN 0 AND 20;
```

These examples assume that the application defines such a deactivation rule.

The syntax is useful, but business rules must always be validated.

---

# 🧾 11. UPDATE with RETURNING

PostgreSQL can return modified records.

Example:

```sql
UPDATE university.students
SET semester = 5
WHERE student_id = 1
RETURNING
    student_id,
    full_name,
    semester;
```

This returns the updated values.

## 11.1 RETURNING Everything

```sql
UPDATE university.students
SET is_active = FALSE
WHERE student_id = 1
RETURNING *;
```

This is particularly useful in application backends.

The application can immediately inspect the updated row.

---

# 🗑️ 12. DELETE — Removing Records

Sometimes a record needs to be removed.

Examples:

- A temporary test record.
- A duplicate record.
- A record created by mistake.
- An expired piece of temporary data.

PostgreSQL provides DELETE.

## 12.1 Basic Syntax

```sql
DELETE FROM table_name
WHERE condition;
```

Example:

```sql
DELETE FROM university.students
WHERE student_id = 101;
```

This deletes the matching student record.

## 12.2 DELETE with Multiple Conditions

```sql
DELETE FROM university.students
WHERE is_active = FALSE
  AND semester = 1;
```

This deletes records matching both conditions.

Only use such a command when the business rules explicitly require permanent deletion.

## 12.3 DELETE with RETURNING

```sql
DELETE FROM university.students
WHERE student_id = 101
RETURNING *;
```

PostgreSQL returns the deleted row.

This can help an application know which record was removed.

## 12.4 The Dangerous DELETE

```sql
DELETE FROM university.students;
```

There is no WHERE clause.

Every row is deleted.

```text
BEFORE DELETE
+----+-------+
| ID | Name  |
+----+-------+
| 1  | Aman  |
| 2  | Riya  |
| 3  | Rahul |
+----+-------+

AFTER DELETE
+----+------+
| ID | Name |
+----+------+
|    |      |
+----+------+
```

The table structure remains.

Only its rows are removed.

**Never execute an unrestricted DELETE unless removing every row is genuinely your intention.** 🔐

---

# 🧠 13. DELETE vs TRUNCATE vs DROP

Students frequently confuse these commands.

Let's make the distinction permanent.

Imagine a classroom.

- DELETE removes selected students from the attendance register.
- TRUNCATE empties the entire attendance register.
- DROP removes the attendance register itself.

## 13.1 DELETE

```sql
DELETE FROM university.students
WHERE student_id = 101;
```

Characteristics:

- Removes selected rows.
- Supports WHERE.
- Can use RETURNING.
- Fires applicable DELETE triggers.
- Takes a table-level lock that permits ordinary reads but conflicts with some operations.
- Deletion is transactional in PostgreSQL.

## 13.2 TRUNCATE

```sql
TRUNCATE TABLE university.students;
```

Characteristics:

- Removes all rows.
- Does not support WHERE.
- Does not return individual deleted rows through RETURNING.
- Uses an ACCESS EXCLUSIVE table lock.
- Is transactional in PostgreSQL.
- Does not fire ordinary row-level DELETE triggers.
- Does fire TRUNCATE triggers.
- Can restart identity sequences when requested.

Example:

```sql
TRUNCATE TABLE university.students
RESTART IDENTITY;
```

The identity sequences associated with the table are restarted.

## 13.3 DROP

```sql
DROP TABLE university.students;
```

Characteristics:

- Removes the table definition.
- Removes its data.
- Removes its associated table-owned objects, subject to dependency rules.
- Does not simply empty the table.

## 13.4 Comparison Table

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Removes rows | Yes | Yes, all | Yes |
| Removes table structure | No | No | Yes |
| WHERE supported | Yes | No | No |
| RETURNING | Yes | No | No |
| Row-level DELETE triggers | Yes | No | No |
| TRUNCATE triggers | No | Yes | No |
| Transactional in PostgreSQL | Yes | Yes | Yes, subject to transaction restrictions |

Important: TRUNCATE is not a universally safe replacement for DELETE.

Its locking and trigger behaviour differ.

---

# 🛡️ 14. Safe Data Manipulation — Think Before You Execute

Now let's develop an industry habit.

Before performing a destructive operation, inspect the affected records.

Suppose you want to deactivate first-semester students who scored below 35.

Do not immediately execute UPDATE.

First inspect:

```sql
SELECT *
FROM university.students
WHERE semester = 1
  AND marks < 35;
```

Check the returned rows.

Then execute:

```sql
UPDATE university.students
SET is_active = FALSE
WHERE semester = 1
  AND marks < 35
RETURNING *;
```

This is a much safer workflow.

## 14.1 The Three-Step Safety Pattern

```text
       STEP 1
      INSPECT
         |
         v
       STEP 2
      VERIFY
         |
         v
       STEP 3
      EXECUTE
         |
         v
       REVIEW
```

This simple habit prevents many avoidable mistakes.

## 14.2 Use Transactions for Risky Changes

Suppose you are about to delete multiple records.

You can use a transaction.

```sql
BEGIN;

DELETE FROM university.students
WHERE is_active = FALSE
RETURNING *;
```

Inspect the result.

If everything is correct:

```sql
COMMIT;
```

If something is wrong:

```sql
ROLLBACK;
```

Visualise it:

```text
                 BEGIN
                   |
                   v
             CHANGE DATA
                   |
                   v
              INSPECT RESULT
                   |
           +-------+-------+
           |               |
           v               v
        CORRECT          WRONG
           |               |
           v               v
        COMMIT          ROLLBACK
           |               |
           v               v
       PERMANENT       CHANGES UNDONE
       TRANSACTION
```

A transaction provides a controlled boundary for related database changes.

---

# 🔐 15. ACID and Data Manipulation

We studied ACID in PostgreSQL L1.

Let's connect it to actual DML operations.

ACID stands for:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

## 15.1 Atomicity

Suppose a payment involves:

1. Deducting money from one account.
2. Adding money to another account.

Both operations should succeed together or fail together.

```sql
BEGIN;

UPDATE bank_accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 2;

COMMIT;
```

This is a simplified example; a real transfer must validate account existence, sufficient funds, concurrency and other business rules.

If an error occurs before COMMIT, the application can roll back the transaction.

## 15.2 Consistency

Constraints protect data integrity.

For example:

```sql
CHECK (marks BETWEEN 0 AND 100)
```

An UPDATE that violates this rule is rejected.

## 15.3 Isolation

Concurrent transactions should not interfere in ways prohibited by the chosen isolation level.

For example, two applications attempting to modify the same account must be designed to avoid lost updates.

We will revisit concurrency in later modules.

## 15.4 Durability

After a transaction commits successfully, PostgreSQL's durability mechanisms protect committed changes according to the configured durability settings.

---

# 🔁 16. UPSERT — INSERT or UPDATE

Now we reach a very useful PostgreSQL feature.

Imagine an application receives a user profile update.

If the user does not exist, create the record.

If the user already exists, update the existing record.

Should you first SELECT, then decide whether to INSERT or UPDATE?

You can, but that approach may introduce concurrency problems if multiple requests run simultaneously.

PostgreSQL supports:

```sql
INSERT ... ON CONFLICT
```

This is commonly called UPSERT.

The word UPSERT combines:

```text
INSERT + UPDATE
```

## 16.1 Create a Settings Table

```sql
CREATE TABLE university.user_settings (
    user_id BIGINT PRIMARY KEY,

    theme VARCHAR(20) NOT NULL DEFAULT 'light',

    language VARCHAR(10) NOT NULL DEFAULT 'en',

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

## 16.2 Insert a New Record

```sql
INSERT INTO university.user_settings (
    user_id,
    theme,
    language
)
VALUES (
    1,
    'dark',
    'en'
);
```

This creates a new settings record.

## 16.3 What Happens If the User Already Exists?

Trying to insert the same primary key again would normally produce a uniqueness violation.

Instead, use ON CONFLICT.

```sql
INSERT INTO university.user_settings (
    user_id,
    theme,
    language
)
VALUES (
    1,
    'light',
    'hi'
)
ON CONFLICT (user_id)
DO UPDATE
SET
    theme = EXCLUDED.theme,
    language = EXCLUDED.language,
    updated_at = CURRENT_TIMESTAMP;
```

If `user_id = 1` already exists, PostgreSQL updates the conflicting row.

If it does not exist, PostgreSQL inserts a new row.

## 16.4 What Is EXCLUDED?

This is important.

`EXCLUDED` represents the row that was proposed for insertion but conflicted with an existing row.

Visualise:

```text
PROPOSED INSERT
user_id = 1
theme = light
language = hi
       |
       v
CONFLICT ON user_id
       |
       v
EXCLUDED ROW
       |
       v
UPDATE EXISTING RECORD
```

Therefore:

```sql
EXCLUDED.theme
```

refers to the proposed value `light`.

It does not refer to the old stored value.

## 16.5 ON CONFLICT DO NOTHING

Sometimes you simply want to ignore a duplicate insertion.

```sql
INSERT INTO university.user_settings (
    user_id,
    theme,
    language
)
VALUES (
    1,
    'dark',
    'en'
)
ON CONFLICT (user_id)
DO NOTHING;
```

If the key conflicts, PostgreSQL does nothing for that conflicting row.

## 16.6 Conditional UPSERT

You can add a condition to the update action.

```sql
INSERT INTO university.user_settings (
    user_id,
    theme,
    language
)
VALUES (
    1,
    'dark',
    'en'
)
ON CONFLICT (user_id)
DO UPDATE
SET
    theme = EXCLUDED.theme,
    language = EXCLUDED.language,
    updated_at = CURRENT_TIMESTAMP
WHERE university.user_settings.theme
      IS DISTINCT FROM EXCLUDED.theme
   OR university.user_settings.language
      IS DISTINCT FROM EXCLUDED.language;
```

This avoids performing an unnecessary update when the values have not changed.

`IS DISTINCT FROM` provides NULL-aware comparison semantics.

## 16.7 Important UPSERT Limitation

ON CONFLICT requires an appropriate unique constraint or unique index as its conflict arbiter.

You cannot arbitrarily tell PostgreSQL to detect any business-level conflict without a suitable uniqueness mechanism.

Also, PostgreSQL's `ON CONFLICT DO UPDATE` guarantees an atomic insert-or-update outcome for the chosen conflict target, barring independent errors.

---

# 🧩 17. UPSERT with RETURNING

We can combine UPSERT with RETURNING.

```sql
INSERT INTO university.user_settings (
    user_id,
    theme,
    language
)
VALUES (
    2,
    'dark',
    'en'
)
ON CONFLICT (user_id)
DO UPDATE
SET
    theme = EXCLUDED.theme,
    language = EXCLUDED.language,
    updated_at = CURRENT_TIMESTAMP
RETURNING *;
```

PostgreSQL returns the resulting row.

This is useful for backend APIs that need to return the current settings after a create-or-update operation.

---

# 🔄 18. Updating Data Using Another Table

Real applications frequently need to update records using information stored elsewhere.

Let's create an example.

```sql
CREATE TABLE university.exam_updates (
    student_id BIGINT PRIMARY KEY,

    new_marks NUMERIC(5,2)
);
```

Insert updates:

```sql
INSERT INTO university.exam_updates
VALUES
    (1, 95.00),
    (2, 89.50);
```

Now update students using the new marks.

```sql
UPDATE university.students AS s
SET marks = e.new_marks
FROM university.exam_updates AS e
WHERE s.student_id = e.student_id
RETURNING
    s.student_id,
    s.full_name,
    s.marks;
```

This is PostgreSQL's `UPDATE ... FROM` syntax.

The source table provides the new values.

**Important:** The source join should produce at most one matching source row for each target row.

If multiple source rows match the same target row, the result may be unpredictable because PostgreSQL does not define which matching source row supplies the update value.

The primary key in our example prevents duplicate source rows for one student.

---

# 🧰 19. DML from an Application

So far, we have executed SQL directly.

But real applications usually communicate with PostgreSQL through a driver.

Let's understand the architecture.

```text
             USER INTERFACE
                    |
                    v
               BACKEND API
                    |
                    v
             DATABASE DRIVER
                    |
                    v
              SQL STATEMENT
                    |
                    v
               POSTGRESQL
                    |
                    v
               QUERY RESULT
                    |
                    v
              BACKEND RESPONSE
                    |
                    v
                FRONTEND
```

For example:

A user clicks:

```text
Register Student
```

The frontend sends a request:

```text
POST /students
```

The backend validates the request and executes an INSERT.

PostgreSQL returns the generated student ID.

The backend sends the response to the frontend.

## 19.1 Python Example with psycopg

Install the PostgreSQL driver:

```bash
pip install "psycopg[binary]"
```

Example:

```python
import psycopg

connection = psycopg.connect(
    "dbname=database_engineering_lab "
    "user=postgres "
    "password=YOUR_PASSWORD "
    "host=localhost "
    "port=5432"
)

try:
    with connection.cursor() as cursor:
        cursor.execute(
            """
            INSERT INTO university.students (
                full_name,
                email,
                semester
            )
            VALUES (%s, %s, %s)
            RETURNING student_id, full_name
            """,
            ("Aman Singh", "aman.api@example.com", 3)
        )

        student = cursor.fetchone()

    connection.commit()

    print(student)

except Exception:
    connection.rollback()
    raise

finally:
    connection.close()
```

Important observations:

- `%s` represents a parameter placeholder in psycopg.
- The actual values are supplied separately.
- The driver safely adapts parameter values.
- The transaction is committed after successful execution.
- Errors trigger a rollback.

Do not build SQL by concatenating untrusted user input.

---

# 🛡️ 20. SQL Injection — A Critical Security Lesson

Imagine an application creates SQL like this:

```python
query = (
    "DELETE FROM university.students "
    "WHERE email = '" + user_input + "'"
)
```

This is dangerous.

An attacker may provide input that changes the meaning of the SQL statement.

This vulnerability is called SQL injection.

## 20.1 The Safer Approach

Use parameterised queries.

```python
cursor.execute(
    """
    DELETE FROM university.students
    WHERE email = %s
    """,
    (user_input,)
)
```

The driver sends the value as a parameter rather than treating it as part of the SQL command text.

**Rule:** Never concatenate untrusted input into SQL statements.

Parameterisation protects values, but identifiers such as table and column names require separate safe handling.

---

# 🧯 21. Common DML Errors and Troubleshooting

Let's examine mistakes you will encounter while practising.

## Problem 1 — Duplicate Email

Example:

```sql
INSERT INTO university.students (
    full_name,
    email,
    semester
)
VALUES (
    'Another Student',
    'aman@example.com',
    3
);
```

If the email already exists, PostgreSQL rejects the insertion because of the UNIQUE constraint.

Possible solution:

- Validate duplicate emails.
- Use ON CONFLICT when the application has a defined conflict policy.
- Do not silently overwrite records unless that is the intended behaviour.

## Problem 2 — NOT NULL Violation

Example:

```sql
INSERT INTO university.students (
    email,
    semester
)
VALUES (
    'missing@example.com',
    3
);
```

The `full_name` column is NOT NULL.

PostgreSQL rejects the insertion.

Solution: supply a valid name.

## Problem 3 — CHECK Constraint Violation

Example:

```sql
UPDATE university.students
SET marks = 150
WHERE student_id = 1;
```

Our marks constraint allows values only between 0 and 100.

PostgreSQL rejects the update.

## Problem 4 — UPDATE Affects Zero Rows

Example:

```sql
UPDATE university.students
SET semester = 5
WHERE student_id = 999999;
```

If no such student exists, zero rows are updated.

Use RETURNING or application-side row-count inspection to detect this.

## Problem 5 — Foreign-Key Violation

Suppose a child record references a parent that does not exist.

PostgreSQL rejects the operation.

The referenced record must exist unless the foreign-key definition and operation permit a different outcome.

## Problem 6 — DELETE Blocked by Foreign Key

Suppose a student has dependent examination records.

Deleting the student may fail if the foreign key uses the default NO ACTION behaviour and dependent records remain.

You must understand the relationship and choose an appropriate deletion strategy.

Possible approaches include:

- Delete dependent records first.
- Use a deliberately designed ON DELETE action.
- Preserve the student and mark the account inactive.
- Use a soft-deletion strategy where appropriate.

Do not add CASCADE merely to make an error disappear.

## Problem 7 — Transaction Left Open

If you execute:

```sql
BEGIN;
```

and forget to COMMIT or ROLLBACK, the session may remain inside an open transaction.

This can retain locks and snapshots.

Always close transactions deliberately.

---

# 🏭 22. Industry Case Study — University Registration System

Let's combine our knowledge.

A student registers for a course.

The application must:

1. Create a student record if needed.
2. Register the student in a course.
3. Avoid duplicate registration.
4. Return the registration ID.
5. Keep related changes consistent.

First, create a course table.

```sql
CREATE TABLE university.courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    course_name TEXT NOT NULL UNIQUE
);
```

Create the registration table.

```sql
CREATE TABLE university.registrations (
    registration_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    student_id BIGINT NOT NULL
        REFERENCES university.students(student_id),

    course_id BIGINT NOT NULL
        REFERENCES university.courses(course_id),

    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (student_id, course_id)
);
```

The composite UNIQUE constraint prevents the same student from registering for the same course more than once.

## 22.1 Insert a Course

```sql
INSERT INTO university.courses (
    course_name
)
VALUES (
    'Database Engineering'
)
RETURNING course_id;
```

## 22.2 Register a Student

Use actual student and course IDs returned by PostgreSQL.

```sql
INSERT INTO university.registrations (
    student_id,
    course_id
)
VALUES (
    1,
    1
)
RETURNING *;
```

## 22.3 Prevent Duplicate Registration

```sql
INSERT INTO university.registrations (
    student_id,
    course_id
)
VALUES (
    1,
    1
)
ON CONFLICT (student_id, course_id)
DO NOTHING
RETURNING *;
```

If a registration already exists, PostgreSQL does not insert another one.

Because DO NOTHING skips the conflicting insertion, RETURNING does not return the pre-existing row.

If the application needs that existing record, it should retrieve it separately.

## 22.4 Cancel a Registration

```sql
DELETE FROM university.registrations
WHERE student_id = 1
  AND course_id = 1
RETURNING *;
```

This removes the registration, not the student or the course.

That distinction is important in relational database engineering.

---

# 📊 23. Performance Considerations

DML operations can become expensive when tables contain millions of records.

Let's understand why.

## 23.1 INSERT Performance

INSERT can involve:

- Constraint checking.
- Index maintenance.
- WAL generation.
- Trigger execution.
- Foreign-key validation.
- Storage allocation.

Adding many indexes can make writes more expensive because each applicable index must be maintained.

## 23.2 UPDATE Performance

PostgreSQL uses MVCC.

An UPDATE generally creates a new row version rather than simply overwriting the existing tuple in place.

Old row versions may remain until they are no longer needed and can be reclaimed by vacuum processes.

This is one reason heavy UPDATE workloads can create table bloat.

## 23.3 DELETE Performance

DELETE marks tuples as deleted for MVCC visibility purposes.

It does not necessarily shrink the physical table file immediately.

VACUUM later helps reclaim space for reuse.

## 23.4 Bulk Operations

For large datasets, consider:

- Multi-row INSERT.
- COPY.
- Batch transactions.
- Appropriate indexes.
- Prepared statements.
- Avoiding unnecessary updates.
- Monitoring WAL and autovacuum behaviour.

Do not assume that one enormous transaction is always the fastest or safest solution.

---

# 🧪 24. Complete Practical Lab — Build a CRUD Workflow

Now we will implement an actual workflow.

## Lab Objective

Build a mini university student-management system.

### Step 1 — Create the Table

```sql
CREATE TABLE IF NOT EXISTS university.lab_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name TEXT NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE,

    semester SMALLINT NOT NULL
        CHECK (semester BETWEEN 1 AND 8),

    marks NUMERIC(5,2)
        CHECK (marks BETWEEN 0 AND 100),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

### Step 2 — Insert Three Students

```sql
INSERT INTO university.lab_students (
    full_name,
    email,
    semester,
    marks
)
VALUES
    ('Aman Singh', 'aman.lab@example.com', 3, 87.50),
    ('Riya Sharma', 'riya.lab@example.com', 4, 92.00),
    ('Rahul Verma', 'rahul.lab@example.com', 2, 78.50)
RETURNING *;
```

### Step 3 — Update a Student

```sql
UPDATE university.lab_students
SET semester = 5
WHERE email = 'aman.lab@example.com'
RETURNING *;
```

### Step 4 — Update Multiple Students

```sql
UPDATE university.lab_students
SET is_active = FALSE
WHERE marks < 80
RETURNING *;
```

### Step 5 — Create a Settings Table

```sql
CREATE TABLE university.lab_settings (
    student_id BIGINT PRIMARY KEY
        REFERENCES university.lab_students(student_id),

    theme TEXT NOT NULL DEFAULT 'light',

    language TEXT NOT NULL DEFAULT 'en'
);
```

### Step 6 — Perform UPSERT

```sql
INSERT INTO university.lab_settings (
    student_id,
    theme,
    language
)
VALUES (
    1,
    'dark',
    'en'
)
ON CONFLICT (student_id)
DO UPDATE
SET
    theme = EXCLUDED.theme,
    language = EXCLUDED.language
RETURNING *;
```

### Step 7 — Copy Inactive Students to Archive

```sql
CREATE TABLE IF NOT EXISTS university.lab_archive (
    archive_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    original_student_id BIGINT NOT NULL,

    full_name TEXT NOT NULL,

    archived_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Copy:

```sql
INSERT INTO university.lab_archive (
    original_student_id,
    full_name
)
SELECT
    student_id,
    full_name
FROM university.lab_students
WHERE is_active = FALSE
RETURNING *;
```

### Step 8 — Safely Delete One Student

First inspect:

```sql
SELECT *
FROM university.lab_students
WHERE email = 'rahul.lab@example.com';
```

Then:

```sql
DELETE FROM university.lab_students
WHERE email = 'rahul.lab@example.com'
RETURNING *;
```

### Step 9 — Verify Your Table

```sql
SELECT *
FROM university.lab_students;
```

This final SELECT is only a verification step; detailed data retrieval is the next module.

---

# 🎓 25. AKTU and GATE Preparation

## Short-Answer Questions

1. Define DML.
2. What is CRUD?
3. Write the syntax of INSERT.
4. What is the purpose of the DEFAULT keyword?
5. What is multi-row INSERT?
6. What is the RETURNING clause?
7. Define UPDATE.
8. What is the purpose of WHERE in UPDATE?
9. Define DELETE.
10. Differentiate DELETE and TRUNCATE.
11. Differentiate TRUNCATE and DROP.
12. What is UPSERT?
13. What is ON CONFLICT?
14. What is EXCLUDED in PostgreSQL?
15. What is SQL injection?

## Long-Answer Questions

1. Explain INSERT with suitable SQL examples.
2. Explain different methods of inserting records.
3. Explain UPDATE with conditions and examples.
4. Explain DELETE and its behaviour.
5. Compare DELETE, TRUNCATE and DROP.
6. Explain UPSERT in PostgreSQL.
7. Explain ON CONFLICT DO NOTHING and DO UPDATE.
8. Explain the RETURNING clause.
9. Discuss safe data modification using transactions.
10. Explain how PostgreSQL DML operations interact with constraints.

## Practical Questions

**Q1.** Create a student table and insert five records.

**Q2.** Insert multiple records in one SQL statement.

**Q3.** Insert a record and return its generated ID.

**Q4.** Update the semester of a student.

**Q5.** Increase marks using an UPDATE expression.

**Q6.** Delete a specific student.

**Q7.** Demonstrate DELETE without WHERE in a controlled practice table.

**Q8.** Demonstrate the difference between DELETE and TRUNCATE.

**Q9.** Implement UPSERT using ON CONFLICT.

**Q10.** Use INSERT FROM SELECT to archive selected records.

---

# 🧠 26. Knowledge Check — Can You Think Like a Database Engineer?

### Question 1

Which SQL command inserts a new record?

**Answer:** INSERT.

### Question 2

Which command modifies an existing record?

**Answer:** UPDATE.

### Question 3

Which command removes selected rows?

**Answer:** DELETE.

### Question 4

What happens when UPDATE has no WHERE clause?

**Answer:** All rows in the target table are affected.

### Question 5

What does RETURNING do?

**Answer:** It returns values from rows affected by supported INSERT, UPDATE or DELETE operations.

### Question 6

What does ON CONFLICT DO NOTHING do?

**Answer:** It skips insertion for a row that encounters the selected conflict.

### Question 7

What does EXCLUDED represent?

**Answer:** The proposed row that could not be inserted because of the conflict.

### Question 8

Can TRUNCATE use WHERE?

**Answer:** No.

### Question 9

Does DELETE immediately shrink the physical table file?

**Answer:** Not necessarily.

### Question 10

Why should application SQL use parameters?

**Answer:** To separate data values from SQL syntax and help prevent SQL injection.

---

# 🧪 27. Independent Engineering Challenge

Your task is to build a mini student-management backend database.

## Challenge A — Registration

Create a student table.

Insert at least ten students.

Use:

- Identity columns.
- Unique email.
- NOT NULL.
- CHECK.
- Default values.

## Challenge B — Profile Update

Implement:

- Email update.
- Semester update.
- Marks update.
- Account activation.
- Account deactivation.

Each update should use an appropriate WHERE condition.

## Challenge C — Record Removal

Implement:

- Delete one student.
- Delete selected test records.
- Demonstrate TRUNCATE on a disposable table.

Never truncate your main practice table merely to experiment.

## Challenge D — UPSERT

Create a student settings table.

Implement:

- Insert a new setting.
- Update an existing setting.
- Ignore a duplicate insertion.
- Return the resulting row.

## Challenge E — Archive

Create an archive table.

Copy inactive student records using INSERT FROM SELECT.

## Challenge F — Transaction Safety

Perform a multi-step data modification.

Demonstrate both:

- COMMIT.
- ROLLBACK.

## Challenge G — Application Integration

Create a small Python script that:

1. Connects to PostgreSQL.
2. Inserts a student using parameters.
3. Returns the generated ID.
4. Updates the student.
5. Commits successful changes.
6. Rolls back failed transactions.

## Challenge H — Engineering Report

Write a short report explaining:

- How you prevent duplicate data.
- How you avoid accidental deletion.
- Why transactions matter.
- Why parameterised queries are important.
- How your application handles failed database operations.

---

# 📊 28. Module 07 Mastery Rubric

| Competency | Required Evidence |
|---|---|
| DML fundamentals | Explain INSERT, UPDATE and DELETE |
| Single-row insertion | Insert a valid record |
| Multi-row insertion | Insert multiple records |
| Default handling | Use default values correctly |
| RETURNING | Retrieve affected records |
| INSERT FROM SELECT | Copy selected records |
| UPDATE | Modify selected rows |
| Conditional UPDATE | Use appropriate conditions |
| DELETE | Remove selected records |
| TRUNCATE | Explain and execute safely |
| UPSERT | Implement ON CONFLICT |
| Transactions | Demonstrate COMMIT and ROLLBACK |
| Application integration | Execute parameterised SQL |
| Security | Avoid SQL injection |
| Troubleshooting | Diagnose common DML failures |

## Completion Criteria

You can mark Module 07 complete when you can independently:

- Insert individual records.
- Insert multiple records.
- Insert from another query.
- Return generated identifiers.
- Update selected rows.
- Delete selected records.
- Explain DELETE, TRUNCATE and DROP.
- Implement UPSERT.
- Use ON CONFLICT.
- Perform safe transactional changes.
- Connect a Python application to PostgreSQL.
- Use parameterised queries.
- Explain common DML errors.

Remember: copying SQL commands is not mastery.

You should be able to write and debug them without following a tutorial.

---

# 🔗 29. Knowledge Bridge — Module 08

Our database now has actual records.

We can create them, modify them, delete them and handle conflicts.

But there is a new question.

**How do we retrieve the exact information we need?** 🔍

For example:

- Find a student using an email address.
- Display all students from semester 3.
- Find students scoring above 85.
- Sort students by marks.
- Display only selected columns.
- Search using multiple conditions.
- Handle NULL values.
- Limit the number of returned records.

These operations bring us to SELECT and data retrieval.

## Next Module — Module 08: SELECT, Filtering and Data Retrieval Engineering

We will cover:

1. SELECT fundamentals.
2. Selecting individual columns.
3. SELECT expressions.
4. Column aliases.
5. WHERE conditions.
6. Comparison operators.
7. Logical operators.
8. BETWEEN.
9. IN.
10. LIKE and ILIKE.
11. NULL handling.
12. ORDER BY.
13. LIMIT and OFFSET.
14. DISTINCT.
15. Query result interpretation.
16. Practical data exploration.
17. Query-writing mistakes.
18. Retrieval performance fundamentals.

---

# ❤️ 30. Final Engineering Mindset

Let's finish with one important principle.

```text
              APPLICATION REQUEST
                       |
                       v
                 VALIDATE INPUT
                       |
                       v
                 CHOOSE OPERATION
                       |
             +---------+---------+
             |         |         |
             v         v         v
           INSERT    UPDATE    DELETE
             |         |         |
             +---------+---------+
                       |
                       v
                CHECK CONSTRAINTS
                       |
                       v
                TRANSACTION CONTROL
                       |
                       v
                 COMMIT / ROLLBACK
                       |
                       v
                RETURN RESULT
```

A beginner asks:

"How do I insert a record?"

A database engineer asks:

"How do I insert this record while preserving integrity, preventing duplicates, handling concurrent requests, protecting against malicious input and ensuring the application receives the correct result?"

That difference is what we are training. 🧠

And remember: an UPDATE without WHERE is not a shortcut — sometimes it is a university-wide disaster waiting to happen. 😂

**Module 07 — INSERT, UPDATE, DELETE and Data Manipulation Engineering: Change data deliberately, safely and correctly.** 🚀
