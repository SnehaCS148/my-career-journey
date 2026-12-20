# MySQL L4 — Module 05 🏆
# Comparative Engineering Capstone, Technology Validation and Professional Evaluation Report

> 🏛️ Tier: A — Deep Database Engineering  
>
> 🎯 Mastery Level: L4 — Evaluate  
>
> 📚 Module: 05 of 05  
>
> 🗄️ Primary Technology: MySQL  
>
> 🔬 Evaluation Scope: MySQL, PostgreSQL and relevant database families  
>
> 🚀 Mission: Independently evaluate database technologies, validate architectural decisions, conduct controlled experiments and produce a professional engineering report.

---

# 1. Welcome to Your First Database Architecture Review Board 🏛️

Imagine a software company approaches your engineering team.

They want to build a platform called **LearnSphere**.

It will support:

- Student registration.
- Authentication.
- Course management.
- Course enrolment.
- Quiz attempts.
- Learning progress.
- Payments.
- Discussion forums.
- Semantic search.
- Analytics.
- Notifications.

Initially, the company asks:

"Should we use MySQL or PostgreSQL?"

But your job is not to answer immediately.

Your job is to investigate.

You need to understand the application, define requirements, model workloads, evaluate database technologies, run experiments and produce an architecture recommendation.

This is the purpose of this capstone.

## 1.1 What is a comparative engineering capstone?

A comparative engineering capstone is a complete engineering exercise in which multiple technology candidates are evaluated against a defined problem.

You will combine:

1. Requirements engineering.
2. Database family knowledge.
3. Data modelling.
4. Workload analysis.
5. Benchmarking.
6. Consistency evaluation.
7. Scalability analysis.
8. Security evaluation.
9. Reliability analysis.
10. Architecture decision-making.

## 1.2 The capstone journey

```text
                 ENGINEERING PROBLEM
                         |
                         v
                REQUIREMENTS ANALYSIS
                         |
                         v
                   DATA MODELLING
                         |
                         v
                  WORKLOAD DESIGN
                         |
                         v
                 CANDIDATE SELECTION
                         |
                         v
                 CONTROLLED TESTING
                         |
                         v
                PERFORMANCE ANALYSIS
                         |
                         v
               ARCHITECTURE VALIDATION
                         |
                         v
                DECISION DOCUMENTATION
                         |
                         v
                PROFESSIONAL REVIEW
```

The final result is not simply a database installation.

It is an evidence-backed engineering decision.

---

# 2. Capstone Mission — LearnSphere 🎓

We will use a hypothetical education platform throughout this module.

## 2.1 Business background

LearnSphere is an online learning platform.

It has:

- Students.
- Teachers.
- Courses.
- Lessons.
- Enrolments.
- Quiz attempts.
- Payments.
- Learning events.
- Search functionality.
- Analytics dashboards.

Its users access the application through web and mobile clients.

## 2.2 Business goals

The platform should:

- Store student information safely.
- Maintain correct enrolment records.
- Process quiz submissions reliably.
- Preserve payment-related transaction integrity.
- Retrieve courses efficiently.
- Support growing learning activity.
- Provide searchable learning content.
- Generate useful analytics.

## 2.3 Engineering challenge

The company has not decided which database architecture to use.

Your team must evaluate the candidates and recommend a suitable design.

### Your responsibility

You must answer:

**Which database architecture best satisfies LearnSphere's requirements, and what evidence supports your recommendation?**

---

# 3. Phase 01 — Requirements Discovery 📋

Never start a database evaluation without understanding the problem.

Imagine constructing a building without knowing whether it is a house, hospital or shopping mall.

The foundation may be strong, but the design can still be completely wrong. 😂

## 3.1 Functional requirements

Functional requirements describe what the platform must do.

| ID | Requirement | Description |
|---|---|---|
| FR-01 | Student registration | Register student accounts |
| FR-02 | Authentication | Verify user identities |
| FR-03 | Course management | Create and update courses |
| FR-04 | Enrolment | Register students in courses |
| FR-05 | Quiz submission | Store answers and scores |
| FR-06 | Learning progress | Track completed lessons |
| FR-07 | Payment records | Store payment transactions |
| FR-08 | Content search | Search lessons and resources |
| FR-09 | Analytics | Generate learning reports |
| FR-10 | Notifications | Record notification events |

## 3.2 Non-functional requirements

| ID | Requirement | Engineering meaning |
|---|---|---|
| NFR-01 | Performance | Acceptable latency under expected load |
| NFR-02 | Reliability | Correct behaviour during failures |
| NFR-03 | Security | Controlled access and data protection |
| NFR-04 | Scalability | Ability to handle growth |
| NFR-05 | Availability | Service should remain usable |
| NFR-06 | Recoverability | Ability to restore data and service |
| NFR-07 | Maintainability | Changes should remain manageable |
| NFR-08 | Cost | Infrastructure and operational cost must be acceptable |

