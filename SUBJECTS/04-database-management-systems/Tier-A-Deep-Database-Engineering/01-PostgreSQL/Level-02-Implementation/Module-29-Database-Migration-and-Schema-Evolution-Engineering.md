# 🏗️ Module 29 — Database Migrations and Schema Evolution Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `29-database-migrations-and-schema-evolution-engineering.md`

---

# 🎯 1. Mission Brief — Evolve a Database Without Breaking It

Imagine DHritii has launched successfully. 🚀

Its database contains:

- 100,000 student accounts.
- 20,000 courses.
- 500,000 enrolment records.
- Millions of learning activities.
- Hundreds of database tables and indexes.

Now the product team requests a change:

> Add a `date_of_birth` field to the student profile. 🎂

Sounds simple, right?

```sql
ALTER TABLE students
ADD COLUMN date_of_birth DATE;
```

But production engineering is not that simple. 😅

Questions immediately appear:

- What happens to existing student records?
- Can the application work when the new column is initially NULL?
- What if the deployment happens while users are active?
- What if the migration fails?
- Can we roll back safely?
- What if the new application version and old application version run simultaneously?
- How will another developer reproduce the same database structure?

These are database evolution problems.

## 🧠 Our mission

By the end of this module, you should be able to:

- Understand database migrations.
- Understand schema evolution.
- Track database schema versions.
- Create version-controlled migration files.
- Understand Alembic.
- Create and apply migrations.
- Understand upgrade and downgrade operations.
- Handle schema changes safely.
- Perform data backfills.
- Understand migration transactions.
- Handle failed migrations.
- Understand database locking.
- Implement expand-and-contract migrations.
- Design backward-compatible deployments.
- Test database migrations.
- Build a DHritii migration workflow.

---

# 🧩 2. First Understand — What Is Database Schema Evolution?

Let's begin with a simple example.

Suppose your first application version has this table:

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL
);
```

Your application is working perfectly.

After some time, the product team wants to store student departments.

You change the table:

```sql
ALTER TABLE students
ADD COLUMN department TEXT;
```

Later, they want a registration timestamp:

```sql
ALTER TABLE students
ADD COLUMN registered_at TIMESTAMPTZ;
```

Later still, they introduce a student status:

```sql
ALTER TABLE students
ADD COLUMN account_status TEXT;
```

The database structure evolves as the product evolves.

### Technical definition

**Database schema evolution is the controlled modification of a database's structure over time while maintaining data integrity and application compatibility.**

A schema can include:

- Tables.
- Columns.
- Data types.
- Constraints.
- Indexes.
- Views.
- Functions.
- Triggers.
- Sequences.
- Relationships.
- Permissions.

### Visualisation — Database evolution

```text
       DATABASE VERSION 1
       ┌──────────────────┐
       │ student_id       │
       │ student_name     │
       │ email            │
       └────────┬─────────┘
                |
                v
          MIGRATION 001
                |
                v
       DATABASE VERSION 2
       ┌──────────────────┐
       │ student_id       │
       │ student_name     │
       │ email            │
       │ department       │
       └────────┬─────────┘
                |
                v
          MIGRATION 002
                |
                v
       DATABASE VERSION 3
       ┌──────────────────┐
       │ student_id       │
       │ student_name     │
       │ email            │
       │ department       │
       │ registered_at    │
       └──────────────────┘
```

The database doesn't magically know how to evolve.

We need controlled instructions.

Those instructions are called **migrations**.

---

# 📦 3. What Is a Database Migration?

Imagine your database is a building.

Initially, it has:

- Two rooms.
- One kitchen.
- One entrance.

Later, you need:

- Another room.
- A larger kitchen.
- A new entrance.

You cannot randomly destroy walls while people are living inside the building. 😂

You need an organised renovation plan.

Database migrations are similar.

### Technical definition

A **database migration** is a version-controlled change that transforms a database from one schema or data state into another.

A migration may:

- Create a table.
- Add a column.
- Change a data type.
- Add an index.
- Create a constraint.
- Rename an object.
- Transform existing data.
- Remove obsolete objects.

### Example migration

```sql
ALTER TABLE students
ADD COLUMN department TEXT;
```

This SQL statement changes the database schema.

A migration system stores this change in a versioned file.

### Important distinction

| Concept | Meaning |
|---|---|
| Schema | Current database structure |
| Migration | Controlled change to the structure or data |
| Migration version | Identifier for a migration |
| Migration history | Record of applied migrations |
| Migration tool | Software that manages migration execution |

---

# 🧠 4. Why Do We Need Migration Tools?

Imagine three developers are working on DHritii.

- Developer A adds a column.
- Developer B creates a new table.
- Developer C adds an index.

They all have separate development databases.

How do they ensure that every developer has the same schema?

Without migrations, someone might manually execute SQL commands and forget one.

Another developer might use a slightly different column type.

A third might create an index with a different definition.

Eventually, databases become inconsistent.

This is called **schema drift**.

## 4.1 What is schema drift?

Schema drift occurs when database environments gradually develop different structures.

Example:

```text
       DEVELOPER A DATABASE
       ┌────────────────────┐
       │ students           │
       │ courses            │
       │ department         │
       └────────────────────┘

       DEVELOPER B DATABASE
       ┌────────────────────┐
       │ students           │
       │ courses            │
       │ department         │
       │ account_status     │
       └────────────────────┘

       PRODUCTION DATABASE
       ┌────────────────────┐
       │ students           │
       │ courses            │
       └────────────────────┘
