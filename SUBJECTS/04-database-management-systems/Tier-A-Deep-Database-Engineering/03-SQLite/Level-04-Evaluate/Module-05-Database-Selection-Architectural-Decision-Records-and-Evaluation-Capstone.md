# SQLite L4 — Evaluate ⚖️
## Module 05 — Database Selection, Architecture Decision Records and Evaluation Capstone 🏗️

**Suggested filename:** `05-database-selection-architecture-decision-records-and-evaluation-capstone.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L4 — Evaluate ⚖️  
**Technologies:** SQLite, PostgreSQL, MySQL and other database families 🗄️  
**Prerequisites:** SQLite L1–L3 and SQLite L4 Modules 01–04 📚

---

# 1. Welcome to the Database Architect's Decision Room 🧠

Imagine a company contacts you.

They are building a new application called **LearnSphere**. 🎓

The application will support:

- Student registration.
- Teacher accounts.
- Course management.
- Online examinations.
- Learning progress.
- Offline learning.
- Notifications.
- AI-generated recommendations.
- Multiple devices.
- Cloud synchronisation.

The company asks:

> Which database should we use? 🤔

You have three popular candidates:

```text
                 DATABASE CANDIDATES
                         |
             +-----------+-----------+
             |           |           |
             v           v           v
          SQLite      PostgreSQL    MySQL
```

A beginner might say:

- SQLite is lightweight.
- PostgreSQL has advanced features.
- MySQL is popular.

But an engineer must ask deeper questions.

- What is the workload?
- How many concurrent writers are expected?
- Is offline operation required?
- What are the consistency requirements?
- Is replication necessary?
- What is the security model?
- What is the operational budget?
- What happens when the application grows?
- Can we migrate later?

This is the difference between knowing database names and understanding database architecture. 😎

## Our Mission 🎯

By the end of this module, you should be able to:

1. Translate application requirements into database requirements.
2. Identify mandatory database capabilities.
3. Compare candidate database systems.
4. Build a weighted decision matrix.
5. Understand polyglot persistence.
6. Design multi-database architectures.
7. Understand database migration and exit strategies.
8. Create professional Architecture Decision Records.
9. Evaluate a complete application architecture.
10. Defend your database selection with engineering evidence.

---

# 2. What Is Database Selection? 🗄️

Database selection is the process of choosing a database technology that satisfies an application's functional and non-functional requirements.

Let's understand those two terms first.

## 2.1 Functional Requirements

Functional requirements describe what the system must do.

For example:

```text
The application must:

1. Register students.
2. Store examination results.
3. Retrieve course information.
4. Update learning progress.
5. Support offline notes.
6. Synchronise data between devices.
```

These describe system behaviour.

## 2.2 Non-Functional Requirements

Non-functional requirements describe how well the system must perform or operate.

Examples:

```text
The application must:

1. Respond to important requests quickly.
2. Protect sensitive student information.
3. Recover from failures.
4. Support expected concurrent users.
5. Maintain data integrity.
6. Remain within the operating budget.
```

These describe system qualities and constraints.

## 2.3 Visual Difference

```text
                  APPLICATION
                       |
             +---------+---------+
             |                   |
             v                   v
        FUNCTIONAL          NON-FUNCTIONAL
        REQUIREMENTS         REQUIREMENTS
             |                   |
             v                   v
       WHAT IT DOES         HOW WELL IT DOES IT
```

Both categories matter during database selection.

---

# 3. The Database Selection Pipeline 🚦

A professional database decision should follow a structured process.

```text
       APPLICATION REQUIREMENTS
                 |
                 v
          WORKLOAD ANALYSIS
                 |
                 v
       IDENTIFY HARD CONSTRAINTS
                 |
                 v
         SELECT CANDIDATES
                 |
                 v
        TECHNICAL EVALUATION
                 |
                 v
        BENCHMARK AND TESTING
                 |
                 v
        COST AND RISK ANALYSIS
                 |
                 v
       ARCHITECTURE DECISION
                 |
                 v
        DOCUMENT THE DECISION
                 |
                 v
          VERIFY IN PRACTICE
```

Notice something important.

We do not begin by selecting a popular database.

We begin by understanding the application.

---

# 4. Step One — Understand the Application Workload 🔍

Before choosing a database, understand the work it will perform.

Imagine a library.

A librarian handles:

- Book searches.
- Book registration.
- Borrowing records.
- Returns.
- Member information.

A database performs similar operations with structured or unstructured information.

## 4.1 Workload Categories

| Workload | Description | Example |
|---|---|---|
| Read-heavy | More reads than writes | Product catalogue |
| Write-heavy | Frequent updates and inserts | Event ingestion |
| Mixed | Reads and writes | University application |
| Analytical | Large-scale analysis | Business reporting |
| Local-first | Local operation with synchronisation | Offline learning app |
| Time-series | Time-based observations | Device monitoring |
| Search-heavy | Text search and retrieval | Documentation search |
| Graph-oriented | Relationship traversal | Social connections |

Different workloads create different engineering requirements.

## 4.2 Workload Profile

Create a workload profile before selecting candidates.

Example:

```text
APPLICATION:
LearnSphere

DATASET:
Student and course information

READ OPERATIONS:
Course retrieval
Student profile
Learning history

WRITE OPERATIONS:
Registration
Progress updates
Exam submissions

CONCURRENCY:
Multiple students and teachers

