# SQLite L2 — Module 05 🛡️
## Testing, Performance, Backup, Recovery and Deployment Capstone 🚀

> 🏛️ Subject: Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🎯 Tier: A — Deep Engineering  
> 🧠 Level: L2 — Implement  
> 📚 Module: 05 of 05  
> 🐍 Primary language: Python  
> 🧪 Testing: pytest  
> 🏆 Mission: Build, test, optimise, protect and deploy a reliable SQLite-backed application.

---

# PART 01 — THINK LIKE A DATABASE ENGINEER 🧠

# 1. What Does It Mean for a Database Application to Be Reliable? 🛡️

Imagine that you built a university management application. 🎓

Students register, teachers upload marks, courses are managed, and examination results are stored in SQLite. 📚

Everything works perfectly on your laptop. 😎

But one day:

- The application crashes during an INSERT. 💥
- A user cannot access the database because another connection is writing. 🔒
- A query takes too long. 🐌
- Someone accidentally deletes important records. 😭
- A laptop's storage device fails. 💀
- A new application version changes the database schema. 🔄

Now the real engineering test begins. 🧠

A working application is not automatically a reliable application. ⚠️

## 1.1 The Reliability Pyramid 🏗️

```text
                  🏆 RELIABLE APPLICATION
                         /\
                        /  \
                       /    \
                      / DATA \
                     /RECOVERY\
                    /----------\
                   / PERFORMANCE\
                  /--------------\
                 /    SECURITY    \
                /------------------\
               /     TESTING        \
              /----------------------\
             / CORRECT IMPLEMENTATION \
            /__________________________\
```

Every layer depends on the layers below it. 🧩

| Layer | Engineering question |
|---|---|
| Correct implementation | Does the application work? |
| Testing | Can we prove that it works? |
| Security | Can we protect data and access? |
| Performance | Can it handle its intended workload? |
| Recovery | Can we restore service after failure? |
| Reliability | Can we operate it predictably? |

Our mission is to build every layer. 🚀

---

# 2. Testing — How Do We Know Our Application Works? 🧪

Imagine you wrote a function that transfers money between two accounts. 🏦

You run it once, see the expected output and declare it complete. 😎

But what happens if:

- The sender has insufficient funds? 💸
- The receiver does not exist? 👤
- The database becomes busy? 🔒
- The application crashes before commit? 💥
- The same request is processed twice? 🔁

One successful execution cannot prove correctness. 🧠

Testing is the systematic process of checking whether software behaves according to its requirements. 🎯

## 2.1 The Testing Family Tree 🌳

```text
                   SOFTWARE TESTING
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
       UNIT TESTS   INTEGRATION TESTS  SYSTEM TESTS
          |              |              |
          v              v              v
      One function    Components      Complete app
          |
          +-------------------------------+
                          |
                          v
                   REGRESSION TESTS
                          |
                          v
                    PERFORMANCE TESTS
                          |
                          v
                     FAILURE TESTS
```

Let's understand each category. 🧠

### Unit Testing 🔬

Tests one small unit of functionality independently. 🎯

Example: checking whether a function correctly validates an email field. 📧

### Integration Testing 🔌

Tests whether multiple components work correctly together. 🧩

Example: testing a Python repository against a real SQLite database. 🗄️

### System Testing 🏗️

Tests the complete application as a working system. 🚀

Example: creating a student through an API and verifying the record in SQLite. 🎓

### Regression Testing 🔄

Checks whether previously working functionality still works after code changes. 🛡️

### Performance Testing ⚡

Measures response time, throughput and resource usage under a defined workload. 📊

### Failure Testing 💥

Deliberately introduces controlled failures to understand system behaviour. 🧪

---

# 3. Build a Proper SQLite Testing Environment 🧪

We will use Python and pytest. 🐍

Install pytest:

```bash
python -m pip install pytest
```

Check installation:

```bash
pytest --version
```

Create this project structure:

```text
sqlite-reliability-lab/
|
+-- app/
|   |
|   +-- database.py
|   +-- students.py
|
+-- tests/
|   |
|   +-- conftest.py
|   +-- test_students.py
|
+-- requirements.txt
```

## 3.1 Why Should Tests Use Separate Databases? 🤔

Suppose your development database contains real project information. 🗄️

If your tests modify it, you may accidentally destroy your development data. 😭

Therefore, tests should use isolated databases. 🔐

We can use:

- Temporary database files. 📁
- In-memory databases. 🧠
- Dedicated test database directories. 🗂️

For simple isolated tests, `:memory:` is useful. 🧪

For multi-connection and WAL tests, use a temporary file-backed database because separate ordinary in-memory connections do not automatically share the same database. ⚠️

## 3.2 Create a Test Fixture

Create `tests/conftest.py`:

```python
import sqlite3
import pytest


@pytest.fixture
def database():
    connection = sqlite3.connect(":memory:")

    connection.execute("PRAGMA foreign_keys = ON")

    connection.execute("""
        CREATE TABLE students (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE
        )
    """)

    yield connection

    connection.close()
```

### What is a Fixture? 🧠

A fixture is a reusable test setup component. 🧩

Instead of creating a database manually inside every test, pytest can provide one automatically. 🎁

The sequence is:

```text
TEST STARTS
    |
    v
FIXTURE CREATES DATABASE
    |
    v
TEST RECEIVES CONNECTION
    |
    v
TEST EXECUTES
    |
    v
FIXTURE CLEANUP
    |
    v
CONNECTION CLOSED
```

This makes tests easier to organise. 🚀

## 3.3 Write CRUD Tests

Create `tests/test_students.py`:

