# 🍎 MySQL L1 — UNDERSTAND
## Complete Database Foundations, Architecture & Internal Working

**Subject:** 04 — Database Management Systems & Database Engineering  
**Technology:** MySQL  
**Tier:** A — Deep Engineering  
**Mastery Level:** L1 — Understand  
**Total Modules:** 5  
**Learning Mode:** Conceptual Understanding + Architectural Exploration + Technical Reasoning

---

# 🧭 1. Welcome to L1 — Understand!

Welcome to the first level of MySQL engineering! 🚀

Before building a database, we must understand what a database actually is.

Before optimising queries, we must understand how queries execute.

Before investigating storage problems, we must understand how information is physically organised.

And before becoming a database engineer, we must understand the engineering decisions hidden behind a database system.

Imagine that you are entering a huge library. 📚

You can see thousands of books, but you don't know:

- How books are organised.
- How their locations are recorded.
- How multiple people access them.
- How missing books are detected.
- How information is protected.
- How the library recovers after an accident.

You can still read a book, but you don't understand how the library works.

**L1 is about understanding the library before becoming the person responsible for engineering it.** 🧠

---

# 🎯 2. What Will You Become Capable of After L1?

By completing this level, you should be able to:

### Database foundations
- Explain what data, databases and DBMSs are.
- Distinguish DBMS, RDBMS and database servers.
- Understand the relational model.
- Explain relationships between tables.
- Understand keys and constraints.
- Recognise database design problems.
- Understand normalisation and denormalisation.

### MySQL architecture
- Explain MySQL client-server architecture.
- Understand the responsibilities of the MySQL server.
- Identify the SQL layer and storage-engine layer.
- Explain the purpose of storage engines.
- Understand InnoDB's position in MySQL.
- Recognise important internal components.

### SQL understanding
- Understand SQL language categories.
- Recognise different data types.
- Understand SQL expressions and operators.
- Explain how queries retrieve related information.
- Understand joins, subqueries, CTEs and window functions.
- Understand NULL and type-conversion behaviour.

### Query processing
- Explain the SQL execution lifecycle.
- Understand parsing and optimisation.
- Recognise logical and physical execution plans.
- Understand cost-based optimisation.
- Interpret the purpose of EXPLAIN.

### Storage and transactions
- Understand how InnoDB organises data.
- Understand pages, records and tablespaces.
- Explain clustered and secondary indexes.
- Understand B+Tree indexing.
- Understand buffer-pool fundamentals.
- Explain ACID properties.
- Understand redo logs, undo logs and MVCC.

**L1 success means you can explain how the important pieces connect, rather than merely defining them individually.** 🔥

---

# 🗺️ 3. L1 Learning Architecture

L1 contains exactly five comprehensive modules.

```text
                    MYSQL L1
                   UNDERSTAND
                       │
        ┌──────────────┼──────────────┐
        │              │              │
        ▼              ▼              ▼
    MODULE 01       MODULE 02       MODULE 03
    Foundations     Relational      SQL & Data
    & Architecture  Theory          Types
        │              │              │
        └──────────────┼──────────────┘
                       │
                       ▼
                MODULE 04
             Query Processing
             & Optimisation
                       │
                       ▼
                MODULE 05
              InnoDB Internals
             Storage & Transactions
                       │
                       ▼
                 L1 MASTERY
```

Think of these modules as five floors of the same building. 🏢

You cannot properly understand the fifth floor if the foundations of the first four are missing.

---

# 📚 4. Complete Module Breakdown

## 🧩 MODULE 01 — Database Foundations, MySQL Architecture and Ecosystem

**Filename:**

`01-database-foundations-architecture-and-ecosystem.md`

### Mission 🎯

Understand what databases are, why database management systems exist and how MySQL is organised as a database server.

### Part A — Understanding Data and Databases

- What is data?
- Data vs information.
- Structured data.
- Semi-structured data.
- Unstructured data.
- What is a database?
- Why do applications need databases?
- File-based storage vs database storage.
- Problems with ordinary file storage.
- Data redundancy.
- Data inconsistency.
- Concurrent access problems.
- Data integrity.
- Data security.
- Data persistence.
- Database scalability.

