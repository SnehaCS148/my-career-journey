# SQLite L6 — Innovate 🧬
## Module 02 — Bug Reproduction, Regression Testing and Defect Investigation 🐛

**Suggested filename:** `02-bug-reproduction-regression-testing-and-defect-investigation.md` 📄

**Learning tier:** Tier A — Deep Engineering 🏆  
**Mastery level:** L6 — Innovate 🧬  
**Technology:** SQLite 🗄️  
**Module:** 02 of 05 🎯  
**Prerequisites:** SQLite L6 Module 01, C programming fundamentals, SQL, transactions and database internals 📚

---

# 1. Welcome to the Database Detective Laboratory! 🕵️‍♂️

Imagine karo tum ek software engineer ho. 😎

Tumhari company ek application develop karti hai jo SQLite use karti hai.

Ek din customer complaint karta hai:

> Sometimes, after updating a record, our application displays an unexpected result. 😵‍💫

Developer team tumse poochti hai:

**Can you investigate this issue and identify its actual cause?** 🔬

Ab tumhare paas kuch possibilities hain:

- Application ne incorrect SQL generate kiya. 🤔
- Transaction properly complete nahi hui. ⚠️
- Application ne stale data read kiya. 🔄
- SQLite ka particular code path unexpected behaviour produce kar raha hai. 🧩
- Issue environment, configuration ya concurrency se related hai. 🖥️

Tum immediately SQLite ko blame nahi kar sakte.

Tumhe evidence collect karna padega.

Aur yahi professional debugging ka first principle hai:

**A bug report is a claim to investigate, not proof of a software defect.** 🧠

---

# 2. What Is a Software Bug? 🐛

A software bug is an unintended behaviour, incorrect result, failure or deviation from the expected requirements of a program.

Simple example:

Expected:

```text
Input: 10 + 20
Output: 30
```

Actual:

```text
Input: 10 + 20
Output: 40
```

Something is wrong.

But database bugs are not always this obvious.

Consider:

```sql
SELECT balance
FROM accounts
WHERE account_id = 101;
```

Expected result:

```text
5000
```

Actual result:

```text
4800
```

Possible explanations:

1. Another transaction updated the balance.
2. The application connected to a different database file.
3. A previous transaction committed an unexpected change.
4. The query selected an unexpected account.
5. The application displayed cached data.
6. There is a genuine defect in the database engine.

**Important distinction:** An unexpected result does not automatically mean SQLite itself contains a bug. 🔍

## 2.1 Bug vs Error vs Failure

These terms are related but different.

| Term | Meaning | Example |
|---|---|---|
| Error | Incorrect internal state or human mistake | Wrong variable value |
| Defect/Bug | Flaw in software or its implementation | Incorrect boundary condition |
| Failure | Observable inability to meet expected behaviour | Query returns incorrect output |

Imagine:

```text
Developer writes incorrect logic
             |
             v
       SOFTWARE DEFECT
             |
             v
     Incorrect execution
             |
             v
       OBSERVABLE FAILURE
```

A defect may remain hidden until a particular execution path activates it.

---

# 3. Bug Reproduction — The Most Important Skill 🔬

## 3.1 What Is Bug Reproduction?

Bug reproduction means creating conditions under which an observed software problem happens again.

Suppose someone reports:

> SQLite sometimes fails during database updates.

This statement is too vague.

You need more information.

- Which SQLite version?
- Which operating system?
- Which SQL statement?
- What database schema?
- What transaction mode?
- How many connections?
- What error code?
- What exact output?
- Can the issue be reproduced consistently?

A useful bug investigation converts vague descriptions into controlled experiments.

## 3.2 The Bug Reproduction Pipeline

```text
       BUG REPORT
           |
           v
     UNDERSTAND ISSUE
           |
           v
     IDENTIFY CONDITIONS
           |
           v
      CREATE TEST CASE
           |
           v
      RUN EXPERIMENT
           |
      +----+----+
      |         |
      v         v
   REPRODUCED  NOT REPRODUCED
      |         |
      v         v
    RECORD    RECHECK
   EVIDENCE  ASSUMPTIONS
      |
      v
  INVESTIGATE CAUSE
```

This process prevents random debugging.

## 3.3 Reproducibility

A bug is reproducible when the relevant conditions can be recreated and the same failure can be observed.

However, some bugs are intermittent.

For example:

- Timing-dependent failures.
- Concurrency problems.
- Memory corruption.
- Filesystem-related issues.
- Resource exhaustion.
- Race conditions.

For intermittent defects, repeated execution and better instrumentation may be necessary.

---

# 4. The Scientific Method of Debugging 🧪

