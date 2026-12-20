# 🚀 Module 33 — Database Schema Migrations and Evolution Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `33-database-schema-migrations-and-evolution-engineering.md`

---

# 🎯 1. Mission Brief — Your Database Must Evolve

Imagine DHritii initially supports student registration.

Its original database contains:

```text
students
├── student_id
├── student_name
└── email
```

Everything works perfectly.

Then product requirements change.

The development team wants to introduce:

- Student phone numbers.
- Profile photographs.
- Account verification.
- Learning preferences.
- Subscription information.
- Account status.
- Last login timestamps.

Suddenly, the database must evolve.

But there is a problem.

The application is already running.

Thousands of users are accessing it.

You cannot simply delete the database, create a new one and tell everyone:

> Sorry guys, database renovation chal rahi hai. Kal aana. 😂

You need a controlled mechanism for changing database structures.

That mechanism is called **database migration**.

## 🧠 Our mission

By completing this module, you should be able to:

- Understand database schema evolution.
- Explain database migrations.
- Write version-controlled SQL migrations.
- Understand migration history tables.
- Use Alembic with PostgreSQL.
- Create and reverse migrations.
- Handle schema changes safely.
- Perform data backfills.
- Understand expand-and-contract deployment.
- Manage application compatibility.
- Handle migration failures.
- Understand DDL locking and operational risks.
- Integrate migrations into CI/CD.
- Design a production-oriented migration workflow.

---

# 🏙️ 2. Understand Schema Evolution Through a City Analogy

Imagine a city.

Initially, it has:

- Two roads.
- One school.
- One hospital.
- A small population.

As the population grows, the city needs:

- More roads.
- New hospitals.
- Public transport.
- Electricity infrastructure.
- Additional residential areas.

Can the city stop all transportation for six months while rebuilding everything?

Obviously not.

Instead, engineers modify infrastructure in controlled stages.

A database works similarly.

### Database schema evolution means:

**The controlled modification of a database's structure, constraints, relationships and stored-data representation as application requirements change.**

### Visualisation — Database Evolution

```text
         DATABASE VERSION 1
                 |
                 v
          Initial Schema
                 |
                 v
          NEW REQUIREMENT
                 |
                 v
          MIGRATION SCRIPT
                 |
                 v
         DATABASE VERSION 2
                 |
                 v
          NEW APPLICATION
```

A migration is a controlled change between database states.

---

# 🧱 3. What Exactly Is a Database Schema?

Before understanding migrations, let's revise the schema concept.

A database schema describes the logical structure of database objects.

For example:

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);
```

This table has:

- A table name.
- Three columns.
- Data types.
- A primary key.
- Constraints.

Now suppose we need a phone number.

We could change the table:

```sql
ALTER TABLE students
ADD COLUMN phone_number TEXT;
```

That is a schema change.

But how do we ensure that every environment receives the same change?

That is where migration management becomes important.

---

# 🧠 4. What Is a Database Migration?

A database migration is a version-controlled change that moves a database from one known schema state to another.

Think of it like software version control.

```text
APPLICATION CODE

v1 → v2 → v3 → v4
```

Database schema versions also evolve:

```text
DATABASE SCHEMA

v1 → v2 → v3 → v4
```

A migration describes one transition.

For example:

```text
Migration 001
Create students table

Migration 002
Add phone_number column

Migration 003
Add account_status column

Migration 004
Create student_preferences table
```

Each migration should be:

- Identifiable.
- Ordered.
- Reviewable.
- Testable.
- Repeatable in a controlled workflow.
- Documented.

### Important distinction

A migration is not necessarily a backup.

A migration changes database state.

A backup provides a recovery copy.

You need both in a reliable production system.

---

# 🧬 5. Migration Versioning — The Database's Time Machine

Imagine your database has these versions:

```text
                DATABASE HISTORY

       V001          V002          V003
        |             |             |
        v             v             v
    Students      Add Phone     Add Status
      Table         Column        Column
        |             |             |
        └─────────────┴─────────────┘
                      |
                      v
               CURRENT SCHEMA
```

A migration system tracks which migrations have already been applied.

It does not normally determine the complete schema state by blindly comparing every SQL statement.

Instead, it maintains migration history.

## 5.1 Migration file naming

A simple SQL migration repository might look like:

```text
migrations/
├── 001_create_students.sql
├── 002_add_phone_number.sql
├── 003_add_account_status.sql
└── 004_create_student_preferences.sql
```

Example:

`001_create_students.sql`

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);
```

`002_add_phone_number.sql`

```sql
ALTER TABLE students
ADD COLUMN phone_number TEXT;
```

`003_add_account_status.sql`

```sql
ALTER TABLE students
ADD COLUMN account_status TEXT
DEFAULT 'active'
NOT NULL;
```

### Why separate files?

Suppose migration 003 fails.

If every database change is inside one enormous SQL file, investigating and recovering can become difficult.

Separate migrations provide smaller, reviewable units of change.

However, a migration system must also track dependencies and execution order.

---

# 📋 6. Migration History Table

How does a migration tool know which migrations have already run?

It usually maintains a migration history table.

Example:

```text
schema_migrations
```

A simplified design:

```sql
CREATE TABLE schema_migrations (
    version TEXT PRIMARY KEY,
    applied_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    description TEXT
);
```

Insert a migration record:

```sql
INSERT INTO schema_migrations (
    version,
    description
)
VALUES (
    '001',
    'Create students table'
);
```

Inspect history:

```sql
SELECT *
FROM schema_migrations
ORDER BY applied_at;
```