```

Three environments, three different schemas. 😵

Migration systems help maintain a reproducible schema history.

## 4.2 Benefits of migrations

- Consistent development environments.
- Reproducible deployments.
- Version-controlled schema changes.
- Better collaboration.
- Controlled production updates.
- Migration testing.
- Auditable database evolution.
- Easier environment setup.

### Golden rule

**Your database schema should be reproducible from version-controlled migration history.**

---

# 🧱 5. Understand Migration Versioning

Imagine a software project has these migration files:

```text
migrations/
│
├── 001_create_students.sql
├── 002_create_courses.sql
├── 003_add_department.sql
├── 004_create_enrolments.sql
└── 005_add_student_status.sql
```

Each migration represents a schema transition.

### Visualisation

```text
VERSION 000
    |
    v
CREATE STUDENTS
    |
    v
VERSION 001
    |
    v
CREATE COURSES
    |
    v
VERSION 002
    |
    v
ADD DEPARTMENT
    |
    v
VERSION 003
    |
    v
CREATE ENROLMENTS
    |
    v
VERSION 004
```

The actual migration system records which revisions have been applied.

A migration history is not necessarily a simple numbered sequence.

Modern tools can support branches, merge revisions and multiple migration heads.

That matters when several developers create migrations independently.

---

# 🗂️ 6. Migration Files — Anatomy of a Migration

Let's create a simple SQL migration.

Filename:

`001_create_students.sql`

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

Another migration:

`002_add_department.sql`

```sql
ALTER TABLE students
ADD COLUMN department TEXT;
```

Another:

`003_create_courses.sql`

```sql
CREATE TABLE courses (
    course_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name TEXT NOT NULL,
    description TEXT
);
```

### Important principle

A migration should describe a deliberate transition.

Avoid mixing unrelated schema changes into one giant migration unless there is a strong reason.

### Recommended naming style

```text
001_create_students
002_add_department_to_students
003_create_courses
004_create_enrolments
005_add_unique_student_course_constraint
```

Names should describe the change clearly.

---

# 🔄 7. Upgrade and Downgrade

Many migration systems use two directional operations.

- Upgrade.
- Downgrade.

## 7.1 Upgrade

An upgrade moves the database towards a newer schema version.

Example:

```sql
ALTER TABLE students
ADD COLUMN department TEXT;
```

## 7.2 Downgrade

A downgrade attempts to reverse a previous migration.

Example:

```sql
ALTER TABLE students
DROP COLUMN department;
```

### Visualisation

```text
        OLD SCHEMA
             |
             |
          UPGRADE
             |
             v
        NEW SCHEMA
             |
             |
         DOWNGRADE
             |
             v
        OLD SCHEMA
```

### Important warning

A downgrade does not always restore the original state.

Suppose a migration deletes a column containing important data.

A later downgrade can recreate the column, but it cannot automatically recover the deleted values.

Therefore:

**Schema reversibility and data reversibility are different concepts.**

A downgrade script may reverse structural changes without restoring lost data.

---

# 🐘 8. PostgreSQL DDL and Transaction Behaviour

Before using migration tools, understand how PostgreSQL handles schema changes.

DDL means Data Definition Language.

Examples:

```sql
CREATE TABLE students (...);
```

```sql
ALTER TABLE students
ADD COLUMN department TEXT;
```

```sql
CREATE INDEX idx_students_email
ON students(email);
```

PostgreSQL supports transactional execution for many DDL operations.

This means that a migration can often run inside a transaction.

Example:

```sql
BEGIN;

ALTER TABLE students
ADD COLUMN department TEXT;

CREATE INDEX idx_students_department
ON students(department);

COMMIT;
```

If an error occurs before commit:

```sql
ROLLBACK;
```

The transactional changes are rolled back.

### Important exceptions

Not every PostgreSQL command can run inside a transaction block.

For example:

```sql
CREATE DATABASE dhritii_test;
```

cannot run inside a transaction block.

Another important example:

```sql
CREATE INDEX CONCURRENTLY idx_students_email
ON students(email);
```

cannot run inside a transaction block.

This matters when designing migration tools and migration files.

### Engineering lesson

Never assume that every migration operation is transaction-compatible.

Check PostgreSQL command restrictions before combining operations into a single migration.

---

# 🐍 9. Introduction to Alembic

Now let's introduce a real migration tool.

**Alembic** is a database migration tool commonly used with SQLAlchemy in Python applications.

It manages schema changes through versioned migration scripts.

### What does Alembic provide?

- Migration revision files.
- Upgrade operations.
- Downgrade operations.
- Migration history.
- Revision dependencies.
- Schema comparison through autogeneration.
- Database version tracking.

### Architecture

```text
          PYTHON APPLICATION
                  |
                  v
             SQLALCHEMY
                  |
                  v
               ALEMBIC
                  |
          ┌───────┴────────┐
          |                |
          v                v
    MIGRATION FILES   VERSION TABLE
          |                |
          └───────┬────────┘
                  |
                  v
              POSTGRESQL
