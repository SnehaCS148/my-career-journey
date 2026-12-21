# 🧠 MODULE 02 — DATA MODELLING, CONSISTENCY & DISTRIBUTED ARCHITECTURE TRADE-OFFS

> **Level:** MongoDB L4 — Evaluate  
> **Module:** 02 of 05  
> **Learning Stage:** Database Engineer → Architecture Evaluator  
> **Primary Focus:** Data modelling, consistency, replication, partitioning, distributed systems and architectural trade-offs.

---

# 🌌 1. Welcome to Module 02

Imagine you're building a university management platform.

Thousands of students use it to:

- Register for courses.
- View attendance.
- Submit assignments.
- Check examination results.
- Pay academic fees.
- Communicate with faculty.
- Access learning materials.

Initially, everything works perfectly.

Then the platform grows.

One university becomes ten universities.

Ten universities become hundreds of campuses.

Thousands of students become millions.

Suddenly, new questions appear:

🤔 Should student information and course information be stored together?

🤔 Should attendance be embedded inside a student document?

🤔 What happens when two users update the same information simultaneously?

🤔 If one database server fails, how does another server continue serving requests?

🤔 What happens when two database replicas temporarily contain different values?

🤔 Should every user immediately see every update?

🤔 How do we distribute data across multiple servers without losing correctness?

These are no longer basic database questions.

These are **database engineering and distributed architecture questions**.

And this module teaches you how to reason about them.

---

# 🎯 2. Module Mission

The mission of this module is to develop the ability to design, inspect and evaluate database architectures under real engineering constraints.

By the end, you should understand:

1. How application requirements become data models.
2. How access patterns influence schema design.
3. How MongoDB document modelling works internally.
4. When to embed documents and when to reference them.
5. How schema evolution affects production systems.
6. What consistency actually means.
7. How transactions protect data correctness.
8. How replication works.
9. How partitioning and sharding distribute data.
10. How distributed systems handle failures.
11. What CAP theorem actually explains.
12. Why consistency, availability and partition tolerance involve trade-offs.
13. How to evaluate architecture decisions using evidence.

**Our objective is not to memorize database terminology.**

Our objective is to understand why engineers make particular architecture decisions.

---

# 🗺️ 3. Learning Architecture

We will use five chapters.

```text
                  MODULE 02
                      |
                      |
          DATA MODELLING & DISTRIBUTION
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       DATA       CONSISTENCY   DISTRIBUTED
      MODELLING       MODEL      SYSTEMS
          |           |           |
          +-----------+-----------+
                      |
                      v
              ARCHITECTURAL
                 TRADE-OFFS
                      |
                      v
              ENGINEERING
                EVALUATION
```

## 📚 Chapter Roadmap

| Chapter | Title | Primary Learning Outcome |
|---|---|---|
| CH01 | Understanding Data Modelling Fundamentals and Access Patterns | Understand how application requirements become database models |
| CH02 | MongoDB Document Modelling, Embedding, Referencing and Schema Evolution | Design efficient MongoDB document structures |
| CH03 | Database Consistency, Transactions and Concurrency Control | Understand correctness when multiple operations happen together |
| CH04 | Replication, Partitioning, Sharding and Distributed Architecture | Understand how databases distribute data and survive failures |
| CH05 | CAP Theorem, Distributed Trade-offs and Architecture Evaluation | Evaluate architecture decisions under real-world constraints |

---

# 🧩 4. The Central Engineering Scenario

Throughout this module, we will develop one continuous example.

## 🎓 CampusFlow — University Management Platform

CampusFlow is a hypothetical university platform.

It contains the following entities:

```text
                    CAMPUSFLOW
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
    STUDENTS          COURSES          FACULTY
       |                |                |
       v                v                v
  ENROLLMENTS        LESSONS          ASSIGNMENTS
       |                |                |
       +----------------+----------------+
                        |
                        v
                    ATTENDANCE
                        |
                        v
                     RESULTS
                        |
                        v
                      PAYMENTS
```

### Initial requirements

