# MySQL L3 — Engineer
# Database Internals, Performance Engineering, Concurrency and Production Troubleshooting

> 🔬 **Tier:** A — Deep Database Engineering  
>
> 🎯 **Mastery Level:** L3 — Engineer  
>
> 🗄️ **Technology:** MySQL with InnoDB  
>
> 🧠 **Primary Mission:** Understand how MySQL behaves internally, investigate complex database problems, diagnose performance bottlenecks, analyse concurrency failures and engineer reliable solutions.

---

# 1. Welcome to MySQL L3 — From Database Developer to Database Engineer 🚀

Imagine two developers working with the same MySQL database. 💻

Both know how to:

- Create tables.
- Insert records.
- Write JOIN queries.
- Create indexes.
- Manage transactions.
- Connect applications to MySQL.

But something interesting happens. 👀

Their application suddenly becomes slow.

Developer A says:

> "Let's add more indexes." 😅

Developer B says:

> "First, let's inspect the execution plan, identify the expensive operation, check cardinality estimates, inspect lock waits, examine resource utilisation and reproduce the problem." 🧠

Who is thinking like an engineer?

Developer B. 🔬

The difference is not how many SQL commands someone remembers.

The difference is the ability to understand system behaviour and solve unfamiliar problems using evidence.

**MySQL L3 is where we move from implementing database systems to engineering, diagnosing and improving them.** ⚙️

---

# 2. L3 Learning Philosophy — Understand the Problem, Not Just the Command 🧠

At L2, you learned how to make a database work.

At L3, you will investigate why it works in a particular way, why it sometimes becomes slow and what happens when multiple operations compete for resources.

Consider this example:

```text
APPLICATION
     |
     v
SQL QUERY
     |
     v
MYSQL SERVER
     |
     v
QUERY OPTIMIZER
     |
     v
EXECUTION ENGINE
     |
     v
INNODB
     |
     v
STORAGE + MEMORY
```

A slow query could be caused by multiple different problems:

- An inefficient execution plan.
- An unsuitable index.
- Incorrect cardinality estimates.
- Excessive disk I/O.
- Buffer pool misses.
- Lock contention.
- Large intermediate results.
- Network latency.
- Application connection behaviour.

Adding an index without identifying the actual bottleneck may not solve the problem.

It may even make writes slower. 😭

Therefore, our engineering workflow will follow this principle:

```text
OBSERVE
   |
   v
COLLECT EVIDENCE
   |
   v
FORM HYPOTHESIS
   |
   v
REPRODUCE PROBLEM
   |
   v
ANALYSE ROOT CAUSE
   |
   v
DESIGN SOLUTION
   |
   v
TEST SOLUTION
   |
   v
MEASURE IMPROVEMENT
   |
   v
DOCUMENT FINDINGS
```

This is the foundation of L3 engineering. 🔬

---

# 3. L3 Competency Targets 🎯

By completing this level's learning material and practical laboratories, you should be able to:

| Competency | Expected ability |
|---|---|
| Internal architecture | Explain important MySQL server and InnoDB mechanisms |
| Storage diagnostics | Investigate pages, indexes, tablespaces and storage behaviour |
| Buffer pool | Understand memory caching and diagnose related performance issues |
| Transaction internals | Analyse MVCC, undo, redo and transaction behaviour |
| Query engineering | Investigate optimizer decisions and inefficient execution plans |
| Index engineering | Diagnose index usage, selectivity and access-path problems |
| Concurrency | Understand locks, isolation and conflicting operations |
| Deadlock analysis | Reproduce and investigate deadlocks |
| Performance diagnostics | Identify CPU, memory, disk and query bottlenecks |
| Failure investigation | Analyse errors, crashes and unexpected behaviour |
| Root-cause analysis | Develop evidence-backed explanations and corrective actions |
| Reliability engineering | Improve database behaviour through controlled experiments |

---

# 4. MySQL L3 Architecture — Exactly Five Comprehensive Modules 📚

The L3 curriculum contains **exactly five comprehensive modules**.

Each module combines related concepts so that the level remains structured without sacrificing advanced engineering coverage.

```text
MYSQL L3 — ENGINEER
│
├── MODULE 01
│   MySQL Internals, InnoDB Storage Architecture,
│   Buffer Pool and Transaction Internals
│
├── MODULE 02
│   Advanced Query Optimisation, Index Engineering,
│   Execution Plans and Performance Diagnostics
│
├── MODULE 03
│   Transactions, MVCC, Locking, Isolation,
│   Deadlocks and Concurrency Engineering
│
├── MODULE 04
│   Database Debugging, Failure Investigation,
│   Root-Cause Analysis and Recovery Diagnostics
│
└── MODULE 05
    Performance and Reliability Engineering,
    Controlled Experiments and Engineering Capstone
```

## Module progression

```text
        UNDERSTAND INTERNALS
                 |
                 v
        INVESTIGATE QUERIES
                 |
                 v
       ANALYSE CONCURRENCY
                 |
                 v
       DEBUG DATABASE FAILURES
                 |
                 v
       ENGINEER RELIABLE SYSTEMS
```