### Visualisation — Migration Execution

```text
          MIGRATION FILES
                 |
                 v
         MIGRATION RUNNER
                 |
                 v
       CHECK HISTORY TABLE
                 |
          ┌──────┴──────┐
          |             |
          v             v
       APPLIED       NOT APPLIED
          |             |
          v             v
        SKIP          EXECUTE
                        |
                        v
                  RECORD VERSION
```

This is a simplified conceptual design.

Real migration tools may store additional metadata, use different table structures and provide locking mechanisms.

### Critical rule

Do not manually insert migration history records just to make a migration tool believe that a change was applied.

The recorded migration state must correspond to the actual database state.

Otherwise, your migration history and database schema can disagree.

---

# ⚙️ 7. Types of Database Migrations

Not every migration changes the same kind of thing.

Let's classify them.

## 7.1 Schema migration

Changes database structure.

Example:

```sql
ALTER TABLE students
ADD COLUMN date_of_birth DATE;
```

## 7.2 Data migration

Changes existing stored data.

Example:

```sql
UPDATE students
SET account_status = 'active'
WHERE account_status IS NULL;
```

## 7.3 Structural migration

Creates or modifies objects such as:

- Tables.
- Indexes.
- Views.
- Constraints.
- Sequences.
- Functions.
- Triggers.

## 7.4 Security migration

Changes database access policies or privileges.

Example:

```sql
GRANT SELECT
ON students
TO reporting_role;
```

## 7.5 Performance migration

Introduces performance-related changes.

Example:

```sql
CREATE INDEX idx_students_email
ON students(email);
```

### Remember

A migration may combine multiple categories, but separating logically different operations often improves reviewability and failure recovery.

---

# 🛠️ 8. Your First Practical Migration

Let's create a clean practice environment.

Create a database:

```sql
CREATE DATABASE migration_lab;
```

Connect to it:

```sql
\c migration_lab
```

Create the original table:

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);
```

Insert sample data:

```sql
INSERT INTO students (
    student_name,
    email
)
VALUES
    ('Aarav', 'aarav@example.com'),
    ('Diya', 'diya@example.com'),
    ('Kabir', 'kabir@example.com');
```

Inspect:

```sql
SELECT *
FROM students;
```

Now imagine a new requirement arrives.

The product team wants phone numbers.

Create a migration:

```sql
ALTER TABLE students
ADD COLUMN phone_number TEXT;
```

Verify:

```sql
SELECT *
FROM students;
```

The new column exists.

Existing rows have NULL because no phone numbers were supplied.

This is a simple schema migration.

### Add a new value

```sql
UPDATE students
SET phone_number = '+91-9000000001'
WHERE email = 'aarav@example.com';
```

The database now contains both the old information and the newly introduced field.

---

# 🧠 9. The Difference Between Schema Migration and Data Backfill

This distinction is extremely important.

Imagine we add a new column:

```sql
ALTER TABLE students
ADD COLUMN full_name TEXT;
```

The column exists.

But existing students have no value in it.

We now need to populate it.

This process is called a **data backfill**.

### Schema migration

Creates the new structure.

```sql
ALTER TABLE students
ADD COLUMN full_name TEXT;
```

### Data backfill

Populates existing records.

```sql
UPDATE students
SET full_name = student_name
WHERE full_name IS NULL;
```

### Visualisation

```text
       EXISTING TABLE
              |
              v
       ADD NEW COLUMN
              |
              v
       EMPTY VALUES
              |
              v
        DATA BACKFILL
              |
              v
       POPULATED COLUMN
```

### Why separate them?

Because adding a column and updating millions of rows have different operational risks.

A structural change may be quick.

A data backfill may generate substantial WAL, consume I/O, create dead tuples and affect application performance.

Treat them as separate engineering operations when the workload justifies it.

---

# 🚦 10. The Biggest Production Problem — Application Compatibility

Now comes the interesting part.

Imagine the old application expects:

```sql
SELECT
    student_id,
    student_name,
    email
FROM students;
```

A new application expects:

```sql
SELECT
    student_id,
    full_name,
    email,
    phone_number
FROM students;
```

If we deploy the new application before the database contains the required columns, it may fail.

Similarly, if we remove a column while the old application still uses it, the old application may fail.

This is called an application-schema compatibility problem.

### Visualisation — The Compatibility Trap

```text
OLD APPLICATION
       |
       v
 EXPECTS OLD SCHEMA
       |
       v
 DATABASE CHANGES
       |
       v
 NEW SCHEMA
       |
       v
