# Module 02 — Bug Reproduction, Regression Testing, Benchmarking and Patch Development 🐛

**Subject:** Database Management Systems & Database Engineering  
**Technology:** PostgreSQL  
**Tier:** A — Deep Engineering  
**Mastery Level:** L6 — Innovate  
**Module:** 02 of 03  
**Filename:** `02-bug-reproduction-regression-testing-benchmarking-and-patch-development.md`

---

# 1. Welcome to the Bug Investigation Laboratory! 🧪

Imagine that you are using a calculator.

You enter:

```text
25 + 15
```

The calculator displays:

```text
40
```

Perfect! 😎

Now imagine entering:

```text
25 + 15
```

And the calculator displays:

```text
45
```

Something is wrong.

But before declaring the calculator defective, we should ask:

- Did we enter the correct numbers?
- Is the calculator configured correctly?
- Is there a problem with the display?
- Can we reproduce the result?
- Does the problem happen every time?
- Does it happen with other inputs?

This is exactly how software engineers investigate bugs.

A software defect is not established merely because something looks strange.

We need evidence.

## Our mission in this module

We will learn how to:

1. Understand software defects.
2. Distinguish bugs from expected behaviour.
3. Reproduce reported problems.
4. Create minimal reproducible examples.
5. Investigate PostgreSQL regression tests.
6. Debug PostgreSQL using GDB.
7. Understand assertions and sanitizers.
8. Design reliable benchmarks.
9. Identify performance regressions.
10. Develop and validate experimental patches.

By the end, you should be able to investigate a technical problem systematically and prepare a change that another engineer can review. 🔬

---

# 2. What Exactly Is a Software Bug? 🐛

A software bug is a defect that causes a program to behave incorrectly relative to its intended or specified behaviour.

Let's understand this through examples.

## Example A — Incorrect result

Expected:

```text
10 + 20 = 30
```

Actual:

```text
10 + 20 = 35
```

This is a correctness problem.

## Example B — Unexpected error

Expected:

```text
Database connection successful
```

Actual:

```text
Connection refused
```

This may indicate a configuration, availability or networking problem.

It is not automatically a PostgreSQL software defect.

## Example C — Performance regression

Before an upgrade:

```text
Query latency: 100 ms
```

After an upgrade:

```text
Query latency: 900 ms
```

The query became slower.

This is a potential performance regression.

But we still need to investigate whether the cause is:

- A changed query plan.
- Different statistics.
- Configuration differences.
- A workload change.
- Hardware differences.
- An actual software defect.

## Example D — Data integrity problem

Suppose a banking application expects a transaction to preserve an account's balance correctly.

If the system loses or duplicates an operation under a particular failure condition, that is potentially a serious correctness defect.

Database bugs can affect far more than query speed.

They can affect:

- Data integrity.
- Transaction correctness.
- Concurrency.
- Recovery.
- Replication.
- Security.
- Availability.

---

# 3. The Bug Detective's Classification Board 🕵️

Not all bugs are the same.

Understanding the category helps select the right investigation method.

| Defect category | Meaning | Example |
|---|---|---|
| Functional bug | Feature behaves incorrectly | Wrong query result |
| Performance regression | Previously acceptable performance becomes worse | Query becomes significantly slower |
| Concurrency bug | Incorrect behaviour under concurrent activity | Race condition |
| Memory bug | Incorrect memory handling | Invalid memory access |
| Crash bug | Process terminates unexpectedly | Backend crash |
| Data-integrity bug | Stored data becomes incorrect | Incorrect transaction result |
| Recovery bug | Failure recovery behaves incorrectly | Incomplete recovery |
| Compatibility bug | Behaviour changes unexpectedly across environments | Platform-specific failure |
| Security bug | A security guarantee is violated | Unauthorised access |

A single incident may involve more than one category.

For example, a concurrency bug may eventually cause a data-integrity problem.

## 3.1 Symptom versus root cause

Imagine:

```text
Application reports timeout.
```

That is a symptom.

Possible causes include:

```text
                  TIMEOUT
                     │
          ┌──────────┼──────────┐
          ▼          ▼          ▼
       Locking     Slow I/O   CPU pressure
          │          │          │
          ▼          ▼          ▼
       Blocking    Storage    Expensive
       session     latency    computation
```

The timeout itself does not tell us which cause is responsible.

A professional investigation must move from symptoms to evidence and then to a defensible explanation.

---

# 4. Bug Report, Reproduction and Root Cause Are Different Things 🧠

These three terms are important.

## 4.1 Bug report

A bug report describes unexpected behaviour.

Example:

```text
Title:
Query returns an unexpected result after upgrade.

Environment:
PostgreSQL version A → PostgreSQL version B.

Expected:
The query returns 10 rows.

Actual:
The query returns 8 rows.
```

This is a useful starting point.

But it is not yet a complete investigation.

## 4.2 Reproduction

Reproduction means creating conditions that allow the reported behaviour to happen again.

For example:

```sql
CREATE TABLE reproduction_students (
    id INTEGER PRIMARY KEY,
    marks INTEGER
);

INSERT INTO reproduction_students
VALUES
    (1, 90),
    (2, 80),
    (3, 70);

SELECT *
FROM reproduction_students
WHERE marks >= 80;
```

A reproducible example should describe the setup, commands and observed result.

## 4.3 Root cause

The root cause is the underlying mechanism responsible for the defect.

For example:

```text
Symptom:
Unexpected query result.

Reproduction:
A particular query consistently returns incorrect rows.

Investigation:
A specific implementation path mishandles a particular condition.

Root cause:
An incorrect condition in the implementation.

Proposed correction:
Fix the condition and add a regression test.
```

This is only an illustrative scenario, not a claim about a real PostgreSQL defect.

### The important distinction

```text
BUG REPORT
    │
    ▼
REPRODUCIBLE EXAMPLE
    │
    ▼
TECHNICAL INVESTIGATION
    │
    ▼
ROOT CAUSE
    │
    ▼
VERIFIED CORRECTION
```

Never skip directly from a bug report to a code modification.

---

# 5. The Scientific Method for Software Debugging 🔬

Software debugging has a strong connection to scientific investigation.

Scientists do not normally change several experimental conditions randomly and then declare that they discovered the cause.

