# PostgreSQL L1 — Module 09: Constraints, Data Integrity and Referential Integrity 🛡️

> **Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Module:** 09  
> **Previous module:** Index Types and Advanced Index Design  
> **Next module:** PostgreSQL Transactions, ACID Properties and Transaction Management

---

# 🎯 1. Learning Mission — Teach Your Database to Say NO!

Imagine that you are developing a university management system. 🏫

Your database stores:

- Student information.
- Faculty information.
- Courses.
- Enrolments.
- Examination results.
- Fee payments.

Now imagine someone inserts this record:

| student_id | name | age | email |
|---:|---|---:|---|
| 101 | Aman | 20 | aman@example.com |
| 101 | Riya | -250 | NULL |
| 102 | NULL | 19 | aman@example.com |

Look carefully. 👀

Several problems exist:

1. Two students have the same ID. 🚨
2. One student has an impossible age. 🚨
3. One student has no name. 🚨
4. Two students may be using the same email address. 🚨

Should the database accept these records? 

**Absolutely not!** 😤

A properly designed database should enforce important rules before invalid data becomes part of the system.

This is the purpose of **data integrity constraints**.

By the end of this module, you should be able to:

- Explain data integrity and database constraints.
- Understand `NOT NULL`, `UNIQUE`, `PRIMARY KEY`, `FOREIGN KEY`, `CHECK` and `DEFAULT`.
- Understand entity integrity and referential integrity.
- Build relationships between database tables.
- Understand foreign-key actions such as `CASCADE`, `RESTRICT` and `SET NULL`.
- Understand composite keys and composite foreign keys.
- Investigate constraint violations.
- Design a reliable relational database schema.
- Understand how constraints relate to indexes and application validation.

**Our objective:** Build databases that protect their own correctness instead of trusting every application that sends them data. 🧠

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's connect this module with what we have already studied. 🔗

| Previous module | What we learned | Connection to this module |
|---|---|---|
| Module 02 | Relational design, functional dependencies and keys | Keys help identify records and establish relationships |
| Module 03 | Data types, domains and NULL | Data types define valid value categories |
| Module 04 | PostgreSQL architecture and permissions | The database server enforces constraints during data modification |
| Module 05 | SQL execution pipeline | Constraint checks are part of statement execution |
| Module 06 | Relational algebra and query transformations | Relational operations help us reason about table relationships |
| Module 07 | B-Tree and composite indexes | Unique constraints and primary keys are normally backed by indexes |
| Module 08 | GIN, GiST, SP-GiST and BRIN | Different index structures support different access patterns |

One important distinction:

**Indexes help PostgreSQL access data efficiently, while constraints help PostgreSQL enforce data rules.** 🧠

They are related, but their purposes are different.

---

# 🧩 3. What Is Data Integrity?

Let's understand the term before touching SQL. 😊

**Data integrity** means maintaining the accuracy, validity and consistency of data throughout its lifecycle.

Imagine a university database.

A student record should satisfy rules such as:

- Every student must have a valid student ID.
- A student's age must be within an acceptable range.
- A student's email should follow the system's uniqueness policy.
- Every enrolment must refer to an existing student.
- Every enrolment must refer to an existing course.

These are data integrity rules.

## 3.1 Four Important Integrity Concepts

Relational database theory commonly discusses several integrity categories.

| Integrity type | Meaning | Example |
|---|---|---|
| Entity integrity | Every row must have a valid identity | Primary key cannot be NULL |
| Referential integrity | Relationships must refer to valid records | Enrolment must reference an existing student |
| Domain integrity | Values must belong to an allowed domain | Age must be a valid integer within an allowed range |
| User-defined integrity | Application-specific business rules must be respected | A course's maximum capacity cannot be negative |

These categories help us reason about database correctness.

PostgreSQL implements many of these rules through constraints, data types, domains and other database mechanisms.

## 3.2 The Database as a Security Checkpoint

Imagine every SQL write operation entering a checkpoint. 🛂

```text
             APPLICATION
                  |
                  v
            INSERT / UPDATE
                  |
                  v
         +-------------------+
         | DATABASE CHECKS  |
         +-------------------+
                  |
        +---------+---------+
        |         |         |
        v         v         v
      NOT NULL  UNIQUE    CHECK
        |         |         |
        +---------+---------+
                  |
                  v
            FOREIGN KEY
                  |
                  v
           VALIDATION RESULT
              /       \
             /         \
            v           v
         ACCEPT       REJECT
            |           |
            v           v
        STORE DATA   ERROR MESSAGE
```

This is a conceptual view of constraint enforcement.

The exact internal execution order and implementation details depend on the constraint type and statement.

**Important:** The database must enforce its integrity rules even when data arrives from different applications, scripts or administrative tools. 🛡️

---

# 🧱 4. What Is a Database Constraint?

A **constraint** is a rule defined on a database table or column that restricts which data values and relationships are permitted.

For example:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT NOT NULL,
    age INTEGER CHECK (age >= 16)
);
```

This table has two constraints:

1. `NOT NULL` requires a name.
2. `CHECK` requires the age to be at least 16.

The database rejects an insert or update that violates these rules.

## 4.1 Types of PostgreSQL Constraints

Let's meet the major constraints. 🎭

| Constraint | Purpose |
|---|---|
| `NOT NULL` | Prevents NULL values |
| `UNIQUE` | Prevents duplicate key combinations |
| `PRIMARY KEY` | Identifies rows uniquely |
| `FOREIGN KEY` | Enforces relationships between tables |
| `CHECK` | Enforces a Boolean condition |
| `EXCLUSION` | Prevents conflicting values according to specified operators |

We will focus primarily on the six familiar constraints and then briefly introduce exclusion constraints.

---

# 🚫 5. NOT NULL Constraint — A Value Is Mandatory

Imagine your university requires every student to have a name.

A record without a name is incomplete.

You can enforce this rule using `NOT NULL`.

## 5.1 Basic Syntax

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT NOT NULL
);
```

Now try:

```sql
INSERT INTO students
VALUES (101, 'Aman');
```

This is valid. ✅

But:

```sql
INSERT INTO students
VALUES (102, NULL);
```

PostgreSQL rejects this operation. ❌

The database reports a NOT NULL violation.

## 5.2 Why Is NOT NULL Important?

Consider an application that displays:

```text
Welcome, Aman!
```

What happens if the student's name is NULL?

