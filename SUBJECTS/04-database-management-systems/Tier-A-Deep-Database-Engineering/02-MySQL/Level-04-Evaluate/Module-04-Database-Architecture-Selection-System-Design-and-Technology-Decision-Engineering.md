# MySQL L4 — Module 04 🏗️
# Database Architecture Selection, System Design and Technology Decision Engineering

> 🏛️ Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L4 — Evaluate  
>
> 📚 Module: 04 of 05  
>
> 🗄️ Primary Technology: MySQL  
>
> 🌐 Engineering Scope: Database architecture, technology selection, system design, workload-to-database mapping, reliability, scalability, security and architectural decision-making.

---

# 1. Welcome to the Database Architect's Room 🧠

Imagine a company approaches you.

They say:

"We are building an online education platform. We need to store student accounts, courses, payments, learning progress, discussion posts, search information and analytics."

They ask you one question:

**Which database should we use?** 🤔

You answer:

"MySQL."

They ask:

"Why?"

You say:

"Because it is popular."

Congratulations! 😂

You have just failed your first architecture interview.

Popularity alone is not an engineering justification.

A professional database architect must understand:

- What data will be stored?
- How will the data be accessed?
- How frequently will it change?
- How much data will exist?
- What consistency guarantees are required?
- How much downtime is acceptable?
- What security requirements exist?
- What will the system cost to operate?
- How will it grow?
- What happens when something fails?

Only after understanding these questions should you select technologies.

## 1.1 What is database architecture design?

Database architecture design is the process of deciding how data should be:

- Modelled.
- Stored.
- Accessed.
- Distributed.
- Protected.
- Replicated.
- Recovered.
- Monitored.
- Maintained.

It defines how database components work together to support an application.

## 1.2 The architect's responsibility

```text
             BUSINESS REQUIREMENTS
                       |
                       v
                DATA REQUIREMENTS
                       |
                       v
               WORKLOAD ANALYSIS
                       |
                       v
             DATABASE TECHNOLOGY
                       |
                       v
              ARCHITECTURE DESIGN
                       |
                       v
              SECURITY & RELIABILITY
                       |
                       v
              PERFORMANCE VALIDATION
                       |
                       v
               FINAL DECISION
```

Notice something important.

Database selection comes after understanding requirements.

Not before.

---

# 2. Database Architecture Is Not Just Choosing a Database 🧩

Imagine constructing a house.

Would you only choose bricks?

No.

You also need:

- Foundation.
- Walls.
- Electrical wiring.
- Plumbing.
- Doors.
- Windows.
- Security.
- Maintenance.

Similarly, a database architecture includes more than the database engine.

It includes:

| Component | Responsibility |
|---|---|
| Application | Generates database requests |
| Database engine | Stores and processes data |
| Data model | Defines data structure |
| Connection pool | Manages database connections |
| Cache | Reduces repeated expensive operations |
| Replication | Maintains additional data copies |
| Backup system | Protects recoverability |
| Monitoring | Detects problems |
| Security | Protects access and data |
| Migration system | Evolves database structures |
| Recovery system | Restores service after failures |

## 2.1 Complete architecture example

```text
                   USERS
                     |
                     v
               WEB / MOBILE
                  CLIENTS
                     |
                     v
               API BACKEND
                     |
          +----------+----------+
          |                     |
          v                     v
      CACHE LAYER          APPLICATION
          |                SERVICES
          |                     |
          +----------+----------+
                     |
                     v
               CONNECTION POOL
                     |
                     v
              DATABASE ROUTING
                     |
          +----------+----------+
          |                     |
          v                     v
       PRIMARY                REPLICA
          |                     ^
          |                     |
          +---- REPLICATION ----+
          |
          v
       BACKUPS
          |
          v
     RECOVERY SYSTEM

       MONITORING OBSERVES
       ALL IMPORTANT LAYERS
```

This is a conceptual architecture.

Real systems may use fewer or more components.

The important lesson is that database architecture must be evaluated as part of the complete application.

---

# 3. Start With Requirements Engineering 📋

Before designing an architecture, collect requirements.

Requirements are the foundation of engineering decisions.

There are two major categories.

## 3.1 Functional requirements

Functional requirements describe what the system must do.

Example: an education platform.

| Requirement ID | Requirement |
|---|---|
| FR-01 | Register students |
| FR-02 | Authenticate users |
| FR-03 | Store courses |
| FR-04 | Enrol students |
| FR-05 | Record quiz attempts |
| FR-06 | Store learning progress |
| FR-07 | Search learning content |
| FR-08 | Generate analytics |

These requirements describe system behaviour.

## 3.2 Non-functional requirements

Non-functional requirements describe how well the system must operate.

Examples:

- Performance.
- Availability.
- Scalability.
- Security.
- Reliability.
- Recoverability.
- Maintainability.
- Cost efficiency.

Example:

| Requirement ID | Requirement |
|---|---|
| NFR-01 | Login requests must respond within the agreed latency objective |
| NFR-02 | The system must protect personal information |
| NFR-03 | The database must support recovery after failure |
| NFR-04 | The architecture must support future growth |
| NFR-05 | Critical transactions must preserve business invariants |

Notice that we have not selected MySQL yet.

We are still defining the problem.

---

# 4. Turn Requirements Into Measurable Objectives 🎯