OLD APPLICATION BREAKS
```

A production migration must consider:

- Old application versions.
- New application versions.
- Background workers.
- Scheduled jobs.
- Reporting systems.
- Other services using the same database.

A schema change is not just a database operation.

It is an application deployment coordination problem.

---

# 🛡️ 11. Expand-and-Contract Migration Strategy

This is one of the most important techniques for evolving production databases safely.

Imagine rebuilding a bridge.

You do not immediately demolish the old bridge while thousands of people are using it.

You construct a compatible replacement, gradually move traffic and only remove the old infrastructure when it is no longer needed.

Database engineers use a similar approach.

## Phase 1 — Expand

Add the new structure without immediately removing the old structure.

Example:

```sql
ALTER TABLE students
ADD COLUMN full_name TEXT;
```

The old application still works because the old column remains.

## Phase 2 — Migrate

Backfill existing records.

```sql
UPDATE students
SET full_name = student_name
WHERE full_name IS NULL;
```

For large tables, perform this in controlled batches rather than one enormous transaction.

## Phase 3 — Transition

Deploy application code that understands the new column.

For a compatibility period, the application may read both old and new representations.

Writes may temporarily update both columns.

This dual-write period needs careful consistency handling.

## Phase 4 — Verify

Check:

- New application behaviour.
- Old application compatibility.
- Backfill completion.
- Data consistency.
- Query performance.
- Error rates.

## Phase 5 — Contract

Only after all old consumers have stopped using the old representation should the old column be removed.

```sql
ALTER TABLE students
DROP COLUMN student_name;
```

This example assumes the application has already transitioned and the old column is no longer required.

### Complete visualisation

```text
       OLD DATABASE STRUCTURE
                 |
                 v
           1. EXPAND
          Add new column
                 |
                 v
           2. MIGRATE
          Backfill data
                 |
                 v
          3. TRANSITION
       Deploy compatible code
                 |
                 v
           4. VERIFY
       Check data and behaviour
                 |
                 v
           5. CONTRACT
       Remove obsolete column
                 |
                 v
         NEW DATABASE STRUCTURE
```

### Golden rule

**Never remove the old structure before all important consumers have stopped depending on it.**

---

# 🧱 12. Zero-Downtime Migration — What Does It Actually Mean?

Zero-downtime migration means performing a database or application change without causing a user-visible service interruption.

However, it does not mean that every SQL operation is literally lock-free or that every deployment can guarantee absolutely zero interruption.

A better engineering objective is:

- Avoid unnecessary exclusive locks.
- Keep transactions short.
- Preserve compatibility.
- Control workload impact.
- Monitor latency and errors.
- Prepare recovery procedures.

## Example: Adding a column

A nullable column without a volatile default is generally a relatively lightweight operation in modern PostgreSQL.

```sql
ALTER TABLE students
ADD COLUMN profile_description TEXT;
```

But not every ALTER TABLE operation behaves this way.

Some operations require stronger locks or table rewrites.

Always check the exact PostgreSQL version and operation.

## Example: Adding a constraint safely

Suppose we want to enforce a condition.

A direct validation can be expensive on a large table.

PostgreSQL supports a staged approach for certain constraints.

First:

```sql
ALTER TABLE students
ADD CONSTRAINT students_email_format_check
CHECK (position('@' IN email) > 1)
NOT VALID;
```

This creates the constraint without immediately validating all existing rows.

New or changed rows are still checked.

Then validate existing rows separately:

```sql
ALTER TABLE students
VALIDATE CONSTRAINT students_email_format_check;
```

This can reduce the operational impact compared with immediate full validation, although locks are still acquired.

The example condition is intentionally simple; real email validation requires more careful business rules.

---

# 🔒 13. PostgreSQL DDL Locks — Why Migrations Can Block Users

DDL means Data Definition Language.

Examples:

- CREATE TABLE.
- ALTER TABLE.
- DROP TABLE.
- CREATE INDEX.
- ALTER COLUMN.
- ADD CONSTRAINT.

These operations may acquire locks.

Different operations require different lock strengths.

### Example

```sql
ALTER TABLE students
ADD COLUMN phone_number TEXT;
```

PostgreSQL acquires an appropriate table lock for this operation.

Other transactions may need to wait depending on the lock mode and conflicting activity.

### Inspect locks

```sql
SELECT
    pid,
    relation::regclass AS relation_name,
    mode,
    granted
FROM pg_locks
WHERE relation IS NOT NULL
ORDER BY relation_name, pid;
```

### Why should migrations avoid long lock waits?

Imagine a migration requests a strong table lock.

An old transaction is still using that table.

The migration waits.

New application requests may then queue behind the waiting lock request depending on lock conflicts.

A migration intended to run for milliseconds may create a large traffic backlog.

### Configure a migration lock timeout

A migration can use:

```sql
SET lock_timeout = '5s';
```

This limits how long the statement waits to acquire a lock.

It does not limit total query execution time.

You may also configure:

```sql
SET statement_timeout = '2min';
```

This limits statement execution duration.

Use suitable values for the environment and operation.

A timeout is not a substitute for migration planning.

---

# 📇 14. Index Migrations on Large Tables

Indexes are useful, but creating an index on a busy table can be operationally expensive.

Normal index creation:

```sql
CREATE INDEX idx_students_email
ON students(email);
```

This can block concurrent writes while the index is being built.

PostgreSQL provides:

```sql
CREATE INDEX CONCURRENTLY idx_students_email
ON students(email);
```

This allows ordinary INSERT, UPDATE and DELETE operations to continue during much of the build process.

However:

- It performs more work than a normal build.
- It cannot run inside a transaction block.
- It may take longer.
- It can wait for transactions.
- It can leave an invalid index if the build fails.
- It has additional operational considerations.

### Inspect index validity

```sql
SELECT
    indexrelid::regclass AS index_name,
    indisvalid,
    indisready
FROM pg_index;
```

An invalid index may need investigation and cleanup before retrying.

### Important migration-tool warning

Some migration frameworks wrap migrations in transactions by default.

`CREATE INDEX CONCURRENTLY` cannot run inside a transaction block.

Your migration framework must support a non-transactional migration for this operation.

---

# 🧰 15. Migration Transactions and Atomicity

Remember ACID?

A database migration may contain several operations.

For example:

```sql
BEGIN;

ALTER TABLE students
ADD COLUMN account_status TEXT;

CREATE INDEX idx_students_account_status
ON students(account_status);