The application may display incomplete information, fail during processing or behave unexpectedly.

A database constraint prevents such invalid states from being stored.

## 5.3 NOT NULL vs Empty String

This distinction is extremely important. ⚠️

These values are different:

```sql
NULL
```

```sql
''
```

```sql
' '
```

Their meanings are:

| Value | Meaning |
|---|---|
| `NULL` | Missing or unknown value |
| `''` | Empty string |
| `' '` | String containing a space |

A `NOT NULL` constraint rejects NULL but does not automatically reject empty strings or whitespace-only strings.

If your business rule requires a non-empty name, you need an additional condition.

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL CHECK (BTRIM(name) <> '')
);
```

Here:

- `NOT NULL` rejects NULL.
- `BTRIM(name)` removes surrounding whitespace.
- The `CHECK` condition rejects an empty result.

## 5.4 Adding NOT NULL to an Existing Column

Suppose the table already exists:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT
);
```

You can add the constraint:

```sql
ALTER TABLE students
ALTER COLUMN name SET NOT NULL;
```

However, PostgreSQL cannot apply this if existing rows contain NULL values.

First inspect the data:

```sql
SELECT *
FROM students
WHERE name IS NULL;
```

Fix or remove invalid records according to the business rules before applying the constraint.

To remove the NOT NULL requirement:

```sql
ALTER TABLE students
ALTER COLUMN name DROP NOT NULL;
```

**Remember:** NOT NULL is about the absence of a value, not about whether the value is meaningful or correctly formatted. 🧠

---

# 🔐 6. UNIQUE Constraint — No Duplicate Values

Imagine every student must have a unique university email address.

Two students should not accidentally share the same email identity.

This is where `UNIQUE` becomes useful.

## 6.1 Basic Syntax

```sql
CREATE TABLE students (
    student_id INTEGER,
    email TEXT UNIQUE
);
```

Insert:

```sql
INSERT INTO students
VALUES (101, 'aman@example.com');
```

This is valid. ✅

Now:

```sql
INSERT INTO students
VALUES (102, 'aman@example.com');
```

PostgreSQL rejects the second insert because the email value duplicates an existing unique key.

## 6.2 How Does UNIQUE Work?

Imagine a security register:

```text
REGISTERED EMAILS
-----------------------------
aman@example.com
riya@example.com
rahul@example.com
neha@example.com
```

A new registration arrives:

```text
aman@example.com
```

The database checks whether the unique value already exists.

If it does, the operation is rejected.

## 6.3 UNIQUE and NULL

Here comes an important PostgreSQL detail. 👀

By default, PostgreSQL treats NULL values as distinct for unique constraints.

Example:

```sql
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email TEXT UNIQUE
);
```

The following may be accepted:

```sql
INSERT INTO users VALUES (1, NULL);
INSERT INTO users VALUES (2, NULL);
```

Why?

Because the default unique semantics do not treat NULL as an ordinary value equal to another NULL.

If you want NULL values to be treated as not distinct, supported PostgreSQL versions provide:

```sql
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    email TEXT UNIQUE NULLS NOT DISTINCT
);
```

Now multiple NULL values cannot satisfy the uniqueness rule.

### Important distinction

`UNIQUE` does not mean `NOT NULL`.

If every user must have an email, define both:

```sql
email TEXT NOT NULL UNIQUE
```

## 6.4 Composite UNIQUE Constraint

Sometimes uniqueness applies to a combination of columns.

Imagine that students may enrol in several courses, but each student can enrol in a particular course only once.

We can enforce this using:

```sql
CREATE TABLE enrolments (
    student_id INTEGER,
    course_id INTEGER,
    UNIQUE(student_id, course_id)
);
```

This means the pair must be unique.

Example:

| student_id | course_id | Valid? |
|---:|---:|---|
| 101 | 10 | Yes |
| 101 | 11 | Yes |
| 102 | 10 | Yes |
| 101 | 10 | No |

The combination `(101, 10)` cannot be repeated under the default unique semantics.

## 6.5 UNIQUE Constraint vs Unique Index

These are closely related, but their roles differ.

A unique constraint expresses an integrity rule in the table definition.

PostgreSQL normally enforces it using a unique B-Tree index.

You can also create a unique index directly:

```sql
CREATE UNIQUE INDEX idx_students_email
ON students(email);
```

This enforces uniqueness but is defined as an index rather than a table constraint.

**Engineering rule:** Use a UNIQUE constraint when you are expressing a table-level uniqueness requirement; use a unique index directly when you need index-specific capabilities that are not represented by an ordinary unique constraint. 🎯

---

# 🪪 7. PRIMARY KEY — The Identity Card of a Row

Now we reach one of the most important relational database concepts.

Imagine a university has 50,000 students.

Two students may share:

- The same name.
- The same age.
- The same city.
- The same course.

But each student needs a reliable identity.

That identity is represented by a **primary key**.

## 7.1 What Is a Primary Key?

A primary key is a column or combination of columns that uniquely identifies every row in a table.

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER
);
```

Here, `student_id` is the primary key.

It guarantees:

1. Uniqueness.
2. Non-NULL values.

## 7.2 Visualising a Primary Key

```text
STUDENTS
+------------+--------+-----+
| student_id | name   | age |
+------------+--------+-----+
| 101        | Aman   | 20  |
| 102        | Riya   | 19  |
| 103        | Rahul  | 21  |
+------------+--------+-----+
       ^
       |
   PRIMARY KEY
       |
   UNIQUE + NOT NULL