A requirement such as "the database must be fast" is incomplete.

Fast compared with what?

For which operation?

Under what workload?

Instead, define measurable objectives.

### Example

```text
WEAK REQUIREMENT

"The database should be fast."


ENGINEERING REQUIREMENT

"95% of course retrieval requests should
complete within the agreed response-time
objective under the specified workload."
```

## 4.1 Important performance objectives

| Metric | Meaning |
|---|---|
| p50 latency | Median response time |
| p95 latency | 95th-percentile response time |
| p99 latency | 99th-percentile response time |
| Throughput | Completed operations per second |
| Error rate | Failed operations relative to total |
| Availability | Proportion of time the service is usable |
| Recovery time | Time required to restore service |

## 4.2 Availability example

Suppose a service is available for 99.9% of a 30-day month.

The unavailable fraction is:

\[
1 - 0.999 = 0.001
\]

Assuming a 30-day month:

\[
30 \times 24 \times 60 = 43200\ minutes
\]

Expected unavailable time:

\[
43200 \times 0.001 = 43.2\ minutes
\]

Therefore, 99.9% availability corresponds to approximately 43.2 minutes of unavailable time in a 30-day month.

This is an illustrative calculation, not a promise of actual service availability.

---

# 5. Workload Analysis — Understand the Application's Behaviour 🔬

A database should be selected according to its workload.

Let's imagine three applications.

### Application A — Banking

- Account balances.
- Transfers.
- Payment records.
- Strict transaction requirements.

### Application B — Social Network

- User profiles.
- Posts.
- Comments.
- Reactions.
- Feeds.

### Application C — Analytics Platform

- Large datasets.
- Aggregations.
- Historical analysis.
- Reporting.

Would you automatically choose the same database architecture for all three?

No.

Their workloads differ.

## 5.1 Workload characteristics

A proper workload specification should describe:

1. Read/write ratio.
2. Query complexity.
3. Transaction boundaries.
4. Dataset size.
5. Data growth.
6. Access distribution.
7. Concurrency.
8. Geographic distribution.
9. Data freshness requirements.
10. Peak traffic behaviour.

## 5.2 Workload classification

| Workload | Typical behaviour |
|---|---|
| OLTP | Frequent short transactions |
| OLAP | Analytical queries over larger datasets |
| HTAP | Combination of transactional and analytical processing |
| Read-heavy | More reads than writes |
| Write-heavy | More writes than reads |
| Mixed | Both reads and writes |
| Time-series | Time-oriented event data |
| Search | Text retrieval and relevance |
| Graph | Relationship traversal |
| Vector | Similarity search over embeddings |

## 5.3 Workload-to-technology thinking

```text
                  WORKLOAD
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
   TRANSACTIONAL   ANALYTICAL    RELATIONSHIPS
       |              |              |
       v              v              v
    MYSQL          CLICKHOUSE       NEO4J
       |
       |
       +---- OTHER SPECIALISED DATA
                    |
             VECTOR / CACHE /
             SEARCH / TIME SERIES
```

This is a simplified mapping.

A real architecture must validate each technology against the actual requirements.

---

# 6. Database Families and Their Architectural Roles 🗺️

Let's build a mental map of database families.

## 6.1 Relational databases

Examples:

- MySQL.
- PostgreSQL.
- SQLite.
- Oracle Database.
- Microsoft SQL Server.

They are useful when structured relationships, constraints and transactional operations are important.

Typical data:

```text
STUDENT
  |
  +---- ENROLMENT
             |
             +---- COURSE
```

## 6.2 Document databases

Examples:

- MongoDB.
- CouchDB.

They store document-oriented data.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "courses": [
    {
      "course_id": 1,
      "title": "Database Engineering"
    }
  ]
}
```

Useful when document-oriented access patterns are appropriate.

## 6.3 Key-value databases

Examples:

- Redis.
- DynamoDB.
- Valkey.

Conceptually:

```text
KEY                 VALUE

user:101            Student information
session:abc         Session information
cache:course:10     Course information
```

Useful for fast key-based access, caching and specific application state workloads.

## 6.4 Wide-column databases

Examples:

- Cassandra.
- ScyllaDB.
- HBase.

Useful for specific high-scale, distributed data access patterns.

Their data modelling is often driven by query patterns.

## 6.5 Graph databases

Example:

- Neo4j.

Useful when relationships and traversals are central to the problem.

```text
AMAN
 |
 +---- FRIEND_OF ----> RAHUL
 |
 +---- ENROLLED_IN --> DATABASE COURSE
```

## 6.6 Vector databases

Examples:

- Qdrant.
- Milvus.

Useful for vector similarity retrieval.

Typical applications:

- Semantic search.
- Retrieval-augmented generation.
- Similarity-based recommendation.

## 6.7 Analytical databases

Examples:

- ClickHouse.
- DuckDB.
- Snowflake.
- BigQuery.

Useful for analytical workloads involving large scans and aggregations.

## 6.8 Search engines

Example:

- Elasticsearch.

Useful for full-text search, filtering and relevance-oriented retrieval.

It is not automatically a replacement for a transactional source of truth.

---

# 7. Single Database Versus Polyglot Persistence ⚖️

Now comes an important architecture decision.

Should your application use one database or multiple database technologies?

## 7.1 Single-database architecture

Imagine using MySQL for:

- Students.
- Courses.
- Enrolments.
- Payments.
- Learning progress.

```text
               APPLICATION
                    |
                    v
                  MYSQL
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
     STUDENTS    COURSES     ENROLMENTS
