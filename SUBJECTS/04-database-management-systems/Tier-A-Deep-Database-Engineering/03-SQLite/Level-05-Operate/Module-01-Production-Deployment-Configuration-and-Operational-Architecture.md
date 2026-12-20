# SQLite L5 — Operate ⚙️
## Module 01 — Production Deployment, Configuration and Operational Architecture 🏗️

**Suggested filename:** `01-production-deployment-configuration-and-operational-architecture.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L5 — Operate ⚙️  
**Technology:** SQLite 🗄️  
**Prerequisites:** SQLite L1–L4 and SQLite L5 README 📚

---

# 1. Welcome to Production Engineering! 🥹

Imagine you have developed a student-management application. 🎓

Your application can:

- Register students. 👨‍🎓
- Store examination results. 📝
- Manage courses. 📚
- Track attendance. 📊
- Save learning progress. 🧠

Everything works perfectly on your laptop.

You run:

```bash
python app.py
```

And your application starts.

You think:

> Bhai, application ready hai! Production mein bhej do! 😎

But wait! 😂

What happens if:

- The database directory does not exist?
- The application does not have permission to write?
- Two operations try to write simultaneously?
- The disk becomes full?
- A migration has not been applied?
- The database uses an incorrect configuration?
- The application crashes while a transaction is active?
- A deployment accidentally creates a new empty database?

Suddenly, the application is not so production-ready. 😭

**Production deployment is the process of preparing, configuring, releasing and verifying an application and its database so that they can operate reliably in their intended environment.** 🧠

## Our Learning Mission 🎯

By the end of this module, you should be able to:

1. Understand production deployment architecture.
2. Distinguish development, testing and production environments.
3. Design safe SQLite database locations.
4. Configure SQLite connections.
5. Understand important PRAGMA settings.
6. Manage database files and directories.
7. Understand WAL production behaviour.
8. Manage connection lifecycle.
9. Integrate SQLite into application deployment.
10. Perform deployment verification.
11. Handle deployment failures.
12. Build a production deployment manager.

---

# 2. Development vs Testing vs Production 🏗️

Before understanding deployment, let's understand environments.

An environment is the collection of software, configuration, infrastructure and resources in which an application runs.

Imagine a restaurant. 🍕

- Kitchen testing: You experiment with recipes.
- Trial service: You invite a few people to test the food.
- Actual restaurant: Real customers arrive.

Software environments work similarly.

## 2.1 Development Environment

This is where developers write and modify code.

Typical characteristics:

- Debugging enabled.
- Experimental configuration.
- Temporary test data.
- Frequent code changes.
- Local database files.

Example:

```text
my-application/
│
├── app.py
├── database.py
├── development.db
└── tests/
```

## 2.2 Testing Environment

This environment verifies application behaviour before production release.

It may contain:

- Automated tests.
- Integration tests.
- Migration tests.
- Performance tests.
- Recovery tests.
- Security tests.

Testing should use isolated databases so experiments do not damage important information.

## 2.3 Production Environment

This environment serves real users and stores important data.

It requires:

- Controlled configuration.
- Secure file permissions.
- Reliable database access.
- Backup procedures.
- Monitoring.
- Migration management.
- Error handling.
- Recovery planning.

## 2.4 Visual Comparison

```text
           DEVELOPMENT
                |
          Build features
                |
                v
             TESTING
                |
       Verify correctness
                |
                v
           PRODUCTION
                |
         Serve real users
                |
                v
         MONITOR & MAINTAIN
```

## 2.5 Environment Comparison

| Property | Development | Testing | Production |
|---|---|---|---|
| Main purpose | Build | Verify | Operate |
| Data | Temporary | Controlled | Important |
| Debugging | Detailed | Controlled | Restricted |
| Configuration | Flexible | Reproducible | Reviewed |
| Permissions | Developer access | Test isolation | Least privilege |
| Backups | Usually optional | Test-specific | Essential |
| Monitoring | Developer tools | Test reports | Operational monitoring |

### Engineering Rule 🧠

Never assume that a configuration which works locally will automatically work in production.

Different environments may have different filesystems, permissions, storage devices and runtime settings.

---

# 3. Understanding SQLite Production Architecture 🧩

SQLite is an embedded relational database engine.

Unlike a conventional PostgreSQL or MySQL deployment, SQLite does not normally require a separate database-server process.

The application uses the SQLite library to access the database.

## 3.1 Architecture Diagram

```text
                 USER
                  |
                  v
            APPLICATION
                  |
                  v
          DATABASE CONNECTION
                  |
                  v
            SQLITE LIBRARY
                  |
          +-------+-------+
          |               |
          v               v
       SQL ENGINE       PAGER
          |               |
          v               v
        B-TREE          CACHE
          |               |
          +-------+-------+
                  |
                  v
             FILE SYSTEM
                  |
                  v
            DATABASE FILE