```

Each student has a distinct identity.

## 7.3 Why Can't a Primary Key Be NULL?

Imagine asking:

"Which student is this?"

And receiving:

"I don't know." 😭

That defeats the purpose of a primary key.

Therefore, a primary key cannot contain NULL.

## 7.4 Composite Primary Key

Sometimes one column is not enough to identify a record.

Consider:

```sql
CREATE TABLE course_enrolments (
    student_id INTEGER,
    course_id INTEGER,
    enrolment_date DATE,
    PRIMARY KEY(student_id, course_id)
);
```

Here, the combination of `student_id` and `course_id` identifies an enrolment.

The key is called a **composite primary key**.

Neither column has to be unique individually.

For example:

| student_id | course_id | Valid? |
|---:|---:|---|
| 101 | 10 | Yes |
| 101 | 11 | Yes |
| 102 | 10 | Yes |
| 101 | 10 | No |

The final row duplicates the composite key.

## 7.5 Primary Key vs UNIQUE

| Feature | PRIMARY KEY | UNIQUE |
|---|---|---|
| Uniqueness | Required | Required |
| NULL values | Not permitted | Default semantics allow multiple NULL values |
| Number per table | One primary-key constraint | Multiple unique constraints allowed |
| Purpose | Main row identity | Additional uniqueness rules |
| Supporting index | Normally unique B-Tree | Normally unique B-Tree |

A table can have only one primary-key constraint, but that primary key can contain multiple columns.

## 7.6 Primary Key and Surrogate Key

A primary key does not have to be a naturally meaningful value.

For example:

```sql
student_id INTEGER PRIMARY KEY
```

may be a system-generated identifier.

This is called a **surrogate key**.

A natural key uses an existing meaningful attribute, such as a carefully selected institutional identifier.

The choice depends on stability, uniqueness, privacy, system requirements and data modelling.

## 7.7 Identity Columns

PostgreSQL supports identity columns for generating numeric identifiers.

Example:

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO students(name)
VALUES ('Aman');
```

PostgreSQL generates the identity value.

There is also:

```sql
GENERATED BY DEFAULT AS IDENTITY
```

The difference concerns whether explicit values may be supplied without using an overriding clause.

**Important:** Identity generation does not automatically make a column a primary key; the primary-key constraint is still defined separately. 🧠

---

# 🔗 8. FOREIGN KEY — Building Relationships Between Tables

Now imagine a university database with two tables.

### Students

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |
| 103 | Rahul |

### Enrolments

| enrolment_id | student_id | course |
|---:|---:|---|
| 1 | 101 | DBMS |
| 2 | 102 | Operating Systems |
| 3 | 105 | Computer Networks |

Look carefully at the final row.

It refers to student ID 105.

But student 105 does not exist in the Students table.

This is called an **orphan reference**.

Our database should reject this relationship.

That is the purpose of a foreign key.

## 8.1 What Is a Foreign Key?

A foreign key is a column or combination of columns in one table that references a primary key or suitable unique key in another table, or in the same table.

It ensures that referenced values satisfy the defined relationship.

## 8.2 Visualise the Relationship

```text
             STUDENTS
       +------------------+
       | student_id (PK)  |
       | name             |
       +------------------+
                |
                |
                | referenced by
                |
                v
          ENROLMENTS
       +------------------+
       | enrolment_id     |
       | student_id (FK)  |
       | course_id (FK)   |
       +------------------+
```

Here:

- `student_id` in Students is the primary key.
- `student_id` in Enrolments is a foreign key.

## 8.3 Create the Parent Table

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO students
VALUES
(101, 'Aman'),
(102, 'Riya'),
(103, 'Rahul');
```

## 8.4 Create the Child Table

```sql
CREATE TABLE enrolments (
    enrolment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    course_name TEXT NOT NULL,

    FOREIGN KEY(student_id)
    REFERENCES students(student_id)
);
```

Now try a valid enrolment:

```sql
INSERT INTO enrolments
VALUES (1, 101, 'DBMS');
```

This is valid because student 101 exists. ✅

Try:

```sql
INSERT INTO enrolments
VALUES (2, 105, 'Computer Networks');
```

PostgreSQL rejects the operation because student 105 does not exist. ❌

## 8.5 Parent and Child Tables

These terms are important.

| Term | Meaning |
|---|---|
| Parent table | Table containing the referenced key |
| Child table | Table containing the foreign key |
| Referenced key | Primary key or suitable unique key |
| Referencing key | Foreign-key column or columns |

The parent record is the record being referenced.

The child record depends on the parent relationship.

## 8.6 Why Must the Referenced Column Be Unique?

Suppose a foreign key references an ordinary non-unique column.

Which parent record should it identify if multiple parent rows contain the same value?

The relationship becomes ambiguous.

Therefore, PostgreSQL requires referenced columns to be backed by an eligible uniqueness guarantee, such as a primary key, unique constraint or suitable non-partial unique index.

The referenced columns and their types must also be compatible under PostgreSQL's foreign-key rules.

---

# 🧬 9. Composite Foreign Keys

A foreign key can contain more than one column.

Imagine a course enrolment table where the combination of student ID and course ID must reference a valid course offering.

Parent table:

```sql
CREATE TABLE course_offerings (
    student_id INTEGER,
    course_id INTEGER,
    PRIMARY KEY(student_id, course_id)
);
```

Child table:

```sql
CREATE TABLE examination_entries (
    entry_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    course_id INTEGER,

    FOREIGN KEY(student_id, course_id)
    REFERENCES course_offerings(student_id, course_id)
);
```

The pair must match a valid parent key.

This is a composite foreign key.

Visualise:

```text
COURSE_OFFERINGS
+------------+-----------+
| student_id | course_id |
+------------+-----------+
| 101        | 10        |
| 101        | 11        |
| 102        | 10        |
+------------+-----------+
       |            |
       +------+-----+
              |
              v
EXAMINATION_ENTRIES
+----------+------------+-----------+
| entry_id | student_id | course_id |
+----------+------------+-----------+
```

The relationship is validated using both columns together.

---

# 🔄 10. Referential Actions — What Happens When Parent Data Changes?

Now imagine that a student leaves the university.

You want to delete the student record.

But the student already has enrolment records.

What should PostgreSQL do?

There are several possible policies.

These policies are called **referential actions**.

PostgreSQL supports:

- `NO ACTION`
- `RESTRICT`
- `CASCADE`
- `SET NULL`
- `SET DEFAULT`

Let's understand each one.

## 10.1 NO ACTION

This is the default foreign-key action.

It means the referenced change must not leave a foreign-key violation when the constraint is checked.

Example:

```sql
CREATE TABLE enrolments (
    enrolment_id INTEGER PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id)
        ON DELETE NO ACTION
);
```

If an existing child row references the student, deleting that student will fail when the constraint is checked.

A deferrable constraint can postpone the check until a later point in the transaction.

## 10.2 RESTRICT

`RESTRICT` prevents a referenced row from being deleted or updated when dependent references exist.

Example:

```sql
CREATE TABLE enrolments (
    enrolment_id INTEGER PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id)
        ON DELETE RESTRICT
);
```

The important distinction is that RESTRICT is not deferrable in the same way as NO ACTION.

It prevents the referenced change immediately.

## 10.3 CASCADE

Imagine that deleting a student should also delete all their enrolment records.

Use:

```sql
CREATE TABLE enrolments (
    enrolment_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL
        REFERENCES students(student_id)
        ON DELETE CASCADE
);
```

Now deleting the parent can automatically delete the dependent child rows.

Visualise:

```text
DELETE STUDENT 101
        |
        v
   STUDENTS TABLE
        |
        v
   DELETE PARENT
        |
        v
   ENROLMENTS TABLE
        |
        v
 DELETE MATCHING CHILD ROWS