They form hypotheses, control conditions, perform experiments and record results.

We will follow the same method.

## Step 1 — Observe

Record exactly what happened.

```text
Expected:
10 rows

Actual:
8 rows
```

## Step 2 — Ask a question

Why did the result differ?

## Step 3 — Form a hypothesis

Possible hypothesis:

The query execution path behaves differently for a particular data distribution.

This is only a hypothesis.

## Step 4 — Design an experiment

Create a controlled dataset and run the query.

## Step 5 — Collect evidence

Record:

- SQL.
- Dataset.
- PostgreSQL version.
- Configuration.
- Execution plan.
- Actual result.
- Error messages.

## Step 6 — Evaluate the hypothesis

Does the evidence support it?

If not, revise the hypothesis.

## Step 7 — Document the conclusion

Explain what was established and what remains unknown.

### Visual model

```text
          OBSERVATION
               │
               ▼
           QUESTION
               │
               ▼
          HYPOTHESIS
               │
               ▼
           EXPERIMENT
               │
               ▼
            EVIDENCE
               │
               ▼
           EVALUATION
               │
          ┌────┴────┐
          ▼         ▼
       SUPPORTED  NOT SUPPORTED
          │         │
          ▼         ▼
       CONCLUSION  REVISE
```

This method prevents random debugging.

---

# 6. Minimal Reproducible Examples — The Most Important Debugging Skill 🎯

Imagine someone reports:

"My database query is broken."

They send you:

- A 50 GB database.
- 40 application services.
- 300 tables.
- Thousands of SQL statements.
- A screenshot of an error.

Where should you begin?

You should try to reduce the problem.

A **Minimal Reproducible Example**, often called an MRE, is the smallest practical setup that demonstrates the problem.

## 6.1 Why minimise a problem?

Consider this complicated situation:

```text
Application
    │
    ├── Authentication
    ├── API Gateway
    ├── 12 Services
    ├── 300 Tables
    ├── 50 Triggers
    ├── 20 Extensions
    └── PostgreSQL
```

Perhaps the actual problem requires only:

```text
One table
    │
    ▼
Three rows
    │
    ▼
One query
    │
    ▼
Unexpected result
```

The smaller example is easier to:

- Understand.
- Reproduce.
- Debug.
- Share.
- Test.
- Review.

## 6.2 A simple example

Suppose someone reports that a particular SQL expression produces an unexpected result.

A poor report:

```text
My database is behaving strangely.
```

A better report:

```sql
SELECT
    NULL = NULL;
```

Expected conceptual result:

```text
UNKNOWN
```

Actual PostgreSQL result:

```text
NULL
```

Here, the behaviour is actually expected SQL NULL semantics, not a PostgreSQL bug.

This example teaches an important lesson:

**Understanding the specification is part of debugging.**

## 6.3 MRE construction process

```text
COMPLICATED SYSTEM
       │
       ▼
REMOVE UNRELATED COMPONENTS
       │
       ▼
REDUCE DATASET
       │
       ▼
REDUCE SQL STATEMENTS
       │
       ▼
PRESERVE THE FAILURE
       │
       ▼
MINIMAL REPRODUCIBLE EXAMPLE
```

## 6.4 What should an MRE contain?

A useful reproduction report contains:

1. PostgreSQL version.
2. Operating system.
3. Relevant configuration.
4. Required extensions.
5. Table definitions.
6. Minimal sample data.
7. Exact SQL statement.
8. Expected output.
9. Actual output.
10. Exact execution steps.

Avoid including:

- Unnecessary personal data.
- Passwords.
- Private production records.
- Unrelated application secrets.
- Unnecessary infrastructure details.

---

# 7. Your First PostgreSQL Reproduction Laboratory 🧪

Let's create a small experiment.

We will use a disposable database or isolated development cluster.

## 7.1 Create the table

```sql
CREATE TABLE bug_lab_students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    marks INTEGER
);
```

## 7.2 Insert controlled data

```sql
INSERT INTO bug_lab_students
VALUES
    (1, 'Aarav', 95),
    (2, 'Riya', 80),
    (3, 'Kabir', 70),
    (4, 'Meera', NULL);
```

## 7.3 Execute the query

```sql
SELECT *
FROM bug_lab_students
WHERE marks >= 80;
```

Expected qualifying rows:

```text
Aarav
Riya
```

## 7.4 Change one condition

```sql
SELECT *
FROM bug_lab_students
WHERE marks >= 80
   OR marks IS NULL;
```

Expected qualifying rows:

```text
Aarav
Riya
Meera
```

## 7.5 Create an experiment record

```text
Experiment ID: BUGLAB-001

PostgreSQL Version:

Dataset:

SQL:

Expected Result:

Actual Result:

Reproduction Status:

Conclusion:
```

The purpose is not to manufacture a bug.

The purpose is to practise controlled experiments and accurate result recording.

---

# 8. What Is Regression Testing? 🔁

Imagine you repair the calculator's addition problem.

Now:

```text
25 + 15 = 40
```

Great!

But while fixing addition, you accidentally break subtraction.

```text
25 - 15 = 15
```

Oops. 😭

The original defect was fixed, but another feature was broken.

This is called a regression.

A regression occurs when a software change unintentionally breaks previously working behaviour.

## 8.1 Regression testing

Regression testing checks whether previously working behaviour still works after a change.

For example:

Before modification:

```text
Addition: PASS
Subtraction: PASS
Multiplication: PASS
Division: PASS
```

After modification:

```text
Addition: PASS
Subtraction: FAIL
Multiplication: PASS
Division: PASS
```

The new change introduced a regression.

## 8.2 Why regression testing matters in databases

A database engine has many interconnected subsystems.

A small implementation change may affect:

- Query parsing.
- Query planning.
- Execution.
- Transactions.
- Indexes.
- Storage.
- WAL.
- Recovery.
- Replication.
- Concurrency.

A change that fixes one issue must not silently damage another feature.

## 8.3 Regression test lifecycle

```text
        DEFECT DISCOVERED
                │
                ▼
       CREATE REPRODUCTION
                │
                ▼
       WRITE REGRESSION TEST
                │
                ▼
       VERIFY TEST DETECTS BUG
                │
                ▼
          IMPLEMENT FIX
                │
                ▼
         RUN REGRESSION TEST
                │
                ▼
         RUN RELATED TESTS
                │
                ▼
          REVIEW RESULTS
```

