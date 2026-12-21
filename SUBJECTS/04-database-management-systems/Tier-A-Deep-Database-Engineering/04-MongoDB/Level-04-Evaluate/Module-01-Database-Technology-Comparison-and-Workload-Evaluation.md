# ⚖️ MONGODB L4 · MODULE 01
# Database Technology Comparison and Workload Evaluation
### From “Which database is popular?” to “Which database is correct for this workload?” 🧠🚀

> **Module:** M01 of 05  
> **Level:** MongoDB L4 — Evaluate  
> **Primary outcome:** Make evidence-backed database technology decisions.  
> **Mandatory implementation:** 3,000+ meaningful lines of practical code across this module's labs.

---

# 🧭 0. Welcome, Engineer!

Imagine you're building a learning platform with:

- Student profiles 👤
- Courses 📚
- Enrolments 🎓
- Learning progress 📊
- Chat messages 💬
- Notifications 🔔
- Search 🔎
- Analytics 📈

Which database should you choose?

MongoDB? PostgreSQL? MySQL? Redis? Cassandra?

Someone says MongoDB is modern. Someone says PostgreSQL is always better. Someone says Redis makes everything fast. 😂

But these are opinions, not engineering decisions.

A database engineer asks:

1. What kind of data are we storing?
2. What operations will users perform?
3. How frequently will each operation happen?
4. What consistency guarantees are required?
5. How much data will exist now and in the future?
6. What latency and throughput are required?
7. What can the team operate reliably?
8. What will the architecture cost?

**This module teaches you to answer these questions using theory, implementation, experiments, measurements and documented trade-offs.**

This README is the module roadmap. It is separate from the five explained chapter files.

## Learning sequence

1. Complete this module README.
2. Create the CH01 explained Markdown file.
3. Implement its practical labs.
4. Continue chapter-wise.
5. Complete the module only after implementation, testing and assessment.

---

# 🏁 1. Module Mission

Develop the ability to evaluate MongoDB against other database technologies and select appropriate systems for real application workloads.

By the end, you must be able to:

- Explain major database categories.
- Understand different database architectures.
- Compare relational and document databases.
- Understand specialised database systems.
- Analyse OLTP and OLAP workloads.
- Identify read-heavy and write-heavy patterns.
- Design equivalent implementations.
- Build benchmark experiments.
- Measure latency and throughput.
- Analyse scalability and operational complexity.
- Prepare technology evaluation matrices.
- Produce professional Architecture Decision Records.

## Competency progression

```text
DATABASE BEGINNER
       |
       v
DATABASE USER
       |
       v
DATABASE DEVELOPER
       |
       v
COMPARATIVE ENGINEER
       |
       v
DATABASE EVALUATOR
       |
       v
ARCHITECTURE DECISION MAKER
```

---

# 🧱 2. Prerequisite Bridge

Before comparing databases, understand the basic vocabulary.

| Term | Meaning |
|---|---|
| Data | Facts we want to store |
| Database | Organised collection of data |
| DBMS | Software managing the database |
| Record | One stored item |
| Schema | Structure and rules of data |
| Query | Request to retrieve or modify data |
| Index | Structure that helps locate data |
| Transaction | Group of operations treated as one unit |
| Replication | Maintaining multiple copies of data |
| Sharding | Dividing data across partitions |
| Latency | Time taken by an operation |
| Throughput | Amount of work completed per unit time |

## Database architecture

```text
             USER
               |
               v
          APPLICATION
               |
               v
         BUSINESS LOGIC
               |
               v
          DATA ACCESS
               |
               v
            DATABASE
               |
        +------+------+
        |             |
        v             v
      STORAGE       INDEXES
```

The application defines business behaviour. The database provides data-management capabilities.

A database is not the entire application.

## Transport analogy 🚲

You would not use a cargo ship to deliver one sandwich across a campus.

Similarly:

- Relational databases are useful for structured relationships and transactional constraints.
- Document databases support aggregate-oriented document structures.
- Key-value databases support fast key-based access.
- Graph databases support relationship traversal.
- Analytical databases support large-scale analytical queries.

The analogy builds intuition, but actual selection requires technical evaluation.

---

# 🗺️ 3. Five-Chapter Architecture