- 100,000 students.
- 5,000 courses.
- 2,000 faculty members.
- Millions of attendance records.
- Continuous assignment submissions.
- Examination result processing.
- Multiple campuses.
- Students accessing the system from different geographical regions.

These numbers are illustrative engineering assumptions, not measured production statistics.

### Why use one continuous scenario?

Because isolated examples teach isolated concepts.

A continuous application teaches how database decisions affect one another.

For example:

```text
Student Schema Design
        |
        v
Enrollment Relationships
        |
        v
Concurrent Enrollment Updates
        |
        v
Transaction Requirements
        |
        v
Data Replication
        |
        v
Multi-Campus Distribution
        |
        v
Architecture Evaluation
```

Every chapter will build on the previous chapter.

---

# 🧠 5. CH01 — Understanding Data Modelling Fundamentals and Access Patterns

## Mission

Understand how real-world application requirements are converted into structured data models.

We begin from zero assumptions.

### Topics

#### 5.1 Understanding Data

- What is data?
- What is information?
- What is a data entity?
- What is an attribute?
- What is a record?
- What is a relationship?
- What is a database schema?
- What is data modelling?
- Why do applications need data models?

#### 5.2 Database Modelling Fundamentals

- Conceptual data modelling.
- Logical data modelling.
- Physical data modelling.
- Entity Relationship modelling.
- Entities and attributes.
- Primary keys.
- Foreign keys.
- Cardinality.
- One-to-one relationships.
- One-to-many relationships.
- Many-to-many relationships.

#### 5.3 Understanding Different Data Models

- Relational data model.
- Document data model.
- Key-value data model.
- Wide-column data model.
- Graph data model.
- Time-series data model.
- Vector data model.
- Columnar analytical model.

#### 5.4 Access Patterns

- What is an access pattern?
- Read-oriented access patterns.
- Write-oriented access patterns.
- Lookup operations.
- Range queries.
- Aggregation queries.
- Relationship traversal.
- High-frequency reads.
- High-frequency writes.
- Query-driven modelling.

#### 5.5 Data Model Evaluation

- Data duplication.
- Data consistency.
- Data relationships.
- Query complexity.
- Update complexity.
- Storage overhead.
- Scalability implications.

### Practical Lab

Build a Python-based data modelling explorer.

The explorer should:

1. Define CampusFlow entities.
2. Represent entity attributes.
3. Define entity relationships.
4. Generate a simple schema description.
5. Identify relationship cardinalities.
6. Display access patterns.
7. Produce a basic modelling report.

### Deliverable

A complete conceptual and logical data model for CampusFlow.

---

# 🍃 6. CH02 — MongoDB Document Modelling, Embedding, Referencing and Schema Evolution

## Mission

Understand how to design MongoDB document structures around application requirements.

MongoDB allows data to be represented using BSON documents.

But remember:

**Flexible schema does not mean careless schema.** 😂

A flexible database still requires disciplined engineering.

### Topics

#### 6.1 MongoDB Document Structure

- BSON introduction.
- Documents and fields.
- Nested documents.
- Embedded arrays.
- ObjectId.
- Document size considerations.
- Document structure.
- Schema validation.
- Flexible schema versus schema discipline.

#### 6.2 Embedding

- What is embedding?
- Embedded document structure.
- One-to-one embedding.
- One-to-many embedding.
- Advantages of embedding.
- Disadvantages of embedding.
- Document growth.
- Atomic updates.
- Read locality.
- Data duplication.

#### 6.3 Referencing

- What is referencing?
- Manual references.
- DBRef concept.
- One-to-one references.
- One-to-many references.
- Many-to-many relationships.
- Application-level joins.
- `$lookup`.
- Referencing trade-offs.

#### 6.4 Embedding vs Referencing

Evaluate both approaches using:

- Read frequency.
- Update frequency.
- Relationship cardinality.
- Document growth.
- Data duplication.
- Atomicity requirements.
- Query complexity.
- Operational requirements.

#### 6.5 Schema Evolution

- Why schemas evolve.
- Adding fields.
- Removing fields.
- Renaming fields.
- Backward compatibility.
- Forward compatibility.
- Versioned documents.
- Lazy migration.
- Migration scripts.
- Rolling schema changes.