```

The exact internal execution path contains additional components, but this diagram captures the major operational relationship.

## 3.2 What Makes SQLite Different?

Consider two architectures.

### Traditional Client-Server Database

```text
APPLICATION
     |
     | Network connection
     v
DATABASE SERVER
     |
     v
DATABASE STORAGE
```

### Embedded SQLite

```text
APPLICATION PROCESS
        |
        v
   SQLITE LIBRARY
        |
        v
   DATABASE FILE
```

SQLite is commonly used for:

- Desktop applications.
- Mobile applications.
- Embedded devices.
- Local-first applications.
- Offline storage.
- Application-local state.

However, an application can expose a network API around SQLite if required.

The embedded nature of SQLite does not mean network-accessible applications are impossible.

It means the database engine itself is not ordinarily deployed as a separate network database server.

---

# 4. Choosing a Production Database Location 📁

This is one of the most important deployment decisions.

Suppose your application stores its database here:

```text
project/
└── database.db
```

It works.

But then you deploy a new application version.

Your deployment process replaces the project directory.

What happens to the database?

It may accidentally be overwritten or deleted. 😭

This is why production data should generally be stored separately from replaceable application code.

## 4.1 Application Code vs Application Data

```text
APPLICATION DIRECTORY
       |
       +-- Source code
       +-- Configuration
       +-- Dependencies
       +-- Static assets


DATA DIRECTORY
       |
       +-- SQLite database
       +-- WAL files
       +-- Application data
       +-- Other persistent state
```

The application directory may be replaced during deployment.

The data directory should have an independently managed lifecycle.

## 4.2 Example Linux Directory Layout

A conventional Linux deployment might use:

```text
/opt/learnsphere/
    application code


/var/lib/learnsphere/
    database/
        learnsphere.db


/var/log/learnsphere/
    application logs


/etc/learnsphere/
    configuration files
```

These are example paths, not mandatory SQLite locations.

Other operating systems have different directory conventions.

For example:

- Windows applications may use application data directories.
- Android applications use application-specific storage.
- Desktop applications often use user-specific application data directories.

## 4.3 Why Directory Permissions Matter

SQLite may need to create or modify several files.

For a WAL-mode database, related files can include:

```text
learnsphere.db
learnsphere.db-wal
learnsphere.db-shm
```

The application process needs appropriate access to the database and its containing directory.

Read-only access to the main database file alone may not be sufficient for a writable WAL database.

## 4.4 Production Directory Ownership

On Linux, inspect ownership:

```bash
ls -ld /var/lib/learnsphere
ls -l /var/lib/learnsphere/database
```

Example output might show:

```text
drwxr-x--- appuser appgroup database
```

The exact permissions should be chosen according to the deployment model.

Do not blindly copy permissions from another application.

## 4.5 Least Privilege

The application process should receive only the permissions it needs.

For example:

- It should not need unrestricted access to every system directory.
- It should not run as root without a compelling reason.
- Database files should not be readable by unrelated users.
- Backup files should receive appropriate protection.

---

# 5. Production Database Configuration ⚙️

Now let's discuss configuration.

A database configuration determines how the engine behaves under particular operating conditions.

SQLite provides PRAGMA statements for inspecting and changing many settings.

Some settings persist in the database file.

Others apply to the current connection.

Some depend on SQLite version or compile-time options.

## 5.1 Inspect the SQLite Version

```sql
SELECT sqlite_version();
```

Why is this important?

Because database features and behaviour can change between SQLite releases.

Before using a feature, verify that the deployed SQLite library supports it.

Remember that the Python version and SQLite library version are separate pieces of information.

Inspect Python's linked SQLite version:

```python
import sqlite3

