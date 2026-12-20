# PostgreSQL L1 — Module 20: Schema Evolution, DDL, ALTER TABLE and Database Migration Engineering 🛠️

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 19 — Views, Materialized Views, Rules and Database Object Dependencies  
> **Next Module:** Module 21 — PostgreSQL Querying Fundamentals, SELECT Processing and SQL Query Engineering

---

# 🎯 1. Learning Mission — Change a Running Database Without Breaking It

Imagine you are working for a university that has been using a student management system for three years. 🏫

Its database already contains:

- 1,000,000 student records.
- 80,000 course records.
- 4,000,000 enrollment records.
- Examination results.
- Fees information.
- Faculty information.

One day, management introduces a new requirement:

**Every student must now belong to a department.**

The existing table looks like this:

```sql
CREATE TABLE university.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE
);
```

The new requirement needs:

```text
students
│
├── student_id
├── name
├── email
└── department_id
```

Your first thought might be:

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER;
```

Done?

Technically, you have added a column. 😎

But wait!

- What about existing students?
- Should `department_id` allow NULL?
- Where will department information come from?
- Should it reference another table?
- What if millions of records need updating?
- Will the operation block application queries?
- What if the migration fails?
- What if the old application version is still running?

Welcome to **database schema evolution engineering**. 🧠

This module teaches you to think beyond SQL syntax and understand the complete lifecycle of a database change.

## 1.1 Learning Targets

By the end of this module, you should understand:

1. What database schema evolution means.
2. What DDL is.
3. How `CREATE`, `ALTER` and `DROP` work.
4. How to add, modify, rename and remove columns.
5. How PostgreSQL handles data-type changes.
6. How defaults and generated values work.
7. How to add and validate constraints.
8. How transactional DDL works.
9. How `ALTER TABLE` obtains locks.
10. How to plan changes for large tables.
11. What database migrations are.
12. What migration versioning means.
13. How expand-and-contract migrations work.
14. How to handle failed migrations.
15. How to investigate schema dependencies.
16. How to design safe production database changes.

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Let's connect our previous learning before introducing new concepts. 🔗

| Previous module | Previous knowledge | Connection to schema evolution |
|---|---|---|
| Module 04 | Database and schema architecture | We modify existing database objects |
| Module 09 | Constraints and integrity | Schema changes must preserve integrity |
| Module 10 | Transactions and ACID | Migrations need transaction planning |
| Module 13 | Isolation and concurrency | Schema changes interact with concurrent transactions |
| Module 14 | Locks and deadlocks | DDL operations acquire locks |
| Module 15 | WAL and crash recovery | Database modifications are protected by PostgreSQL recovery mechanisms |
| Module 16 | VACUUM and maintenance | Large updates can create dead tuples and maintenance work |
| Module 17 | Physical storage | Some schema changes rewrite physical relations |
| Module 18 | System catalogues | Schema changes update metadata |
| Module 19 | Views and dependencies | Existing views may depend on objects being modified |

### The Big Connection

A database schema is not merely a collection of CREATE TABLE statements.

It is a living structure that changes as the application evolves.

Our job is to make those changes safely and predictably. 🛡️

---

# 🧠 3. What Is a Database Schema?

Before changing a schema, let's understand what we are changing.

A database schema describes the organisation and structure of database objects.

It can include:

- Tables.
- Columns.
- Data types.
- Constraints.
- Indexes.
- Views.
- Sequences.
- Functions.
- Triggers.
- Other database objects.

Consider this simplified structure:

```text
DATABASE: university
│
├── SCHEMA: academic
│   │
│   ├── TABLE: students
│   │   ├── student_id
│   │   ├── name
│   │   └── email
│   │
│   ├── TABLE: courses
│   │   ├── course_id
│   │   └── course_name
│   │
│   └── VIEW: student_directory
│
└── SCHEMA: finance
    │
    ├── TABLE: invoices
    └── TABLE: payments
```

The schema is the blueprint describing how the database is organised.

## 3.1 Schema vs Data

| Schema | Data |
|---|---|
| Table definition | Actual table rows |
| Column name | Stored column values |
| Data type | Actual stored value |
| Primary-key definition | Specific primary-key value |
| Index definition | Indexed entries |
| View definition | Query results |

Example:

```sql
CREATE TABLE students (
    student_id BIGINT,
    name TEXT
);
```

This creates schema structure.

Now:

```sql
INSERT INTO students
VALUES (101, 'Aman');
```

This inserts application data.

### Remember

**Schema defines the structure; data fills that structure.** 🧠

---

# 🏗️ 4. What Is Schema Evolution?

Schema evolution means changing the structure of a database over time to support changing application requirements.

For example:

```text
VERSION 1
students
├── student_id
└── name

       |
       v

VERSION 2
students
├── student_id
├── name
└── email

       |
       v

VERSION 3
students
├── student_id
├── name
├── email
└── department_id

       |
       v

