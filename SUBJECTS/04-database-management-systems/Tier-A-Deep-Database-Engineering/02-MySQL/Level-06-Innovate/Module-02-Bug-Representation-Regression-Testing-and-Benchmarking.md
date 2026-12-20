# MySQL L6 — Innovate 🔬
# Module 02: Bug Reproduction, Regression Testing and Benchmarking 🐛

> 🎯 Tier: A — Deep Engineering  
> 📚 Level: L6 — Innovate  
> 🗄️ Technology: MySQL  
> 🧩 Module: 02 of 05  
> 🔬 Focus: Defect Investigation, Minimal Reproduction, Regression Testing, Debugging and Benchmark Engineering  
> 🏆 Mission: Learn to transform an unknown software defect into reproducible evidence, a verified fix and a permanent regression test.

---

# 1. Welcome to the Bug Investigation Laboratory 🧪

Imagine someone reports:

> "MySQL sometimes returns incorrect results when multiple transactions update the same inventory record."

😨 Sounds serious!

But notice something important: this is only a report.

We do not yet know:

- Whether MySQL is actually responsible.
- Whether the application has a bug.
- Whether the database schema is incorrect.
- Whether the transactions are being used incorrectly.
- Whether the problem is caused by concurrency.
- Whether the reported behaviour is expected.

A professional engineer does not immediately start modifying source code. 🧠

First, the engineer investigates.

## 1.1 What is a software bug?

A software bug is a defect that causes a program to behave differently from its intended or specified behaviour.

Consider:

```cpp
int add(int a, int b) {
    return a - b;
}
```

Expected:

```text
add(5, 3) = 8
```

Actual:

```text
add(5, 3) = 2
```

The implementation does not match the intended behaviour.

That's a simple bug. 😂

Database software defects can be considerably more complicated.

Examples include:

- Incorrect query results.
- Unexpected crashes.
- Memory leaks.
- Deadlocks.
- Incorrect transaction behaviour.
- Replication failures.
- Data corruption.
- Performance regressions.
- Incorrect error handling.

## 1.2 Bug vs symptom vs root cause

These three concepts are not interchangeable.

| Concept | Meaning | Example |
|---|---|---|
| Symptom | What someone observes | Query becomes slow |
| Defect | The underlying software problem | Incorrect optimiser behaviour |
| Root cause | Why the defect exists | Incorrect assumption in a code path |

Imagine a patient has a fever.

The fever is a symptom, not necessarily the disease.

Similarly, a slow query is a symptom, not automatically an optimiser bug. 🩺

---

# 2. The Professional Bug Investigation Lifecycle 🔬

Before writing code, understand the complete process.

```text
             BUG REPORTED
                  |
                  v
           UNDERSTAND REPORT
                  |
                  v
           COLLECT EVIDENCE
                  |
                  v
          REPRODUCE THE BUG
                  |
                  v
        CREATE MINIMAL EXAMPLE
                  |
                  v
          IDENTIFY ROOT CAUSE
                  |
                  v
           DEVELOP A FIX
                  |
                  v
         CREATE REGRESSION TEST
                  |
                  v
           RUN TEST SUITES
                  |
                  v
         VALIDATE THE RESULT
                  |
                  v
         DOCUMENT THE FINDINGS
                  |
                  v
          PROPOSE CONTRIBUTION
```

This is our primary engineering workflow. 🧠

Each stage has a purpose.

## 2.1 Stage 1 — Understand the report

Suppose someone reports:

```text
MySQL crashes when executing a particular SQL query.
```

This is not enough information.

We need to ask:

- Which MySQL version?
- Which operating system?
- Which storage engine?
- What SQL statement?
- What schema?
- What data?
- Does it happen every time?
- Does it happen only under concurrency?
- Is there an error log?
- Is there a stack trace?

A useful bug report contains enough information for another engineer to investigate independently.

## 2.2 Stage 2 — Collect evidence

Evidence can include:

- MySQL version.
- Build configuration.
- SQL statement.
- Database schema.
- Input data.
- Server error log.
- Client error.
- Stack trace.
- Relevant configuration.
- Reproduction frequency.
- Test output.

Useful environment commands:

```bash
mysql --version
```

Inside MySQL:

```sql
SELECT VERSION();
```

Inspect relevant settings:

```sql
SHOW VARIABLES LIKE 'sql_mode';
SHOW VARIABLES LIKE 'transaction_isolation';
SHOW VARIABLES LIKE 'autocommit';
```

The exact available variables can depend on the version.

## 2.3 Stage 3 — Reproduce the problem

A bug is reproducible when you can reliably trigger the reported behaviour under documented conditions.

For example:

```text
Given:
    MySQL version X
    Specific schema
    Specific input data

When:
    A particular SQL statement executes

Then:
    The server produces an unexpected result
```

This is much more useful than saying:

"MySQL is behaving weirdly." 😭

---

# 3. Minimal Reproducible Examples — The Engineer's Magnifying Glass 🔍

One of the most important skills in debugging is reducing a complex problem to its smallest useful form.

This is called creating a minimal reproducible example.

## 3.1 Why reduce a problem?

Imagine a user reports a problem in a large application.

The application contains:

- 50 database tables.
- 30 API endpoints.
- 20 background workers.
- Multiple services.
- Thousands of records.

Investigating everything simultaneously is difficult.

Instead, remove unnecessary complexity.

```text
          LARGE APPLICATION
                 |
                 v
        REMOVE UNRELATED CODE
                 |
                 v
        REMOVE UNRELATED TABLES
                 |
                 v
        REDUCE INPUT DATA
                 |
                 v
        REDUCE SQL STATEMENTS
                 |
                 v
        MINIMAL REPRODUCTION
```

The goal is not simply to create a shorter example.

The goal is to preserve the behaviour that demonstrates the defect.

## 3.2 Example: A simple incorrect query

Suppose someone reports that a query does not return the expected records.

Create a minimal table:

```sql
CREATE DATABASE bug_lab;
USE bug_lab;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

INSERT INTO students VALUES
(1, 'Aman', 90),
(2, 'Rahul', 75),
(3, 'Priya', 85);
```

Execute:

```sql
SELECT name
FROM students
WHERE marks > 80;
```

Expected result:

```text
Aman
Priya
```

If the actual result differs, you now have a small environment to investigate.

However, a wrong result alone does not prove a MySQL defect. 🧠

First verify the schema, input data, SQL semantics and expected result.

## 3.3 Minimise carefully

When reducing a bug:

1. Remove unrelated tables.
2. Remove unrelated columns.
3. Remove unrelated rows.
4. Remove unrelated SQL statements.
5. Remove application code if the database alone reproduces the problem.
6. Preserve transaction order if concurrency is involved.
7. Preserve relevant configuration.
8. Recheck that the defect still occurs.

Never remove a condition that is necessary to reproduce the bug.

## 3.4 Exercise: Reduce a complicated query

Start with:

```sql
SELECT
    s.name,
    d.department_name,
    AVG(e.score) AS average_score
FROM students s
JOIN departments d
    ON s.department_id = d.id
JOIN exam_results e
    ON e.student_id = s.id
WHERE e.exam_date >= '2026-01-01'
GROUP BY s.id, s.name, d.department_name
HAVING AVG(e.score) > 70
ORDER BY average_score DESC;
```

Your task:

- Identify which joins are necessary.
- Identify which columns are necessary.
- Identify whether aggregation is necessary.
- Reduce the data to a few rows.
- Preserve the unexpected behaviour.

This is an exercise in controlled simplification. 🔬

---

# 4. Distinguishing a MySQL Bug from an Application Bug ⚖️

This distinction is critical.

Consider the following application code:

```python
cursor.execute(
    "SELECT * FROM students WHERE id = " + user_input
)
```

This code is unsafe because it constructs SQL using string concatenation.

The resulting problem may be an application-level SQL injection vulnerability.

It is not automatically a MySQL server defect.