```python
def test_insert_student(database):
    database.execute("""
        INSERT INTO students (name, email)
        VALUES (?, ?)
    """, ("Aman", "aman@example.com"))

    student = database.execute("""
        SELECT name, email
        FROM students
        WHERE email = ?
    """, ("aman@example.com",)).fetchone()

    assert student == ("Aman", "aman@example.com")


def test_update_student(database):
    database.execute("""
        INSERT INTO students (name, email)
        VALUES (?, ?)
    """, ("Aman", "aman@example.com"))

    database.execute("""
        UPDATE students
        SET name = ?
        WHERE email = ?
    """, ("Aman Singh", "aman@example.com"))

    student = database.execute("""
        SELECT name
        FROM students
        WHERE email = ?
    """, ("aman@example.com",)).fetchone()

    assert student[0] == "Aman Singh"


def test_delete_student(database):
    database.execute("""
        INSERT INTO students (name, email)
        VALUES (?, ?)
    """, ("Aman", "aman@example.com"))

    database.execute("""
        DELETE FROM students
        WHERE email = ?
    """, ("aman@example.com",))

    result = database.execute("""
        SELECT *
        FROM students
        WHERE email = ?
    """, ("aman@example.com",)).fetchone()

    assert result is None
```

Run:

```bash
pytest -v
```

The tests should pass if the implementation and test environment are correct. 🏆

---

# 4. Test Database Constraints 🔐

Remember Module 03? 🧠

We created constraints such as:

- PRIMARY KEY. 🆔
- UNIQUE. 🔒
- NOT NULL. 🚫
- CHECK. ✅
- FOREIGN KEY. 🔗

Now we must verify that these constraints actually reject invalid data. 🧪

Example:

```python
import sqlite3
import pytest


def test_duplicate_email_rejected(database):
    database.execute("""
        INSERT INTO students (name, email)
        VALUES (?, ?)
    """, ("Aman", "aman@example.com"))

    with pytest.raises(sqlite3.IntegrityError):
        database.execute("""
            INSERT INTO students (name, email)
            VALUES (?, ?)
        """, ("Riya", "aman@example.com"))
```

The test verifies that SQLite rejects duplicate email values. 🔐

## 4.1 Test Foreign Keys

```python
def test_foreign_key_rejected():
    connection = sqlite3.connect(":memory:")

    connection.execute("PRAGMA foreign_keys = ON")

    connection.execute("""
        CREATE TABLE departments (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL
        )
    """)

    connection.execute("""
        CREATE TABLE students (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            department_id INTEGER,
            FOREIGN KEY (department_id)
                REFERENCES departments(id)
        )
    """)

    with pytest.raises(sqlite3.IntegrityError):
        connection.execute("""
            INSERT INTO students (name, department_id)
            VALUES (?, ?)
        """, ("Aman", 999))

    connection.close()
```

This verifies referential integrity enforcement. 🔗

**Important:** Foreign-key enforcement must be enabled on the connection with `PRAGMA foreign_keys = ON`. 🔐

---

# 5. Test Transaction Rollback 🔄

Suppose a transaction contains two operations. 🧩

The first operation succeeds, but the second violates a constraint. 🚨

We need to ensure that the first operation is rolled back too. 🛡️

Example:

```python
import sqlite3
import pytest


def test_transaction_rollback():
    connection = sqlite3.connect(":memory:")

    connection.execute("""
        CREATE TABLE accounts (
            id INTEGER PRIMARY KEY,
            balance INTEGER NOT NULL
                CHECK (balance >= 0)
        )
    """)

    connection.executemany("""
        INSERT INTO accounts (id, balance)
        VALUES (?, ?)
    """, [
        (1, 1000),
        (2, 500)
    ])

    connection.commit()

    with pytest.raises(sqlite3.IntegrityError):
        connection.execute("BEGIN")

        connection.execute("""
            UPDATE accounts
            SET balance = balance - 200
            WHERE id = 1
        """)

        connection.execute("""
            UPDATE accounts
            SET balance = -100
            WHERE id = 2
        """)

        connection.commit()

    connection.rollback()

    balance = connection.execute("""
        SELECT balance
        FROM accounts
        WHERE id = 1
    """).fetchone()[0]

    assert balance == 1000

    connection.close()
```

The first account's balance must remain unchanged after the transaction rolls back. 🔐

The test demonstrates why transaction atomicity matters. 🧠

---

# PART 02 — PERFORMANCE ENGINEERING ⚡

# 6. What Is Database Performance? 🚀

Imagine two applications perform the same query. 🧠

Application A responds quickly. ⚡

Application B takes several seconds. 🐌

Both may return the same information, but their user experience is very different. 👀

Database performance engineering focuses on understanding and improving the efficiency of data operations. 📊

## 6.1 Important Performance Metrics

| Metric | Meaning |
|---|---|
| Latency | Time taken by an operation |
| Throughput | Operations completed per unit time |
| CPU usage | Processor resources consumed |
| Memory usage | RAM consumed |
| I/O operations | Storage reads and writes |
| Database size | Storage occupied by database files |
| Lock contention | Time spent waiting for database access |

### Latency Example ⏱️

Suppose a query takes:

```text
Query A: 10 milliseconds
Query B: 500 milliseconds
Query C: 2 seconds
```

Query C may need investigation. 🔍

However, one execution does not prove that a query is consistently slow. ⚠️

Measure representative workloads repeatedly. 📊

## 6.2 Average vs Percentile Latency

Imagine 100 requests. 📥

Most complete quickly, but a few take much longer. 🐌

Average latency can hide those slow requests. 🧠

Useful metrics include:

- p50: Median latency. 📊
- p90: 90th percentile latency. 📈
- p95: 95th percentile latency. 📈
- p99: 99th percentile latency. 📈

