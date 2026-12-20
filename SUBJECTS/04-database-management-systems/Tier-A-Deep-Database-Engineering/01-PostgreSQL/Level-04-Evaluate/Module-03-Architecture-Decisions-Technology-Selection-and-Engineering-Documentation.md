# 🏗️ PostgreSQL L4 — Module 03
# Architecture Decisions, Technology Selection and Engineering Documentation

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L4 — Evaluate  
**Module:** 03 of 03  
**Previous Module:** Benchmark Engineering, Scalability and Performance Trade-offs  
**Next Level:** L5 — Operate

**Suggested file path:**

`SUBJECTS/04-database-management-systems/01-tier-a-deep-engineering/01-postgresql/04-evaluate/03-architecture-decisions-technology-selection-and-engineering-documentation.md`

---

# 🌟 1. Welcome to the Database Architecture Decision Room

Imagine you're the lead database engineer at a company building a platform used by millions of people. 😎

Your team has evaluated several technologies:

- PostgreSQL.
- MySQL.
- MongoDB.
- Redis.
- Cassandra.
- Neo4j.
- Qdrant.
- ClickHouse.

You have also performed benchmark experiments.

Now your engineering manager asks:

> Which database architecture should we implement, and why?

You cannot simply reply:

"PostgreSQL is my favourite." 😭

You need to explain:

- What the application requires.
- What data it stores.
- Which workloads it generates.
- Which technologies were evaluated.
- What performance evidence exists.
- What consistency guarantees are needed.
- What the operational costs are.
- What risks are involved.
- Why the selected architecture is better suited to the requirements.

This is called engineering decision-making.

## 🎯 What you will learn

By completing this module, you should be able to:

1. Convert application requirements into database requirements.
2. Understand functional and non-functional requirements.
3. Identify architectural constraints.
4. Evaluate database candidates systematically.
5. Build weighted decision matrices.
6. Understand polyglot persistence.
7. Compare single-database and multi-database architectures.
8. Understand database architecture patterns.
9. Evaluate technology risks and operational costs.
10. Write Architecture Decision Records.
11. Prepare professional technical evaluation reports.
12. Defend an architecture decision using evidence.

---

# 🧠 2. First Understand: What Is Software Architecture?

Let's imagine building a house. 🏠

Before constructing it, you need to decide:

- How many rooms?
- Where will the kitchen be?
- Where will the bathroom be?
- How will electricity reach each room?
- Where will water come from?
- How will the structure support its weight?

You wouldn't randomly put rooms wherever you feel like.

You need a design.

Software architecture works similarly.

It defines the important structures and interactions of a software system.

A database architecture describes how data is:

- Stored.
- Retrieved.
- Updated.
- Protected.
- Distributed.
- Replicated.
- Backed up.
- Recovered.
- Monitored.

## 2.1 Application Architecture vs Database Architecture

### Application architecture

Describes the major application components and how they communicate.

```text
              USER
                |
                v
           FRONTEND
                |
                v
           BACKEND API
                |
       +--------+--------+
       |        |        |
       v        v        v
    AUTH     LEARNING   AI
    MODULE   MODULE     MODULE
```

### Database architecture

Describes how the application persists and retrieves information.

```text
              BACKEND API
                   |
         +---------+---------+
         |         |         |
         v         v         v
     POSTGRES     REDIS    VECTOR DB
         |         |         |
         v         v         v
    RELATIONAL   CACHE    EMBEDDINGS
       DATA                 DATA
```

The two architectures are connected.

A poor database design can make a well-designed application unreliable or slow.

Likewise, an excellent database cannot compensate for badly designed application workflows.

---

# 🧱 3. Architecture Is About Decisions and Trade-offs

Suppose you have two possible designs.

### Architecture A

```text
             APPLICATION
                  |
                  v
              POSTGRES
                  |
          ALL APPLICATION DATA
```

### Architecture B

```text
              APPLICATION
                   |
          +--------+--------+
          |        |        |
          v        v        v
       POSTGRES  REDIS   QDRANT
          |        |        |
          v        v        v
       BUSINESS  CACHE    VECTOR
         DATA             SEARCH
```

Which is better?

There is no universal answer.

Architecture A offers:

- Fewer infrastructure components.
- Simpler deployment.
- Fewer network dependencies.
- Simpler backup and monitoring.

Architecture B may offer:

- Specialised caching.
- Dedicated vector retrieval.
- Independent scaling for selected workloads.

But it also introduces:

- More services.
- More network communication.
- More failure modes.
- More operational complexity.
- More integration work.
- More data consistency questions.

The correct architecture depends on whether the additional complexity produces enough measurable value.

## ❤️ Golden Rule

> The best architecture is not the one with the most technologies; it is the simplest architecture that reliably satisfies the real requirements.

---

# 📋 4. Requirements Engineering — Before Selecting a Database

This is the first professional skill you must develop.

Imagine someone says:

"We need a very fast database."

That requirement is incomplete.

What does "fast" mean?

- 5 ms?
- 50 ms?
- 500 ms?
- 1,000 requests per second?
- 100,000 requests per second?

Which operation needs to be fast?

- Login?
- Search?
- Registration?
- Analytics?
- AI retrieval?

Without clarification, technology selection becomes guesswork.

## 4.1 Functional Requirements

Functional requirements describe what a system must do.

For a learning platform:

- Register students.
- Authenticate users.
- Create courses.
- Enrol students.
- Record quiz attempts.
- Store learning progress.
- Retrieve course content.
- Store AI conversations.
- Search learning resources.

These describe system capabilities.

## 4.2 Non-Functional Requirements

Non-functional requirements describe how well the system must operate.

Examples:

- Performance.
- Availability.
- Reliability.
- Security.
- Scalability.
- Maintainability.
- Recoverability.
- Observability.
- Cost efficiency.

### Visualisation

