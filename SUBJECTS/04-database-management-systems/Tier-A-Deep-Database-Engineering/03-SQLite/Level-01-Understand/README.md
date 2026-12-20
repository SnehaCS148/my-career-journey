# SQLite L1 — Understand 🐍
## Complete Database Architecture and Conceptual Engineering Roadmap 🧠

> 🏛️ Subject: 04 — Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🏆 Tier: A — Deep Engineering  
> 🎯 Level: L1 — Understand  
> 📚 Total Modules: Exactly 5  
> 🔬 Learning Focus: Architecture, Relational Theory, SQL, Storage, Transactions and Recovery

---

# 1. Introduction — Understanding SQLite 🐍

Before implementing a database application, we must understand the technology that makes it possible. 🧠

SQLite is an embedded relational database engine that provides SQL-based data management without requiring a separate database server process for normal embedded use. 🗄️

It is commonly integrated into applications as a software library and stores persistent database information in a database file. 📁

Its architecture makes it useful for applications that need reliable local data storage without operating a separate database server. 🚀

However, understanding SQLite requires more than knowing how to create tables and execute queries. 🔬

We must investigate how SQL statements are processed, how records are represented, how B-Trees organise data, how transactions work and how the engine handles failures. ⚙️

## 1.1 Our L1 mission 🎯

By completing this level, you should be able to explain:

- What SQLite is and why it exists. 🐍
- How embedded database architecture works. 🏗️
- How SQLite differs from MySQL and PostgreSQL. ⚖️
- How relational databases represent information. 🧩
- How SQLite handles data types. 🔢
- How SQL statements are interpreted and executed. 💻
- How database files are internally organised. 📁
- How B-Trees support database storage and indexing. 🌳
- How SQLite transactions preserve consistency. 🔐
- How rollback journaling and WAL support recovery. 🛡️

---

# 2. Learning Outcomes 🏆

L1 is divided into six conceptual competency areas. 🧠

## 2.1 Database foundations 🗄️

You will understand:

- Data and information.
- Database concepts.
- Database Management Systems.
- Database engine responsibilities.
- Database categories.
- Relational database fundamentals.
- Embedded database systems.

## 2.2 SQLite architecture 🏗️

You will understand:

- SQLite library architecture.
- Application integration.
- SQLite API.
- SQL processing.
- Virtual Database Engine.
- Database file interaction.
- Operating system interfaces.

## 2.3 Relational theory and SQL 🧩

You will understand:

- Relations and tuples.
- Attributes and domains.
- Keys and relationships.
- Functional dependencies.
- Normalisation.
- Relational algebra.
- SQL semantics.
- SQLite SQL dialect.

## 2.4 Storage engineering 🌳

You will understand:

- SQLite database files.
- Database headers.
- Database pages.
- B-Tree structures.
- Table and index B-Trees.
- Records and serial types.
- Rowid tables.
- WITHOUT ROWID tables.
- Freelist and overflow pages.

## 2.5 Query processing ⚙️

You will understand:

- SQL parsing.
- Query preparation.
- Code generation.
- Virtual Database Engine execution.
- Query planning.
- Index selection.
- Query plan inspection.
- Query optimisation fundamentals.

## 2.6 Transaction and recovery engineering 🔐

You will understand:

- ACID properties.
- Transaction boundaries.
- Locking.
- Reader and writer behaviour.
- Rollback journals.
- Write-Ahead Logging.
- WAL checkpoints.
- Crash recovery.
- Database integrity.

---

# 3. Five-Module Learning Architecture 📚

```text
                 SQLITE L1
                UNDERSTAND
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
      M01           M02           M03
   FOUNDATIONS    RELATIONAL       SQL
   ARCHITECTURE    THEORY       SEMANTICS
       |             |             |
       +-------------+-------------+
                     |
                     v
                    M04
              STORAGE ENGINE
               B-TREE INTERNALS
                     |
                     v
                    M05
              TRANSACTIONS
             JOURNALING + WAL
                     |
                     v
               L1 ASSESSMENT
                     |
                     v
                L2 IMPLEMENT
```

Each module builds on concepts introduced in earlier modules. 🧠

---

# 4. Module 01 — Database Foundations, SQLite Architecture and Embedded Database Ecosystem 🏗️

**Filename:** `01-database-foundations-architecture-and-ecosystem.md`