| Chapter | Filename | Core Mission |
|---|---|---|
| CH01 | `01-understanding-database-categories-and-architectures.md` | Understand database categories |
| CH02 | `02-mongodb-vs-relational-databases-postgresql-and-mysql.md` | Compare relational and document databases |
| CH03 | `03-mongodb-vs-specialised-database-systems.md` | Evaluate specialised databases |
| CH04 | `04-understanding-application-workloads.md` | Understand application workloads |
| CH05 | `05-database-evaluation-and-technology-selection.md` | Select suitable technologies |

## Dependency map

```text
CH01 — DATABASE FAMILIES
          |
          v
CH02 — RELATIONAL vs DOCUMENT
          |
          v
CH03 — SPECIALISED DATABASES
          |
          v
CH04 — APPLICATION WORKLOADS
          |
          v
CH05 — EVALUATION & SELECTION
          |
          v
       CAPSTONE
```

Each chapter must be a separate, independently understandable and comprehensive Markdown file.

---

# 📘 4. Detailed Chapter Curriculum

## CH01 — Understanding Database Categories and Architectures

**Filename:** `01-understanding-database-categories-and-architectures.md`

### Mission

Understand the database ecosystem from first principles.

### Topics

1. Data, information, database and DBMS.
2. Database models.
3. Database products and their differences.
4. Embedded and server-based databases.
5. Single-node architecture.
6. Replicated architecture.
7. Distributed architecture.
8. Relational databases.
9. Document databases.
10. Key-value databases.
11. Wide-column databases.
12. Graph databases.
13. Search databases.
14. Vector databases.
15. Time-series databases.
16. Columnar analytical databases.
17. Embedded analytical engines.
18. Distributed SQL databases.
19. OLTP and OLAP.
20. Storage models and query models.

### Technologies

- PostgreSQL
- MySQL
- SQLite
- MongoDB
- Redis
- Cassandra
- Neo4j
- Elasticsearch
- Qdrant
- TimescaleDB
- ClickHouse
- DuckDB
- CockroachDB
- TiDB

### Visualisation requirements

- Database family tree.
- Data-shape gallery.
- Database architecture comparison.
- Embedded versus server-based deployment.
- Query journey visualisation.

### Lab

Create a Python database taxonomy explorer.

It should represent database categories, products, deployment styles and common workload characteristics.

### Deliverable

Database Architecture and Category Atlas.

---

## CH02 — MongoDB vs Relational Databases

**Filename:** `02-mongodb-vs-relational-databases-postgresql-and-mysql.md`

### Mission

Understand when relational modelling or document modelling is appropriate.

### Topics

1. Tables, rows and columns.
2. Documents and collections.
3. BSON.
4. Primary keys.
5. Foreign keys.
6. One-to-one relationships.
7. One-to-many relationships.
8. Many-to-many relationships.
9. Normalisation.
10. Denormalisation.
11. Embedding.
12. Referencing.
13. Joins.
14. MongoDB `$lookup`.
15. Schema validation.
16. Constraints.
17. Transactions.
18. Isolation.
19. Indexing.
20. Query planning.
21. Aggregation.
22. Replication.
23. Sharding.
24. Schema evolution.
25. Operational trade-offs.

### Practical application

Build equivalent implementations for:

- Learner registration.
- Course creation.
- Course enrolment.
- Progress tracking.
- Course listing.
- Progress updates.
- Incomplete-course retrieval.
- Progress summaries.

Implement using MongoDB and PostgreSQL, with a comparable MySQL version.

### Visualisation requirements

- Relational versus document representation.
- Relationship diagrams.
- Embedding versus referencing.
- Read and update path comparisons.
- Query-plan visualisation.
- Transaction timeline.

### Deliverable

Equivalent Database Implementation and Comparison Report.

---

## CH03 — MongoDB vs Specialised Database Systems

**Filename:** `03-mongodb-vs-specialised-database-systems.md`

### Mission

Understand why specialised database systems exist.

| Database | Core role |
|---|---|
| SQLite | Embedded relational |
| Redis | In-memory data structures |
| Cassandra | Wide-column distributed |
| Neo4j | Graph |
| ClickHouse | Columnar analytics |
| DuckDB | Embedded analytics |
| Elasticsearch | Search |
| Qdrant | Vector search |
| TimescaleDB | Time-series |
| CockroachDB | Distributed SQL |
| TiDB | Distributed SQL |