The strongest approach is to write a test that fails before the correction and passes after it.

That demonstrates that the test actually detects the defect.

---

# 9. PostgreSQL Testing Infrastructure 🧪

PostgreSQL maintains a substantial testing infrastructure.

You will encounter several important testing approaches.

## 9.1 Regression tests

Regression tests verify expected behaviour.

PostgreSQL uses SQL test files and expected-output files in its regression testing infrastructure.

Important areas include:

```text
src/test/regress/
```

You will find:

- SQL test inputs.
- Expected output files.
- Test configuration.
- Supporting test infrastructure.

A simplified structure:

```text
regression test
      │
      ▼
execute SQL
      │
      ▼
capture output
      │
      ▼
compare with expected output
      │
      ▼
PASS / FAIL
```

Actual PostgreSQL regression testing includes details such as output filtering, test scheduling and environment-specific handling.

## 9.2 Isolation tests

Some database problems appear only when multiple sessions execute operations concurrently.

A normal single-session test may not reproduce them.

This is where isolation testing becomes useful.

Important directory:

```text
src/test/isolation/
```

Isolation tests can describe concurrent sessions and their operation schedules.

For example:

```text
SESSION A                  SESSION B
    │                          │
BEGIN                          │
    │                          │
UPDATE ROW                     │
    │                          │
                             BEGIN
                                │
                           UPDATE ROW
                                │
                          WAIT FOR LOCK
    │                          │
COMMIT                         │
                               │
                         CONTINUE
```

The test can examine the resulting behaviour and verify concurrency properties.

## 9.3 TAP tests

PostgreSQL also uses TAP-based testing infrastructure.

TAP stands for Test Anything Protocol.

It supports tests that involve more than simple SQL output comparison.

For example, tests may need to:

- Start server processes.
- Create clusters.
- Control multiple sessions.
- Verify process behaviour.
- Examine server state.
- Test replication-related behaviour.

Important area:

```text
src/test/modules/
```

You will explore these mechanisms more deeply as your investigation progresses.

## 9.4 Test categories

| Test type | Main purpose |
|---|---|
| Regression test | Verify expected SQL behaviour |
| Isolation test | Verify concurrent behaviour |
| TAP test | Test more complex system behaviour |
| Unit-oriented test | Test a focused component where supported |
| Performance test | Measure workload behaviour |
| Integration test | Verify interactions between components |

Not every PostgreSQL subsystem uses every testing style.

---

# 10. Running PostgreSQL Regression Tests 🛠️

You built PostgreSQL from source in Module 01.

Now let's use that build for testing.

Enter your source repository:

```bash
cd ~/postgres
```

Run the standard regression suite:

```bash
make check
```

This runs the basic regression testing workflow for the build.

The test system uses a temporary test environment rather than requiring you to run tests against your valuable existing database.

## 10.1 What does a passing test mean?

It means the relevant test passed under the tested conditions.

It does not mean:

- Every possible SQL statement is correct.
- Every platform is supported by the tested result.
- Every concurrency schedule has been tested.
- No performance regression exists.
- Every bug has been eliminated.

Testing reduces uncertainty; it does not prove the absence of every defect.

## 10.2 What if a test fails?

Do not immediately change source code.

First determine:

1. Which test failed?
2. Was the failure reproducible?
3. Is the failure related to your environment?
4. Is the failure caused by a source change?
5. Is the expected output outdated?
6. Is there an unrelated dependency issue?
7. Is the test itself failing for a known reason?

A test failure is evidence that something requires investigation.

It is not automatically proof that the PostgreSQL implementation is defective.

---

# 11. Understanding Expected Output Files 📄

Regression testing often compares actual output with expected output.

Imagine a test file:

```sql
SELECT 1 + 2;
```

Expected output might look conceptually like:

```text
 ?column?
----------
        3
```

If the actual result differs, the test system reports a mismatch.

This is useful because it allows developers to detect unexpected changes.

## Why expected output must be reviewed carefully

Suppose a change intentionally alters a command's output.

The expected output may need updating.

But blindly replacing expected output with actual output is dangerous.

You might accidentally approve a defect.

Always ask:

- Is the new behaviour intended?
- Does it match documented semantics?
- Is the change justified?
- Are related tests correct?
- Does the output difference expose a problem?

Expected output is a verification artifact, not an automatic truth generator.

---

# 12. Understanding Debugging — From Reading Code to Watching It Run 🐛

In Module 01, you learned how to read PostgreSQL's C implementation.

Now we will inspect its execution.

This is where debugging becomes powerful.

Imagine reading a recipe.

You understand the instructions, but you still do not know exactly what happened while someone prepared the dish.

A debugger lets you observe execution step by step.

## 12.1 What is a debugger?

A debugger is a tool that allows developers to inspect a running program.

It can help answer:

- Which function is executing?
- What values do variables contain?
- Which function called this function?
- Which branch was taken?
- Where did execution fail?
- What happened immediately before a crash?

## 12.2 What is a breakpoint?

A breakpoint tells the debugger to pause execution at a particular location.

Example:

```gdb
break function_name
```

When execution reaches the breakpoint, GDB pauses the program.

You can then inspect the current state.

## 12.3 What is stepping?

Stepping means advancing execution in controlled increments.

| Command | Purpose |
|---|---|
| `next` | Execute the next source line without stepping into a call |
| `step` | Enter a function call |
| `continue` | Resume until the next breakpoint or stop |
| `finish` | Run until the current function returns |
| `backtrace` | Show the call stack |
| `print` | Inspect a variable or expression |

## 12.4 What is a call stack?

Imagine a chain of function calls:

```text
main()
  │
  ▼
process_query()
  │
  ▼
execute_statement()
  │
  ▼
perform_operation()
```

If an error occurs inside `perform_operation()`, the call stack helps show how execution reached that point.

This is extremely useful when debugging complex software.

---

# 13. GDB — Your First Real Debugging Tool 🔍

GDB is the GNU Debugger.

It is widely used for debugging C and C++ programs.