```

Alembic does not replace PostgreSQL.

It manages schema changes executed against PostgreSQL.

---

# ⚙️ 10. Install Alembic

Inside your Python project:

```bash
pip install sqlalchemy alembic "psycopg[binary]"
```

Initialise Alembic:

```bash
alembic init migrations
```

This creates a project structure similar to:

```text
project/
│
├── migrations/
│   ├── versions/
│   ├── env.py
│   ├── script.py.mako
│   └── README
│
├── alembic.ini
└── app/
    └── models.py
```

### Understand the important files

| File | Responsibility |
|---|---|
| `alembic.ini` | Alembic configuration |
| `migrations/env.py` | Migration execution environment |
| `migrations/versions/` | Versioned migration scripts |
| `script.py.mako` | Migration-file template |

---

# 🔐 11. Configure Alembic Database Connection

Alembic needs to know which database it should migrate.

A database URL generally follows this structure:

```text
postgresql+psycopg://USER:PASSWORD@HOST:PORT/DATABASE
```

Example:

```text
postgresql+psycopg://app_user:secret@localhost:5432/dhritii_data_lab
```

Do not commit real credentials into source control.

A better approach is to load the URL from environment variables.

In `alembic.ini`, avoid embedding production secrets.

In `migrations/env.py`, configure the URL from the environment.

Illustrative configuration:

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

The rest of Alembic's environment configuration should be retained and adapted to your project's metadata and migration requirements.

### Important note

The URL above is illustrative.

If your password contains special URL characters, use proper URL construction or escaping rather than manually concatenating strings.

---

# 🧩 12. Create Your First Alembic Migration

Suppose your SQLAlchemy model looks like this:

```python
from sqlalchemy import (
    BigInteger,
    Identity,
    String,
    DateTime,
    func
)

from sqlalchemy.orm import (
    DeclarativeBase,
    Mapped,
    mapped_column
)


class Base(DeclarativeBase):
    pass


class Student(Base):

    __tablename__ = "students"

    student_id: Mapped[int] = mapped_column(
        BigInteger,
        Identity(always=True),
        primary_key=True
    )

    student_name: Mapped[str] = mapped_column(
        String,
        nullable=False
    )

    email: Mapped[str] = mapped_column(
        String,
        nullable=False,
        unique=True
    )

    created_at: Mapped[DateTime] = mapped_column(
        DateTime(timezone=True),
        server_default=func.now()
    )
```

This model describes the intended SQLAlchemy table structure.

Now generate a migration:

```bash
alembic revision --autogenerate -m "create students table"
```

Alembic compares the configured database schema with the SQLAlchemy metadata.

It generates a candidate migration.

### Very important

Autogeneration is not perfect.

You must inspect the generated migration before applying it.

It may not correctly detect every kind of change, including some renames and complex database-specific objects.

A column rename can sometimes appear as a column removal plus a new column addition.

That could destroy existing data if applied blindly.

### Golden rule

**Autogenerated migration does not mean automatically correct migration.**

---

# 🛠️ 13. Understand an Alembic Revision File

A migration may look like this:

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
            primary_key=True
        ),

        sa.Column(
            "student_name",
            sa.Text(),
            nullable=False
        ),

        sa.Column(
            "email",
            sa.Text(),
            nullable=False,
            unique=True
        )
    )


def downgrade():

    op.drop_table("students")
```

### Understand the important fields

| Field | Meaning |
|---|---|
| `revision` | Unique revision identifier |
| `down_revision` | Parent revision |
| `branch_labels` | Optional branch metadata |
| `depends_on` | Optional revision dependency |
| `upgrade()` | Applies the change |
| `downgrade()` | Attempts to reverse the change |

The `down_revision` value creates a migration dependency relationship.

A project with multiple migration branches may have more than one current head.

---

# 🚀 14. Apply a Migration

To apply all available migrations:

```bash
alembic upgrade head
```

This moves the database to the latest revision in the current migration graph.

To inspect current revision:

```bash
alembic current
```

To inspect migration history:

```bash
alembic history
```

To show the migration heads:

```bash
alembic heads
```

To inspect the SQL that would be generated for an upgrade:

```bash
alembic upgrade head --sql
```

This produces offline SQL output.

It does not execute the migration against the database.

### Visualisation

```text
       MIGRATION FILES
              |
              v
        ALEMBIC ENGINE
              |
              v
       CHECK CURRENT VERSION
              |
              v
       FIND PENDING REVISIONS
              |
              v
       EXECUTE MIGRATIONS
              |
              v
       UPDATE VERSION STATE
              |
              v
       DATABASE UPDATED
```

Alembic normally uses a table named `alembic_version` to record revision state.

---