VERSION 4
students
├── student_id
├── name
├── email
├── department_id
└── admission_date
```

This is schema evolution.

Your application changes, and its database structure evolves with it.

## 4.1 Why Does Schema Evolution Happen?

Real-world reasons include:

- New application features.
- Business requirement changes.
- Performance improvements.
- Security requirements.
- New relationships.
- Data-model corrections.
- Integration with external systems.
- New reporting requirements.
- Regulatory requirements.

## 4.2 Three Categories of Schema Changes

A useful engineering classification is:

### Additive Changes

Adding new objects without removing existing ones.

Examples:

- Add a column.
- Create a table.
- Create an index.
- Add a new view.

### Modifying Changes

Changing existing objects.

Examples:

- Change a data type.
- Change a default.
- Rename a column.
- Add a constraint.

### Destructive Changes

Removing existing objects or information.

Examples:

- Drop a column.
- Drop a table.
- Remove a constraint.
- Delete an obsolete schema.

Destructive changes need particularly careful planning because they may permanently remove information or break existing application code.

---

# 📚 5. What Is DDL?

DDL stands for **Data Definition Language**.

DDL contains SQL commands used to define and modify database structures.

Think of DDL as the construction toolbox of a database. 🧰

You use it to build, modify and remove database objects.

## 5.1 Important DDL Commands

| Command | Purpose |
|---|---|
| `CREATE` | Create a database object |
| `ALTER` | Modify an existing object |
| `DROP` | Remove an object |
| `TRUNCATE` | Remove all rows from a table efficiently |
| `COMMENT` | Add metadata descriptions to objects |

Examples:

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

```sql
ALTER TABLE departments
ADD COLUMN location TEXT;
```

```sql
DROP TABLE departments;
```

```sql
TRUNCATE TABLE departments;
```

```sql
COMMENT ON TABLE departments
IS 'Stores university department information';
```

### Important Distinction

`TRUNCATE` removes table rows but preserves the table structure.

`DROP TABLE` removes the table object itself.

Do not confuse them.

---

# 🏗️ 6. CREATE — Building Database Objects

Let's begin with the simplest operation.

`CREATE` builds a new database object.

## 6.1 Create a Schema

```sql
CREATE SCHEMA university;
```

## 6.2 Create a Table

```sql
CREATE TABLE university.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE,
    location TEXT
);
```

## 6.3 Create a Table With Constraints

```sql
CREATE TABLE university.students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    department_id INTEGER,
    admission_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id)
        REFERENCES university.departments(department_id)
);
```

Notice that we are combining multiple concepts from previous modules:

- Data types.
- Identity columns.
- Primary keys.
- Unique constraints.
- Defaults.
- Foreign keys.

A database schema is built from these pieces working together.

---

# 🔧 7. ALTER TABLE — Modifying an Existing Table

Now we reach the most important command in this module.

`ALTER TABLE` modifies the definition of an existing table.

It can:

- Add columns.
- Remove columns.
- Rename columns.
- Change data types.
- Add constraints.
- Remove constraints.
- Change defaults.
- Change ownership.
- Modify other table properties.

Let's examine each operation.

---

# ➕ 8. ADD COLUMN — Adding a New Column

Suppose your university initially stored only:

```sql
CREATE TABLE university.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL
);
```

Management now wants email addresses.

Add a column:

```sql
ALTER TABLE university.students
ADD COLUMN email TEXT;
```

Now the table structure becomes:

```text
students
│
├── student_id BIGINT
├── name TEXT
└── email TEXT
```

## 8.1 Add Multiple Columns

```sql
ALTER TABLE university.students
ADD COLUMN phone TEXT,
ADD COLUMN date_of_birth DATE,
ADD COLUMN city TEXT;
```

Multiple column additions can be included in one ALTER TABLE statement.

## 8.2 Add a Column With a Default

```sql
ALTER TABLE university.students
ADD COLUMN account_status TEXT DEFAULT 'active';
```

Now new rows that omit `account_status` receive the default value.

But what about existing rows?

PostgreSQL has important implementation behaviour here.

For a constant default, modern PostgreSQL versions can often add the column without rewriting every existing row.

The default can be represented through metadata until rows are physically rewritten as needed.

Volatile defaults and other operations can require different behaviour.

Do not assume every ADD COLUMN operation has the same performance characteristics.

---

# 🔄 9. SET DEFAULT and DROP DEFAULT

Defaults define values used when an INSERT omits a column or explicitly specifies DEFAULT.

## 9.1 Set a Default

```sql
ALTER TABLE university.students
ALTER COLUMN account_status
SET DEFAULT 'active';
```

Now:

```sql
INSERT INTO university.students (
    student_id,
    name
)
VALUES (
    101,
    'Aman'
);
```

The omitted `account_status` receives its default.

## 9.2 Remove a Default

```sql
ALTER TABLE university.students
ALTER COLUMN account_status
DROP DEFAULT;
```

The column remains.

Only its default expression is removed.

### Important Difference

Dropping a default does not remove existing values.

It changes how future inserts behave when the column is omitted.

Also, an explicit NULL is not replaced by the default.

---

# ✏️ 10. RENAME COLUMN — Changing Column Names

Suppose the application initially uses:

```text
name
```

Later, the organisation wants:

```text
full_name
```

Use:

```sql
ALTER TABLE university.students
RENAME COLUMN name TO full_name;
```

The column's name changes.

Its stored values are not automatically deleted or transformed merely because it was renamed.

However, application queries that still refer to the old name may fail.

This is why production renames require coordination between database and application deployments.

---

# 🔤 11. ALTER COLUMN TYPE — Changing Data Types

Now imagine a table stores student age as TEXT.

```sql
CREATE TABLE university.student_profiles (
    student_id BIGINT PRIMARY KEY,
    age TEXT
);
```

The values are:

```text
"18"
"19"
"20"
```

Management wants a numeric column.

We can change its type:

```sql
ALTER TABLE university.student_profiles
ALTER COLUMN age TYPE INTEGER
USING age::INTEGER;
```

## 11.1 What Is USING?

`USING` defines how PostgreSQL converts existing values into the new type.

For example:

```sql
USING age::INTEGER
```

means convert each existing `age` value into an integer.

## 11.2 What If a Value Cannot Be Converted?

Suppose the table contains:

```text
18
19
unknown
20
```

The conversion:

```sql
ALTER TABLE university.student_profiles
ALTER COLUMN age TYPE INTEGER
USING age::INTEGER;
```

will fail because `unknown` cannot be converted into an integer.

Before performing a conversion, investigate existing values.

For example:

```sql
SELECT *
FROM university.student_profiles
WHERE age !~ '^[0-9]+$';
```

This example assumes the column is TEXT.

It identifies values that do not match the chosen integer format.

## 11.3 Type Conversion Can Be Expensive

Changing a column's type may require:

- Rewriting table data.
- Rebuilding affected indexes.
- Revalidating constraints.
- Updating dependent metadata.
- Acquiring significant locks.

Whether PostgreSQL can perform a metadata-only change depends on the specific source and target types and the conversion requirements.

Never assume every type change is instantaneous.

---

# 🔐 12. SET NOT NULL and DROP NOT NULL

Remember Module 09?

We learned that NOT NULL is a database integrity rule.

Now let's modify it through DDL.

## 12.1 Add NOT NULL

```sql
ALTER TABLE university.students
ALTER COLUMN full_name
SET NOT NULL;
```

This requires existing rows to satisfy the condition.

If even one row contains NULL, PostgreSQL rejects the operation.

Check first:

```sql
SELECT COUNT(*)
FROM university.students
WHERE full_name IS NULL;
```

If NULL values exist, resolve them before applying the constraint.

## 12.2 Remove NOT NULL

```sql
ALTER TABLE university.students
ALTER COLUMN full_name
DROP NOT NULL;
```

Now the column may accept NULL values.

Remember:

Empty strings are not NULL.

A column can contain `''` while still satisfying NOT NULL.

---

# 🧱 13. Adding Constraints to Existing Tables

A database may initially be created without all required integrity rules.

Later, you may need to introduce constraints.

PostgreSQL supports adding constraints using `ALTER TABLE`.

## 13.1 Add a UNIQUE Constraint

```sql
ALTER TABLE university.students
ADD CONSTRAINT unique_student_email
UNIQUE (email);
```

Existing duplicate non-NULL values can prevent this operation from succeeding.

## 13.2 Add a CHECK Constraint

```sql
ALTER TABLE university.students
ADD CONSTRAINT check_student_age
CHECK (age >= 16);
```

This example assumes an appropriate numeric `age` column exists.

The condition must be satisfied by existing rows when the constraint is validated.

Remember SQL NULL semantics from Module 09:

A CHECK constraint rejects FALSE, but accepts TRUE or UNKNOWN.

If NULL must also be forbidden, add NOT NULL separately.

## 13.3 Add a Foreign Key

```sql
ALTER TABLE university.students
ADD CONSTRAINT fk_student_department
FOREIGN KEY (department_id)
REFERENCES university.departments(department_id);
```

Existing non-NULL references must match referenced rows when validation is performed.

Also consider creating an index on the referencing column when workload requirements justify it.

PostgreSQL does not automatically create an index on the referencing foreign-key columns.

---

# 🧪 14. NOT VALID and VALIDATE CONSTRAINT

This is particularly useful for large tables.

Imagine a table contains millions of rows.

You want to add a CHECK constraint.

A direct operation may require PostgreSQL to scan existing rows to validate the condition.

For some constraints, PostgreSQL provides a staged approach.

## 14.1 Add a CHECK Constraint Without Validating Existing Rows

```sql
ALTER TABLE university.students
ADD CONSTRAINT check_student_age
CHECK (age >= 16)
NOT VALID;
```

What does NOT VALID mean?

It means PostgreSQL does not immediately validate all existing rows.

However, the constraint is still enforced for new or updated rows to which it applies.

## 14.2 Validate Later

```sql
ALTER TABLE university.students
VALIDATE CONSTRAINT check_student_age;
```

Now PostgreSQL checks existing rows.

This allows validation to be separated from the initial constraint addition.

## 14.3 Foreign Keys Also Support NOT VALID

```sql
ALTER TABLE university.students
ADD CONSTRAINT fk_student_department
FOREIGN KEY (department_id)
REFERENCES university.departments(department_id)
NOT VALID;
```

Later:

```sql
ALTER TABLE university.students
VALIDATE CONSTRAINT fk_student_department;
```

## 14.4 Why Is This Useful?

It helps reduce the disruption associated with introducing certain constraints to large existing tables.

However, it does not mean the operation is completely lock-free or has zero performance impact.

The exact locking and validation behaviour depends on the constraint type and PostgreSQL version.

### Important Limitation

`NOT VALID` is available for CHECK and FOREIGN KEY constraints.

It is not a general-purpose option for adding NOT NULL or UNIQUE constraints.

---

# 🗑️ 15. DROP COLUMN — Removing a Column

Suppose your application no longer uses:

```text
legacy_phone
```

Remove it:

```sql
ALTER TABLE university.students
DROP COLUMN legacy_phone;
```

You can also remove multiple columns:

```sql
ALTER TABLE university.students
DROP COLUMN old_email,
DROP COLUMN old_phone;
```

## 15.1 What Happens to Existing Data?

Dropping a column removes it from the table's logical structure.

PostgreSQL generally marks the column as dropped in internal metadata rather than immediately rewriting every row to physically remove the bytes.

The storage space is not necessarily reclaimed immediately.

A later table rewrite can remove the physical remnants.

This connects directly to Module 17 and PostgreSQL tuple storage.

## 15.2 What If Other Objects Depend on the Column?

A view or another database object may depend on it.

PostgreSQL can reject the operation if dependencies prevent the change.

You may see an error indicating that dependent objects exist.

This is where Module 19's dependency concepts become useful.

---

# 🏷️ 16. RENAME TABLE — Renaming Database Objects

PostgreSQL supports renaming tables.

```sql
ALTER TABLE university.students
RENAME TO student_records;
```

You can also rename schemas:

```sql
ALTER SCHEMA university
RENAME TO university_data;
```

Or rename constraints:

```sql
ALTER TABLE university.student_records
RENAME CONSTRAINT unique_student_email
TO uq_student_email;
```

Object renaming is usually a metadata operation, but it can break application code that references the previous name.

Always consider dependent applications and database objects.

---

# 🧬 17. Generated Columns — Values Derived From Other Columns

Sometimes a column's value should be calculated from other columns.

For example:

```text
first_name
last_name
```

You may want:

```text
full_name
```

PostgreSQL supports generated columns.

Example:

```sql
CREATE TABLE university.student_names (
    student_id BIGINT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    full_name TEXT GENERATED ALWAYS AS (
        first_name || ' ' || last_name
    ) STORED
);
```

Now insert:

```sql
INSERT INTO university.student_names (
    student_id,
    first_name,
    last_name
)
VALUES (
    101,
    'Aman',
    'Singh'
);
```

The generated column automatically contains:

```text
Aman Singh
```

You cannot normally assign an arbitrary value directly to a generated column.

Its value is derived from the generation expression.

PostgreSQL supports stored generated columns, and supported capabilities can vary by version.

Generated expressions have restrictions and cannot reference arbitrary other rows or tables.

### Generated Column vs DEFAULT

| DEFAULT | Generated column |
|---|---|
| Supplies a value when omitted | Derives a value from other columns |
| User may explicitly provide a value | Value is controlled by generation expression |
| Can use default expressions | Uses generated expression |
| Does not continuously derive from other columns | Stored generated value is recalculated when relevant row data changes |

---

# ⚙️ 18. Identity Columns — Automatic Number Generation

Remember primary keys from Module 09?

PostgreSQL supports identity columns.

Example:

```sql
CREATE TABLE university.departments (
    department_id INTEGER
        GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO university.departments (
    department_name
)
VALUES (
    'Computer Science'
);
```

PostgreSQL generates the identifier.

Two common identity modes are:

- `GENERATED ALWAYS AS IDENTITY`
- `GENERATED BY DEFAULT AS IDENTITY`

### GENERATED ALWAYS

PostgreSQL normally generates the value automatically.

Explicit value insertion requires special syntax such as `OVERRIDING SYSTEM VALUE`.

### GENERATED BY DEFAULT

PostgreSQL generates a value when one is omitted, but an explicitly supplied value can override the generated value.

Identity columns are backed by sequence objects.

They provide a standard SQL mechanism for automatically generated identifiers.

---

# 🔍 19. Inspecting Schema Changes Through System Catalogues

Remember Module 18?

We learned how to inspect database metadata.

Now let's use that knowledge to verify DDL operations.

## 19.1 Inspect Columns

```sql
SELECT
    table_schema,
    table_name,
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'university'
ORDER BY table_name, ordinal_position;
```

## 19.2 Inspect Constraints

```sql
SELECT
    conname,
    contype,
    conrelid::regclass AS table_name,
    convalidated
FROM pg_constraint
WHERE connamespace = 'university'::regnamespace;
```

## 19.3 Inspect Indexes

```sql
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'university';
```

## 19.4 Inspect Dependencies

Use `pg_depend` and the relevant system catalogues to identify objects affected by a proposed schema change.

## 19.5 Why Is Verification Important?

A successful migration command is not the same as a fully verified migration.

After applying a change, confirm:

- The expected column exists.
- The data type is correct.
- The default is correct.
- Constraints exist.
- Constraints are validated where required.
- Indexes are valid.
- Dependent views still work.
- Application queries still work.

This is database change verification.

---

# 🔒 20. ALTER TABLE and Locking Architecture

Now comes an important production engineering topic.

Suppose a table contains 50 million rows.

You execute:

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER;
```

Will other transactions be able to access the table?

The answer depends on the operation and the locks it requires.

PostgreSQL uses table-level and other lock mechanisms to coordinate DDL with concurrent activity.

## 20.1 What Is a Table Lock?

A table lock controls which concurrent operations can proceed against a relation.

Remember Module 14?

We studied:

- ACCESS SHARE.
- ROW SHARE.
- ROW EXCLUSIVE.
- SHARE UPDATE EXCLUSIVE.
- SHARE.
- SHARE ROW EXCLUSIVE.
- EXCLUSIVE.
- ACCESS EXCLUSIVE.

These lock modes determine compatibility.

## 20.2 ALTER TABLE Lock Behaviour

Many ALTER TABLE operations acquire an `ACCESS EXCLUSIVE` lock unless the specific subcommand documents a weaker requirement.

`ACCESS EXCLUSIVE` conflicts with all other table-level lock modes.

That means even ordinary SELECT queries can be blocked while such a lock is held.

Some ALTER TABLE operations use weaker locks.

For example, certain constraint-validation operations use less restrictive locking than many structural changes.

Do not assume every ALTER TABLE operation acquires the same lock.

## 20.3 Why Can a Short DDL Command Cause a Long Outage?

Imagine:

```text
TRANSACTION A
    |
    v
SELECT FROM students
    |
    v
TRANSACTION REMAINS OPEN
```

Now another session executes:

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER;
```

If the ALTER TABLE operation needs ACCESS EXCLUSIVE, it may wait for conflicting locks.

Even worse, once a strong lock request is queued, subsequent queries may also be affected by lock-queue behaviour.

A command that normally completes quickly can therefore contribute to an outage if it waits behind long-running transactions.

## 20.4 Investigate Locks

```sql
SELECT
    pid,
    usename,
    state,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE datname = current_database();
```

Find blocking sessions:

```sql
SELECT
    blocked.pid AS blocked_pid,
    blocker.pid AS blocker_pid,
    blocked.query AS blocked_query,
    blocker.query AS blocker_query
FROM pg_stat_activity AS blocked
JOIN pg_stat_activity AS blocker
    ON blocker.pid = ANY(
        pg_blocking_pids(blocked.pid)
    );
```

These queries help investigate blocking.

---

# ⏳ 21. Large Table Changes — The Production Engineering Challenge

Let's return to our university example.

The students table contains 10 million records.

You need to introduce a NOT NULL department ID.

A naive migration might be:

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER NOT NULL DEFAULT 1;
```

Whether this is appropriate depends on the business meaning of department ID and PostgreSQL's execution behaviour.

It might assign an incorrect department to existing students.

It may also have operational consequences depending on the default and version.

A safe migration must consider both technical and business correctness.

## 21.1 The Safer Staged Approach

A common approach is:

### Step 1 — Add the Nullable Column

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER;
```

### Step 2 — Deploy Compatible Application Code

The application must understand that `department_id` may initially be NULL.

New writes should begin supplying the correct department.

### Step 3 — Backfill Existing Rows

Update existing records in controlled batches.

For example:

```sql
UPDATE university.students
SET department_id = 10
WHERE department_id IS NULL
AND student_id >= 1
AND student_id < 10001;
```

Then continue with additional ranges.

The value `10` is only illustrative.

A real migration must derive the correct department for each student.

### Step 4 — Verify the Backfill

```sql
SELECT COUNT(*)
FROM university.students
WHERE department_id IS NULL;
```

### Step 5 — Add a Foreign Key

```sql
ALTER TABLE university.students
ADD CONSTRAINT fk_student_department
FOREIGN KEY (department_id)
REFERENCES university.departments(department_id)
NOT VALID;
```

### Step 6 — Validate the Foreign Key

```sql
ALTER TABLE university.students
VALIDATE CONSTRAINT fk_student_department;
```

### Step 7 — Enforce NOT NULL

After confirming every row contains a valid department:

```sql
ALTER TABLE university.students
ALTER COLUMN department_id
SET NOT NULL;
```

This sequence separates structural change, data migration and integrity enforcement.

However, lock behaviour and operational suitability must still be reviewed for the PostgreSQL version and workload.

---

# 🧱 22. Backfilling Large Tables

What exactly is backfilling?

Backfilling means populating newly introduced or previously missing data for existing records.

Suppose you add:

```sql
ALTER TABLE university.students
ADD COLUMN registration_year INTEGER;
```

Existing records may contain NULL.

You need to populate the new column.

## 22.1 Why Not Update Everything at Once?

A massive UPDATE can cause:

- Large WAL generation.
- Increased disk usage.
- Many dead tuples.
- Longer-running transactions.
- Replication lag.
- Lock contention.
- Autovacuum pressure.
- Increased I/O consumption.

Remember Module 15 and Module 16?

Large updates generate WAL and create new row versions under MVCC.

Old versions eventually need cleanup.

## 22.2 Batch Processing

Instead of updating all rows in one huge transaction, process manageable batches.

Conceptually:

```text
10,000,000 ROWS
       |
       v
BATCH 1: 10,000
       |
       v
BATCH 2: 10,000
       |
       v
BATCH 3: 10,000
       |
       v
...
       |
       v
COMPLETE
```

A simple batch query might be:

```sql
UPDATE university.students
SET registration_year = 2024
WHERE student_id >= 1
AND student_id < 10001
AND registration_year IS NULL;
```

Then commit the transaction.

Repeat for subsequent ranges.

A production backfill should also consider:

- Stable batch boundaries.
- Retry safety.
- Progress tracking.
- Rows inserted during migration.
- Concurrent application updates.
- Idempotency.
- Monitoring.
- Error handling.

Do not assume one hard-coded range is a complete backfill strategy.

---

# 🚀 23. Expand-and-Contract Migration Strategy

Now we reach a very important professional engineering pattern.

Suppose an application currently uses:

```text
students.name
```

You want to replace it with:

```text
students.full_name
```

A direct rename might break old application instances that still query `name`.

What if the old and new application versions run simultaneously during deployment?

This is a compatibility problem.

The **expand-and-contract** strategy solves it through multiple controlled steps.

## 23.1 Phase 1 — Expand

Add the new column without removing the old one.

```sql
ALTER TABLE university.students
ADD COLUMN full_name TEXT;
```

The database now contains:

```text
students
├── student_id
├── name
└── full_name
```

Both old and new application versions can potentially operate during the transition.

## 23.2 Phase 2 — Dual Write or Synchronisation

The application begins writing the new representation while maintaining compatibility with the old one.

For example, application code may temporarily write both columns in one transaction.

Alternatively, a carefully designed database mechanism may synchronise them.

The exact strategy depends on the application architecture.

## 23.3 Phase 3 — Backfill

Populate the new column:

```sql
UPDATE university.students
SET full_name = name
WHERE full_name IS NULL;
```

For a large table, do this in controlled batches.

## 23.4 Phase 4 — Validate

```sql
SELECT COUNT(*)
FROM university.students
WHERE full_name IS NULL;
```

Also compare old and new values to verify consistency.

## 23.5 Phase 5 — Switch Application Reads

Deploy application code that reads from:

```text
full_name
```

instead of:

```text
name
```

Allow sufficient time to confirm that no active application version still depends on the old column.

## 23.6 Phase 6 — Contract

After compatibility is no longer required, remove the old column:

```sql
ALTER TABLE university.students
DROP COLUMN name;
```

### Visualise the Complete Strategy

```text
OLD SCHEMA + OLD APPLICATION
          |
          v
       EXPAND
   Add new column
          |
          v
   COMPATIBLE APPLICATION
          |
          v
       BACKFILL
          |
          v
       VALIDATE
          |
          v
  SWITCH APPLICATION READS
          |
          v
   REMOVE OLD DEPENDENCY
          |
          v
       CONTRACT
          |
          v
NEW SCHEMA + NEW APPLICATION
```

### Why Is This Powerful?

It allows database and application changes to happen gradually.

It is particularly useful for:

- Zero-downtime deployments.
- Large production applications.
- Rolling deployments.
- Distributed application instances.
- Systems where old and new versions temporarily coexist.

Expand-and-contract does not guarantee zero downtime by itself.

You must still design compatible application code, safe data synchronisation and operationally suitable DDL.

---

# 📦 24. What Is a Database Migration?

A database migration is a controlled, versioned change to database structure or sometimes database data.

Imagine your application has these versions:

```text
APPLICATION v1
      |
      v
DATABASE SCHEMA v1

      |
      v

APPLICATION v2
      |
      v
DATABASE SCHEMA v2

      |
      v

APPLICATION v3
      |
      v
DATABASE SCHEMA v3
```

Each migration describes a transition from one database state to another.

For example:

```text
Migration 001:
Create students table

Migration 002:
Create departments table

Migration 003:
Add department_id to students

Migration 004:
Add foreign key

Migration 005:
Add student registration index
```

## 24.1 Why Version Migrations?

Without migration history, nobody knows:

- Which schema changes have been applied.
- Which changes remain pending.
- Which version of the schema an environment uses.
- Whether staging and production are structurally different.
- Whether a deployment is safe to continue.

Migration versioning creates an auditable change history.

---

# 🗂️ 25. Migration Versioning and Migration Files

A migration system typically stores migration files in a dedicated directory.

Example:

```text
project/
│
├── app/
│
├── migrations/
│   ├── 001_create_departments.sql
│   ├── 002_create_students.sql
│   ├── 003_add_department_id.sql
│   ├── 004_add_department_fk.sql
│   └── 005_add_student_index.sql
│
└── migration_config
```

The migration system also maintains a history table.

Conceptually:

```text
schema_migrations
--------------------------------
version | applied_at
--------------------------------
001     | timestamp
002     | timestamp
003     | timestamp
```

The exact table and format depend on the migration tool.

The purpose is to record which migrations have been applied.

## 25.1 Migration Ordering

Migrations normally execute in a controlled order.

For example:

```text
001 → 002 → 003 → 004 → 005
```

A migration system should prevent accidental reapplication of migrations that are intended to run only once.

Some systems support branching or dependency-aware migration graphs, but simple ordered versioning is common.

---

# 🛠️ 26. Migration Tools and PostgreSQL

PostgreSQL itself provides DDL commands.

But application teams often use migration tools to manage schema history.

Examples include:

- Flyway.
- Liquibase.
- Alembic.
- Django migrations.
- Prisma Migrate.
- Rails Active Record Migrations.

These tools help manage:

- Migration ordering.
- Version history.
- Environment consistency.
- Deployment workflows.
- Migration execution.
- Failure handling.

They do not remove the need to understand PostgreSQL locking, data conversion or migration safety.

A migration tool can execute a dangerous SQL statement perfectly.

The engineering responsibility remains yours. 😅

---

# 🔄 27. Transactional DDL — Can Schema Changes Be Rolled Back?

We learned transactions in Module 10.

Now let's connect transactions with DDL.

PostgreSQL supports transactional execution for many schema-changing commands.

For example:

```sql
BEGIN;

CREATE TABLE university.test_table (
    id INTEGER PRIMARY KEY
);

ALTER TABLE university.test_table
ADD COLUMN name TEXT;

ROLLBACK;
```

After rollback, the transactional changes are undone.

## 27.1 Why Is This Useful?

Suppose a migration contains:

1. Create a table.
2. Add a constraint.
3. Create an index.
4. Update metadata.

If all operations are supported within one transaction, a failure can allow the entire transaction to be rolled back.

This can prevent partially applied schema changes.

## 27.2 Important Exception — Not Every Command Is Transaction-Compatible

Some PostgreSQL commands cannot run inside an ordinary transaction block.

A notable example is:

```sql
CREATE INDEX CONCURRENTLY
```

It cannot be executed inside a transaction block.

This matters when a migration framework normally wraps each migration in a transaction.

Other commands have their own transaction restrictions or operational requirements.

Always check the documentation for the exact command and PostgreSQL version.

## 27.3 Transactional DDL Is Not the Same as Easy Rollback

Even if DDL is transactional, a completed production migration may already have been observed by application code.

Rolling it back may require:

- Reverse schema changes.
- Data transformation.
- Compatibility handling.
- Application deployment coordination.
- Recovery of removed information.

A database rollback is not automatically a complete application rollback.

---

# ⚠️ 28. Why Rollback Is Sometimes Dangerous

Imagine a migration adds:

```sql
ALTER TABLE university.students
ADD COLUMN graduation_year INTEGER;
```

Then the application starts writing graduation years.

Later, you decide to reverse the migration:

```sql
ALTER TABLE university.students
DROP COLUMN graduation_year;
```

What happens?

All values stored in that column are lost.

The schema has returned to its previous shape, but the data has not been preserved.

This is why migration reversibility requires careful thought.

## 28.1 Reversible vs Irreversible Migrations

| Migration | Reversibility |
|---|---|
| Add nullable column | Usually straightforward |
| Create new table | Usually straightforward |
| Add index | Usually straightforward |
| Rename column | Reversible if dependencies are handled |
| Change type | Depends on conversion and possible information loss |
| Drop column | Potentially destructive |
| Delete records | Potentially destructive |
| Data transformation | Depends on whether original values can be reconstructed |

### Important Rule

A rollback script is not necessarily capable of restoring the original data.

For destructive migrations, consider backups and recovery plans before execution.

---

# 🧪 29. Migration Failure — How to Investigate

Imagine this migration:

```sql
ALTER TABLE university.students
ALTER COLUMN email
SET NOT NULL;
```

It fails.

What might be the reason?

There may be existing NULL values.

Investigate:

```sql
SELECT COUNT(*)
FROM university.students
WHERE email IS NULL;
```

Another migration:

```sql
ALTER TABLE university.students
ADD CONSTRAINT unique_email
UNIQUE (email);
```

It fails.

Why?

There may be duplicate values.

Investigate:

```sql
SELECT
    email,
    COUNT(*)
FROM university.students
GROUP BY email
HAVING COUNT(*) > 1;
```

Another migration:

```sql
ALTER TABLE university.students
ALTER COLUMN age TYPE INTEGER
USING age::INTEGER;
```

It fails.

Why?

There may be invalid text values.

Investigate:

```sql
SELECT *
FROM university.students
WHERE age !~ '^[0-9]+$';
```

### Engineering Lesson

Do not blindly retry a failed migration.

First identify:

1. The failed statement.
2. The PostgreSQL error.
3. The current transaction state.
4. Whether previous statements committed.
5. The actual database schema.
6. The data condition that caused failure.
7. Whether the migration can safely be retried.

---

# 🧠 30. Idempotent Migration Operations

An operation is idempotent when repeating it produces the same final result as performing it once, within the relevant conditions.

For example:

```sql
CREATE TABLE IF NOT EXISTS university.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

This avoids an error if the table already exists.

Similarly:

```sql
ALTER TABLE university.students
ADD COLUMN IF NOT EXISTS department_id INTEGER;
```

PostgreSQL supports `IF NOT EXISTS` for several DDL operations.

However, there is an important catch.

If an object already exists with the wrong structure, `IF NOT EXISTS` does not automatically repair it.

For example, a table may exist but contain incorrect columns.

The command can skip creation without correcting the existing object.

Therefore:

**Idempotency is not the same as schema correctness.**

Always verify the resulting schema.

---

# 📊 31. Migration Observability — Monitoring Database Changes

Production migrations should be observable.

That means you should know:

- Whether the migration started.
- Whether it is waiting for a lock.
- Whether it is executing.
- Whether it has completed.
- Whether it is generating excessive WAL.
- Whether replication is falling behind.
- Whether application queries are being blocked.

Useful PostgreSQL views include:

```sql
SELECT
    pid,
    state,
    wait_event_type,
    wait_event,
    query
FROM pg_stat_activity
WHERE datname = current_database();
```

Inspect locks:

```sql
SELECT
    locktype,
    relation::regclass AS relation_name,
    mode,
    granted,
    pid
FROM pg_locks
WHERE relation IS NOT NULL;
```

Inspect blocking sessions:

```sql
SELECT
    pid,
    pg_blocking_pids(pid) AS blocking_pids,
    query
FROM pg_stat_activity
WHERE cardinality(pg_blocking_pids(pid)) > 0;
```

For long-running backfills, maintain application-level progress information.

For example:

```text
Migration: 003_backfill_department_id

Total records:       1,000,000
Processed records:     450,000
Remaining records:     550,000
Status:                RUNNING
```

These figures are illustrative.

A production migration should record real progress rather than relying on assumptions.

---

# 🏢 32. Production Case Study — A University Database Upgrade

Let's combine everything into one realistic engineering scenario.

## Existing Database

```text
students
├── student_id
├── name
└── email
```

## New Requirement

Every student must belong to a department.

New structure:

```text
departments
├── department_id
└── department_name

students
├── student_id
├── name
├── email
└── department_id
```

## Phase 1 — Create Department Table

```sql
CREATE TABLE university.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
```

## Phase 2 — Add Nullable Foreign-Key Column

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER;
```

## Phase 3 — Add Foreign Key Without Historical Validation

```sql
ALTER TABLE university.students
ADD CONSTRAINT fk_student_department
FOREIGN KEY (department_id)
REFERENCES university.departments(department_id)
NOT VALID;
```

## Phase 4 — Create Supporting Index

```sql
CREATE INDEX CONCURRENTLY
idx_students_department_id
ON university.students(department_id);
```

This statement must not run inside an ordinary transaction block.

It also needs operational planning because concurrent index creation has additional phases and failure modes.

## Phase 5 — Backfill Data

Use a reliable mapping between existing students and their departments.

Perform updates in controlled batches.

## Phase 6 — Validate Foreign Key

```sql
ALTER TABLE university.students
VALIDATE CONSTRAINT fk_student_department;
```

## Phase 7 — Verify NULL Values

```sql
SELECT COUNT(*)
FROM university.students
WHERE department_id IS NULL;
```

## Phase 8 — Enforce NOT NULL

```sql
ALTER TABLE university.students
ALTER COLUMN department_id
SET NOT NULL;
```

## Phase 9 — Verify Final Schema

```sql
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'university'
AND table_name = 'students'
ORDER BY ordinal_position;
```

## Phase 10 — Verify Constraints

```sql
SELECT
    conname,
    contype,
    convalidated
FROM pg_constraint
WHERE conrelid = 'university.students'::regclass;
```

## Final Result

The database now supports department relationships while preserving the existing student records.

The important part is not just the final SQL.

It is the controlled transition from the old schema to the new schema.

---

# 🧪 33. Complete Practical Laboratory — Build a Migration Workflow

Now create a dedicated practice environment.

## Step 1 — Create a Lab Schema

```sql
CREATE SCHEMA migration_lab;
```

## Step 2 — Create the Initial Schema

```sql
CREATE TABLE migration_lab.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT
);
```

## Step 3 — Insert Existing Records

```sql
INSERT INTO migration_lab.students (
    student_id,
    name,
    email
)
VALUES
    (1, 'Aman', 'aman@example.com'),
    (2, 'Riya', 'riya@example.com'),
    (3, 'Arjun', 'arjun@example.com');