For example, a p95 of 200 ms means approximately 95% of the measured requests completed within 200 ms. ⏱️

It does not mean every request takes 200 ms. 🧠

---

# 7. Query Performance Investigation 🔍

Before optimising a query, understand how SQLite plans to execute it. 🧠

SQLite provides:

```sql
EXPLAIN QUERY PLAN
```

This command helps inspect the query plan. 🔍

Example:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

You may see an output indicating that SQLite searches through an index. 📊

The exact output depends on SQLite version, schema and statistics. ⚠️

## 7.1 SCAN vs SEARCH

These terms are commonly seen in query-plan output. 🧠

### SCAN

SQLite scans entries in a table or index. 🔍

A scan is not automatically bad. ⚠️

For a small table or a query needing most rows, scanning can be reasonable. 🧩

### SEARCH

SQLite uses a search strategy to locate a subset of entries. 🎯

For example, it may use an index to locate a matching email. 🔎

A SEARCH is not automatically fast either; the number of matching rows and the remaining work still matter. 🧠

## 7.2 Visual Comparison

```text
WITHOUT USEFUL INDEX
--------------------

Query: Find one student

DATABASE
+---------+
| Student |
+---------+
| Row 1   | ---> Check
| Row 2   | ---> Check
| Row 3   | ---> Check
| Row 4   | ---> Check
| Row 5   | ---> Check
| ...     |
+---------+

Potentially many records inspected.


WITH USEFUL INDEX
-----------------

          EMAIL INDEX
               |
               v
       aman@example.com
               |
               v
          MATCH FOUND
               |
               v
          STUDENT ROW

Potentially fewer records inspected.
```

An index can reduce lookup work. ⚡

But indexes also consume storage and increase the work required for writes. ⚠️

---

# 8. Index Engineering 🌳

Let's create a students table:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    department_id INTEGER
);
```

Suppose the application frequently searches by email. 📧

Create an index:

```sql
CREATE INDEX idx_students_email
ON students(email);
```

Now SQLite has an additional structure that can help locate records. 🔍

## 8.1 Composite Index

Suppose we frequently execute:

```sql
SELECT *
FROM students
WHERE department_id = 1
AND name = 'Aman';
```

A composite index may help:

```sql
CREATE INDEX idx_students_department_name
ON students(department_id, name);
```

Column order matters. 🧠

The usefulness of a composite index depends on the predicates, ordering requirements, data distribution and query workload. 📊

## 8.2 Covering Index

A covering index contains the information needed by a query, potentially allowing SQLite to avoid an additional table lookup. ⚡

Example:

```sql
CREATE INDEX idx_students_department_name
ON students(department_id, name);
```

Query:

```sql
SELECT name
FROM students
WHERE department_id = 1;
```

The index may cover this query. 🎯

Verify the actual query plan rather than assuming it does. 🔍

## 8.3 Partial Index

A partial index indexes only rows satisfying a condition. 🧩

Example:

```sql
CREATE INDEX idx_active_students
ON students(name)
WHERE active = 1;
```

This can reduce index size when only a subset of records is relevant. 📦

## 8.4 Expression Index

SQLite also supports indexes on expressions. 🧠

Example:

```sql
CREATE INDEX idx_students_lower_email
ON students(lower(email));
```

Query:

```sql
SELECT *
FROM students
WHERE lower(email) = lower(?);
```

The expression in the query should match the indexed expression appropriately for SQLite to use the index. 🔍

---

# 9. Query Optimisation Workflow ⚙️

Do not randomly create indexes whenever a query feels slow. 🚫

Follow a repeatable engineering process. 🧠

```text
       OBSERVE SLOW QUERY
               |
               v
       REPRODUCE THE ISSUE
               |
               v
       INSPECT QUERY PLAN
               |
               v
       CHECK DATA DISTRIBUTION
               |
               v
       IDENTIFY BOTTLENECK
               |
               v
       APPLY ONE CHANGE
               |
               v
       MEASURE AGAIN
               |
               v
       KEEP OR REJECT CHANGE
```

This process prevents guess-based optimisation. 🎯

## 9.1 ANALYZE

SQLite can collect statistics that help its query planner make decisions. 📊

```sql
ANALYZE;
```

The statistics are stored in database tables used by the planner. 🧠

## 9.2 PRAGMA optimize

SQLite provides:

```sql
PRAGMA optimize;
```

This can perform useful planner-statistics maintenance when appropriate. 🔧

Its behaviour has evolved across SQLite versions, so consult the documentation matching your runtime. 📌

## 9.3 Avoid SELECT *

Instead of:

```sql
SELECT *
FROM students;
```

Prefer selecting the columns the application actually needs. 🎯

```sql
SELECT id, name, email
FROM students;
```

This can reduce unnecessary data transfer and processing. ⚡

## 9.4 Avoid Unnecessary Queries

Bad application pattern:

```text
For each student:
    Fetch department separately
```

This can create an N+1 query problem. ⚠️

A JOIN may retrieve the required information more efficiently. 🔗

```sql
SELECT
    s.name,
    d.name AS department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.id;
```

---

# 10. Benchmarking — Measure Instead of Guessing 📊

A benchmark is a controlled experiment used to measure system performance. 🧪

A useful benchmark should specify:

- Database size. 🗄️
- Hardware. 💻
- SQLite version. 📌
- Journal mode. 🔄
- Synchronous setting. 🔐
- Query workload. 📝
- Number of repetitions. 🔁
- Cache conditions. 🧠
- Measurement methodology. 📊

## 10.1 Simple Python Timing

```python
import sqlite3
import time


connection = sqlite3.connect("benchmark.db")