Professional debugging is closely related to scientific investigation.

Remember your school science practicals?

You make a hypothesis, perform an experiment and record the result.

Software debugging follows a similar pattern.

## 4.1 Five-Step Investigation Method

### Step 1 — Observe

What exactly happened?

Example:

```text
A transaction returned SQLITE_BUSY.
```

### Step 2 — Form a Hypothesis

Possible explanation:

```text
Another connection may be holding a conflicting lock.
```

### Step 3 — Design an Experiment

Create two connections and reproduce the locking situation.

### Step 4 — Collect Evidence

Record:

- SQLite version.
- Connection settings.
- Transaction statements.
- Error codes.
- Execution sequence.
- Logs.

### Step 5 — Verify the Hypothesis

Change one relevant condition and repeat the experiment.

If the failure disappears, that is useful evidence, but not automatically conclusive proof.

You must understand why the behaviour changed.

## 4.2 Hypothesis vs Conclusion

| Hypothesis | Verified conclusion |
|---|---|
| A lock might cause the failure | Controlled tests demonstrate a specific locking interaction |
| Memory might be corrupted | Debugging identifies a reproducible invalid memory access |
| Query planner might be involved | Source investigation and controlled experiments establish the planner-related cause |

Never convert guesses into technical conclusions.

---

# 5. Understanding a Bug Report Properly 📋

A professional bug report should contain enough information for another engineer to investigate the issue.

## 5.1 Essential Bug Report Information

| Field | What to record |
|---|---|
| Title | Short problem description |
| Environment | OS, architecture and runtime |
| SQLite version | Exact version and source/build details |
| Expected behaviour | What should happen |
| Actual behaviour | What actually happens |
| Reproduction steps | Exact commands or program sequence |
| Database schema | Tables, indexes and constraints |
| Error information | Error code and message |
| Frequency | Always, sometimes or rarely |
| Evidence | Logs, database sample and test output |

## 5.2 Example Bug Report

```text
Title:
Unexpected SQLITE_BUSY during concurrent write test

Environment:
Operating System: Linux
SQLite version: Record exact version
Journal mode: WAL
Connections: Two

Expected:
The application should handle concurrent access
according to the configured transaction strategy.

Actual:
A write operation returns SQLITE_BUSY.

Reproduction:
1. Create a database.
2. Enable WAL mode.
3. Open two connections.
4. Begin transactions.
5. Execute the documented sequence.
6. Record returned result codes.

Frequency:
Reproduced in the controlled test.

Evidence:
Transaction timeline and application logs.
```

This is an illustrative report, not a claim that a SQLite defect exists.

---

# 6. Minimal Reproducible Examples — MRE 🧩

This is one of the most valuable skills in software engineering.

## 6.1 What Is an MRE?

MRE means Minimal Reproducible Example.

It is the smallest practical program or test case that still demonstrates the problem.

Imagine a 10,000-line application has an unexpected database failure.

Debugging the complete application may be difficult.

But perhaps the problem can be reproduced using:

- One database.
- One table.
- Two connections.
- Five SQL statements.

Now the investigation becomes easier.

## 6.2 Why Minimal Examples Matter

They help:

1. Remove unrelated application complexity.
2. Identify the relevant execution conditions.
3. Make debugging easier.
4. Allow other engineers to reproduce the issue.
5. Support regression tests.
6. Reduce ambiguity during code review.

## 6.3 Reduction Example

Suppose the original application contains:

```text
Frontend
   |
Backend API
   |
Authentication
   |
Business Logic
   |
ORM
   |
Connection Pool
   |
SQLite
```

You suspect a transaction issue.

A reduced experiment may become:

```text
Python Test
    |
Connection A
    |
Connection B
    |
SQLite Database
```

You have removed unrelated components.

This is called reducing the problem to its essential conditions.

---

# 7. Practical Lab 01 — Reproduce a SQLite Locking Situation 🔒

Now let's perform a real controlled experiment.

## Objective

Understand how SQLite handles conflicting write transactions.

### Step 1 — Create the database

```python
import sqlite3

connection = sqlite3.connect("bug_lab.db")

connection.execute("""
CREATE TABLE IF NOT EXISTS accounts (
    id INTEGER PRIMARY KEY,
    balance INTEGER NOT NULL
)
""")

connection.execute("""
INSERT OR IGNORE INTO accounts
(id, balance)
VALUES (1, 5000)
""")

connection.commit()
connection.close()
```

### Step 2 — Open two connections

```python
import sqlite3

connection_a = sqlite3.connect(
    "bug_lab.db",
    timeout=0.2,
    isolation_level=None
)

connection_b = sqlite3.connect(
    "bug_lab.db",
    timeout=0.2,
    isolation_level=None
)
```