```

This is called cascading deletion.

### Be careful!

CASCADE can delete many dependent records.

Do not use it simply because it makes SQL shorter.

Use it only when the business meaning of the relationship justifies automatic deletion.

## 10.4 SET NULL

Suppose an employee may exist without an assigned department.

When the department is deleted, the employee record should remain.

You can use:

```sql
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,

    FOREIGN KEY(department_id)
    REFERENCES departments(department_id)
    ON DELETE SET NULL
);
```

When the referenced department is deleted, matching foreign-key values are set to NULL.

The child column must permit NULL.

## 10.5 SET DEFAULT

Another option is:

```sql
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER DEFAULT 1
        REFERENCES departments(department_id)
        ON DELETE SET DEFAULT
);
```

If the referenced department is deleted, PostgreSQL attempts to set the referencing value to its default.

However, the resulting default value must still satisfy the foreign-key constraint.

If department 1 does not exist, the operation can still fail.

## 10.6 Comparison Table

| Action | Behaviour |
|---|---|
| `NO ACTION` | Checks that no violation remains when the constraint is checked |
| `RESTRICT` | Prevents the referenced change while dependent references exist |
| `CASCADE` | Propagates the delete or key update to child rows |
| `SET NULL` | Sets referencing columns to NULL |
| `SET DEFAULT` | Sets referencing columns to their defaults |

### ON UPDATE Actions

The same general actions can also be specified for updates to referenced key values.

For example:

```sql
FOREIGN KEY(student_id)
REFERENCES students(student_id)
ON UPDATE CASCADE
```

This propagates a referenced key update to matching child rows.

However, primary keys are often designed to be stable, so changing them should be an intentional design decision.

---

# 🧠 11. CHECK Constraint — Your Database's Rule Inspector

Imagine a university requires students to be at least 16 years old.

You want to stop invalid ages from entering the database.

Use a `CHECK` constraint.

## 11.1 Basic Syntax

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER CHECK(age >= 16)
);
```

Valid:

```sql
INSERT INTO students
VALUES (101, 'Aman', 20);
```

Invalid:

```sql
INSERT INTO students
VALUES (102, 'Riya', 12);
```

PostgreSQL rejects the second insert.

## 11.2 CHECK With Multiple Conditions

Suppose a product price must be positive and stock cannot be negative.

```sql
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    price NUMERIC(10,2)
        CHECK(price > 0),
    stock INTEGER
        CHECK(stock >= 0)
);
```

You can also define a table-level condition:

```sql
CREATE TABLE exam_results (
    student_id INTEGER,
    subject TEXT,
    marks INTEGER,

    CHECK(marks BETWEEN 0 AND 100)
);
```

## 11.3 Named CHECK Constraints

Giving constraints meaningful names makes database maintenance easier.

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    age INTEGER,

    CONSTRAINT chk_student_age
    CHECK(age BETWEEN 16 AND 100)
);
```

Now the constraint has an understandable identity.

You can inspect it later through PostgreSQL's system catalogues.

## 11.4 The Three-Valued Logic Trap

Remember NULL from Module 03? 😎

PostgreSQL uses three-valued logic:

- TRUE
- FALSE
- UNKNOWN

A CHECK constraint is considered satisfied when its expression evaluates to TRUE or UNKNOWN.

It rejects a row when the expression evaluates to FALSE.

For example:

```sql
CREATE TABLE students (
    age INTEGER CHECK(age >= 16)
);
```

What happens if age is NULL?

The expression:

```sql
NULL >= 16
```

evaluates to UNKNOWN.

Therefore, the CHECK constraint alone does not reject the NULL value.

If age must be present, write:

```sql
CREATE TABLE students (
    age INTEGER NOT NULL
        CHECK(age >= 16)
);
```

This is a very important exam and engineering concept.

## 11.5 CHECK Constraints Have a Limitation

A CHECK constraint is not intended to enforce arbitrary rules involving other rows or tables.

For example, do not attempt to use a CHECK constraint to ensure that the total number of students in a course never exceeds its capacity by querying another table.

Such cross-row or cross-table rules need an appropriate design involving constraints, transactions, triggers or other concurrency-safe mechanisms.

PostgreSQL assumes CHECK expressions are immutable with respect to the same row values.

Do not build a CHECK constraint around a function whose external behaviour can change over time.

---

# 🏷️ 12. DEFAULT Constraint — Provide a Value Automatically

Imagine a student account has a default status of `active`.

You do not want every application to repeatedly send:

```text
active
```

You can define a default.

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    status TEXT DEFAULT 'active'
);
```

Insert:

```sql
INSERT INTO students(student_id, name)
VALUES (101, 'Aman');
```

PostgreSQL automatically supplies the default status.

The resulting record is conceptually:

| student_id | name | status |
|---:|---|---|
| 101 | Aman | active |

## 12.1 DEFAULT Is Not the Same as NOT NULL

This distinction matters. ⚠️