```

### Advantages

- Simpler architecture.
- Fewer operational tools.
- Easier data governance.
- Easier transactional boundaries.
- Lower infrastructure complexity.

### Limitations

- Specialised workloads may need additional optimisation.
- Analytical queries may compete with transactional workloads.
- Some search or vector operations may not be ideal for the chosen system.

## 7.2 Polyglot persistence

Polyglot persistence means using different database technologies for different data requirements.

```text
                  APPLICATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
        MYSQL        REDIS       QDRANT
          |            |            |
          v            v            v
     TRANSACTIONS    CACHE       VECTORS
```

### Advantages

- Specialised workload handling.
- Independent scaling.
- Technology flexibility.

### Disadvantages

- More infrastructure.
- More monitoring.
- More security boundaries.
- Data synchronisation complexity.
- More backups and recovery procedures.
- Additional operational cost.

## 7.3 The architectural rule

Do not add a second database unless you can explain:

1. Which problem it solves.
2. Why the existing database is insufficient.
3. What new complexity it introduces.
4. How data consistency will be maintained.
5. How the new system will be operated.

More databases do not automatically mean better architecture.

---

# 8. Source of Truth — Decide Who Owns the Real Data 🏛️

Imagine a student's learning progress exists in two places.

- MySQL.
- Redis.

Which one contains the authoritative value?

You must define ownership.

The authoritative system is commonly called the source of truth.

## 8.1 Example

```text
             STUDENT PROGRESS
                    |
                    v
                   MYSQL
               SOURCE OF TRUTH
                    |
                    v
              CACHE UPDATE
                    |
                    v
                  REDIS
              DERIVED DATA
```

In this design:

- MySQL owns the authoritative progress record.
- Redis stores a derived or cached representation.

If Redis loses its data, the application can reconstruct the cache from MySQL.

This is one possible architecture.

## 8.2 Why ownership matters

Without clear ownership:

- Updates can conflict.
- Systems may disagree.
- Recovery becomes confusing.
- Duplicate data can become difficult to reconcile.

Every important data entity should have a clear ownership model.

---

# 9. Data Modelling — Architecture Begins With Data 🧱

Before selecting a database, understand the entities and relationships.

Consider a university.

Entities:

- Student.
- Course.
- Department.
- Enrolment.
- Quiz.
- Quiz Attempt.

## 9.1 Entity relationship model

```text
+-----------+
| STUDENT   |
+-----------+
| student_id|
| name      |
| email     |
+-----------+
      |
      | 1
      |
      | N
+-----------+
| ENROLMENT |
+-----------+
| enrol_id  |
| student_id|
| course_id |
+-----------+
      |
      | N
      |
      | 1
+-----------+
| COURSE    |
+-----------+
| course_id |
| title     |
+-----------+
```

One student may have multiple enrolments.

One course may have multiple enrolments.

Therefore, enrolment connects students and courses.

## 9.2 Why modelling matters

Poor modelling can create:

- Duplicate data.
- Update anomalies.
- Inconsistent relationships.
- Unnecessary joins.
- Difficult migrations.
- Integrity problems.

A database architecture cannot compensate for fundamentally poor data modelling.

## 9.3 Normalisation and denormalisation

Normalisation helps reduce unwanted duplication and update anomalies.

Denormalisation may improve particular read patterns but introduces consistency and maintenance costs.

Use denormalisation only when there is a justified access-pattern requirement.

---

# 10. Transaction Boundaries — Where Must Atomicity Apply? 🔐

Imagine a student enrols in a course.

Two changes must happen:

1. Create enrolment.
2. Decrease available seats.

What happens if only one succeeds?

The system may become inconsistent.

The operations should be placed within an appropriate transaction boundary.

```text
             ENROLMENT REQUEST
                     |
                     v
               BEGIN TRANSACTION
                     |
          +----------+----------+
          |                     |
          v                     v
     CREATE ENROLMENT     DECREASE SEATS
          |                     |
          +----------+----------+
                     |
                     v
                   COMMIT
```

If a required operation fails, rollback may be necessary.

## 10.1 MySQL example

```sql
START TRANSACTION;

INSERT INTO enrolments (
    student_id,
    course_id
)
VALUES (
    101,
    501
);

UPDATE courses
SET available_seats = available_seats - 1
WHERE course_id = 501
  AND available_seats > 0;

COMMIT;
```

Important: this simplified example is not yet a complete concurrency-safe enrolment implementation.

A production implementation must verify that the UPDATE affected one row, handle duplicate enrolments, and rollback if the seat reservation fails.

The transaction boundary should preserve the business invariant.

---

# 11. Data Ownership Across Services 🧩

Imagine a large system with separate services.

```text
        USER SERVICE
             |
             v
        USER DATABASE


        COURSE SERVICE
             |
             v
       COURSE DATABASE


        PAYMENT SERVICE
             |
             v
       PAYMENT DATABASE