Each module depends on concepts introduced in the previous modules.

However, real engineering problems do not always follow a perfect sequence.

You will revisit concepts when practical investigations require them. 🔄

---

# 5. Module 01 — MySQL Internals, InnoDB Storage Architecture, Buffer Pool and Transaction Internals 🔬

## Mission

Understand what happens inside MySQL after a query reaches the database server.

At L1, you learned the architecture conceptually.

At L2, you implemented tables, indexes and transactions.

Now you will investigate the internal mechanisms that make these features work.

## 5.1 MySQL server internals

Study:

- MySQL server architecture.
- Connection management.
- Client-server communication.
- Thread handling.
- SQL parsing and preparation.
- Optimizer and execution components.
- Storage-engine interface.
- InnoDB integration.
- Internal server metadata.
- Performance Schema instrumentation.
- Information Schema.
- Data dictionary concepts.

## 5.2 InnoDB architecture

Understand the internal storage engine responsible for transactional data management.

Study:

- InnoDB architecture.
- Storage structures.
- Tablespaces.
- Segments.
- Extents.
- Pages.
- Records.
- Record headers.
- Page directories.
- B+Tree structures.
- Clustered indexes.
- Secondary indexes.
- Internal record identifiers.
- Undo and redo interaction.

## 5.3 Page-level storage engineering

A database does not normally retrieve a single record by reading an isolated character from a disk file.

Storage engines organise information into pages.

Understand:

- Page structure.
- Page headers.
- Page trailers.
- Record placement.
- Page directories.
- Page splitting.
- Page merging.
- Free space.
- Page fragmentation.
- Logical versus physical organisation.

### Visual model

```text
TABLESPACE
    |
    v
  SEGMENT
    |
    v
  EXTENT
    |
    v
   PAGES
    |
    v
  RECORDS
```

Think of it like a warehouse. 📦

- Tablespace = Warehouse.
- Segment = Storage section.
- Extent = Group of storage units.
- Page = Storage container.
- Record = Individual item.

The analogy is simplified, but it helps establish the storage hierarchy.

## 5.4 InnoDB index internals

Study:

- B+Tree architecture.
- Root pages.
- Internal pages.
- Leaf pages.
- Clustered-index organisation.
- Secondary-index organisation.
- Primary-key storage implications.
- Index page splits.
- Index page merges.
- Composite index behaviour.
- Index fragmentation and page utilisation.

Understand why primary-key design affects secondary-index storage.

## 5.5 Buffer pool internals

The InnoDB buffer pool is an important memory structure.

It caches database pages in RAM to reduce expensive storage reads.

Study:

- Buffer pool architecture.
- Buffer pool instances.
- Free pages.
- Clean pages.
- Dirty pages.
- Page eviction.
- LRU-related management.
- Buffer pool reads and writes.
- Buffer pool hit ratio.
- Buffer pool resizing.
- Buffer pool pressure.
- Read-ahead mechanisms.

### Memory visualisation

```text
            APPLICATION QUERY
                    |
                    v
             REQUEST PAGE
                    |
                    v
             BUFFER POOL
                    |
             +------+------+
             |             |
             v             v
          PAGE HIT       PAGE MISS
             |             |
             v             v
          USE RAM      READ STORAGE
                           |
                           v
                      LOAD PAGE
                           |
                           v
                      BUFFER POOL
```

The goal is not simply to maximise the buffer pool.

You must understand workload, memory constraints and the behaviour of the operating system as well.

## 5.6 Transaction internals

Study:

- Transaction lifecycle.
- Transaction identifiers.
- Read views.
- Undo records.
- Redo records.
- Consistent reads.
- Locking reads.
- Commit behaviour.
- Rollback behaviour.
- Transaction history.
- Purge processing.
- Transaction metadata.

## 5.7 Undo and redo engineering

Understand the difference:

| Undo | Redo |
|---|---|
| Supports rollback | Supports crash recovery |
| Helps reconstruct older row versions | Helps reproduce durable changes |
| Important for MVCC | Important for durability |
| Used in transaction rollback | Used during recovery |

### Visual model

```text
             TRANSACTION
                  |
          +-------+-------+
          |               |
          v               v
        UNDO             REDO
          |               |
          v               v
   OLDER ROW VERSION   CHANGE RECOVERY
          |               |
          v               v
      ROLLBACK          DURABILITY
```

## 5.8 WAL and durability

Study:

- Write-ahead logging.
- Redo log architecture.
- Log sequence numbers.
- Checkpoints.
- Redo log flushing.
- Commit durability.
- Doublewrite mechanism.
- Crash recovery.
- Recovery-related configuration.

Understand how `innodb_flush_log_at_trx_commit` affects commit durability and performance.

## 5.9 Storage diagnostics

Practise investigating:

- Tablespace growth.
- Buffer pool pressure.
- Dirty-page behaviour.
- Index growth.
- Transaction history.
- Undo tablespace behaviour.
- Redo activity.
- Storage I/O.