## 3.3 Identify mandatory requirements

Some requirements cannot be traded away.

For example:

- Payment records must preserve defined transaction invariants.
- Unauthorised users must not access private student records.
- Database recovery must satisfy the agreed recovery objectives.
- Enrolment must not exceed available capacity.

These are hard constraints.

A candidate that cannot satisfy a mandatory constraint should be rejected, even if it performs well in a benchmark.

---

# 4. Phase 02 — Define the Workload 🧠

A database cannot be evaluated without understanding the workload it must handle.

Let's divide LearnSphere operations into categories.

## 4.1 Transactional workload

Examples:

- Register student.
- Create enrolment.
- Submit quiz.
- Update payment status.

These operations often require transactions and integrity constraints.

## 4.2 Read-heavy workload

Examples:

- Open course catalogue.
- Retrieve lesson information.
- Display student profile.
- Retrieve learning progress.

## 4.3 Analytical workload

Examples:

- Calculate course completion rates.
- Generate teacher performance reports.
- Analyse quiz scores.
- Measure student engagement.

## 4.4 Search workload

Examples:

- Search course titles.
- Search lesson descriptions.
- Retrieve relevant learning resources.

## 4.5 Vector retrieval workload

Examples:

- Find semantically similar lessons.
- Retrieve related learning content.
- Search embeddings for RAG applications.

## 4.6 Workload classification

| Operation | Workload family | Important consideration |
|---|---|---|
| Registration | OLTP | Uniqueness and integrity |
| Enrolment | OLTP | Transaction correctness |
| Quiz submission | OLTP | Reliable writes |
| Course retrieval | Read-heavy | Query latency |
| Analytics | OLAP | Aggregation performance |
| Full-text search | Search | Relevance and retrieval |
| Semantic search | Vector | Similarity and recall |

## 4.7 Illustrative workload distribution

Suppose we design the following initial benchmark:

| Operation | Share |
|---|---:|
| SELECT | 65% |
| INSERT | 15% |
| UPDATE | 15% |
| DELETE | 5% |

These are hypothetical workload proportions for our exercise.

They are not measured LearnSphere traffic.

A real benchmark should derive its operation mix from application requirements, logs, production observations or a clearly documented forecast.

---

# 5. Phase 03 — Identify Candidate Database Technologies 🗂️

Now we identify potential technologies.

We should not evaluate every database in existence.

That would waste time.

Instead, select candidates relevant to the requirements.

## 5.1 Candidate A — MySQL

MySQL

Potential role:

- Transactional storage.
- Student records.
- Enrolments.
- Payment records.
- Learning progress.

Important capabilities:

- Relational tables.
- InnoDB transactions.
- Foreign keys.
- Indexes.
- Replication.
- Stored procedures and triggers.

## 5.2 Candidate B — PostgreSQL

PostgreSQL

Potential role:

- Transactional storage.
- Complex relational queries.
- JSONB workloads.
- Advanced indexing.
- Vector search through extensions such as pgvector.

## 5.3 Candidate C — MongoDB

MongoDB

Potential role:

- Document-oriented content.
- Flexible document structures.
- Suitable application-specific document workloads.

## 5.4 Candidate D — Redis

Redis

Potential role:

- Caching.
- Session storage.
- Rate limiting.
- Short-lived application state.

Redis also supports persistence and additional data structures.

It should not automatically be treated as a replacement for the primary transactional database.

## 5.5 Candidate E — ClickHouse

ClickHouse

Potential role:

- Large-scale analytical queries.
- Aggregations.
- Event analytics.
- Reporting workloads.

## 5.6 Candidate F — Qdrant

Qdrant

Potential role:

- Vector similarity retrieval.
- Semantic search.
- Embedding-based retrieval.

## 5.7 Candidate selection table

| Technology | Primary evaluation role |
|---|---|
| MySQL | Relational transactions |
| PostgreSQL | Relational transactions and advanced data features |
| MongoDB | Document workloads |
| Redis | Cache and key-value workloads |
| ClickHouse | Analytical workloads |
| Qdrant | Vector retrieval |

These technologies are not all direct replacements for one another.

A fair evaluation must compare candidates for the same requirement or evaluate their suitability for different architectural roles.

---

# 6. Phase 04 — Build the Logical Data Model 🧱

Before running database benchmarks, define the data.

A poor data model can make even a powerful database perform badly.

## 6.1 Identify entities

LearnSphere contains:

- Student.
- Teacher.
- Course.
- Lesson.
- Enrolment.
- Quiz.
- Quiz Attempt.
- Payment.

## 6.2 Define relationships