## Objective 🎯

Understand the foundations of database systems and investigate SQLite's embedded architecture. 🐍

## Part A — Database fundamentals 🗄️

- Data versus information.
- Structured, semi-structured and unstructured data.
- Database concepts.
- DBMS responsibilities.
- Database engine fundamentals.
- Database users and applications.
- Problems with traditional file-based storage.
- Data integrity and persistence.

## Part B — Database categories 🌍

- Relational databases.
- Document databases.
- Key-value databases.
- Wide-column databases.
- Graph databases.
- Vector databases.
- Analytical databases.
- Embedded databases.

## Part C — SQLite introduction 🐍

- SQLite history.
- SQLite design philosophy.
- SQLite features.
- SQLite ecosystem.
- SQLite use cases.
- SQLite limitations.
- SQLite deployment characteristics.
- SQLite library model.

## Part D — Embedded architecture 🏗️

- Embedded database concepts.
- Library-based database architecture.
- Application and database interaction.
- Process boundaries.
- Client-server architecture comparison.
- Network dependency.
- Filesystem interaction.
- Database file ownership.

## Part E — SQLite internal architecture ⚙️

- SQLite API.
- Interface layer.
- SQL processing.
- Virtual Database Engine.
- Bytecode execution.
- Storage interaction.
- Operating system interfaces.

## Part F — Database ecosystem comparison ⚖️

- SQLite versus MySQL.
- SQLite versus PostgreSQL.
- Embedded versus client-server databases.
- Local persistence versus remote persistence.
- Deployment complexity.
- Appropriate workload selection.

### Practical laboratories 🧪

1. Identify SQLite's role in application development.
2. Explore the SQLite command-line interface.
3. Compare embedded and client-server architectures.
4. Investigate SQLite library integration.
5. Draw SQLite's conceptual internal architecture.

### Expected competency 🏆

You should be able to explain SQLite's purpose, architecture, deployment model and major differences from traditional database servers. 🧠

---

# 5. Module 02 — Relational Theory, Data Modelling and SQL Foundations 🧩

**Filename:** `02-relational-theory-data-modelling-and-sql-foundations.md`

## Objective 🎯

Understand the mathematical and logical foundation of relational databases and learn how to design reliable database schemas. 🧠

## Part A — Relational model 📚

- Relation.
- Tuple.
- Attribute.
- Domain.
- Relation schema.
- Relation instance.
- Degree.
- Cardinality.
- Relational integrity.
- Mathematical relation versus SQL tables.

## Part B — Keys and constraints 🔐

- Super keys.
- Candidate keys.
- Primary keys.
- Alternate keys.
- Foreign keys.
- Composite keys.
- Natural keys.
- Surrogate keys.
- Unique constraints.
- Referential integrity.

## Part C — Functional dependencies 🧠

- Functional dependency.
- Trivial dependency.
- Non-trivial dependency.
- Full functional dependency.
- Partial dependency.
- Transitive dependency.
- Attribute closure.
- Armstrong's axioms.

## Part D — Relationships and ER modelling 🏗️

- One-to-one relationships.
- One-to-many relationships.
- Many-to-many relationships.
- Self-referencing relationships.
- Strong entities.
- Weak entities.
- Simple and composite attributes.
- Derived attributes.
- ER diagrams.
- Logical database design.

## Part E — Database normalisation 📐

- Database anomalies.
- First Normal Form.
- Second Normal Form.
- Third Normal Form.
- BCNF.
- Fourth Normal Form awareness.
- Fifth Normal Form awareness.
- Lossless decomposition.
- Dependency preservation.
- Denormalisation.

## Part F — Relational algebra and SQL foundations ⚙️

- Selection.
- Projection.
- Union.
- Set difference.
- Cartesian product.
- Rename.
- Joins.
- Relational division.
- SQL language categories.
- Declarative query language.

### Practical laboratories 🧪

1. Design a university database.
2. Identify candidate and primary keys.
3. Calculate attribute closures.
4. Identify functional dependencies.
5. Normalise an unstructured relation.
6. Create an ER diagram.
7. Convert relational algebra expressions into SQL.

### Expected competency 🏆

You should be able to design a relational database logically and explain why its schema preserves data integrity. 🧠

---

# 6. Module 03 — SQLite Data Types, SQL Semantics and Query Engineering 🔢