COMMIT;
```

If an operation fails before COMMIT, PostgreSQL can roll back the transactional changes.

This is useful because it prevents partial execution of supported transactional DDL.

However, not every PostgreSQL operation can run inside a transaction block.

Examples include:

- `CREATE DATABASE`.
- `DROP DATABASE`.
- `CREATE INDEX CONCURRENTLY`.
- `REINDEX CONCURRENTLY`.

Check the documentation for each operation.

### Why this matters

A migration framework may provide transactional execution by default.

But a migration containing a command that cannot execute inside a transaction must be configured appropriately.

Never assume all DDL is transactional.

---

# 🐍 16. Introduction to Alembic

Now let's connect database migrations with application development.

DHritii uses Python backend technologies, so Alembic is especially relevant.

Alembic is a database migration tool commonly used with SQLAlchemy.

It manages schema migration scripts and migration history.

### Relationship

```text
        PYTHON APPLICATION
                |
                v
            SQLAlchemy
                |
                v
             Alembic
                |
                v
          MIGRATION FILES
                |
                v
           POSTGRESQL
```

### What does each component do?

**SQLAlchemy**

A Python SQL toolkit and Object Relational Mapper.

It helps applications interact with relational databases.

**Alembic**

Manages database schema migrations.

It tracks migration revisions and provides upgrade and downgrade operations.

**PostgreSQL**

Stores the actual database structures and data.

### Important distinction

SQLAlchemy models describe application-side database mappings.

They do not automatically guarantee that production database schema is updated.

Alembic migrations are used to manage those schema changes.

---

# 🛠️ 17. Install and Initialise Alembic

Inside a Python project:

```bash
pip install sqlalchemy alembic psycopg
```

Initialise Alembic:

```bash
alembic init migrations
```

This creates a migration environment.

A typical structure:

```text
project/
├── app/
│   ├── models.py
│   └── database.py
├── migrations/
│   ├── versions/
│   ├── env.py
│   └── script.py.mako
├── alembic.ini
└── requirements.txt
```

### Understand the files

| File | Purpose |
|---|---|
| `alembic.ini` | Alembic configuration |
| `env.py` | Migration environment |
| `script.py.mako` | Migration script template |
| `versions/` | Versioned migration files |

---

# 🔌 18. Configure PostgreSQL Connection

A PostgreSQL connection URL might look like:

```text
postgresql+psycopg://app_user:password@localhost:5432/migration_lab
```

Do not hardcode production credentials into a committed configuration file.

Use environment variables.

Example:

```python
import os

DATABASE_URL = os.environ["DATABASE_URL"]
```

In Alembic configuration, load the environment variable securely.

An illustrative `env.py` configuration:

```python
import os

from alembic import context
from sqlalchemy import engine_from_config
from sqlalchemy import pool

config = context.config

database_url = os.environ["DATABASE_URL"]

config.set_main_option(
    "sqlalchemy.url",
    database_url.replace("%", "%%")
)
```

The exact integration depends on the project's existing `env.py`.

Do not replace a working project migration environment blindly.

---

# 🧱 19. Define SQLAlchemy Models

Example:

```python
from sqlalchemy import (
    BigInteger,
    String,
    DateTime,
    func,
)
from sqlalchemy.orm import (
    DeclarativeBase,
    Mapped,
    mapped_column,
)


class Base(DeclarativeBase):
    pass


class Student(Base):
    __tablename__ = "students"

    student_id: Mapped[int] = mapped_column(
        BigInteger,
        primary_key=True,
        autoincrement=True,
    )

    student_name: Mapped[str] = mapped_column(
        String,
        nullable=False,
    )

    email: Mapped[str] = mapped_column(
        String,
        unique=True,
        nullable=False,
    )

    created_at: Mapped[DateTime] = mapped_column(
        DateTime(timezone=True),
        server_default=func.now(),
        nullable=False,
    )
```

This model describes a database table mapping.

For Alembic autogeneration to work, the model metadata must be connected to Alembic's `target_metadata`.

For example:

```python
from app.models import Base

target_metadata = Base.metadata
```

The actual import path depends on the application.

---

# 🪄 20. Generate a Migration

Alembic can compare SQLAlchemy metadata with the current database schema.

Generate a migration:

```bash
alembic revision --autogenerate -m "create students table"
```

This generates a migration file.

However, autogeneration is not perfect.

You must review the generated migration.

It may not correctly detect or represent every database change.

Examples requiring careful review include:

- Data migrations.
- Certain constraint changes.
- Renames.
- Complex indexes.
- PostgreSQL-specific objects.
- Stored procedures.
- Triggers.
- Views.
- Custom types.

### Important

Autogeneration proposes a migration.

It does not prove that the migration is correct.

---

# 📝 21. Understand an Alembic Migration File

Example:

```python
from alembic import op
import sqlalchemy as sa


revision = "a1b2c3d4"
down_revision = None
branch_labels = None
depends_on = None


def upgrade():
    op.create_table(
        "students",
        sa.Column(
            "student_id",
            sa.BigInteger(),
            primary_key=True,
        ),
        sa.Column(
            "student_name",
            sa.String(),
            nullable=False,
        ),
        sa.Column(
            "email",
            sa.String(),
            nullable=False,
            unique=True,
        ),
    )


def downgrade():
    op.drop_table("students")