### Important diagnostic tools

```sql
SHOW ENGINE INNODB STATUS;
```

```sql
SHOW GLOBAL STATUS LIKE 'Innodb_buffer_pool%';
```

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
```

```sql
SELECT *
FROM information_schema.innodb_trx;
```

Availability and exact output depend on the MySQL version and permissions.

## Module 01 practical outcome

Build an **InnoDB Internal Behaviour Observatory**.

The laboratory should:

- Inspect buffer pool status.
- Examine InnoDB transaction information.
- Inspect table and index metadata.
- Observe storage growth.
- Compare read-heavy and write-heavy workloads.
- Document how internal storage behaviour affects performance.

**Expected engineering outcome:** You can explain how MySQL organises data and investigate basic internal storage behaviour using observable evidence.

---

# 6. Module 02 — Advanced Query Optimisation, Index Engineering, Execution Plans and Performance Diagnostics ⚡

## Mission

Understand why MySQL chooses particular execution plans and how to diagnose inefficient queries.

At L2, you learned EXPLAIN and basic indexing.

Now you will investigate how query optimisation works and how different execution strategies affect performance.

## 6.1 Query optimiser internals

Study:

- Query optimisation lifecycle.
- Cost-based optimisation.
- Cardinality estimation.
- Selectivity.
- Table statistics.
- Index statistics.
- Histograms.
- Join ordering.
- Access-path selection.
- Predicate evaluation.
- Constant folding.
- Query transformation.
- Subquery optimisation.

## 6.2 Execution-plan engineering

Understand:

- EXPLAIN output.
- EXPLAIN FORMAT=JSON.
- EXPLAIN ANALYZE.
- Estimated versus actual rows.
- Access methods.
- Join algorithms.
- Materialisation.
- Temporary tables.
- Filesort.
- Index condition pushdown.
- Range optimisation.

Important distinction:

An execution plan is the database's chosen strategy, not a guarantee that the strategy will perform well under every workload.

## 6.3 Index engineering

Study:

- B+Tree index structure.
- Single-column indexes.
- Composite indexes.
- Covering indexes.
- Prefix indexes.
- Functional indexes.
- Descending indexes.
- FULLTEXT indexes.
- SPATIAL indexes.
- Index selectivity.
- Index cardinality.
- Index maintenance cost.
- Unused indexes.
- Redundant indexes.

## 6.4 Advanced indexing problems

Investigate:

- Why an index is not selected.
- Why a full table scan is chosen.
- Why an index scan is expensive.
- Why a composite index is not useful for a particular predicate.
- Why a low-selectivity index may not improve a query.
- How sorting interacts with indexes.
- How index condition pushdown changes execution.
- How covering indexes reduce additional row lookups.

## 6.5 Join performance engineering

Study:

- Nested-loop joins.
- Index nested-loop joins.
- Hash joins.
- Join buffering.
- Join order.
- Join cardinality.
- Join selectivity.
- Large intermediate results.
- Optimizer join transformations.

Remember that join algorithm availability and selection are version- and query-dependent.

## 6.6 Query rewrite engineering

Learn to investigate alternative query formulations.

Examples:

- JOIN versus subquery.
- EXISTS versus IN.
- UNION versus UNION ALL.
- Predicate placement.
- Sargable versus non-sargable conditions.
- Derived tables versus CTEs.
- Query simplification.
- Avoiding unnecessary sorting.
- Avoiding unnecessary column retrieval.

Do not assume that a shorter query is automatically faster.

The optimizer may transform different SQL formulations into similar execution plans.

## 6.7 Performance diagnostics

Study:

- Slow query log.
- Performance Schema.
- Statement digests.
- Query latency.
- Rows examined.
- Rows returned.
- CPU utilisation.
- Disk I/O.
- Memory pressure.
- Lock waits.
- Connection behaviour.
- Temporary-table activity.

## 6.8 Query optimisation laboratory

Investigate this query:

```sql
SELECT
    s.student_id,
    s.student_name,
    d.department_name

FROM students AS s

JOIN departments AS d
    ON s.department_id = d.department_id