# 🔄 15. Upgrade and Downgrade with Alembic

Upgrade:

```bash
alembic upgrade head
```

Downgrade one revision:

```bash
alembic downgrade -1
```

Upgrade to a particular revision:

```bash
alembic upgrade a1b2c3d4
```

Downgrade to a particular revision:

```bash
alembic downgrade base
```

### Understand the danger

Running:

```bash
alembic downgrade base
```

may reverse every migration in the chain.

This can drop tables and remove data depending on the downgrade scripts.

Never use downgrade commands casually against production.

### Better practice

Before applying destructive migrations:

- Review the migration.
- Verify backups.
- Test on a disposable environment.
- Understand the data-loss consequences.
- Prepare an operational recovery plan.

---

# 🧠 16. Database Migrations vs Application Code Versions

This is where real production engineering becomes interesting.

Suppose DHritii has:

- Application Version 1.
- Application Version 2.
- Database Schema Version 1.
- Database Schema Version 2.

The application and database versions must remain compatible during deployment.

Imagine we add a column:

```sql
ALTER TABLE students
ADD COLUMN display_name TEXT;
```

Application Version 2 expects this column.

But what if Version 1 is still running?

If Version 1 ignores the new column, it may continue working.

If the migration instead renames a column that Version 1 still uses, Version 1 may fail immediately.

### Visualisation

```text
        APPLICATION V1
               |
               |
               v
         DATABASE V1


        APPLICATION V2
               |
               |
               v
         DATABASE V2
```

During deployment, both application versions may temporarily run together.

Therefore, we need backward-compatible migrations.

---

# 🏗️ 17. Expand-and-Contract Migration Strategy

This is one of the most important concepts in production database engineering.

The **expand-and-contract pattern** changes database schemas in multiple safe steps.

Let's understand it through a real example.

### Initial state

The original table:

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    full_name TEXT NOT NULL
);
```

The application uses:

```text
full_name
```

Now the product team wants to split the field into:

- `first_name`
- `last_name`

Should we immediately rename or drop `full_name`?

No.

Old application versions may still depend on it.

## Phase 1 — Expand

Add the new columns without removing the old column.

```sql
ALTER TABLE students
ADD COLUMN first_name TEXT;

ALTER TABLE students
ADD COLUMN last_name TEXT;
```

Now the database supports both old and new representations.

## Phase 2 — Deploy compatible application code

The application can:

- Read the old field.
- Write the old field.
- Write the new fields.
- Gradually migrate to the new representation.

The exact compatibility logic depends on the business rules.

## Phase 3 — Backfill

Copy existing information into the new columns.

A simplistic example:

```sql
UPDATE students
SET
    first_name = split_part(full_name, ' ', 1),
    last_name = NULLIF(
        substring(
            full_name
            FROM position(' ' IN full_name) + 1
        ),
        ''
    )
WHERE first_name IS NULL;
```

This is only a demonstration.

Real names cannot reliably be split using spaces alone because naming conventions differ.

Use an appropriate data transformation rule for the actual domain.

## Phase 4 — Switch application reads

The new application version begins reading from:

- `first_name`
- `last_name`

Old application instances must no longer depend on the old representation before removal.

## Phase 5 — Contract

After verifying compatibility and data migration, remove the obsolete column.

```sql
ALTER TABLE students
DROP COLUMN full_name;
```

### Visualisation — Expand and Contract

```text
       ORIGINAL SCHEMA
       ┌──────────────┐
       │ full_name    │
       └──────┬───────┘
              |
              v
          EXPAND
              |
              v
       ┌────────────────────┐
       │ full_name          │
       │ first_name         │
       │ last_name          │
       └─────────┬──────────┘
                 |
                 v
             BACKFILL
                 |
                 v
          SWITCH APPLICATION
                 |
                 v
             VERIFY
                 |
                 v
             CONTRACT
                 |
                 v
       ┌────────────────────┐
       │ first_name         │
       │ last_name          │
       └────────────────────┘