SPECIAL REQUIREMENTS:
Offline learning
Cross-device synchronisation
Data security
Backup and recovery
```

These are illustrative requirements.

Actual selection requires measured or justified workload estimates.

---

# 5. Step Two — Identify Hard Constraints 🚧

This is one of the most important concepts in database evaluation.

A hard constraint is a requirement that a candidate must satisfy.

If it fails, the candidate is rejected.

Imagine hiring a developer.

You may prefer someone with excellent communication skills.

But if the position requires a legally necessary qualification, that qualification may be mandatory.

Similarly, a database may be excellent in many areas but still fail one mandatory requirement.

## 5.1 Example

Suppose an application requires:

```text
MANDATORY REQUIREMENTS:

1. Offline local storage.
2. Database file available on the device.
3. No separate database server process.
4. Reliable local transactions.
```

A database that cannot satisfy these requirements should not be selected for this particular component.

## 5.2 Hard Constraints vs Soft Preferences

| Hard constraint | Soft preference |
|---|---|
| Mandatory capability | Desirable capability |
| Must be satisfied | Can be traded |
| Failure rejects candidate | Weakness reduces score |
| Example: offline operation | Example: familiar administration tools |

## 5.3 The Gate Model

```text
             ALL CANDIDATES
                    |
                    v
            HARD REQUIREMENT
                FILTER
                    |
          +---------+---------+
          |                   |
          v                   v
       PASSED               FAILED
          |                   |
          v                   v
     EVALUATE             REJECT OR
      FURTHER              RECONSIDER
```

Never allow a high weighted score to hide a failed mandatory requirement.

---

# 6. Step Three — Build the Candidate Shortlist 🎯

Once requirements are clear, select reasonable candidate technologies.

Candidates should come from the database families introduced earlier.

## 6.1 Relational Databases

Examples:

- SQLite.
- PostgreSQL.
- MySQL.
- Oracle Database.
- Microsoft SQL Server.

Useful when structured relationships, constraints and transactional operations are important.

## 6.2 Document Databases

Example:

- MongoDB.

Useful for document-oriented data models and workloads that benefit from flexible document structures.

## 6.3 Key-Value Databases

Example:

- Redis.

Useful for fast key-based access patterns, caching and other supported in-memory data structures.

## 6.4 Wide-Column Databases

Examples:

- Apache Cassandra.
- ScyllaDB.

Useful for particular distributed, high-write and large-scale access patterns.

## 6.5 Graph Databases

Example:

- Neo4j.

Useful when relationships and graph traversals are central to the workload.

## 6.6 Vector Databases

Examples:

- Qdrant.
- Milvus.

Useful for vector similarity search and retrieval workloads.

## 6.7 Analytical Databases

Examples:

- ClickHouse.
- DuckDB.

Useful for analytical workloads, with different deployment and data-access characteristics.

### Important Rule 🧠

A database family is not a final selection.

A relational database may be suitable for one component and unsuitable for another.

Always evaluate the actual product and workload.

---

# 7. Step Four — Evaluate Candidates Using Multiple Dimensions ⚖️

Now we use the knowledge from Modules 01–04.

Consider these evaluation dimensions:

| Dimension | Evaluation question |
|---|---|
| Data model | Does it represent the required information naturally? |
| Transactions | Does it support required transaction behaviour? |
| Consistency | Are the guarantees suitable? |
| Performance | Does it meet latency and throughput targets? |
| Scalability | Can it handle expected growth? |
| Security | Does it satisfy access-control requirements? |
| Reliability | Can it meet recovery requirements? |
| Operations | Can the team operate it effectively? |
| Cost | Is total ownership cost acceptable? |
| Portability | Can the architecture evolve later? |

A strong database decision considers all these dimensions.

---

# 8. Weighted Decision Matrix — Turning Opinions into Evidence 📊

Imagine three databases are shortlisted.

You want to compare them.

A weighted decision matrix is a structured evaluation method.

It assigns:

- A weight to each evaluation criterion.
- A score to each candidate.

## 8.1 What Is a Weight?

A weight represents how important a criterion is.

For example:

```text
Security       = 25%
Reliability    = 20%
Performance    = 20%
Scalability    = 15%
Cost           = 10%
Operations     = 10%
```

Total:

```text
25 + 20 + 20 + 15 + 10 + 10 = 100%
```

The weights should reflect actual business priorities.

## 8.2 What Is a Score?

Suppose the scoring scale is:

| Score | Meaning |
|---:|---|
| 1 | Very poor fit |
| 2 | Weak fit |
| 3 | Acceptable fit |
| 4 | Good fit |
| 5 | Excellent fit |

Scores must be supported by evidence.

Do not award scores just because you like a technology.

## 8.3 Example Decision Matrix

The following values are hypothetical and demonstrate the method only.

| Criterion | Weight | SQLite | PostgreSQL | MySQL |
|---|---:|---:|---:|---:|
| Security fit | 25% | 3 | 5 | 4 |
| Reliability fit | 20% | 4 | 5 | 4 |
| Performance fit | 20% | 4 | 4 | 4 |
| Scalability fit | 15% | 2 | 5 | 4 |
| Cost fit | 10% | 5 | 3 | 4 |
| Operations fit | 10% | 5 | 3 | 4 |

## 8.4 Calculate SQLite's Score

Formula:

```text
Weighted Score =
Σ (Score × Weight)
```

Calculation:

```text
SQLite:

(3 × 0.25)
+ (4 × 0.20)
+ (4 × 0.20)
+ (2 × 0.15)
+ (5 × 0.10)
+ (5 × 0.10)

= 3.65
```

This gives a score of:

```text
3.65 / 5
```

## 8.5 Calculate PostgreSQL's Score

```text
PostgreSQL:

(5 × 0.25)
+ (5 × 0.20)
+ (4 × 0.20)
+ (5 × 0.15)
+ (3 × 0.10)
+ (3 × 0.10)

= 4.40
```

## 8.6 Calculate MySQL's Score

```text
MySQL:

(4 × 0.25)
+ (4 × 0.20)
+ (4 × 0.20)
+ (4 × 0.15)
+ (4 × 0.10)
+ (4 × 0.10)

= 4.00
```

### Illustrative Result

| Candidate | Weighted score |
|---|---:|
| SQLite | 3.65 |
| PostgreSQL | 4.40 |
| MySQL | 4.00 |

In this hypothetical scoring model, PostgreSQL receives the highest score.

But does that automatically mean PostgreSQL should be selected?

No!

We still need to check:

- Hard constraints.
- Evidence quality.
- Workload suitability.
- Operational feasibility.
- Risks.
- Budget.
- Architecture boundaries.

A score supports a decision; it does not replace engineering judgement.

---

# 9. Sensitivity Analysis — What If Our Priorities Change? 🧠

This is a more advanced decision-making technique.

Suppose the company changes its priority.

Initially:

```text
Security = 25%
Performance = 20%
Cost = 10%
```

Later, the company has a very limited budget.

Cost becomes more important.

The weights change.

The ranking may change too.

This is called sensitivity analysis.

## 9.1 Why Is It Important?

Because architecture decisions depend on assumptions.

If small changes in assumptions completely reverse the recommendation, the decision is sensitive.

That means you should investigate the uncertainty more carefully.

## 9.2 Example

Imagine two candidates:

```text
Candidate A:
Excellent operational simplicity.
Moderate scalability.

Candidate B:
Strong scalability.
Higher operational complexity.
```

If the application is a small offline desktop tool, Candidate A may be more suitable.

If the application becomes a large multi-user central service, Candidate B may become more suitable.

The technology did not necessarily change.

The workload and priorities changed.

---

# 10. Evidence Quality — Are We Trusting the Right Information? 🔬

Not all evidence has the same strength.

Consider these statements:

```text
Statement A:
"My friend says database X is fastest."

Statement B:
"An online article says database X is fastest."

Statement C:
"We benchmarked database X using our
representative workload and documented
the environment and configuration."
```

Statement C is generally stronger evidence for your particular workload.

## 10.1 Evidence Categories

| Evidence | Strength for a specific architecture decision |
|---|---|
| Personal opinion | Weak |
| General popularity | Weak |
| Vendor marketing | Limited |
| Official documentation | Strong for supported capabilities |
| Independent benchmark | Useful, but workload-dependent |
| Reproducible internal benchmark | Strong for the tested workload |
| Production observations | Strong for actual operating conditions |

No single evidence type is sufficient for every decision.

## 10.2 Evidence Confidence

For each score, record:

- Evidence source.
- Date.
- Database version.
- Test conditions.
- Assumptions.
- Confidence level.
- Known limitations.

This prevents unsupported scores from becoming architecture facts.

---

# 11. Polyglot Persistence — One Application, Multiple Databases 🌈

Now we enter an important modern architecture concept.

Imagine a large application.

It handles:

- User accounts.
- Payments.
- Search.
- Caching.
- Analytics.
- Recommendations.
- Relationships.

Would one database be ideal for everything?

Sometimes yes.

Sometimes no.

Polyglot persistence means using multiple database technologies within one application or system, selecting each according to the requirements of a particular data domain or workload.

## 11.1 Visualisation

```text
                 APPLICATION
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
   TRANSACTIONS     CACHE          SEARCH
       |              |              |
       v              v              v
  POSTGRESQL        REDIS       ELASTICSEARCH
       |
       +-----------------------------+
                      |
                      v
                 ANALYTICS
                      |
                      v
                  CLICKHOUSE
```

This is an illustrative architecture.

It is not automatically the best solution for every application.

## 11.2 Why Use Multiple Databases?

Different workloads need different strengths.

| Requirement | Possible database |
|---|---|
| Relational transactions | PostgreSQL |
| Embedded local storage | SQLite |
| Cache | Redis |
| Text search | Elasticsearch |
| Vector similarity search | Qdrant |
| Analytical queries | ClickHouse |
| Graph traversal | Neo4j |

The database choice should be justified by actual workload requirements.

## 11.3 Advantages

- Workload-specific data models.
- Appropriate specialised features.
- Independent scaling.
- Potential performance improvements.
- Flexibility in architecture.

## 11.4 Disadvantages

- More infrastructure.
- More monitoring.
- More backup systems.
- More security boundaries.
- More integration complexity.
- More failure modes.
- More difficult consistency management.
- Higher operational cost.

### Important Lesson

Polyglot persistence is not an excuse to install every database you find interesting. 😂

Use additional databases only when their benefits justify their complexity.

---

# 12. Single Database vs Polyglot Persistence ⚖️

| Dimension | Single database | Polyglot persistence |
|---|---|---|
| Infrastructure | Usually simpler | More complex |
| Data management | Centralised | Distributed across systems |
| Specialised workloads | May require compromises | Can use specialised engines |
| Monitoring | Fewer systems | More systems |
| Backup | Fewer backup mechanisms | Multiple mechanisms |
| Consistency | Easier to centralise | Requires cross-system design |
| Cost | Often lower operational overhead | Potentially higher |
| Scaling | Depends on chosen database | Workload-specific scaling possible |

## Decision Rule

Start with the simplest architecture that satisfies the requirements.

Introduce another database when there is a clear, measurable or mandatory reason.

---

# 13. Database Ownership and Data Boundaries 🧩

In a multi-database architecture, we must decide which system owns each piece of data.

Imagine:

```text
USER SERVICE
     |
     v