Consider:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    status TEXT DEFAULT 'active'
);
```

If you explicitly insert NULL:

```sql
INSERT INTO students
VALUES (101, NULL);
```

The default does not automatically replace that explicit NULL.

A default is normally applied when the column is omitted or the `DEFAULT` keyword is used.

If the column must always have a value, combine both:

```sql
status TEXT NOT NULL DEFAULT 'active'
```

## 12.2 DEFAULT With Functions

PostgreSQL allows expressions as default values.

Example:

```sql
CREATE TABLE audit_logs (
    log_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Now PostgreSQL supplies a timestamp when the value is omitted.

Important: `CURRENT_TIMESTAMP` represents the transaction start time in PostgreSQL, not necessarily the exact wall-clock time at each individual row insertion.

If you need different time semantics, choose the appropriate PostgreSQL time function deliberately.

---

# 🧬 13. Exclusion Constraints — Prevent Conflicting Relationships

We have now covered the common constraints.

But PostgreSQL provides another powerful mechanism: **exclusion constraints**.

Imagine a hotel booking system.

A room cannot be reserved by two different customers for overlapping periods.

Example:

```text
ROOM 101
|
+-- Customer A: 10:00 to 12:00
|
+-- Customer B: 11:00 to 13:00
```

These bookings overlap.

We need to prevent this conflict.

## 13.1 Create an Exclusion Constraint

PostgreSQL can enforce this using a range type, GiST index support and an exclusion constraint.

Example:

```sql
CREATE EXTENSION IF NOT EXISTS btree_gist;
```

Create a reservations table:

```sql
CREATE TABLE room_reservations (
    reservation_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    room_id INTEGER NOT NULL,
    reserved_period TSRANGE NOT NULL,

    EXCLUDE USING GIST (
        room_id WITH =,
        reserved_period WITH &&
    )
);
```

Let's understand the operators:

- `room_id WITH =` means the room IDs must be compared for equality.
- `reserved_period WITH &&` means the reservation periods overlap.

The exclusion constraint prevents two rows from simultaneously satisfying all the specified conflicting comparisons.

## 13.2 Test the Rule

Insert:

```sql
INSERT INTO room_reservations(room_id, reserved_period)
VALUES (
    101,
    tsrange(
        TIMESTAMP '2026-12-20 10:00',
        TIMESTAMP '2026-12-20 12:00'
    )
);
```

Now insert an overlapping reservation:

```sql
INSERT INTO room_reservations(room_id, reserved_period)
VALUES (
    101,
    tsrange(
        TIMESTAMP '2026-12-20 11:00',
        TIMESTAMP '2026-12-20 13:00'
    )
);
```

The second insertion is rejected.

But another room can have the same time period:

```sql
INSERT INTO room_reservations(room_id, reserved_period)
VALUES (
    102,
    tsrange(
        TIMESTAMP '2026-12-20 11:00',
        TIMESTAMP '2026-12-20 13:00'
    )
);
```

That is valid because the room IDs differ.

**Why is this useful?**

It demonstrates that database integrity is not limited to checking individual values.

It can also enforce complex relationships between rows.

---

# 🔄 14. Adding Constraints to Existing Tables

Real applications do not always start with perfect schemas.

Sometimes a database already contains millions of rows, and the engineering team must introduce new integrity rules safely.

PostgreSQL provides `ALTER TABLE` for this purpose.

## 14.1 Add a UNIQUE Constraint

```sql
ALTER TABLE students
ADD CONSTRAINT uq_students_email
UNIQUE(email);
```

This can fail if existing records contain duplicate non-NULL values under the applicable uniqueness semantics.

Inspect duplicates first:

```sql
SELECT
    email,
    COUNT(*)
FROM students
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;
```

## 14.2 Add a CHECK Constraint

```sql
ALTER TABLE students
ADD CONSTRAINT chk_students_age
CHECK(age >= 16);
```

This validates existing rows unless you use the `NOT VALID` approach described below.

## 14.3 Add a FOREIGN KEY

```sql
ALTER TABLE enrolments
ADD CONSTRAINT fk_enrolments_student
FOREIGN KEY(student_id)
REFERENCES students(student_id);
```

Existing rows must satisfy the relationship when the constraint is validated.

## 14.4 Drop a Constraint

```sql
ALTER TABLE students
DROP CONSTRAINT chk_students_age;
```

Use the actual constraint name from your schema.

## 14.5 Inspect Constraints

PostgreSQL provides the `information_schema.table_constraints` view.

Example:

```sql
SELECT
    constraint_name,
    constraint_type,
    table_name
FROM information_schema.table_constraints
WHERE table_schema = 'public'
ORDER BY table_name, constraint_name;
```

You can also inspect column nullability through:

```sql
SELECT
    column_name,
    is_nullable,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name = 'students';
```

These queries are useful during schema reviews and debugging.

---

# 🏗️ 15. NOT VALID and VALIDATE CONSTRAINT

Now let's explore an important production engineering technique. 🏭

Imagine a table contains 20 million enrolment records.

You want to add a new foreign-key constraint.

Validating all existing rows immediately may require significant work.

PostgreSQL supports adding certain constraints as `NOT VALID`.

Example:

```sql
ALTER TABLE enrolments
ADD CONSTRAINT fk_enrolments_student
FOREIGN KEY(student_id)
REFERENCES students(student_id)
NOT VALID;
```

What does this mean?

The constraint is added without immediately validating all existing rows.

However, new or modified rows are still subject to enforcement of the constraint.

Later, validate the existing data:

```sql
ALTER TABLE enrolments
VALIDATE CONSTRAINT fk_enrolments_student;
```

The same general approach is available for CHECK constraints.

Example:

```sql
ALTER TABLE students
ADD CONSTRAINT chk_students_age
CHECK(age >= 16)
NOT VALID;
```

Then:

```sql
ALTER TABLE students
VALIDATE CONSTRAINT chk_students_age;
```

### Why is this useful?

It can help separate the introduction of a rule from the potentially expensive validation of historical data.

However, `NOT VALID` does not mean "ignore invalid data forever."

It is a controlled migration technique.

**Important:** NOT NULL and UNIQUE constraints have different mechanisms and should not be assumed to support the same `NOT VALID` workflow.

---

# 🧠 16. Constraint Enforcement and Indexes — How Are They Connected?

Remember Module 07?

We learned that PostgreSQL creates indexes to improve access paths.

Now let's connect that with constraints.

## 16.1 Primary Key and UNIQUE Constraints

PostgreSQL normally creates a unique B-Tree index to enforce:

- Primary keys.
- Unique constraints.

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    email TEXT UNIQUE
);
```

Conceptually:

```text
            STUDENTS TABLE
                  |
         +--------+--------+
         |                 |
         v                 v
   PRIMARY KEY          UNIQUE
         |                 |
         v                 v
   UNIQUE INDEX       UNIQUE INDEX