**Filename:** `03-sqlite-data-types-sql-semantics-and-query-engineering.md`

## Objective 🎯

Understand how SQLite represents data and how its SQL language behaves during query processing. 💻

## Part A — SQLite type system 🔢

- Dynamic typing.
- Storage classes.
- NULL.
- INTEGER.
- REAL.
- TEXT.
- BLOB.
- Type affinity.
- Type conversion.
- STRICT tables.
- Storage-class differences.

## Part B — Data representation 📦

- Integer representation.
- Floating-point representation.
- Text encoding.
- Binary data.
- Numeric precision.
- Boolean representation.
- Date and time representation.
- Unicode considerations.

## Part C — SQL expressions and operators 🧮

- Arithmetic operators.
- Comparison operators.
- Logical operators.
- Bitwise operators.
- NULL comparisons.
- IS NULL.
- IS NOT NULL.
- CASE expressions.
- CAST.
- COLLATE.
- LIKE.
- GLOB.
- IN.
- BETWEEN.
- EXISTS.

## Part D — SQL query construction 🔍

- SELECT.
- FROM.
- WHERE.
- ORDER BY.
- GROUP BY.
- HAVING.
- DISTINCT.
- LIMIT.
- OFFSET.
- Aggregate functions.
- String functions.
- Mathematical functions.
- Date and time functions.

## Part E — Advanced query engineering 🚀

- Joins.
- Subqueries.
- Correlated subqueries.
- Common Table Expressions.
- Recursive CTEs.
- Window functions.
- UNION.
- UNION ALL.
- INTERSECT.
- EXCEPT.
- Query composition.

## Part F — SQLite-specific SQL features 🧩

- UPSERT.
- RETURNING.
- Generated columns.
- JSON functionality.
- Triggers.
- Views.
- Virtual tables.
- Date and time functions.
- SQLite-specific syntax and limitations.

Feature availability must be checked against the SQLite version and build configuration being used. ⚠️

### Practical laboratories 🧪

1. Experiment with all five storage classes.
2. Investigate type affinity.
3. Compare ordinary and STRICT tables.
4. Analyse NULL behaviour.
5. Build complex SQL queries.
6. Implement recursive CTEs.
7. Explore window functions.
8. Investigate JSON functionality.

### Expected competency 🏆

You should understand SQLite's type system and write SQL queries while correctly reasoning about data representation and query semantics. 🧠

---

# 7. Module 04 — SQLite Storage Architecture, Database Files and B-Tree Internals 🌳

**Filename:** `04-storage-architecture-database-files-and-btree-internals.md`

## Objective 🎯

Understand how SQLite physically organises database information and how its storage structures support efficient retrieval. 🔬

## Part A — Database file architecture 📁

- SQLite database file.
- Database header.
- Database page size.
- Database pages.
- Page organisation.
- Database growth.
- Freelist.
- Overflow pages.
- Database file format.

## Part B — B-Tree fundamentals 🌳

- Tree data structures.
- B-Tree concepts.
- Search operations.
- Insertion operations.
- Deletion operations.
- Tree balancing.
- Interior pages.
- Leaf pages.
- Table B-Trees.
- Index B-Trees.

## Part C — SQLite record architecture 📦

- Record format.
- Record header.
- Serial types.
- Column values.
- Variable-length integers.
- Record storage.
- Cell pointers.
- Page cells.

## Part D — Table and index organisation 🔍

- Rowid tables.
- WITHOUT ROWID tables.
- Integer primary keys.
- Index organisation.
- Composite indexes.
- Covering indexes.
- Index B-Tree traversal.
- Storage overhead.
- Index maintenance.

## Part E — SQL execution architecture ⚙️

- SQL parsing.
- Query preparation.
- Code generation.
- Virtual Database Engine.
- SQLite bytecode.
- Virtual machine execution.
- Database access operations.

## Part F — Query planning and optimisation 🧠

- Query planner.
- Full table scans.
- Index scans.
- Index selection.
- Query plan interpretation.
- EXPLAIN.
- EXPLAIN QUERY PLAN.
- ANALYZE.
- Query planner statistics.

### Practical laboratories 🧪

1. Create and inspect a SQLite database file.
2. Investigate database page information.
3. Compare rowid and WITHOUT ROWID tables.
4. Explore B-Tree organisation.
5. Compare queries with and without indexes.
6. Investigate EXPLAIN QUERY PLAN output.
7. Study the effect of composite indexes.