```

## Step 4 — Simulate a New Requirement

Create a department table:

```sql
CREATE TABLE migration_lab.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
```

Insert departments:

```sql
INSERT INTO migration_lab.departments
VALUES
    (10, 'Computer Science'),
    (20, 'Information Technology');
```

## Step 5 — Add a New Column

```sql
ALTER TABLE migration_lab.students
ADD COLUMN department_id INTEGER;
```

## Step 6 — Backfill Existing Records

```sql
UPDATE migration_lab.students
SET department_id = 10
WHERE student_id IN (1, 2);

UPDATE migration_lab.students
SET department_id = 20
WHERE student_id = 3;
```

These assignments are illustrative.

## Step 7 — Add Foreign Key

```sql
ALTER TABLE migration_lab.students
ADD CONSTRAINT fk_students_department
FOREIGN KEY (department_id)
REFERENCES migration_lab.departments(department_id)
NOT VALID;
```

## Step 8 — Validate Constraint

```sql
ALTER TABLE migration_lab.students
VALIDATE CONSTRAINT fk_students_department;
```

## Step 9 — Add NOT NULL

```sql
ALTER TABLE migration_lab.students
ALTER COLUMN department_id
SET NOT NULL;
```

## Step 10 — Add an Index

```sql
CREATE INDEX idx_migration_students_department
ON migration_lab.students(department_id);
```

## Step 11 — Verify Final Structure

```sql
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'migration_lab'
AND table_name = 'students';
```

## Step 12 — Verify Relationships

```sql
SELECT
    conname,
    contype,
    convalidated,
    conrelid::regclass AS table_name,
    confrelid::regclass AS referenced_table