A safer approach uses parameterised queries:

```python
cursor.execute(
    "SELECT * FROM students WHERE id = %s",
    (user_input,)
)
```

The exact placeholder syntax depends on the client library.

## 4.1 Investigation boundaries

| Layer | Possible problem |
|---|---|
| Application | Incorrect SQL construction |
| Driver | Incorrect parameter conversion |
| Network | Connection interruption |
| Server | SQL processing defect |
| Optimiser | Incorrect plan selection |
| Storage engine | Incorrect data-access behaviour |
| Operating system | Resource or filesystem issue |
| Hardware | Memory or storage failure |

A good engineer investigates the correct layer.

## 4.2 Differential testing

Differential testing compares the behaviour of multiple implementations or configurations.

For example:

- Compare two MySQL versions.
- Compare different query formulations.
- Compare an expected mathematical result with a database result.
- Compare behaviour across storage engines where the relevant semantics permit a meaningful comparison.

But be careful.

Two database systems may legitimately behave differently because of SQL dialects, configuration or supported features.

A difference is evidence to investigate, not automatic proof of a defect.

---

# 5. Understanding Regression Testing 🛡️

Now suppose you successfully identify and fix a bug.

Are we finished?

No! 😂

What if the same bug returns after a future code change?

We need a permanent test.

That is the purpose of regression testing.

## 5.1 What is regression?

A regression occurs when a change causes previously correct behaviour to become incorrect.

Imagine:

```text
VERSION A
   |
   v
FEATURE WORKS
   |
   v
CODE MODIFIED
   |
   v
VERSION B
   |
   v
FEATURE BROKEN
```

The modification introduced a regression.

## 5.2 What is a regression test?

A regression test checks that previously correct behaviour remains correct after changes.

```text
             BUG FOUND
                 |
                 v
             BUG FIXED
                 |
                 v
          TEST CREATED
                 |
                 v
        TEST ADDED TO SUITE
                 |
                 v
          FUTURE CODE CHANGE
                 |
                 v
          REGRESSION TEST RUN
                 |
           +-----+-----+
           |           |
           v           v
          PASS        FAIL
           |           |
           v           v
      BEHAVIOUR     INVESTIGATE
       PROTECTED
```

## 5.3 Example

Suppose a fictional function has a defect:

```cpp
int calculate_discount(int price, int discount) {
    return price - discount;
}
```

The expected behaviour is to calculate a percentage discount.

Correct implementation:

```cpp
int calculate_discount(int price, int discount) {
    return price - (price * discount / 100);
}
```

For:

```text
price = 1000
discount = 10
```

Expected result:

```text
900
```

A regression test should verify the expected output.

```cpp
#include <cassert>

int calculate_discount(int price, int discount);

int main() {
    assert(calculate_discount(1000, 10) == 900);
    return 0;
}
```

This example demonstrates the concept using ordinary C++.

MySQL's actual test infrastructure is more sophisticated and includes SQL-oriented testing facilities.

---

# 6. MySQL Test Infrastructure — MTR 🧪

MySQL uses a testing framework commonly known as the MySQL Test Framework, or MTR.

It supports automated testing of MySQL server behaviour.

## 6.1 Why does MySQL need a specialised test framework?

MySQL is not an ordinary standalone function library.

It is a database server.

Testing may involve:

- Starting a server.
- Creating databases.
- Executing SQL statements.
- Checking returned results.
- Testing error conditions.
- Restarting servers.
- Testing multiple server configurations.
- Verifying replication behaviour.

A specialised test framework helps coordinate these activities.

## 6.2 Conceptual test structure

A typical SQL-oriented regression test involves:

```text
          TEST INPUT
              |
              v
         START SERVER
              |
              v
         EXECUTE SQL
              |
              v
        CAPTURE OUTPUT
              |
              v
        COMPARE EXPECTED
              |
              v
          TEST RESULT
```

## 6.3 Understanding test files

MySQL's test suite contains test definitions and expected-result files.

The exact file organisation and supported test commands depend on the source branch.