POSTGRESQL
     |
     v
User accounts


SEARCH SERVICE
     |
     v
ELASTICSEARCH
     |
     v
Search index
```

The search index may contain copies of information from PostgreSQL.

But which system is the source of truth?

Usually, one system should be designated as the authoritative owner of a particular data domain.

For example:

```text
PostgreSQL:
Authoritative user records.

Elasticsearch:
Derived search representation.
```

This prevents confusion when the systems disagree.

## 13.1 Source of Truth

A source of truth is the authoritative system for a particular piece of information.

Example:

```text
STUDENT PROFILE
      |
      v
POSTGRESQL
      |
      +----------------------+
      |                      |
      v                      v
SEARCH INDEX             ANALYTICS
```

If the student's name changes, the authoritative record is updated first.

Derived systems then receive the change through a synchronisation or event-delivery mechanism.

## 13.2 Data Synchronisation Challenges

- Delivery failures.
- Duplicate events.
- Delayed updates.
- Out-of-order messages.
- Partial failures.
- Conflict resolution.
- Reprocessing.

These must be addressed explicitly.

---

# 14. Distributed Transactions and the Dual-Write Problem 🔄

Imagine an application writes to PostgreSQL and Redis.

```text
APPLICATION
     |
     +----------+
     |          |
     v          v
POSTGRESQL    REDIS
```

Suppose PostgreSQL succeeds but Redis fails.

Now the two systems disagree.

This is a dual-write problem.

## 14.1 Why It Happens

Two separate databases do not automatically participate in one shared atomic transaction.

A successful write to one does not guarantee success in the other.

## 14.2 Possible Approaches

### Approach A — Retry

Retry the failed operation safely.

Use idempotency to prevent duplicate effects.

### Approach B — Outbox Pattern

Store the business update and an event record in the same database transaction.

A background worker later publishes the event.

```text
          DATABASE TRANSACTION
                   |
          +--------+--------+
          |                 |
          v                 v
      BUSINESS DATA      OUTBOX EVENT
          |                 |
          +--------+--------+
                   |
                   v
             BACKGROUND WORKER
                   |
                   v
             MESSAGE DELIVERY
                   |
                   v
             SECONDARY SYSTEM
```

The outbox pattern improves reliable event publication, but delivery and consumer processing still require retries and idempotency.

### Approach C — Saga Pattern

For multi-step business operations across services, a saga coordinates local transactions and compensating actions.

A saga is not the same as one globally atomic database transaction.

Choose the approach according to business requirements.

---

# 15. Database Migration — Moving from One Database to Another 🚚

Imagine your application initially uses SQLite.

Later, your application grows.

You decide to move the central server workload to PostgreSQL.

How do you migrate?

You cannot simply change:

```python
sqlite3.connect("app.db")
```

to:

```python
postgresql.connect(...)
```

and expect everything to work.

Database dialects, types, transactions, indexes and features differ.

Migration requires engineering.

## 15.1 Migration Pipeline

```text
         CURRENT DATABASE
                |
                v
         UNDERSTAND SCHEMA
                |
                v
         MAP DATA TYPES
                |
                v
         DESIGN TARGET SCHEMA
                |
                v
         EXPORT DATA
                |
                v
         TRANSFORM DATA
                |
                v
         IMPORT DATA
                |
                v
         VALIDATE RESULTS
                |
                v
         APPLICATION TESTING
                |
                v
          CONTROLLED CUTOVER
```

## 15.2 Migration Challenges

### Data Type Differences

SQLite uses dynamic typing and storage classes.

PostgreSQL and MySQL have different type systems and enforcement behaviour.

Therefore, type mapping must be deliberate.

### SQL Dialect Differences

Examples:

- Auto-generated identifiers.
- Date and time functions.
- JSON functions.
- UPSERT syntax.
- Pagination.
- Conflict handling.

### Constraint Differences

Review:

- Primary keys.
- Foreign keys.
- Unique constraints.
- Check constraints.
- Default expressions.

### Transaction Differences

Transaction behaviour and isolation semantics may differ.

### Application Differences

The application may depend on:

- SQLite-specific SQL.
- Driver-specific behaviour.
- Database-specific error codes.
- Local file paths.
- Connection management.

All of these require review.

---

# 16. Migration Strategies 🛠️

## 16.1 Big-Bang Migration

Move the system from the old database to the new database in one planned cutover.

Advantages:

- Clear transition point.
- Simpler architecture after migration.

Disadvantages:

- Higher cutover risk.
- Potential downtime.
- Large validation requirement.

## 16.2 Phased Migration

Move components or data domains gradually.

Advantages:

- Smaller transition steps.
- Easier staged validation.

Disadvantages:

- Temporary architectural complexity.
- Cross-database synchronisation requirements.
- More complicated rollback planning.

## 16.3 Expand-and-Contract Migration

This approach is useful when changing schemas without requiring every application component to switch simultaneously.

Typical stages:

```text
EXPAND
  |
  v