print(sqlite3.sqlite_version)
print(sqlite3.version)
```

The second attribute is deprecated in newer Python releases, so use the linked SQLite version as the important compatibility reference.

## 5.2 Inspect Database Settings

```sql
PRAGMA journal_mode;
PRAGMA synchronous;
PRAGMA foreign_keys;
PRAGMA busy_timeout;
PRAGMA page_size;
PRAGMA cache_size;
```

These help us understand the database's current configuration.

## 5.3 Why Configuration Must Be Explicit

Imagine a developer expects foreign keys to be enforced.

But the connection has not enabled them.

The application may accept invalid relationships.

That is a configuration failure, not necessarily a schema-design failure.

Always verify important settings.

---

# 6. Important PRAGMA Settings — Production Understanding 🔬

Let's examine important settings individually.

## 6.1 `journal_mode`

Controls the database journaling mode.

Common modes include:

- DELETE.
- TRUNCATE.
- PERSIST.
- MEMORY.
- WAL.
- OFF.

Inspect:

```sql
PRAGMA journal_mode;
```

Enable WAL:

```sql
PRAGMA journal_mode = WAL;
```

WAL can improve concurrency characteristics for workloads involving simultaneous readers and a writer.

But it does not allow multiple simultaneous writers to the same database file.

## 6.2 `synchronous`

Controls important synchronisation behaviour related to transaction durability.

Example:

```sql
PRAGMA synchronous = FULL;
```

Common settings include:

- OFF.
- NORMAL.
- FULL.
- EXTRA.

Their precise implications depend on journal mode.

Do not change this setting just to obtain a better benchmark result without evaluating durability requirements.

## 6.3 `foreign_keys`

Controls foreign-key enforcement for the current connection.

```sql
PRAGMA foreign_keys = ON;
```

This is especially important because SQLite foreign-key enforcement must be enabled for each connection.

Verify:

```sql
PRAGMA foreign_keys;
```

Expected result when enabled:

```text
1
```

## 6.4 `busy_timeout`

Controls how long SQLite waits when encountering certain database-lock conditions before returning a busy error.

```sql
PRAGMA busy_timeout = 5000;
```

This specifies 5,000 milliseconds.

A busy timeout does not guarantee that a write will eventually succeed.

It is not a replacement for good transaction design.

## 6.5 `cache_size`

Controls the suggested size of SQLite's page cache.

Example:

```sql
PRAGMA cache_size = -2000;
```

A negative value represents an approximate size in kibibytes.

Actual memory usage and behaviour depend on the connection and SQLite implementation.

Do not set extremely large values without considering the application's memory budget.

## 6.6 `temp_store`

Controls where temporary tables and indexes are stored when applicable.

```sql
PRAGMA temp_store = MEMORY;
```

Memory-backed temporary storage can reduce some disk activity but consumes RAM.

Choose settings according to workload and resource limits.

## 6.7 `auto_vacuum`

Controls automatic reclamation behaviour for database pages.

Modes include:

- NONE.
- FULL.
- INCREMENTAL.

Inspect:

```sql
PRAGMA auto_vacuum;
```

Changing the mode of an existing database may require additional operations such as VACUUM.

Understand the implications before changing it.

---

# 7. Connection Configuration — The Correct Way 🔌

Now we will configure SQLite using Python.

A production application should centralise important connection settings.

Otherwise, different modules may create connections with different behaviour.

Imagine:

```text
MODULE A:
foreign_keys = ON

MODULE B:
foreign_keys = OFF

MODULE C:
busy_timeout = 0
```

This creates inconsistent application behaviour.

A central connection factory helps avoid this problem.

## 7.1 Create a Connection Factory

```python
import sqlite3
from pathlib import Path


DATABASE_PATH = Path("/var/lib/learnsphere/database/learnsphere.db")


def create_connection():
    DATABASE_PATH.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    connection = sqlite3.connect(
        DATABASE_PATH,
        timeout=5.0
    )

    connection.execute("PRAGMA foreign_keys = ON")
    connection.execute("PRAGMA busy_timeout = 5000")

    return connection
```

This is a basic example.

A real deployment must also configure and verify:

- File ownership.
- Directory permissions.
- Journal mode.
- Durability settings.
- Database initialization.
- Application shutdown behaviour.

## 7.2 Why Use a Connection Factory?

It provides:

- Centralised configuration.
- Consistent connection behaviour.
- Easier testing.
- Easier maintenance.
- Reduced configuration mistakes.

## 7.3 Verify the Configuration

```python
connection = create_connection()