The connections use autocommit mode because `isolation_level=None` disables Python's implicit transaction management for this connection.

### Step 3 — Start a write transaction

```python
connection_a.execute("BEGIN IMMEDIATE")

connection_a.execute("""
UPDATE accounts
SET balance = balance - 100
WHERE id = 1
""")
```

`BEGIN IMMEDIATE` attempts to acquire the write transaction early.

### Step 4 — Attempt another write

```python
try:
    connection_b.execute("BEGIN IMMEDIATE")

    connection_b.execute("""
    UPDATE accounts
    SET balance = balance + 100
    WHERE id = 1
    """)

except sqlite3.OperationalError as error:
    print("Observed error:", error)

finally:
    connection_a.rollback()
    connection_b.rollback()

    connection_a.close()
    connection_b.close()
```

Depending on the environment and transaction state, the second connection may receive a busy-related error.

### Step 5 — Investigate

Answer:

1. Why did connection A acquire the write transaction?
2. Why could connection B not immediately acquire another write transaction?
3. What does the connection timeout control?
4. What happens when connection A commits instead of rolling back?
5. Why does SQLite allow multiple readers but only one writer per database file at a time?

### Expected Learning

SQLite serialises write transactions.

WAL mode allows readers and a writer to operate concurrently in supported situations, but it does not permit multiple simultaneous writers to the same database file.

---

# 8. Understanding SQLite Error Codes ⚠️

A database engine communicates many failures through result codes.

SQLite provides primary and extended result codes.

## 8.1 Important Result Codes

| Code | Meaning |
|---|---|
| `SQLITE_OK` | Operation successful |
| `SQLITE_ERROR` | Generic SQL error |
| `SQLITE_BUSY` | Resource or database locking conflict |
| `SQLITE_LOCKED` | Locking conflict involving SQLite locking mechanisms |
| `SQLITE_CONSTRAINT` | Constraint violation |
| `SQLITE_CORRUPT` | Database corruption detected |
| `SQLITE_IOERR` | I/O error |
| `SQLITE_FULL` | Storage capacity exhausted |
| `SQLITE_NOMEM` | Memory allocation failure |
| `SQLITE_READONLY` | Write attempted against a read-only database |

Do not treat `SQLITE_BUSY` and `SQLITE_LOCKED` as interchangeable.

Their causes and appropriate responses can differ.

## 8.2 Primary and Extended Codes

A primary result code gives a broad category.

An extended result code gives more specific information.

For example, SQLite may report a busy-related extended result such as:

```text
SQLITE_BUSY_SNAPSHOT
```

This is associated with a WAL transaction attempting to upgrade a read snapshot that is no longer suitable for the requested write.

Exact conditions matter.

## 8.3 Python Error Investigation

```python
import sqlite3

try:
    connection = sqlite3.connect("research.db")

    connection.execute("""
        SELECT *
        FROM missing_table
    """)

except sqlite3.Error as error:
    print("Error:", error)
    print("Error code:", getattr(error, "sqlite_errorcode", None))
    print("Error name:", getattr(error, "sqlite_errorname", None))
```

Availability of these Python attributes depends on the Python version.

Record the runtime and SQLite library version when investigating results.

---

# 9. Debugging C Programs With GDB 🧠

Now we move closer to SQLite's implementation.

## 9.1 What Is GDB?

GDB means GNU Debugger.

It helps engineers inspect a running program.

You can:

- Set breakpoints.
- Execute one instruction or source line at a time.
- Inspect variables.
- Examine the call stack.
- Investigate crashes.
- Inspect memory.

## 9.2 Compile a Debug Program

For your own C program:

```bash
gcc -g -O0 main.c -o debug_app -lsqlite3
```

Here:

- `-g` includes debugging information.
- `-O0` disables most compiler optimisation.
- `-o` sets the executable name.

For investigating SQLite internals, you generally need a debug-capable SQLite build too.

Compiling only your application with debug symbols does not automatically provide full debugging information for a separately installed SQLite library.

## 9.3 Start GDB

```bash
gdb ./debug_app
```

Useful commands:

```text
break main
run
next
step
print variable_name
backtrace
continue
quit
```

## 9.4 Understanding Breakpoints

A breakpoint pauses program execution at a selected location.

Example:

```text
Application
    |
    v
sqlite3_open()
    |
    v
BREAKPOINT
    |
    v
Inspect execution
```

You can then investigate the call stack and internal state.

## 9.5 Source-Level Debugging

When debugging SQLite source itself:

1. Build a local SQLite binary or test program with debugging information.
2. Start GDB using that build.
3. Set a breakpoint on a relevant function.
4. Execute a controlled SQL operation.
5. Inspect the call stack.
6. Record the observed behaviour.

The exact function names and breakpoint locations depend on the source version and build.

---

# 10. Memory Debugging and Sanitizers 🧪

Database engines manage memory extensively.

Memory defects can cause serious failures.

Examples:

- Use-after-free.
- Buffer overflow.
- Double free.
- Invalid pointer access.
- Memory leaks.
- Uninitialised reads.

## 10.1 Use-After-Free

Consider:

```c
#include <stdlib.h>

int main(void) {
    int *value = malloc(sizeof(int));

    if (value == NULL) {
        return 1;
    }

    *value = 100;

    free(value);

    /* Incorrect: accessing freed memory */
    return *value;
}
```

After `free(value)`, the program must not access the allocated object through that pointer.

The pointer variable still exists, but the allocated object's lifetime has ended.

## 10.2 AddressSanitizer

AddressSanitizer helps detect various memory-safety errors.

Compile a small C program using:

```bash
gcc -g -O1 -fsanitize=address -fno-omit-frame-pointer \
    test.c -o test
```

Run:

```bash
./test
```

The sanitizer may detect memory-access problems and provide diagnostic information.

## 10.3 UndefinedBehaviorSanitizer

UndefinedBehaviorSanitizer helps identify certain categories of undefined behaviour.

Example:

```bash
gcc -g -O1 -fsanitize=undefined \
    test.c -o test
```

## 10.4 Important Limitations

A clean sanitizer run does not prove a program is defect-free.

Different sanitizers detect different problem categories.

Some bugs may not be triggered during the tested execution.

---

# 11. SQLite Testing Infrastructure 🧰

A database engine needs extensive tests because small defects can affect many applications.

SQLite uses a substantial testing infrastructure.

The official source repository includes test-related material and development tooling.

You should explore the test directory in the exact source checkout you are studying.

## 11.1 Types of Software Tests

| Test category | Purpose |
|---|---|
| Unit test | Verify a small component |
| Integration test | Verify components working together |
| Regression test | Prevent an old defect from returning |
| Stress test | Exercise behaviour under heavy or prolonged activity |
| Fuzz test | Explore unusual inputs |
| Compatibility test | Verify expected behaviour across environments |
| Performance test | Measure performance characteristics |

## 11.2 Unit Testing Example

Suppose you have a function that calculates account balances.

Test its basic behaviour independently.

## 11.3 Integration Testing Example

Test:

```text
Application
    |
SQLite API
    |
Transaction
    |
Database File
```

Verify that all components work together.

## 11.4 Regression Testing Example

Suppose a defect causes an incorrect result when a particular SQL expression is evaluated.

After fixing the defect, write a test that reproduces the original conditions.

The test should fail against the defective implementation and pass against the corrected implementation.

This is the central idea behind regression testing.

---

# 12. What Is Regression Testing? 🔄

Imagine a developer fixes a bug.

Everything appears fine.

Then a later code change accidentally reintroduces the same defect.

This is called a regression.

Regression testing helps detect this problem.

## 12.1 The Regression Cycle

```text
       ORIGINAL BUG
            |
            v
      REPRODUCE BUG
            |
            v
       WRITE TEST
            |
            v
       FIX DEFECT
            |
            v
       RUN TEST
            |
       +----+----+
       |         |
       v         v
     PASS      FAIL
       |         |
       v         v
  VALIDATE     INVESTIGATE
    FIX
       |
       v
  ADD TO TEST SUITE
```

## 12.2 Example

Suppose a function should return the correct number of records.

Original behaviour:

```text
Expected: 5
Actual:   4
```

You create a test that verifies the expected result.

After fixing the issue:

```text
Expected: 5
Actual:   5
```

The test becomes part of the permanent regression suite.

## 12.3 Regression Test Quality

A strong regression test should:

- Reproduce the original conditions.
- Check the actual expected behaviour.
- Avoid unnecessary dependencies.
- Be deterministic where possible.
- Fail for the defect being investigated.
- Pass when the defect is corrected.

---

# 13. Writing a Simple Regression Test in Python 🐍

We will create a small test using Python's built-in `unittest` framework.

Create:

`test_database.py`