Add compatible new structures
  |
  v
MIGRATE
  |
  v
Move data and application usage
  |
  v
VERIFY
  |
  v
CONTRACT
  |
  v
Remove obsolete structures
```

It reduces the risk of incompatible application and schema deployments.

---

# 17. Database Exit Strategy — Can We Leave Later? 🚪

A professional architecture should consider how to exit a technology.

Suppose your cloud database provider changes pricing.

Or the service is discontinued.

Or your workload no longer fits the system.

Can you migrate?

## 17.1 Exit Strategy Checklist

- Can data be exported?
- Are backups accessible independently?
- Are schema definitions version-controlled?
- Are application dependencies documented?
- Are proprietary features isolated?
- Can the application use another database?
- Are migration scripts maintained?
- Is the destination architecture understood?
- Can data correctness be verified after migration?

## 17.2 Avoid Unnecessary Lock-In

You do not need to avoid every database-specific feature.

Sometimes a specialised feature is exactly what makes the architecture effective.

But you should understand its migration consequences.

**Technology-specific features should be adopted deliberately, not accidentally.** 🧠

---

# 18. Architecture Decision Record — ADR 📄

Now we reach one of the most important professional engineering practices.

An Architecture Decision Record documents an important architecture decision.

It explains:

- What decision was made.
- Why it was made.
- Which alternatives were considered.
- What evidence was used.
- What consequences are expected.

Think of an ADR as the engineering memory of your project.

Six months later, another developer asks:

> Why did we choose PostgreSQL instead of MySQL?

Without an ADR, the original reasoning may be lost.

With an ADR, the decision can be reviewed.

## 18.1 ADR Structure

```text
ADR
 |
 +-- Title
 |
 +-- Status
 |
 +-- Context
 |
 +-- Decision Drivers
 |
 +-- Options Considered
 |
 +-- Decision
 |
 +-- Consequences
 |
 +-- Risks
 |
 +-- Evidence
```

## 18.2 ADR Status

Common statuses include:

- Proposed.
- Accepted.
- Rejected.
- Superseded.
- Deprecated.

Use a consistent status vocabulary in the project.

---

# 19. Complete ADR Example — Choosing a Database for Local Learning Storage 📝

Let's create a real-looking example.

The following is a hypothetical architecture decision for a local-first learning application.

```markdown
# ADR-001: Select Local Database for Learning Storage

## Status

Accepted

## Context

The learning application must support:

- Offline operation.
- Local persistence.
- Student notes.
- Learning progress.
- Local course information.
- Reliable transactions.

The application should operate without requiring
a separately managed database server.

## Decision Drivers

1. Embedded architecture.
2. Local file persistence.
3. Transaction support.
4. Low deployment complexity.
5. Reliable local operation.
6. Maintainable application integration.

## Options Considered

### SQLite

Advantages:
- Embedded database engine.
- Local file-based persistence.
- Transaction support.
- Low infrastructure requirements.

Limitations:
- One writer at a time per database file.
- No native server-style user and role system.
- Application owns much of the security boundary.

### PostgreSQL

Advantages:
- Extensive relational database capabilities.
- Strong concurrency support.
- Server-side security and administration.

Limitations:
- Requires a separately operated server process
  in a conventional deployment.
- More infrastructure than required for this local component.

### MySQL

Advantages:
- Mature client-server database.
- Relational data model.
- Extensive operational ecosystem.

Limitations:
- Requires additional server infrastructure
  in a conventional deployment.
- More complexity than required for this local component.

## Decision

SQLite will be used for local learning storage.

## Consequences

Positive:
- Simple local deployment.
- Offline access.
- Low infrastructure overhead.

Negative:
- Write concurrency must be managed.
- Database-file security must be enforced.
- Synchronisation with cloud services requires
  a separate design.

## Risks

- Local database corruption.
- Device loss.
- Synchronisation conflicts.
- Database file exposure.

## Mitigations

- Verified backups.
- Appropriate file permissions.
- Transaction-safe writes.
- Explicit synchronisation design.
- Recovery testing.

## Evidence

- Workload analysis.
- Local deployment requirements.
- Database architecture comparison.
- Reliability and security evaluation.
```

This ADR is an example, not a universal recommendation.

A different workload may produce a different decision.

---

# 20. ADR vs Technical Documentation vs Implementation Notes 📚

These documents serve different purposes.

| Document | Purpose |
|---|---|
| ADR | Explains why an architecture decision was made |
| Technical documentation | Explains how the system works |
| Implementation guide | Explains how to implement a feature |
| Operations guide | Explains how to run and maintain the system |
| Migration plan | Explains how to move between systems |

Do not replace all project documentation with ADRs.

Each document has a different job.

---

# 21. Architecture Decision Review — Challenge Your Own Choice 🧠

A good engineer does not blindly defend an old decision.

Decisions should be reviewed when assumptions change.

Suppose SQLite was selected for local storage.

Later:

- The application adds many simultaneous writers.
- The local database becomes shared over a network.
- The workload changes dramatically.
- New security requirements appear.

The original decision may no longer be suitable.

## 21.1 Review Triggers

```text
             ORIGINAL DECISION
                     |
                     v
             MONITOR ASSUMPTIONS
                     |
                     v
              HAS CONTEXT CHANGED?
                     |
              +------+------+
              |             |
             NO            YES
              |             |
              v             v
         KEEP REVIEW    RE-EVALUATE
                            |
                            v
                     UPDATE ADR
                            |
                            v
                     NEW DECISION