## 13.1 Start GDB with PostgreSQL

For your isolated development environment:

```bash
gdb --args \
    "$HOME/opt/postgresql-source/bin/postgres" \
    -D "$HOME/pg-source-lab/data" \
    -p 55432
```

Inside GDB:

```gdb
run
```

The server starts under debugger control.

Remember that PostgreSQL is process-based.

The postmaster and client backend processes are separate processes.

A breakpoint in the postmaster does not automatically inspect every backend.

You may need to attach to the appropriate backend or configure process-following behaviour.

For initial debugging, use a controlled test environment and understand which process you are examining.

## 13.2 Set a breakpoint

```gdb
break function_name
```

Replace the placeholder with a real function symbol from the debug build.

## 13.3 Start or continue execution

```gdb
continue
```

## 13.4 Inspect the call stack

```gdb
backtrace
```

## 13.5 Inspect variables

```gdb
print variable_name
```

## 13.6 Move through execution

```gdb
next
```

```gdb
step
```

## 13.7 Exit

```gdb
quit
```

You may be asked whether to terminate the debugged process.

Choose deliberately, especially if you are investigating a running server.

---

# 14. Understanding Assertions and Debug Builds 🧠

A complex program contains assumptions.

For example:

```c
if (student_count < 0)
{
    report_error();
}
```

A developer may also add an assertion:

```c
Assert(student_count >= 0);
```

An assertion checks whether an internal assumption holds.

If the assumption is violated in a build where assertions are enabled, the program can report the failed assertion.

## 14.1 Why assertions are useful

They help identify:

- Unexpected internal state.
- Broken invariants.
- Incorrect assumptions.
- Implementation mistakes.
- Unexpected control flow.

## 14.2 Assertions versus normal error handling

These are not interchangeable.

| Assertion | Error handling |
|---|---|
| Checks an internal assumption | Handles an expected or reportable failure |
| Often intended for development diagnostics | Part of program behaviour |
| May terminate execution when violated | May return an error or abort an operation |
| Helps detect programming mistakes | Handles conditions the program must respond to |

PostgreSQL has its own error-reporting and assertion mechanisms.

Do not replace proper error handling with assertions.

## 14.3 Why use `--enable-cassert`?

It enables assertion checks in the development build.

This can reveal problems that ordinary builds do not expose.

It is useful for debugging and testing, but it can affect performance.

---

# 15. Memory Debugging and Sanitizers 🧬

C gives developers considerable control over memory.

That power comes with responsibility.

A programming error can cause:

- Invalid memory access.
- Use-after-free.
- Buffer overflow.
- Memory leaks.
- Uninitialised memory usage.

Let's understand some common categories.

## 15.1 Memory leak

A program allocates memory but fails to release it when no longer needed.

```text
Allocate memory
      │
      ▼
Use memory
      │
      ▼
Forget to release
      │
      ▼
Memory remains allocated
```

If repeated, this may increase memory consumption.

## 15.2 Use-after-free

A program accesses memory after it has been released.

Conceptually:

```text
Allocate object
      │
      ▼
Use object
      │
      ▼
Free object
      │
      ▼
Use same object again
      │
      ▼
INVALID ACCESS
```

## 15.3 Buffer overflow

A program writes beyond the valid boundary of a memory buffer.

This can corrupt other memory and potentially create security vulnerabilities.

## 15.4 Sanitizers

Compiler sanitizers can detect certain classes of programming errors.

Examples include:

- AddressSanitizer.
- UndefinedBehaviorSanitizer.
- MemorySanitizer, where supported by the toolchain and environment.

They are not magic detectors for every defect.

Their usefulness depends on compiler support, build configuration, runtime conditions and the class of error.

For PostgreSQL, sanitizer builds may require project-specific configuration and careful validation.

Do not assume that enabling a sanitizer automatically makes the entire PostgreSQL test suite compatible with every environment.

---

# 16. Performance Regression — When Correct Code Becomes Slower 📉

A change can be functionally correct but still make software worse.

Imagine:

Before a code change:

```text
Query latency = 100 ms
```

After a code change:

```text
Query latency = 500 ms
```

The query still returns the correct rows.

But performance has degraded.

This is a performance regression.

## 16.1 Why performance regressions matter

They can cause:

- Increased infrastructure cost.
- Lower throughput.
- Poor application response times.
- Higher CPU utilisation.
- More storage activity.
- Increased queueing.
- Reduced concurrency capacity.

In a database engine, even a small per-query slowdown can become important when the query executes millions of times.

## 16.2 Three types of performance comparison

### Latency

How long does an operation take?

```text
Before: 100 ms
After:  150 ms
```

### Throughput

How many operations can the system complete per unit of time?

```text
Before: 5,000 transactions/sec
After:  4,000 transactions/sec
```

### Resource consumption

How much CPU, memory or I/O does the workload require?

```text
Before: 40% CPU
After:  75% CPU
```

A good performance investigation considers all three.

---

# 17. Benchmark Engineering — Measuring Performance Correctly 📊

A benchmark is a controlled experiment designed to measure system behaviour under a specified workload.

Imagine comparing two runners.

Runner A runs on a flat road.

Runner B runs uphill.

You cannot fairly conclude that Runner B is slower without accounting for the different conditions.

The same principle applies to database benchmarking.

## 17.1 Benchmark variables

A meaningful comparison should control:

- PostgreSQL version.
- Hardware.
- Operating system.
- Dataset.
- Schema.
- Indexes.
- Configuration.
- Workload.
- Concurrency.
- Cache state.
- Test duration.
- Background activity.

Not every variable can always be held perfectly constant, but differences must be documented.

## 17.2 Baseline and candidate

Suppose we are evaluating a code change.

```text
BASELINE BUILD
     │
     ▼
Run benchmark
     │
     ▼
Record measurements
     │
     ▼
CANDIDATE BUILD
     │
     ▼
Run same benchmark
     │
     ▼
Record measurements
     │
     ▼
COMPARE RESULTS
```

The baseline is the reference implementation.

The candidate is the implementation being evaluated.

## 17.3 Example benchmark table

The following values are illustrative.