Do not blindly copy test commands from a different MySQL release.

Inspect the test documentation in your selected checkout.

## 6.4 What should a good regression test prove?

A strong test should:

1. Reproduce the original defect.
2. Fail when the defect exists.
3. Pass after the correct fix.
4. Be repeatable.
5. Avoid unrelated environmental assumptions.
6. Be understandable to another developer.

A test that passes both before and after the fix may not actually protect against the defect.

---

# 7. Test Design — Think Like a Database Engineer 🧠

A bug may occur only under unusual conditions.

Therefore, test design must cover more than the ordinary case.

## 7.1 Boundary-value testing

Suppose a function accepts an integer between 1 and 100.

Test:

```text
0
1
2
99
100
101
```

Why?

Bugs often occur near boundaries.

Database examples include:

- Empty tables.
- One-row tables.
- Maximum values.
- Minimum values.
- NULL values.
- Duplicate values.
- Large strings.
- Large result sets.

## 7.2 NULL testing

Consider:

```sql
SELECT NULL = NULL;
```

The result is not TRUE; it is UNKNOWN, represented as NULL.

Correct NULL testing uses:

```sql
SELECT NULL IS NULL;
```

Result:

```text
1
```

A test that ignores NULL semantics may produce incorrect conclusions.

## 7.3 Duplicate-value testing

Consider:

```sql
CREATE TABLE scores (
    score INT
);

INSERT INTO scores VALUES
(80), (80), (90);
```

Compare:

```sql
SELECT score FROM scores;
```

with:

```sql
SELECT DISTINCT score FROM scores;
```

The results differ because `DISTINCT` removes duplicate result values.

This is an important SQL behaviour to preserve in tests.

## 7.4 Concurrency testing

Some defects appear only when multiple transactions execute simultaneously.

Consider two transactions:

```text
TRANSACTION A             TRANSACTION B
     |                         |
     v                         v
READ BALANCE              READ BALANCE
     |                         |
     v                         v
CALCULATE CHANGE          CALCULATE CHANGE
     |                         |
     v                         v
UPDATE BALANCE            UPDATE BALANCE
     |                         |
     +-----------+-------------+
                 |
                 v
          FINAL DATABASE STATE
```

A concurrency test must examine the interleaving of operations.

Testing each transaction separately may not reveal the defect.

---

# 8. Bug Investigation with Debuggers 🐛

Once you have a reproducible defect, the next task is locating the cause.

A debugger helps inspect program execution.

## 8.1 The debugging process

```text
        REPRODUCE DEFECT
               |
               v
        IDENTIFY SUSPECT AREA
               |
               v
          SET BREAKPOINT
               |
               v
        EXECUTE DEBUG BUILD
               |
               v
        INSPECT CALL STACK
               |
               v
        INSPECT VARIABLES
               |
               v
        TRACE STATE CHANGES
               |
               v
        FORM ROOT-CAUSE THEORY
```

## 8.2 What is a breakpoint?

A breakpoint pauses execution at a selected location.

It allows you to inspect program state.

Example:

```text
break some_function
run
backtrace
print variable_name
```

These are GDB commands.

The exact symbol and debugging procedure depend on the source version and build.

## 8.3 What is a watchpoint?

A watchpoint monitors a variable or memory location.

When its value changes, the debugger can pause execution.

This is useful when:

- A variable unexpectedly changes.
- A pointer is overwritten.
- A state transition occurs unexpectedly.
- A value becomes invalid.

## 8.4 What is a core dump?

A core dump records process state after certain crashes.

It may help investigate:

- Segmentation faults.
- Abnormal termination.
- Invalid memory access.
- Crashes involving multiple function calls.

A core dump can be inspected with a debugger when sufficient symbols and matching binaries are available.

---

# 9. Root-Cause Analysis — Don't Treat Symptoms 🩺

Suppose MySQL crashes.

Restarting the server may restore service.

But it does not necessarily fix the defect.

The root cause may still exist.

## 9.1 Five Whys technique