#### 6.6 MongoDB Schema Validation

- `$jsonSchema`.
- Required fields.
- Field types.
- Enum restrictions.
- Minimum and maximum values.
- Validation levels.
- Validation actions.
- Application validation versus database validation.

### Practical Labs

**Lab 01 — Student Document Design**

Create student documents using different modelling approaches.

**Lab 02 — Embedding vs Referencing**

Implement both approaches and compare their query behaviour.

**Lab 03 — Schema Evolution**

Create a versioned document structure and migrate old documents.

**Lab 04 — Validation Engineering**

Implement database-level schema validation.

**Lab 05 — Relationship Modelling**

Represent university students, courses and enrollments using different document structures.

### Deliverable

A complete MongoDB data modelling implementation with documented design decisions.

---

# 🔐 7. CH03 — Database Consistency, Transactions and Concurrency Control

## Mission

Understand how databases maintain correctness when multiple users and operations interact with shared data.

Imagine two students trying to reserve the final available seat in a course.

Both see one seat remaining.

Both click Enroll.

What should happen?

```text
             AVAILABLE SEATS = 1
                      |
              +-------+-------+
              |               |
              v               v
           Student A       Student B
              |               |
              v               v
          ENROLL CLICK    ENROLL CLICK
              |               |
              +-------+-------+
                      |
                      v
              DATABASE CONTROL
                      |
              +-------+-------+
              |               |
              v               v
          SUCCESS          REJECTED
```

The system must prevent an incorrect final state.

### Topics

#### 7.1 Understanding Consistency

- What is data consistency?
- Data integrity versus consistency.
- Application-level correctness.
- Database-level correctness.
- Strong consistency.
- Eventual consistency.
- Causal consistency.
- Read-your-writes consistency.
- Monotonic reads.

#### 7.2 Transactions

- What is a transaction?
- Transaction boundaries.
- ACID properties.
- Atomicity.
- Consistency.
- Isolation.
- Durability.
- Single-document atomicity.
- Multi-document transactions.
- Transaction commit.
- Transaction abort.
- Rollback behaviour.

#### 7.3 Concurrency

- What is concurrency?
- Concurrent reads.
- Concurrent writes.
- Lost update problem.
- Dirty reads.
- Non-repeatable reads.
- Phantom reads.
- Write conflicts.
- Optimistic concurrency control.
- Pessimistic concurrency control.

#### 7.4 Isolation

- Isolation levels.
- Snapshot isolation.
- Serializability.
- Read concerns.
- Write concerns.
- Read preference.
- Transaction behaviour.

#### 7.5 MongoDB Consistency Mechanisms

- Single-document atomic operations.
- Multi-document transactions.
- Replica set transaction behaviour.
- Read concern.
- Write concern.
- Journaling.
- Retryable writes.
- Idempotency.
- Application-level conflict handling.

### Practical Labs

**Lab 01 — Concurrent Course Enrollment**

Simulate multiple users attempting to reserve limited seats.

**Lab 02 — Atomic Updates**

Implement atomic seat allocation.

**Lab 03 — Transaction Failure**

Create a multi-step transaction and simulate a failure.

**Lab 04 — Lost Update Simulation**

Demonstrate how concurrent updates can overwrite one another.

**Lab 05 — Idempotent Operations**

Implement safe retry behaviour for payment and enrollment operations.

### Deliverable

A concurrency and transaction testing environment with documented correctness guarantees.

---

# 🌍 8. CH04 — Replication, Partitioning, Sharding and Distributed Architecture

## Mission

Understand how databases distribute data across machines and continue operating when infrastructure fails.

One server is simple.

But what happens when one server cannot handle the entire workload?

What happens when it crashes?

What happens when millions of users access the application simultaneously?

We now enter distributed database engineering.

### Topics

#### 8.1 Distributed Database Fundamentals

- What is a distributed system?
- What is a distributed database?
- Single-node architecture.
- Client-server architecture.
- Multi-node architecture.
- Network communication.
- Latency.
- Network partitions.
- Partial failures.
- Fault tolerance.