start = time.perf_counter()

for _ in range(1000):
    connection.execute("""
        SELECT *
        FROM students
        WHERE id = ?
    """, (1,)).fetchone()

end = time.perf_counter()

elapsed = end - start

print("Elapsed seconds:", elapsed)

connection.close()
```

This is a basic timing experiment, not a rigorous benchmark. ⚠️

It includes Python and connection-related overhead as well as database execution. 🧠

A serious benchmark should compare equivalent workloads, repeat runs and document conditions. 📊

## 10.2 Benchmark Questions

1. Is the query CPU-bound or I/O-bound? 🧠
2. Does the index improve performance? 🌳
3. Does database size affect response time? 📦
4. Does WAL help the intended reader/writer workload? 🔄
5. Does the application spend more time waiting for locks than executing SQL? 🔒

The goal is to understand the cause of performance changes. 🎯

---

# PART 03 — SQLITE BACKUP AND RECOVERY 📦

# 11. Why Is Backup Important? 🛡️

Imagine you have spent six months building a learning platform. 🎓

Thousands of notes, records and learning activities are stored locally. 📝

One day the storage device fails. 💥

Without a valid backup, the information may be permanently lost. 😭

A backup is a separate recoverable copy of data. 📦

## 11.1 Backup vs Recovery

| Backup | Recovery |
|---|---|
| Creates a recoverable copy | Restores usable data |
| Protects against future loss | Responds to an incident |
| Happens before failure | Happens after failure |
| Must be verified | Must be tested |

Having a backup file is not enough. ⚠️

You must know whether it can actually be restored. 🧠

---

# 12. SQLite Database Files — Understand What Must Be Protected 🗄️

A SQLite database in WAL mode may involve:

```text
university.db
university.db-wal
university.db-shm
```

Let's understand these files. 🧩

| File | Purpose |
|---|---|
| `.db` | Main database file |
| `-wal` | Write-ahead log |
| `-shm` | Shared-memory coordination structure |

The WAL can contain committed changes that have not yet been checkpointed into the main database file. 🔄

The SHM file coordinates WAL access and can be reconstructed. 🧠

**Critical rule:** Never manually delete active WAL or journal files as a shortcut to cleaning up a database. 🚨

## 12.1 Why Copying Only the Main File Can Be Dangerous ⚠️

Imagine this:

```text
DATABASE
   |
   +---- main database file
   |
   +---- WAL file containing committed changes
```

If you copy only the main database file while the database is active, the copy may not contain the latest committed state. 🚨

Use SQLite's backup mechanisms or a properly controlled database shutdown and snapshot procedure. 🔐

---

# 13. SQLite Online Backup API 📦

SQLite provides an Online Backup API. 🧠

Python's `sqlite3` module exposes it through:

```python
Connection.backup()
```

This is generally preferable to manually copying a live database file. 🔐

## 13.1 Create a Backup

```python
import sqlite3


source = sqlite3.connect("university.db")
destination = sqlite3.connect("university_backup.db")

try:
    source.backup(destination)

finally:
    destination.close()
    source.close()
```

This copies the database using SQLite's backup mechanism. 📦

## 13.2 Verify the Backup

A backup should be checked after creation. 🧪

```python
import sqlite3


connection = sqlite3.connect(
    "university_backup.db"
)

result = connection.execute(
    "PRAGMA integrity_check"
).fetchall()

print(result)

connection.close()
```

A successful integrity check is useful evidence that the database structure is internally consistent. 🔍

It does not prove that the backup contains every expected application record or that the application can operate correctly. ⚠️

---

# 14. VACUUM INTO — Create a Compact Database Copy 🧹

SQLite supports:

```sql
VACUUM INTO 'compact_backup.db';
```

This creates a new compact database file. 📦

It can be useful for producing a compact copy of a database. 🧠

Python example:

```python
import sqlite3

connection = sqlite3.connect("university.db")

connection.execute("""
    VACUUM INTO 'compact_backup.db'
""")

connection.close()
```

The destination should not already exist as a normal existing database file. ⚠️

`VACUUM INTO` is not the same as a general backup scheduler, and it has different operational characteristics from the Online Backup API. 🧠

---

# 15. Backup Strategies — Think Beyond One Copy 🧠

A single backup stored beside the original database is not enough protection against every failure. ⚠️

Imagine the entire laptop is stolen. 💻

Both the original and local backup may disappear together. 😭

A better strategy uses independent storage locations. 🛡️

## 15.1 The 3-2-1 Backup Rule 📦

A commonly used backup principle is:

- Keep three copies of important data. 📦
- Use two different storage types or locations. 💾
- Keep one copy off-site. 🌐

Visualisation:

```text
              ORIGINAL DATABASE
                     |
          +----------+----------+
          |                     |
          v                     v
       LOCAL COPY          EXTERNAL COPY
          |                     |
          |                     v
          |                OFF-SITE COPY
          |
          v
      RECOVERY TEST
```

This is a general backup strategy, not an SQLite-specific feature. 🧠

## 15.2 Backup Scheduling

Possible schedules depend on how much data loss the application can tolerate. ⏱️

| Application | Possible backup strategy |
|---|---|
| Personal notes app | Periodic automatic backup |
| University system | Scheduled and verified backups |
| Local-first application | Local snapshots plus optional remote sync |
| Critical business application | Defined RPO/RTO with tested recovery |

---

# 16. RPO and RTO — Understand Recovery Objectives 🎯

These two concepts are extremely important in production engineering. 🧠

### RPO — Recovery Point Objective

RPO defines the maximum acceptable amount of data loss measured in time. ⏱️

Example:

An RPO of one hour means the recovery strategy aims to limit data loss to no more than one hour of changes. 📌

### RTO — Recovery Time Objective

RTO defines the target time within which service should be restored after a failure. 🚀

Example:

An RTO of four hours means the recovery plan aims to restore service within four hours. ⏱️

## 16.1 Visualisation

```text
             FAILURE OCCURS
                    |
                    v
          LAST RECOVERABLE BACKUP
                    |
                    v
          POSSIBLE DATA LOSS WINDOW
                    |
                    v
              RESTORE PROCESS
                    |
                    v
             SERVICE AVAILABLE