```

An architecture decision is not necessarily permanent.

It should remain valid under the assumptions for which it was selected.

---

# 22. Complete Evaluation Capstone — LearnSphere Database Architecture 🏗️

Now let's perform the final L4 project.

## 22.1 Project Description

LearnSphere is a hypothetical learning platform.

It provides:

- Student accounts.
- Teacher accounts.
- Courses.
- Lessons.
- Quizzes.
- Examination records.
- Offline notes.
- Learning progress.
- Search.
- AI-generated recommendations.

The platform has:

- A mobile client.
- A desktop client.
- A central backend.
- Offline learning capabilities.

## 22.2 Step One — Classify Data Domains

| Data domain | Main requirement |
|---|---|
| User accounts | Centralised transactional data |
| Course catalogue | Structured shared data |
| Examination results | Strong integrity |
| Local notes | Offline persistence |
| Learning progress | Local and cloud synchronisation |
| Search index | Text retrieval |
| AI embeddings | Vector similarity search |
| Analytics events | Analytical processing |

## 22.3 Step Two — Identify Candidate Technologies

| Data domain | Candidate |
|---|---|
| Central transactional data | PostgreSQL |
| Local device data | SQLite |
| Search | Elasticsearch |
| Vector search | Qdrant |
| Analytics | ClickHouse |

This is a proposed candidate architecture.

Every additional database introduces cost and operational complexity.

The project should only adopt these specialised systems when their requirements justify them.

## 22.4 Step Three — Proposed Architecture

```text
                  LEARNSPHERE
                       |
           +-----------+-----------+
           |                       |
           v                       v
      LOCAL CLIENT            CLOUD BACKEND
           |                       |
           v                       v
        SQLITE                POSTGRESQL
           |                       |
           |                       +------------------+
           |                       |                  |
           |                       v                  v
           |                  ELASTICSEARCH         QDRANT
           |                       |                  |
           |                       v                  v
           |                 TEXT SEARCH         VECTOR SEARCH
           |
           v
      OFFLINE DATA
           |
           v
     SYNCHRONISATION
           |
           v
      CLOUD BACKEND
```

## 22.5 Step Four — Define Ownership

```text
POSTGRESQL:
Authoritative central user and course records.

SQLITE:
Device-local learning state and offline data.

ELASTICSEARCH:
Derived search index.

QDRANT:
Derived vector representations.

CLICKHOUSE:
Optional analytical event storage.
```

The exact data ownership must be documented and enforced.

## 22.6 Step Five — Identify Critical Risks

| Risk | Potential impact | Mitigation |
|---|---|---|
| Device loss | Local data loss | Backup and synchronisation |
| Sync conflict | Inconsistent user experience | Conflict-resolution policy |
| Search lag | Stale search results | Retry and re-indexing |
| Vector index failure | Search degradation | Rebuild from authoritative data |
| PostgreSQL outage | Cloud functionality unavailable | Recovery and HA strategy |
| Database migration failure | Application disruption | Tested migration and rollback plan |

## 22.7 Step Six — Define Decision Criteria

Before accepting the architecture, verify:

- Data ownership.
- Security boundaries.
- Recovery objectives.
- Performance targets.
- Synchronisation behaviour.
- Operational cost.
- Failure handling.
- Migration strategy.

## 22.8 Step Seven — Produce Architecture Deliverables

Your capstone should include:

1. Requirements specification.
2. Workload profile.
3. Candidate comparison.
4. Hard-constraint analysis.
5. Weighted decision matrix.
6. Performance evaluation.
7. Reliability evaluation.
8. Security evaluation.
9. Cost analysis.
10. Risk register.
11. Architecture diagram.
12. ADR documents.
13. Migration strategy.
14. Final recommendation.

---

# 23. Architecture Diagram — From Requirements to Decision 🎨

Here is the complete reasoning model.

```text
                  APPLICATION
                       |
                       v
                REQUIREMENTS
                       |
                       v
                  WORKLOAD
                       |
                       v
                DATA DOMAINS
                       |
                       v
               HARD CONSTRAINTS
                       |
                       v
              CANDIDATE DATABASES
                       |
                       v
             TECHNICAL EVALUATION
                       |
           +-----------+-----------+
           |           |           |
           v           v           v
       PERFORMANCE  RELIABILITY  SECURITY
           |           |           |
           +-----------+-----------+
                       |
                       v
                 COST ANALYSIS
                       |
                       v
                 RISK ANALYSIS
                       |
                       v
               ARCHITECTURE ADR
                       |
                       v
              IMPLEMENTATION PLAN
                       |
                       v
                VALIDATION
```

This is the complete L4 evaluation process.

---

# 24. Practical Laboratory — Build a Database Decision Engine 🧪

Now create a small tool that helps organise architecture decisions.

## Project Structure

```text
database-decision-engine/
│
├── README.md
│
├── requirements/
│   └── requirements.yaml
│
├── candidates/
│   ├── sqlite.yaml
│   ├── postgresql.yaml
│   └── mysql.yaml
│
├── scoring/
│   ├── weights.py
│   └── evaluator.py
│
├── reports/
│   └── decision-report.md
│
└── adr/
    └── ADR-001.md