### Part B — Database Management Systems

- What is a DBMS?
- Why was DBMS developed?
- DBMS architecture.
- Database administrator.
- Database users.
- Database applications.
- Database engine.
- Database server.
- Database client.
- Database instance.
- Database schema.
- Database state.
- Database catalogue.
- Metadata.
- Data independence.
- Logical data independence.
- Physical data independence.

### Part C — Database Categories

- Relational databases.
- Hierarchical databases.
- Network databases.
- Object-oriented databases.
- Document databases.
- Key-value databases.
- Wide-column databases.
- Graph databases.
- Vector databases.
- Columnar databases.
- Time-series databases.
- Search-oriented databases.

Understand where MySQL fits into this ecosystem.

### Part D — Relational Database Management Systems

- What is an RDBMS?
- Relational model.
- Tables.
- Rows.
- Columns.
- Domains.
- Relations.
- Tuples.
- Attributes.
- Primary keys.
- Foreign keys.
- Referential integrity.
- Constraints.
- Relationships.
- Relational database advantages.
- RDBMS limitations.

### Part E — Introduction to MySQL

- MySQL introduction.
- MySQL history.
- MySQL ecosystem.
- MySQL Community Server.
- MySQL Enterprise ecosystem.
- MySQL Server.
- MySQL client tools.
- MySQL Shell.
- MySQL Workbench.
- MySQL connectors.
- MySQL protocol.
- MySQL distributions.
- MySQL release families.
- MySQL versioning.
- MySQL documentation ecosystem.
- MySQL vs MariaDB distinction.

### Part F — MySQL Client-Server Architecture

- Client-server model.
- Application-to-database communication.
- Client connection.
- Server connection handling.
- Authentication.
- SQL request.
- SQL response.
- Connection termination.
- MySQL network protocol fundamentals.
- Server-side processing.
- Client-side responsibilities.

### Part G — MySQL Server Architecture

- MySQL server overview.
- SQL layer.
- Parser.
- Optimiser.
- Execution layer.
- Storage-engine interface.
- Storage engines.
- InnoDB.
- Server background threads.
- Connection management.
- Memory structures.
- Data directory.
- System databases.
- Server configuration.

### Part H — Storage-Engine Ecosystem

- Storage-engine concept.
- Why MySQL has storage engines.
- InnoDB.
- MyISAM.
- MEMORY.
- CSV.
- ARCHIVE.
- NDB Cluster awareness.
- Transactional vs non-transactional engines.
- Storage-engine capabilities.
- Engine selection considerations.

### Part I — System Schemas and Metadata

- `mysql` system schema.
- `information_schema`.
- `performance_schema`.
- `sys` schema.
- Data dictionary.
- Metadata.
- Server variables.
- Status variables.
- Server logs.
- Configuration options.

### Visualisation Laboratory 🔬

Create a conceptual map showing:

```text
               YOUR APPLICATION
                      │
                      ▼
               DATABASE CONNECTOR
                      │
                      ▼
                 MYSQL CLIENT
                      │
                      ▼
                 MYSQL SERVER
                      │
             ┌────────┴────────┐
             ▼                 ▼
          SQL LAYER       CONNECTIONS
             │
             ▼
       STORAGE ENGINE
             │
             ▼
           INNODB
             │
             ▼
         DATA FILES
```

### Expected outcome

You should be able to explain what MySQL is, why it exists and how an application communicates with the MySQL server.

---

## 🧩 MODULE 02 — Relational Theory, SQL Foundations and Data Modelling

**Filename:**

`02-relational-theory-sql-foundations-and-data-modelling.md`

### Mission 🎯

Understand the mathematical and logical foundation of relational databases.

This module teaches you to design data correctly before writing implementation queries.

### Part A — Relational Model

- Relational database concepts.
- Relation.
- Tuple.
- Attribute.
- Domain.
- Relation schema.
- Relation instance.
- Degree of a relation.
- Cardinality of a relation.
- Relation properties.
- Set-based thinking.
- Duplicate rows and relational theory.
- Mathematical foundations of relations.