WHERE s.department_id = 1
AND s.admission_year = 2024;
```

Your investigation:

1. Record the original execution plan.
2. Inspect existing indexes.
3. Examine table statistics.
4. Analyse estimated rows.
5. Create a justified composite index if appropriate.
6. Re-run EXPLAIN.
7. Measure actual execution.
8. Compare resource consumption.
9. Verify identical query results.

### Engineering evidence sheet

| Measurement | Before | After |
|---|---|---|
| Execution plan | Record | Record |
| Selected index | Record | Record |
| Estimated rows | Record | Record |
| Actual execution time | Measure | Measure |
| Rows examined | Record | Record |
| Result correctness | Verify | Verify |

Do not fill this table with invented results.

## Module 02 practical outcome

Build a **MySQL Query Performance Observatory**.

It should:

- Collect representative queries.
- Store execution-plan observations.
- Record query performance.
- Identify expensive query patterns.
- Compare indexing strategies.
- Document optimisation decisions.

**Expected engineering outcome:** You can investigate query plans, understand optimiser choices and justify performance improvements through measurements.

---

# 7. Module 03 — Transactions, MVCC, Locking, Isolation, Deadlocks and Concurrency Engineering 🔐

## Mission

Understand what happens when multiple transactions attempt to access or modify the same database simultaneously.

This module connects database internals with operating-system synchronisation and concurrent programming.

## 7.1 Transaction architecture

Study:

- Transaction lifecycle.
- Transaction boundaries.
- Commit.
- Rollback.
- Autocommit.
- Read-only transactions.
- Consistent reads.
- Locking reads.
- Transaction state.
- Long-running transactions.

## 7.2 ACID under engineering conditions

| Property | Engineering interpretation |
|---|---|
| Atomicity | A transaction is committed as a unit or rolled back |
| Consistency | Database constraints and application invariants remain valid |
| Isolation | Concurrent operations follow the selected isolation semantics |
| Durability | Committed changes survive failures according to durability guarantees and configuration |

Study the actual mechanisms and limitations behind each property.

## 7.3 MVCC internals

Multi-Version Concurrency Control allows different transactions to observe appropriate versions of data.

Study:

- Transaction IDs.
- Read views.
- Undo records.
- Version visibility.
- Consistent reads.
- Snapshot behaviour.
- Transaction history.
- Purge.
- Old-version retention.
- Long-running transactions.

### Visual model

```text
                ROW VALUE
                    |
          +---------+---------+
          |         |         |
          v         v         v
       VERSION 1 VERSION 2 VERSION 3
          |         |         |
          +---------+---------+
                    |
                    v
               READ VIEW
                    |
                    v
          TRANSACTION VISIBILITY
```

Different transactions may observe different versions depending on isolation and read-view rules.

## 7.4 Isolation-level engineering

Study:

- READ UNCOMMITTED.
- READ COMMITTED.
- REPEATABLE READ.
- SERIALIZABLE.

Investigate:

- Dirty reads.
- Non-repeatable reads.
- Phantom reads.
- Snapshot behaviour.
- Locking reads.
- Consistent reads.
- Isolation-specific trade-offs.

Do not assume that isolation-level names alone describe every practical behaviour.

InnoDB uses MVCC and locking mechanisms together, and its behaviour depends on transaction type, isolation level and query form.

## 7.5 Locking internals

Study:

- Shared locks.
- Exclusive locks.
- Record locks.
- Gap locks.
- Next-key locks.
- Intention locks.
- Insert intention locks.
- Metadata locks.
- Table-level locks.
- Lock compatibility.
- Lock wait queues.

## 7.6 Deadlocks

A deadlock occurs when transactions form a circular dependency in which each is waiting for a resource held by another.

Example:

```text
TRANSACTION A
      |
      v
LOCK RESOURCE 1
      |
      v
WAIT FOR RESOURCE 2
      |
      +-------------------+
                          |
                          v
                    DEADLOCK
                          ^
                          |
      +-------------------+
      |
      v
WAIT FOR RESOURCE 1
      |
      v
LOCK RESOURCE 2
TRANSACTION B
```

## 7.7 Reproduce a deadlock

Create a test table:

```sql
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    balance DECIMAL(12,2)
) ENGINE=InnoDB;
```

Insert records:

```sql
INSERT INTO accounts
VALUES
(1, 10000),
(2, 10000);
```

Open two independent database sessions.

### Session A

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 1;
```

### Session B

```sql
START TRANSACTION;

UPDATE accounts
SET balance = balance - 100
WHERE account_id = 2;
```

Now:

### Session A

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 2;
```

This may wait for Session B.

### Session B

```sql
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 1;
```

This creates a circular wait.

InnoDB may detect the deadlock and roll back one transaction.

The exact victim and timing are not predetermined.

Inspect:

```sql
SHOW ENGINE INNODB STATUS;
```

## 7.8 Deadlock prevention

Investigate:

- Consistent lock ordering.
- Short transactions.
- Appropriate indexes.
- Avoiding unnecessary locking.
- Reducing transaction scope.
- Retrying deadlock victims safely.
- Designing idempotent operations.

A deadlock is not necessarily evidence of a broken database.

It is a concurrency condition that applications must handle correctly.

## 7.9 Concurrency engineering

Study:

- Lost updates.
- Write-write conflicts.
- Read-write conflicts.
- Lock contention.
- Hot rows.
- Transaction throughput.
- Connection contention.
- Optimistic and pessimistic concurrency strategies.

## Module 03 practical outcome

Build a **MySQL Concurrency and Deadlock Laboratory**.

It should:

- Use multiple database sessions.
- Reproduce transaction conflicts.
- Observe lock waits.
- Reproduce deadlocks.
- Inspect InnoDB diagnostic output.
- Compare transaction ordering.
- Test retry behaviour.
- Document concurrency solutions.

**Expected engineering outcome:** You can explain and investigate how transactions interact under concurrent workloads.

---

# 8. Module 04 — Database Debugging, Failure Investigation, Root-Cause Analysis and Recovery Diagnostics 🧯

## Mission

Learn how to investigate unexpected database behaviour without guessing.

An engineer should be able to move from:

> "The database is broken."

To:

> "The application is experiencing connection timeouts because active sessions are exhausting the configured connection capacity, and the evidence indicates that connections are not being returned to the pool."

That is the difference between a complaint and an engineering diagnosis. 😎

## 8.1 Database debugging fundamentals

Study:

- Error classification.
- Error messages.
- MySQL error logs.
- Server status.
- Process inspection.
- Query investigation.
- Transaction investigation.
- Lock diagnostics.
- Metadata inspection.
- Configuration validation.

## 8.2 Connection failures

Investigate:

- Too many connections.
- Authentication failures.
- Connection timeouts.
- Network interruptions.
- Connection leaks.
- Idle sessions.
- Connection pool exhaustion.
- Server resource limitations.

## 8.3 Storage failures

Investigate:

- Disk exhaustion.
- Tablespace growth.
- Corruption symptoms.
- Storage I/O failures.
- Temporary-file growth.
- Binary-log growth.
- Incomplete writes.
- Filesystem issues.

Never attempt to repair suspected corruption by manually modifying InnoDB storage files.

Use supported diagnostic and recovery procedures.

## 8.4 Transaction failures

Investigate:

- Deadlocks.
- Lock wait timeouts.
- Long-running transactions.
- Rollback behaviour.
- Transaction history growth.
- Purge delays.
- Unexpected isolation behaviour.

## 8.5 Server failure investigation

Study:

- Startup failures.
- Shutdown behaviour.
- Error-log analysis.
- Crash recovery.
- Configuration errors.
- Incompatible upgrades.
- Plugin problems.
- Resource exhaustion.

## 8.6 Root-cause analysis

Use a structured RCA method.

### The 5 Whys technique

Example:

**Problem:** Application requests are timing out.

1. Why? Database queries are waiting for connections.
2. Why? The connection pool is exhausted.
3. Why? Connections remain occupied for too long.
4. Why? Some application operations do not close or release connections properly.
5. Why? The repository layer lacks reliable resource cleanup and timeout handling.

Possible root cause:

Incomplete connection lifecycle management.

Corrective action:

- Fix resource cleanup.
- Add connection timeouts.
- Add pool metrics.
- Add integration tests.
- Monitor connection utilisation.

The 5 Whys technique is useful, but it should be supported by evidence and not used as a substitute for technical investigation.

## 8.7 Incident timeline

Record incidents as a timeline.

```text
10:00 — First alert
10:02 — API latency increases
10:04 — Database connections reach threshold
10:07 — Investigation begins
10:12 — Connection leak identified
10:20 — Mitigation deployed
10:25 — Error rate returns to normal
10:40 — Verification completed
```

These timestamps are illustrative.

Real incident timelines must use actual logs and monitoring evidence.

## 8.8 Recovery diagnostics

Study:

- Crash recovery behaviour.
- Redo processing.
- Undo rollback.
- Checkpoint interactions.
- Recovery progress.
- Data consistency verification.
- Backup restoration verification.
- Binary log position.
- GTID state.
- Replication recovery considerations.

## 8.9 Diagnostic command toolkit

```sql
SHOW FULL PROCESSLIST;
```

```sql
SHOW ENGINE INNODB STATUS;
```

```sql
SHOW GLOBAL STATUS;
```

```sql
SHOW VARIABLES;
```

```sql
SELECT *
FROM information_schema.innodb_trx;
```

```sql
SELECT *
FROM performance_schema.data_locks;
```

```sql
SELECT *
FROM performance_schema.data_lock_waits;
```

Exact Performance Schema tables and fields depend on MySQL version and instrumentation availability.

## 8.10 Engineering documentation

Every investigation should produce:

- Problem description.
- Impact.
- Environment details.
- Evidence collected.
- Reproduction steps.
- Root cause.
- Corrective action.
- Verification results.
- Preventive actions.

## Module 04 practical outcome

Build a **MySQL Failure Investigation Toolkit**.

It should:

- Collect diagnostic information.
- Inspect connection behaviour.
- Inspect transaction states.
- Identify lock waits.
- Capture server configuration.
- Analyse error logs.
- Produce structured incident reports.

**Expected engineering outcome:** You can investigate a database failure systematically and produce an evidence-backed root-cause analysis.

---

# 9. Module 05 — Performance and Reliability Engineering, Controlled Experiments and Engineering Capstone 🏗️

## Mission

Combine the previous modules to engineer a database system that behaves predictably under realistic workloads.

This module is not about memorising another set of MySQL commands.

It is about making engineering decisions and proving their effectiveness.

## 9.1 Performance engineering

Study:

- Workload characterisation.
- Read/write ratios.
- Query latency.
- Transaction throughput.
- Tail latency.
- CPU bottlenecks.
- Memory bottlenecks.
- Storage bottlenecks.
- Network bottlenecks.
- Lock contention.
- Connection saturation.

## 9.2 Controlled experimentation

Every optimisation should have:

1. A clear hypothesis.
2. A baseline measurement.
3. A controlled change.
4. A repeatable workload.
5. A post-change measurement.
6. Correctness verification.
7. A documented conclusion.

Example:

```text
HYPOTHESIS
Composite index may reduce query work.
          |
          v