This is a practical investigation method.

Example:

**Problem:** A database service became unavailable.

1. Why was it unavailable?  
   The server process terminated.

2. Why did it terminate?  
   It encountered a fatal error.

3. Why did the fatal error occur?  
   An invalid memory access happened.

4. Why did invalid memory access happen?  
   A pointer was used after its object lifetime ended.

5. Why was that possible?  
   The implementation did not correctly manage object lifetime.

This is an illustrative example, not an actual MySQL defect report.

The Five Whys method helps explore causes, but real investigations may require more than five questions.

## 9.2 Root-cause evidence

A strong root-cause analysis should include:

- Reproduction steps.
- Relevant source location.
- Call stack.
- Observed variable state.
- Expected behaviour.
- Actual behaviour.
- Test results.
- Explanation of the failure mechanism.

Avoid statements such as:

"I think the optimiser is broken."

Instead, write:

"The minimal test reproduces the incorrect result under the documented conditions. The observed execution path indicates that the relevant decision is made in the investigated component. The associated test and source evidence support the proposed cause."

Precision matters. 🎯

---

# 10. Benchmarking — Measuring Performance Scientifically 📊

Now we move to another important part of this module.

Bug investigation asks:

"Does the system behave correctly?"

Benchmarking asks:

"How does the system perform under a defined workload?"

## 10.1 What is benchmarking?

Benchmarking is the systematic measurement of software performance under specified conditions.

For databases, important measurements include:

- Query latency.
- Throughput.
- Transactions per second.
- CPU utilisation.
- Memory utilisation.
- Disk I/O.
- Lock waits.
- Replication lag.
- Error rate.

## 10.2 Latency

Latency is the time required to complete an operation.

Example:

```text
Query starts: 10:00:00.000
Query ends:   10:00:00.050
```

Latency:

```text
50 milliseconds
```

## 10.3 Throughput

Throughput measures how many operations are completed during a period.

Formula:

\[
Throughput = \frac{Completed\ Operations}{Time}
\]

Example:

If a system completes 1,000 operations in 10 seconds:

\[
Throughput = \frac{1000}{10} = 100
\]

Throughput:

```text
100 operations per second
```

## 10.4 Latency vs throughput

Imagine a restaurant.

- Latency: How long one customer waits for an order.
- Throughput: How many orders the restaurant completes per minute.

A restaurant can serve many customers per minute while some customers still experience long waits.

Similarly, high database throughput does not guarantee low query latency. 🍽️

## 10.5 Percentiles

Average latency does not tell the whole story.

Consider these illustrative response times:

```text
10 ms
12 ms
13 ms
15 ms
18 ms
20 ms
25 ms
30 ms
40 ms
500 ms
```

The final request is much slower than the others.

Useful percentiles include:

| Metric | Interpretation |
|---|---|
| p50 | Median latency |
| p90 | 90% of observations are at or below this value |
| p95 | 95% of observations are at or below this value |
| p99 | 99% of observations are at or below this value |

The precise percentile calculation depends on the selected statistical method.

Averages can hide slow-tail behaviour. 🧠

---

# 11. Designing a Fair Database Benchmark ⚖️

A benchmark is only useful when its conditions are documented.

Suppose you compare two database versions.

You must control relevant variables.

## 11.1 Benchmark conditions

Record:

- Database version.
- Operating system.
- CPU.
- RAM.
- Storage.
- Dataset size.
- Schema.
- Indexes.
- Query mix.
- Number of clients.
- Concurrency.
- Cache state.
- Transaction settings.
- Durability settings.
- Network conditions.

## 11.2 Controlled experiment

Imagine changing five settings simultaneously.

The performance improves.

Which change caused the improvement?

You cannot confidently answer.

Instead:

```text
BASELINE
   |
   v
CHANGE ONE VARIABLE
   |
   v
RUN SAME WORKLOAD
   |
   v
RECORD RESULTS
   |
   v
COMPARE WITH BASELINE
   |
   v
REPEAT
```

This is controlled experimentation.