### Part B — Keys

- Super key.
- Candidate key.
- Primary key.
- Alternate key.
- Foreign key.
- Composite key.
- Natural key.
- Surrogate key.
- Unique key.
- Referential integrity.
- Key selection.
- Key-design mistakes.

### Part C — Functional Dependencies

- Functional dependency.
- Determinant.
- Full functional dependency.
- Partial dependency.
- Transitive dependency.
- Attribute closure.
- Candidate-key identification.
- Armstrong's axioms.
- Functional dependency inference.

### Part D — Database Relationships

- One-to-one relationship.
- One-to-many relationship.
- Many-to-many relationship.
- Self-referencing relationship.
- Optional relationship.
- Mandatory relationship.
- Associative entities.
- Junction tables.
- Relationship cardinality.
- Participation constraints.

### Part E — Entity Relationship Modelling

- Entity.
- Attribute.
- Relationship.
- Primary identifier.
- Weak entity.
- Strong entity.
- Composite attribute.
- Multivalued attribute.
- Derived attribute.
- ER diagrams.
- Cardinality notation.
- Participation notation.
- ER-to-relational mapping.

### Part F — Normalisation

- Why normalisation exists.
- Data redundancy.
- Update anomalies.
- Insertion anomalies.
- Deletion anomalies.
- First Normal Form.
- Second Normal Form.
- Third Normal Form.
- Boyce-Codd Normal Form.
- Higher normal forms awareness.
- Functional dependencies and normalisation.
- Lossless decomposition.
- Dependency preservation.

### Part G — Denormalisation

- Why denormalisation is used.
- Read-performance trade-offs.
- Controlled redundancy.
- Reporting-oriented models.
- Materialised data concepts.
- Update complexity.
- Consistency risks.
- When not to denormalise.

### Part H — Relational Algebra

- Selection.
- Projection.
- Union.
- Set difference.
- Cartesian product.
- Rename.
- Intersection.
- Join.
- Theta join.
- Equi join.
- Natural join.
- Division.
- Relational algebra expressions.

### Part I — Data Modelling Engineering

- Conceptual data model.
- Logical data model.
- Physical data model.
- Naming conventions.
- Data ownership.
- Domain modelling.
- Constraint planning.
- Referential actions.
- Schema evolution awareness.
- Data integrity strategy.

### Visualisation Laboratory 🔬

Model a university.

```text
                UNIVERSITY
                    │
          ┌─────────┼─────────┐
          ▼         ▼         ▼
      DEPARTMENT  STUDENT   TEACHER
          │         │         │
          │         │         │
          ▼         ▼         ▼
        COURSE ─ REGISTRATION
                    │
                    ▼
                  RESULT
```

The final ER diagram must show the correct relationships and cardinalities rather than simply connecting boxes.

### Expected outcome

You should be able to convert a real-world information problem into a logically structured relational database design.

---

## 🧩 MODULE 03 — MySQL Data Types, SQL Language and Query Semantics

**Filename:**

`03-data-types-sql-language-and-query-semantics.md`

### Mission 🎯

Understand how MySQL represents values and how SQL expresses operations over relational data.

### Part A — SQL Foundations

- What is SQL?
- SQL characteristics.
- Declarative programming.
- SQL standards.
- MySQL SQL dialect.
- SQL statements.
- SQL commands.
- SQL execution context.

### Part B — SQL Language Categories

- DDL.
- DML.
- DQL.
- DCL.
- TCL.
- CREATE.
- ALTER.
- DROP.
- TRUNCATE.
- INSERT.
- UPDATE.
- DELETE.
- SELECT.
- GRANT.
- REVOKE.
- COMMIT.
- ROLLBACK.
- SAVEPOINT.

### Part C — Numeric Data Types

- TINYINT.
- SMALLINT.
- MEDIUMINT.
- INT.
- BIGINT.
- DECIMAL.
- NUMERIC.
- FLOAT.
- DOUBLE.
- Signed and unsigned values.
- Precision.
- Scale.
- Numeric overflow.
- Numeric representation.