BASELINE
Record current execution behaviour.
          |
          v
CHANGE
Create candidate index.
          |
          v
RETEST
Run same workload.
          |
          v
COMPARE
Measure plan and resource behaviour.
          |
          v
DECISION
Keep or reject the change.
```

## 9.3 Benchmark engineering

Study:

- Benchmark design.
- Workload generation.
- Warm-up.
- Cold-cache considerations.
- Concurrency.
- Throughput.
- Latency percentiles.
- Resource utilisation.
- Measurement variance.
- Reproducibility.
- Result interpretation.

Tools may include:

- mysqlslap.
- sysbench.
- Performance Schema.
- MySQL Shell utilities where appropriate.
- Operating-system monitoring tools.

## 9.4 Reliability engineering

Study:

- Failure modes.
- Bottleneck analysis.
- Service dependencies.
- Database health.
- Operational limits.
- Failure detection.
- Recovery validation.
- Data integrity.
- Degraded operation.
- Safe retry behaviour.

## 9.5 Capacity and workload engineering

Investigate:

- Connection limits.
- Buffer pool sizing.
- Memory pressure.
- Disk growth.
- I/O capacity.
- Query concurrency.
- Index growth.
- Transaction duration.
- Workload spikes.

## 9.6 Engineering trade-offs

Understand that every improvement has costs.

| Engineering decision | Potential benefit | Potential cost |
|---|---|---|
| More indexes | Faster selected reads | Slower writes and more storage |
| Larger buffer pool | More cached pages | Less memory for other processes |
| Higher connection limit | More simultaneous sessions | Greater resource consumption |
| Stronger isolation | Stronger concurrency guarantees | More contention in some workloads |
| More replicas | Additional read capacity | More operational complexity |
| Longer backup retention | More recovery options | More storage cost |

An engineer must understand both sides.

## 9.7 Final capstone — DHritii MySQL Reliability Engineering Lab

Build a realistic system that can be observed, tested and diagnosed.

### Required components

**A. Database workload generator**

Generate controlled:

- Reads.
- Inserts.
- Updates.
- Deletes.
- Joins.
- Aggregations.
- Transactions.

**B. Performance observer**

Record:

- Query execution plans.
- Latency.
- Rows examined.
- Connection usage.
- Resource consumption.

**C. Concurrency laboratory**

Demonstrate:

- Simultaneous transactions.
- Lock waits.
- Deadlock detection.
- Retry behaviour.

**D. Storage observer**

Record:

- Table sizes.
- Index sizes.
- Buffer pool statistics.
- Transaction information.

**E. Failure investigation toolkit**

Collect:

- Error information.
- Process list.
- InnoDB status.
- Relevant Performance Schema information.
- Configuration details.

**F. Engineering report**

Document:

- Problems discovered.
- Evidence.
- Hypotheses.
- Experiments.
- Improvements.
- Limitations.
- Remaining risks.

## Final capstone architecture

```text
             DHritii APPLICATION
                      |
                      v
               MYSQL DATABASE
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       STORAGE      QUERIES    TRANSACTIONS
          |           |           |
          v           v           v
      OBSERVER     OPTIMIZER    LOCK ANALYSIS
          |           |           |
          +-----------+-----------+
                      |
                      v
               DIAGNOSTICS
                      |
                      v
              ROOT-CAUSE ANALYSIS
                      |
                      v
             CONTROLLED EXPERIMENT
                      |
                      v
              ENGINEERING REPORT