| Metric | Baseline | Candidate |
|---|---:|---:|
| Average latency | 100 ms | 120 ms |
| p95 latency | 150 ms | 190 ms |
| Throughput | 5,000 TPS | 4,300 TPS |
| CPU utilisation | 55% | 65% |

The candidate is slower in this hypothetical experiment.

But before concluding that the code change caused the regression, repeat the experiment and investigate measurement variability.

---

# 18. Understanding Latency Percentiles 🎯

Average latency does not tell the whole story.

Imagine these request times:

```text
10 ms
11 ms
12 ms
13 ms
14 ms
15 ms
16 ms
17 ms
18 ms
500 ms
```

The average is affected by the slow request.

Percentiles provide another view.

## 18.1 p50

The 50th percentile is the median.

Approximately half the observations are at or below this value.

## 18.2 p95

The 95th percentile represents a latency threshold at or below which approximately 95% of observations fall.

## 18.3 p99

The 99th percentile focuses on the slowest tail of the observed distribution.

These metrics are useful because production users may experience slow requests even when the average looks healthy.

### Visual intuition

```text
FAST REQUESTS                       SLOW REQUESTS
     │                                    │
     ▼                                    ▼
[10][11][12][13][14][15][16][17][18][500]
                              └──── Tail ────┘
```

The long tail matters.

Averages can hide it.

---

# 19. Benchmarking PostgreSQL with pgbench ⚙️

`pgbench` is PostgreSQL's benchmarking utility.

It can generate database workloads and measure transaction throughput and latency.

## 19.1 Initialise benchmark data

On your isolated development server:

```bash
"$HOME/opt/postgresql-source/bin/pgbench" \
    -p 55432 \
    -i \
    postgres
```

This initialises the standard pgbench benchmark schema.

Use a disposable database because initialisation creates or replaces benchmark tables.

## 19.2 Run a simple benchmark

```bash
"$HOME/opt/postgresql-source/bin/pgbench" \
    -p 55432 \
    -c 2 \
    -j 1 \
    -T 30 \
    postgres
```

Understand the options:

| Option | Meaning |
|---|---|
| `-p 55432` | Server port |
| `-c 2` | Number of concurrent clients |
| `-j 1` | Number of worker threads |
| `-T 30` | Benchmark duration in seconds |
| Database name | Target database |

The exact output depends on your hardware, configuration and workload.

## 19.3 Why begin with two clients?

Your development machine has limited resources.

A small concurrency level lets you learn without immediately creating excessive load.

Do not assume that more clients always produce better results.

Beyond the system's efficient concurrency level, additional clients can increase queueing and contention.

## 19.4 Custom workloads

`pgbench` supports custom scripts.

This lets you test workloads closer to your actual application behaviour.

For example, you can create a script containing a SELECT or transaction sequence and run it using the relevant pgbench options.

A benchmark is useful only when the workload represents the question you are trying to answer.

---

# 20. Benchmarking Mistakes That Produce Fake Conclusions ⚠️

Even experienced engineers can produce misleading benchmark results.

Let's examine common mistakes.

## Mistake 1 — One measurement only

A single result may be affected by temporary system activity.

Repeat measurements.

## Mistake 2 — Different datasets

If the baseline has 10 million rows and the candidate has 1 million rows, the comparison is not fair.

## Mistake 3 — Different configuration

Changing `shared_buffers`, `work_mem` or other settings between runs can invalidate a direct comparison.

## Mistake 4 — Background activity

Autovacuum, backups and unrelated processes can influence results.

Record important background activity.

## Mistake 5 — Warm cache versus cold cache

A query executed after data has been cached may behave differently from its first execution.

Record the cache conditions and benchmark methodology.

Do not claim to have achieved a true cold-cache test unless you actually controlled the relevant caches.

## Mistake 6 — Ignoring variance

If one run shows 100 ms and another shows 140 ms, the difference may be noise or a real issue.

Collect repeated observations and analyse the distribution.

## Mistake 7 — Changing multiple variables

If you change five settings simultaneously, you may not know which change caused the result.

Change one experimental variable at a time when possible.

## Mistake 8 — Optimising a benchmark instead of the workload

A change may improve one artificial workload while harming real application workloads.

Use multiple representative workloads when evaluating a general-purpose database engine.

---

# 21. Designing a Reliable Benchmark Experiment 🧪

Use this process.

## Step 1 — Define the question

Example:

"Does this implementation change reduce the execution time of a particular workload?"

## Step 2 — Define the baseline

Record:

- Commit.
- Build configuration.
- PostgreSQL version.
- Hardware.
- Dataset.
- Schema.
- Configuration.

## Step 3 — Define the candidate

Record the same details for the modified build.

## Step 4 — Select the workload

Specify:

- SQL statements.
- Transaction pattern.
- Client count.
- Duration.
- Data distribution.

## Step 5 — Warm up if appropriate

If the benchmark is intended to measure steady-state behaviour, define a warm-up period.

Do not silently mix warm-up and measurement results.

## Step 6 — Run repeated trials

Collect multiple measurements.

## Step 7 — Compare

Evaluate:

- Latency.
- Percentiles.
- Throughput.
- CPU.
- Memory.
- I/O.
- Error rates.

## Step 8 — Document limitations

Mention any differences that could affect interpretation.

### Benchmark report template

```text
Benchmark ID:

Research Question:

Baseline Commit:

Candidate Commit:

PostgreSQL Version:

Hardware:

Operating System:

Build Configuration:

Dataset:

Workload:

Concurrency:

Warm-up Procedure:

Measurement Duration:

Number of Repetitions:

Baseline Results:

Candidate Results:

Resource Measurements:

Observed Differences:

Limitations:

Conclusion:
```

---

# 22. Patch Development — Turning a Finding into a Code Change 🛠️

Now suppose your investigation identifies an actual implementation defect.

What happens next?

You prepare a patch.

A patch is a set of source-code changes intended to implement a specific modification.

## 22.1 What makes a good patch?

A good patch should be:

- Correct.
- Focused.
- Understandable.
- Tested.
- Consistent with project conventions.
- Documented when necessary.
- Reviewable.
- Appropriate for the intended PostgreSQL development branch.

## 22.2 The patch lifecycle