### Part D — Character and Binary Data Types

- CHAR.
- VARCHAR.
- TEXT.
- TINYTEXT.
- MEDIUMTEXT.
- LONGTEXT.
- BINARY.
- VARBINARY.
- BLOB.
- TINYBLOB.
- MEDIUMBLOB.
- LONGBLOB.
- Character length.
- Byte length.
- Storage considerations.

### Part E — Temporal Data Types

- DATE.
- TIME.
- DATETIME.
- TIMESTAMP.
- YEAR.
- Date and time functions.
- Time-zone implications.
- Date arithmetic.
- Invalid temporal values.
- Temporal precision.

### Part F — Specialised Types

- JSON.
- ENUM.
- SET.
- Spatial types.
- GEOMETRY.
- POINT.
- LINESTRING.
- POLYGON.
- Generated columns.
- Boolean representation.
- Binary UUID representation.

### Part G — NULL and Type Semantics

- What NULL means.
- NULL vs zero.
- NULL vs empty string.
- Three-valued logic.
- IS NULL.
- IS NOT NULL.
- NULL propagation.
- COALESCE.
- NULLIF.
- Type coercion.
- Explicit casting.
- Implicit conversion.
- Comparison behaviour.
- SQL mode implications.

### Part H — Character Sets and Collations

- Character encoding.
- Unicode.
- UTF-8.
- `utf8mb4`.
- Character sets.
- Collations.
- Case sensitivity.
- Accent sensitivity.
- Binary comparison.
- Sorting behaviour.
- String comparison.
- Collation compatibility.

### Part I — SQL Expressions and Operators

- Arithmetic operators.
- Comparison operators.
- Logical operators.
- Bitwise operators.
- String expressions.
- Pattern matching.
- LIKE.
- REGEXP.
- BETWEEN.
- IN.
- EXISTS.
- CASE.
- IF.
- NULL-safe equality.
- Expression evaluation.

### Part J — SQL Functions

- String functions.
- Numeric functions.
- Date functions.
- Aggregate functions.
- JSON functions.
- Conversion functions.
- Conditional functions.
- Mathematical functions.
- Information functions.
- Window functions.

### Part K — Query Semantics

- SELECT structure.
- FROM.
- WHERE.
- GROUP BY.
- HAVING.
- ORDER BY.
- LIMIT.
- DISTINCT.
- JOIN.
- Subqueries.
- CTEs.
- Recursive CTEs.
- Window functions.
- Set operations.
- Logical query processing order.
- Result-set semantics.

### Visualisation Laboratory 🔬

Understand how data types act like containers.

```text
                  MYSQL VALUE
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
       NUMERIC       TEXTUAL      TEMPORAL
          │            │            │
          ▼            ▼            ▼
       INT           VARCHAR       DATE
       BIGINT        TEXT          TIME
       DECIMAL       CHAR          DATETIME
       DOUBLE        BLOB          TIMESTAMP
```

A data type is not merely a label.

It determines how values are represented, compared, stored and processed.

### Expected outcome

You should be able to select appropriate MySQL data types and reason about SQL expression behaviour.

---

## 🧩 MODULE 04 — Query Processing, Optimisation and Execution Architecture

**Filename:**

`04-query-processing-optimisation-and-execution-architecture.md`

### Mission 🎯

Understand how MySQL transforms a SQL statement into an execution strategy.

### Part A — Query Lifecycle

- Client request.
- Connection handling.
- Authentication context.
- SQL parsing.
- Syntax validation.
- Semantic validation.
- Name resolution.
- Query representation.
- Query optimisation.
- Execution plan.
- Execution.
- Result generation.
- Response transmission.

### Part B — Parsing and Query Representation

- SQL grammar.
- Tokens.
- Lexical analysis.
- Parsing.
- Parse trees.
- Internal query representation.
- Table and column resolution.
- Expression representation.
- Query validation.

### Part C — Query Optimisation