```

Each service may own its own data.

This is often associated with database-per-service architecture.

## 11.1 Why use separate ownership?

- Independent service development.
- Independent scaling.
- Clear data boundaries.
- Reduced direct coupling.

## 11.2 What becomes harder?

Suppose a report needs:

- Student information.
- Course information.
- Payment information.

These records live in separate databases.

A traditional SQL join across one database is no longer straightforward.

You may need:

- API composition.
- Event-driven synchronisation.
- Reporting projections.
- Data warehouse pipelines.

## 11.3 Important lesson

Separating databases can improve service autonomy but makes cross-service data consistency and reporting more complicated.

---

# 12. CQRS — Separate Read and Write Models 📖

CQRS stands for Command Query Responsibility Segregation.

It separates the model used to perform writes from the model used to serve reads.

Imagine an application where course enrolment writes are transactional, but dashboards require complex read queries.

```text
                APPLICATION
                     |
             +-------+-------+
             |               |
             v               v
          COMMANDS         QUERIES
             |               |
             v               v
         WRITE MODEL      READ MODEL
             |               |
             v               v
       TRANSACTION DB    READ STORE
             |
             v
           EVENTS
             |
             v
       READ MODEL UPDATE
```

## 12.1 Commands

Commands request changes.

Examples:

- Create enrolment.
- Update profile.
- Submit quiz.

## 12.2 Queries

Queries retrieve information.

Examples:

- Show course catalogue.
- Display student progress.
- Generate dashboard.

## 12.3 Advantages

- Read and write models can be optimised independently.
- Complex read models can be built.
- Scaling strategies can differ.

## 12.4 Challenges

- More components.
- Event processing.
- Synchronisation.
- Eventual consistency.
- Duplicate message handling.
- Recovery complexity.

CQRS is not necessary for every application.

A conventional CRUD architecture is often sufficient.

---

# 13. Event-Driven Architecture and Database Synchronisation 📡

Imagine a student completes a lesson.

The transactional database records the event.

Other services need to react:

- Analytics updates progress statistics.
- Notification service sends a message.
- Recommendation service updates learning signals.

An event-driven architecture can help.

```text
              MYSQL DATABASE
                     |
                     v
                  EVENT
                     |
                     v
               MESSAGE BROKER
                     |
          +----------+----------+
          |          |          |
          v          v          v
       ANALYTICS  NOTIFICATION  SEARCH
```

## 13.1 Eventual consistency

These services may update at different times.

For example:

- MySQL records completion immediately.
- Analytics updates a little later.
- Search indexing happens afterwards.

The system may temporarily contain different representations.

This is acceptable only when the application requirements permit it.

## 13.2 Transactional outbox

The transactional outbox pattern helps ensure that a database update and the intent to publish an event are recorded atomically in the same local database transaction.

Conceptually:

```text
           DATABASE TRANSACTION
                    |
          +---------+---------+
          |                   |
          v                   v
       BUSINESS            OUTBOX
        RECORD             RECORD
          |                   |
          +---------+---------+
                    |
                  COMMIT
                    |
                    v
             OUTBOX PUBLISHER
                    |
                    v
               MESSAGE BROKER
```

The publisher sends pending outbox events.

Consumers should be idempotent because messages may be delivered more than once.

The outbox pattern does not magically guarantee exactly-once processing across all components.

---

# 14. Cache Architecture — When Should We Use Redis? ⚡

Imagine 10,000 students repeatedly request the same course details.

Without caching:

```text
REQUEST
   |
   v
MYSQL QUERY
   |
   v
RESULT
```

With caching:

```text
REQUEST
   |
   v
REDIS CACHE
   |
   +---- HIT ----> RETURN DATA
   |
   +---- MISS ---> MYSQL
                     |
                     v
                 UPDATE CACHE
```

## 14.1 Cache-aside pattern

A common strategy:

1. Application checks cache.
2. If data exists, return it.
3. Otherwise, read from database.
4. Store the result in cache.
5. Return the result.

## 14.2 Cache invalidation

Suppose a course title changes.

Redis still contains the old title.

Now the cache is stale.

You need an invalidation or update strategy.

Possible approaches:

- Delete the cache entry.
- Update the cache.
- Use short expiration times.
- Use versioned cache keys.
- Use event-driven invalidation.

## 14.3 Cache consistency

Caching introduces a second representation of data.

The application must define:

- How stale data may become.
- How cache entries expire.
- What happens when cache is unavailable.
- Whether the database remains authoritative.

A cache should not silently become the source of truth unless the architecture explicitly intends that.

---

# 15. Database Security Architecture 🔐

Database architecture must include security from the beginning.

Security is not a final decorative feature.

## 15.1 Authentication

Authentication answers:

"Who are you?"

Examples:

- Database username/password.
- Certificate-based authentication.
- Supported identity integrations.

## 15.2 Authorisation

Authorisation answers:

"What are you allowed to do?"

Example:

```text
APPLICATION USER
      |
      +---- SELECT students
      |
      +---- INSERT enrolments
      |
      +---- NO DROP DATABASE