```

### Why is this useful?

- Old and new application versions can coexist temporarily.
- Deployment can happen gradually.
- Data transformation can be verified.
- Destructive changes happen only after compatibility is established.

### Important lesson

Expand-and-contract is not just a migration technique.

It is a deployment-compatibility strategy.

---

# ⚡ 18. Data Backfills — Updating Existing Records

Imagine we add a new column:

```sql
ALTER TABLE students
ADD COLUMN account_status TEXT;
```

Existing records have NULL in this column.

But our new application expects every student to have a status.

We need to populate existing rows.

This process is called a **data backfill**.

### Technical definition

A data backfill is the process of populating or transforming existing database records to satisfy a new data model or application requirement.

## 18.1 Small-table backfill

For a small table:

```sql
UPDATE students
SET account_status = 'active'
WHERE account_status IS NULL;
```

Then add a default:

```sql
ALTER TABLE students
ALTER COLUMN account_status
SET DEFAULT 'active';
```

Then enforce non-null:

```sql
ALTER TABLE students
ALTER COLUMN account_status
SET NOT NULL;
```

### Important order

The migration order matters.

You must ensure that existing and future rows satisfy the new requirement before enforcing `NOT NULL`.

## 18.2 Large-table backfill

Imagine 50 million records.

One giant update might:

- Generate large amounts of WAL.
- Create many dead tuples.
- Increase replication lag.
- Hold locks for longer.
- Increase transaction duration.
- Create substantial I/O pressure.

A safer approach may process records in batches.

Conceptual example:

```sql
WITH batch AS (
    SELECT student_id
    FROM students
    WHERE account_status IS NULL
    ORDER BY student_id
    LIMIT 1000
    FOR UPDATE SKIP LOCKED
)
UPDATE students AS s
SET account_status = 'active'
FROM batch
WHERE s.student_id = batch.student_id;
```

Run the operation repeatedly until no eligible rows remain.

### Important engineering details

A production backfill should consider:

- Batch size.
- Transaction boundaries.
- Progress tracking.
- Retry behaviour.
- Concurrent writes.
- Replication lag.
- Vacuum pressure.
- Monitoring.
- Completion verification.

`SKIP LOCKED` can help avoid waiting on rows locked by other transactions, but it is not a complete backfill orchestration system.

---

# 🔐 19. Migration Locking and Production Safety

Database migrations can acquire locks.

For example:

```sql
ALTER TABLE students
ADD COLUMN department TEXT;
```

The lock requirements depend on the exact operation and PostgreSQL version.

Some DDL operations require strong locks.

A strong lock can block concurrent application queries.

### What can go wrong?

Imagine a busy application has many transactions accessing the same table.

A migration requests a strong lock.

The migration waits.

Other queued operations may also become delayed.

This can create a traffic jam.

### Visualisation

```text
       APPLICATION QUERY A
                |
                v
           TABLE LOCK
                ^
                |
          MIGRATION JOB
                |
                v
          WAITING / BLOCKED
                |
                v
        OTHER QUERIES QUEUE
```

### Useful safety settings

A migration can use a bounded lock timeout:

```sql
SET lock_timeout = '5s';
```

It can also use a statement timeout:

```sql
SET statement_timeout = '60s';
```

These settings should be selected according to operational requirements.

A timeout can cause a migration to fail rather than wait indefinitely.

That is often preferable to creating a prolonged production outage.

### Important distinction

- `lock_timeout` limits time spent waiting to acquire a lock.
- `statement_timeout` limits total statement execution time.

---

# 🧱 20. Index Migrations and CREATE INDEX CONCURRENTLY

Indexes can be expensive to create on large production tables.

A normal index creation can block writes while it runs.

PostgreSQL supports:

```sql
CREATE INDEX CONCURRENTLY idx_students_email
ON students(email);
```

This allows ordinary INSERT, UPDATE and DELETE operations to continue during most of the index build.

### Important restrictions

`CREATE INDEX CONCURRENTLY`:

- Cannot run inside a transaction block.
- Takes longer than ordinary index creation in many situations.
- Performs additional work and scans.
- Can leave an invalid index if creation fails.
- Needs monitoring and failure handling.

Inspect index validity:

```sql
SELECT
    indexrelid::regclass AS index_name,
    indisvalid,
    indisready
FROM pg_index
WHERE indexrelid = 'idx_students_email'::regclass;
```

If an index build fails, inspect the resulting index state before attempting cleanup or recreation.

### Migration-tool implication

A migration containing `CREATE INDEX CONCURRENTLY` may need to run outside the normal migration transaction.

In Alembic, this requires deliberate handling of the migration transaction context.

Do not simply place every operation into one transactional migration and expect PostgreSQL to accept it.

---

# 🧠 21. Migration Branches and Multiple Developers

Imagine two developers create migrations independently.

Developer A:

```text
A → Add department
```

Developer B:

```text
B → Add account status
```

Both start from the same previous migration.

Now the migration history branches.

### Visualisation

```text
             BASE
               |
          ┌────┴────┐
          |         |
          v         v
      MIGRATION A MIGRATION B
          |         |
          └────┬────┘
               |
               v
          MERGE REVISION
```

Alembic supports migration branching and merge revisions.

A merge revision can connect multiple heads.

Inspect:

```bash
alembic heads
```

If there are multiple heads, determine whether they are intentional.

To merge revisions:

```bash
alembic merge -m "merge migration heads" HEAD_A HEAD_B
```

Use the actual revision identifiers returned by Alembic.

### Important lesson

Do not assume migration history is always a simple linear list.

Collaborative development can create a revision graph.

---

# 🧪 22. Testing Database Migrations

A migration that works on your laptop may fail in production.

Why?

Because production may contain:

- More records.
- Different data values.
- Older schema versions.
- Existing NULL values.
- Unexpected duplicates.
- Active concurrent transactions.
- Different PostgreSQL settings.

Migration testing is therefore essential.

### Migration test pipeline

```text
        CLEAN DATABASE
               |
               v
        APPLY ALL MIGRATIONS
               |
               v
        VERIFY FINAL SCHEMA
               |
               v
        INSERT TEST DATA
               |
               v
        TEST APPLICATION
               |
               v
        TEST UPGRADE PATH
               |
               v
        TEST DOWNGRADE
          IF SUPPORTED
               |
               v
        RECORD RESULTS