```

The indexes help PostgreSQL detect conflicting key values efficiently.

## 16.2 Foreign Keys and Indexes

This is a particularly important detail.

PostgreSQL does not automatically create an index on the referencing foreign-key columns.

For example:

```sql
CREATE TABLE enrolments (
    enrolment_id INTEGER PRIMARY KEY,
    student_id INTEGER REFERENCES students(student_id)
);
```

The parent key is backed by a unique index.

But the child `student_id` column does not automatically receive a separate index just because it is a foreign key.

Why might we create one?

Consider deleting a student:

```sql
DELETE FROM students
WHERE student_id = 101;
```

PostgreSQL must check whether child rows reference student 101.

An index on the child foreign-key column may make this lookup more efficient.

Create one:

```sql
CREATE INDEX idx_enrolments_student_id
ON enrolments(student_id);
```

This can also help queries joining enrolments with students.

**Engineering rule:** Foreign keys enforce relationship correctness; indexes on foreign-key columns may improve relationship lookup performance. 🎯

---

# 🏢 17. Industry Case Study — University Management System

Now let's design a small but realistic university database.

We need four entities:

1. Students.
2. Courses.
3. Enrolments.
4. Examination results.

Our goal is to protect important business rules.

## 17.1 Students Table

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    university_roll_no TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    age INTEGER NOT NULL CHECK(age BETWEEN 16 AND 100),
    account_status TEXT NOT NULL DEFAULT 'active'
        CHECK(account_status IN ('active', 'inactive', 'suspended')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

What have we enforced?

| Rule | Constraint |
|---|---|
| Unique internal identity | PRIMARY KEY |
| Required university roll number | NOT NULL |
| Unique university roll number | UNIQUE |
| Required name | NOT NULL |
| Required and unique email | NOT NULL + UNIQUE |
| Valid age range | CHECK |
| Valid account status | CHECK |
| Default status | DEFAULT |
| Automatic creation time | DEFAULT |

## 17.2 Courses Table

```sql
CREATE TABLE courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_code TEXT NOT NULL UNIQUE,
    course_name TEXT NOT NULL,
    credit_hours INTEGER NOT NULL CHECK(credit_hours BETWEEN 1 AND 10),
    max_capacity INTEGER NOT NULL CHECK(max_capacity > 0)
);
```

Here, course codes are unique.

Credit hours and capacity are restricted to valid ranges.

## 17.3 Enrolments Table

```sql
CREATE TABLE enrolments (
    enrolment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    enrolment_date DATE NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT fk_enrolments_student
        FOREIGN KEY(student_id)
        REFERENCES students(student_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_enrolments_course
        FOREIGN KEY(course_id)
        REFERENCES courses(course_id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_student_course
        UNIQUE(student_id, course_id)
);
```

This table guarantees:

- Every enrolment references a valid student.
- Every enrolment references a valid course.
- The same student cannot enrol in the same course twice.
- Parent records cannot be deleted while dependent enrolments exist.

## 17.4 Examination Results Table

```sql
CREATE TABLE examination_results (
    result_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    enrolment_id BIGINT NOT NULL UNIQUE,
    marks INTEGER NOT NULL CHECK(marks BETWEEN 0 AND 100),
    grade TEXT NOT NULL,
    published_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_result_enrolment
        FOREIGN KEY(enrolment_id)
        REFERENCES enrolments(enrolment_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_grade
        CHECK(grade IN ('A', 'B', 'C', 'D', 'F'))
);
```

This design allows at most one result per enrolment.

If the examination system supports multiple attempts, the schema should be changed to represent each attempt explicitly instead of incorrectly enforcing one result forever.

## 17.5 Add Useful Foreign-Key Indexes

```sql
CREATE INDEX idx_enrolments_student_id
ON enrolments(student_id);

CREATE INDEX idx_enrolments_course_id
ON enrolments(course_id);
```

These indexes can help relationship lookups and joins.

They are separate from the foreign-key constraints themselves.

## 17.6 What Have We Built?

```text
                  STUDENTS
               +-------------+
               | student_id  |
               | name        |
               | email       |
               +-------------+
                      |
                      |
                      v
                  ENROLMENTS
               +-------------+
               | enrolment_id|
               | student_id  |
               | course_id   |
               +-------------+
                      |
                      |
                      v
              EXAMINATION_RESULTS
               +-------------+
               | result_id   |
               | enrolment_id|
               | marks       |
               +-------------+

                  COURSES
               +-------------+
               | course_id   |
               | course_code |
               | capacity    |
               +-------------+
                      ^
                      |
                      |
                  ENROLMENTS
```

We have built a relational structure that protects identity, relationships and important business rules.

However, this schema does not yet enforce every possible business requirement.

For example, the course capacity rule requires coordination between multiple enrolment rows.

That problem needs a carefully designed transactional mechanism, which we will study later.

---

# ⚠️ 18. Common Constraint Mistakes

| Mistake | Why it is wrong | Better approach |
|---|---|---|
| Assuming UNIQUE rejects NULL | Default PostgreSQL uniqueness allows multiple NULLs | Combine UNIQUE with NOT NULL when required |
| Assuming CHECK rejects NULL | UNKNOWN satisfies a CHECK constraint | Add NOT NULL when necessary |
| Treating DEFAULT as NOT NULL | Explicit NULL can still be inserted | Define both when required |
| Using names as permanent primary keys | Names can change and are not necessarily unique | Choose stable identifiers |
| Forgetting child-table indexes | Foreign-key checks may require expensive scans | Evaluate indexing foreign-key columns |
| Using CASCADE everywhere | Deletes may propagate unexpectedly | Choose actions based on business semantics |
| Expecting a foreign key to reference any column | Referenced keys need eligible uniqueness | Use a primary key or suitable unique key |
| Using CHECK for cross-table validation | CHECK is not designed for arbitrary cross-row rules | Use appropriate transactional logic |
| Ignoring historical invalid rows | New constraints may fail during validation | Audit and clean data before migration |
| Assuming identity means primary key | Identity generation and uniqueness are different properties | Define the required key constraint |

---

# 🧪 19. Practical Engineering Lab — Build an Integrity-Protected Database

Now let's implement what we learned.

We will create a fresh lab schema.

## 19.1 Create the Schema

```sql
CREATE SCHEMA integrity_lab;

SET search_path TO integrity_lab, public;
```

## 19.2 Create Students

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    roll_no TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL CHECK(BTRIM(name) <> ''),
    email TEXT NOT NULL UNIQUE,
    age INTEGER NOT NULL CHECK(age BETWEEN 16 AND 100),
    status TEXT NOT NULL DEFAULT 'active'
        CHECK(status IN ('active', 'inactive'))
);
```

## 19.3 Create Courses

```sql
CREATE TABLE courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_code TEXT NOT NULL UNIQUE,
    course_name TEXT NOT NULL,
    capacity INTEGER NOT NULL CHECK(capacity > 0)
);
```

## 19.4 Create Enrolments

```sql
CREATE TABLE enrolments (
    enrolment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    enrolment_date DATE NOT NULL DEFAULT CURRENT_DATE,

    CONSTRAINT fk_student
        FOREIGN KEY(student_id)
        REFERENCES students(student_id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_course
        FOREIGN KEY(course_id)
        REFERENCES courses(course_id)
        ON DELETE RESTRICT,

    CONSTRAINT uq_student_course
        UNIQUE(student_id, course_id)
);
```

## 19.5 Insert Valid Records

```sql
INSERT INTO students(
    roll_no,
    name,
    email,
    age
)
VALUES
('AKTU001', 'Aman', 'aman@example.com', 20),
('AKTU002', 'Riya', 'riya@example.com', 19);

INSERT INTO courses(
    course_code,
    course_name,
    capacity
)
VALUES
('CS301', 'Database Management Systems', 120),
('CS302', 'Operating Systems', 100);
```

## 19.6 Insert Valid Enrolments

```sql
INSERT INTO enrolments(student_id, course_id)
VALUES
(1, 1),
(1, 2),
(2, 1);
```

## 19.7 Test Invalid Data

Try these individually and observe the errors.

**Test A — Duplicate roll number**

```sql
INSERT INTO students(roll_no, name, email, age)
VALUES ('AKTU001', 'Rahul', 'rahul@example.com', 21);
```

Expected result: UNIQUE violation.

**Test B — Missing student name**

```sql
INSERT INTO students(roll_no, name, email, age)
VALUES ('AKTU003', NULL, 'third@example.com', 20);
```

Expected result: NOT NULL violation.

**Test C — Invalid age**

```sql
INSERT INTO students(roll_no, name, email, age)
VALUES ('AKTU004', 'Kabir', 'kabir@example.com', 12);
```

Expected result: CHECK violation.

**Test D — Non-existent student reference**

```sql
INSERT INTO enrolments(student_id, course_id)
VALUES (999, 1);
```

Expected result: FOREIGN KEY violation.

**Test E — Duplicate student-course combination**

```sql
INSERT INTO enrolments(student_id, course_id)
VALUES (1, 1);
```

Expected result: UNIQUE violation.

## 19.8 Inspect Constraints

```sql
SELECT
    conname,
    contype,
    convalidated
FROM pg_constraint
WHERE connamespace = 'integrity_lab'::regnamespace
ORDER BY conname;
```

Common constraint type codes include:

| Code | Meaning |
|---|---|
| `p` | Primary key |
| `u` | Unique |
| `f` | Foreign key |
| `c` | Check |
| `x` | Exclusion |

NOT NULL is represented separately in PostgreSQL's column metadata rather than as an ordinary `pg_constraint` entry.

## 19.9 Clean Up

Only execute this after completing the lab.

```sql
DROP SCHEMA integrity_lab CASCADE;
```

---

# 🏭 20. Industry Incident — The Orphaned Order Problem

Imagine you work for an e-commerce platform.

The database contains:

- 5 million customers.
- 20 million orders.
- 50 million order items.

One day, the support team reports:

"Some orders are appearing without customer details!"

Your team investigates.

The orders table contains:

| order_id | customer_id |
|---:|---:|
| 1001 | 101 |
| 1002 | 102 |
| 1003 | 999 |

But customer 999 does not exist.

This is an orphaned reference.

## What Caused It?

Possible causes include:

- Application-level validation was missing.
- A background import inserted incomplete data.
- An administrative script bypassed application rules.
- Parent records were deleted incorrectly.
- Different services used inconsistent validation logic.

## How Should the Engineering Team Respond?

**Step 1 — Investigate invalid references**

```sql
SELECT o.*
FROM orders AS o
LEFT JOIN customers AS c
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
```

**Step 2 — Determine the correct business outcome**

Do not automatically delete the affected orders.

Investigate whether the customer records were deleted, whether IDs were imported incorrectly, or whether the order data is legitimate.

**Step 3 — Repair historical data**

Use an approved recovery or data-correction procedure.

**Step 4 — Add a foreign-key constraint**

```sql
ALTER TABLE orders
ADD CONSTRAINT fk_orders_customer
FOREIGN KEY(customer_id)
REFERENCES customers(customer_id)
NOT VALID;
```

**Step 5 — Validate the constraint**

```sql
ALTER TABLE orders
VALIDATE CONSTRAINT fk_orders_customer;
```

**Step 6 — Review application behaviour**

Ensure that the application handles foreign-key violations correctly and does not silently discard errors.

This is how database integrity becomes an operational engineering responsibility. 🛡️

---

# 🎓 21. AKTU Semester Examination Preparation

This module connects directly to relational database concepts commonly taught in DBMS courses.

## Important Definitions

**1. What is a database constraint?**

A database constraint is a rule defined on database data to enforce validity, uniqueness or consistency.

**2. What is a primary key?**

A primary key is a column or set of columns that uniquely identifies every row and does not permit NULL values.

**3. What is a foreign key?**

A foreign key is a column or set of columns that references an eligible unique key in another or the same table.

**4. What is entity integrity?**

Entity integrity requires each relation to have a valid primary key, with no NULL primary-key values.

**5. What is referential integrity?**

Referential integrity ensures that foreign-key relationships refer to valid referenced records according to the defined rules.

**6. What is a CHECK constraint?**

A CHECK constraint enforces a Boolean condition on row data.

## Important Comparison Questions

1. Differentiate primary key and unique key.
2. Differentiate primary key and foreign key.
3. Explain entity integrity and referential integrity.
4. Explain different types of database constraints.
5. Explain foreign-key actions with examples.
6. Explain composite primary keys.
7. Explain CHECK and DEFAULT constraints.
8. Discuss the importance of integrity constraints in relational databases.

## Diagram Practice

Practise drawing:

- Primary-key and foreign-key relationships.
- Parent and child table relationships.
- Composite-key relationships.
- Referential action flow.
- Constraint validation process.

**Examination strategy:** Write the definition, syntax, a small table example, and the effect of violating the constraint. ✍️

---

# 🧠 22. GATE Preparation — Logical Reasoning

Focus on these concepts:

| Concept | What to understand |
|---|---|
| Candidate keys | Minimal sets of attributes that identify tuples |
| Primary keys | Selected candidate key and entity identity |
| UNIQUE constraints | Uniqueness semantics |
| Foreign keys | Valid references |
| NULL | Unknown values and three-valued logic |
| CHECK | TRUE, FALSE and UNKNOWN |
| Composite keys | Uniqueness of attribute combinations |
| Referential actions | Effects of parent updates and deletes |

### Question 1 — Primary Key

Which property is guaranteed by a primary key?

A. Every value must be greater than zero.  
B. Every value must be unique and non-NULL.  
C. Every value must be a string.  
D. Every value must be indexed using GIN.

**Answer: B.**

A primary key provides uniqueness and non-NULL identity.

### Question 2 — Composite Key

Consider:

```text
STUDENT_ID | COURSE_ID
-----------+----------
101        | 10
101        | 11
102        | 10
```

If `(STUDENT_ID, COURSE_ID)` is a composite primary key, which row would violate it?

```text
101 | 10
```

**Answer:** The repeated pair violates the primary-key constraint.

### Question 3 — CHECK and NULL

Consider:

```sql
age INTEGER CHECK(age >= 18)
```

Can age be NULL?

**Answer:** Yes, because the comparison evaluates to UNKNOWN, which does not cause a CHECK violation.

To prohibit NULL, use:

```sql
age INTEGER NOT NULL CHECK(age >= 18)
```

### Question 4 — Foreign Key

A child row references parent ID 50.

Parent ID 50 does not exist.

What happens when the foreign-key constraint is enforced?

**Answer:** The operation that creates the invalid reference is rejected.

---

# 🧪 23. Independent Engineering Challenges

Now you are the database engineer. 😎

### Challenge A — Student Identity System

Design a student table with:

- Automatically generated ID.
- Unique university roll number.
- Required name.
- Unique email.
- Valid age range.
- Default account status.

Explain why each constraint is necessary.

### Challenge B — Course Enrolment System

Create Students, Courses and Enrolments tables.

Enforce:

- Valid student references.
- Valid course references.
- No duplicate student-course pairs.
- Suitable foreign-key indexes.

### Challenge C — Referential Actions

Create two versions of an enrolment table.

One should use `ON DELETE RESTRICT`.

The other should use `ON DELETE CASCADE`.

Test deleting a parent record and explain the differences.

### Challenge D — NULL Investigation

Create a table with:

```sql
age INTEGER CHECK(age >= 18)
```

Test:

- NULL.
- 15.
- 18.
- 25.

Explain every result using three-valued logic.

### Challenge E — Existing Data Migration

Imagine a table contains 1 million rows and some records violate a new CHECK constraint.

Write a migration plan using:

- Historical-data investigation.
- Data correction.
- `NOT VALID`.
- `VALIDATE CONSTRAINT`.
- Application compatibility checks.

### Challenge F — Database Schema Review

Review the university database from Section 17.

Identify:

- Primary keys.
- Foreign keys.
- Unique constraints.
- Check constraints.
- Defaults.
- Missing indexes.
- Business rules not yet enforced.

Explain which improvements you would make.

### Challenge G — Failure Investigation

An application reports a foreign-key violation after a customer deletion.

Investigate:

1. Which parent row was deleted?
2. Which child records still reference it?
3. Which referential action is configured?
4. Is the business rule correct?
5. Should the child records be preserved, deleted or reassigned?

Write a short engineering incident report.

---

# 🏆 24. Mastery Checklist — Can You Protect Your Database?

| Competency | Evidence of mastery |
|---|---|
| Data integrity | Explain why databases need integrity rules |
| NOT NULL | Reject missing mandatory values |
| UNIQUE | Enforce unique values and combinations |
| PRIMARY KEY | Design stable row identities |
| FOREIGN KEY | Build valid table relationships |
| Composite keys | Enforce multi-column identity |
| Referential actions | Select appropriate delete/update behaviour |
| CHECK | Enforce row-level business rules |
| DEFAULT | Provide automatic values |
| Exclusion constraints | Prevent conflicting relationships |
| Constraint migration | Add and validate constraints safely |
| Constraint inspection | Inspect PostgreSQL system catalogues |
| Index relationship | Explain how constraints and indexes interact |
| Failure investigation | Diagnose integrity violations |

**Mastery rule:** You must be able to design a schema that prevents invalid states instead of merely discovering them after they damage the application. 🧠

---

# 🔗 25. Knowledge Bridge — What Comes Next?

Our database can now protect its data using constraints.

But consider another problem.

Two university employees open the same student's fee record.

Both see that the outstanding balance is ₹10,000.

Employee A records a payment of ₹6,000.

Employee B records a payment of ₹4,000.

What happens if both employees modify the record at almost the same time?

Could one update overwrite another?

Could the database temporarily expose inconsistent information?

Could a payment be recorded without updating the student's balance?

These problems introduce us to one of the most important concepts in database engineering:

**Transactions.** 🔄

## Next Module 10

**PostgreSQL Transactions, ACID Properties and Transaction Management**

We will investigate:

1. What a transaction is.
2. Why transactions are necessary.
3. Atomicity.
4. Consistency.
5. Isolation.
6. Durability.
7. `BEGIN`, `COMMIT` and `ROLLBACK`.
8. Savepoints.
9. Transaction states.
10. Concurrent transactions.
11. Lost updates and inconsistent reads.
12. Real-world banking and payment scenarios.

---

# ❤️ Final Thought — A Database Must Know Its Rules

Imagine your database as a university administration office. 🏫

- `NOT NULL` says every mandatory form must be completed. 📝
- `UNIQUE` says two students cannot share the same unique registration value. 🔐
- `PRIMARY KEY` gives every record its identity card. 🪪
- `FOREIGN KEY` checks whether the referenced student actually exists. 🔗
- `CHECK` makes sure the submitted values follow the rules. 🛡️
- `DEFAULT` fills in an appropriate value when one is omitted. ⚙️
- `EXCLUSION` prevents conflicting records such as overlapping room bookings. 🚫

A database should not blindly trust applications, users or scripts.

It should enforce the rules that protect the correctness of its data.

**The goal is not simply to store information; the goal is to store information that can be trusted.** 🧠❤️

Keep building, keep testing, and remember: a database that politely rejects bad data is much better than one that confidently stores nonsense. 😂🚀