- What is query optimisation?
- Why optimisation is necessary.
- Rule-based optimisation concepts.
- Cost-based optimisation.
- Query transformations.
- Predicate simplification.
- Predicate pushdown.
- Constant folding.
- Subquery optimisation.
- Join reordering.
- Derived-table optimisation.
- CTE optimisation.
- Optimiser limitations.

### Part D — Execution Plans

- What is an execution plan?
- Logical plan.
- Physical plan.
- EXPLAIN.
- EXPLAIN FORMAT=JSON.
- EXPLAIN FORMAT=TREE.
- EXPLAIN ANALYZE.
- Table access methods.
- Full table scans.
- Index lookups.
- Range scans.
- Ref access.
- Const access.
- Join execution.
- Temporary tables.
- Sorting operations.

### Part E — Join Algorithms

- Nested-loop joins.
- Index nested-loop joins.
- Hash joins.
- Block nested-loop historical/version-aware context.
- Join ordering.
- Join cost.
- Join selectivity.
- Join buffering.

### Part F — Optimiser Statistics

- Table statistics.
- Index statistics.
- Cardinality.
- Selectivity.
- Histograms.
- Data distribution.
- Statistics collection.
- Statistics accuracy.
- Cost estimation.
- Estimation errors.

### Part G — Indexing and Optimiser Interaction

- Index availability.
- Index selection.
- Composite indexes.
- Covering indexes.
- Index condition pushdown.
- Multi-Range Read.
- Batched Key Access.
- Index selectivity.
- Index maintenance cost.
- Index-related trade-offs.

### Part H — Advanced Query Processing

- Subquery transformations.
- Semijoin optimisation.
- Antijoin optimisation.
- CTE materialisation.
- Window-function execution.
- Aggregation strategies.
- Sorting.
- Temporary-table usage.
- Query rewrite.
- Prepared statements.
- Optimiser hints.
- Optimiser trace.

### Part I — Performance Reasoning

- Query latency.
- Throughput.
- Query complexity.
- Data volume.
- Index effectiveness.
- I/O cost.
- Memory cost.
- CPU cost.
- Network cost.
- Execution-plan stability.
- Performance regression.
- Query optimisation misconceptions.

### Visualisation Laboratory 🔬

Imagine a restaurant receiving an order.

The SQL query is the customer's request.

The parser understands the order.

The optimiser decides the best route to prepare it.

The execution engine performs the work.

The storage engine retrieves the required ingredients.

```text
                 SQL QUERY
                     │
                     ▼
                   PARSER
                     │
                     ▼
             QUERY REPRESENTATION
                     │
                     ▼
                 OPTIMISER
                     │
                     ▼
              EXECUTION PLAN
                     │
                     ▼
              EXECUTION ENGINE
                     │
                     ▼
              STORAGE ENGINE
                     │
                     ▼
                QUERY RESULT
```

This is a conceptual model; actual MySQL execution includes more detailed internal stages.

### Expected outcome

You should be able to explain how a query is processed and why different execution plans can produce different performance.

---

## 🧩 MODULE 05 — InnoDB Architecture, Storage Internals and Transaction Foundations

**Filename:**

`05-innodb-architecture-storage-and-transaction-foundations.md`

### Mission 🎯

Understand how MySQL stores records, retrieves information, maintains transactions and recovers from failures.

This is one of the most important modules in the entire MySQL programme.

### Part A — Storage Engine Fundamentals

- Storage-engine responsibilities.
- SQL layer vs storage engine.
- InnoDB architecture.
- InnoDB features.
- Transactional storage.
- Referential integrity.
- Row-level locking.
- Crash recovery.
- Storage-engine interfaces.

### Part B — InnoDB Storage Architecture

- InnoDB tablespaces.
- System tablespace.
- File-per-table tablespaces.
- General tablespaces.
- Undo tablespaces.
- Temporary tablespaces.
- Data files.
- Pages.
- Extents.
- Segments.
- Records.
- Record headers.
- Page organisation.
- Page directory.
- Free space.
- Page splits.
- Page merges.