```text
STUDENT
   |
   | 1:N
   v
ENROLMENT
   |
   | N:1
   v
COURSE
   |
   | 1:N
   v
LESSON
```

A student may have multiple enrolments.

A course may contain multiple lessons.

## 6.3 Relational schema

```sql
CREATE TABLE students (
    student_id BIGINT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

```sql
CREATE TABLE courses (
    course_id BIGINT PRIMARY KEY,
    course_title VARCHAR(200) NOT NULL,
    category VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

```sql
CREATE TABLE enrolments (
    enrolment_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    course_id BIGINT NOT NULL,
    enrolled_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_enrolment_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_enrolment_course
        FOREIGN KEY (course_id)
        REFERENCES courses(course_id),

    CONSTRAINT uq_student_course
        UNIQUE (student_id, course_id)
);
```

## 6.4 Why this model matters

The model defines:

- Entity identity.
- Relationships.
- Referential integrity.
- Uniqueness.
- Data ownership.

It also provides a common logical foundation for comparing relational database candidates.

For cross-database benchmarking, account for differences in supported types, SQL syntax, transaction semantics and configuration.

---

# 7. Phase 05 — Define Evaluation Dimensions 🔬

Now we establish how candidates will be evaluated.

Use eight major dimensions.

| Dimension | Main question |
|---|---|
| Functional fit | Does it support required operations? |
| Performance | Does it meet workload objectives? |
| Consistency | Does it preserve required guarantees? |
| Scalability | Can it handle expected growth? |
| Reliability | How does it behave during failures? |
| Security | Can data and access be protected? |
| Operations | Can the team maintain it? |
| Cost | Is total ownership cost acceptable? |

## 7.1 Hard gates versus weighted criteria

This distinction is extremely important.

### Hard gates

A hard gate is a mandatory condition.

Example:

A payment database must support the transaction behaviour required by the payment workflow.

If a candidate cannot satisfy the requirement, reject it.

### Weighted criteria

Weighted criteria help compare candidates that satisfy the hard requirements.

Example:

- Performance.
- Operational simplicity.
- Cost.
- Ecosystem fit.

Do not allow a high performance score to compensate for failure of a mandatory security requirement.

---

# 8. Phase 06 — Design a Fair Benchmark 🧪

Now we test database performance.

Remember our previous L4 Module 02.

A benchmark is only useful when its conditions are documented.

## 8.1 Define the experiment

Example:

**Objective:** Compare MySQL and PostgreSQL under an equivalent LearnSphere transactional workload.

## 8.2 Control the environment

Record:

- CPU.
- RAM.
- Storage.
- Operating system.
- Database version.
- Configuration.
- Network.
- Dataset size.

## 8.3 Define the workload

Example:

```text
65% SELECT
15% INSERT
15% UPDATE
 5% DELETE
```

## 8.4 Define concurrency

Example experimental levels:

```text
5 clients
10 clients
20 clients
40 clients
```

These are proposed test levels, not performance recommendations.

## 8.5 Define measurement metrics

- Transactions per second.
- p50 latency.
- p95 latency.
- p99 latency.
- Error rate.
- CPU usage.
- Memory consumption.
- Storage I/O.

## 8.6 Run repeated experiments

Do not trust one result.

Perform multiple runs and inspect variability.

## 8.7 Validate correctness

A fast database that produces incorrect results is not a successful candidate.

---

# 9. Phase 07 — Build the Benchmark Experiment Matrix 📊

Let's design the experiment matrix.

| Experiment | Database | Workload | Concurrency | Main objective |
|---|---|---|---|---|
| E01 | MySQL | Read-heavy | 10 | Read performance |
| E02 | PostgreSQL | Read-heavy | 10 | Read performance |
| E03 | MySQL | Write-heavy | 10 | Write performance |
| E04 | PostgreSQL | Write-heavy | 10 | Write performance |
| E05 | MySQL | Mixed | 20 | Mixed workload |
| E06 | PostgreSQL | Mixed | 20 | Mixed workload |
| E07 | MySQL | Mixed | 40 | Concurrency behaviour |
| E08 | PostgreSQL | Mixed | 40 | Concurrency behaviour |

This is an experimental plan.

No result should be invented before the tests are executed.

## 9.1 Benchmark result template

| Metric | MySQL | PostgreSQL |
|---|---|---|
| Throughput | Pending measurement | Pending measurement |
| p50 latency | Pending measurement | Pending measurement |
| p95 latency | Pending measurement | Pending measurement |
| p99 latency | Pending measurement | Pending measurement |
| CPU | Pending measurement | Pending measurement |
| Memory | Pending measurement | Pending measurement |
| Error rate | Pending measurement | Pending measurement |

## 9.2 Interpret the evidence

Imagine MySQL has:

- Higher throughput.
- Similar p95 latency.
- Lower operational complexity for your team.

PostgreSQL has:

- Lower p99 latency.
- More suitable features for a specific advanced workload.
- Different operational requirements.

Which one wins?

That depends on the importance of those requirements.

There is no universal answer.

---

# 10. Phase 08 — Validate Transaction Correctness 🔐

Performance testing alone is insufficient.

We must verify correctness.

Consider course enrolment.

Suppose a course has only one available seat.

Two students try to enrol simultaneously.

A naive implementation could oversell the course.

## 10.1 Define the invariant

\[
Available\ Seats \geq 0
\]

And:

\[
Successful\ Enrolments \leq Course\ Capacity
\]

## 10.2 Example atomic update

```sql
START TRANSACTION;

UPDATE courses
SET available_seats = available_seats - 1
WHERE course_id = 501
  AND available_seats > 0;
```

The application must inspect the affected-row count.

If one row was updated, continue with the enrolment insert.

```sql
INSERT INTO enrolments (
    enrolment_id,
    student_id,
    course_id
)
VALUES (
    1001,
    101,
    501
);
```

Then commit.

If no row was updated, rollback or reject the enrolment.

The application must also handle duplicate enrolments and transaction errors.

## 10.3 Correctness testing checklist

- [ ] No duplicate enrolment.
- [ ] No negative seat count.
- [ ] Foreign keys remain valid.
- [ ] Failed transactions do not leave partial state.
- [ ] Concurrent updates preserve invariants.
- [ ] Retry behaviour does not duplicate business operations.

---

# 11. Phase 09 — Evaluate Consistency and Distributed Behaviour 🌐

Now evaluate distributed architecture requirements.

Imagine LearnSphere introduces read replicas.

A student updates their profile.

The primary stores the new profile.

The replica has not yet received the change.

The next read returns old information.

Is that acceptable?

It depends on the requirement.

## 11.1 Classify data by consistency requirement

| Data | Potential consistency requirement |
|---|---|
| Payment transaction | Strong transactional correctness |
| Enrolment | Strong transactional correctness |
| Student profile | Read-your-writes may be required |
| Course catalogue | Some temporary staleness may be acceptable |
| Analytics | Delayed updates may be acceptable |
| Search index | Eventual consistency may be acceptable |

These are proposed classifications, not universal rules.

## 11.2 Evaluate replication

Measure or investigate:

- Replication lag.
- Failure handling.
- Read routing.
- Failover.
- Recovery.
- Data-loss window.

## 11.3 Evaluate sharding

Ask:

- Is the current database reaching a measured capacity limit?
- Can the workload be partitioned?
- What is the sharding key?
- How will cross-shard queries work?
- How will rebalancing happen?

Do not introduce sharding merely because the system is growing.

---

# 12. Phase 10 — Evaluate Security 🔒

Security must be tested as a separate evaluation dimension.

## 12.1 Authentication

Check how database users authenticate.

## 12.2 Authorisation

Verify least-privilege access.

Example:

```sql
CREATE USER 'app_reader'@'localhost'
IDENTIFIED BY 'replace_with_a_secure_secret';
```

```sql
GRANT SELECT
ON learnsphere.*
TO 'app_reader'@'localhost';
```

This example is for a local lab.

Production credentials should be generated and stored securely.

## 12.3 Security validation

Check:

- User permissions.
- Network exposure.
- TLS.
- Secret management.
- Backup encryption.
- Audit requirements.
- Application parameterisation.
- Administrative access.

## 12.4 Security failure scenario

Imagine the application database user has permission to:

```sql
DROP DATABASE learnsphere;
```

Does the application need this permission?

Usually not.

Excessive privileges increase the impact of compromised credentials or application defects.

---

# 13. Phase 11 — Evaluate Reliability and Recovery 🛟

A production database must be recoverable.

Imagine the primary database is unavailable.

What happens next?

Your evaluation should include failure scenarios.

## 13.1 Failure scenario matrix

| Failure | Expected response |
|---|---|
| Database process crashes | Restart and recovery procedure |
| Primary server fails | Failover or restoration |
| Replica falls behind | Detect lag and adjust routing |
| Disk becomes full | Alert and capacity response |
| Backup is corrupted | Use another verified recovery point |
| Accidental deletion | Point-in-time or backup recovery |
| Network partition | Follow consistency and failover policy |

## 13.2 RPO and RTO

Define:

- Recovery Point Objective.
- Recovery Time Objective.

Then verify that the architecture and recovery procedures can meet them.

## 13.3 Backup validation

A backup file is not proof of recoverability.

Restore it in a separate environment.

Validate:

- Database integrity.
- Application compatibility.
- Required records.
- Recovery duration.

A tested restore is stronger evidence than a successful backup command.

---

# 14. Phase 12 — Evaluate Operational Complexity ⚙️

Two databases may have similar performance but very different operational requirements.

Evaluate:

- Installation.
- Configuration.
- Monitoring.
- Backup.
- Recovery.
- Upgrades.
- Security.
- Troubleshooting.
- Replication.
- Capacity management.

## 14.1 Operational comparison template

| Category | Candidate A | Candidate B |
|---|---|---|
| Installation | Evaluate | Evaluate |
| Monitoring | Evaluate | Evaluate |
| Backup | Evaluate | Evaluate |
| Recovery | Evaluate | Evaluate |
| Replication | Evaluate | Evaluate |
| Security | Evaluate | Evaluate |
| Upgrade process | Evaluate | Evaluate |
| Team familiarity | Evaluate | Evaluate |

The team should not select a technology without considering whether it can operate it reliably.

---

# 15. Phase 13 — Total Cost of Ownership 💰

Now calculate the complete cost.

## 15.1 Cost categories

```text
                 TOTAL COST
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
  INFRASTRUCTURE  OPERATIONS    LICENSING
       |             |             |
       v             v             v
    CPU/RAM       DBA TIME       LICENSE
    STORAGE       SUPPORT        SERVICE
    NETWORK       MONITORING
       |
       v
   BACKUP / RECOVERY
```

Other costs may include:

- Training.
- Migration.
- Security.
- Downtime.
- Future scaling.

## 15.2 Compare cost and value

A database with lower infrastructure cost may require more engineering time.

A managed database may cost more directly but reduce operational workload.

Evaluate total ownership cost over a defined period.

Do not compare only monthly server bills.

---

# 16. Phase 14 — Technology Decision Matrix ⚖️

Now combine the evaluation results.

Suppose we use these criteria:

| Criterion | Weight |
|---|---:|
| Functional fit | 20% |
| Performance | 20% |
| Reliability | 20% |
| Security | 15% |
| Operational simplicity | 15% |
| Cost | 10% |

Total:

\[
20+20+20+15+15+10=100\%
\]

Use a scoring scale from 1 to 5.

## 16.1 Hypothetical evaluation

| Criterion | Weight | MySQL | PostgreSQL |
|---|---:|---:|---:|
| Functional fit | 20 | 5 | 5 |
| Performance | 20 | 4 | 4 |
| Reliability | 20 | 4 | 5 |
| Security | 15 | 4 | 5 |
| Operational simplicity | 15 | 5 | 4 |
| Cost | 10 | 5 | 5 |

These are hypothetical scores for demonstrating the decision process.

They are not real product measurements or universal rankings.

## 16.2 Calculate MySQL score

\[
(0.20\times5)+(0.20\times4)
\]

\[
+(0.20\times4)+(0.15\times4)
\]

\[
+(0.15\times5)+(0.10\times5)
\]

\[
=4.35
\]

## 16.3 Calculate PostgreSQL score

\[
(0.20\times5)+(0.20\times4)
\]

\[
+(0.20\times5)+(0.15\times5)
\]

\[
+(0.15\times4)+(0.10\times5)
\]

\[
=4.60
\]

Under these illustrative assumptions, PostgreSQL receives the higher weighted score.

However, the final decision must still consider hard requirements, evidence quality, uncertainty and actual operational constraints.

A weighted score does not automatically prove that a candidate is better.

---

# 17. Phase 15 — Sensitivity Analysis 🔎

Imagine you change the importance of performance.

Initially:

```text
PERFORMANCE WEIGHT = 20%
```

Now the business says:

"Performance is extremely important."

You increase its weight to 40%.

Will the decision change?

Possibly.

This is sensitivity analysis.

It checks whether a decision remains stable when assumptions change.

## 17.1 Why it matters

A decision that changes dramatically after a small adjustment may be fragile.

You should investigate:

- Which criteria dominate the decision?
- Which scores are uncertain?
- Which assumptions are subjective?
- What happens under different business priorities?

## 17.2 Example scenarios

| Scenario | Main priority |
|---|---|
| Scenario A | Operational simplicity |
| Scenario B | Performance |
| Scenario C | Reliability |
| Scenario D | Lowest total cost |
| Scenario E | Advanced data capabilities |

Evaluate whether the preferred candidate changes.

---

# 18. Phase 16 — Architecture Decision Record 📝

Now document the final decision.

An ADR records the decision and the reasoning behind it.

## 18.1 Professional ADR structure

```text
ADR-001

TITLE:
Primary Database Selection

STATUS:
Proposed / Accepted / Rejected / Superseded

DATE:
Decision date

CONTEXT:
What problem are we solving?

REQUIREMENTS:
What must the system support?

CANDIDATES:
Which technologies were evaluated?

DECISION:
What was selected?

RATIONALE:
Why was it selected?

EVIDENCE:
Which tests and observations support the decision?

ALTERNATIVES:
Which options were rejected?

CONSEQUENCES:
What benefits and costs are expected?

RISKS:
What could go wrong?

VALIDATION:
How will we verify the design?

REVISIT CONDITIONS:
What future changes may require reconsideration?
```

## 18.2 Example decision statement

"LearnSphere will use a relational database as its primary transactional store because the core business domain requires structured relationships, integrity constraints and transactional operations. The final database choice will be confirmed after version-specific feature verification, representative benchmarking and operational evaluation."

Notice that the statement does not blindly declare a universal winner.

It explains the architectural role and required validation.

---

# 19. Phase 17 — Produce the Professional Evaluation Report 📄

Your final report should be understandable to both engineers and technical decision-makers.

## 19.1 Recommended report structure

### Section 1 — Executive Summary

Explain:

- The problem.
- The candidates.
- The selected recommendation.
- The most important evidence.
- The major trade-offs.

### Section 2 — Business Context

Describe LearnSphere.

### Section 3 — Requirements

List functional and non-functional requirements.

### Section 4 — Workload Analysis

Document the expected data access patterns.

### Section 5 — Candidate Technologies

Explain why each candidate was selected.

### Section 6 — Data Model

Show the conceptual and logical data model.

### Section 7 — Benchmark Methodology

Describe the environment and experiments.

### Section 8 — Results

Present actual measurements.

### Section 9 — Consistency and Reliability

Discuss transaction and recovery requirements.

### Section 10 — Security

Explain the security architecture.

### Section 11 — Cost Analysis

Estimate total ownership cost.

### Section 12 — Decision Matrix

Show evaluation scores and assumptions.

### Section 13 — Recommended Architecture

Present the final design.

### Section 14 — Risks and Limitations

Explain what remains uncertain.

### Section 15 — Validation Roadmap

Describe future testing and review requirements.

---

# 20. Phase 18 — Recommended Architecture Blueprint 🏗️

Let's assemble a possible LearnSphere architecture.

This is a proposed design to evaluate, not a validated production recommendation.

```text
                      USERS
                        |
                        v
                WEB / MOBILE CLIENT
                        |
                        v
                   API GATEWAY
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
      AUTH SERVICE  COURSE SERVICE  QUIZ SERVICE
          |             |             |
          +-------------+-------------+
                        |
                        v
                  APPLICATION LAYER
                        |
             +----------+----------+
             |                     |
             v                     v
          CACHE              CONNECTION POOL
             |                     |
             |                     v
             |              PRIMARY DATABASE
             |                     |
             |              +------+------+
             |              |             |
             |              v             v
             |           REPLICA       BACKUPS
             |
             v
         CACHE DATA

          EVENT / MESSAGE LAYER
                  |
       +----------+----------+
       |          |          |
       v          v          v
   ANALYTICS    SEARCH    NOTIFICATIONS
       |          |          |
       v          v          v
   ANALYTICAL   SEARCH    DELIVERY
   DATABASE     ENGINE    SERVICE
```

## 20.1 Architecture interpretation

The primary relational database owns critical transactional records.

A cache may reduce repeated reads.

A replica may support eligible read workloads.

Analytics can be isolated from critical transactional queries.

Search can use a specialised retrieval system when justified.

Notifications can process events asynchronously.

## 20.2 Important engineering warning

Every additional component increases:

- Failure modes.
- Monitoring requirements.
- Security responsibilities.
- Deployment complexity.
- Data synchronisation requirements.

Do not deploy this complete architecture simply because it looks impressive.

Start with the smallest architecture that satisfies the requirements.

Introduce additional components when measurements and product requirements justify them.

---

# 21. Capstone Experiment Catalogue 🧪

Your project should include the following experiments.

| Experiment | Objective | Evidence |
|---|---|---|
| E01 | Relational schema validation | Constraint tests |
| E02 | Read performance | Latency and throughput |
| E03 | Write performance | Transaction measurements |
| E04 | Index comparison | Query plans and timings |
| E05 | Concurrency scaling | Throughput and tail latency |
| E06 | Mixed workload | Representative benchmark |
| E07 | Transaction correctness | Invariant validation |
| E08 | Replication behaviour | Lag observations |
| E09 | Failure recovery | Recovery test |
| E10 | Security review | Permission and exposure audit |
| E11 | Cost comparison | TCO estimate |
| E12 | Architecture validation | Decision report |

Each experiment should document:

- Objective.
- Hypothesis.
- Environment.
- Procedure.
- Measurements.
- Results.
- Limitations.
- Conclusion.

---

# 22. Practical Lab 01 — Candidate Technology Research 🧪

## Objective

Build a shortlist of database candidates.

### Tasks

1. Identify the workload.
2. Identify mandatory requirements.
3. Select relevant candidates.
4. Review official documentation.
5. Record feature differences.
6. Identify unsupported assumptions.

### Deliverable

A candidate comparison document.

---

# 23. Practical Lab 02 — Relational Database Benchmark 🧪

## Objective

Compare MySQL and PostgreSQL.

### Tasks

1. Prepare equivalent schemas.
2. Load equivalent datasets.
3. Define representative queries.
4. Establish baseline measurements.
5. Run concurrency experiments.
6. Collect latency percentiles.
7. Record resource consumption.
8. Repeat tests.
9. Validate correctness.

### Deliverable

A reproducible benchmark report.

---

# 24. Practical Lab 03 — Transaction Correctness Validation 🧪

## Objective

Verify business invariants.

Test:

- Duplicate enrolments.
- Concurrent seat reservations.
- Transaction rollback.
- Deadlock recovery.
- Retry behaviour.

### Deliverable

A transaction correctness report with reproducible test cases.

---

# 25. Practical Lab 04 — Distributed Architecture Evaluation 🧪

## Objective

Evaluate replication and scaling.

### Tasks

1. Design primary-replica architecture.
2. Identify replica-readable operations.
3. Define replication lag handling.
4. Define failover requirements.
5. Evaluate sharding only if justified.
6. Identify cross-node transaction risks.

### Deliverable

A distributed architecture evaluation document.

---

# 26. Practical Lab 05 — Professional Decision Report 🧪

## Objective

Create the final architecture recommendation.

### Required contents

- Requirements.
- Workload.
- Candidate shortlist.
- Data model.
- Benchmark methodology.
- Measurements.
- Consistency analysis.
- Reliability analysis.
- Security review.
- TCO.
- Decision matrix.
- ADR.
- Architecture diagrams.
- Risks.
- Final recommendation.

### Deliverable

A professional database technology evaluation report.

---

# 27. Advanced Challenge — The Architecture Review Board 🧑‍⚖️

Imagine your recommendation is presented to five reviewers.

Each reviewer asks a different question.

### Reviewer 1 — Performance Engineer

"Show me the benchmark evidence."

### Reviewer 2 — Database Administrator

"How will you back up and recover the database?"

### Reviewer 3 — Security Engineer

"How will you protect credentials and sensitive records?"

### Reviewer 4 — Software Architect

"Why do you need multiple database technologies?"

### Reviewer 5 — Finance Manager

"What is the total cost of ownership?"

Your task is to defend the design with evidence.

If you cannot answer a question, record it as an unresolved risk.

Do not invent an answer to make the architecture look complete.

---

# 28. Common Capstone Mistakes 🚨

| Mistake | Correct engineering behaviour |
|---|---|
| Choosing before analysing requirements | Start with problem discovery |
| Comparing unrelated databases as direct replacements | Compare within the correct workload |
| Inventing benchmark results | Measure actual performance |
| Ignoring errors | Record failed operations |
| Comparing incompatible configurations | Document and align conditions |
| Ignoring transaction correctness | Validate invariants |
| Treating weighted scores as facts | Document assumptions |
| Ignoring operational costs | Calculate TCO |
| Adding unnecessary databases | Justify every component |
| Ignoring recovery | Test restoration |
| Ignoring uncertainty | Document limitations |
| Producing diagrams without rationale | Explain architectural decisions |

---

# 29. AKTU and GATE Preparation 🎓

## Important theory questions

1. What is a database engineering capstone?
2. Explain functional and non-functional requirements.
3. What is workload analysis?
4. Explain hard requirements and weighted criteria.
5. Why is representative benchmarking important?
6. Explain comparative database evaluation.
7. What is an Architecture Decision Record?
8. Explain total cost of ownership.
9. What is sensitivity analysis?
10. Explain architecture validation.
11. Why must transaction correctness be tested?
12. Explain replica lag.
13. What is the purpose of recovery testing?
14. Explain operational complexity.
15. Why should database selection be workload-driven?

## Numerical practice

### Question 1 — Weighted score

A candidate receives:

- Functional fit: 5, weight 30%.
- Performance: 4, weight 25%.
- Reliability: 4, weight 25%.
- Cost: 3, weight 20%.

Calculate the score.

\[
Score=(0.30\times5)+(0.25\times4)
\]

\[
+(0.25\times4)+(0.20\times3)
\]

\[
=1.5+1+1+0.6
\]

\[
=4.1
\]

Final score:

\[
4.1/5
\]

### Question 2 — Storage estimation

Initial data:

\[
150GB
\]

Monthly growth:

\[
20GB
\]

Period:

\[
18\ months
\]

Estimated size:

\[
150+(20\times18)=510GB
\]

This is a linear estimate and excludes indexes, logs, backups and operational overhead.

### Question 3 — Availability

Suppose a system has 99.9% availability over 365 days.

Total annual minutes:

\[
365\times24\times60=525600
\]

Unavailable fraction:

\[
1-0.999=0.001
\]

Expected unavailable time:

\[
525600\times0.001=525.6\ minutes
\]

That is approximately 8 hours and 45.6 minutes.

---

# 30. Professional Evaluation Report — Final Submission Checklist 🏆

## Requirements

- [ ] Business context documented.
- [ ] Functional requirements documented.
- [ ] Non-functional requirements documented.
- [ ] Hard constraints identified.
- [ ] Workload defined.

## Technology evaluation

- [ ] Candidate technologies selected.
- [ ] Database families classified.
- [ ] Data models evaluated.
- [ ] Workload suitability assessed.
- [ ] Version-specific capabilities checked.

## Performance

- [ ] Benchmark methodology documented.
- [ ] Baseline established.
- [ ] Multiple runs completed.
- [ ] Percentiles measured.
- [ ] Errors recorded.
- [ ] Resource consumption recorded.
- [ ] Results reproducible.

## Consistency and reliability

- [ ] Transaction correctness validated.
- [ ] Replication behaviour evaluated.
- [ ] Failover requirements documented.
- [ ] RPO defined.
- [ ] RTO defined.
- [ ] Backup restoration tested.

## Security

- [ ] Least privilege reviewed.
- [ ] Authentication reviewed.
- [ ] Network exposure reviewed.
- [ ] Secret management reviewed.
- [ ] Backup protection reviewed.

## Architecture

- [ ] System context diagram prepared.
- [ ] Data model documented.
- [ ] Architecture diagram prepared.
- [ ] Data ownership defined.
- [ ] Technology choices justified.
- [ ] Risks documented.

## Decision

- [ ] Decision matrix completed.
- [ ] TCO estimated.
- [ ] Sensitivity analysis considered.
- [ ] ADR prepared.
- [ ] Final recommendation written.
- [ ] Limitations documented.

---

# 31. MySQL L4 — Final Level Completion Review 🎉

Congratulations!

You have reached the end of the MySQL L4 learning roadmap.

Let's review all five modules.

| Module | Topic | Main competency |
|---|---|---|
| M01 | Database Families, Architecture Comparison and Workload Suitability | Understand technology families |
| M02 | Database Performance Evaluation, Benchmark Methodology and Workload Analysis | Measure and compare performance |
| M03 | Consistency, Transactions, Scalability and Distributed Database Trade-offs | Evaluate distributed behaviour |
| M04 | Database Architecture Selection, System Design and Technology Decision Engineering | Design defensible architectures |
| M05 | Comparative Engineering Capstone, Technology Validation and Professional Evaluation Report | Validate and justify technology decisions |

## 31.1 What should you now be able to do?

After completing the practical work, you should be able to:

1. Identify database requirements.
2. Classify application workloads.
3. Shortlist appropriate database technologies.
4. Design representative benchmarks.
5. Interpret performance measurements.
6. Evaluate consistency requirements.
7. Understand distributed-system trade-offs.
8. Design database architecture.
9. Evaluate security and reliability.
10. Calculate operational costs.
11. Document technical decisions.
12. Defend architecture recommendations.

---

# 32. What Comes After L4? 🌉

Our journey is not over.

Remember the six mastery levels.

```text id="m7h1xs"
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

We have completed the L4 learning roadmap.

Now the next challenge is L5.

## MySQL L5 — Operate

The next level focuses on production operations.

We will learn to:

- Deploy database infrastructure.
- Configure production security.
- Operate high-availability systems.
- Manage backups.
- Perform disaster recovery.
- Monitor production databases.
- Investigate incidents.
- Plan capacity.
- Automate operations.
- Maintain service reliability.

The difference is important.

L4 asks:

"Which architecture should we choose, and why?"

L5 asks:

"How do we operate that architecture safely in the real world?"

---

# 33. Final Engineering Philosophy 💡

A database technology should never be selected because it is fashionable.

A database should be selected because it satisfies the actual workload, data model, consistency requirements, security constraints, operational capabilities and financial limitations.

A professional engineer does not merely say:

"My database is faster."

A professional engineer says:

"Under the documented workload and experimental conditions, this architecture met the required objectives, preserved the necessary correctness guarantees and provided an acceptable operational cost."

That is the difference between using technology and engineering with technology. 🧠

---

# MySQL L4 Completion Status 🏁

**Learning material:** All five modules complete.

**Conceptual mastery:** Requires independent explanation and assessment.

**Practical mastery:** Pending completion of the comparative experiments.

**Professional evidence:** Requires a completed evaluation report, benchmark results, architecture diagrams and ADRs.

**Progression:** Ready to begin MySQL L5 — Operate after the L4 practical assessment.