```

RPO focuses on acceptable data loss. 🧠

RTO focuses on acceptable recovery time. 🎯

---

# 17. Recovery — Restore a Database Safely 🔄

Suppose your original database becomes unusable. 🚨

You have a backup:

```text
university_backup.db
```

You should not blindly overwrite the original file while other processes may still be using it. ⚠️

A safer recovery procedure is:

1. Stop the application. 🛑
2. Ensure database connections are closed. 🔌
3. Preserve the damaged files for investigation. 📦
4. Copy the verified backup to a new recovery location. 🗂️
5. Run integrity checks. 🔍
6. Verify application-level records. 🧪
7. Start the application against the recovered database. 🚀
8. Monitor for errors. 👀

Example:

```python
import sqlite3
from pathlib import Path
import shutil


backup = Path("university_backup.db")
recovered = Path("recovered_university.db")

if not backup.exists():
    raise FileNotFoundError("Backup does not exist")

shutil.copy2(backup, recovered)

connection = sqlite3.connect(recovered)

result = connection.execute(
    "PRAGMA integrity_check"
).fetchall()

connection.close()

if result != [("ok",)]:
    raise RuntimeError("Recovered database failed integrity check")

print("Recovery copy passed integrity check")
```

This verifies the copied database's structural integrity. 🛡️

It does not replace application-specific verification or a full recovery drill. ⚠️

---

# 18. Database Integrity and Corruption Detection 🔍

SQLite provides several useful PRAGMAs. 🧠

## 18.1 integrity_check

```sql
PRAGMA integrity_check;
```

Performs a more comprehensive database consistency check. 🔍

## 18.2 quick_check

```sql
PRAGMA quick_check;
```

Provides a faster, less comprehensive check. ⚡

## 18.3 foreign_key_check

```sql
PRAGMA foreign_key_check;
```

Checks for foreign-key violations. 🔗

## 18.4 Important Difference

| Command | Main purpose |
|---|---|
| integrity_check | Structural database integrity |
| quick_check | Faster integrity verification |
| foreign_key_check | Referential integrity violations |

An integrity check cannot prove that your application has correct business data. ⚠️

For example, a database can be structurally valid while containing an incorrect examination score. 🎓

That is why application-level validation is also necessary. 🧠

---

# 19. What Should You Do When Corruption Is Suspected? 🚨

Do not panic and start deleting files. 😭

Follow a controlled procedure. 🧠

```text
          CORRUPTION SUSPECTED
                    |
                    v
            STOP NEW WRITES
                    |
                    v
           PRESERVE ALL FILES
                    |
                    v
        CREATE SAFE COPY / SNAPSHOT
                    |
                    v
          RUN INTEGRITY CHECKS
                    |
                    v
         INVESTIGATE FAILURE CAUSE
                    |
                    v
        RESTORE VERIFIED BACKUP
                    |
                    v
         VALIDATE APPLICATION DATA
                    |
                    v
             RESUME SERVICE
```

Never experiment on the only copy of a damaged database. 🛡️

Also investigate the root cause. 🔍

Possible causes include:

- Storage-device failure. 💽
- Filesystem problems. 🗂️
- Power loss. ⚡
- Incorrect application shutdown. 🛑
- Unsafe file manipulation. 🚨
- Broken storage or deployment procedures. ⚙️

SQLite is designed for reliability, but no database can protect against every hardware, filesystem or application failure. 🧠

---

# PART 04 — DEPLOYMENT ENGINEERING 🚀

# 20. What Is Deployment? 🌐

You developed your application locally. 💻

It works on your laptop. 😎

Now you want other users to run it. 👥

Deployment is the process of preparing and releasing software into an environment where it can be used. 🚀

A database-backed application needs more than a Python script. 🧠

It needs:

- Correct database location. 📁
- Correct schema. 🧩
- Reliable connection handling. 🔌
- Database permissions. 🔐
- Backup procedures. 📦
- Application configuration. ⚙️
- Logging and monitoring. 📊
- Upgrade and recovery plans. 🔄

---

# 21. Development vs Production Environment 🏗️

These environments serve different purposes. 🧠

| Development | Production |
|---|---|
| Used by developers | Used by real users |
| Experimental changes allowed | Changes must be controlled |
| Test data | Real application data |
| Debug output | Controlled logging |
| Frequent schema changes | Versioned migrations |
| Local experimentation | Operational reliability |

Never assume that a configuration suitable for development is automatically safe for production. ⚠️

---

# 22. Database Location and Configuration 📁

Avoid scattering database paths throughout your code. 🚫

Instead, centralise configuration. 🧠

Example:

```python
from pathlib import Path
import os


APP_DATA_DIR = Path(
    os.environ.get(
        "APP_DATA_DIR",
        "./data"
    )
)

DATABASE_PATH = (
    APP_DATA_DIR / "university.db"
)
```

This allows different environments to use different storage locations. 🔧

For example:

```text
Development:
./data/university.db

Production:
 /var/lib/university/university.db