```

Apply least privilege.

## 15.3 Network security

Important practices:

- Restrict network exposure.
- Use TLS where appropriate.
- Avoid exposing database ports publicly without need.
- Restrict access to trusted application hosts.
- Use private networking where available.

## 15.4 Data protection

Protect:

- Credentials.
- Personal information.
- Payment-related data.
- Sensitive application records.

Use encryption and appropriate access controls.

## 15.5 Secret management

Do not place production database passwords directly in source code.

Use an appropriate secret-management mechanism.

## 15.6 Backup security

Backups contain valuable data.

Protect them with:

- Access controls.
- Encryption.
- Retention policies.
- Secure storage.
- Recovery testing.

A secure production database with publicly exposed backups is still an insecure system.

---

# 16. Availability and Disaster Recovery 🛟

Imagine your database server fails.

What happens?

A good architecture defines the recovery process before the failure occurs.

## 16.1 Availability architecture

Possible components:

- Primary database.
- Replicas.
- Failover automation.
- Health checks.
- Monitoring.
- Backup systems.

## 16.2 RPO — Recovery Point Objective

RPO describes the maximum acceptable data-loss window measured in time.

Example:

If the RPO is five minutes, the recovery strategy must aim to limit potential data loss to five minutes under the defined failure scenario.

## 16.3 RTO — Recovery Time Objective

RTO describes the target maximum time to restore service after a disruption.

Example:

If the RTO is one hour, the recovery process should aim to restore service within one hour.

## 16.4 RPO versus RTO

| Metric | Question |
|---|---|
| RPO | How much recent data can we afford to lose? |
| RTO | How long can the service remain unavailable? |

## 16.5 Recovery architecture

```text
               PRIMARY DATABASE
                      |
           +----------+----------+
           |                     |
           v                     v
        REPLICA                BACKUP
           |                     |
           v                     v
       FAILOVER              RESTORE
           |                     |
           +----------+----------+
                      |
                      v
                RECOVERED SERVICE
```

Replication and backup solve different problems.

A replica can replicate accidental deletion.

A backup may allow recovery to an earlier valid state.

Both are important.

---

# 17. Capacity Planning — Design for Growth 📈

Imagine your application currently has 1,000 users.

Next year it may have 100,000 users.

You need to estimate future requirements.

This is capacity planning.

## 17.1 What should you estimate?

- Data growth.
- Request volume.
- Concurrent users.
- Storage requirements.
- CPU demand.
- Memory demand.
- Network traffic.
- Backup volume.
- Replication traffic.

## 17.2 Storage estimation

Suppose:

- Current data volume = 100 GB.
- Monthly growth = 10 GB.

After 12 months:

\[
Future\ Data = 100 + (10 \times 12)
\]

\[
=220\ GB
\]

This is a simple linear estimate.

Real growth may be non-linear.

## 17.3 Add operational overhead

Storage planning must consider:

- Indexes.
- Transaction logs.
- Temporary files.
- Binary logs.
- Backups.
- Replicas.
- Retained historical data.

Do not plan storage based only on the size of the logical table data.

---

# 18. Technology Selection — The Decision Framework 🎯

Now we reach the central part of the module.

How should you select a database?

Use a structured decision process.

## 18.1 Step 1 — Identify hard requirements

Some requirements are mandatory.

Examples:

- Required consistency guarantee.
- Data residency.
- Supported transaction model.
- Required availability.
- Security restrictions.

A technology that fails a mandatory requirement should not win because it has a better weighted score elsewhere.

## 18.2 Step 2 — Identify workload characteristics

Document:

- Read/write ratio.
- Query complexity.
- Dataset size.
- Growth.
- Concurrency.
- Geographic requirements.

## 18.3 Step 3 — Identify candidate technologies

Example candidates:

- MySQL.
- PostgreSQL.
- MongoDB.
- Redis.
- Cassandra.
- ClickHouse.

## 18.4 Step 4 — Evaluate candidates

Compare:

- Functional fit.
- Performance.
- Consistency.
- Scalability.
- Reliability.
- Security.
- Cost.
- Operational complexity.

## 18.5 Step 5 — Run experiments

Use representative benchmarks and realistic application tests.

## 18.6 Step 6 — Document the decision

Create an Architecture Decision Record.

---

# 19. Weighted Decision Matrix — Compare Technologies Objectively ⚖️

A weighted decision matrix assigns importance to evaluation criteria.

Imagine you are selecting a transactional database.

You define:

| Criterion | Weight |
|---|---:|
| Transaction support | 25% |
| Performance | 20% |
| Reliability | 20% |
| Operational simplicity | 15% |
| Security | 10% |
| Cost | 10% |

Total:

\[
25+20+20+15+10+10=100\%
\]

Now assign candidate scores.

For illustration, use a 1–5 scoring scale.

### Hypothetical example

| Criterion | Weight | MySQL score | PostgreSQL score |
|---|---:|---:|---:|
| Transaction support | 25 | 5 | 5 |
| Performance | 20 | 4 | 4 |
| Reliability | 20 | 4 | 5 |
| Operational simplicity | 15 | 5 | 4 |
| Security | 10 | 4 | 5 |
| Cost | 10 | 5 | 5 |

Weighted score formula:

\[
Final\ Score = \sum (Weight \times Rating)
\]

Using decimal weights:

### MySQL

\[
(0.25 \times 5)+(0.20 \times 4)
\]

\[
+(0.20 \times 4)+(0.15 \times 5)
\]

\[
+(0.10 \times 4)+(0.10 \times 5)
\]

\[
=4.45
\]

### PostgreSQL

\[
(0.25 \times 5)+(0.20 \times 4)
\]

\[
+(0.20 \times 5)+(0.15 \times 4)
\]

\[
+(0.10 \times 5)+(0.10 \times 5)
\]

\[
=4.60
\]

In this hypothetical example, PostgreSQL receives a higher weighted score.

**These scores are illustrative assumptions, not measured product rankings.**

A real evaluation must justify every score using evidence.

## 19.1 Limitations of weighted matrices

- Weights can be subjective.
- Scores can hide uncertainty.
- One mandatory requirement may be incorrectly treated as a weighted preference.
- Different reviewers may score differently.

Use a weighted matrix as a decision aid, not as a replacement for engineering judgement.

---

# 20. Total Cost of Ownership — The Real Cost of a Database 💰

Imagine Database A is free to download.

Database B requires a paid service.

Does that automatically make Database A cheaper?

No.

You must consider total cost of ownership.

TCO includes more than licensing.

## 20.1 Cost categories

| Cost | Example |
|---|---|
| Infrastructure | CPU, RAM, storage |
| Licensing | Commercial licence or subscription |
| Operations | DBA and engineering time |
| Backup | Storage and backup services |
| Monitoring | Observability infrastructure |
| Security | Auditing and protection |
| Migration | Data and application migration |
| Training | Team learning |
| Downtime | Business impact of outages |
| Scaling | Future infrastructure expansion |

## 20.2 Example

Suppose a database is free but requires substantial operational effort.

Another option costs money but provides managed backups and operational tooling.

The cheaper option depends on the complete cost structure.

## 20.3 Operational complexity is a cost

Every additional database technology introduces:

- More configuration.
- More monitoring.
- More failure modes.
- More security requirements.
- More team knowledge requirements.

This is why polyglot persistence must be justified.

---

# 21. Vendor Lock-In and Exit Strategy 🚪

Imagine your application depends heavily on a managed database provider.

Later, you want to migrate.

What happens?

You may encounter:

- Proprietary SQL features.
- Provider-specific APIs.
- Different data types.
- Different replication mechanisms.
- Different backup formats.
- Different authentication models.

This is vendor lock-in.

## 21.1 How to reduce migration risk

- Document provider-specific dependencies.
- Use portable interfaces where reasonable.
- Maintain tested export procedures.
- Validate data conversion.
- Keep application coupling controlled.
- Test restore and migration paths.
- Maintain an exit strategy.

Do not pursue portability at any cost.

Sometimes using a specialised provider feature is the right engineering decision.

The important part is understanding and accepting the dependency.

---

# 22. Architecture Diagrams — Communicate Your Design Visually 🎨

Professional engineers do not communicate architecture only through paragraphs.

They use diagrams.

Three useful diagram types are:

## 22.1 System context diagram

Shows the system and its external actors.

```text
             STUDENT
                |
                v
         +---------------+
         |    DHritii    |
         |   PLATFORM    |
         +---------------+
          |      |      |
          v      v      v
        PAYMENT  EMAIL  AI SERVICE