```text
       IDENTIFY PROBLEM
              │
              ▼
       REPRODUCE DEFECT
              │
              ▼
       UNDERSTAND ROOT CAUSE
              │
              ▼
       DESIGN CORRECTION
              │
              ▼
       IMPLEMENT CHANGE
              │
              ▼
       ADD REGRESSION TEST
              │
              ▼
       RUN RELEVANT TESTS
              │
              ▼
       RUN BROADER VALIDATION
              │
              ▼
       REVIEW PATCH
              │
              ▼
       DOCUMENT RESULTS
```

A patch should address the root cause, not merely hide the symptom.

---

# 23. Git Workflow for Experimental Patch Development 🌿

We will practise using a separate development branch.

First inspect your repository:

```bash
git status
```

Create a branch:

```bash
git switch -c experiment/bug-investigation
```

Now make a focused modification.

Inspect your changes:

```bash
git diff
```

Check changed files:

```bash
git status
```

Stage only the intended files:

```bash
git add path/to/changed-file.c
```

Commit:

```bash
git commit -m "Improve experimental implementation"
```

The commit message is illustrative.

For a real PostgreSQL contribution, follow the project's conventions and contribution process.

## 23.1 Why separate branches?

Imagine modifying the main branch directly.

If your experiment goes wrong, your development history becomes harder to manage.

A separate branch gives you an isolated workspace.

```text
main
 │
 A
 │
 B
 │
 C
  \
   \
    D ─── E
          │
    experimental branch
```

The experiment can be reviewed, revised or discarded independently.

## 23.2 Inspect the final patch

```bash
git show --stat
```

```bash
git show --format=fuller
```

```bash
git diff main...HEAD
```

These commands help review the change and its history.

Do not commit generated build artifacts or unrelated local files accidentally.

---

# 24. Adding a Regression Test Before Fixing a Bug 🔁

This is an important professional practice.

Suppose a reproducible defect is established.

The strongest approach is:

1. Create a test that demonstrates the defect.
2. Verify that it fails against the affected implementation.
3. Implement the correction.
4. Run the same test again.
5. Verify that it passes.
6. Run relevant existing tests.

### The proof model

```text
          OLD IMPLEMENTATION
                  │
                  ▼
          REGRESSION TEST
                  │
                  ▼
                FAIL
                  │
                  ▼
          APPLY CORRECTION
                  │
                  ▼
          REGRESSION TEST
                  │
                  ▼
                PASS
```

This gives reviewers a clear way to verify the correction.

A test that passes both before and after a change may still be useful, but it does not prove that the test detects the original defect.

---

# 25. Understanding a PostgreSQL Regression Test 🔍

PostgreSQL regression tests commonly use SQL files and expected output.

A simplified example:

**Test SQL:**

```sql
SELECT 10 + 20 AS result;
```

**Expected output:**

```text
 result
--------
     30
```

The testing infrastructure runs the test and compares the result with the expected output.

A real PostgreSQL test must follow the existing test-suite organisation and output conventions.

Do not insert arbitrary files into the regression suite without understanding how tests are registered and scheduled.

## 25.1 Inspect existing tests

Start by exploring:

```bash
ls src/test/regress/sql
```

Find related tests:

```bash
rg "SELECT 10" src/test/regress/sql
```

Inspect expected output:

```bash
ls src/test/regress/expected
```

Search for the relevant test name.

The exact test organisation may change across versions.

## 25.2 Learn from existing examples

Before adding a test:

- Find a related existing test.
- Understand its style.
- Examine expected output.
- Identify the test registration mechanism.
- Understand whether the behaviour needs an isolation test instead.

Do not create a new testing pattern when the project already has an appropriate one.

---

# 26. Understanding Patch Quality 🧠

A patch may compile successfully and still be incorrect.

Consider this simplified example:

```c
if (value > 10)
    result = 1;
else
    result = 0;
```

A developer changes it to:

```c
if (value >= 10)
    result = 1;
else
    result = 0;
```

This is a very small modification.

But it changes the boundary condition.

We must ask:

- Was the original condition wrong?
- Does the specification require `>` or `>=`?
- What happens when value equals 10?
- Are there tests for the boundary?
- Could other code depend on the original behaviour?

A tiny code change can have a large effect.

## 26.1 Review dimensions

| Dimension | Review question |
|---|---|
| Correctness | Does the change solve the intended problem? |
| Scope | Does it modify only necessary behaviour? |
| Safety | Can it introduce new failures? |
| Testing | Are relevant cases covered? |
| Performance | Does it change resource usage? |
| Compatibility | Does it affect existing behaviour? |
| Maintainability | Can future developers understand it? |
| Documentation | Are required explanations updated? |

---

# 27. Patch Validation — Your Engineering Safety Net 🛡️

Before considering a patch ready for review, perform validation.

## 27.1 Inspect the diff

```bash
git diff --check
```

This checks certain whitespace errors.

Then:

```bash
git diff
```

Read the complete patch.

## 27.2 Build

```bash
make -j2
```

A successful build confirms that the compiler accepted the relevant code under the tested build configuration.

It does not prove correctness.

## 27.3 Run regression tests

```bash
make check
```

## 27.4 Run relevant targeted tests

Use the appropriate test infrastructure for the subsystem.

Targeted testing is useful during development, but it should not replace broader validation when the change warrants it.

## 27.5 Review warnings

Investigate new compiler warnings.

Do not dismiss warnings merely because the build succeeded.

## 27.6 Review side effects

Ask:

- Could this affect another execution path?
- Does it change memory lifetime?
- Could it introduce a concurrency problem?
- Does it alter error handling?
- Does it affect recovery?
- Does it change SQL-visible behaviour?

---

# 28. Common Debugging Mistakes 😂

Let's save you some pain.

| Mistake | Why it is dangerous | Better approach |
|---|---|---|
| Changing code before reproducing | You may fix the wrong thing | Build an MRE first |
| Assuming strange behaviour is a bug | It may be documented behaviour | Check semantics |
| Changing several variables | Root cause becomes unclear | Control experiments |
| Ignoring test failures | Existing behaviour may be broken | Investigate failures |
| Replacing expected output blindly | May approve incorrect behaviour | Understand output differences |
| Trusting one benchmark | Measurement noise can mislead | Repeat trials |
| Ignoring concurrency | Defects may be timing-dependent | Use isolation tests |
| Ignoring memory ownership | Can cause serious defects | Trace allocation and lifetime |
| Writing a huge patch | Review becomes difficult | Keep changes focused |
| Skipping documentation | Maintainers lack context | Explain the reasoning |