## 11.3 Example benchmark table

The following values are entirely illustrative.

| Test | Configuration A | Configuration B |
|---|---:|---:|
| p50 latency | 10 ms | 8 ms |
| p95 latency | 30 ms | 25 ms |
| Throughput | 100 ops/s | 115 ops/s |
| CPU utilisation | 60% | 65% |

These numbers are examples for learning, not actual MySQL benchmark results.

Do not report illustrative values as measured performance.

## 11.4 Warm-up and cache effects

A database may behave differently during initial execution and after repeated queries.

Why?

Because:

- Pages may be loaded into memory.
- Execution paths may become established.
- Operating-system caches may warm.
- Background activity may change.

A benchmark should document whether the workload is cold-cache, warm-cache or representative of a mixed operating condition.

## 11.5 The client can become the bottleneck

Suppose your benchmark client cannot generate enough requests.

The database may appear to have low throughput even when it has spare capacity.

Therefore, investigate both:

- Database performance.
- Benchmark client performance.

A benchmark measures the complete test setup, not only the database. ⚠️

---

# 12. Benchmark Tools 🧰

Several tools can help investigate MySQL performance.

| Tool | Purpose |
|---|---|
| `sysbench` | Configurable database workload testing |
| `mysqlslap` | Simulated client load and query testing |
| MySQL Performance Schema | Internal performance instrumentation |
| Slow Query Log | Identify slow statements |
| `EXPLAIN` | Inspect query execution plans |
| `EXPLAIN ANALYZE` | Execute and analyse supported query plans |
| Linux `top` | Observe process activity |
| Linux `iostat` | Inspect storage I/O statistics |
| Custom Python benchmark | Measure application-level operations |

## 12.1 Example: sysbench preparation

After installing a compatible sysbench version and configuring a disposable test database, you can prepare a test dataset.

A representative command pattern is:

```bash
sysbench \
  --db-driver=mysql \
  --mysql-host=127.0.0.1 \
  --mysql-user=test_user \
  --mysql-password=test_password \
  --mysql-db=sbtest \
  --tables=4 \
  --table-size=10000 \
  oltp_read_write prepare
```

Then execute a workload:

```bash
sysbench \
  --db-driver=mysql \
  --mysql-host=127.0.0.1 \
  --mysql-user=test_user \
  --mysql-password=test_password \
  --mysql-db=sbtest \
  --tables=4 \
  --table-size=10000 \
  --threads=4 \
  --time=60 \
  oltp_read_write run
```

These are example command patterns.

Check the installed sysbench version and its help output because options and workload definitions can vary.

Use a disposable test database, not production. ⚠️

## 12.2 Why not benchmark directly on production?

Benchmark workloads can:

- Consume CPU.
- Increase disk I/O.
- Increase lock contention.
- Exhaust connections.
- Affect application latency.
- Generate large amounts of data.

Production benchmarking requires a controlled, approved methodology.

For learning, use a local or isolated environment.

---

# 13. Performance Regression Testing 📉

Now combine the two ideas:

- Regression testing.
- Benchmarking.

Suppose a code modification causes query performance to degrade.

The query still returns correct results.

But it now takes considerably longer.

This is a performance regression.

## 13.1 Example

```text
BEFORE CHANGE
    |
    v
QUERY LATENCY: BASELINE
    |
    v
CODE MODIFIED
    |
    v
AFTER CHANGE
    |
    v
QUERY LATENCY INCREASES
```

The correct result is not enough.

We must also investigate performance behaviour.

## 13.2 Performance regression test

A performance regression test can:

1. Define a representative workload.
2. Establish a baseline.
3. Execute the modified build.
4. Measure latency and throughput.
5. Compare results.
6. Investigate significant deviations.

However, performance thresholds need careful design.

A small timing difference may result from environmental noise rather than a genuine regression.

## 13.3 Correctness before speed

Never accept a faster database operation if it produces incorrect results.

The priority is:

```text
             CORRECTNESS
                  |
                  v
              RELIABILITY
                  |
                  v
              PERFORMANCE
                  |
                  v
              EFFICIENCY
```