```

### Important test categories

| Test | Purpose |
|---|---|
| Fresh-install test | Can an empty database reach the latest schema? |
| Upgrade test | Can an existing database reach the latest version? |
| Data-preservation test | Does existing data remain correct? |
| Constraint test | Do new integrity rules work? |
| Application compatibility test | Can application versions work during transition? |
| Performance test | Does the migration behave acceptably at realistic scale? |
| Recovery test | Can operators recover from failure? |

### Professional recommendation

Use realistic test data.

A migration that takes 100 milliseconds on 10 rows may take hours on 100 million rows.

---

# 🛠️ 23. Migration Failure and Recovery

Imagine a migration performs three operations:

1. Add a column.
2. Backfill records.
3. Add a constraint.

The third operation fails.

What happens?

The result depends on transaction boundaries and migration implementation.

If all operations ran in one transaction and the transaction rolled back, transactional changes are undone.

If the migration used non-transactional operations or committed separate batches, earlier work may remain.

### Recovery workflow

```text
        MIGRATION FAILURE
                |
                v
         STOP DEPLOYMENT
                |
                v
         INSPECT DB STATE
                |
                v
        CHECK MIGRATION LOGS
                |
                v
        IDENTIFY COMPLETED WORK
                |
                v
        VERIFY DATA INTEGRITY
                |
                v
        CHOOSE SAFE RECOVERY
                |
         ┌──────┴──────┐
         |             |
         v             v
       RETRY         REPAIR
         |             |
         └──────┬──────┘
                |
                v
         VERIFY FINAL STATE
```

### Never do this blindly

Do not manually edit migration-version tables just to make the migration tool believe everything succeeded.

First determine the actual database state.

The migration history and real schema must agree.

---

# 🔍 24. Inspect Migration and Schema State

PostgreSQL provides catalogue views that help inspect schema objects.

### Inspect tables

```sql
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
```

### Inspect columns

```sql
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'students'
ORDER BY ordinal_position;
```

### Inspect constraints

```sql
SELECT
    conname,
    contype,
    convalidated
FROM pg_constraint
WHERE conrelid = 'students'::regclass;
```

### Inspect indexes

```sql
SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'students';
```

### Inspect Alembic revision

```sql
SELECT *
FROM alembic_version;
```

The exact version-table structure depends on the migration framework and configuration.

---

# 🏭 25. Industry Case Study — DHritii Profile Evolution

Let's implement a realistic scenario.

### Initial schema

```sql
CREATE TABLE dhritii_students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);
```

The application currently uses `full_name`.

The product team now wants:

- `first_name`
- `last_name`
- `display_name`

We need to evolve the schema safely.

## Step 1 — Expand

```sql
ALTER TABLE dhritii_students
ADD COLUMN first_name TEXT;

ALTER TABLE dhritii_students
ADD COLUMN last_name TEXT;

ALTER TABLE dhritii_students
ADD COLUMN display_name TEXT;
```

## Step 2 — Deploy compatible application logic

New application versions can write both the old and new fields during transition.

Old versions continue using `full_name`.

## Step 3 — Backfill existing records

For this simplified demonstration:

```sql
UPDATE dhritii_students
SET
    first_name = full_name,
    display_name = full_name
WHERE first_name IS NULL;
```

This preserves the original full name in the first-name field for demonstration purposes.

A real application would use a validated name-parsing or user-confirmation strategy.

## Step 4 — Verify

```sql
SELECT
    COUNT(*) AS incomplete_records
FROM dhritii_students
WHERE first_name IS NULL
   OR display_name IS NULL;