```text
               REQUIREMENTS
                    |
          +---------+---------+
          |                   |
          v                   v
     FUNCTIONAL          NON-FUNCTIONAL
          |                   |
          v                   v
     WHAT IT DOES        HOW WELL IT WORKS
          |                   |
          v                   v
     ENROL STUDENT       LATENCY
     STORE RESULTS       AVAILABILITY
     SEARCH CONTENT      SECURITY
     RECORD PROGRESS     RECOVERY
```

Both categories influence database selection.

## 4.3 Example: Student Registration

Functional requirement:

> The system must register a student for an available course.

Non-functional requirements:

- Registration must not exceed course capacity.
- Concurrent requests must not create duplicate enrolments.
- Registration should complete within an agreed latency objective.
- The system must preserve committed registrations after a crash, according to its durability configuration.
- The operation must be auditable.

Now we have something concrete to evaluate.

## 4.4 Convert Vague Requirements into Measurable Requirements

| Vague requirement | More useful engineering requirement |
|---|---|
| Database must be fast | p95 registration latency below defined target |
| Database must scale | Sustain defined peak throughput at expected concurrency |
| Database must be reliable | Defined availability and recovery objectives |
| Database must be secure | Encryption, access control and audit requirements |
| Database must support backups | Verified recovery within defined RTO and RPO |
| Search must be good | Defined relevance and latency evaluation criteria |

The actual target values must come from product and business requirements.

Do not invent them and present them as measured facts.

---

# 🎯 5. Constraints — The Boundaries of Architecture

A constraint limits the choices available to engineers.

Imagine designing a vehicle.

You may want a very large engine, but the vehicle has a limited budget and weight capacity.

Software systems have similar boundaries.

## 5.1 Common Database Constraints

### Technical constraints

- Supported operating systems.
- Programming language drivers.
- Existing infrastructure.
- Compatibility requirements.
- Deployment environment.

### Financial constraints

- Hardware budget.
- Managed-service pricing.
- Storage costs.
- Network costs.
- Licensing costs.
- Engineering maintenance costs.

### Team constraints

- Database expertise.
- On-call capability.
- Operational experience.
- Development resources.

### Product constraints

- Required latency.
- Data retention.
- Geographic availability.
- Privacy requirements.
- Recovery objectives.

### Regulatory constraints

Depending on the application, requirements may include:

- Data residency.
- Audit trails.
- Retention.
- Access restrictions.
- Encryption.
- Data deletion obligations.

## 5.2 Hard Constraints vs Preferences

A hard constraint must be satisfied.

A preference is desirable but negotiable.

Example:

| Requirement | Type |
|---|---|
| Must support required data residency | Hard constraint |
| Must preserve financial transaction correctness | Hard constraint |
| Prefer SQL | Preference |
| Prefer open-source software | Preference, unless contractually required |
| Prefer managed hosting | Preference |
| Must meet defined recovery objective | Hard constraint |

A candidate that fails a hard constraint should not win merely because it scores highly on other criteria.

---

# 🧭 6. Build the Technology Selection Pipeline

Now let's build a repeatable selection process.

```text
             APPLICATION IDEA
                    |
                    v
           REQUIREMENTS ANALYSIS
                    |
                    v
            WORKLOAD CLASSIFICATION
                    |
                    v
             IDENTIFY CONSTRAINTS
                    |
                    v
            SHORTLIST TECHNOLOGIES
                    |
                    v
          TECHNICAL CAPABILITY REVIEW
                    |
                    v
           BENCHMARK AND VALIDATION
                    |
                    v
             RISK AND COST REVIEW
                    |
                    v
           ARCHITECTURE DECISION
                    |
                    v
             DOCUMENT DECISION
                    |
                    v
             MONITOR IN PRODUCTION
```

This is the process we will apply to DHritii.

## 6.1 Stage 1 — Requirements

Identify exactly what the application needs.

## 6.2 Stage 2 — Workload

Understand reads, writes, transactions, searches, analytics and concurrency.

## 6.3 Stage 3 — Constraints

Identify budget, infrastructure, skills and compliance requirements.

## 6.4 Stage 4 — Shortlisting

Select a small number of technically plausible candidates.

## 6.5 Stage 5 — Validation

Review capabilities, run representative tests and investigate operational concerns.

## 6.6 Stage 6 — Decision

Select the architecture that best satisfies the requirements and constraints.

## 6.7 Stage 7 — Documentation

Record the decision, evidence, alternatives and risks.

---

# ⚖️ 7. Database Selection Criteria

Now we need a structured way to compare candidates.

A technology should not be selected based on one attractive feature.

We must evaluate several dimensions.

## 7.1 Data Model Compatibility

Questions:

- Does the database naturally represent the application's data?
- Are relationships important?
- Is the data nested?
- Are graph traversals common?
- Is vector retrieval central?
- Are analytical scans frequent?

## 7.2 Transaction Requirements

Questions:

- Are ACID transactions required?
- What isolation levels are needed?
- Are multi-record updates common?
- Must multiple operations succeed atomically?
- What happens under concurrent writes?

## 7.3 Consistency Requirements

Questions:

- Is strong consistency required?
- Is eventual consistency acceptable?
- Are stale reads acceptable?
- Is read-your-writes behaviour required?
- How does replication affect visibility?

## 7.4 Performance

Evaluate:

- Latency.
- Throughput.
- Tail latency.
- Concurrency.
- Query complexity.
- Resource utilisation.

## 7.5 Scalability

Evaluate:

- Vertical scaling.
- Horizontal scaling.
- Replication.
- Partitioning.
- Sharding.
- Data distribution.
- Rebalancing.

## 7.6 Reliability and Recovery

Evaluate:

- Durability.
- Backup.
- Restore.
- Replication.
- Failover.
- Recovery time.
- Recovery point.

## 7.7 Security

Evaluate:

- Authentication.
- Authorisation.
- Encryption.
- Auditability.
- Secret management.
- Network isolation.
- Data access controls.

## 7.8 Operational Complexity

Evaluate:

- Installation.
- Upgrades.
- Monitoring.
- Backup management.
- Incident response.
- Troubleshooting.
- Maintenance.

## 7.9 Ecosystem and Integration

Evaluate:

- Drivers.
- Framework integration.
- Tooling.
- Documentation.
- Community.
- Extension support.
- Migration tooling.

## 7.10 Total Cost of Ownership

The cheapest server is not necessarily the cheapest architecture.

Consider:

- Infrastructure.
- Managed services.
- Storage.
- Network traffic.
- Backup storage.
- Monitoring.
- Licensing.
- Engineering time.
- On-call operations.
- Migration costs.

---

# 📊 8. Weighted Decision Matrix

This is one of the most useful tools in architecture evaluation.

Imagine selecting a database for a transactional learning platform.

You have three candidates:

- PostgreSQL.
- MySQL.
- MongoDB.

You define criteria and assign weights.

## 8.1 What Is a Weight?

A weight expresses how important a criterion is relative to the other criteria.

Suppose:

| Criterion | Weight |
|---|---:|
| Transaction support | 25% |
| Data modelling | 20% |
| Performance | 15% |
| Scalability | 15% |
| Operations | 10% |
| Ecosystem | 10% |
| Cost | 5% |
| **Total** | **100%** |

The weights must reflect the actual application requirements.

For a different application, the weights may be completely different.

## 8.2 Scoring

Use a scale from 1 to 5.

| Score | Meaning |
|---:|---|
| 1 | Poor fit |
| 2 | Weak fit |
| 3 | Acceptable fit |
| 4 | Strong fit |
| 5 | Excellent fit |

The scores should be supported by evidence.

For example, a score based on actual workload tests is stronger than one based on personal familiarity.

## 8.3 Formula

\[
\text{Weighted Score} =
\sum_{i=1}^{n}
(\text{Weight}_i \times \text{Score}_i)
\]

If weights are represented as percentages, divide the final total by 100.

## 8.4 Hypothetical Example

The following scores are illustrative only.

They are not universal rankings of the database technologies.

| Criterion | Weight | PostgreSQL | MySQL | MongoDB |
|---|---:|---:|---:|---:|
| Transaction support | 25 | 5 | 5 | 4 |
| Data modelling | 20 | 5 | 5 | 4 |
| Performance | 15 | 4 | 4 | 4 |
| Scalability | 15 | 4 | 4 | 4 |
| Operations | 10 | 4 | 4 | 3 |
| Ecosystem | 10 | 5 | 5 | 4 |
| Cost | 5 | 5 | 5 | 4 |

PostgreSQL weighted score:

\[
\frac{
(25\times5)+(20\times5)+(15\times4)+
(15\times4)+(10\times4)+(10\times5)+(5\times5)
}{100}
\]

\[
=4.65
\]

MySQL:

\[
=4.65
\]

MongoDB:

\[
=3.85
\]

The result does not prove PostgreSQL is universally better than MySQL.

It only reflects these hypothetical scores and weights.

## 8.5 The Critical Weakness of Weighted Scores

Suppose a database receives excellent scores in every category but fails a mandatory data-residency requirement.

It must not be selected.

This is why hard constraints should be checked before weighted scoring.

Also, weighted scoring can hide important weaknesses.

For example, a high overall score may conceal unacceptable recovery behaviour.

Therefore:

1. Eliminate candidates that fail mandatory requirements.
2. Score the remaining candidates.
3. Review critical criteria separately.
4. Record assumptions and evidence.
5. Perform sensitivity analysis on important weights.

---

# 🧮 9. Sensitivity Analysis — What If Requirements Change?

Imagine PostgreSQL and MySQL have almost identical weighted scores.

Now the business says:

"Operational familiarity with our existing MySQL infrastructure is extremely important."

The weights may change.

Alternatively:

"Advanced extension capabilities are now critical."

The evaluation may change again.

Sensitivity analysis examines how conclusions change when assumptions or weights change.

## 9.1 Example

Initial priorities:

- Transaction support: 25%.
- Data modelling: 20%.
- Performance: 15%.

New priorities:

- Existing operational expertise: 35%.
- Migration cost: 25%.
- Transaction support: 20%.

The winning candidate may change.

This does not mean the original decision was incorrect.

It means the decision depends on requirements.

### Engineering lesson

A good architecture decision explicitly records which assumptions are important.

---

# 🧩 10. Polyglot Persistence — Using Multiple Database Technologies

Now we reach a major modern architecture concept.

**Polyglot persistence** means using multiple data-storage technologies within one application or system when different workloads benefit from different storage models.

Imagine DHritii.

It contains:

- Student accounts.
- Courses.
- Quiz attempts.
- AI semantic memory.
- Sessions.
- Learning analytics.
- Knowledge relationships.

These workloads are not identical.

One possible architecture is:

```text
                  DHritii Platform
                         |
                         v
                   BACKEND SERVICES
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   POSTGRES            REDIS            QDRANT
       |                 |                 |
       v                 v                 v
  TRANSACTIONAL         CACHE           VECTOR
      DATA                              RETRIEVAL
                         |
                         |
                         v
                     CLICKHOUSE
                         |
                         v
                    ANALYTICS
```

This is a conceptual design, not a recommendation to deploy every system immediately.

## 10.1 Why Use Multiple Databases?

Because specialised systems may provide advantages for specific workloads.

For example:

- PostgreSQL for transactional relational data.
- Redis for selected cache and session workloads.
- Qdrant for dedicated vector retrieval.
- ClickHouse for large analytical workloads.

## 10.2 Advantages

- Workload-specific optimisation.
- Independent scaling.
- Different data models.
- Isolation between workloads.
- Specialised query capabilities.

## 10.3 Disadvantages

- More infrastructure.
- More monitoring.
- More backups.
- More security boundaries.
- More network dependencies.
- More operational complexity.
- Data duplication and synchronisation.
- Distributed consistency problems.

## 10.4 The Hidden Cost: Data Synchronisation

Suppose a student completes a course.

PostgreSQL stores the completion record.

ClickHouse stores an analytical event.

A vector system may also contain updated learning-context metadata.

What happens if one update succeeds and another fails?

You need a reliable synchronisation strategy.

Possible techniques include:

- Transactional outbox.
- Change Data Capture.
- Event-driven processing.
- Retry mechanisms.
- Idempotent consumers.
- Reconciliation jobs.

These are important distributed-system engineering topics.

We will study them in greater detail in later levels.

---

# 🏗️ 11. Database Architecture Patterns

Let's examine several common patterns.

## 11.1 Single Primary Database

```text
             APPLICATION
                  |
                  v
              DATABASE
```

All primary application data is stored in one database system.

### Advantages

- Simpler architecture.
- Easier data consistency.
- Fewer services.
- Lower operational overhead.

### Limitations

- Different workloads may compete.
- Specialised retrieval capabilities may be limited.
- One database architecture may not be ideal for every operation.

This is often a sensible starting point.

## 11.2 Primary and Read Replica

```text
            APPLICATION
                 |
         +-------+-------+
         |               |
         v               v
       WRITES           READS
         |               |
         v               v
      PRIMARY ------> REPLICA
```

Useful when read workload growth justifies read replicas.

Trade-offs include replication lag and read-routing complexity.

## 11.3 Cache-Aside Architecture

```text
           APPLICATION
                 |
                 v
              REDIS
                 |
        +--------+--------+
        |                 |
       HIT               MISS
        |                 |
        v                 v
      RETURN          POSTGRES
                          |
                          v
                     UPDATE CACHE
```

The application checks the cache first.

If the data is absent, it retrieves the value from the primary database and populates the cache.

Trade-offs include cache invalidation and stale data.

## 11.4 Database per Service

In a microservices architecture, each service may own its own data storage.

```text
          APPLICATION GATEWAY
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    AUTH       LEARNING      BILLING
    SERVICE    SERVICE       SERVICE
       |           |           |
       v           v           v
       DB          DB          DB
```

This can improve service autonomy.

However, it makes cross-service transactions and data consistency more complicated.

A microservice architecture does not automatically require a separate database server for every service.

The important principle is ownership and controlled access to service data.

## 11.5 Event-Driven Data Architecture

An event-driven system uses events to communicate changes.

```text
           TRANSACTIONAL DATABASE
                     |
                     v
                OUTBOX EVENT
                     |
                     v
                EVENT STREAM
                     |
          +----------+----------+
          |          |          |
          v          v          v
       ANALYTICS   SEARCH     CACHE
       CONSUMER    INDEXER    UPDATER
```

For example, when a student completes a course, an event can notify downstream systems.

A transactional outbox can help ensure that a database change and its corresponding event record are committed together.

A separate publisher then sends the event.

This avoids relying on an unreliable sequence of:

1. Update database.
2. Send network message.
3. Hope both succeed.

---

# 🧠 12. Choosing Between Monolith and Distributed Architecture

Let's clear up a common misconception.

A monolithic application is not necessarily a bad application.

A distributed application is not automatically a better application.

## 12.1 Monolithic Architecture

A monolith packages multiple application capabilities into one deployable application.

```text
             APPLICATION
                   |
      +------------+------------+
      |            |            |
      v            v            v
    AUTH        LEARNING       AI
      |            |            |
      +------------+------------+
                   |
                   v
                DATABASE
```

Advantages:

- Simpler deployment.
- Easier local development.
- Lower network complexity.
- Simpler transactional workflows in many cases.

Limitations:

- Components may become tightly coupled.
- Independent scaling can be difficult.
- Large codebases may become harder to maintain without boundaries.

## 12.2 Distributed Architecture

A distributed application separates capabilities into independently communicating services.

Advantages:

- Independent deployment.
- Independent scaling.
- Team autonomy.
- Workload isolation.

Limitations:

- Network failures.
- Distributed tracing.
- Service discovery.
- Eventual consistency.
- Distributed transactions.
- More operational overhead.

### The Engineering Rule

Start with the architecture that satisfies current requirements.

Introduce distribution when there is a demonstrated reason.

Do not build a complex distributed system simply to look technologically advanced. 😭

---

# 🔐 13. Security as an Architecture Decision

Database security cannot be added as an afterthought.

It influences the entire design.

## 13.1 Authentication

Who is connecting?

Examples:

- Application service account.
- Database administrator.
- Migration service.
- Monitoring account.

## 13.2 Authorisation

What is the connecting identity allowed to do?

Examples:

- SELECT.
- INSERT.
- UPDATE.
- DELETE.
- CREATE.
- EXECUTE.

## 13.3 Least Privilege

Give each identity only the permissions it needs.

```text
              DATABASE
                  |
        +---------+---------+
        |         |         |
        v         v         v
      APP      MIGRATION  MONITORING
      ROLE       ROLE       ROLE
        |         |         |
        v         v         v
      DML       DDL       READ-ONLY
```

The diagram is conceptual; actual grants must be configured carefully.

## 13.4 Other Security Considerations

- TLS.
- Encryption at rest.
- Secret management.
- Network restrictions.
- Audit logging.
- Backup encryption.
- Role separation.
- Data retention.
- Row-level security where appropriate.

## 13.5 Security Trade-offs

A database may have excellent performance but fail the application's security requirements.

Security requirements should therefore be treated as architectural constraints, not optional enhancements.

---

# 💰 14. Total Cost of Ownership — TCO

Imagine two database solutions.

### Solution A

- Infrastructure cost: ₹10,000/month.
- Operations cost: ₹5,000/month.
- Monitoring: ₹2,000/month.

### Solution B

- Infrastructure cost: ₹20,000/month.
- Operations cost: ₹2,000/month.
- Monitoring: ₹1,000/month.

These numbers are hypothetical.

Which solution is cheaper?

Calculate the total.

Solution A:

\[
10,000+5,000+2,000=17,000
\]

Solution B:

\[
20,000+2,000+1,000=23,000
\]

Solution A has a lower direct monthly cost.

But we still need to consider:

- Downtime costs.
- Engineering maintenance.
- Backup storage.
- Network transfer.
- Scaling.
- Licensing.
- Migration.
- Recovery.
- Security.

A complete TCO model considers the system over its expected lifecycle.