Performance improvements must preserve required behaviour and guarantees.

---

# 14. Engineering Research Project — MySQL Defect Laboratory 🔬

Now let's combine everything into a practical project.

## Project name

**MySQL Defect Reproduction and Regression Laboratory**

## Objective

Build a documented workflow for investigating a database behaviour, reproducing it, creating a test and evaluating a proposed change.

## Project structure

```text
mysql-defect-laboratory/
|
+-- README.md
|
+-- environment/
|   +-- system-information.md
|   +-- mysql-version.md
|
+-- reports/
|   +-- defect-report.md
|   +-- reproduction-steps.md
|   +-- root-cause-analysis.md
|
+-- tests/
|   +-- reproduction.sql
|   +-- expected-results.txt
|
+-- benchmarks/
|   +-- workload-definition.md
|   +-- baseline-results.csv
|   +-- comparison-report.md
|
+-- research/
    +-- source-investigation.md
    +-- findings.md
```

## 14.1 Project workflow

```text
           SELECT RESEARCH PROBLEM
                     |
                     v
              DOCUMENT VERSION
                     |
                     v
              CREATE TEST CASE
                     |
                     v
             REPRODUCE BEHAVIOUR
                     |
                     v
             REDUCE COMPLEXITY
                     |
                     v
              INVESTIGATE SOURCE
                     |
                     v
             CREATE REGRESSION TEST
                     |
                     v
             VALIDATE CORRECTNESS
                     |
                     v
              RUN BENCHMARKS
                     |
                     v
              WRITE FINAL REPORT
```

## 14.2 Project acceptance criteria

Your project is complete when:

- The test environment is documented.
- The MySQL version is recorded.
- The problem is clearly described.
- The reproduction steps are repeatable.
- Expected and actual behaviour are separated.
- Relevant source locations are documented.
- A test case is created.
- Test output is preserved.
- Benchmark methodology is explained.
- Findings distinguish evidence from assumptions.

You do not need to discover a genuine MySQL defect to complete this educational project.

You can use a controlled test scenario to demonstrate the investigation process.

Do not invent a defect or claim that an unverified behaviour is a MySQL bug.

---

# 15. Advanced Engineering Challenges 🧠

Once the foundations are clear, attempt these challenges.

## Challenge 1 — Boundary conditions

Investigate a query involving:

- NULL.
- Duplicate values.
- Empty strings.
- Large numeric values.

Document expected SQL semantics and actual behaviour.

## Challenge 2 — Concurrency

Design two transactions that compete for the same inventory item.

Investigate:

- Lost updates.
- Lock waits.
- Deadlocks.
- Transaction isolation.

## Challenge 3 — Performance regression

Define a workload and compare two configurations.

Do not change multiple variables simultaneously.

## Challenge 4 — Version comparison

Choose two MySQL releases.

Investigate a documented behaviour across both versions.

Record whether the observed difference is:

- Expected version evolution.
- A configuration difference.
- A genuine defect candidate.

## Challenge 5 — Source investigation

Select one relevant implementation area.

Trace:

- Function declaration.
- Function implementation.
- Callers.
- Related tests.
- Relevant commit history.

Write a research note supported by the actual source checkout.

---

# 16. Professional Bug Report Template 📝

Use this template when documenting an investigation.

```markdown
# Bug Investigation Report

## Title

Short description of the observed problem.

## Environment

- MySQL version:
- Operating system:
- Build type:
- Storage engine:
- Relevant configuration:

## Expected Behaviour

What should happen?

## Actual Behaviour

What happened?

## Reproduction Steps

1.
2.
3.

## Minimal Reproduction

Include the smallest SQL or program example.

## Reproduction Frequency

Always / Sometimes / Once / Unknown

## Error Output

Include relevant logs or messages.

## Source Investigation

Record relevant files and symbols.

## Related Tests

List tests examined or created.

## Root-Cause Hypothesis

Explain the suspected mechanism.

## Verification

Describe how the hypothesis was tested.

## Conclusion

Verified defect / Application issue / Expected behaviour / Unresolved
```