```

### Understand the important fields

| Field | Meaning |
|---|---|
| `revision` | Unique migration identifier |
| `down_revision` | Parent migration revision |
| `branch_labels` | Optional migration branch labels |
| `depends_on` | Optional dependency information |
| `upgrade()` | Applies the migration |
| `downgrade()` | Attempts to reverse the migration |

### Visualisation

```text
            MIGRATION
                 |
         ┌───────┴───────┐
         |               |
         v               v
      UPGRADE         DOWNGRADE
         |               |
         v               v
   NEW SCHEMA       PREVIOUS SCHEMA
```

---

# ▶️ 22. Execute Alembic Migrations

Apply all pending migrations:

```bash
alembic upgrade head
```

Show the current migration revision:

```bash
alembic current
```

Show migration history:

```bash
alembic history
```

Upgrade one revision:

```bash
alembic upgrade +1
```

Move one revision backwards:

```bash
alembic downgrade -1
```

Return to the base revision:

```bash
alembic downgrade base
```

### Important

Downgrading a database is not always safe.

If an upgrade deletes information, a downgrade may not be able to reconstruct it.

A downgrade function describes a reverse schema operation; it does not guarantee restoration of lost business data.

---

# 🧠 23. Alembic Revision Graph

Migration history is not always a simple straight line.

Teams may create parallel development branches.

Example:

```text
             REVISION A
                  |
          ┌───────┴───────┐
          |               |
          v               v
      REVISION B      REVISION C
          |               |
          └───────┬───────┘
                  |
                  v
             MERGE REVISION
                  |
                  v
             REVISION D
```

Alembic supports multiple migration heads and merge revisions.

Inspect current heads:

```bash
alembic heads
```

Create a merge revision when appropriate:

```bash
alembic merge -m "merge migration branches" <revision_a> <revision_b>
```

The actual revision identifiers must be taken from your migration history.

### Engineering lesson

Migration files are part of the source code history.

They need code review, conflict resolution and testing just like application code.

---

# 🧪 24. Practical Alembic Migration — Add Student Phone Number

Suppose the existing model is:

```python
phone_number: Mapped[str | None] = mapped_column(
    String,
    nullable=True,
)
```

Generate a revision:

```bash
alembic revision --autogenerate -m "add student phone number"
```

An illustrative migration might be:

```python
from alembic import op
import sqlalchemy as sa


revision = "b2c3d4e5"
down_revision = "a1b2c3d4"
branch_labels = None
depends_on = None


def upgrade():
    op.add_column(
        "students",
        sa.Column(
            "phone_number",
            sa.String(),
            nullable=True,
        ),
    )


def downgrade():
    op.drop_column(
        "students",
        "phone_number",
    )
```

Apply it:

```bash
alembic upgrade head
```

Inspect the database:

```sql
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'students';
```

The new column should now appear.

---

# 🔄 25. Migration Idempotency

Idempotency is an important distributed-systems and database-engineering concept.

An operation is idempotent when repeating it produces the same intended final effect as performing it once.

Example:

```sql
CREATE TABLE IF NOT EXISTS migration_demo (
    id BIGINT PRIMARY KEY
);
```

Running it repeatedly does not create duplicate tables.

But be careful.

`IF NOT EXISTS` does not guarantee that an existing object has the correct structure.

For example:

```sql
CREATE TABLE IF NOT EXISTS migration_demo (
    id BIGINT PRIMARY KEY
);
```

If a table with the same name already exists but has the wrong columns, PostgreSQL does not automatically repair it.

### Important distinction

Idempotent application operations and migration execution are related, but not identical.

A migration framework normally tracks applied revisions.

You should not blindly rerun a partially failed migration without first inspecting the actual database state.

---

# 🧯 26. What Happens When a Migration Fails?

Imagine a migration contains:

```sql
BEGIN;

ALTER TABLE students
ADD COLUMN phone_number TEXT;

ALTER TABLE students
ADD CONSTRAINT students_phone_number_check
CHECK (length(phone_number) >= 10);

COMMIT;
```

Suppose the migration fails.

What happens depends on the exact error and transaction behaviour.

If the migration is executing inside a transaction and the error aborts it, the transactional changes can be rolled back.

But not every operation supports transactional execution.

Some migration tools also provide non-transactional migration modes.

### Migration failure investigation

1. Inspect the migration error.
2. Identify the statement that failed.
3. Inspect the database schema.
4. Check whether the migration transaction rolled back.
5. Inspect migration history.
6. Check whether non-transactional statements partially completed.
7. Determine whether repair or a new migration is needed.
8. Test the recovery process on a disposable database.

### Never do this

```text
Migration failed
      |
      v
Delete migration history
      |
      v
Run everything again blindly
```

This can create schema corruption or inconsistent migration state.

### Better approach

```text
Migration failed
      |
      v
Inspect actual database state
      |
      v
Inspect migration history
      |
      v
Identify partial changes
      |
      v
Prepare controlled recovery
      |
      v