## 14.1 Cost Categories

| Category | Example |
|---|---|
| Compute | CPU and RAM |
| Storage | Database disks and backup storage |
| Network | Data transfer |
| Licensing | Commercial licensing |
| Managed services | Provider charges |
| Operations | Maintenance and monitoring |
| Engineering | Development and troubleshooting |
| Migration | Moving data and applications |
| Risk | Downtime and recovery costs |

### Important principle

The lowest infrastructure price is not necessarily the lowest total cost.

---

# 🚨 15. Architecture Risk Assessment

Every architecture introduces risks.

A professional engineer identifies and manages them.

## 15.1 Technical Risk

Examples:

- Database incompatibility.
- Query performance degradation.
- Replication lag.
- Connection exhaustion.
- Storage exhaustion.

## 15.2 Operational Risk

Examples:

- Team lacks experience.
- Backup procedures are untested.
- Monitoring is incomplete.
- Upgrades are difficult.
- Recovery procedures are undocumented.

## 15.3 Business Risk

Examples:

- Unexpected service cost.
- Vendor dependency.
- Regulatory failure.
- Data loss.
- Extended downtime.

## 15.4 Risk Matrix

A simple risk score can be estimated as:

\[
\text{Risk Score} =
\text{Likelihood}\times\text{Impact}
\]

Use a 1–5 scale for each dimension.

| Likelihood | Impact | Score |
|---:|---:|---:|
| 1 | 5 | 5 |
| 2 | 4 | 8 |
| 4 | 5 | 20 |
| 5 | 5 | 25 |

Example:

A replication slot retaining excessive WAL may have:

- Likelihood: 3.
- Impact: 5.

Risk score:

\[
3\times5=15
\]

This is a simplified prioritisation tool.

It is not a complete probabilistic risk model.

## 15.5 Risk Mitigation

| Risk | Possible mitigation |
|---|---|
| Connection exhaustion | Pooling and connection limits |
| Data loss | Backup and recovery validation |
| Replication lag | Monitoring and capacity planning |
| Cache inconsistency | Invalidation and versioning |
| Storage exhaustion | Capacity alerts and retention |
| Privilege escalation | Least-privilege access |
| Service dependency failure | Timeouts, retries and fallback strategies |

---

# 📝 16. Architecture Decision Records — ADR

Now we reach one of the most valuable professional engineering practices.

An Architecture Decision Record, commonly called an ADR, documents an important architectural decision.

Imagine a new developer joins your project.

They ask:

"Why did we choose PostgreSQL instead of MongoDB?"

If nobody remembers, the team may repeat the same investigation.

An ADR preserves the reasoning.

## 16.1 What Should an ADR Contain?

A useful ADR includes:

1. Title.
2. Status.
3. Context.
4. Problem statement.
5. Decision drivers.
6. Considered options.
7. Decision.
8. Rationale.
9. Consequences.
10. Risks.
11. Validation evidence.

## 16.2 Example ADR

Create:

`docs/architecture/ADR-001-primary-database.md`

```markdown
# ADR-001: Select the Primary Transactional Database

## Status

Accepted

## Context

The platform requires persistent storage for:

- User accounts.
- Course records.
- Enrolments.
- Quiz attempts.
- Learning progress.
- Application configuration.

## Problem

We need a database technology that supports:

- Relational data modelling.
- Transactional operations.
- Referential integrity.
- Concurrent application access.
- Backup and recovery.
- Integration with the backend.

## Decision Drivers

1. Transaction requirements.
2. Data integrity.
3. Query capabilities.
4. Operational complexity.
5. Application compatibility.
6. Recovery capabilities.
7. Total cost of ownership.

## Considered Options

- PostgreSQL.
- MySQL.
- MongoDB.

## Decision

PostgreSQL is selected as the initial primary transactional database.

## Rationale

PostgreSQL provides relational data modelling, transactional
capabilities, constraints, indexing, SQL support and an
extension ecosystem suitable for the current requirements.

## Consequences

Positive:

- Centralised relational source of truth.
- Strong relational integrity mechanisms.
- Mature transaction support.
- Broad application integration.

Negative:

- Requires database administration.
- Additional scaling may be required as workloads grow.
- Some specialised workloads may eventually need additional systems.

## Risks

- Poor query design.
- Connection exhaustion.
- Storage growth.
- Inadequate backup validation.

## Validation

- Workload analysis.
- Application integration tests.
- Benchmark experiments.
- Backup and restore tests.

## Review Conditions

Reconsider if measured workload requirements exceed the
capabilities of the current architecture.
```

## 16.3 Important ADR Statuses

Common statuses include:

- Proposed.
- Accepted.
- Rejected.
- Superseded.
- Deprecated.

A decision can change as requirements evolve.

An ADR should preserve historical context rather than silently rewriting the past.

---

# 📚 17. Engineering Documentation — Communicating Decisions

A database engineer must communicate findings clearly.

A technically correct decision that nobody understands is difficult to maintain.

## 17.1 Types of Engineering Documents

| Document | Purpose |
|---|---|
| Requirements specification | Defines system requirements |
| Workload specification | Defines database workload |
| Benchmark report | Presents measured performance |
| Architecture proposal | Describes proposed design |
| ADR | Records a decision |
| Risk register | Tracks architectural risks |
| Data flow diagram | Explains data movement |
| Deployment architecture | Describes infrastructure |
| Runbook | Guides operational actions |

## 17.2 A Professional Architecture Report Structure

```markdown
# Database Architecture Evaluation

## 1. Executive Summary

## 2. Application Overview

## 3. Functional Requirements

## 4. Non-Functional Requirements

## 5. Workload Analysis

## 6. Technology Candidates

## 7. Evaluation Criteria

## 8. Benchmark Methodology

## 9. Benchmark Results

## 10. Security Evaluation

## 11. Operational Evaluation

## 12. Cost Analysis

## 13. Risk Assessment

## 14. Recommended Architecture

## 15. Alternatives Considered

## 16. Architecture Decision Records

## 17. Validation Plan

## 18. Future Review Conditions
```