### Part C — Index Architecture

- What is an index?
- Why indexes exist.
- B-Tree.
- B+Tree.
- Clustered indexes.
- Secondary indexes.
- Primary-key organisation.
- Index records.
- Index traversal.
- Index lookup.
- Composite indexes.
- Covering indexes.
- Index selectivity.
- Index maintenance.
- Index storage overhead.

### Part D — InnoDB Memory Architecture

- Buffer pool.
- Buffer-pool pages.
- Buffer-pool instances.
- Page caching.
- Dirty pages.
- Clean pages.
- Page flushing.
- LRU management concepts.
- Buffer-pool misses.
- Memory pressure.
- Buffer-pool sizing awareness.

### Part E — Redo and Undo Architecture

- Why redo logs exist.
- Why undo logs exist.
- Redo logging.
- Undo logging.
- Write-ahead logging principles.
- Log sequence concepts.
- Commit durability.
- Rollback.
- Crash recovery.
- Checkpoints.
- Log flushing.
- Purge processing.

### Part F — Doublewrite and Change Buffering

- Doublewrite buffer.
- Torn-page problem.
- Page-write protection.
- Change buffer.
- Secondary-index changes.
- Deferred index-page operations.
- Change-buffer limitations.
- Adaptive Hash Index.
- Internal performance trade-offs.

### Part G — Transaction Foundations

- What is a transaction?
- Transaction lifecycle.
- BEGIN.
- COMMIT.
- ROLLBACK.
- ACID properties.
- Atomicity.
- Consistency.
- Isolation.
- Durability.
- Autocommit.
- Savepoints.
- Transaction boundaries.
- Transaction failure.

### Part H — MVCC and Isolation

- Concurrency.
- Concurrent readers and writers.
- Multi-Version Concurrency Control.
- Row versions.
- Undo-based version reconstruction.
- Read views.
- Consistent reads.
- Current reads.
- Snapshot concepts.
- Isolation levels.
- Read Uncommitted.
- Read Committed.
- Repeatable Read.
- Serializable.
- Dirty reads.
- Non-repeatable reads.
- Phantom reads.
- Locking interactions.

### Part I — InnoDB Locking Fundamentals

- Record locks.
- Gap locks.
- Next-key locks.
- Intention locks.
- Insert intention locks.
- Metadata locks.
- Shared locks.
- Exclusive locks.
- Lock contention.
- Deadlocks.
- Lock waits.
- Transaction duration.

### Part J — Crash Recovery Fundamentals

- Why database crashes happen.
- Process crashes.
- Operating-system failures.
- Power failures.
- Storage failures.
- Redo recovery.
- Undo recovery.
- Checkpoint concepts.
- Durability.
- Recovery consistency.
- Recovery limitations.

### Visualisation Laboratory 🔬

Imagine an office where every employee is editing the same document.

The database must allow people to work without corrupting one another's information.

```text
                  TRANSACTION
                       │
            ┌──────────┴──────────┐
            ▼                     ▼
        REDO LOG              UNDO LOG
            │                     │
            ▼                     ▼
      RECOVERY SUPPORT       OLD VERSIONS
            │                     │
            └──────────┬──────────┘
                       ▼
                  INNODB DATA
                       │
                       ▼
                 BUFFER POOL
                       │
                       ▼
                 DATA PAGES
```

This diagram is conceptual.

Redo and undo serve different purposes, and their actual internal interactions are more sophisticated than this simplified representation.

### Expected outcome

You should be able to explain how InnoDB stores information, uses indexes, manages transactions and supports recovery.

---

# 🧠 5. Cross-Module Knowledge Connections

The most important learning happens when different concepts connect.

Consider the following scenario:

A student registers for a course.

```text
             STUDENT REGISTRATION
                       │
                       ▼
               RELATIONAL DESIGN
                       │
                       ▼
                TABLE STRUCTURE
                       │
                       ▼
                  SQL QUERY
                       │
                       ▼
              QUERY OPTIMISATION
                       │
                       ▼
                 INDEX LOOKUP
                       │
                       ▼
                 INNODB PAGE
                       │
                       ▼
                  TRANSACTION
                       │
                       ▼
                   COMMIT
```