```python
import sqlite3
import unittest


class DatabaseTests(unittest.TestCase):

    def setUp(self):
        self.connection = sqlite3.connect(":memory:")

        self.connection.execute("""
            CREATE TABLE accounts (
                id INTEGER PRIMARY KEY,
                balance INTEGER NOT NULL
            )
        """)

        self.connection.execute("""
            INSERT INTO accounts (id, balance)
            VALUES (1, 5000)
        """)

    def test_balance_update(self):
        self.connection.execute("""
            UPDATE accounts
            SET balance = balance - 500
            WHERE id = 1
        """)

        result = self.connection.execute("""
            SELECT balance
            FROM accounts
            WHERE id = 1
        """).fetchone()

        self.assertEqual(result[0], 4500)

    def tearDown(self):
        self.connection.close()


if __name__ == "__main__":
    unittest.main()
```

Execute:

```bash
python -m unittest -v test_database.py
```

Expected:

```text
test_balance_update ... ok

Ran 1 test
OK
```

This is a basic application-level regression test.

It does not test an internal SQLite defect, but it demonstrates the testing principle.

For SQLite engine contributions, you would normally create tests within the project's own test infrastructure and follow its contribution conventions.

---

# 14. Fuzz Testing — Testing the Unexpected 🎲

Imagine a software tester manually writes 100 SQL queries.

Can those 100 queries represent every possible SQL input?

Obviously not.

The number of possible inputs is enormous.

Fuzz testing helps explore unexpected inputs automatically.

## 14.1 What Is Fuzz Testing?

Fuzz testing supplies many generated or mutated inputs to a program and checks for failures.

Possible inputs include:

- Random strings.
- Unusual SQL syntax.
- Very long identifiers.
- Nested expressions.
- Invalid encodings.
- Unusual database contents.
- Boundary values.

## 14.2 Fuzzing Process

```text
       INPUT GENERATOR
              |
              v
        GENERATED INPUT
              |
              v
         SQLITE ENGINE
              |
              v
       EXECUTION MONITOR
              |
       +------+------+
       |             |
       v             v
     NORMAL        FAILURE
       |             |
       v             v
   NEXT INPUT    SAVE CASE
                     |
                     v
                INVESTIGATE
```

## 14.3 Why Fuzzing Matters

Fuzzing may expose:

- Crashes.
- Memory-safety issues.
- Assertion failures.
- Unexpected error handling.
- Incorrect behaviour.
- Rare execution paths.

However, fuzzing does not automatically establish the cause of a failure.

Each finding requires investigation and validation.

## 14.4 Responsible Fuzzing

- Use isolated development environments.
- Avoid testing systems without permission.
- Preserve crash inputs.
- Record exact build configurations.
- Avoid publishing unverified vulnerability claims.
- Follow responsible disclosure practices.

---

# 15. Defect Classification in Database Engines 🧩

Not every database defect has the same root cause.

Classifying a defect helps narrow the investigation.

| Defect category | Example |
|---|---|
| Parsing defect | Valid syntax incorrectly rejected |
| Query-planning defect | Incorrect execution strategy selected |
| Execution defect | Wrong result produced |
| Storage defect | Incorrect page handling |
| Transaction defect | Unexpected transaction behaviour |
| Concurrency defect | Incorrect coordination between connections |
| Memory defect | Invalid memory access |
| Recovery defect | Unexpected recovery behaviour |
| I/O defect | Incorrect file operation handling |
| Compatibility defect | Behaviour differs unexpectedly across supported configurations |

## 15.1 Example: Wrong Query Result

Suppose:

```sql
SELECT SUM(amount)
FROM transactions;
```

returns an unexpected value.

Potential investigation areas:

1. Data contents.
2. Column type and stored values.
3. NULL behaviour.
4. Query semantics.
5. Application conversion.
6. SQLite execution behaviour.

Do not jump directly to the query planner.

A query returning an unexpected result may have nothing to do with query planning.

---

# 16. Root-Cause Analysis — Finding the Actual Cause 🔍

A bug fix is not complete when the symptom disappears.

You must understand the underlying reason.

This is called Root-Cause Analysis (RCA).

## 16.1 Symptom vs Root Cause

Imagine a car stops running.

Symptom:

```text
Car engine stopped.
```

Possible root causes:

- Fuel supply problem.
- Electrical failure.
- Mechanical defect.
- Sensor failure.

Replacing a battery without investigating the actual issue may not solve the problem.

The same principle applies to databases.

## 16.2 Five Whys Technique

Ask why repeatedly until you reach a meaningful underlying cause.

Example:

**Why did the application report a failed update?**

Because the write operation returned a busy-related result.

**Why did it return that result?**

Because another transaction held a conflicting write lock.

**Why was another transaction holding it?**

Because the transaction remained open longer than intended.

**Why was it open for so long?**

Because application processing happened inside the transaction.

**Why was that design used?**

Because transaction boundaries were not separated from unrelated application work.

Now you have an architectural improvement opportunity.

Remember: Five Whys is a reasoning technique, not a requirement to ask exactly five questions.