### Topics

1. Embedded databases.
2. In-memory data structures.
3. Partition-key modelling.
4. Graph traversal.
5. Columnar storage.
6. Analytical queries.
7. Inverted indexes.
8. Full-text search.
9. Vector embeddings.
10. Similarity search.
11. Time-series ingestion.
12. Distributed SQL.
13. Source-of-truth decisions.
14. Data synchronisation.
15. Operational complexity.

### Visualisation requirements

- Cache-aside architecture.
- Graph traversal.
- Columnar scan.
- Inverted index.
- Vector similarity.
- Time-series retention.
- Wide-column partition routing.

### Practical labs

Build focused experiments for the selected technologies.

Clearly classify each lab as:

- Implemented locally.
- Conceptual architecture exercise.
- Single-node experiment.
- Cluster experiment.
- Not executed.

Never present an unexecuted experiment as measured evidence.

### Deliverable

Specialised Database Comparison Report.

---

## CH04 — Understanding Application Workloads

**Filename:** `04-understanding-application-workloads.md`

### Mission

Understand what an application actually asks its database to do.

### Topics

1. Workload fundamentals.
2. Read operations.
3. Write operations.
4. Read-heavy workloads.
5. Write-heavy workloads.
6. Balanced workloads.
7. OLTP.
8. OLAP.
9. Point reads.
10. Range queries.
11. Full scans.
12. Aggregations.
13. Request rate.
14. Concurrency.
15. Data growth.
16. Hot keys.
17. Partition skew.
18. Data retention.
19. Consistency requirements.
20. Latency objectives.
21. Throughput.
22. Failure and retry behaviour.
23. Synthetic workloads.
24. Workload traces.

### Workload profiles

- Learner profile lookup.
- Course browsing.
- Learning activity ingestion.
- Progress dashboards.
- Event analytics.
- Social relationships.
- Semantic retrieval.
- Device measurements.

### Workload specification

Every workload must document:

- Business purpose.
- Operation mix.
- Read/write ratio.
- Request distribution.
- Concurrency.
- Data volume.
- Query patterns.
- Indexes.
- Consistency requirements.
- Latency objectives.
- Failure behaviour.
- Retention.
- Expected growth.

### Deliverable

Application Workload Specification and Generator.

---

## CH05 — Database Evaluation and Technology Selection

**Filename:** `05-database-evaluation-and-technology-selection.md`

### Mission

Make defensible database architecture decisions.

### Topics

1. Requirements extraction.
2. Hard constraints.
3. Technology shortlisting.
4. Evaluation matrices.
5. Data model suitability.
6. Query compatibility.
7. Consistency.
8. Durability.
9. Availability.
10. Scalability.
11. Performance.
12. Security.
13. Operational complexity.
14. Team expertise.
15. Infrastructure cost.
16. Total Cost of Ownership.
17. Vendor dependency.
18. Migration risk.
19. Architecture Decision Records.
20. Technical decision reviews.

### Evaluation matrix

| Dimension | Evaluation question |
|---|---|
| Data model | Does the model fit the data? |
| Query fit | Can required queries be expressed effectively? |
| Integrity | Can business invariants be maintained? |
| Consistency | Are correctness requirements satisfied? |
| Performance | Does measured performance meet targets? |
| Scalability | Can the system grow appropriately? |
| Availability | Can it handle expected failures? |
| Operations | Can the team maintain it? |
| Security | Can access requirements be satisfied? |
| Cost | Is ownership cost acceptable? |
| Portability | Can data move if needed? |
| Team fit | Does the team have the required skills? |

Define scoring criteria before scoring. Weights must total 100%.

### Deliverable

Evidence-backed Database Selection Report and ADR.

---

# 🏫 5. Shared Application Scenario — CampusFlow

All chapters use one consistent fictional application.

CampusFlow is a learning platform.

### Core features

- Learner accounts.
- Course catalogue.
- Enrolments.
- Learning progress.
- Activity events.
- Notifications.
- Search.
- Semantic retrieval.
- Analytics.

### Logical data model