### Expected competency 🏆

You should be able to explain how SQLite stores records, organises indexes and determines database access paths. 🧠

---

# 8. Module 05 — SQLite Transactions, Concurrency, Journaling and Recovery Foundations 🔐

**Filename:** `05-transactions-concurrency-journaling-and-recovery-foundations.md`

## Objective 🎯

Understand how SQLite maintains transactional correctness, manages concurrent database access and recovers from failures. 🛡️

## Part A — Transaction foundations 📚

- Transaction concepts.
- Transaction boundaries.
- ACID properties.
- Atomicity.
- Consistency.
- Isolation.
- Durability.
- Commit.
- Rollback.
- Autocommit.

## Part B — SQLite transaction behaviour ⚙️

- BEGIN.
- BEGIN DEFERRED.
- BEGIN IMMEDIATE.
- BEGIN EXCLUSIVE.
- COMMIT.
- ROLLBACK.
- SAVEPOINT.
- RELEASE.
- Nested transaction concepts.
- Transaction state.

## Part C — Locking and concurrency 🔐

- Reader and writer behaviour.
- Lock acquisition.
- Database locking.
- Write contention.
- Busy conditions.
- Busy timeout.
- Concurrent readers.
- Concurrent writers.
- Transaction isolation.
- Multi-process access.

SQLite's ordinary transaction model serialises write transactions, so understanding writer contention is particularly important. ⚠️

## Part D — Rollback journaling 📖

- Rollback journal.
- Journal file.
- Journal modes.
- Atomic commit.
- Hot journals.
- Recovery.
- Crash scenarios.
- Journal-related configuration.

## Part E — Write-Ahead Logging 🚀

- WAL architecture.
- WAL files.
- WAL frames.
- Shared-memory coordination.
- Readers and writers under WAL.
- Checkpoints.
- WAL growth.
- Checkpoint modes.
- Recovery behaviour.

## Part F — Reliability foundations 🛡️

- Database integrity.
- Integrity checks.
- Transaction failure scenarios.
- Crash recovery.
- Durability settings.
- Data corruption awareness.
- Recovery limitations.
- Operational safety.

### Practical laboratories 🧪

1. Implement transaction boundaries.
2. Demonstrate COMMIT and ROLLBACK.
3. Experiment with SAVEPOINT.
4. Compare rollback-journal and WAL modes.
5. Investigate reader/writer behaviour.
6. Reproduce a busy condition.
7. Observe WAL growth and checkpoint behaviour.
8. Investigate database integrity checks.

### Expected competency 🏆

You should be able to explain SQLite's transactional architecture and understand the mechanisms used to maintain consistency and recover from failures. 🧠

---

# 9. Common Practical Laboratory Environment 🛠️

All five modules will use a common local laboratory environment. 💻

## Recommended software

| Software | Purpose |
|---|---|
| SQLite CLI | Execute SQL statements |
| Python | Database application development |
| DB Browser for SQLite | Visual database inspection |
| Git | Version control |
| C compiler | Native code exploration |
| GDB | Debugging native programs |
| SQLite source repository | Internal architecture research |

## Initial installation on Arch Linux

```bash
sudo pacman -S sqlite
```

Verify:

```bash
sqlite3 --version
```

Create a practice database:

```bash
sqlite3 sqlite_l1_lab.db
```

Inspect database metadata:

```sql
.databases
```

List tables:

```sql
.tables
```

Inspect schema:

```sql
.schema
```

Exit:

```sql
.quit
```

These commands provide the initial environment; advanced configuration and experimentation will be introduced in the relevant modules. 🧪

---

# 10. L1 Practical Project — SQLite Architecture Explorer 🔬

A small project will connect concepts across all five modules. 🚀

## Project objective

Build a learning-oriented SQLite Architecture Explorer that helps investigate SQLite database behaviour. 🧠

## Proposed features

- Database creation.
- Table and index inspection.
- Schema inspection.
- Storage-class experiments.
- Query execution.
- Query-plan inspection.
- Transaction experiments.
- Journal-mode inspection.
- Database integrity checks.

## Conceptual architecture