foreign_keys = connection.execute(
    "PRAGMA foreign_keys"
).fetchone()[0]

busy_timeout = connection.execute(
    "PRAGMA busy_timeout"
).fetchone()[0]

print("Foreign keys:", foreign_keys)
print("Busy timeout:", busy_timeout)

connection.close()
```

Never assume a configuration was applied successfully without verification.

---

# 8. Connection Lifecycle — Open, Use, Close 🔄

A database connection has a lifecycle.

```text
        CREATE CONNECTION
                |
                v
         CONFIGURE CONNECTION
                |
                v
          EXECUTE OPERATIONS
                |
                v
         COMPLETE TRANSACTION
                |
                v
          CLOSE CONNECTION
```

Why is this important?

An unnecessarily long-lived connection may:

- Hold resources.
- Keep transactions open.
- Delay WAL checkpoints through old read snapshots.
- Complicate shutdown.
- Increase operational uncertainty.

## 8.1 Python Context Manager

Example:

```python
import sqlite3

connection = sqlite3.connect("app.db")

try:
    connection.execute(
        "INSERT INTO logs(message) VALUES (?)",
        ("Application started",)
    )

    connection.commit()

except Exception:
    connection.rollback()
    raise

finally:
    connection.close()
```

## 8.2 Important Python Behaviour

A SQLite connection used as a context manager manages transaction commit or rollback.

It does not automatically close the connection.

This distinction is important.

For explicit closure, use a `finally` block or `contextlib.closing` when appropriate.

---

# 9. WAL Production Management 🔄

Let's revisit WAL from an operational perspective.

WAL stands for Write-Ahead Logging.

Instead of immediately rewriting the main database pages for every transaction, SQLite records changes in the WAL.

```text
APPLICATION
     |
     v
TRANSACTION
     |
     v
WRITE TO WAL
     |
     v
COMMIT
     |
     v
CHECKPOINT LATER
     |
     v
MAIN DATABASE UPDATED
```

## 9.1 Why WAL Matters Operationally

WAL introduces additional files and maintenance behaviour.

A WAL database commonly contains:

```text
learnsphere.db
learnsphere.db-wal
learnsphere.db-shm
```

The WAL contains committed changes that may not yet have been checkpointed into the main database.

The SHM file supports coordination between connections.

It is not the authoritative durable record of committed database content.

## 9.2 Checkpointing

Checkpointing transfers eligible WAL content into the main database.

SQLite provides several checkpoint modes:

- PASSIVE.
- FULL.
- RESTART.
- TRUNCATE.

Example:

```sql
PRAGMA wal_checkpoint(PASSIVE);
```

Example:

```sql
PRAGMA wal_checkpoint(TRUNCATE);
```

Do not execute aggressive checkpoints blindly during busy production periods.

## 9.3 Long-Running Readers

A long-running read transaction can hold an older WAL snapshot.

That may prevent checkpointing from advancing as far as expected.

Possible consequence:

```text
LONG READ TRANSACTION
          |
          v
OLD SNAPSHOT REMAINS ACTIVE
          |
          v
CHECKPOINT CANNOT FULLY ADVANCE
          |
          v
WAL MAY CONTINUE GROWING
```

This is why transaction duration matters operationally.

## 9.4 Monitor WAL Growth

A simple Python example:

```python
from pathlib import Path

database_path = Path("learnsphere.db")
wal_path = Path("learnsphere.db-wal")

if wal_path.exists():
    print("WAL size:", wal_path.stat().st_size)
else:
    print("No WAL file currently present")
```

This is a basic observation.

A production monitor should record historical values and correlate them with transaction activity and checkpoint results.

---

# 10. Production Deployment Strategy 🚀

Let's now understand the complete deployment workflow.

Suppose you are deploying LearnSphere version 1.2.

The application uses SQLite.

A safe deployment should not simply overwrite files and hope everything works.

## 10.1 Deployment Pipeline

```text
              NEW RELEASE
                   |
                   v
            VALIDATE PACKAGE
                   |
                   v
          VERIFY ENVIRONMENT
                   |
                   v
          VERIFY DATABASE PATH
                   |
                   v
          VERIFY CONFIGURATION
                   |
                   v
          CHECK BACKUP STATUS
                   |
                   v
           APPLY MIGRATIONS
                   |
                   v
          VERIFY DATABASE SCHEMA
                   |
                   v
           START APPLICATION
                   |
                   v
          RUN HEALTH CHECKS
                   |
                   v
          DEPLOYMENT COMPLETE