```

**Expected engineering outcome:** You can investigate database behaviour, conduct controlled performance experiments and justify reliability improvements using evidence.

---

# 10. Cross-Module Engineering Laboratories 🧪

These laboratories connect concepts across the five modules.

| Laboratory | Main concepts |
|---|---|
| InnoDB page investigation | Storage architecture and indexes |
| Buffer pool observatory | Memory and caching |
| Transaction history investigation | MVCC and undo |
| Query-plan comparison | Optimizer and indexing |
| Composite-index experiment | Selectivity and access paths |
| Join performance investigation | Join order and execution |
| Deadlock reproduction | Locking and concurrency |
| Connection exhaustion diagnosis | Server and application behaviour |
| Crash-recovery observation | Redo, undo and recovery |
| Performance benchmark | Workload and measurement |
| Root-cause analysis | Debugging and incident investigation |
| Reliability capstone | Integration of all L3 competencies |

## Laboratory evidence standard

Every lab must contain:

1. Objective.
2. Environment.
3. Initial state.
4. Reproduction procedure.
5. Commands and queries.
6. Expected behaviour.
7. Actual observations.
8. Explanation.
9. Engineering conclusion.

Do not write observations that you have not actually made.

---

# 11. Tools and Engineering Environment 🧰

You do not need an expensive enterprise server to start L3.

A modest local environment is sufficient for most conceptual and diagnostic laboratories.

## Core tools

| Tool | Purpose |
|---|---|
| MySQL Server | Database engine |
| MySQL Shell | Advanced MySQL administration and scripting |
| MySQL client | SQL interaction |
| MySQL Workbench | Database inspection and visual administration |
| EXPLAIN | Query-plan investigation |
| Performance Schema | Internal instrumentation |
| Information Schema | Metadata inspection |
| mysqlbinlog | Binary-log investigation |
| mysqldump | Logical backup |
| sysbench | Workload benchmarking |
| pytest | Automated application testing |
| Docker | Repeatable local environments |
| Git | Version control |
| Linux utilities | CPU, memory, disk and process diagnostics |

## Operating-system tools

Useful Linux commands include:

```bash
top
```

```bash
free -h
```

```bash
df -h
```

```bash
iostat -xz 1
```

```bash
ps aux
```

Some commands, such as `iostat`, require the relevant system package.

These tools help distinguish database problems from operating-system resource problems.

---

# 12. Version Awareness — Engineering Requires Precision ⚠️

MySQL internals and available diagnostic features can change across releases.

Therefore:

- Verify the server version before running advanced commands.
- Check whether a Performance Schema table exists.
- Check whether a variable is dynamic or static.
- Verify optimizer behaviour against the actual release.
- Avoid assuming that MariaDB behaves identically to MySQL.
- Record server configuration during experiments.
- Distinguish documented behaviour from observed behaviour.

Check your server:

```sql
SELECT VERSION();
```

Inspect a variable:

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
```

Inspect server status:

```sql
SHOW GLOBAL STATUS;
```

A professional engineering report should always record the environment in which an observation was made.

---

# 13. Academic and Competitive Examination Integration 🎓

L3 is primarily an engineering level, but the underlying concepts also support AKTU and GATE preparation.

## AKTU-oriented concepts

Prepare:

- InnoDB architecture.
- Database storage organisation.
- Buffer management.
- Index structures.
- Transaction management.
- ACID properties.
- Concurrency control.
- Locking mechanisms.
- Deadlocks.
- Isolation levels.
- Recovery mechanisms.
- Query optimisation.

## GATE-oriented concepts

Give particular attention to:

- B+Trees.
- Indexing.
- Relational algebra.
- Query optimisation.
- Functional dependencies.
- Transaction schedules.
- Conflict serializability.
- Recoverability.
- Lock-based concurrency control.
- Deadlock conditions.
- Database recovery.

## Practical connection

Do not learn these topics as isolated examination definitions.

For example:

When studying deadlocks, also reproduce a real deadlock using two MySQL sessions.

When studying B+Trees, inspect how indexes are represented and used.

When studying query optimisation, compare actual execution plans.

This creates both academic understanding and engineering ability.

---

# 14. Assessment and Mastery Verification 🏆

L3 completion is evidence-based.

Reading the modules is not enough.

You must demonstrate that you can investigate real database behaviour.

## Suggested assessment

| Area | Weight |
|---|---:|
| Internal architecture and storage | 20% |
| Query optimisation and indexing | 20% |
| Concurrency and transaction engineering | 20% |
| Debugging and root-cause analysis | 20% |
| Reliability capstone and documentation | 20% |
| **Total** | **100%** |

## Required completion evidence

- [ ] Explain important MySQL server components.
- [ ] Explain InnoDB storage organisation.
- [ ] Investigate clustered and secondary indexes.
- [ ] Inspect buffer pool information.
- [ ] Explain undo and redo.
- [ ] Understand MVCC and read views.
- [ ] Analyse query execution plans.
- [ ] Investigate index selection.
- [ ] Compare query performance.
- [ ] Reproduce a lock wait.
- [ ] Reproduce a deadlock.
- [ ] Explain isolation-level behaviour.
- [ ] Investigate database errors.
- [ ] Produce a root-cause analysis.
- [ ] Conduct a controlled benchmark.
- [ ] Document an engineering improvement.
- [ ] Complete the DHritii reliability capstone.

---

# 15. L3 Professional Engineering Standards 🌍

By the end of this level, your engineering habits should reflect the following principles.

## Principle 1 — Evidence before assumptions

Never declare a query slow because an index is missing without inspecting the actual execution behaviour.

## Principle 2 — Reproduce before fixing

A problem that cannot be reproduced is difficult to investigate reliably.

## Principle 3 — Measure before and after

An optimisation must demonstrate a meaningful improvement under a defined workload.

## Principle 4 — Protect correctness

A faster query that returns incorrect results is not an improvement.

## Principle 5 — Understand trade-offs

Every index, lock, configuration change and architectural decision has consequences.