---

# 29. Industry Scenario — A Query Regression After an Upgrade 🏢

Imagine an organisation upgrades its PostgreSQL installation.

After the upgrade, a reporting query becomes much slower.

## Report

```text
Previous version:
Query latency = 150 ms

New version:
Query latency = 1,200 ms
```

The application team reports a performance regression.

## Investigation phase 1 — Reproduce

Record:

- Previous version.
- New version.
- SQL statement.
- Schema.
- Indexes.
- Dataset.
- Configuration.
- Hardware.

## Investigation phase 2 — Compare plans

Run:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM orders
WHERE customer_id = 100;
```

Compare the plans on both versions under controlled conditions.

Remember:

`EXPLAIN ANALYZE` executes the query.

Use an appropriate environment and account for any side effects when testing statements that modify data.

## Investigation phase 3 — Inspect statistics

Check whether the data distribution and planner statistics are comparable.

A difference in statistics may explain a different plan.

## Investigation phase 4 — Inspect source behaviour

If evidence points to an implementation change, inspect relevant source areas and Git history.

## Investigation phase 5 — Benchmark

Repeat the workload under controlled conditions.

## Investigation phase 6 — Decide

Possible outcomes:

- Configuration correction.
- Statistics correction.
- Query rewrite.
- Index adjustment.
- Application workload change.
- Confirmed PostgreSQL defect.
- Insufficient evidence.

A code patch is appropriate only when the investigation justifies it.

This is how professional engineering avoids blaming the database for every slow query.

---

# 30. Practical Laboratory — Build Your Own Bug Investigation Toolkit 🧪

We will now combine the concepts.

Create:

```text
postgresql-bug-lab/
│
├── README.md
│
├── reproductions/
│   ├── reproduction-001.sql
│   └── reproduction-001-report.md
│
├── tests/
│   ├── test-design.md
│   └── regression-results.md
│
├── debugging/
│   ├── gdb-notes.md
│   └── investigation-report.md
│
├── benchmarking/
│   ├── workload.sql
│   ├── methodology.md
│   └── results.md
│
└── patches/
    ├── design.md
    └── validation.md
```

## Lab 1 — Build an MRE

Create a SQL problem that demonstrates a clearly defined behaviour.

Record the exact setup and result.

## Lab 2 — Explore regression tests

Inspect PostgreSQL's existing regression tests.

Identify one test file related to a concept you understand.

Explain what it verifies.

## Lab 3 — Explore isolation testing

Inspect one isolation test.

Identify:

- Sessions.
- Commands.
- Execution order.
- Expected behaviour.

## Lab 4 — Debug a development build

Build with debugging support.

Use GDB to inspect a suitable function in a controlled environment.

Record the breakpoint, call stack and observations.

## Lab 5 — Run pgbench

Use the isolated development server.

Run at least three repeated benchmark trials.

Record throughput and latency.

Do not compare runs unless the relevant conditions are documented.

## Lab 6 — Prepare an experimental patch

Select a small, well-understood behaviour in a private experimental branch.

Do not modify PostgreSQL core code merely to have a patch.

Your experiment should have:

- A clear objective.
- A documented rationale.
- Appropriate tests.
- A complete diff.
- Validation results.

If you cannot justify a safe modification, prepare a detailed investigation instead.

---

# 31. Advanced Challenge — Investigate a Hypothetical Regression 🧠

You receive the following report:

```text
Issue:
A query that previously returned correct results
now returns unexpected results after an upgrade.

Environment:
PostgreSQL version A → PostgreSQL version B.

Application:
University learning platform.

Impact:
Course progress reports are incorrect.