```text
LEARNER
  learner_id
  display_name
  email
  created_at

COURSE
  course_id
  title
  category
  published_at

ENROLMENT
  enrolment_id
  learner_id
  course_id
  enrolled_at
  status

PROGRESS
  progress_id
  learner_id
  course_id
  completion_percent
  updated_at

ACTIVITY_EVENT
  event_id
  learner_id
  course_id
  event_type
  occurred_at
  payload
```

### Workload mapping

```text
CampusFlow
    |
    +---- Relational transactions
    |          PostgreSQL / MySQL
    |
    +---- Flexible documents
    |          MongoDB
    |
    +---- Offline storage
    |          SQLite
    |
    +---- Caching
    |          Redis
    |
    +---- Relationship traversal
    |          Neo4j
    |
    +---- Analytics
    |          ClickHouse / DuckDB
    |
    +---- Semantic retrieval
    |          Qdrant
    |
    +---- Time-series
               TimescaleDB
```

This is a hypothesis map, not a final architecture.

Use synthetic data only. Never commit credentials or real student records.

---

# 🧰 6. Implementation Architecture

Primary implementation language: Python.

Use native query languages and maintained official drivers.

### Proposed repository structure

```text
01-database-technology-comparison-and-workload-evaluation/
│
├── README.md
│
├── docs/
│   ├── workload-specifications/
│   ├── architecture-diagrams/
│   ├── evaluation-reports/
│   └── adr/
│
├── datasets/
│   ├── generators/
│   └── schemas/
│
├── shared/
│   ├── domain/
│   ├── contracts/
│   ├── fixtures/
│   ├── configuration/
│   └── reporting/
│
├── implementations/
│   ├── mongodb/
│   ├── postgresql/
│   ├── mysql/
│   ├── sqlite/
│   ├── redis/
│   ├── cassandra/
│   ├── neo4j/
│   ├── clickhouse/
│   ├── duckdb/
│   ├── elasticsearch/
│   ├── qdrant/
│   └── timescaledb/
│
├── workload/
│   ├── profiles/
│   ├── generators/
│   └── runners/
│
├── benchmarks/
│   ├── scenarios/
│   ├── metrics/
│   ├── raw-results/
│   └── reports/
│
├── migrations/
│   ├── export/
│   ├── transform/
│   ├── import/
│   └── reconciliation/
│
├── tests/
│   ├── unit/
│   ├── contract/
│   ├── integration/
│   ├── failure/
│   └── performance/
│
└── scripts/
    ├── setup/
    ├── run/
    └── cleanup/
```

Create directories as their labs are implemented. Avoid empty placeholder structures.

---

# 🔢 7. Mandatory 3,000+ Lines of Meaningful Code

**This is a hard requirement.**

The module must contain at least 3,000 meaningful lines of executable engineering code.

We will distribute code across chapter implementations and laboratories.

### Planned allocation

| Workstream | Target LOC |
|---|---:|
| Shared contracts and application services | 250 |
| Dataset generators | 250 |
| MongoDB implementation | 300 |
| PostgreSQL implementation | 250 |
| MySQL implementation | 200 |
| SQLite implementation | 150 |
| Redis experiments | 180 |
| Cassandra experiments | 180 |
| Neo4j experiments | 150 |
| ClickHouse and DuckDB | 220 |
| Elasticsearch and Qdrant | 180 |
| TimescaleDB | 120 |
| Workload generators | 220 |
| Benchmark runner and reporting | 250 |
| Migration and reconciliation | 180 |
| Automated tests | 300 |
| Setup and operational scripts | 120 |
| **Total** | **3,670 LOC** |

The target is 3,670 LOC to provide a buffer above the required 3,000.

These are planned targets, not completed lines.

### Meaningful code includes

- Database connection management.
- CRUD operations.
- Data validation.
- Query implementations.
- Index setup.
- Dataset generation.
- Workload execution.
- Benchmarking.
- Metrics collection.
- Migration scripts.
- Error handling.
- Automated tests.
- Failure simulations.
- Reporting tools.

### Does not count

- Blank lines.
- Artificially repeated comments.
- Copied vendor code.
- Generated files.
- Duplicate code with no engineering purpose.
- Unused placeholders.
- README prose.