## Principle 6 — Document findings

Professional engineering includes communicating what happened and why.

## Principle 7 — Respect production safety

Do not run destructive experiments against important databases.

---

# 16. Connection to Open Source and GSoC 🌱

L3 develops skills that are useful when investigating database software itself.

Potential activities include:

- Reproducing database bugs.
- Writing minimal SQL test cases.
- Understanding server error messages.
- Reading source-code documentation.
- Investigating optimizer behaviour.
- Building regression tests.
- Benchmarking database changes.
- Writing clear technical issue reports.

You should not begin by attempting to redesign MySQL internals.

First develop the ability to reproduce, observe and explain a behaviour accurately.

Then explore source code and contribute through an appropriate project's contribution process.

This is a useful bridge toward L6 innovation work.

---

# 17. Repository Architecture 📁

The recommended MySQL learning repository structure:

```text
02-mysql/
│
├── README.md
│
├── 01-understand/
│   ├── README.md
│   ├── 01-database-foundations-architecture-and-ecosystem.md
│   ├── 02-relational-theory-sql-foundations-and-data-modelling.md
│   ├── 03-mysql-data-types-sql-language-and-query-semantics.md
│   ├── 04-query-processing-optimisation-and-execution-architecture.md
│   └── 05-innodb-architecture-storage-internals-and-transaction-foundations.md
│
├── 02-implement/
│   ├── README.md
│   ├── 01-installation-and-environment-setup.md
│   ├── 02-server-administration-users-security-and-operational-management.md
│   ├── 03-database-schema-table-and-data-structure-implementation.md
│   ├── 04-sql-implementation-advanced-querying-and-database-programming.md
│   └── 05-testing-performance-backup-recovery-replication-and-deployment.md
│
├── 03-engineer/
│   ├── README.md
│   ├── 01-mysql-internals-innodb-storage-buffer-pool-and-transaction-internals.md
│   ├── 02-advanced-query-optimisation-index-engineering-and-performance-diagnostics.md
│   ├── 03-transactions-mvcc-locking-isolation-and-deadlock-engineering.md
│   ├── 04-database-debugging-failure-investigation-and-root-cause-analysis.md
│   └── 05-performance-reliability-engineering-and-capstone.md
│
├── 04-evaluate/
│   └── README.md
│
├── 05-operate/
│   └── README.md
│
└── 06-innovate/
    └── README.md
```

The module filenames above define the planned curriculum structure.

The MySQL L3 README is the roadmap; the five individual module documents will contain the complete lessons and laboratories.

---

# 18. What Comes After MySQL L3? 🗺️

After L3, the journey continues.

```text
MYSQL
  |
  v
L1 — UNDERSTAND
  |
  v
L2 — IMPLEMENT
  |
  v
L3 — ENGINEER
  |
  v
L4 — EVALUATE
  |
  v
L5 — OPERATE
  |
  v
L6 — INNOVATE
```

## L4 — Evaluate

You will learn to compare MySQL with other database technologies and make evidence-backed architecture decisions.

Focus:

- Workload analysis.
- Database comparisons.
- Benchmark methodology.
- Consistency and scalability trade-offs.
- Architecture selection.
- Technical decision records.

## L5 — Operate

You will learn how to run MySQL in production.

Focus:

- Infrastructure.
- Security.
- High availability.
- Backup and recovery operations.
- Monitoring.
- Capacity planning.
- Incident response.
- Operational automation.

## L6 — Innovate

You will explore deeper engineering and open-source contribution.

Focus:

- Source-code exploration.
- Defect reproduction.
- Regression testing.
- Benchmark development.
- Patch engineering.
- Code review.
- Open-source contribution.

---

# 19. Final L3 Learning Contract 🤝

By entering MySQL L3, you are committing to a different way of learning.

You will not simply ask:

"Which command fixes this problem?"

You will learn to ask:

1. What exactly is happening?
2. What evidence supports the observation?
3. Which internal component is involved?
4. Can I reproduce the behaviour?
5. What alternative explanations exist?
6. What is the root cause?
7. What is the safest correction?
8. How will I verify the correction?
9. Did the solution introduce another problem?
10. Can I explain the result to another engineer?

These questions are more valuable than memorising hundreds of commands.

**The objective is not to become someone who knows MySQL syntax. The objective is to become someone who can reason about MySQL as a complex software system.** 🧠

---

# 20. Level Completion Statement 🏁

MySQL L3 contains exactly five comprehensive modules covering:

1. Internal architecture and storage engineering.
2. Query optimisation and index engineering.
3. Transactions and concurrency engineering.
4. Debugging and root-cause analysis.
5. Performance and reliability engineering.

The curriculum is designed to move from internal understanding to practical investigation and evidence-backed engineering.

**MySQL L3 — Engineer: Roadmap established.** 🔬

Practical mastery will be demonstrated through the five modules, laboratories and final capstone.

**Now we stop treating the database as a black box and start opening the engineering toolbox.** 🛠️🚀