Available information:
- Query text
- Table definitions
- Small sample dataset
- Execution logs
```

Your mission:

### Part A — Understand the report

1. What information is missing?
2. How would you reproduce the result?
3. How would you verify expected behaviour?
4. How would you distinguish an application defect from a database defect?

### Part B — Investigate

5. Which PostgreSQL components might be relevant?
6. What source files would you inspect?
7. How would you investigate the commit history?
8. What tests could help reproduce the issue?

### Part C — Debug

9. When would GDB be useful?
10. What information could a call stack provide?
11. How would you inspect a suspicious variable?
12. What risks exist when debugging a process-based server?

### Part D — Correct

13. What would a regression test contain?
14. How would you demonstrate that the test catches the defect?
15. How would you validate a correction?
16. What broader tests might be required?

### Part E — Communicate

17. How would you write the investigation report?
18. What evidence would a maintainer need?
19. What should be included in the patch description?
20. What limitations should be disclosed?

There is intentionally no predefined root cause.

Your job is to discover it through evidence.

---

# 32. AKTU and GATE Preparation 🎓

## AKTU-oriented questions

**Q1. Define software debugging.**

Software debugging is the systematic process of identifying, analysing and correcting defects in software.

**Q2. What is a regression?**

A regression is an unintended loss or degradation of previously working behaviour after a software change.

**Q3. Define regression testing.**

Regression testing verifies that software modifications have not broken existing functionality.

**Q4. What is a minimal reproducible example?**

An MRE is the smallest practical example that reliably demonstrates a reported problem.

**Q5. What is GDB?**

GDB is the GNU Debugger, used to inspect and control program execution.

**Q6. What is a breakpoint?**

A breakpoint pauses execution at a specified program location during debugging.

**Q7. What is a call stack?**

A call stack records the chain of active function calls.

**Q8. What is a benchmark?**

A benchmark is a controlled measurement of software performance under a specified workload.

**Q9. What is a performance regression?**

A performance regression is an unintended deterioration in software performance after a change.

**Q10. What is a patch?**

A patch is a set of changes intended to modify or correct software.

## GATE-oriented conceptual questions

**Q1.** Why is a single benchmark measurement insufficient?

Because temporary system activity, caching, scheduling and measurement variability can influence the result.

**Q2.** Why is a minimal reproducible example useful?

It removes unrelated complexity and makes the reported behaviour easier to understand and investigate.

**Q3.** What is the difference between a functional regression and a performance regression?

A functional regression affects correctness or expected behaviour, while a performance regression affects resource consumption or execution efficiency.

**Q4.** Why should a regression test fail before a fix and pass afterward?

This demonstrates that the test can detect the original defect and verifies the intended correction.

**Q5.** What is the purpose of isolation testing?

It helps verify behaviour involving concurrent sessions and transaction interactions.

**Q6.** Why can a code change compile successfully but still be defective?

Compilation verifies certain structural and language constraints, not complete functional correctness, concurrency safety or performance.

---

# 33. Knowledge Check — Bug Detective Examination 🕵️

Answer these questions without looking at the previous sections.

1. What is a software defect?
2. Differentiate symptom and root cause.
3. What is a minimal reproducible example?
4. Why should an engineer verify expected behaviour?
5. What is a regression?
6. Why is regression testing important for database engines?
7. What is the purpose of PostgreSQL's regression tests?
8. What is an isolation test?
9. What is TAP?
10. What is GDB?
11. What does a breakpoint do?
12. What is a call stack?
13. Differentiate assertions and ordinary error handling.
14. What is a memory leak?
15. What is use-after-free?
16. What is a sanitizer?
17. What is a performance regression?
18. Differentiate latency and throughput.
19. What do p50, p95 and p99 represent?
20. Why should benchmark conditions be controlled?
21. What is a baseline?
22. What is a candidate build?
23. What is a patch?
24. Why should a patch be focused?
25. Why should tests be added before or alongside a correction?

---

# 34. Module 02 Mastery Checklist ✅

## Bug investigation

- [ ] I can distinguish a bug report from a confirmed defect.
- [ ] I can identify symptoms and possible causes.
- [ ] I can verify expected behaviour.
- [ ] I can create an MRE.
- [ ] I can record reproduction conditions.
- [ ] I can investigate Git history.

## Testing

- [ ] I understand regression testing.
- [ ] I can explore PostgreSQL regression tests.
- [ ] I understand expected output files.
- [ ] I can explain isolation tests.
- [ ] I understand TAP testing.
- [ ] I can interpret test failures.

## Debugging

- [ ] I can start GDB.
- [ ] I can set breakpoints.
- [ ] I can inspect variables.
- [ ] I can inspect call stacks.
- [ ] I understand debug builds.
- [ ] I understand assertions.
- [ ] I know basic memory defect categories.
- [ ] I understand sanitizer concepts.

## Benchmarking

- [ ] I can design a controlled benchmark.
- [ ] I can use pgbench.
- [ ] I can record baseline results.
- [ ] I can compare candidate results.
- [ ] I understand latency percentiles.
- [ ] I can identify measurement limitations.
- [ ] I can distinguish noise from a reproducible regression.

## Patch engineering

- [ ] I can prepare a focused code change.
- [ ] I can inspect a Git diff.
- [ ] I can add or improve a regression test.
- [ ] I can build and test a modified version.
- [ ] I can document the rationale.
- [ ] I can explain the limitations of my validation.

---

# 35. Module 02 Deliverables — Your Engineering Evidence Portfolio 📁

Your repository should contain:

```text
postgresql-l6-module-02/
│
├── README.md
│
├── 01-bug-investigation/
│   ├── issue-analysis.md
│   ├── reproduction-steps.md
│   └── root-cause-investigation.md
│
├── 02-testing/
│   ├── regression-test-study.md
│   ├── isolation-test-study.md
│   └── test-results.md
│
├── 03-debugging/
│   ├── gdb-experiments.md
│   ├── call-stack-analysis.md
│   └── debug-build-report.md
│
├── 04-benchmarking/
│   ├── benchmark-methodology.md
│   ├── baseline-results.md
│   ├── candidate-results.md
│   └── comparison-report.md
│
└── 05-patch-development/
    ├── patch-design.md
    ├── regression-test.md
    ├── validation-report.md
    └── final-review.md
```

These files should contain actual evidence.

A documented investigation with a justified conclusion is better than an invented patch.

---

# 36. Final Assessment — Are You Ready to Improve PostgreSQL? 🏆

You have completed the learning material for Module 02 when you can independently:

1. Analyse a software defect report.
2. Reproduce the reported behaviour.
3. Build an MRE.
4. Verify expected semantics.
5. Explore relevant PostgreSQL tests.
6. Understand regression testing.
7. Investigate concurrent behaviour.
8. Debug a development build.
9. Inspect a call stack.
10. Understand memory debugging fundamentals.
11. Design controlled benchmarks.
12. Compare baseline and candidate performance.
13. Prepare a focused patch.
14. Add appropriate regression tests.
15. Validate and document the change.

The most important skill is not writing code quickly.

It is knowing how to prove that your code change is justified.

---

# 37. Next Destination — Module 03: Open-Source Contribution, Pull Requests, Code Review and Independent Engineering Research 🌍

You can now:

- Explore PostgreSQL source code.
- Investigate defects.
- Reproduce unexpected behaviour.
- Understand testing infrastructure.
- Debug execution.
- Benchmark changes.
- Prepare experimental patches.

Now we need to learn how to work with the people who maintain the software.

In Module 03, we will explore:

1. Open-source project communities.
2. Contribution guidelines.
3. PostgreSQL development workflows.
4. Finding suitable contribution opportunities.
5. Preparing and reviewing patches.
6. Technical discussions.
7. Code review.
8. CI and validation.
9. Research proposals.
10. Building a credible engineering portfolio.

The final transformation:

```text
MODULE 01
Understand the source code
        │
        ▼
MODULE 02
Investigate and improve behaviour
        │
        ▼
MODULE 03
Collaborate and contribute
        │
        ▼
       L6
  ENGINEERING INNOVATION
```

Remember, nobody expects you to understand a massive database engine in one day.

A good engineer knows how to ask precise questions, build small experiments, collect reliable evidence and improve the system carefully.

That's the mindset we are building. 😎🔬

---

**End of PostgreSQL L6 — Module 02.** 🎓

**Status:** Learning material delivered; practical mastery pending.  
**Next:** PostgreSQL L6 — Module 03: Open-Source Contribution, Pull Requests, Code Review and Independent Engineering Research.