```

## 24.1 Implement a Simple Weighted Evaluator

Create `evaluator.py`.

```python
criteria = {
    "security": 0.25,
    "reliability": 0.20,
    "performance": 0.20,
    "scalability": 0.15,
    "cost": 0.10,
    "operations": 0.10,
}

candidates = {
    "SQLite": {
        "security": 3,
        "reliability": 4,
        "performance": 4,
        "scalability": 2,
        "cost": 5,
        "operations": 5,
    },
    "PostgreSQL": {
        "security": 5,
        "reliability": 5,
        "performance": 4,
        "scalability": 5,
        "cost": 3,
        "operations": 3,
    },
    "MySQL": {
        "security": 4,
        "reliability": 4,
        "performance": 4,
        "scalability": 4,
        "cost": 4,
        "operations": 4,
    },
}


def calculate_score(candidate):
    total = 0

    for criterion, weight in criteria.items():
        score = candidate[criterion]
        total += score * weight

    return total


for name, candidate in candidates.items():
    print(name, calculate_score(candidate))
```

The values are illustrative.

A production decision engine should also validate:

- Weight totals.
- Score ranges.
- Missing criteria.
- Hard constraints.
- Evidence references.
- Confidence levels.

A weighted score without evidence is merely a number.

---

# 25. AKTU Examination Preparation 🎓

## Short Questions

1. Define database selection.
2. What are functional requirements?
3. What are non-functional requirements?
4. Define hard constraints.
5. What is a weighted decision matrix?
6. Define polyglot persistence.
7. What is a source of truth?
8. Define database migration.
9. What is vendor lock-in?
10. What is an Architecture Decision Record?
11. What is sensitivity analysis?
12. What is an outbox pattern?
13. What is a saga?
14. What is an exit strategy?
15. Why is evidence important in database selection?

## Long Questions

### Q1. Explain the database selection process.

Include:

- Requirement analysis.
- Workload profiling.
- Hard constraints.
- Candidate selection.
- Technical evaluation.
- Final decision.

### Q2. Explain the weighted decision matrix.

Include:

- Evaluation criteria.
- Weights.
- Scoring.
- Formula.
- Example.

### Q3. Explain polyglot persistence.

Include:

- Definition.
- Architecture.
- Advantages.
- Disadvantages.
- Use cases.

### Q4. Explain database migration strategies.

Include:

- Big-bang migration.
- Phased migration.
- Expand-and-contract.
- Validation.
- Rollback.

### Q5. Explain Architecture Decision Records.

Include:

- Purpose.
- Structure.
- Status.
- Context.
- Alternatives.
- Decision.
- Consequences.

---

# 26. GATE-Oriented Concept Checks 🧠

### Question 1

Which requirement must be satisfied before a candidate passes a mandatory database selection filter?

A. Soft preference  
B. Hard constraint  
C. Popularity score  
D. Personal opinion  

**Answer: B.**

### Question 2

Polyglot persistence means:

A. Using multiple programming languages in one application.  
B. Using multiple database technologies for different data requirements.  
C. Storing all data in a single database.  
D. Using only relational databases.

**Answer: B.**

### Question 3

An Architecture Decision Record primarily documents:

A. Source-code syntax.  
B. Reasons and consequences of architecture decisions.  
C. Database passwords.  
D. User interface design.

**Answer: B.**

### Question 4

Which pattern stores a business update and an event record in one database transaction before publishing the event asynchronously?

A. Singleton pattern  
B. Outbox pattern  
C. Factory pattern  
D. Observer pattern  

**Answer: B.**

### Question 5

Which strategy introduces compatible new structures before migrating usage and later removing obsolete structures?

A. Expand-and-contract  
B. Big-bang deletion  
C. Full database reset  
D. Unplanned migration  

**Answer: A.**

---

# 27. Knowledge Check — Database Architect Mode 🧩

Answer these independently.

1. What is database selection?
2. Differentiate functional and non-functional requirements.
3. Why should workload analysis happen before database selection?
4. What is a hard constraint?
5. Why should hard constraints be checked before weighted scoring?
6. Explain weighted decision matrices.
7. How are decision weights selected?
8. Why is sensitivity analysis important?
9. What is evidence confidence?
10. Define polyglot persistence.
11. Explain its advantages and disadvantages.
12. What is a source of truth?
13. What is the dual-write problem?
14. Explain the outbox pattern.
15. What is a saga?
16. Explain database migration.
17. Differentiate big-bang and phased migration.
18. What is expand-and-contract?
19. What is vendor lock-in?
20. Why is an exit strategy important?
21. What is an ADR?
22. Explain the structure of an ADR.
23. When should an ADR be reviewed?
24. How would you select a database for a local-first application?
25. How would you design a multi-database architecture for an AI learning platform?

---

# 28. Final Capstone Submission — Database Architecture Evaluation 🏆

Create the following repository:

```text
database-architecture-evaluation/
│
├── README.md
│
├── 01-requirements/
│   ├── functional-requirements.md
│   ├── non-functional-requirements.md
│   └── workload-profile.md
│
├── 02-candidate-analysis/
│   ├── candidate-shortlist.md
│   ├── hard-constraints.md
│   └── comparison.md
│
├── 03-performance/
│   └── benchmark-report.md
│
├── 04-reliability-security/
│   ├── reliability.md
│   ├── consistency.md
│   └── security.md
│
├── 05-cost-risk/
│   ├── tco.md
│   └── risk-register.md
│
├── 06-architecture/
│   ├── system-context.md
│   ├── data-ownership.md
│   ├── database-architecture.md
│   └── synchronisation-design.md
│
├── 07-decisions/
│   ├── ADR-001.md
│   └── ADR-002.md
│
├── 08-migration/
│   ├── migration-strategy.md
│   └── exit-strategy.md
│
└── 09-final-report/
    └── database-architecture-recommendation.md