Verify final schema
```

---

# 🧬 27. Data Backfills on Large Tables

Suppose DHritii has 20 million student activity records.

We introduce a new field:

```sql
ALTER TABLE student_activity
ADD COLUMN activity_category TEXT;
```

We want to populate the field for all existing rows.

A naïve approach:

```sql
UPDATE student_activity
SET activity_category = 'learning';
```

This can be operationally expensive.

Potential consequences:

- Large transaction.
- Significant WAL generation.
- Dead-tuple accumulation.
- Increased replication lag.
- Increased disk usage.
- Longer recovery time.
- Lock and I/O pressure.

## Better approach — Batch backfill

A simple conceptual batch:

```sql
WITH batch AS (
    SELECT activity_id
    FROM student_activity
    WHERE activity_category IS NULL
    ORDER BY activity_id
    LIMIT 1000
    FOR UPDATE SKIP LOCKED
)
UPDATE student_activity AS activity
SET activity_category = 'learning'
FROM batch
WHERE activity.activity_id = batch.activity_id;
```

Run controlled batches until no eligible rows remain.

This example assumes `activity_id` is a suitable unique key and that the application can safely tolerate the operation.

### Why `SKIP LOCKED`?

It skips rows currently locked by other transactions instead of waiting for them.

This can help concurrent workers, but it must be used carefully.

A production backfill also needs:

- Progress tracking.
- Retry handling.
- Completion verification.
- Rate limiting.
- Error reporting.
- A clear stopping condition.
- Monitoring for replication and storage impact.

### Verify completion

```sql
SELECT COUNT(*)
FROM student_activity
WHERE activity_category IS NULL;
```

For a large table, this exact count can itself be expensive.

Use an appropriate verification strategy for the data volume and operational requirements.

---

# 🧪 28. Migration Testing Strategy

A migration should be tested before production.

Testing should include:

## Test 1 — Fresh database

Can all migrations build the database from an empty starting state?

## Test 2 — Existing database

Can the migration update a realistic previous schema?

## Test 3 — Existing data

Does the migration preserve business information?

## Test 4 — Application compatibility

Can the old and new application versions coexist during the transition?

## Test 5 — Performance

Does the migration take an acceptable amount of time?

## Test 6 — Failure recovery

What happens if the migration fails halfway through?

## Test 7 — Rollback

Can the change be safely reversed, if rollback is part of the recovery plan?

### Visualisation — Migration Test Pipeline

```text
          MIGRATION COMMIT
                 |
                 v
           CODE REVIEW
                 |
                 v
          EMPTY DATABASE
                 |
                 v
          UPGRADE TEST
                 |
                 v
         EXISTING DATA TEST
                 |
                 v
       APPLICATION COMPATIBILITY
                 |
                 v
        PERFORMANCE VALIDATION
                 |
                 v
          STAGING DEPLOYMENT
                 |
                 v
          PRODUCTION RELEASE
```

---

# 🔐 29. Migration Security

Migration scripts can modify important database structures and data.

Treat them as privileged code.

### Security requirements

- Use a dedicated migration role.
- Avoid running normal application traffic as a superuser.
- Restrict migration credentials.
- Never commit database passwords.
- Review destructive SQL.
- Log migration execution.
- Protect migration history.
- Restrict access to production environments.
- Review functions and triggers created by migrations.
- Inspect privilege changes.

### Separate application and migration roles

Example:

```text
application_role
    |
    ├── SELECT
    ├── INSERT
    ├── UPDATE
    └── DELETE

migration_role
    |
    ├── CREATE
    ├── ALTER
    ├── DROP
    └── Required privilege management
```

This is a conceptual privilege separation.

Actual permissions must be designed around the application's objects and migration operations.

---

# 🚀 30. CI/CD Integration

A professional database migration workflow should be integrated with deployment.

Imagine developers submit a pull request.

The CI pipeline should verify that migration scripts are valid.

### Example workflow

```text
       DEVELOPER PUSH
              |
              v
         PULL REQUEST
              |
              v
         AUTOMATED TESTS
              |
              v
       START TEST DATABASE
              |
              v
       RUN MIGRATIONS
              |
              v
       VERIFY DATABASE
              |
              v
       RUN APPLICATION TESTS
              |
              v
         CODE REVIEW
              |
              v
         STAGING DEPLOY
              |
              v
       CONTROLLED RELEASE
```

### Example commands

```bash
alembic upgrade head
```

Then run application tests.

Check current revision:

```bash
alembic current
```

Check available migration heads:

```bash
alembic heads
```

### Important deployment principle

Database migrations should have a clear owner and controlled execution strategy.

Do not let every application replica independently race to perform production schema changes unless the migration system and deployment architecture explicitly support that behaviour.

---

# 🏗️ 31. DHritii Database Migration Architecture

Now let's apply everything to the Companion OS project.

Imagine DHritii introduces a semantic-memory feature.

Initially:

```text
memories
├── memory_id
├── user_id
└── content
```

The new feature requires:

- Embedding model identifier.
- Embedding vector.
- Memory category.
- Metadata.
- Creation timestamp.
- Updated timestamp.

A possible evolution:

### Migration 001

Create the original memory table.

### Migration 002

Add the embedding metadata.

### Migration 003

Install or verify the required vector extension in the target environment, if the deployment uses pgvector.

### Migration 004

Add a vector column with the appropriate dimension.

### Migration 005

Create an appropriate vector index after considering the workload and extension version.

### Migration 006

Backfill embeddings using a controlled application or background-worker process.

### Migration 007

Switch semantic-search queries to the new representation.

### Migration 008

Remove obsolete storage only after compatibility and recovery requirements are satisfied.

### Architecture

```text
             DHritii Application
                     |
                     v
             SQLAlchemy Models
                     |
                     v
                  Alembic
                     |
                     v
             Migration History
                     |
                     v
               PostgreSQL
                     |
          ┌──────────┼──────────┐
          |          |          |
          v          v          v
        Users     Memories   Learning Data
                     |
                     v
               Vector Storage