## 16.3 RCA Report Template

```markdown
# Root Cause Analysis

## 1. Incident Summary

Describe the observed failure.

## 2. Impact

Explain affected functionality.

## 3. Environment

Record SQLite version and configuration.

## 4. Reproduction

Document the minimal reproduction.

## 5. Evidence

Include logs, test outputs and observations.

## 6. Root Cause

Explain the verified underlying cause.

## 7. Resolution

Describe the correction.

## 8. Regression Prevention

Document tests and safeguards.

## 9. Remaining Risks

List unresolved questions.

## 10. Follow-Up

Record future engineering actions.
```

---

# 17. Practical Lab 05 — Build a Defect Investigation Portfolio 🧪

You will now create a small collection of controlled experiments.

## Experiment A — Constraint Violation

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    email TEXT NOT NULL UNIQUE
);

INSERT INTO users (id, email)
VALUES (1, 'user@example.com');

INSERT INTO users (id, email)
VALUES (2, 'user@example.com');
```

Investigate:

- What error occurs?
- Which constraint is violated?
- What result code is returned?
- Does the first row remain present?

## Experiment B — Missing Table

```sql
SELECT *
FROM nonexistent_table;
```

Investigate:

- When is the error detected?
- What does the Python exception report?
- How does the behaviour relate to statement preparation?

## Experiment C — Read-Only Database

Open a database using a read-only connection.

```python
import sqlite3

connection = sqlite3.connect(
    "file:research.db?mode=ro",
    uri=True
)

try:
    connection.execute("""
        CREATE TABLE test_table (
            id INTEGER PRIMARY KEY
        )
    """)

except sqlite3.Error as error:
    print(error)

finally:
    connection.close()
```

Investigate:

- Why does the write fail?
- What does read-only mode mean?
- How does connection configuration affect behaviour?

## Experiment D — Transaction Rollback

```python
import sqlite3

connection = sqlite3.connect("rollback_lab.db")

connection.execute("""
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY,
    quantity INTEGER
)
""")

connection.execute("""
INSERT OR REPLACE INTO products
(id, quantity)
VALUES (1, 10)
""")

connection.commit()

try:
    connection.execute("BEGIN")

    connection.execute("""
        UPDATE products
        SET quantity = 0
        WHERE id = 1
    """)

    raise RuntimeError("Simulated application failure")

except RuntimeError:
    connection.rollback()

result = connection.execute("""
SELECT quantity
FROM products
WHERE id = 1
""").fetchone()

print(result)

connection.close()
```

Expected result:

```text
(10,)
```

The experiment demonstrates transaction rollback after an application-side exception.

---

# 18. How to Investigate an Actual SQLite Source Defect 🔬

Now we connect the skills from Module 01 and Module 02.

Suppose you discover a potential SQLite defect.

Follow this workflow.

## Phase 1 — Establish the Baseline

Record:

- Source version.
- Operating system.
- Compiler.
- Build flags.
- Compile-time options.
- Runtime configuration.

## Phase 2 — Reproduce

Create a minimal example.

Run it repeatedly if the issue is intermittent.

## Phase 3 — Investigate

Identify the relevant subsystem.

Possible areas:

```text
SQL Parsing
     |
     v
Query Planning
     |
     v
VDBE Execution
     |
     v
B-tree Operations
     |
     v
Pager
     |
     v