FROM pg_constraint
WHERE conrelid = 'migration_lab.students'::regclass;
```

## Lab Deliverables

Prepare:

1. Initial schema.
2. Migration SQL.
3. Data backfill SQL.
4. Constraint validation SQL.
5. Index creation SQL.
6. Final schema report.
7. Migration execution log.
8. Failure and recovery analysis.

---

# 🏢 34. Industry Engineering — Database Migration Best Practices

A professional database engineer should follow a controlled change process.

## 34.1 Before Migration

- Understand the business requirement.
- Inspect the current schema.
- Identify dependent objects.
- Check existing data quality.
- Estimate table size.
- Investigate lock requirements.
- Check available disk space.
- Consider WAL and replication impact.
- Prepare recovery procedures.

## 34.2 During Migration

- Execute controlled migration steps.
- Monitor lock acquisition.
- Monitor query activity.
- Track backfill progress.
- Monitor errors.
- Watch replication lag.
- Avoid unnecessarily long transactions.
- Validate each important phase.

## 34.3 After Migration

- Verify the new schema.
- Verify data correctness.
- Verify constraints.
- Verify indexes.
- Test application queries.
- Monitor production behaviour.
- Record the migration version.
- Document unexpected issues.

### Professional Principle

A successful migration is not merely a SQL statement that returns successfully.

It is a controlled, verified and operationally safe transition to a new database state.

---

# ⚠️ 35. Common Mistakes and Misconceptions

| Mistake | Correct understanding |
|---|---|
| ALTER TABLE always executes instantly | Some operations require scans or table rewrites |
| Every ALTER TABLE uses the same lock | Lock requirements depend on the operation |
| ADD COLUMN always rewrites the entire table | Constant defaults can often use metadata-only optimisations |
| SET NOT NULL always succeeds | Existing NULL values prevent it |
| Changing a type is always metadata-only | Some conversions require rewriting data |
| NOT VALID means the constraint is ignored | New or updated rows are still checked |
| NOT VALID works for every constraint type | It is supported for CHECK and FOREIGN KEY constraints |
| DROP COLUMN immediately shrinks the table | Physical storage may remain until a rewrite |
| A migration rollback restores deleted data | Reversing schema does not necessarily recover lost information |
| CREATE TABLE IF NOT EXISTS verifies the schema | It only avoids an error when the object already exists |
| Transactional DDL means every command is transactional | Some commands cannot execute inside ordinary transaction blocks |
| Concurrent index creation is transaction-compatible | `CREATE INDEX CONCURRENTLY` cannot run inside a transaction block |
| Expand-and-contract automatically guarantees zero downtime | Application compatibility and operational planning are still required |
| A successful migration needs no verification | Schema and data must be checked after execution |

---

# 🎓 36. AKTU Semester Examination Preparation

These concepts connect to DBMS topics such as SQL DDL, schema modification, constraints, transactions and database integrity. 📚

## Important Definitions

**1. Database Schema**

A description of the organisation and structure of database objects.

**2. Schema Evolution**

The process of modifying database structure over time to support changing requirements.

**3. DDL**

Data Definition Language, which defines and modifies database structures.

**4. ALTER TABLE**

A SQL command used to modify an existing table definition.

**5. Schema Migration**

A controlled and versioned change to a database schema or its associated data.

**6. Backfilling**

Populating newly introduced or missing data for existing records.

**7. Transactional DDL**

Executing supported schema-changing operations within a transaction so they can be committed or rolled back together.

**8. Expand-and-Contract Migration**

A migration strategy that introduces compatible changes first and removes obsolete structures only after dependent applications have transitioned.

**9. Idempotency**

A property in which repeating an operation produces the same intended final result under the relevant conditions.

**10. Constraint Validation**

Checking whether existing data satisfies a database constraint.

## Important Questions

1. Define database schema evolution.
2. Explain DDL commands with examples.
3. Explain ALTER TABLE operations.
4. How can columns be added, renamed and removed?
5. Explain changing a column's data type.
6. Explain SET DEFAULT and DROP DEFAULT.
7. Explain adding constraints to an existing table.
8. What is NOT VALID?
9. Explain VALIDATE CONSTRAINT.
10. Explain transactional DDL.
11. What are database migrations?
12. Explain migration versioning.
13. Explain expand-and-contract migration.
14. What is backfilling?
15. Explain DDL locking behaviour.
16. Discuss schema migration challenges for large tables.
17. Differentiate reversible and irreversible migrations.
18. Explain database migration failure handling.

## Diagram Practice

Practise drawing:

- Schema evolution lifecycle.
- DDL command classification.
- ALTER TABLE operation flow.
- Large-table backfill architecture.
- Expand-and-contract migration.
- Database migration version history.
- Transactional DDL lifecycle.
- Production migration monitoring.

---

# 🎯 37. GATE Preparation — Conceptual Reasoning

Focus on these important distinctions.

| Concept | Important property |
|---|---|
| DDL | Defines or modifies database structures |
| DML | Manipulates database records |
| ADD COLUMN | Introduces a new column |
| DROP COLUMN | Removes a column logically |
| SET NOT NULL | Requires existing rows to satisfy NOT NULL |
| CHECK NOT VALID | Defers validation of existing rows |
| VALIDATE CONSTRAINT | Checks existing rows |
| ALTER TYPE | May require data conversion and table rewrite |
| Transactional DDL | Supported DDL can participate in transactions |
| CREATE INDEX CONCURRENTLY | Cannot run inside an ordinary transaction block |
| DROP RESTRICT | Prevents removal when dependencies exist |
| DROP CASCADE | Removes dependent objects as required |
| Expand-and-contract | Maintains compatibility during staged migration |

### Question 1

Which SQL command modifies an existing table structure?

**Answer:** `ALTER TABLE`.

### Question 2

Does NOT VALID mean new rows can violate a CHECK constraint?

**Answer:** No, the constraint is enforced for new or updated rows to which it applies.

### Question 3

Can every PostgreSQL DDL command execute inside a transaction?

**Answer:** No.

### Question 4

What is backfilling?

**Answer:** Populating newly introduced or missing data for existing records.

### Question 5

What is the purpose of expand-and-contract?

**Answer:** To introduce schema changes gradually while maintaining compatibility between application versions.

### Question 6

Does dropping a column always immediately shrink the physical table file?

**Answer:** No.

### Question 7

Why can ALTER TABLE cause application blocking?

**Answer:** Certain ALTER TABLE operations require strong table locks that conflict with concurrent queries and modifications.

---

# 🧪 38. Independent Engineering Challenges

Now let's see whether you can design migrations instead of just executing SQL. 😎

## Challenge A — Add a Department

A university needs a department relationship for every student.

Design the complete migration sequence.

Your solution must include:

- Department table.
- New student column.
- Existing data backfill.
- Foreign key.
- Constraint validation.
- NOT NULL.
- Index.
- Verification.

## Challenge B — The Invalid Data Problem

A column stores ages as TEXT.

Some rows contain:

```text
18
19
unknown
21 years
```

The application wants INTEGER.

Investigate the invalid values and design a safe conversion strategy.

## Challenge C — The Production Lock Incident

An ALTER TABLE operation is waiting for a lock.

The application is experiencing slow requests.

Investigate:

- Which backend is waiting?
- Which backend is blocking?
- How long has the transaction been open?
- What operation requested the lock?
- Whether the migration should wait, be cancelled or be rescheduled?

Explain your decision.

## Challenge D — Rename Without Breaking the Application

The old column is `name`.

The new column must be `full_name`.

Design an expand-and-contract migration that allows old and new application versions to coexist temporarily.

## Challenge E — Migration Recovery

A migration added a column, backfilled half the records and then failed.

Determine:

- Which operations committed?
- Which transaction is aborted?
- How much data was changed?
- Can the migration be safely resumed?
- Is the backfill idempotent?
- What verification is required?

## Challenge F — Migration Review

Review this migration:

```sql
ALTER TABLE university.students
ADD COLUMN department_id INTEGER NOT NULL DEFAULT 1;