### Code audit

Example:

```bash
find shared implementations workload benchmarks migrations tests scripts \
  -type f \( -name '*.py' -o -name '*.sql' \) \
  -not -path '*/__pycache__/*' \
  -not -path '*/.venv/*' \
  -print0 | xargs -0 wc -l
```

A raw line count is only a first-pass measure. Meaningful code must also be reviewed.

---

# 🔬 8. Benchmark Engineering

A benchmark is an experiment.

If the experiment is unfair, its result is not useful. 🧪

### Required metrics

| Metric | Meaning |
|---|---|
| Throughput | Completed operations per second |
| Mean latency | Average operation time |
| P50 | Median latency |
| P95 | 95th percentile latency |
| P99 | 99th percentile latency |
| Error rate | Failed operations |
| CPU | Processor usage |
| Memory | Memory consumption |
| Disk I/O | Storage activity |
| Network I/O | Network traffic |
| Storage footprint | Data and index size |

### Experiment record

Every experiment must document:

- Experiment ID.
- Database version.
- Hardware.
- Operating system.
- Dataset size.
- Query definitions.
- Index configuration.
- Operation mix.
- Concurrency.
- Warm-up period.
- Measurement duration.
- Number of repetitions.
- Timeout configuration.
- Error count.
- Raw result location.
- Limitations.

### Fair comparison rules

1. Compare equivalent business operations.
2. Document schema differences.
3. Document configuration differences.
4. Repeat experiments.
5. Include errors and timeouts.
6. Report latency distributions.
7. Separate cold and warm cache experiments.
8. Never invent performance results.
9. Do not generalise a tiny local benchmark to production.
10. Explain measurement limitations.

---

# 🧯 9. Failure Investigation

Every implementation must cover failure behaviour.

| Failure | Investigation |
|---|---|
| Connectivity | Server unavailable |
| Authentication | Invalid credentials |
| Data integrity | Duplicate key |
| Query | Invalid query |
| Indexing | Missing index |
| Concurrency | Conflicting updates |
| Resources | Memory or disk exhaustion |
| Timeout | Slow operation |
| Cache | Stale data |
| Migration | Missing or duplicated records |
| Benchmark | Unstable measurements |
| Distributed behaviour | Replica lag or node failure |

For every incident:

1. Identify symptoms.
2. Collect evidence.
3. Form hypotheses.
4. Reproduce safely.
5. Find root cause.
6. Apply a correction.
7. Add a regression test.
8. Document prevention.

Never perform destructive experiments against real data.

---

# 🏭 10. Industry Applications

Study database decisions in:

### E-commerce
- Products.
- Orders.
- Inventory.
- Payments.
- Search.
- Analytics.

### Learning platforms
- Profiles.
- Enrolments.
- Progress.
- Activity events.
- Content search.

### Social platforms
- Relationships.
- Feeds.
- Messages.
- Notifications.

### IoT
- Device registry.
- Time-series ingestion.
- Retention.
- Monitoring.

### AI applications
- Document metadata.
- Embeddings.
- Similarity retrieval.
- Search.
- Relational ownership.

Always distinguish the source of truth from derived indexes, caches and analytical copies.

---

# 🎓 11. AKTU and GATE Integration

Academic preparation remains connected to engineering depth.

### AKTU-related areas

- Database architecture.
- Relational model.
- ER modelling.
- Relational algebra.
- SQL.
- Normalisation.
- Transactions.
- Concurrency control.
- Indexing.
- Distributed database fundamentals.

### GATE-related areas

- Relational algebra.
- SQL reasoning.
- Functional dependencies.
- Normalisation.
- Transactions.
- Serialisability.
- Index structures.
- Query processing.
- Database numerical problems.

For each relevant topic:

1. Explain from first principles.
2. Include a correct technical diagram.
3. Work through examples.
4. Include exam-style questions.
5. Explain common mistakes.
6. Connect it to engineering practice.

---

# 🧠 12. Mandatory Teaching Pattern

Every explained chapter must follow this learning progression:

1. Previous knowledge.
2. Real-world problem.
3. Intuition building.
4. Technical theory.
5. Internal working.
6. Innovative visualisation.
7. Guided implementation.
8. Independent challenge.
9. Failure and debugging.
10. Industry application.
11. AKTU and GATE connection.
12. Mastery assessment.
13. Reflection and next-chapter bridge.