```

The production path is an example for a Linux deployment, not a universal requirement. 📌

## 22.1 Why Should Database Files Be Outside the Source Directory? 🤔

Imagine your application is updated by replacing its installation directory. 🔄

If the database lives inside that directory, an update process could accidentally replace or remove it. 🚨

Keeping application data separate from application code reduces that risk. 🛡️

---

# 23. File Permissions and Security 🔐

SQLite is an embedded database. 🧠

It does not provide the same built-in server-user and database-role security model as PostgreSQL or MySQL. ⚠️

Access control therefore depends heavily on the application and operating system. 🔐

Important security controls include:

- Restrict database file permissions. 🔒
- Restrict access to the parent directory. 🗂️
- Protect backups. 📦
- Avoid storing secrets inside the database without an appropriate protection design. 🛡️
- Validate and authorise application operations. 👤
- Avoid unsafe extension loading. ⚙️

## 23.1 Linux Permission Example

```bash
chmod 700 /var/lib/university
chmod 600 /var/lib/university/university.db
```

These commands are illustrative. 📌

The application service account must still have the access required to use the database and its directory. 🔐

Remember that SQLite may need to create or modify journal, WAL and shared-memory files in the database directory. 🧠

Protecting only the main database file is not sufficient. ⚠️

---

# 24. WAL Mode in Deployment 🔄

WAL mode can improve some reader/writer workloads by allowing readers to continue reading while a writer is active. 🧠

Enable it:

```sql
PRAGMA journal_mode = WAL;
```

But remember:

- WAL still permits only one writer at a time per database file. 🔒
- WAL uses additional files. 📁
- Checkpointing must be considered. 🔄
- The filesystem must support the required shared-memory behaviour. 🗂️
- WAL is generally unsuitable for direct multi-host shared-network-filesystem use. ⚠️

## 24.1 When Is WAL Useful? 🎯

Consider a desktop application where:

- Multiple screens read data. 👀
- A background worker writes records. ⚙️
- Users continue reading while writes occur. 📱

WAL may help this workload. 🚀

However, benchmark the actual application instead of assuming WAL is always faster. 🧪

---

# 25. Connection Management in Production 🔌

A connection is a resource. 🧠

It must be created, used and closed according to a clear lifecycle. 🔄

A simple lifecycle:

```text
CREATE CONNECTION
       |
       v
CONFIGURE CONNECTION
       |
       v
EXECUTE DATABASE WORK
       |
       v
COMMIT / ROLLBACK
       |
       v
CLOSE CONNECTION
```

## 25.1 Important Connection Settings

```python
import sqlite3


connection = sqlite3.connect(
    "university.db",
    timeout=5
)

connection.execute(
    "PRAGMA foreign_keys = ON"
)

connection.execute(
    "PRAGMA busy_timeout = 5000"
)
```

The timeout and busy timeout are measured in seconds and milliseconds respectively. ⏱️

`busy_timeout` configures how long SQLite waits before returning a busy result in relevant lock-contention situations. 🔒

Avoid long-running transactions. ⚠️

A transaction should not remain open while the application waits for an unrelated external API response. 🌐

---

# 26. Schema Migrations — How Do We Upgrade Existing Databases? 🔄

Imagine your application initially has:

```text
students
---------
id
name
email
```

Later, you decide to add:

```text
phone
```

You need to change the database schema. 🧩

This is called a schema migration. 🔄

## 26.1 Why Migrations Matter

Suppose version 1 of your application is installed on a user's laptop. 💻

You release version 2. 🚀

Version 2 expects a new column. 🆕

But the existing database still has the old schema. 😵‍💫

The application may fail unless the database is upgraded safely. 🚨

## 26.2 Use PRAGMA user_version

SQLite provides:

```sql
PRAGMA user_version;
```

This stores an application-controlled integer version in the database header. 🧠

Example:

```sql
PRAGMA user_version = 1;
```

The application can read this version and determine which migration is required. 🔍

## 26.3 Migration Example

```python
import sqlite3


def migrate_database(database_path):
    connection = sqlite3.connect(database_path)

    try:
        version = connection.execute(
            "PRAGMA user_version"
        ).fetchone()[0]

        if version < 1:
            connection.execute("""
                CREATE TABLE IF NOT EXISTS students (
                    id INTEGER PRIMARY KEY,
                    name TEXT NOT NULL,
                    email TEXT NOT NULL UNIQUE
                )
            """)

            connection.execute(
                "PRAGMA user_version = 1"
            )

            version = 1

        if version < 2:
            connection.execute("""
                ALTER TABLE students
                ADD COLUMN phone TEXT
            """)

            connection.execute(
                "PRAGMA user_version = 2"
            )

        connection.commit()

    except Exception:
        connection.rollback()
        raise

    finally:
        connection.close()
```

This is a simplified migration example. 🧪

For a real system, define migration ordering, transaction behaviour, compatibility, backup strategy and rollback limitations explicitly. 🔐

Do not assume every schema change can be reversed safely. ⚠️

---

# 27. Deployment Packaging 📦

Your application should be easy to install and run. 🚀

A possible project structure:

```text
university-management/
|
+-- app/
|   |
|   +-- main.py
|   +-- database.py
|   +-- repositories.py
|   +-- services.py
|   +-- migrations.py
|
+-- data/
|
+-- backups/
|
+-- tests/
|
+-- requirements.txt
|
+-- README.md
|
+-- .gitignore
```

Example `.gitignore`:

```gitignore
__pycache__/
.venv/
.pytest_cache/