```

### Important design consideration

A schema migration should not attempt to calculate millions of AI embeddings inside one enormous database transaction.

Embedding generation is usually better handled by an application or background-processing pipeline with progress tracking and retry support.

---

# ⚖️ 32. Migration vs Backup vs Restore vs Replication

These four concepts are related but have different purposes.

| Concept | Primary purpose |
|---|---|
| Migration | Change database structure or data |
| Backup | Preserve a recoverable copy |
| Restore | Reconstruct database state from backup |
| Replication | Maintain another copy of database changes |

### Example

Suppose a migration accidentally deletes a column containing important data.

Replication may copy that destructive change to the standby.

A backup may help recover the previous state.

A migration downgrade may restore the column definition, but not necessarily its deleted contents.

This is why a rollback script is not a replacement for a backup.

---

# 🧠 33. Common Migration Anti-Patterns

| Anti-pattern | Why it is dangerous | Better approach |
|---|---|---|
| Editing an already-applied migration | Environments may have different versions | Create a new migration |
| Deleting migration history | Breaks migration tracking | Repair history carefully |
| Dropping columns immediately | Old application code may still need them | Expand-and-contract |
| Backfilling millions of rows in one transaction | Large WAL and resource pressure | Controlled batches |
| Creating large indexes without planning | Can block writes or consume resources | Evaluate concurrent index creation |
| Using superuser for every migration | Excessive privilege | Dedicated migration role |
| Assuming downgrade restores data | Deleted data may be unrecoverable | Backup and explicit recovery design |
| Blindly trusting autogeneration | Some changes are missed or misrepresented | Review migration scripts |
| Running migrations on every app startup | Deployment races and uncontrolled DDL | Dedicated migration stage |
| Testing only on an empty database | Existing production data may expose failures | Test realistic prior states |

---

# 📝 34. AKTU Examination Preparation

## Important theory questions

**Q1. Define database migration.**

A database migration is a version-controlled process for modifying database schema or data in a controlled manner.

**Q2. What is schema evolution?**

Schema evolution is the process of modifying database structure as application requirements change.

**Q3. What is a migration history table?**

It records migration revisions that have been applied to a database.

**Q4. Differentiate schema migration and data migration.**

Schema migration changes database structure, while data migration changes or transforms stored data.

**Q5. What is a data backfill?**

A data backfill populates or transforms existing records to satisfy a new data requirement.

**Q6. Explain expand-and-contract migration.**

It is a staged migration strategy that introduces compatible new structures, transitions application usage and removes obsolete structures only after old consumers are no longer dependent on them.

**Q7. What is Alembic?**

Alembic is a database migration tool commonly used with SQLAlchemy.

**Q8. What is a migration revision?**

It is a uniquely identified migration step in migration history.

**Q9. Differentiate upgrade and downgrade.**

Upgrade moves the database to a newer revision, while downgrade attempts to move it to an earlier revision.

**Q10. Why are migrations tested before production?**

To identify schema errors, data-loss risks, application incompatibilities, locking problems and recovery issues.

**Q11. What is zero-downtime migration?**

It is a migration strategy designed to avoid user-visible service interruption while database changes are deployed.

**Q12. Why should migrations avoid long-running transactions?**

They can retain locks and snapshots, generate WAL, increase resource consumption and interfere with database maintenance.

---

# 🧩 35. GATE-Style Conceptual Questions

**Q1.** Which tool is commonly used for migrations with SQLAlchemy?

Answer: Alembic.

**Q2.** What tracks applied Alembic migrations?

Answer: Alembic's version table.

**Q3.** Does Alembic autogeneration guarantee a correct migration?

Answer: No.

**Q4.** What does `alembic upgrade head` do?

Answer: Applies migrations up to the current head revision.

**Q5.** What does `alembic downgrade -1` do?

Answer: Moves one revision backwards.

**Q6.** What is the main purpose of expand-and-contract?

Answer: Maintain compatibility while safely transitioning database structures.

**Q7.** Does adding a nullable column necessarily rewrite an entire PostgreSQL table?

Answer: No. Behaviour depends on the exact operation, default expression and PostgreSQL version.

**Q8.** Can `CREATE INDEX CONCURRENTLY` run inside a transaction block?

Answer: No.

**Q9.** Does a downgrade guarantee recovery of deleted data?

Answer: No.

**Q10.** What is a data backfill?

Answer: Populating or transforming existing rows to satisfy a new requirement.

---

# 🧠 36. Knowledge Check

### Question 1

What is the primary purpose of a database migration?

A. Compress database files  
B. Change database structure or data in a controlled manner  
C. Encrypt network traffic  
D. Create a backup

### Question 2

Which tool is commonly used with SQLAlchemy for migrations?

A. Alembic  
B. Redis  
C. Grafana  
D. DBeaver

### Question 3

What does a migration history table store?

A. Application passwords  
B. Applied migration versions  
C. User photographs  
D. Query results

### Question 4

What is a data backfill?

A. Deleting every row  
B. Populating existing records  
C. Restarting PostgreSQL  
D. Creating a connection pool

### Question 5

What is expand-and-contract designed to achieve?

A. Immediate deletion of old structures  
B. Controlled schema transition with compatibility  
C. Automatic database compression  
D. Replication between two databases

### Question 6

Which command applies Alembic migrations up to the current head?

A. `alembic current`  
B. `alembic heads`  
C. `alembic upgrade head`  
D. `alembic history`

### Question 7

Can `CREATE INDEX CONCURRENTLY` run inside a transaction block?

A. Yes  
B. No

### Question 8

Does a downgrade always recover deleted business data?

A. Yes  
B. No

### Question 9

Why should large backfills be batched?

A. To reduce operational impact  
B. To remove all constraints  
C. To disable transactions permanently  
D. To avoid database monitoring

### Question 10

Why should migrations be reviewed even when autogeneration is used?

A. Autogeneration can miss or misrepresent certain changes  
B. PostgreSQL cannot create tables  
C. Alembic does not support revisions  
D. SQL cannot modify schemas

**Answer key:** 1-B, 2-A, 3-B, 4-B, 5-B, 6-C, 7-B, 8-B, 9-A, 10-A.

---

# 🏆 37. Independent Engineering Challenges

## Beginner Challenges

1. Create a database migration directory.
2. Create a students table through a migration.
3. Add a phone-number column.
4. Add a default account status.
5. Create a migration history table.
6. Inspect applied migrations.
7. Explain upgrade and downgrade.
8. Write a simple data backfill.
9. Explain schema evolution.
10. Draw an expand-and-contract diagram.

## Intermediate Challenges

11. Initialise Alembic in a Python project.
12. Connect Alembic to PostgreSQL.
13. Create a SQLAlchemy model.
14. Generate an autogenerate revision.
15. Review the generated migration.
16. Apply a migration.
17. Create a downgrade operation.
18. Introduce a constraint using `NOT VALID`.
19. Validate the constraint separately.
20. Create a migration with `CREATE INDEX CONCURRENTLY`.

## Advanced Challenges

21. Simulate an old and new application version.
22. Design a backward-compatible column migration.
23. Perform a batch backfill.
24. Monitor WAL during a backfill.
25. Detect migration lock waits.
26. Simulate a failed migration.
27. Recover migration state safely.
28. Test migration history from a clean database.
29. Integrate Alembic into CI.
30. Create a production migration runbook.

## Professional Challenge — DHritii Schema Evolution System

Build a migration workflow for DHritii Companion OS.

### Required features

- Alembic integration.
- PostgreSQL connectivity.
- Migration version tracking.
- Schema migration scripts.
- Data migration support.
- Expand-and-contract workflow.
- Backfill mechanism.
- Migration testing.
- CI integration.
- Failure handling.
- Migration logging.
- Production execution strategy.

### Required evidence

- Migration repository.
- SQLAlchemy models.
- Alembic configuration.
- Example revisions.
- Upgrade and downgrade tests.
- Backfill implementation.
- Migration execution report.
- Compatibility test report.
- CI pipeline results.
- Recovery runbook.

---

# 📋 38. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Schema evolution | Explain why schemas change |
| Migration fundamentals | Create versioned SQL migrations |
| Migration history | Inspect applied revisions |
| Data migration | Transform existing records |
| Backfill | Populate existing rows safely |
| Alembic | Initialise and configure Alembic |
| SQLAlchemy integration | Connect model metadata |
| Revision management | Create and inspect revisions |
| Upgrade | Apply pending migrations |
| Downgrade | Reverse a supported migration |
| Compatibility | Design backward-compatible changes |
| Expand-and-contract | Execute a staged migration |
| Lock management | Understand DDL locking |
| Index migrations | Understand concurrent index creation |
| Failure recovery | Investigate incomplete migrations |
| Testing | Test realistic schema transitions |
| CI/CD | Integrate migration checks |
| Security | Separate application and migration privileges |

### L2 completion standard

You should be able to create, review, test and execute PostgreSQL migrations, understand their operational risks, manage application compatibility and recover from migration failures using a controlled procedure.

---

# 🔗 39. Knowledge Bridge — Module 34

Congratulations! 🎉

You now understand how a database evolves alongside an application instead of being rebuilt every time a new feature arrives. 🧠

But there is another challenge.

Imagine DHritii now has:

- A React frontend.
- A FastAPI backend.
- A PostgreSQL database.
- Redis caching.
- Background workers.
- AI services.

How should these components communicate with PostgreSQL safely and efficiently?

How should applications manage connections, transactions, query execution, retries and failures?

We now move toward application-level database engineering.

## 🚀 Next Module 34 — PostgreSQL Application Integration and Connection Engineering

We will explore:

- Database drivers.
- PostgreSQL wire protocol fundamentals.
- Application-to-database architecture.
- Python integration with psycopg.
- SQLAlchemy connection management.
- Connection pooling.
- Transaction boundaries.
- Parameterised queries.
- SQL injection prevention.
- Prepared statements.
- Application retries.
- Connection failures.
- Timeout handling.
- Async database access.
- FastAPI integration.
- Repository and service patterns.
- Database integration testing.
- DHritii backend architecture.

---

# ❤️ Final Engineering Reminder

A database is not a museum where its schema must remain unchanged forever. 🏛️

It is living infrastructure that evolves with the software around it. 🌱

Remember:

1. **Migrations describe controlled database changes.** 🧱
2. **Migration history tracks applied revisions.** 📜
3. **Schema changes and data backfills are different operations.** 🧠
4. **Expand-and-contract protects application compatibility.** 🛡️
5. **DDL operations can acquire powerful locks.** 🔒
6. **Large backfills need careful resource management.** ⚙️
7. **Alembic manages migration revisions for SQLAlchemy projects.** 🐍
8. **Autogenerated migrations must be reviewed.** 🔍
9. **Downgrades do not magically recover deleted information.** ⚠️
10. **Backups and migrations solve different problems.** 💾
11. **Production migrations need testing and recovery plans.** 🚀
12. **Never modify an already-applied migration casually.** 📌

And one final lesson:

**A developer asks, "Can I change this column?" A database engineer asks, "Can I change this column while three application versions, background workers and thousands of users are depending on it?"** 😂❤️