This structure makes decisions traceable.

---

# 🧪 18. Practical Laboratory 01 — Build a Weighted Decision Matrix

## Objective

Compare three candidate databases for a fictional application.

Candidates:

- PostgreSQL.
- MySQL.
- MongoDB.

Criteria:

- Transactions.
- Data model.
- Performance.
- Scalability.
- Operations.
- Ecosystem.
- Cost.

### Task 1 — Define weights

Make sure the total equals 100%.

### Task 2 — Define scoring criteria

Use 1–5.

### Task 3 — Score candidates

Explain why each score was assigned.

### Task 4 — Calculate weighted totals

Use the formula from Section 8.

### Task 5 — Identify critical constraints

A candidate must not pass merely because of a high total score if it fails a mandatory requirement.

### Task 6 — Perform sensitivity analysis

Change the weights and observe whether the decision changes.

### Deliverable

`database-decision-matrix.md`

---

# 🧪 19. Practical Laboratory 02 — Compare Single-Database and Polyglot Architectures

Design two architectures for a learning platform.

### Architecture A

Use PostgreSQL for:

- Authentication records.
- Courses.
- Progress.
- AI conversation metadata.
- Analytics.
- Search metadata.

### Architecture B

Use:

- PostgreSQL for transactional records.
- Redis for caching.
- Qdrant for vector retrieval.
- ClickHouse for analytical workloads.

### Compare

| Criterion | Architecture A | Architecture B |
|---|---|---|
| Infrastructure complexity | Evaluate | Evaluate |
| Operational overhead | Evaluate | Evaluate |
| Transactional integrity | Evaluate | Evaluate |
| Specialised retrieval | Evaluate | Evaluate |
| Data synchronisation | Evaluate | Evaluate |
| Monitoring | Evaluate | Evaluate |
| Backup strategy | Evaluate | Evaluate |
| Cost | Evaluate | Evaluate |

### Challenge

Explain under what measured conditions Architecture B becomes worth its additional complexity.

---

# 🧪 20. Practical Laboratory 03 — Create an ADR

Create:

`docs/architecture/ADR-001-primary-database.md`

Document:

- Context.
- Requirements.
- Options.
- Decision.
- Rationale.
- Trade-offs.
- Risks.
- Validation.

Do not simply write that PostgreSQL is selected because it is popular.

Your rationale must connect requirements to actual capabilities.

---

# 🧪 21. Practical Laboratory 04 — Create a Data Flow Architecture

For DHritii, design the following workflow:

1. A student completes a lesson.
2. Backend records the completion.
3. An analytics event is created.
4. A recommendation service receives the event.
5. Learning progress is updated.
6. The student dashboard displays the result.

Draw the architecture.

Identify:

- Which component owns the authoritative record?
- Which components receive derived data?
- What happens if event delivery fails?
- How are duplicate events handled?
- How can the system recover?
- How do you monitor event-processing delays?

These questions connect database architecture with distributed systems engineering.

---

# 🧠 22. DHritii Companion OS — Database Architecture Evaluation

Now let's apply everything to your long-term platform.

DHritii is not just a CRUD application.

It includes learning intelligence, AI interaction, semantic memory, analytics and multiple user-facing capabilities.

Therefore, database architecture must support different data and workload categories.

## 22.1 Identify Major Data Domains

| Domain | Example data |
|---|---|
| Identity | Users, sessions, credentials metadata |
| Learning | Courses, lessons, modules |
| Progress | Completion, attempts, achievements |
| Assessment | Questions, answers, scores |
| AI interaction | Conversations, message metadata |
| Semantic memory | Embeddings and retrieval metadata |
| Activity | Events, notifications |
| Analytics | Aggregated learning metrics |
| Knowledge graph | Concepts, dependencies, relationships |
| Media | File metadata and storage references |

## 22.2 Candidate Architecture

```text
                 DHritii Companion OS
                          |
                          v
                    BACKEND SERVICES
                          |
       +------------------+------------------+
       |                  |                  |
       v                  v                  v
   POSTGRES             REDIS             VECTOR DB
       |                  |                  |
       v                  v                  v
  AUTHORITATIVE         CACHE             SEMANTIC
    RECORDS                               RETRIEVAL
       |
       |
       +-------------------------+
                                 |
                                 v
                            EVENT PIPELINE
                                 |
                      +----------+----------+
                      |                     |
                      v                     v
                  CLICKHOUSE          SEARCH INDEX
                  ANALYTICS             OPTION
```

This is a candidate architecture.

It is not a statement that all these components are currently implemented in DHritii.

## 22.3 Why PostgreSQL as the Initial Source of Truth?

PostgreSQL is a reasonable initial candidate for:

- User accounts.
- Course structures.
- Enrolments.
- Progress records.
- Quiz attempts.
- Transactional application data.

Reasons include:

- Relational modelling.
- Constraints.
- Transactions.
- SQL.
- Indexing.
- Mature backup and recovery tools.
- Extension ecosystem.
- Python/FastAPI integration.

But the final decision must also consider the existing implementation, deployment, workload measurements and team capabilities.

## 22.4 Where Redis Might Help

Potential uses:

- Session caching.
- Rate limiting.
- Frequently accessed course metadata.
- Short-lived workflow state.
- Selected leaderboard operations.

Before introducing Redis, investigate whether PostgreSQL and application-level caching are sufficient.

## 22.5 Where Vector Storage Might Help

Potential uses:

- Semantic memory.
- Learning-resource retrieval.
- Contextual recommendations.
- Similarity search.
- Retrieval-Augmented Generation.

Evaluate:

- Embedding count.
- Vector dimensions.
- Query frequency.
- Recall requirements.
- Filtering requirements.
- Latency.
- Backup and recovery.
- Operational complexity.

Possible options:

- PostgreSQL with pgvector.
- Qdrant.
- Milvus.

## 22.6 Where ClickHouse Might Help

Potential uses:

- Large learning-event analytics.
- Historical dashboards.
- Usage analysis.
- Trend calculations.
- Aggregated reporting.