#### 8.2 Replication

- What is replication?
- Primary-secondary architecture.
- Leader-follower architecture.
- Replica sets.
- Primary node.
- Secondary nodes.
- Oplog.
- Replication lag.
- Automatic failover.
- Elections.
- Read routing.
- Write routing.

#### 8.3 Partitioning

- What is partitioning?
- Horizontal partitioning.
- Vertical partitioning.
- Range partitioning.
- Hash partitioning.
- Directory-based partitioning.
- Partition keys.
- Data locality.
- Partition imbalance.

#### 8.4 Sharding

- What is sharding?
- Why sharding is needed.
- Shard.
- Shard key.
- Shard distribution.
- Chunk distribution.
- Balancer.
- Mongos.
- Config servers.
- Sharded cluster architecture.
- Shard-key selection.
- Hot shards.
- Uneven distribution.

#### 8.5 Distributed Failure Scenarios

- Primary node failure.
- Secondary node failure.
- Network interruption.
- Replication lag.
- Delayed writes.
- Node recovery.
- Failover behaviour.
- Data availability.
- Recovery considerations.

#### 8.6 Distributed Architecture Evaluation

Evaluate:

- Read scalability.
- Write scalability.
- Availability.
- Latency.
- Operational complexity.
- Data distribution.
- Failure recovery.
- Infrastructure cost.

### Practical Labs

**Lab 01 — Replica Set Architecture Explorer**

Understand primary and secondary roles.

**Lab 02 — Replication Observation**

Observe how writes propagate to replicas.

**Lab 03 — Partitioning Simulator**

Implement range-based and hash-based partitioning in Python.

**Lab 04 — Shard-Key Evaluation**

Compare possible shard keys using simulated CampusFlow data.

**Lab 05 — Failure Simulation**

Model primary-node failure and recovery.

### Deliverable

A distributed architecture report containing replication, partitioning and sharding evaluations.

---

# ⚖️ 9. CH05 — CAP Theorem, Distributed Trade-offs and Architecture Evaluation

## Mission

Learn how to evaluate database architecture when perfect behaviour is not always achievable under distributed failure conditions.

This chapter connects everything from the previous chapters.

### Topics

#### 9.1 CAP Theorem

- Why CAP theorem exists.
- Consistency.
- Availability.
- Partition tolerance.
- Network partitions.
- What CAP actually states.
- Common CAP misconceptions.
- CAP under normal operation.
- CAP during network partitions.
- CP-oriented behaviour.
- AP-oriented behaviour.

#### 9.2 PACELC

- PACELC introduction.
- Partition trade-offs.
- Latency versus consistency.
- Behaviour outside network partitions.
- CAP versus PACELC.
- Practical architectural interpretation.

#### 9.3 Distributed System Trade-offs

- Consistency versus latency.
- Availability versus coordination.
- Replication versus storage cost.
- Partitioning versus query complexity.
- Synchronous versus asynchronous replication.
- Strong versus eventual consistency.
- Operational simplicity versus scalability.

#### 9.4 Real-World Failure Analysis

- Network partition.
- Replica lag.
- Hot partition.
- Hot shard.
- Unavailable primary.
- Slow secondary.
- Stale reads.
- Write conflicts.
- Recovery behaviour.

#### 9.5 Architecture Decision Evaluation

- Requirement identification.
- Failure model.
- Consistency requirements.
- Availability requirements.
- Latency budget.
- Data distribution.
- Cost constraints.
- Operational capabilities.
- Evidence-based decision making.

### Practical Labs

**Lab 01 — CAP Behaviour Simulator**

Build a simplified distributed-system simulator.

**Lab 02 — Consistency and Latency Experiment**

Compare simulated read behaviour under different consistency assumptions.

**Lab 03 — Failure Scenario Analysis**

Evaluate application behaviour during network interruption.

**Lab 04 — Architecture Decision Matrix**

Score different architectures against defined requirements.

**Lab 05 — CampusFlow Architecture Review**

Evaluate the complete CampusFlow database architecture.

### Deliverable