```

## 10.2 Deployment Checklist

Before release:

- Verify application package.
- Verify Python and SQLite versions.
- Verify environment variables.
- Verify database directory.
- Verify permissions.
- Verify database configuration.
- Verify migration compatibility.
- Verify backup status.
- Verify monitoring.

After release:

- Verify database opens.
- Verify required tables.
- Verify foreign-key enforcement.
- Verify essential queries.
- Verify application health.
- Inspect errors.
- Confirm backup automation.

---

# 11. Database Migrations During Deployment 🧬

A migration changes the database schema or data structure.

Example:

Version 1:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

Version 2 adds an email column:

```sql
ALTER TABLE students
ADD COLUMN email TEXT;
```

Now imagine the application is upgraded but the database migration is not applied.

The application may expect a column that does not exist.

This creates a deployment failure.

## 11.1 Migration Version Tracking

SQLite provides:

```sql
PRAGMA user_version;
```

This is an application-managed integer version field.

Example:

```sql
PRAGMA user_version = 2;
```

Your application can use it to identify the schema version.

SQLite does not automatically manage your complete migration history through this field.

The application must implement the migration process.

## 11.2 Safe Migration Workflow

```text
       READ CURRENT VERSION
                |
                v
        IDENTIFY REQUIRED STEP
                |
                v
        CHECK MIGRATION COMPATIBILITY
                |
                v
        EXECUTE MIGRATION
                |
                v
        VERIFY SCHEMA
                |
                v
        UPDATE VERSION
                |
                v
          START APPLICATION
```

Migrations should be:

- Version-controlled.
- Tested.
- Transaction-aware.
- Repeatable only where intentionally designed.
- Backed by a recovery strategy.

Do not mark a migration complete before its actual database changes have succeeded.

## 11.3 Migration Example

```python
import sqlite3


def migrate(connection):
    current_version = connection.execute(
        "PRAGMA user_version"
    ).fetchone()[0]

    if current_version < 1:
        connection.execute("""
            CREATE TABLE IF NOT EXISTS students (
                id INTEGER PRIMARY KEY,
                name TEXT NOT NULL
            )
        """)

        connection.execute(
            "PRAGMA user_version = 1"
        )

    if current_version < 2:
        connection.execute("""
            ALTER TABLE students
            ADD COLUMN email TEXT
        """)

        connection.execute(
            "PRAGMA user_version = 2"
        )
```

This is an introductory example, not a complete migration framework.

For a production migration runner, execute migrations within clearly defined transaction boundaries and update the version only after the corresponding migration succeeds.

Also ensure that migration steps are tested against the SQLite versions you deploy.

---

# 12. Database Deployment Failure Scenarios 🚨

Now let's act like production engineers.

## Scenario A — Database Directory Missing

Error:

```text
unable to open database file
```

Possible causes:

- Parent directory missing.
- Insufficient permissions.
- Incorrect path.
- Read-only filesystem.

Investigation:

```bash
ls -ld /var/lib/learnsphere
```

Verify:

- Path.
- Directory ownership.
- Permissions.
- Storage availability.

## Scenario B — Database Is Locked

Possible error:

```text
database is locked
```

Possible causes:

- Concurrent write transaction.
- Long-running transaction.
- Unreleased database connection.
- Application-level transaction contention.

Do not immediately increase busy timeout to an enormous value.

Investigate transaction duration and access patterns first.

## Scenario C — Disk Full

Possible error:

```text
database or disk is full
```

Possible causes:

- Insufficient storage.
- Large WAL.
- Temporary files.
- Excessive database growth.

Do not blindly delete WAL files.

First identify the source of storage consumption and follow a safe maintenance or recovery procedure.

## Scenario D — Migration Failure

Possible causes:

- Unexpected schema version.
- Incompatible migration.
- Incorrect transaction handling.
- Application version mismatch.

Recovery should use a tested migration and rollback strategy.

---

# 13. Application Integration — Production Architecture 🧱

Let's design a practical Python application.

```text
learnsphere/
│
├── app/
│   ├── main.py
│   │
│   ├── database/
│   │   ├── connection.py
│   │   ├── migrations.py
│   │   ├── health.py
│   │   └── repository.py
│   │
│   ├── services/
│   │   └── student_service.py
│   │
│   └── routes/
│       └── students.py
│
├── config/
│   └── settings.py
│
├── tests/
│
└── requirements.txt
```

This structure separates database responsibilities from application business logic.

## 13.1 Repository Layer

The repository layer manages database access.

Example:

```python
class StudentRepository:

    def __init__(self, connection):
        self.connection = connection

    def find_by_id(self, student_id):
        return self.connection.execute(
            """
            SELECT id, name
            FROM students
            WHERE id = ?
            """,
            (student_id,)
        ).fetchone()