### Teaching quality

- Start from zero assumptions.
- Define technical vocabulary.
- Explain what, why, how, when and trade-offs.
- Use analogies, then explain their limitations.
- Include meaningful diagrams.
- Walk through code.
- Explain outputs and failures.
- Include independent challenges.
- Use friendly humour and emojis without sacrificing technical correctness. 🥹😂🧠

---

# 🧩 13. Assessment Framework

### Suggested assessment weighting

| Area | Weight |
|---|---:|
| Conceptual understanding | 15% |
| Data modelling and implementations | 20% |
| Specialist database labs | 10% |
| Workload analysis | 15% |
| Benchmarking | 15% |
| Technology selection and ADR | 15% |
| Debugging and communication | 10% |
| **Total** | **100%** |

### Completion gates

- [ ] CH01 complete.
- [ ] CH02 complete.
- [ ] CH03 complete.
- [ ] CH04 complete.
- [ ] CH05 complete.
- [ ] Implementations tested.
- [ ] Workload specifications documented.
- [ ] Benchmark experiments reproducible.
- [ ] Raw results retained.
- [ ] Evaluation matrix complete.
- [ ] ADR complete.
- [ ] Failure investigations documented.
- [ ] **3,000+ meaningful LOC implemented and audited.**
- [ ] Capstone review passed.

Reading documentation alone does not establish mastery.

---

# 🏆 14. Module Capstone

## Project: CampusFlow Database Architecture Evaluation

You are responsible for evaluating the database architecture of CampusFlow.

### Required deliverables

1. Requirements brief.
2. Business invariants.
3. Access-pattern analysis.
4. Workload specifications.
5. Candidate shortlist.
6. Data models.
7. Equivalent implementations.
8. Benchmark methodology.
9. Benchmark results.
10. Scalability analysis.
11. Cost analysis.
12. Architecture diagrams.
13. Risk register.
14. Architecture Decision Record.
15. Rejected alternatives and reasoning.

### Technical review questions

- What evidence supports your choice?
- Which assumptions could invalidate it?
- What is the biggest operational risk?
- What happens if the database becomes unavailable?
- Which system is the source of truth?
- How will stale data be detected?
- What would trigger an architecture change?
- Why is the chosen system suitable for this workload?

---

# 📚 15. Official Documentation References

- MongoDB: https://www.mongodb.com/docs/manual/
- PostgreSQL: https://www.postgresql.org/docs/
- MySQL: https://dev.mysql.com/doc/
- SQLite: https://www.sqlite.org/docs.html
- Redis: https://redis.io/docs/
- Cassandra: https://cassandra.apache.org/doc/
- Neo4j: https://neo4j.com/docs/
- ClickHouse: https://clickhouse.com/docs/
- DuckDB: https://duckdb.org/docs/
- Elasticsearch: https://www.elastic.co/guide/
- Qdrant: https://qdrant.tech/documentation/
- TimescaleDB: https://docs.timescale.com/
- CockroachDB: https://www.cockroachlabs.com/docs/
- TiDB: https://docs.pingcap.com/

Verify version-specific behaviour using official documentation. Do not treat vendor marketing claims as neutral benchmark evidence.

---

# 🔗 16. Bridge to Module 02

M01 teaches:

**Which database technologies exist, what workloads they serve, and how can we evaluate them?**

M02 will teach:

**How do data modelling, consistency guarantees and distributed architecture trade-offs influence correctness and scalability?**

```text
M01 — COMPARE SYSTEMS
          |
          v
M02 — COMPARE DATA MODELS
          |
          v
M03 — MEASURE PERFORMANCE
          |
          v
M04 — SELECT & MIGRATE
          |
          v
M05 — DEFEND THE ARCHITECTURE
```

---

# ❤️ Final Engineering Principle

> A database is not selected because it is fashionable, familiar or fastest in somebody else's benchmark. It is selected because its data model, semantics, performance, reliability, operational requirements and cost fit a clearly defined workload—and because the decision is supported by evidence.

**Learn the model. Understand the workload. Test the system. Defend the decision.** 🚀