An evidence-backed distributed database architecture evaluation.

---

# 🧪 10. Engineering Implementation Strategy

This module is not just a theory notebook.

We will build practical tools, simulations and database implementations.

## Core Technology Stack

| Technology | Purpose |
|---|---|
| Python | Modelling, simulation and automation |
| MongoDB | Document modelling and distributed database experiments |
| PostgreSQL | Relational modelling and transaction comparison |
| SQLite | Lightweight local database experiments |
| Redis | Supporting concurrency and caching experiments |
| Docker | Reproducible infrastructure |
| Pytest | Automated testing |
| Git | Version control |
| Mermaid | Architecture visualisation |
| JSON/BSON | Document representation |

Additional tools may be introduced when an experiment genuinely requires them.

## Suggested Project Structure

```text
02-data-modelling-consistency-and-distributed-architecture-trade-offs/
│
├── README.md
│
├── 01-data-modelling-fundamentals/
│   ├── 01-understanding-data-modelling.md
│   ├── examples/
│   ├── src/
│   ├── tests/
│   └── README.md
│
├── 02-mongodb-document-modelling/
│   ├── 02-embedding-referencing-schema-evolution.md
│   ├── examples/
│   ├── migrations/
│   ├── src/
│   ├── tests/
│   └── README.md
│
├── 03-consistency-transactions-concurrency/
│   ├── 03-database-consistency-and-concurrency.md
│   ├── simulations/
│   ├── src/
│   ├── tests/
│   └── README.md
│
├── 04-replication-partitioning-sharding/
│   ├── 04-distributed-database-architecture.md
│   ├── simulations/
│   ├── infrastructure/
│   ├── src/
│   ├── tests/
│   └── README.md
│
├── 05-cap-pacelc-architecture-evaluation/
│   ├── 05-cap-pacelc-and-distributed-trade-offs.md
│   ├── experiments/
│   ├── reports/
│   ├── src/
│   ├── tests/
│   └── README.md
│
├── shared/
│   ├── campusflow/
│   ├── schemas/
│   ├── utilities/
│   └── test_data/
│
├── documentation/
│   ├── architecture/
│   ├── diagrams/
│   ├── experiments/
│   └── decisions/
│
└── final-deliverables/
    ├── data-modelling-report.md
    ├── consistency-analysis.md
    ├── distributed-architecture-report.md
    └── final-engineering-evaluation.md
```

This structure is a planned implementation layout. Files and directories will be created as their respective chapters are implemented.

---

# 💻 11. Mandatory Engineering Code Requirement

## 🚨 Minimum 3,000 Meaningful Lines of Code

The module must contribute at least **3,000 meaningful lines of practical, tested engineering code**.

This is a hard requirement.

We will not satisfy it using:

- Repeated comments.
- Artificially expanded blank lines.
- Duplicate implementations.
- Unnecessary boilerplate.
- Fake complexity.

Every line must contribute to a real implementation, test, simulation, utility or engineering experiment.

## Planned Code Allocation

| Engineering Area | Target LOC |
|---|---:|
| Data modelling framework and schema explorer | 500 |
| MongoDB document modelling and schema evolution | 650 |
| Transactions and concurrency experiments | 650 |
| Replication, partitioning and sharding simulations | 700 |
| CAP/PACELC simulator and architecture evaluation | 450 |
| Shared utilities, testing and integration | 400 |
| **Total Planned** | **3,350 LOC** |

The target is 3,350 meaningful LOC, providing a margin above the mandatory 3,000-line minimum.

### Implementation expectations

The codebase should include:

- Working MongoDB implementations.
- CRUD operations.
- Data modelling utilities.
- Embedding and referencing examples.
- Schema migration scripts.
- Schema validation.
- Transaction experiments.
- Concurrent workload generators.
- Failure simulations.
- Partitioning algorithms.
- Shard-key evaluation tools.
- Consistency simulators.
- Automated tests.
- Error handling.
- Logging.
- Reproducible experiments.
- Technical documentation.

**Important:** Planned LOC is not completed LOC. We will count implemented, meaningful code only after it exists and has been reviewed.