But initially, PostgreSQL may be sufficient.

Introduce ClickHouse only when workload evidence justifies it.

## 22.7 Knowledge Graph Decision

DHritii may need to represent:

- Skills.
- Prerequisites.
- Courses.
- Projects.
- Concepts.
- Learning paths.

A graph database could help if relationship traversal becomes a central workload.

But PostgreSQL can also represent relationships and recursive structures.

We should evaluate whether Neo4j provides enough additional value to justify another system.

## 22.8 Architecture Decision Principle for DHritii

```text
             START SIMPLE
                  |
                  v
          POSTGRESQL CORE
                  |
                  v
           MEASURE WORKLOAD
                  |
                  v
        IDENTIFY ACTUAL LIMITATION
                  |
                  v
        EVALUATE SPECIALISED OPTION
                  |
                  v
         RUN CONTROLLED VALIDATION
                  |
                  v
          INTRODUCE IF JUSTIFIED
```

The platform should evolve based on evidence rather than technology collection.

---

# 🛠️ 23. Engineering Project — DHritii Database Architecture Blueprint

Create a project directory:

```text
dhritii-database-architecture/
|
+-- README.md
|
+-- requirements/
|   +-- functional-requirements.md
|   +-- non-functional-requirements.md
|   +-- workload-specification.md
|
+-- evaluation/
|   +-- technology-candidates.md
|   +-- decision-matrix.md
|   +-- benchmark-summary.md
|
+-- architecture/
|   +-- system-context.md
|   +-- data-flow.md
|   +-- database-topology.md
|   +-- security-boundaries.md
|
+-- decisions/
|   +-- ADR-001-primary-database.md
|   +-- ADR-002-cache-strategy.md
|   +-- ADR-003-vector-storage.md
|   +-- ADR-004-analytics-storage.md
|
+-- risks/
|   +-- architecture-risk-register.md
|
+-- reports/
    +-- database-architecture-evaluation.md
```

## Required Deliverables

### Deliverable 1 — Requirements

Document actual application requirements.

Mark unknown requirements as unknown.

### Deliverable 2 — Workload Specification

Describe reads, writes, queries, concurrency, data growth and consistency.

### Deliverable 3 — Technology Evaluation

Compare suitable candidates.

### Deliverable 4 — Decision Matrix

Use weighted scoring and hard constraints.

### Deliverable 5 — Architecture Diagram

Show components, data ownership and data flow.

### Deliverable 6 — ADRs

Record major architecture decisions.

### Deliverable 7 — Risk Register

Identify risks and mitigation strategies.

### Deliverable 8 — Final Report

Explain the selected architecture and alternatives.

---

# 🚨 24. Common Architecture Mistakes

| Mistake | Why it is dangerous |
|---|---|
| Choosing technology by popularity | Ignores actual requirements |
| Using too many databases | Increases operational complexity |
| Ignoring consistency | Creates incorrect application behaviour |
| Ignoring recovery | Risks prolonged outages and data loss |
| Treating benchmarks as universal truth | Workloads differ |
| Ignoring security | Creates vulnerabilities |
| Ignoring cost | Produces unsustainable infrastructure |
| Using microservices without need | Adds distributed-system complexity |
| Selecting only by weighted score | Can hide critical failures |
| Failing to document decisions | Loses architectural reasoning |
| Introducing a vector database automatically | May duplicate existing capabilities |
| Assuming replication is backup | Replicates accidental changes too |

### One important rule

**Every additional database should have a clearly identified responsibility and a measurable reason to exist.** ❤️

---

# 📚 25. AKTU Examination Preparation

## Short-Answer Questions

1. Define software architecture.
2. What is database architecture?
3. Define functional requirements.
4. Define non-functional requirements.
5. What is an architectural constraint?
6. What is an Architecture Decision Record?
7. Define polyglot persistence.
8. What is a weighted decision matrix?
9. Define total cost of ownership.
10. What is architecture risk assessment?

## Long-Answer Questions

1. Explain the database technology selection process.
2. Discuss the criteria used for database selection.
3. Explain weighted decision matrices with an example.
4. Differentiate monolithic and distributed architectures.
5. Explain polyglot persistence and its advantages and limitations.
6. Discuss database architecture patterns.
7. Explain Architecture Decision Records.
8. Discuss total cost of ownership in database architecture.
9. Explain database architecture risk assessment.
10. Design a database architecture for an online learning platform.

## GATE-Style Questions

### Question 1

Which of the following is a functional requirement?

A. System should maintain 99.9% availability.  
B. Student should be able to enrol in a course.  
C. Database should support a specified recovery objective.  
D. Query latency should remain below a specified limit.

**Answer:** B.

### Question 2

What is the primary purpose of an Architecture Decision Record?

A. Store user passwords.  
B. Record important architectural decisions and their reasoning.  
C. Replace database backups.  
D. Execute SQL queries.

**Answer:** B.

### Question 3

Polyglot persistence refers to:

A. Using only relational databases.  
B. Using different storage technologies for suitable application workloads.  
C. Storing all information in one table.  
D. Eliminating database administration.

**Answer:** B.

### Question 4

Which of the following should generally be checked before weighted scoring?

A. Hard architectural constraints.  
B. Database logo.  
C. Programming font.  
D. Number of database commands.

**Answer:** A.

### Question 5

Which is a major disadvantage of introducing multiple database technologies?

A. Every query becomes faster.  
B. Operational and integration complexity increases.  
C. Backups are no longer required.  
D. Data consistency becomes automatic.

**Answer:** B.

---

# 🧠 26. Deep Understanding Quiz

Answer these without reading the previous sections.

1. Why is "the fastest database" not a sufficient architecture requirement?
2. What is the difference between functional and non-functional requirements?
3. Why should hard constraints be evaluated before weighted scores?
4. What does a weighted decision matrix accomplish?
5. Why can sensitivity analysis change an architecture decision?
6. What is polyglot persistence?
7. Why can multiple databases increase failure modes?
8. How does an ADR help future developers?
9. What is the difference between a source of truth and derived data?
10. Why might a monolith be a better starting architecture than microservices?
11. Why is total cost of ownership greater than infrastructure cost?
12. How should an architecture decision change when requirements evolve?