```

## Step 5 — Switch application reads

The application now reads from the new fields.

## Step 6 — Contract

Only after confirming no supported application version uses `full_name`:

```sql
ALTER TABLE dhritii_students
DROP COLUMN full_name;
```

### Engineering lesson

A database migration is not merely an SQL command.

It is a coordinated change involving:

- Database schema.
- Existing data.
- Application versions.
- Deployment sequence.
- Operational verification.

---

# 🧠 26. Migration Engineering Best Practices

Use these principles in real projects.

### 1. Keep migrations small

Small migrations are easier to review and debug.

### 2. Review autogenerated migrations

Autogeneration can miss important semantic differences.

### 3. Test against realistic data

Production-scale behaviour can differ significantly from development.

### 4. Prefer backward-compatible changes

Avoid breaking old application versions during rolling deployments.

### 5. Separate schema changes from large backfills

Large data transformations may need their own controlled job.

### 6. Monitor locks and query latency

A migration can affect live application traffic.

### 7. Use explicit constraints

Do not depend only on application-side validation for database integrity.

### 8. Verify before contract operations

Do not remove old columns until all consumers have migrated.

### 9. Back up important data

Backups are part of recovery planning, not an optional afterthought.

### 10. Maintain migration history in Git

Migration files should be reviewed and version-controlled.

---

# ⚠️ 27. Common Migration Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| Editing old applied migrations | Different environments develop inconsistent histories | Create a new migration |
| Blindly trusting autogeneration | Accidental data loss | Review migration scripts |
| Renaming columns immediately | Old application versions fail | Expand-and-contract |
| Adding NOT NULL before backfill | Existing rows violate constraint | Backfill first |
| One huge production update | Excessive WAL, locks and vacuum pressure | Batch large backfills |
| Ignoring migration locks | Application requests become blocked | Review lock behaviour and timeouts |
| Assuming every DDL operation is transactional | Unexpected partial state | Check command restrictions |
| Running downgrade blindly | Data loss | Test and review downgrade behaviour |
| Using CREATE INDEX CONCURRENTLY inside a transaction | Migration failure | Use a non-transactional migration strategy |
| Ignoring multiple migration heads | Inconsistent revision graph | Review and merge branches |
| Skipping migration tests | Production deployment failures | Test clean and upgrade paths |
| Dropping old columns too early | Application outage | Verify all consumers have migrated |

---

# 📝 28. AKTU Examination Preparation

## Important theory questions

**Q1. Define database migration.**

A database migration is a version-controlled change that transforms the schema or data of a database from one state to another.

**Q2. What is schema evolution?**

Schema evolution is the controlled modification of a database structure over time.

**Q3. What is schema drift?**

Schema drift occurs when different database environments develop inconsistent structures.

**Q4. What is Alembic?**

Alembic is a database migration tool commonly used with SQLAlchemy in Python applications.

**Q5. What is an upgrade migration?**

An upgrade migration moves the database towards a newer schema version.

**Q6. What is a downgrade migration?**

A downgrade migration attempts to reverse a previous migration.

**Q7. What is a data backfill?**

A data backfill populates or transforms existing records to satisfy a new data model or requirement.

**Q8. Explain expand-and-contract migration.**

It is a staged schema evolution strategy in which new structures are introduced first, applications are migrated, and obsolete structures are removed only after compatibility is established.

**Q9. What is backward compatibility?**

Backward compatibility means newer system components continue to support older interfaces or data structures within defined compatibility requirements.

**Q10. Why should migrations be tested?**

To detect schema errors, data-loss risks, compatibility issues, locking problems and deployment failures before production execution.

**Q11. What is migration autogeneration?**

It is the process of generating candidate migration operations by comparing application metadata with the current database schema.

**Q12. Why is migration autogeneration not fully reliable?**

Because some semantic changes, such as renames and complex database objects, may not be detected or interpreted correctly.

---

# 🧠 29. GATE-Style Conceptual Questions

**Q1.** What is the main purpose of a migration system?

Answer: Controlled, reproducible database evolution.

**Q2.** Which tool is commonly used for Python SQLAlchemy migrations?

Answer: Alembic.

**Q3.** What is the purpose of `alembic_version`?

Answer: It records the current migration revision state.

**Q4.** Does a downgrade always restore deleted data?

Answer: No.

**Q5.** Which PostgreSQL command cannot run inside a transaction block?

Answer: `CREATE DATABASE`.

**Q6.** Can `CREATE INDEX CONCURRENTLY` run inside a transaction block?

Answer: No.

**Q7.** What does expand-and-contract protect against?

Answer: Breaking application versions during schema transitions.

**Q8.** What is a backfill?

Answer: A controlled transformation or population of existing records.

**Q9.** What does `lock_timeout` control?

Answer: Maximum time spent waiting to acquire a lock.

**Q10.** What does `statement_timeout` control?

Answer: Maximum statement execution time.

**Q11.** Why should old migration files not be edited after deployment?

Answer: Because environments may already have applied the original version, causing migration-history inconsistency.

**Q12.** What is schema drift?

Answer: Uncontrolled differences between database schema environments.

---

# 🧪 30. Knowledge Check

### Question 1

What is a database migration?

A. Database backup  
B. Version-controlled database change  
C. SQL injection  
D. Query optimisation

### Question 2

Which tool is commonly used for SQLAlchemy migrations?

A. Alembic  
B. pg_trgm  
C. Redis  
D. GIN

### Question 3

Which Alembic command applies all migrations to the latest revision?

A. `alembic current`  
B. `alembic heads`  
C. `alembic upgrade head`  
D. `alembic history`

### Question 4

What is schema drift?

A. Database encryption  
B. Differences between database schema environments  
C. Query execution  
D. Transaction rollback

### Question 5

What is a data backfill?

A. Removing all records  
B. Populating or transforming existing records  
C. Creating a database role  
D. Deleting indexes

### Question 6

What is expand-and-contract?

A. A backup format  
B. A staged schema-evolution strategy  
C. A query operator  
D. A database driver

### Question 7

Which PostgreSQL command cannot run inside a transaction block?

A. `ALTER TABLE`  
B. `CREATE DATABASE`  
C. `UPDATE`  
D. `INSERT`

### Question 8

Can `CREATE INDEX CONCURRENTLY` run inside a transaction block?

A. Yes  
B. No

### Question 9

What does `lock_timeout` control?

A. Database size  
B. Time spent waiting for a lock  
C. Query result size  
D. Number of indexes

### Question 10

Does a successful downgrade necessarily restore deleted data?

A. Yes  
B. No

**Answer key:** 1-B, 2-A, 3-C, 4-B, 5-B, 6-B, 7-B, 8-B, 9-B, 10-B.

---

# 🏆 31. Independent Engineering Challenges

## Beginner Challenges

1. Create a SQL migration.
2. Add a table.
3. Add a column.
4. Create an index.
5. Write an upgrade operation.
6. Write a downgrade operation.
7. Inspect schema changes.
8. Create a migration history.
9. Initialise Alembic.
10. Apply your first Alembic migration.

## Intermediate Challenges

11. Connect Alembic to PostgreSQL.
12. Create a SQLAlchemy model.
13. Generate a migration automatically.
14. Review the generated migration.
15. Add a unique constraint.
16. Backfill an existing column.
17. Test a downgrade.
18. Inspect migration history.
19. Create multiple migration branches.
20. Merge migration heads.

## Advanced Challenges

21. Implement an expand-and-contract migration.
22. Design a large-table backfill.
23. Investigate lock behaviour.
24. Build a concurrent index migration.
25. Simulate migration failure.
26. Design migration recovery procedures.
27. Test application compatibility across schema versions.
28. Measure migration execution time.
29. Write a production migration checklist.
30. Build a migration CI pipeline.

## Professional Challenge — DHritii Database Evolution System

Build a version-controlled migration system for DHritii.

### Required features

- Alembic integration.
- SQLAlchemy metadata.
- Versioned migrations.
- Migration history.
- Upgrade support.
- Downgrade support where safe.
- Schema inspection.
- Data backfills.
- Expand-and-contract example.
- Migration testing.
- Failure-handling documentation.
- Locking analysis.
- Production deployment checklist.

### Required evidence

- Migration configuration.
- Migration directory.
- SQLAlchemy models.
- Initial migration.
- Multiple subsequent migrations.
- Upgrade test results.
- Data-preservation tests.
- Downgrade tests where supported.
- Migration graph.
- Architecture documentation.
- Production migration runbook.

---

# 📋 32. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Migration fundamentals | Explain database migrations |
| Schema evolution | Design controlled schema changes |
| Version control | Maintain migration history |
| SQL migrations | Write and execute SQL migration files |
| Alembic | Initialise and configure Alembic |
| SQLAlchemy metadata | Define database models |
| Autogeneration | Generate and review migrations |
| Upgrade | Apply revisions |
| Downgrade | Reverse supported changes safely |
| Backfills | Transform existing data |
| Expand-and-contract | Design backward-compatible migrations |
| Locking | Analyse migration lock behaviour |
| Index migrations | Understand concurrent index creation |
| Failure recovery | Diagnose and recover from migration failures |
| Testing | Test clean and upgrade paths |
| Production readiness | Prepare an operational migration plan |

### L2 completion standard

You should be able to manage PostgreSQL schema changes through version-controlled migrations, preserve existing data, coordinate application compatibility and safely deploy database changes.

---

# 🔗 33. Knowledge Bridge — Module 30

Congratulations! 🎉

You can now evolve a database without treating every schema change like a dangerous surprise. 😎

But there is another essential part of database engineering.

A database may contain:

- Student information.
- Email addresses.
- Account credentials.
- Payment records.
- Private learning history.
- Application secrets.
- Administrative information.

How do we ensure that every application user can access only the data they are authorised to access?

How do we isolate different tenants?

How do we enforce access restrictions even when application code makes a mistake?

This leads us to the next topic.

## 🚀 Next Module 30 — PostgreSQL Row-Level Security and Advanced Application Security

We will explore:

- Database security architecture.
- Row-Level Security (RLS).
- CREATE POLICY.
- ENABLE ROW LEVEL SECURITY.
- FORCE ROW LEVEL SECURITY.
- USING and WITH CHECK.
- Tenant isolation.
- Application identity propagation.
- Secure session variables.
- Connection-pool security implications.
- Security-definer functions.
- SQL privilege boundaries.
- Audit and security testing.
- Practical DHritii multi-tenant database security.

---

# ❤️ Final Engineering Reminder

Database migration engineering is about controlling change. 🏗️

Remember these principles:

1. **Schema evolution is a continuous process.** 🔄
2. **Migrations make database changes reproducible.** 📦
3. **Migration history should be version-controlled.** 🗂️
4. **Autogenerated migrations require human review.** 🧠
5. **Upgrade and downgrade operations have different risks.** ⚠️
6. **Schema reversibility does not guarantee data reversibility.** 💾
7. **Large backfills need careful operational planning.** ⚡
8. **Migration locks can affect production traffic.** 🔐
9. **Expand-and-contract protects application compatibility.** 🏗️
10. **Migration tests should use realistic data and deployment conditions.** 🧪

The real milestone is not being able to execute `ALTER TABLE`. 😄

It is being able to change a live database while protecting its data, its users and the applications depending on it. ❤️