---

# 🔬 12. Engineering Experiment Standards

Every major experiment must document:

1. Experiment objective.
2. Hypothesis.
3. Initial conditions.
4. Database configuration.
5. Dataset.
6. Workload.
7. Execution procedure.
8. Observations.
9. Failure cases.
10. Results.
11. Limitations.
12. Engineering conclusion.

### Example

Experiment: Embedding versus Referencing.

Question:

Does embedding always improve read performance?

Hypothesis:

Embedding may reduce the number of database queries for frequently accessed related data, but can increase document size and update complexity.

Experiment:

1. Create equivalent datasets.
2. Implement embedded documents.
3. Implement referenced documents.
4. Execute equivalent read workloads.
5. Execute equivalent update workloads.
6. Compare query patterns.
7. Record latency and resource usage.
8. Evaluate the results.

The conclusion must come from observations, not assumptions.

---

# 🏭 13. Industry Engineering Applications

The concepts in this module appear in real engineering environments.

| Industry Scenario | Relevant Concepts |
|---|---|
| E-commerce orders | Document modelling and transactions |
| Banking systems | Consistency and transaction correctness |
| Social networks | Graph relationships and distributed storage |
| Online learning platforms | Data modelling and access patterns |
| Payment systems | Idempotency and concurrency |
| Multi-region applications | Replication and consistency |
| IoT platforms | Partitioning and distributed ingestion |
| Gaming systems | Low-latency data access |
| Streaming platforms | Distributed architecture |
| Large-scale SaaS | Schema evolution and availability |

For every scenario, we will investigate:

- The actual problem.
- Required correctness guarantees.
- Data access patterns.
- Architecture alternatives.
- Failure scenarios.
- Operational limitations.
- Engineering trade-offs.

---

# 🎓 14. AKTU + GATE Integration

We will maintain two parallel learning objectives.

## AKTU Examination Preparation

Important areas:

- Data modelling.
- Database schema.
- Entity Relationship concepts.
- Relationships and cardinality.
- Normalisation connections.
- ACID properties.
- Transactions.
- Concurrency control.
- Distributed databases.
- Replication.
- Partitioning.
- CAP theorem.

Practice:

- Definitions.
- Short-answer questions.
- Long-answer questions.
- Diagrams.
- Comparisons.
- Numerical or scenario-based questions where applicable.

## GATE Preparation

Focus on conceptual clarity:

- Functional dependencies and normalisation connections.
- Transaction schedules.
- Conflict serializability.
- Recoverability.
- Concurrency control.
- ACID properties.
- Distributed database concepts.
- Consistency models.
- CAP theorem reasoning.

### Important distinction

AKTU preparation helps you present concepts correctly in university examinations.

GATE preparation develops precise reasoning about database behaviour.

Engineering implementation develops the ability to build and evaluate actual systems.

We will pursue all three.

---

# 🧠 15. Chapter Explanation Standard

Every explained Markdown chapter must follow this learning sequence:

```text
01. Previous Knowledge
          |
          v
02. Real-World Problem
          |
          v
03. Intuition Building
          |
          v
04. Technical Theory
          |
          v
05. Internal Working
          |
          v
06. Innovative Visualisation
          |
          v
07. Guided Implementation
          |
          v
08. Independent Challenge
          |
          v
09. Failures & Debugging
          |
          v
10. Industry Application
          |
          v
11. AKTU + GATE Connection
          |
          v
12. Mastery Assessment
```

### Teaching expectations

Every chapter must:

- Start from zero assumptions.
- Explain technical vocabulary before using it heavily.
- Build intuition before introducing complex theory.
- Explain why a concept exists.
- Explain how it works.
- Explain internal behaviour.
- Include practical code.
- Include diagrams and visual walkthroughs.
- Explain common misconceptions.
- Include debugging and failure scenarios.
- Connect concepts to industry engineering.
- Include examination-oriented learning.
- Finish with challenges and mastery checks.

No shallow notes.

No unexplained jargon.

No memorisation without understanding.