```

## 22.2 Container diagram

Shows major application components.

```text
              DHritii PLATFORM
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
    WEB APP       API SERVER    WORKER
       |             |             |
       +-------------+-------------+
                     |
                     v
                DATA LAYER
```

## 22.3 Data-flow diagram

Shows how information moves.

```text
STUDENT
   |
   v
API REQUEST
   |
   v
VALIDATION
   |
   v
DATABASE TRANSACTION
   |
   v
EVENT CREATION
   |
   v
MESSAGE PROCESSING
   |
   v
ANALYTICS UPDATE
```

Diagrams should describe the actual intended architecture.

Do not draw components that have not been justified.

---

# 23. Architecture Decision Records — Document the Why 📝

An Architecture Decision Record, or ADR, captures an important technical decision.

It prevents teams from forgetting why an architecture was selected.

## 23.1 ADR structure

```text
ADR-001

TITLE:
Primary Transactional Database

STATUS:
Proposed

CONTEXT:
What problem are we solving?

DECISION:
What are we choosing?

ALTERNATIVES:
What else was considered?

RATIONALE:
Why was this option selected?

CONSEQUENCES:
What benefits and costs are expected?

RISKS:
What can go wrong?

VALIDATION:
How will we verify the decision?
```

## 23.2 Example

### ADR-001 — Select a transactional database

**Context:** The platform requires student accounts, enrolments, payments and learning progress.

**Decision:** Use a relational database as the primary transactional store.

**Alternatives:** MySQL and PostgreSQL.

**Rationale:** Both support relational constraints and transactional workloads. The final choice should be based on feature requirements, existing team capabilities, operational environment and representative testing.

**Consequences:** A relational source of truth provides clear transaction boundaries. Some specialised search or analytics workloads may require additional systems later.

**Risks:** Poor indexing, unbounded growth, insufficient backup testing and connection exhaustion.

**Validation:** Benchmark representative transactions, test recovery and verify the required integrity constraints.

---

# 24. System Design Review — Questions an Architect Must Ask 🧠

Before approving a database architecture, ask:

### Data questions

- What are the main entities?
- Which records are authoritative?
- Which data can be derived?
- What are the retention requirements?

### Performance questions

- What are the dominant queries?
- What is the expected workload?
- What are the latency objectives?
- Where are the likely bottlenecks?

### Consistency questions

- Which operations require strong guarantees?
- Can some data be eventually consistent?
- How are duplicate requests handled?

### Reliability questions

- What happens when the primary fails?
- What are the RPO and RTO?
- How are backups validated?
- Is failover tested?

### Security questions

- Who can access the database?
- Are privileges restricted?
- Are secrets protected?
- Is sensitive data encrypted appropriately?

### Operational questions

- Who maintains the database?
- How is it monitored?
- How are schema migrations performed?
- What happens when storage is full?

### Financial questions

- What is the infrastructure cost?
- What is the operational cost?
- What are the migration costs?
- What is the expected growth?

If these questions cannot be answered, the architecture is not ready for approval.

---

# 25. Practical Lab 01 — Design a University Database Architecture 🧪

## Objective

Design an architecture for a university platform.

### Functional requirements

- Student registration.
- Course management.
- Enrolment.
- Quiz attempts.
- Learning progress.
- Analytics.

### Your tasks

1. Identify entities.
2. Define relationships.
3. Identify transactional operations.
4. Define read-heavy operations.
5. Define analytical operations.
6. Select the primary database.
7. Decide whether caching is needed.
8. Define backup requirements.

### Deliverable

Create a system architecture diagram and a written rationale.

---

# 26. Practical Lab 02 — Single Database or Polyglot Persistence? 🧪

Evaluate two architectures.

### Architecture A

```text
APPLICATION
    |
    v
  MYSQL