VFS
```

This is a subsystem map, not a guarantee that every defect belongs to exactly one component.

## Phase 4 — Debug

Use appropriate tools:

- GDB.
- LLDB.
- AddressSanitizer.
- UndefinedBehaviorSanitizer.
- Logs.
- Source-level instrumentation.

## Phase 5 — Create a Regression Test

Preserve the conditions that reproduce the defect.

## Phase 6 — Investigate a Fix

Understand the implementation and surrounding invariants before changing code.

## Phase 7 — Validate

Run:

- The original reproduction.
- The new regression test.
- Relevant existing tests.
- Additional tests around the affected functionality.

## Phase 8 — Document

Prepare an evidence-based technical report.

---

# 19. Engineering Ethics and Responsible Disclosure 🛡️

Source-code investigation sometimes reveals security-sensitive defects.

You must handle them responsibly.

### Do

- Investigate only systems you own or are authorised to test.
- Preserve evidence.
- Avoid exposing user data.
- Follow the project's security reporting process.
- Communicate privately where required.
- Give maintainers enough information to reproduce the issue.

### Do Not

- Publish unverified vulnerability claims.
- Share sensitive exploit details irresponsibly.
- Test production systems without permission.
- Modify databases containing valuable user data.
- Present a theoretical possibility as a confirmed vulnerability.

Professional engineering includes responsibility, not just technical skill.

---

# 20. SQLite Official Testing and Contribution Research 🌍

SQLite is an established open-source database project with its own development processes.

Official resources:

- [SQLite Source Repository](https://sqlite.org/src/?utm_source=chatgpt.com)
- [SQLite Documentation](https://sqlite.org/docs.html?utm_source=chatgpt.com)
- [SQLite Forum](https://sqlite.org/forum/?utm_source=chatgpt.com)

SQLite's official repository uses Fossil.

Do not assume that contributing to SQLite follows the same GitHub pull-request process used by many other projects.

Before proposing a change:

1. Read the project's current contribution guidance.
2. Understand the official source repository workflow.
3. Search existing discussions.
4. Investigate whether the issue is already known.
5. Prepare a reproducible example.
6. Follow the project's preferred communication process.

---

# 21. Connecting Defect Investigation With DHritii Companion OS 📱

Now let's apply these skills to a real engineering context.

Your DHritii Companion OS project uses database-backed application workflows.

Imagine the local database occasionally fails to save a learning-progress update.

Potential causes:

- Application transaction remains open.
- Database connection is improperly managed.
- Two operations conflict.
- An exception occurs before commit.
- A migration changes the expected schema.
- The application accesses an unexpected database path.

Instead of guessing, create an investigation plan.

## DHritii Defect Investigation Flow

```text
        USER REPORTS ISSUE
                |
                v
       COLLECT APPLICATION LOGS
                |
                v
       IDENTIFY DATABASE OPERATION
                |
                v
        REPRODUCE IN ISOLATION
                |
                v
       INSPECT TRANSACTION STATE
                |
                v
       VERIFY DATABASE CONTENTS
                |
                v
        IDENTIFY ROOT CAUSE
                |
                v
        ADD REGRESSION TEST
                |
                v
         VALIDATE THE FIX