data/*.db
data/*.db-wal
data/*.db-shm

backups/
.env
```

Why ignore database files in Git? 🤔

Because real application data may contain private or sensitive information. 🔐

You may still commit a deliberately created, non-sensitive sample database when the project needs one. 🧪

But never commit real user data or secrets. 🚨

---

# PART 05 — COMPLETE CAPSTONE PROJECT 🏆

# 28. Project: SQLite Local Data Reliability Engine 🚀

We will now combine the entire SQLite L2 journey. 🧠

Your task is to build a database-backed application that can:

- Create and manage data. 📝
- Enforce database constraints. 🔐
- Execute reliable transactions. 🔄
- Integrate with Python. 🐍
- Expose application APIs. 🌐
- Test database behaviour. 🧪
- Investigate query performance. ⚡
- Create and verify backups. 📦
- Recover from controlled failures. 🛡️
- Upgrade database schemas. 🔄

## 28.1 Capstone Architecture

```text
                  USER
                   |
                   v
              APPLICATION UI
                   |
                   v
                FASTAPI
                   |
                   v
             SERVICE LAYER
                   |
                   v
           REPOSITORY LAYER
                   |
                   v
            SQLITE DATABASE
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    TESTING    BACKUPS    MONITORING
       |           |           |
       v           v           v
   PYTEST      RESTORE     LOGS / METRICS
```

## 28.2 Required Database Tables

Create at least:

1. Students. 👨‍🎓
2. Departments. 🏛️
3. Courses. 📚
4. Enrolments. 📝
5. Processed Requests. 🔁
6. Audit Events. 🧾

Use:

- Primary keys. 🆔
- Foreign keys. 🔗
- Unique constraints. 🔐
- NOT NULL constraints. 🚫
- CHECK constraints. ✅
- Appropriate indexes. 🌳

## 28.3 Required Application Features

### Student Management 👨‍🎓

- Register students. ➕
- Retrieve students. 🔍
- Update information. ✏️
- Delete records safely. ❌

### Course Management 📚

- Create courses. 🆕
- Update courses. ✏️
- Retrieve courses. 🔍
- Manage course availability. 🎯

### Enrolment Management 📝

- Enrol students. 🔗
- Prevent duplicate enrolments. 🔐
- Check course availability. 📊
- Remove enrolments safely. 🧹

### Reliability Features 🛡️

- Transaction management. 🔄
- Idempotency. 🔁
- Error handling. 🚨
- Automated tests. 🧪
- Database integrity checks. 🔍
- Backup generation. 📦
- Backup verification. ✅
- Schema migration. 🔄

---

# 29. Capstone Testing Matrix 🧪

| Test | Expected behaviour |
|---|---|
| Valid student registration | Student inserted |
| Duplicate email | Constraint rejects operation |
| Missing department | Foreign-key rule rejects operation |
| Invalid enrolment | Transaction rolled back |
| Repeated request ID | Duplicate operation prevented |
| Database busy | Controlled error or bounded retry |
| Backup creation | Backup file created |
| Backup verification | Integrity check succeeds |
| Migration from v1 to v2 | Expected schema available |
| Recovery from backup | Restored data verified |

Do not mark a test as passed until you have actually executed it. 🧠

---

# 30. Capstone Performance Experiments ⚡

Perform these experiments and document the results. 🧪

### Experiment A — Index vs No Index 🌳

1. Create a representative dataset. 📦
2. Run a lookup query without a useful index. 🔍
3. Record the query plan. 📝
4. Create an index. 🌳
5. Run the same query again. 🔄
6. Compare execution behaviour. 📊

### Experiment B — Journal Mode Comparison 🔄

1. Test rollback-journal mode. 🧪
2. Test WAL mode. 🧪
3. Use a representative read/write workload. 📊
4. Observe contention and throughput. 🔍
5. Document the trade-offs. 📝

### Experiment C — Pagination 📄

Compare:

- LIMIT and OFFSET pagination. 📚
- Keyset pagination. 🎯

Use the same dataset and workload. 🧠

### Experiment D — Backup and Restore 📦

1. Create a database. 🗄️
2. Insert sample records. ➕
3. Create a backup. 📦
4. Restore into a separate file. 🔄
5. Verify the records. 🔍
6. Record recovery time. ⏱️

Do not invent benchmark results. 📌

Your measurements must come from your own environment. 🧪

---

# 31. Industry Engineering Scenarios 🏢

## Scenario A — Slow Student Search 🐌

**Problem:** Searching for students by email becomes slow as records increase. 📧

**Investigation:**

- Inspect the query plan. 🔍
- Check whether a suitable index exists. 🌳
- Examine data distribution. 📊
- Measure the query again. ⏱️

**Potential solution:** Introduce a suitable index and validate its effect. 🛠️

## Scenario B — Database Locked Error 🔒

**Problem:** The application receives `SQLITE_BUSY`. 🚨

**Investigation:**

- Identify active writers. 🔍
- Check transaction duration. ⏱️
- Examine connection ownership. 🔌
- Check whether retries are safe. 🧠

**Potential solution:** Shorten write transactions, configure an appropriate busy timeout and implement bounded retries for operations that are safe to retry. 🛡️

## Scenario C — Lost Database File 💥

**Problem:** The database file disappears after a device failure. 😭

**Investigation:**

- Identify the latest verified backup. 📦
- Determine the recoverable data point. ⏱️
- Restore into a separate location. 🔄
- Validate structural and application data. 🔍

**Potential solution:** Restore from a tested backup and improve backup independence. 🛡️

## Scenario D — Application Upgrade Failure 🔄

**Problem:** A new application version expects a column that does not exist. 🚨

**Investigation:**

- Read `PRAGMA user_version`. 🔍
- Identify the migration path. 🧩
- Verify schema compatibility. 🧪

**Potential solution:** Apply a controlled migration before starting normal application traffic. 🚀

---

# 32. SQLite Engineering Limitations — Know When to Choose Another Database 🧠

SQLite is powerful, but it is not the correct choice for every workload. ⚠️

| Requirement | SQLite suitability |
|---|---|
| Local desktop application | Excellent candidate |
| Mobile application storage | Excellent candidate |
| Embedded application | Excellent candidate |
| Local-first application | Strong candidate |
| Small or moderate local database | Strong candidate |
| Many concurrent writers | Potential limitation |
| Central multi-host database server | Usually consider a server DBMS |
| Distributed global database | Consider distributed database systems |

SQLite's single-writer model is an important architectural constraint. 🔒

If your application needs many simultaneous independent writes from multiple machines, a server database such as PostgreSQL may be more suitable. 🌐

But don't choose a database merely because it sounds more advanced. 😎

Choose based on workload, reliability requirements, deployment constraints and operational cost. 🧠

---

# 33. AKTU and GATE Preparation 🎓

## Short-answer questions 📝

1. Define database testing. 🧪
2. What is unit testing? 🔬
3. What is an integration test? 🔌
4. Define query optimisation. ⚡
5. What is an index? 🌳
6. Explain EXPLAIN QUERY PLAN. 🔍
7. What is database backup? 📦
8. Differentiate backup and recovery. 🔄
9. Define RPO and RTO. ⏱️
10. What is database corruption? 🚨
11. Explain schema migration. 🧩
12. What is WAL mode? 🔄

## Long-answer questions 📚

1. Explain the testing strategy for a SQLite-backed application. 🧪
2. Discuss query optimisation and indexing techniques in SQLite. 🌳
3. Explain SQLite backup and recovery mechanisms. 📦
4. Describe database integrity checking and corruption handling. 🔍
5. Explain schema migration using `PRAGMA user_version`. 🔄
6. Discuss SQLite deployment and security considerations. 🔐

## GATE-oriented conceptual questions 🎯

- Why does an index improve some queries but slow down some writes? 🌳
- Why is a backup not sufficient without restoration testing? 📦
- Differentiate structural integrity and business-data correctness. 🧠
- Why does WAL not permit multiple simultaneous writers? 🔒
- Explain the difference between RPO and RTO. ⏱️
- Why should schema migrations be versioned? 🔄

---

# 34. Final SQLite L2 Mastery Checklist 🏆

| Engineering competency | Required evidence |
|---|---|
| Environment setup | Reproducible SQLite setup |
| Connection management | Safe connection lifecycle |
| SQL implementation | Working CRUD and advanced queries |
| Schema design | Constraints and relationships |
| Application integration | Python application with SQLite |
| Transactions | Correct commit and rollback behaviour |
| Testing | Automated test suite |
| Query engineering | Query-plan inspection |
| Indexing | Evidence-based index experiments |
| Benchmarking | Documented workload and measurements |
| Backup | Verified backup procedure |
| Recovery | Successful restoration experiment |
| Integrity | Integrity and foreign-key checks |
| Migration | Versioned schema upgrade |
| Deployment | Documented application configuration |
| Security | Controlled file and application access |
| Documentation | Complete technical README |

**Important:** Reading this module is not proof of implementation mastery. 🧠

You must execute the labs, build the project, test the failure cases and document evidence. 🧪

---

# 35. SQLite L2 — Final Completion Report 🎓

You have now studied the five-module implementation curriculum. 🏆

```text
                 SQLITE L2
                IMPLEMENT
                    |
       +------------+------------+
       |            |            |
       v            v            v
    MODULE 01    MODULE 02    MODULE 03
   ENVIRONMENT   CONNECTIONS    SCHEMA
       |            |            |
       +------------+------------+
                    |
                    v
                 MODULE 04
              APPLICATION LAYER
                    |
                    v
                 MODULE 05
          TESTING + PERFORMANCE
           BACKUP + RECOVERY
                DEPLOYMENT
                    |
                    v
              L2 COMPLETION
```

| Module | Focus |
|---|---|
| 01 | Installation, environment and configuration |
| 02 | Database administration, connections and security boundaries |
| 03 | Schema, data modelling and implementation |
| 04 | Application integration and transaction engineering |
| 05 | Testing, performance, backup, recovery and deployment |

## What You Should Now Be Able to Do 🚀

You should be able to:

- Install and configure SQLite. 🛠️
- Create a database and design schemas. 🧩
- Implement SQL operations. 📝
- Integrate SQLite with Python. 🐍
- Build database repositories and service layers. 🏗️
- Manage transactions. 🔄
- Test database behaviour. 🧪
- Investigate query performance. ⚡
- Create and verify backups. 📦
- Restore databases. 🔄
- Deploy an SQLite-backed application. 🚀

## Final Engineering Principle 🧠

**A professional database engineer does not merely make data work; they make data reliable, recoverable, secure, testable and maintainable.** 🛡️

---

# NEXT TECHNOLOGY — MONGODB 🍃

SQLite has taught us how to engineer an embedded relational database application. 🧠

Our next technology introduces a different way of thinking about data. 🌍

MongoDB is a document-oriented database, where data is represented through BSON documents rather than traditional relational rows. 📄

We will explore:

- Document database fundamentals. 📄
- BSON and JSON. 🧩
- Collections and documents. 🗂️
- Schema design and flexible structures. 🧠
- Embedded documents and references. 🔗
- Indexes and query execution. 🌳
- Aggregation pipelines. ⚙️
- Transactions and consistency. 🔄
- Replication and sharding. 🌐
- Application integration and production engineering. 🚀

**SQLite L2 — COMPLETE AS LEARNING MATERIAL.** 🏆

**Practical mastery — Pending implementation and verification of the capstone.** 🧪