One simple application operation touches multiple database concepts.

That is why the modules are connected rather than independent chapters.

---

# 🔬 6. Practical Laboratories and Concept Experiments

L1 is primarily an understanding level, but understanding should be tested through small experiments.

These are observation laboratories, not full implementation projects.

## Lab 01 — Database vs File Storage

**Goal:** Understand why database management systems exist.

Compare:

- A CSV file.
- A JSON document.
- A relational table.

Investigate:

- Data duplication.
- Data consistency.
- Concurrent access.
- Relationships.
- Validation.
- Query complexity.

## Lab 02 — Relational Modelling

**Goal:** Design a university database.

Identify:

- Entities.
- Attributes.
- Primary keys.
- Foreign keys.
- Relationships.
- Functional dependencies.

Draw an ER diagram.

## Lab 03 — Data-Type Selection

**Goal:** Select appropriate data types for a student-management database.

Investigate:

- INT vs BIGINT.
- DECIMAL vs DOUBLE.
- CHAR vs VARCHAR.
- DATE vs DATETIME.
- NULL vs DEFAULT.
- JSON vs relational columns.

Explain each decision.

## Lab 04 — Query Execution Observation

**Goal:** Understand how MySQL chooses an execution strategy.

Observe:

- EXPLAIN.
- EXPLAIN ANALYZE.
- Full table scan.
- Index lookup.
- Join plans.
- Estimated rows.
- Actual execution behaviour.

Do not assume that an index always produces a faster query.

## Lab 05 — InnoDB Architecture Exploration

**Goal:** Understand InnoDB's storage model.

Investigate:

- Tablespaces.
- Pages.
- Clustered indexes.
- Secondary indexes.
- Buffer pool.
- Redo logs.
- Undo logs.

Create an architecture diagram connecting these components.

---

# 🏗️ 7. L1 Mini Project — University Database Architecture Blueprint

Before proceeding to L2, prepare a complete conceptual design for a university database.

## Project requirements

The system should support:

- Student registration.
- Department management.
- Teacher management.
- Course management.
- Examination records.
- Attendance.
- Course enrolment.

## Deliverables

1. Problem statement.
2. Requirements document.
3. Entity identification.
4. Attribute identification.
5. ER diagram.
6. Primary-key selection.
7. Foreign-key relationships.
8. Functional dependency analysis.
9. Normalisation analysis.
10. Conceptual architecture diagram.
11. Data-type selection proposal.
12. Explanation of how MySQL would support the system.

At L1, this is an architecture and design exercise.

Full implementation belongs to L2.

---

# 🎓 8. AKTU and GATE Integration

Academic concepts will be integrated into each module.

## AKTU-oriented preparation

Prepare explanations for:

- DBMS and RDBMS.
- Database architecture.
- Relational model.
- Keys.
- ER diagrams.
- Normalisation.
- SQL.
- Data types.
- Query processing.
- Indexing.
- ACID properties.
- Transactions.
- Database recovery.

## GATE-oriented preparation

Focus on:

- Relational algebra.
- Functional dependencies.
- Attribute closure.
- Candidate keys.
- Normalisation.
- SQL query reasoning.
- Transaction schedules.
- Serializability.
- Concurrency.
- Indexing.
- File organisation.
- Query optimisation.
- Recovery concepts.

## Examination principle

Do not memorise a definition without understanding its mechanism.

For every important concept, be prepared to:

1. Define it.
2. Explain why it exists.
3. Draw its architecture or representation.
4. Give an example.
5. Explain its limitations.
6. Compare it with related concepts.

---

# 🧪 9. L1 Assessment Framework

L1 completion requires evidence of conceptual understanding.

| Assessment | Expected evidence |
|---|---|
| Database foundations | Explain DBMS and RDBMS |
| MySQL architecture | Draw client-server architecture |
| Relational modelling | Create an ER diagram |
| Functional dependencies | Identify keys and dependencies |
| Normalisation | Analyse a schema |
| SQL semantics | Explain query behaviour |
| Data types | Justify type selection |
| Query processing | Explain the execution lifecycle |
| InnoDB storage | Draw storage architecture |
| Transactions | Explain ACID and MVCC |