```

### Architecture B

```text
             APPLICATION
                  |
       +----------+----------+
       |          |          |
       v          v          v
     MYSQL      REDIS     QDRANT
```

Evaluate:

- Functional fit.
- Complexity.
- Performance.
- Consistency.
- Cost.
- Operations.
- Recovery.

Write down what additional problem Architecture B solves.

If you cannot identify a real requirement, Architecture A may be preferable.

---

# 27. Practical Lab 03 — Create a Technology Decision Matrix 🧪

Choose two relational database candidates.

Define your own criteria and weights.

Use:

- Transactional requirements.
- Performance.
- Reliability.
- Security.
- Operational complexity.
- Cost.

Score candidates using documented evidence.

Mark unsupported assumptions explicitly.

### Deliverable

A technology evaluation matrix with a written conclusion.

---

# 28. Practical Lab 04 — Design a Reliability Architecture 🧪

Design a database architecture with:

- Primary database.
- Replica.
- Backup system.
- Monitoring.
- Recovery process.

Answer:

1. What happens if the primary fails?
2. How is failover performed?
3. What happens if replication lags?
4. How is accidental deletion recovered?
5. How are backups verified?
6. How are RPO and RTO validated?

### Deliverable

A recovery architecture diagram and failure-response document.

---

# 29. Practical Lab 05 — Write an Architecture Decision Record 🧪

Create three ADRs.

### ADR 001

Primary database selection.

### ADR 002

Caching decision.

### ADR 003

Replication and recovery strategy.

Each ADR should include:

- Context.
- Requirements.
- Alternatives.
- Decision.
- Rationale.
- Trade-offs.
- Risks.
- Validation method.

These documents will become useful portfolio evidence.

---

# 30. Advanced Engineering Challenge — Design DHritii's Data Architecture 🚀

Now combine everything.

Imagine DHritii grows into a large learning platform.

It contains:

- User accounts.
- Courses.
- Learning progress.
- Quiz results.
- Payments.
- Search.
- AI-generated learning content.
- Semantic memory.
- Analytics.
- Notifications.

Your task is to design a complete data architecture.

## Required decisions

### 1. Primary transactional store

Which database owns the critical business records?

### 2. Cache architecture

Which information can be cached?

### 3. Search architecture

Does the application require a specialised search engine?

### 4. Vector architecture

Should vector search use PostgreSQL with pgvector or a dedicated vector database?

### 5. Analytics architecture

Should analytical queries share the transactional database?

### 6. Event architecture

How should learning events reach analytics and other services?

### 7. Replication architecture

Which operations can use replicas?

### 8. Security architecture

How will users, services and administrators be authorised?

### 9. Recovery architecture

How will data and service availability be restored?

### 10. Future scaling

At what measured threshold would you introduce additional infrastructure?

## Expected deliverables

```text
DHritii Architecture Project
|
+-- system-context.md
|
+-- workload-analysis.md
|
+-- data-model.md
|
+-- database-selection.md
|
+-- architecture-diagram.md
|
+-- security-design.md
|
+-- recovery-design.md
|
+-- ADR/
|   |
|   +-- ADR-001.md
|   +-- ADR-002.md
|   +-- ADR-003.md
|
+-- validation-plan.md
```

This is a conceptual project structure.

The goal is to develop a defensible architecture, not to deploy every possible database.

---

# 31. Common Architecture Mistakes 🚨

| Mistake | Better approach |
|---|---|
| Selecting a database because it is popular | Start with requirements |
| Adding multiple databases immediately | Prove the need first |
| Ignoring workload patterns | Model actual operations |
| Treating cache as authoritative accidentally | Define data ownership |
| Ignoring replica lag | Design consistency-aware routing |
| Sharding too early | Optimise and measure first |
| Ignoring backup restoration | Test recovery regularly |
| Using one benchmark as universal proof | Validate representative workloads |
| Ignoring operational complexity | Include TCO |
| Failing to document decisions | Maintain ADRs |
| Ignoring application boundaries | Design data ownership |
| Treating diagrams as implementation | Validate the actual system |

---

# 32. AKTU and GATE Preparation 🎓

## Important theory questions

1. Define database architecture.
2. Differentiate functional and non-functional requirements.
3. Explain workload analysis.
4. Differentiate OLTP and OLAP.
5. Explain polyglot persistence.
6. What is a source of truth?
7. Explain database-per-service architecture.
8. What is CQRS?
9. Explain event-driven architecture.
10. What is the transactional outbox pattern?
11. Explain cache-aside architecture.
12. What is cache invalidation?
13. Explain RPO and RTO.
14. Define total cost of ownership.
15. What is vendor lock-in?
16. Explain weighted decision matrices.
17. What is an Architecture Decision Record?
18. Explain capacity planning.
19. Why are data ownership boundaries important?
20. Why should architecture be workload-driven?

## Numerical practice

### Question 1 — Availability

A system has 99.95% availability over a 30-day month.

Calculate expected unavailable time.

\[
Unavailable\ Fraction = 1 - 0.9995
\]

\[
=0.0005
\]

\[
Total\ Minutes = 30 \times 24 \times 60
\]

\[
=43200
\]

\[
Downtime = 43200 \times 0.0005
\]

\[
=21.6\ minutes
\]

### Question 2 — Storage growth

A database contains 200 GB of data.

Its estimated growth is 15 GB monthly.

Calculate the estimated size after 12 months.

\[
Future\ Size = 200+(15\times12)
\]

\[
=380\ GB
\]

### Question 3 — Weighted evaluation

Three criteria have weights:

- Performance: 40%.
- Reliability: 35%.
- Cost: 25%.

A candidate receives:

- Performance: 4.
- Reliability: 5.
- Cost: 3.

Calculate:

\[
(0.40\times4)+(0.35\times5)+(0.25\times3)
\]

\[
=1.60+1.75+0.75
\]

\[
=4.10
\]

Final weighted score: 4.10 out of 5.

---

# 33. Module 04 Mastery Checklist 🏆

## Requirements engineering

- [ ] Identify functional requirements.
- [ ] Identify non-functional requirements.
- [ ] Convert vague requirements into measurable objectives.
- [ ] Analyse workload characteristics.
- [ ] Identify mandatory architecture constraints.

## Database architecture

- [ ] Understand relational architecture.
- [ ] Understand document architecture.
- [ ] Understand key-value architecture.
- [ ] Understand graph architecture.
- [ ] Understand vector architecture.
- [ ] Understand analytical architecture.
- [ ] Evaluate single-database architecture.
- [ ] Evaluate polyglot persistence.

## Data engineering

- [ ] Identify the source of truth.
- [ ] Design relational data models.
- [ ] Define transaction boundaries.
- [ ] Understand data ownership.
- [ ] Understand CQRS.
- [ ] Understand event-driven synchronisation.
- [ ] Understand transactional outbox.

## Reliability and security

- [ ] Design cache invalidation.
- [ ] Define database access controls.
- [ ] Understand backup and recovery architecture.
- [ ] Define RPO and RTO.
- [ ] Perform capacity estimation.
- [ ] Evaluate security boundaries.

## Decision engineering

- [ ] Build a technology decision matrix.
- [ ] Evaluate total cost of ownership.
- [ ] Understand vendor lock-in.
- [ ] Write Architecture Decision Records.
- [ ] Design system context diagrams.
- [ ] Design container diagrams.
- [ ] Justify architecture choices with evidence.

## Capstone

- [ ] Design a university data architecture.
- [ ] Evaluate polyglot persistence.
- [ ] Design reliability and recovery.
- [ ] Prepare DHritii architecture.
- [ ] Document trade-offs and limitations.

---

# 34. Final Engineering Lesson 💡

A database architect does not begin by asking:

"Which database is the best?"

They begin by asking:

"What problem are we solving, what guarantees do we need, what workload will exist, and what are the costs of each possible design?"

The best architecture is not necessarily the most distributed, the most expensive or the most technologically advanced.

It is the architecture that satisfies the real requirements with acceptable performance, reliability, security, complexity and cost.

**Technology selection is not a popularity contest. It is a process of engineering justification.** 🧠

---

# 35. Knowledge Bridge — Module 05 Is Next 🌉

We have now studied:

- Database families.
- Performance evaluation.
- Distributed database trade-offs.
- Architecture design.
- Technology selection.
- System boundaries.
- Reliability and security.
- Decision documentation.

Now we will combine these concepts into one complete engineering evaluation.

## Next Module

**MySQL L4 — Module 05: Comparative Engineering Capstone, Technology Validation and Professional Evaluation Report.**

This will be the final module of MySQL L4.

We will take a real engineering problem, evaluate candidate database technologies, validate the architecture and prepare a professional decision report. 🚀

---

# Module Completion Status 🏁

**Learning material:** Complete.

**Conceptual mastery:** Pending practical exercises and independent explanation.

**Practical mastery:** Pending architecture labs and ADR creation.

**Professional evidence:** A complete database architecture proposal, technology decision matrix and validation report are required.