```

## 13.2 Service Layer

The service layer contains application-level business logic.

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository

    def get_student(self, student_id):
        if student_id <= 0:
            raise ValueError("Invalid student ID")

        return self.repository.find_by_id(student_id)
```

This separation improves:

- Testability.
- Maintainability.
- Error handling.
- Database replacement flexibility.

## 13.3 FastAPI Integration

SQLite's standard Python driver is synchronous.

If used inside asynchronous FastAPI endpoints, synchronous database operations must be handled appropriately so they do not block the event loop.

Possible approaches include:

- Running synchronous operations in a thread pool.
- Using an appropriate asynchronous SQLite library.
- Using a dedicated database access layer.

Do not assume that declaring a route with `async def` makes synchronous database access asynchronous.

---

# 14. Production Readiness Verification Lab 🧪

Now build a deployment verification script.

Create:

`deployment_verifier.py`

```python
import sqlite3
from pathlib import Path


DATABASE_PATH = Path("learnsphere.db")


def verify_database():
    if not DATABASE_PATH.exists():
        raise RuntimeError("Database file does not exist")

    connection = sqlite3.connect(
        DATABASE_PATH,
        timeout=5
    )

    try:
        version = connection.execute(
            "SELECT sqlite_version()"
        ).fetchone()[0]

        foreign_keys = connection.execute(
            "PRAGMA foreign_keys"
        ).fetchone()[0]

        integrity = connection.execute(
            "PRAGMA quick_check"
        ).fetchone()[0]

        tables = connection.execute("""
            SELECT name
            FROM sqlite_schema
            WHERE type = 'table'
              AND name NOT LIKE 'sqlite_%'
            ORDER BY name
        """).fetchall()

        report = {
            "sqlite_version": version,
            "foreign_keys": foreign_keys,
            "integrity": integrity,
            "tables": [row[0] for row in tables],
        }

        print(report)

        if foreign_keys != 1:
            raise RuntimeError(
                "Foreign-key enforcement is disabled"
            )

        if integrity != "ok":
            raise RuntimeError(
                "Database integrity check failed"
            )

        if not tables:
            raise RuntimeError(
                "No application tables found"
            )

    finally:
        connection.close()


if __name__ == "__main__":
    verify_database()
```

This is an educational verification script.

A production verifier should additionally validate expected tables, schema versions, required indexes, permissions and application-specific invariants.

`quick_check` is a structural database check, not proof that all business data is correct.

---

# 15. Production Deployment Testing Matrix 📋

| Test | What it verifies |
|---|---|
| Database open test | Database is accessible |
| Directory permission test | Application can access its data directory |
| Foreign-key test | Connection enforces foreign keys |
| Schema test | Expected tables exist |
| Migration test | Database reaches expected version |
| Transaction test | Transaction operations work |
| WAL test | WAL mode behaves as expected |
| Backup test | Backup can be created |
| Restore test | Backup can be restored |
| Integrity test | Structural database integrity |
| Application test | Important workflows work |

A successful deployment should pass the tests relevant to its architecture and risk profile.

---

# 16. Production Deployment Runbook 🛠️

A runbook documents an operational procedure.

Create:

`runbooks/database-deployment.md`

```markdown
# Database Deployment Runbook

## 1. Pre-Deployment

- Verify application release.
- Verify SQLite library version.
- Verify database location.
- Verify directory permissions.
- Verify available disk space.
- Verify backup status.

## 2. Configuration

- Configure connection factory.
- Enable foreign-key enforcement.
- Configure busy timeout.
- Verify journal mode.
- Verify synchronous setting.

## 3. Migration

- Read current schema version.
- Identify required migration.
- Verify migration compatibility.
- Apply migration.
- Verify resulting schema.

## 4. Application Startup

- Start application.
- Verify database connection.
- Verify essential queries.
- Verify application health.

## 5. Post-Deployment

- Inspect logs.
- Inspect error rates.
- Inspect database size.
- Verify backup automation.
- Record deployment status.

## 6. Failure Handling

- Stop unsafe operations if necessary.
- Preserve database and journal files.
- Inspect logs.
- Follow the recovery runbook.
- Verify restored service.
```