### Suggested mastery score

| Performance | Interpretation |
|---|---|
| Below 50% | Foundations need revision |
| 50–69% | Basic understanding |
| 70–84% | Good conceptual understanding |
| 85–94% | Strong understanding |
| 95–100% | Excellent theoretical mastery |

A high score alone does not establish engineering mastery; practical evidence is also required as you progress through later levels.

---

# 🔗 10. Connection to the Next Mastery Levels

L1 establishes the conceptual foundation.

The remaining levels transform that foundation into engineering capability.

```text
             L1 — UNDERSTAND
                     │
                     ▼
             L2 — IMPLEMENT
                     │
                     ▼
              L3 — ENGINEER
                     │
                     ▼
              L4 — EVALUATE
                     │
                     ▼
               L5 — OPERATE
                     │
                     ▼
              L6 — INNOVATE
```

### L2 — Implement

You will install MySQL, create databases, implement schemas, write SQL and integrate applications.

### L3 — Engineer

You will investigate internals, diagnose problems, analyse query plans and understand difficult concurrency behaviour.

### L4 — Evaluate

You will compare database systems, benchmark workloads and justify architectural decisions.

### L5 — Operate

You will deploy, secure, monitor, back up and recover production database systems.

### L6 — Innovate

You will explore source code, reproduce defects, build tests, benchmark behaviour and investigate potential improvements.

---

# 🏆 11. L1 Final Mastery Checklist

Before progressing to L2, verify that you can explain:

- [ ] What data and information mean.
- [ ] Why databases exist.
- [ ] DBMS vs RDBMS.
- [ ] Database server vs client.
- [ ] Relational database concepts.
- [ ] Tables, tuples and attributes.
- [ ] Keys and constraints.
- [ ] Functional dependencies.
- [ ] Normalisation.
- [ ] ER modelling.
- [ ] MySQL ecosystem.
- [ ] MySQL client-server architecture.
- [ ] SQL and storage-engine layers.
- [ ] InnoDB fundamentals.
- [ ] SQL language categories.
- [ ] MySQL data types.
- [ ] NULL semantics.
- [ ] Character sets and collations.
- [ ] Query execution lifecycle.
- [ ] Query optimisation.
- [ ] Execution plans.
- [ ] Indexing fundamentals.
- [ ] InnoDB pages and tablespaces.
- [ ] Clustered and secondary indexes.
- [ ] Buffer pool.
- [ ] Redo and undo logs.
- [ ] ACID properties.
- [ ] MVCC.
- [ ] Transaction isolation.
- [ ] Locking fundamentals.
- [ ] Crash recovery fundamentals.

---

# ❤️ 12. Final Message

L1 is not about becoming someone who can type SQL commands quickly.

It is about developing the ability to look at a database system and understand what is happening behind the scenes.

When you see a table, think about its relational structure.

When you see a query, think about its execution plan.

When you see an index, think about its storage structure and lookup cost.

When you see a transaction, think about consistency and concurrency.

When you see a database crash, think about durability and recovery.

That is how an ordinary database user gradually becomes a database engineer. 🧠

```text
        UNDERSTAND THE DATA
                 │
                 ▼
        UNDERSTAND THE MODEL
                 │
                 ▼
        UNDERSTAND THE SERVER
                 │
                 ▼
        UNDERSTAND THE QUERY
                 │
                 ▼
        UNDERSTAND THE STORAGE
                 │
                 ▼
        UNDERSTAND THE SYSTEM
                 │
                 ▼
          L1 UNDERSTANDING
```

**MySQL L1 — Understand** 🍎

**Modules:** 5  
**Coverage:** Database Foundations → MySQL Architecture → Relational Theory → SQL → Query Processing → InnoDB Internals  
**Next document:** `01-database-foundations-architecture-and-ecosystem.md`