```

## Acceptance Criteria

- [ ] Functional requirements documented.
- [ ] Non-functional requirements documented.
- [ ] Workload profile completed.
- [ ] Candidate shortlist justified.
- [ ] Hard constraints evaluated.
- [ ] Weighted decision matrix created.
- [ ] Sensitivity analysis performed.
- [ ] Evidence sources recorded.
- [ ] Performance evaluation completed.
- [ ] Reliability evaluated.
- [ ] Security evaluated.
- [ ] TCO estimated.
- [ ] Risks documented.
- [ ] Data ownership defined.
- [ ] Architecture diagram created.
- [ ] ADRs written.
- [ ] Migration strategy documented.
- [ ] Exit strategy documented.
- [ ] Final recommendation defended.

---

# 29. SQLite L4 — Complete Mastery Checklist 🏅

You have completed the L4 learning material when you can independently:

- [ ] Analyse an application workload.
- [ ] Identify functional requirements.
- [ ] Identify non-functional requirements.
- [ ] Establish hard constraints.
- [ ] Shortlist suitable databases.
- [ ] Compare database architectures.
- [ ] Design fair benchmarks.
- [ ] Interpret performance results.
- [ ] Evaluate scalability.
- [ ] Evaluate reliability.
- [ ] Analyse consistency requirements.
- [ ] Evaluate security.
- [ ] Estimate operational cost.
- [ ] Perform risk analysis.
- [ ] Build weighted decision matrices.
- [ ] Perform sensitivity analysis.
- [ ] Design polyglot persistence.
- [ ] Define data ownership.
- [ ] Explain distributed write problems.
- [ ] Plan database migrations.
- [ ] Create Architecture Decision Records.
- [ ] Defend architecture decisions with evidence.

---

# 30. L4 Final Examination — The Database Architect Challenge 🎓

Imagine you are given this problem:

A learning platform needs:

- Offline student learning.
- Centralised student accounts.
- Transaction-safe examination submissions.
- Searchable course content.
- AI-powered semantic retrieval.
- Long-term analytics.

Your task:

1. Identify the data domains.
2. Analyse their workloads.
3. Define hard constraints.
4. Shortlist candidate databases.
5. Compare database capabilities.
6. Design benchmark workloads.
7. Evaluate reliability.
8. Evaluate security.
9. Estimate cost.
10. Define authoritative data ownership.
11. Design synchronisation.
12. Create ADRs.
13. Propose the final architecture.

There is no universally correct answer.

Your answer is correct when it satisfies the stated requirements, uses sound evidence and explains its trade-offs.

---

# 31. L4 Completion — What Have We Achieved? 🎉

Let's review our complete L4 journey.

```text
SQLITE L4 — EVALUATE
          |
          +-- M01: Workload Analysis
          |       |
          |       v
          |   Understand what the
          |   application needs.
          |
          +-- M02: Architecture Comparison
          |       |
          |       v
          |   Understand how database
          |   technologies differ.
          |
          +-- M03: Benchmark Engineering
          |       |
          |       v
          |   Measure performance
          |   using evidence.
          |
          +-- M04: Reliability and Trade-Offs
          |       |
          |       v
          |   Evaluate security,
          |   consistency, recovery
          |   and cost.
          |
          +-- M05: Database Selection
                  |
                  v
              Make and document
              architecture decisions.
```

You have moved from understanding database internals to evaluating complete database architectures.

That is a major engineering milestone. 🥹

---

# 32. Knowledge Bridge — SQLite L5 Is Next 🌉

We have completed the L4 evaluation curriculum.

But evaluating a database and operating one in production are different responsibilities.

Imagine you selected SQLite for local storage and PostgreSQL for the cloud backend.

Now you must actually operate the system.

You need to:

- Deploy databases.
- Configure security.
- Manage backups.
- Monitor performance.
- Handle failures.
- Plan capacity.
- Maintain availability.
- Respond to incidents.
- Perform upgrades.
- Verify recovery.

This is where engineering decisions meet operational reality.

## Next Level — SQLite L5: Operate ⚙️

The five-module roadmap is:

1. Production Deployment, Configuration and Operational Architecture.
2. Security Hardening, Access Control and Data Protection.
3. Backup, Recovery, Disaster Recovery and Business Continuity.
4. Monitoring, Observability, Capacity Planning and Performance Operations.
5. Incident Response, Maintenance Automation and Production Operations Capstone.

---

# FINAL MESSAGE ❤️

Bhai, ek baat yaad rakhna. 🥹

A database engineer database choose nahi karta because:

- Everyone uses it.
- A YouTube video recommended it.
- It won a random benchmark.
- Its logo looks cool. 😂

A database engineer chooses technology because the evidence supports the decision.

**The best database is not the database with the most features; it is the database whose capabilities, limitations and operational costs fit the problem being solved.** 🧠

And remember:

**Understand the workload → evaluate the evidence → document the decision → validate the architecture.** 🚀