This format makes your work understandable to other engineers. 🤝

---

# 17. AKTU and GATE Knowledge Connection 🎓

This module reinforces several foundational CSE topics.

| Academic subject | Connection |
|---|---|
| Software Engineering | Testing and defect lifecycle |
| Data Structures | Correctness and boundary cases |
| Algorithms | Performance analysis |
| Operating Systems | Debugging and process behaviour |
| DBMS | SQL and transactions |
| Compiler Design | Execution and debugging |
| Computer Networks | Client-server failures |
| C/C++ Programming | Source investigation |

## Practice questions

### Q1. What is a software bug?

**Answer:** A defect that causes software to behave differently from its intended or specified behaviour.

### Q2. What is a minimal reproducible example?

**Answer:** The smallest practical example that preserves and demonstrates a reported problem.

### Q3. What is regression testing?

**Answer:** Testing intended to detect whether a change has broken previously correct behaviour.

### Q4. What is root-cause analysis?

**Answer:** A structured investigation to identify the underlying reason a problem occurred.

### Q5. Define throughput.

**Answer:** The number of operations completed per unit of time.

### Q6. Define latency.

**Answer:** The time required for an operation to complete.

### Q7. Why are percentiles important?

**Answer:** They reveal the distribution of response times and help identify slow-tail behaviour that averages may hide.

### Q8. Why should benchmark conditions be controlled?

**Answer:** To make comparisons meaningful and reduce the influence of unrelated variables.

---

# 18. Module 02 Mastery Checklist 🏆

## Defect investigation

- [ ] Understand bug, symptom and root cause.
- [ ] Read and evaluate bug reports.
- [ ] Collect environment information.
- [ ] Reproduce a reported problem.
- [ ] Create minimal reproducible examples.
- [ ] Distinguish application defects from server defects.

## Testing

- [ ] Understand unit testing.
- [ ] Understand integration testing.
- [ ] Understand regression testing.
- [ ] Understand boundary-value testing.
- [ ] Understand concurrency testing.
- [ ] Understand MySQL MTR conceptually.
- [ ] Create a meaningful regression test.

## Debugging

- [ ] Use breakpoints.
- [ ] Inspect stack traces.
- [ ] Inspect variable state.
- [ ] Understand watchpoints.
- [ ] Investigate core dumps conceptually.
- [ ] Support a root-cause hypothesis with evidence.

## Benchmarking

- [ ] Understand latency.
- [ ] Understand throughput.
- [ ] Understand percentiles.
- [ ] Design a representative workload.
- [ ] Control benchmark variables.
- [ ] Understand cache effects.
- [ ] Use a database benchmarking tool.
- [ ] Identify performance regressions.

## Research documentation

- [ ] Write a bug report.
- [ ] Document reproduction steps.
- [ ] Document source investigation.
- [ ] Preserve test output.
- [ ] Separate verified findings from assumptions.

---

# 19. Bridge to Module 03 — Storage Engine and Optimiser Internals Research ⚙️

You now understand how to investigate a defect and protect a fix.

Next, we go deeper into the actual machinery.

We will study:

- How InnoDB organises storage.
- How B+Tree indexes work internally.
- How the Buffer Pool manages pages.
- How transactions use internal mechanisms.
- How the optimiser evaluates execution alternatives.
- How to design focused experiments around internal behaviour.

The goal is to connect what you observe from SQL with what happens inside the implementation.

**Next Module: MySQL L6 — Module 03: Storage Engine and Optimiser Internals Research** 🔬

---

# Final Thought ❤️

A beginner sees an error message and says:

"MySQL is broken!" 😭

An engineer says:

"Can I reproduce it?" 🤔

A researcher says:

"What exact condition causes it?" 🔬

And an excellent systems engineer says:

"Can I prove the root cause, write a regression test and make sure this defect never silently returns?" 🧠

That's the mindset we're building. 🚀