Aur haan, difficult concepts ko unnecessarily boring banane ki permission kisi ko nahi hai. 😂

---

# 🏆 16. Final Module Assessment

At the end of Module 02, you must be able to complete the following tasks independently.

### Assessment A — Data Modelling

Design a complete CampusFlow data model.

Explain:

- Entities.
- Relationships.
- Access patterns.
- Schema decisions.
- Embedding and referencing choices.

### Assessment B — Consistency

Build a concurrent enrollment implementation.

Demonstrate:

- Atomic updates.
- Transaction behaviour.
- Conflict handling.
- Safe retries.
- Correct final state.

### Assessment C — Distributed Architecture

Design a distributed database architecture.

Explain:

- Replication.
- Partitioning.
- Sharding.
- Failure handling.
- Recovery considerations.

### Assessment D — CAP and Trade-offs

Evaluate different distributed-system behaviours under network partition scenarios.

Explain the consistency and availability implications without making incorrect universal claims.

### Assessment E — Engineering Report

Submit a complete architecture evaluation containing:

- Requirements.
- Data model.
- Architecture diagrams.
- Implementation evidence.
- Experiment results.
- Failure analysis.
- Trade-off matrix.
- Engineering recommendations.

---

# 📦 17. Final Deliverables

By the end of this module, the repository should contain:

- [ ] Five comprehensive explained Markdown chapters.
- [ ] Complete CampusFlow data model.
- [ ] MongoDB document modelling implementations.
- [ ] Embedding versus referencing experiments.
- [ ] Schema evolution implementation.
- [ ] Schema validation examples.
- [ ] Transaction experiments.
- [ ] Concurrency testing framework.
- [ ] Replication architecture experiments.
- [ ] Partitioning simulator.
- [ ] Shard-key evaluation.
- [ ] Distributed failure simulations.
- [ ] CAP/PACELC simulator.
- [ ] Automated tests.
- [ ] Architecture diagrams.
- [ ] Experiment reports.
- [ ] Final architecture evaluation.
- [ ] At least 3,000 meaningful implemented LOC.

---

# 🔗 18. Official Learning References

Use official documentation when implementing database behaviour.

- [MongoDB Manual](https://www.mongodb.com/docs/manual/)
- [MongoDB Data Modelling](https://www.mongodb.com/docs/manual/data-modeling/)
- [MongoDB Transactions](https://www.mongodb.com/docs/manual/core/transactions/)
- [MongoDB Replication](https://www.mongodb.com/docs/manual/replication/)
- [MongoDB Sharding](https://www.mongodb.com/docs/manual/sharding/)
- [MongoDB Read Concern](https://www.mongodb.com/docs/manual/reference/read-concern/)
- [MongoDB Write Concern](https://www.mongodb.com/docs/manual/reference/write-concern/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Python Documentation](https://docs.python.org/3/)
- [Docker Documentation](https://docs.docker.com/)

Official documentation is the primary reference for implementation-specific behaviour.

---

# 🚀 19. What Comes After Module 02?

Our MongoDB L4 roadmap continues:

```text
M01 — Database Technology Comparison
          |
          v
M02 — Data Modelling & Distributed Trade-offs
          |
          v
M03 — Benchmark Engineering & Performance Evaluation
          |
          v
M04 — Database Selection & Migration Architecture
          |
          v
M05 — ADR, TCO & Engineering Capstone
```

Module 02 teaches us how database architectures behave.

Module 03 will teach us how to measure their performance.

Module 04 will teach us how to select and migrate technologies.

Module 05 will bring everything together through architecture decisions and a complete engineering capstone.

---

# ❤️ FINAL MESSAGE

A database engineer doesn't simply ask:

"Which database should I use?"

A database engineer asks:

- What data am I storing?
- How will the application access it?
- What correctness guarantees are required?
- What happens when multiple operations happen together?
- What happens when a server fails?
- How does the system behave under network failure?
- What are the costs of my architectural decisions?

That's the difference between knowing database products and understanding database engineering.

**Welcome to Module 02.**

Let's stop treating databases like storage boxes and start understanding them as complete engineering systems. 🧠⚙️🚀