```

## Proposed Project

**DHritii SQLite Reliability Test Suite** 🧪

Potential components:

| Component | Responsibility |
|---|---|
| Database test runner | Execute repeatable database tests |
| Transaction test suite | Verify commit and rollback |
| Concurrency tests | Investigate lock behaviour |
| Migration tests | Validate schema transitions |
| Error collector | Record SQLite error information |
| Regression suite | Prevent previously fixed defects |
| Research reporter | Generate investigation reports |

This is a proposed engineering project, not an existing verified feature of DHritii.

---

# 22. Common Beginner Mistakes 🚨

Avoid these mistakes during source-code debugging.

| Mistake | Better approach |
|---|---|
| Blaming SQLite immediately | Investigate application and database behaviour |
| Changing many things together | Change one relevant variable at a time |
| Ignoring the SQLite version | Record exact version |
| Testing only once | Repeat when appropriate |
| Debugging the full application first | Create an MRE |
| Ignoring error codes | Record primary and extended codes |
| Fixing symptoms only | Perform root-cause analysis |
| Not writing regression tests | Preserve the original failure |
| Assuming sanitizer success proves correctness | Use multiple forms of evidence |
| Making unverified source changes | Establish expected invariants first |

---

# 23. AKTU and GATE Knowledge Bridge 🎓

## Important Questions

1. Define a software bug.
2. Differentiate error, defect and failure.
3. What is bug reproduction?
4. What is a minimal reproducible example?
5. Explain the scientific method of debugging.
6. What is regression testing?
7. Explain unit testing and integration testing.
8. What is fuzz testing?
9. Differentiate `SQLITE_BUSY` and `SQLITE_LOCKED`.
10. What is root-cause analysis?
11. Explain the Five Whys technique.
12. What is a breakpoint?
13. What is the purpose of GDB?
14. Explain AddressSanitizer.
15. Why is version information important in debugging?

## Advanced Questions

1. Why is an MRE valuable in open-source development?
2. How can transaction timing influence database failures?
3. Why is a regression test important after fixing a defect?
4. How can fuzz testing identify unexpected execution paths?
5. Why is an error message insufficient to establish root cause?
6. How would you investigate a potential VDBE defect?
7. How would you distinguish an application bug from a database-engine bug?

---

# 24. Module 02 Knowledge Check 🧠

### Question 1

What is the main purpose of a minimal reproducible example?

A. Increase program complexity  
B. Reproduce a problem with minimal unrelated code  
C. Replace source-code documentation  
D. Improve database storage capacity  

**Answer: B.** 🧩

### Question 2

What is regression testing?

A. Testing only database performance  
B. Testing whether previously corrected defects have returned  
C. Deleting old tests  
D. Reinstalling SQLite  

**Answer: B.** 🔄

### Question 3

Which tool is commonly used to debug C programs on Linux?

A. GDB  
B. SQL  
C. HTML  
D. CSS  

**Answer: A.** 🐛

### Question 4

What does fuzz testing do?

A. Automatically generates or mutates inputs to explore behaviour  
B. Automatically repairs all defects  
C. Compresses database files  
D. Removes database indexes  

**Answer: A.** 🎲

### Question 5

What is root-cause analysis?

A. Hiding an error  
B. Restarting the application  
C. Identifying the underlying cause of a problem  
D. Deleting the test database  

**Answer: C.** 🔍

---

# 25. Final Engineering Assignment 🏆

## Project: SQLite Defect Investigation Laboratory

### Objective

Create a small research environment that demonstrates your ability to investigate database defects systematically.

### Required Work

**Part A — Reproduction**

- Create at least three controlled failure scenarios.
- Record environment details.
- Document exact reproduction steps.

**Part B — Debugging**

- Investigate relevant error codes.
- Use debugging tools for at least one C program.
- Record the call stack or diagnostic evidence where applicable.

**Part C — Testing**

- Write regression tests for your controlled application-level defects.
- Verify that the tests detect the intended behaviour.

**Part D — Research**

- Select one SQLite subsystem.
- Investigate its source code.
- Document relevant functions and data structures.

**Part E — Reporting**

Prepare:

```text
sqlite-defect-lab/
|
+-- experiments/
|   +-- locking.md
|   +-- constraints.md
|   +-- transactions.md
|
+-- tests/
|   +-- test_database.py
|
+-- research/
|   +-- source-investigation.md
|
+-- reports/
|   +-- defect-investigation-report.md
|
+-- README.md
```

### Proposed Assessment

| Area | Weight |
|---|---:|
| Reproduction quality | 20% |
| Debugging methodology | 20% |
| Regression tests | 20% |
| Source investigation | 20% |
| Technical documentation | 10% |
| Engineering reasoning | 10% |
| **Total** | **100%** |

---

# 26. Module 02 Mastery Checklist 🏅

- [ ] Explain bug, error, defect and failure.
- [ ] Understand reproducibility.
- [ ] Write a structured bug report.
- [ ] Create a minimal reproducible example.
- [ ] Apply the scientific debugging method.
- [ ] Understand SQLite primary result codes.
- [ ] Distinguish BUSY and LOCKED.
- [ ] Use Python to capture SQLite errors.
- [ ] Understand GDB fundamentals.
- [ ] Understand breakpoints and call stacks.
- [ ] Understand memory debugging.
- [ ] Use a sanitizer on a small C program.
- [ ] Explain unit and integration testing.
- [ ] Understand regression testing.
- [ ] Write a simple regression test.
- [ ] Explain fuzz testing.
- [ ] Perform basic root-cause analysis.
- [ ] Document a controlled investigation.
- [ ] Understand responsible defect disclosure.

---

# 27. Knowledge Bridge to Module 03 🚀

Bhai, ab tum ek important engineering skill develop kar chuke ho. 🥹

Tumne seekha:

- Bug report kaise understand karte hain.
- Problem reproduce kaise karte hain.
- Minimal test case kaise banate hain.
- C programs debug kaise karte hain.
- Regression tests kaise likhte hain.
- Root cause kaise investigate karte hain.

Lekin ek aur interesting challenge baaki hai. 😏

**What if SQLite works correctly, but its performance is not good enough for a particular workload?**

For example:

- Query execution slow hai.
- Database file unexpectedly large ho rahi hai.
- WAL growth ho raha hai.
- Memory consumption increase ho raha hai.
- A particular workload performs poorly.

Kya tum evidence ke saath performance investigate kar sakte ho?

That is our next mission.

## Next Module

**SQLite L6 — Module 03: Performance Research, Benchmarking and Experimental Engineering** 📊

We will explore:

1. Benchmark design.
2. Workload generation.
3. Performance measurement.
4. Query execution analysis.
5. Memory and storage behaviour.
6. Controlled experiments.
7. Statistical interpretation.
8. Research reports.
9. Performance regression investigation.

---

# FINAL MESSAGE ❤️

Remember one thing:

**Professional engineers do not simply say, "It doesn't work." They explain exactly what failed, under which conditions, why it failed and how they verified the correction.** 🧠

A bug is not just a problem.

It is an opportunity to understand a system more deeply. 🔬

Aur haan, debugging ke time computer ko gaali dene se pehle logs check kar lena. 😂💻

**Observe → Reproduce → Investigate → Verify → Test → Document.** 🚀

## SQLITE L6 — MODULE 02 LEARNING MATERIAL COMPLETE 🎉