---

# 🏆 27. L4 Final Mastery Checklist

This is the completion checklist for PostgreSQL L4 — Evaluate.

## Module 01 — Technology Comparison

- [ ] I understand relational databases.
- [ ] I understand document databases.
- [ ] I understand key-value databases.
- [ ] I understand wide-column databases.
- [ ] I understand graph databases.
- [ ] I understand vector databases.
- [ ] I understand analytical databases.
- [ ] I can classify workloads.
- [ ] I understand OLTP and OLAP.
- [ ] I can explain consistency and CAP trade-offs.

## Module 02 — Benchmark Engineering

- [ ] I understand latency.
- [ ] I understand throughput.
- [ ] I understand concurrency.
- [ ] I understand p50, p95 and p99.
- [ ] I can design a representative workload.
- [ ] I can use pgbench.
- [ ] I understand sysbench and YCSB.
- [ ] I can monitor system resources.
- [ ] I can interpret benchmark results.
- [ ] I understand scaling trade-offs.

## Module 03 — Architecture Decisions

- [ ] I can write functional requirements.
- [ ] I can write non-functional requirements.
- [ ] I can identify architectural constraints.
- [ ] I can shortlist database technologies.
- [ ] I can build a weighted decision matrix.
- [ ] I understand polyglot persistence.
- [ ] I can evaluate architecture risks.
- [ ] I can calculate basic TCO.
- [ ] I can create an ADR.
- [ ] I can document a database architecture.

## Final Practical Evidence

- [ ] Workload specification completed.
- [ ] Benchmark report completed.
- [ ] Technology comparison completed.
- [ ] Decision matrix completed.
- [ ] Architecture diagram completed.
- [ ] At least one ADR completed.
- [ ] Risk register completed.
- [ ] Final architecture report completed.

---

# 📊 28. L4 Final Assessment Rubric

| Competency | Level 1 | Level 2 | Level 3 |
|---|---|---|---|
| Technology evaluation | Identifies systems | Compares systems | Selects using workload evidence |
| Benchmarking | Runs basic tests | Designs experiments | Produces reproducible results |
| Scalability | Knows scaling types | Evaluates approaches | Explains measured trade-offs |
| Architecture design | Draws basic diagram | Defines components | Justifies complete architecture |
| Risk analysis | Identifies risks | Rates risks | Designs mitigation strategies |
| Documentation | Writes notes | Creates reports | Produces professional ADRs |

You should aim to demonstrate Level 3 competency across all critical areas.

---

# 🎉 29. PostgreSQL L4 — Level Completion

You have now completed the three planned L4 modules.

```text
          POSTGRESQL L4 — EVALUATE
                       |
          +------------+------------+
          |            |            |
          v            v            v
       MODULE 01    MODULE 02    MODULE 03
          |            |            |
          v            v            v
      TECHNOLOGY    BENCHMARK     ARCHITECTURE
      COMPARISON    ENGINEERING   DECISIONS
          |            |            |
          +------------+------------+
                       |
                       v
                L4 COMPETENCY
                       |
                       v
              EVIDENCE-BASED
              TECHNOLOGY SELECTION
```

## What You Should Now Be Able to Do

You should be able to:

- Analyse an unfamiliar application's database requirements.
- Identify suitable database candidates.
- Compare technology capabilities.
- Design controlled benchmark experiments.
- Interpret latency and throughput.
- Evaluate scaling strategies.
- Identify operational and financial trade-offs.
- Design a database architecture.
- Explain why you selected a particular technology.
- Document that decision professionally.

Remember that completing the documents does not automatically prove mastery.

Practical evidence is required.

---

# 🚀 30. Knowledge Bridge — PostgreSQL L5: Operate

Until now, our main focus has been:

**Understand → Implement → Engineer → Evaluate**

We learned how PostgreSQL works.

We implemented database features.

We investigated failures.

We compared database technologies.

We designed architecture decisions.

Now comes an entirely different responsibility.

Imagine the database is running in production.

Thousands of users depend on it.

A server suddenly becomes unavailable.

Disk space is running out.

A replication standby is disconnected.

A security alert appears.

A backup restoration is required.

Who takes responsibility?

The database operations engineer. 🧑‍💻

That is our next mastery level.

## Next Level: L5 — Operate

The compressed roadmap contains three comprehensive modules.

### Module 01 — Production Infrastructure, Security, Deployment and High Availability

We will study:

- Production database infrastructure.
- Deployment architectures.
- Configuration management.
- Security hardening.
- TLS and encryption.
- Role management.
- Network security.
- Connection pooling.
- High availability.
- Failover architecture.
- Production readiness.

### Module 02 — Backup, Disaster Recovery, Replication and Business Continuity

We will study:

- Logical and physical backups.
- WAL archiving.
- Point-in-time recovery.
- Backup validation.
- Recovery testing.
- Replication operations.
- Disaster recovery planning.
- RPO and RTO.
- Business continuity.

### Module 03 — Monitoring, Capacity Planning, Incident Response and Operational Automation

We will study:

- Monitoring.
- Observability.
- Alerting.
- Capacity planning.
- Performance operations.
- Incident response.
- Runbooks.
- Automation.
- Reliability engineering.
- Operational reviews.

---

# ❤️ Final Message

There is a major difference between someone who knows how to use PostgreSQL and someone who can design a database architecture.

A database user asks:

"How do I create a table?"

A database engineer asks:

"What data model should I use?"

A database architect asks:

"Which architecture best satisfies the workload, consistency, reliability, security, operational and financial requirements?"

And a production database operator asks:

"How do I keep this system reliable when everything starts going wrong at 3 AM?" 😭😂

Our goal is to gradually develop all these capabilities.

**L4 is complete as a learning roadmap; now L5 will teach us to operate the systems we have designed.** 🐘🚀