```text
           SQLITE ARCHITECTURE EXPLORER
                       |
             +---------+---------+
             |         |         |
             v         v         v
          SCHEMA     QUERY    TRANSACTION
         EXPLORER   EXPLORER   EXPLORER
             |         |         |
             +---------+---------+
                       |
                       v
                SQLITE DATABASE
                       |
                       v
                 DATABASE FILE
```

The project is intended as an educational investigation tool rather than a production database administration platform. 🔬

---

# 11. Academic Preparation — AKTU and GATE 🎓

SQLite L1 will reinforce the following DBMS concepts. 🧠

| Module | AKTU/GATE-oriented concepts |
|---|---|
| M01 | DBMS architecture and database classifications |
| M02 | Relational model, keys and normalisation |
| M03 | SQL, data types and query semantics |
| M04 | File organisation, indexing and B-Trees |
| M05 | ACID, transactions, concurrency and recovery |

## Examination preparation requirements 📚

Each module must include:

- Important definitions.
- Conceptual questions.
- Short-answer questions.
- Long-answer questions.
- SQL problems.
- Numerical and analytical questions where relevant.
- GATE-style reasoning.
- Common examination mistakes.

Academic questions should reinforce technical understanding rather than encourage memorisation alone. 🎯

---

# 12. L1 Assessment and Mastery Checklist 🏆

Before moving to L2, you must demonstrate the following capabilities. 🧠

## Architecture understanding

- [ ] Explain SQLite's embedded architecture.
- [ ] Differentiate embedded and client-server databases.
- [ ] Explain the role of the SQLite library.
- [ ] Understand SQLite's major architectural components.
- [ ] Explain its strengths and limitations.

## Relational understanding

- [ ] Understand relations and tuples.
- [ ] Identify keys.
- [ ] Understand functional dependencies.
- [ ] Design ER models.
- [ ] Apply normalisation.
- [ ] Understand relational algebra.

## SQL understanding

- [ ] Understand SQLite storage classes.
- [ ] Explain type affinity.
- [ ] Understand NULL semantics.
- [ ] Write basic and advanced queries.
- [ ] Understand CTEs and window functions.
- [ ] Understand SQLite-specific SQL features.

## Storage understanding

- [ ] Explain database page organisation.
- [ ] Understand B-Tree structures.
- [ ] Differentiate table and index B-Trees.
- [ ] Understand rowid tables.
- [ ] Understand WITHOUT ROWID tables.
- [ ] Interpret basic query plans.

## Transaction understanding

- [ ] Explain ACID properties.
- [ ] Understand transaction boundaries.
- [ ] Explain SQLite locking.
- [ ] Understand rollback journaling.
- [ ] Explain WAL.
- [ ] Understand reader/writer behaviour.
- [ ] Understand crash recovery fundamentals.

## Practical readiness

- [ ] Complete all five module laboratories.
- [ ] Build the SQLite Architecture Explorer.
- [ ] Explain your implementation.
- [ ] Document observations.
- [ ] Identify technical limitations.
- [ ] Complete the L1 assessment.

---

# 13. Progress Tracking 📊

Use the following table to track actual progress. 🧭

| Module | Learning material | Practical work | Assessment |
|---|---|---|---|
| M01 | ⬜ | ⬜ | ⬜ |
| M02 | ⬜ | ⬜ | ⬜ |
| M03 | ⬜ | ⬜ | ⬜ |
| M04 | ⬜ | ⬜ | ⬜ |
| M05 | ⬜ | ⬜ | ⬜ |

A module should only be marked complete when its learning and practical evidence requirements have been satisfied. 🏆

---

# 14. Transition to L2 — Implement 💻

After L1, we will move from understanding SQLite to building applications with it. 🚀

The next level will cover:

1. Installation, Environment Setup and Database Administration.
2. Schema, Tables, Constraints and Indexes.
3. SQL Querying and Database Programming.
4. Application Integration and Transactions.
5. Testing, Performance, Backup, Recovery and Capstone.

The transition will be based on practical readiness, not simply finishing the last Markdown file. 🧠

---

# Final Message ❤️

L1 is where we understand what SQLite actually is and what happens beneath its SQL interface. 🐍

We will move from database fundamentals to internal storage, from SQL semantics to transaction recovery, and from theoretical concepts to real experiments. 🔬

**Five modules. Six competency domains. One strong foundation for database engineering.** 🚀