ALTER TABLE university.students
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id)
REFERENCES university.departments(department_id);
```

Identify at least five questions you would ask before approving it for production.

---

# 🏆 39. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| Schema fundamentals | Explain schema vs data |
| Schema evolution | Explain why schemas change |
| DDL | Identify structural SQL commands |
| CREATE | Create database objects |
| ALTER TABLE | Modify existing structures |
| ADD COLUMN | Add columns safely |
| ALTER TYPE | Plan data conversions |
| DEFAULT | Modify default behaviour |
| Constraints | Add and validate constraints |
| NOT VALID | Explain staged validation |
| DROP COLUMN | Understand logical and physical consequences |
| Generated columns | Explain derived stored values |
| Identity columns | Understand automatic identifiers |
| DDL locking | Explain lock implications |
| Backfilling | Populate existing records safely |
| Migration versioning | Track schema history |
| Transactional DDL | Understand commit and rollback limitations |
| Expand-and-contract | Design compatible staged changes |
| Migration observability | Monitor and investigate migrations |
| Recovery | Handle failed or partially completed workflows |

**Mastery rule:** You should be able to take a database requirement, inspect the existing schema, design a migration, account for data and locking behaviour, execute it in stages and verify the final result. 🧠

---

# 🔗 40. Knowledge Bridge — What Comes Next?

We have now learned how to create database structures, modify existing schemas and safely manage database migrations. 🚀

But there is another essential question.

**Once the database is structured correctly, how do we retrieve exactly the information our application needs?** 🤔

We have already used SELECT, WHERE, JOIN and GROUP BY throughout previous modules.

Now we will study querying as a complete engineering discipline rather than treating SQL as a collection of commands.

We will connect:

- Relational algebra.
- SQL syntax.
- Logical query processing.
- Filtering.
- Projection.
- Sorting.
- Aggregation.
- Query correctness.
- NULL semantics.
- Duplicate handling.
- Query performance.

## Next Module 21

**PostgreSQL Querying Fundamentals, SELECT Processing and SQL Query Engineering** 🔍

We will explore:

1. SQL query fundamentals.
2. SELECT statement architecture.
3. FROM and relation selection.
4. WHERE and predicate evaluation.
5. SELECT projection.
6. DISTINCT and duplicate elimination.
7. ORDER BY and sorting.
8. LIMIT and OFFSET.
9. NULL semantics.
10. Three-valued logic in queries.
11. Logical query-processing order.
12. SQL vs relational algebra.
13. Query correctness and common mistakes.
14. Practical data retrieval exercises.
15. Query debugging and optimisation foundations.

---

# ❤️ Final Thought — Database Engineering Is About Safe Change

A database that never changes cannot support an evolving application.

But a database that changes carelessly can break the application that depends on it. 😅

A professional database engineer must understand not only how to change a table but also:

- Which data already exists.
- Which constraints must remain valid.
- Which applications depend on the schema.
- Which locks the operation requires.
- How much WAL and I/O the change may generate.
- How the migration will be monitored.
- What happens if it fails.
- How the system will recover.

**The real engineering skill is turning a business requirement into a safe, versioned, observable and verifiable database transition.** 🧠

And remember: `ALTER TABLE` is one SQL command, but a production migration is an engineering project. 😂🚀