The runbook should be adapted to the actual deployment platform.

---

# 17. DHritii Companion OS — Production Deployment Case Study 🧠

Let's connect this module to our long-term project.

DHritii Companion OS has local and cloud-oriented functionality.

Some information may need to remain available locally.

Examples:

- Learning progress.
- Local preferences.
- Offline notes.
- Cached learning content.
- Pending synchronisation operations.

SQLite can support such local data requirements.

## Proposed Local Architecture

```text
              DHRITII CLIENT
                    |
                    v
              LOCAL SERVICES
                    |
                    v
              DATABASE LAYER
                    |
                    v
                SQLITE
                    |
          +---------+---------+
          |                   |
          v                   v
      LOCAL DATA        SYNC OUTBOX
                              |
                              v
                       SYNC WORKER
                              |
                              v
                        CLOUD API
```

## Production Questions

1. Where should the local database live?
2. Which operating-system permissions protect it?
3. How are schema migrations applied?
4. What happens when the device runs out of storage?
5. How are backups created?
6. How are offline changes synchronised?
7. How are failed synchronisation attempts retried?
8. How is database corruption detected?
9. What happens during application upgrades?
10. How does the application recover after interruption?

These are real operational design questions.

---

# 18. Module 01 Practical Assignment 🏆

Build:

**SQLite Production Deployment Manager**

## Required Features

### Feature 1 — Environment Detection

Identify:

- Operating system.
- Python version.
- SQLite library version.
- Database location.

### Feature 2 — Database Initialisation

- Create database directory.
- Create database.
- Initialise schema.
- Configure connections.

### Feature 3 — Configuration Verification

Check:

- Foreign keys.
- Journal mode.
- Busy timeout.
- Synchronous setting.
- Database accessibility.

### Feature 4 — Migration Management

- Read schema version.
- Apply pending migrations.
- Verify schema.
- Record migration status.

### Feature 5 — Deployment Health Report

Produce:

```text
SQLITE DEPLOYMENT REPORT

Application:
Database:
SQLite version:

Database accessible:
YES / NO

Foreign keys:
ENABLED / DISABLED

Schema version:
EXPECTED / UNEXPECTED

Database integrity:
OK / FAILED

Directory access:
OK / FAILED

Migration status:
COMPLETE / PENDING

Deployment status:
READY / NOT READY
```

## Acceptance Criteria

- [ ] Database location is configurable.
- [ ] Application code and persistent data are separated.
- [ ] Connection factory is implemented.
- [ ] Important PRAGMAs are verified.
- [ ] Schema migrations are managed.
- [ ] Database permissions are inspected.
- [ ] Health verification works.
- [ ] Deployment failures are reported clearly.
- [ ] Tests cover successful and failed deployment scenarios.

---

# 19. AKTU Examination Preparation 🎓

## Short Questions

1. Define production deployment.
2. Differentiate development and production environments.
3. What is an embedded database?
4. What is a database connection factory?
5. What is a PRAGMA statement?
6. What is WAL mode?
7. What is a WAL checkpoint?
8. What is `busy_timeout`?
9. Why should foreign-key enforcement be enabled?
10. What is a database migration?
11. What is `PRAGMA user_version`?
12. What is least privilege?
13. Why should database files be stored separately from application code?
14. What is deployment verification?
15. Why is database configuration important?

## Long Questions

### Q1. Explain SQLite production deployment architecture.

Include:

- Embedded architecture.
- Database location.
- Application integration.
- Storage.
- Configuration.
- Verification.

### Q2. Explain important SQLite PRAGMA settings.

Include:

- journal_mode.
- synchronous.
- foreign_keys.
- busy_timeout.
- cache_size.
- temp_store.

### Q3. Explain SQLite WAL production management.

Include:

- WAL files.
- Checkpointing.
- Long-running readers.
- WAL growth.
- Operational monitoring.

### Q4. Explain database migration during production deployment.

Include:

- Schema versioning.
- Migration steps.
- Transaction boundaries.
- Verification.
- Failure handling.

### Q5. Explain production deployment verification.

Include:

- Database access.
- Permissions.
- Configuration.
- Schema.
- Integrity.
- Application health.

---

# 20. GATE-Oriented Concept Checks 🧠

### Question 1

Which architecture describes SQLite's ordinary deployment model?

A. Dedicated distributed database cluster  
B. Embedded database library  
C. Mandatory remote database server  
D. Message broker

**Answer: B.**

### Question 2

Which PRAGMA enables foreign-key enforcement for a SQLite connection?

A. `PRAGMA foreign_keys = ON`  
B. `PRAGMA synchronous = ON`  
C. `PRAGMA cache_size = ON`  
D. `PRAGMA page_size = ON`

**Answer: A.**

### Question 3

Which file commonly contains committed changes that have not yet been checkpointed into the main database in WAL mode?

A. `.shm`  
B. `.wal`  
C. `.log`  
D. `.tmp`

**Answer: B.**

### Question 4

What is the purpose of `PRAGMA user_version`?

A. Set the operating-system version.  
B. Track an application-managed database version integer.  
C. Change the SQLite library version.  
D. Enable automatic backup.

**Answer: B.**

### Question 5

Why should persistent database data generally be separated from replaceable application code?

A. To make SQL faster automatically.  
B. To prevent normal application replacement from accidentally removing important data.  
C. To disable transactions.  
D. To remove the need for backups.

**Answer: B.**

---

# 21. Knowledge Check — Production Engineer Mode 🧩

Try answering these without reading the module again.

1. What is production deployment?
2. Why is development configuration insufficient for production?
3. Differentiate embedded and client-server databases.
4. Why should database files have a dedicated storage location?
5. Explain file ownership and permissions.
6. What is least privilege?
7. What does `journal_mode` control?
8. What is the role of `synchronous`?
9. Why is foreign-key enforcement connection-specific in SQLite?
10. What does `busy_timeout` do?
11. Explain the difference between WAL and SHM.
12. What is checkpointing?
13. Why can long-running readers cause WAL growth?
14. What is a connection factory?
15. Why must connections be closed properly?
16. What is schema versioning?
17. Explain `PRAGMA user_version`.
18. Why should migrations be tested?
19. What is deployment verification?
20. How would you investigate `unable to open database file`?
21. How would you investigate `database is locked`?
22. Why should WAL files not be manually deleted?
23. What should a production health check verify?
24. How would you deploy SQLite in a local-first application?
25. How would you make an SQLite application production-ready?

---

# 22. Module 01 Mastery Checklist 🏅

You should independently be able to:

- [ ] Explain SQLite deployment architecture.
- [ ] Design environment separation.
- [ ] Select safe database locations.
- [ ] Configure file permissions.
- [ ] Inspect SQLite version.
- [ ] Create a connection factory.
- [ ] Configure foreign keys.
- [ ] Configure busy timeout.
- [ ] Understand synchronous settings.
- [ ] Manage WAL mode.
- [ ] Understand checkpointing.
- [ ] Manage connection lifecycle.
- [ ] Design schema migrations.
- [ ] Implement deployment verification.
- [ ] Investigate common deployment errors.
- [ ] Write an operational runbook.
- [ ] Build the production deployment manager.

---

# 23. Knowledge Bridge — Module 02 Is Next 🌉

We have now learned how to deploy and configure an SQLite-backed application.

But a deployed database introduces another responsibility.

**Who can access the database, and how do we protect its information?** 🔐

Imagine someone gains access to your application's database directory.

Even if your application has a login screen, that person may be able to inspect the database file directly if the operating-system permissions allow it.

This is why application authentication alone is not enough.

Our next module is:

## Module 02 — Security Hardening, Access Control and Data Protection 🔐

We will study:

- SQLite security boundaries.
- Application authentication.
- Application authorisation.
- Operating-system permissions.
- SQL injection protection.
- Encryption.
- Key management.
- Backup security.
- Sensitive-data protection.
- Security testing.

---

# FINAL MESSAGE ❤️

Bhai, production engineering ka first rule yaad rakhna. 🥹

**An application is not production-ready just because it starts successfully.** 😎

It is production-ready only when its deployment, configuration, data storage, migration and verification procedures are understood and tested. 🛡️

Aur haan, production mein `works on my laptop` koi valid incident-resolution strategy nahi hai. 😂💻

**Configure carefully → Deploy safely → Verify everything → Monitor continuously.** 🚀
