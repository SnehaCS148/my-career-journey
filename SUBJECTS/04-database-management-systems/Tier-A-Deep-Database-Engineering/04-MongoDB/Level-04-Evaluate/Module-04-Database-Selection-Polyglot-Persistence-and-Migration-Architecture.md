# 🏗️ MODULE 04 — DATABASE SELECTION, POLYGLOT PERSISTENCE & MIGRATION ARCHITECTURE

> **Level:** MongoDB L4 — Evaluate  
> **Module:** 04 of 05  
> **Learning Stage:** Performance Engineer → Database Architect  
> **Primary Focus:** Database selection, workload-to-technology mapping, polyglot persistence, database integration, migration engineering and architecture evolution.

---

# 🌌 01. Welcome to Module 04

Imagine you're building a large technology platform.

Let's call it **DHritii CampusFlow**. 🎓

Initially, everything is small.

You have:

- Student profiles.
- Course information.
- Attendance records.
- Assignments.
- Examination results.
- Payments.
- Notifications.
- Learning analytics.

You start with MongoDB.

Everything works.

Then the application grows.

Suddenly, different parts of your platform develop different requirements.

Your payment system requires strong transactional guarantees.

Your analytics engine needs to process millions of records efficiently.

Your notification system needs extremely fast key-value access.

Your learning platform needs semantic vector search.

Your relationship-heavy features need graph traversal.

Your application now has several different data problems.

And one question becomes unavoidable:

**Should we use MongoDB for absolutely everything?**

Not necessarily.

Different database technologies are engineered around different storage models, access patterns and operational requirements.

This brings us to an important engineering principle:

> The best database architecture is not necessarily the architecture with the fewest databases. It is the architecture that satisfies application requirements with acceptable complexity, cost and operational risk.

This module teaches you how to make those decisions.

---

# 🎯 02. Module Mission

The mission of Module 04 is to develop the ability to select, integrate and migrate database technologies using systematic engineering reasoning.

By the end, you should be able to:

1. Translate application requirements into database requirements.
2. Identify suitable database technologies for different workloads.
3. Evaluate database selection criteria.
4. Understand polyglot persistence.
5. Design applications using multiple database technologies.
6. Understand database ownership and data boundaries.
7. Design integration between heterogeneous databases.
8. Understand data synchronisation.
9. Evaluate consistency between multiple databases.
10. Understand database migration strategies.
11. Design schema and data migration workflows.
12. Perform validation after migration.
13. Plan rollback and recovery.
14. Evaluate migration risks.
15. Prepare architecture decision records.
16. Defend database architecture choices using technical evidence.

We are moving from:

**"I understand databases."**

To:

**"I can choose, integrate and evolve database architectures."**

---

# 🗺️ 03. Learning Architecture

```text
                 MODULE 04
                     |
                     v
             DATABASE SELECTION
                     |
          +----------+----------+
          |          |          |
          v          v          v
      REQUIREMENTS  DATABASE   ARCHITECTURE
       ANALYSIS     EVALUATION   DESIGN
          |          |          |
          +----------+----------+
                     |
                     v
             POLYGLOT PERSISTENCE
                     |
                     v
             DATABASE INTEGRATION
                     |
                     v
             MIGRATION ENGINEERING
                     |
                     v
              RISK & VALIDATION
                     |
                     v
              FINAL ARCHITECTURE
```

## 📚 Chapter Roadmap

| Chapter | Title | Primary Learning Outcome |
|---|---|---|
| CH01 | Database Selection Fundamentals and Requirement-Driven Technology Mapping | Learn how to select databases using application requirements |
| CH02 | Polyglot Persistence and Multi-Database Application Architecture | Understand how multiple database technologies coexist in one application |
| CH03 | Database Integration, Synchronisation and Data Consistency Across Systems | Build reliable communication and data synchronisation between databases |
| CH04 | Database Migration Engineering, Strategies and Execution | Design and execute controlled database migrations |
| CH05 | Migration Validation, Risk Management and Architecture Evolution | Evaluate migration correctness, operational risk and long-term architecture decisions |

---

# 🎓 04. Central Engineering Scenario — DHritii CampusFlow

Throughout this module, we will engineer a realistic multi-database architecture.

## Application Overview

DHritii CampusFlow is a hypothetical university platform.

It contains:

| Application Component | Main Responsibility |
|---|---|
| Student Service | Student profiles and preferences |
| Course Service | Course information and learning content |
| Enrollment Service | Course registration |
| Payment Service | Financial transactions |
| Attendance Service | Attendance records |
| Notification Service | User notifications |
| Analytics Service | Reports and statistics |
| Search Service | Search across application content |
| Recommendation Service | Personalised recommendations |

Initially, the entire application uses MongoDB.

As requirements increase, we investigate whether other technologies should handle particular workloads.

## Possible Architecture

```text
                   DHritii CampusFlow
                           |
                 +---------+---------+
                 |         |         |
                 v         v         v
              STUDENT   PAYMENT   ANALYTICS
              SERVICE   SERVICE    SERVICE
                 |         |         |
                 v         v         v
              MongoDB  PostgreSQL ClickHouse
                 |
       +---------+----------+
       |         |          |
       v         v          v
     REDIS     QDRANT      NEO4J
    CACHE      VECTOR      GRAPH
               SEARCH      DATA
```

This is an illustrative architecture, not a universal recommendation.

The actual selection must be justified by workload requirements, consistency needs, performance measurements and operational capabilities.

---

# 🧠 05. CH01 — Database Selection Fundamentals and Requirement-Driven Technology Mapping

## Mission

Understand how engineers choose database technologies based on the problems an application needs to solve.

We will start with a simple question:

Why do we have so many database technologies?

Because different applications have different data requirements.

A banking application, social network, search engine and analytics platform do not necessarily need identical database behaviour.

### 5.1 Understanding Database Selection

- What is database selection?
- Why database selection matters.
- Database technology versus database product.
- Database model versus deployment architecture.
- Application requirements.
- Functional requirements.
- Non-functional requirements.
- Technical constraints.
- Business constraints.

### 5.2 Requirement Analysis

- Data structure.
- Data volume.
- Data velocity.
- Data variety.
- Read patterns.
- Write patterns.
- Query complexity.
- Relationship complexity.
- Transaction requirements.
- Consistency requirements.
- Availability requirements.
- Latency requirements.
- Scalability requirements.

### 5.3 Database Selection Criteria

- Data modelling flexibility.
- Query capabilities.
- Indexing.
- Transaction support.
- Consistency guarantees.
- Replication.
- Partitioning.
- Horizontal scalability.
- Performance.
- Reliability.
- Security.
- Operational complexity.
- Infrastructure cost.
- Developer productivity.
- Ecosystem maturity.

### 5.4 Technology-to-Workload Mapping

Evaluate suitable technologies for:

- Transactional workloads.
- Document-oriented applications.
- Key-value access.
- Wide-column workloads.
- Graph traversal.
- Time-series data.
- Vector search.
- Full-text search.
- Analytical processing.
- Embedded application storage.
- Distributed SQL workloads.

### 5.5 Database Selection Mistakes

- Selecting technologies because they are popular.
- Selecting technologies without workload analysis.
- Overengineering small applications.
- Ignoring operational complexity.
- Ignoring migration costs.
- Ignoring consistency requirements.
- Assuming horizontal scalability is always necessary.
- Treating benchmark results as universal truth.
- Ignoring team expertise.
- Choosing technologies without evaluating failure scenarios.

### Practical Labs

**Lab 01 — Requirement Extraction Engine**

Convert application requirements into structured database requirements.

**Lab 02 — Workload Classification**

Classify application workloads into transactional, analytical, search, graph, key-value and other categories.

**Lab 03 — Database Evaluation Matrix**

Create a configurable scoring framework for database technologies.

**Lab 04 — Technology Mapping**

Map CampusFlow components to candidate database technologies.

**Lab 05 — Selection Decision Report**

Produce a requirement-driven database selection report.

### Deliverable

A documented database selection matrix with evidence-backed reasoning.

---

# 🌐 06. CH02 — Polyglot Persistence and Multi-Database Application Architecture

## Mission

Understand how an application can use multiple database technologies without becoming an unmanageable collection of disconnected systems.

### 6.1 Understanding Polyglot Persistence

- What is polyglot persistence?
- Why multiple databases may be necessary.
- Single-database architecture.
- Multi-database architecture.
- Database specialisation.
- Workload separation.
- Data ownership.
- Technology boundaries.
- Advantages.
- Disadvantages.

### 6.2 Database Roles

- Primary operational database.
- Secondary database.
- Cache database.
- Search database.
- Analytical database.
- Graph database.
- Vector database.
- Event store.
- Time-series database.
- Embedded database.

### 6.3 Database Architecture Patterns

- Database-per-service.
- Shared database architecture.
- Database-per-tenant.
- Read replicas.
- CQRS.
- Event-driven architecture.
- Materialised views.
- Data warehouse integration.
- Search indexing pipeline.
- Cache-aside architecture.

### 6.4 Multi-Database Application Design

- Application-to-database communication.
- Database adapters.
- Repository pattern.
- Data access layer.
- Connection management.
- Configuration management.
- Credentials and secrets.
- Service boundaries.
- Database ownership.
- Failure isolation.

### 6.5 Polyglot Persistence Trade-offs

Advantages:

- Workload-specific optimisation.
- Technology specialisation.
- Independent scaling.
- Better alignment between data model and use case.

Challenges:

- More infrastructure.
- Multiple operational interfaces.
- Data synchronisation.
- Cross-database consistency.
- Increased monitoring complexity.
- More failure scenarios.
- Higher maintenance cost.

### 6.6 Practical Architecture Design

Design a CampusFlow architecture using suitable combinations of:

- MongoDB.
- PostgreSQL.
- Redis.
- Qdrant.
- Neo4j.
- ClickHouse.
- SQLite.

Do not introduce a database merely because it exists.

Every database must solve a defined application problem.

### Practical Labs

**Lab 01 — Single Database Architecture**

Implement a simplified application using MongoDB.

**Lab 02 — Multi-Database Architecture**

Introduce additional databases for distinct workloads.

**Lab 03 — Database Adapter Layer**

Create reusable application interfaces for different database systems.

**Lab 04 — Data Ownership Model**

Define which service owns which data.

**Lab 05 — Architecture Comparison**

Compare single-database and polyglot persistence architectures.

### Deliverable

A complete multi-database application architecture with documented ownership boundaries.

---

# 🔗 07. CH03 — Database Integration, Synchronisation and Data Consistency Across Systems

## Mission

Learn how multiple databases exchange information while maintaining reliable application behaviour.

Imagine a student completes a course.

The event may need to update:

- MongoDB student progress.
- PostgreSQL academic records.
- Redis cached information.
- ClickHouse analytics.
- Qdrant recommendation-related information.

But what happens if one database succeeds and another fails?

This is where integration engineering becomes important.

### 7.1 Database Integration Fundamentals

- What is database integration?
- Heterogeneous databases.
- Database connectors.
- Drivers.
- Database APIs.
- Application integration.
- Service-to-service communication.
- Data exchange formats.
- JSON.
- BSON.
- SQL.
- Event messages.

### 7.2 Data Synchronisation

- What is synchronisation?
- One-way synchronisation.
- Two-way synchronisation.
- Full synchronisation.
- Incremental synchronisation.
- Change Data Capture.
- Event-driven synchronisation.
- Batch synchronisation.
- Streaming synchronisation.
- Synchronisation lag.

### 7.3 Change Data Capture

- CDC fundamentals.
- Database change events.
- Insert events.
- Update events.
- Delete events.
- Change streams.
- Event processing.
- Checkpoints.
- Resume tokens.
- Duplicate event handling.
- Event ordering considerations.

### 7.4 Consistency Across Databases

- Local transaction boundaries.
- Cross-database consistency.
- Eventual consistency.
- Read-your-writes expectations.
- Stale data.
- Synchronisation delay.
- Conflict resolution.
- Idempotent processing.
- Retry mechanisms.
- Dead-letter queues.

### 7.5 Distributed Transaction Patterns

- Why cross-database transactions are difficult.
- Two-phase commit.
- Transaction coordinator.
- Prepare phase.
- Commit phase.
- Abort phase.
- Saga pattern.
- Compensating transactions.
- Outbox pattern.
- Inbox pattern.

### 7.6 Reliability Engineering

- Retry policies.
- Exponential backoff.
- Duplicate delivery.
- At-least-once processing.
- At-most-once processing.
- Effectively-once application behaviour.
- Poison messages.
- Failure recovery.
- Event replay.
- Observability.

### Practical Labs

**Lab 01 — Multi-Database Connector**

Connect MongoDB and PostgreSQL through Python.

**Lab 02 — Data Synchronisation**

Synchronise selected CampusFlow records.

**Lab 03 — Change Event Processing**

Build an event-processing pipeline.

**Lab 04 — Idempotent Consumer**

Handle repeated events safely.

**Lab 05 — Failure Recovery**

Simulate partial synchronisation failures and implement recovery.

**Lab 06 — Outbox Experiment**

Build an application-level outbox workflow.

### Deliverable

A reliable database integration and synchronisation framework.

---

# 🚚 08. CH04 — Database Migration Engineering, Strategies and Execution

## Mission

Understand how data and applications move from one database architecture to another without unnecessary downtime or data loss.

Imagine CampusFlow initially uses MongoDB.

After analysing its financial workload, the engineering team decides to introduce PostgreSQL for a particular service.

Now we need to move data.

But migration is not simply:

```text
OLD DATABASE
      |
      v
COPY DATA
      |
      v
NEW DATABASE
```

Real migration requires planning, transformation, validation and recovery.

### 8.1 Migration Fundamentals

- What is database migration?
- Why migrations happen.
- Database replacement.
- Database consolidation.
- Database splitting.
- Database version upgrades.
- Schema migration.
- Data migration.
- Application migration.
- Infrastructure migration.

### 8.2 Migration Planning

- Migration objectives.
- Scope identification.
- Source database analysis.
- Target database analysis.
- Data inventory.
- Schema inventory.
- Data dependency analysis.
- Application dependency analysis.
- Migration constraints.
- Downtime requirements.
- Rollback requirements.

### 8.3 Migration Strategies

- Big-bang migration.
- Phased migration.
- Parallel run.
- Blue-green migration.
- Rolling migration.
- Shadow reads.
- Dual writes.
- Change Data Capture migration.
- Strangler pattern.

### 8.4 Schema Transformation

- Source schema.
- Target schema.
- Type mapping.
- Field mapping.
- Relationship transformation.
- Normalisation.
- Denormalisation.
- Data validation.
- Missing fields.
- Null handling.
- Default values.
- Schema versioning.

### 8.5 Data Migration Engineering

- Data extraction.
- Data transformation.
- Data loading.
- ETL.
- ELT.
- Batch processing.
- Incremental migration.
- Bulk loading.
- Checkpointing.
- Resume capability.
- Error handling.
- Duplicate prevention.

### 8.6 Migration Execution

- Pre-migration backup.
- Environment preparation.
- Initial data copy.
- Incremental synchronisation.
- Validation.
- Application cutover.
- Traffic switching.
- Monitoring.
- Rollback decision.
- Post-migration verification.

### Practical Labs

**Lab 01 — MongoDB Export Pipeline**

Extract structured data from MongoDB.

**Lab 02 — Schema Transformation Engine**

Transform source records into target database structures.

**Lab 03 — MongoDB-to-PostgreSQL Migration**

Implement a controlled migration pipeline.

**Lab 04 — Incremental Migration**

Migrate newly changed records after the initial data transfer.

**Lab 05 — Migration Checkpointing**

Implement resumable migration jobs.

**Lab 06 — Migration Failure Simulation**

Simulate interrupted migration and recover safely.

### Deliverable

A reproducible database migration framework with validation and recovery capabilities.

---

# 🛡️ 09. CH05 — Migration Validation, Risk Management and Architecture Evolution

## Mission

Understand how to determine whether a migration actually succeeded and how to evaluate the long-term health of the resulting architecture.

A migration that finishes without an error is not automatically successful.

We must prove that the migrated application behaves correctly.

### 9.1 Migration Validation

- Record-count validation.
- Schema validation.
- Field-level validation.
- Data-type validation.
- Referential integrity.
- Null-value validation.
- Duplicate detection.
- Aggregation comparison.
- Hash-based validation.
- Sample-based validation.
- Full validation.
- Application-level validation.

### 9.2 Data Quality

- Missing records.
- Duplicate records.
- Invalid values.
- Truncated values.
- Encoding problems.
- Precision loss.
- Date and timezone issues.
- Incorrect field mapping.
- Broken relationships.
- Inconsistent application state.

### 9.3 Migration Risk Management

- Data loss risk.
- Downtime risk.
- Performance risk.
- Compatibility risk.
- Security risk.
- Synchronisation risk.
- Rollback failure.
- Operational readiness.
- Dependency risk.
- Human error.

### 9.4 Migration Recovery

- Rollback planning.
- Backup restoration.
- Migration checkpoints.
- Reverse transformation limitations.
- Write freeze.
- Traffic reversal.
- Recovery point objective.
- Recovery time objective.
- Post-recovery validation.

### 9.5 Architecture Evolution

- Architecture debt.
- Database proliferation.
- Technology lifecycle.
- Service boundaries.
- Database consolidation.
- Database replacement.
- Workload redistribution.
- Operational maturity.
- Long-term maintainability.

### 9.6 Architecture Decision Records

- What is an ADR?
- Why ADRs matter.
- Context.
- Problem statement.
- Considered alternatives.
- Decision.
- Consequences.
- Rejected alternatives.
- Evidence.
- Review conditions.

### Practical Labs

**Lab 01 — Migration Validator**

Compare source and target datasets.

**Lab 02 — Data Integrity Auditor**

Detect missing, duplicated and invalid records.

**Lab 03 — Migration Risk Register**

Create a structured risk evaluation system.

**Lab 04 — Rollback Simulation**

Demonstrate recovery from an unsuccessful migration.

**Lab 05 — Architecture Decision Record**

Document a complete database architecture decision.

**Lab 06 — Final CampusFlow Architecture Review**

Evaluate the complete multi-database architecture.

### Deliverable

A complete migration validation and architecture decision report.

---

# 🧰 10. Engineering Technology Stack

We will use technologies according to their role.

| Technology | Purpose |
|---|---|
| Python | Migration and integration engineering |
| MongoDB | Source and target document database |
| PostgreSQL | Relational data storage |
| MySQL | Relational database comparison |
| SQLite | Local migration experiments |
| Redis | Caching and fast key-value access |
| Qdrant | Vector search integration |
| Neo4j | Graph data integration |
| ClickHouse | Analytical data integration |
| Docker | Reproducible infrastructure |
| Pytest | Automated testing |
| Pandas | Data transformation and validation |
| SQLAlchemy | Relational database abstraction |
| PyMongo | MongoDB connectivity |
| Git | Version control |

Additional tools may be introduced when a practical experiment requires them.

---

# 📁 11. Suggested Project Structure

```text
04-database-selection-polyglot-persistence-and-migration-architecture/
│
├── README.md
│
├── 01-database-selection/
│   ├── 01-database-selection-and-requirement-mapping.md
│   ├── requirements/
│   ├── evaluators/
│   ├── scoring/
│   ├── tests/
│   └── README.md
│
├── 02-polyglot-persistence/
│   ├── 02-polyglot-persistence-and-multi-database-architecture.md
│   ├── services/
│   ├── adapters/
│   ├── configurations/
│   ├── tests/
│   └── README.md
│
├── 03-database-integration/
│   ├── 03-database-integration-and-synchronisation.md
│   ├── connectors/
│   ├── events/
│   ├── synchronisation/
│   ├── reliability/
│   ├── tests/
│   └── README.md
│
├── 04-database-migration/
│   ├── 04-database-migration-engineering.md
│   ├── extraction/
│   ├── transformation/
│   ├── loading/
│   ├── checkpoints/
│   ├── recovery/
│   ├── tests/
│   └── README.md
│
├── 05-validation-and-architecture-evolution/
│   ├── 05-migration-validation-and-architecture-evolution.md
│   ├── validators/
│   ├── auditors/
│   ├── risk_analysis/
│   ├── adr/
│   ├── reports/
│   ├── tests/
│   └── README.md
│
├── shared/
│   ├── campusflow/
│   ├── database_adapters/
│   ├── schemas/
│   ├── utilities/
│   └── test_data/
│
├── infrastructure/
│   ├── docker/
│   ├── environments/
│   └── configurations/
│
├── documentation/
│   ├── architecture/
│   ├── diagrams/
│   ├── migration_plans/
│   ├── risk_registers/
│   └── decisions/
│
└── final-deliverables/
    ├── database-selection-report.md
    ├── polyglot-architecture-report.md
    ├── migration-validation-report.md
    ├── risk-assessment.md
    └── final-architecture-decision.md
```

This is the planned implementation structure. Files and folders will be introduced as their corresponding chapters are implemented.

---

# 💻 12. Mandatory Engineering Code Requirement

## 🚨 Minimum 3,000 Meaningful Lines of Code

This module must contribute at least **3,000 meaningful lines of practical engineering code**.

Our planned target is 3,500 LOC to provide a margin.

### Planned LOC Allocation

| Engineering Component | Target LOC |
|---|---:|
| Requirement analysis and database selection framework | 500 |
| Multi-database architecture and adapters | 550 |
| Database integration and synchronisation | 650 |
| Migration extraction, transformation and loading | 750 |
| Validation, auditing and recovery | 550 |
| Testing, utilities and integration | 500 |
| **Total Planned** | **3,500 LOC** |

### Required Implementation Areas

- Database selection evaluator.
- Requirement classification engine.
- Technology evaluation matrix.
- MongoDB integration.
- PostgreSQL integration.
- MySQL integration.
- SQLite integration.
- Redis integration experiments.
- Database adapter abstraction.
- Data ownership definitions.
- Database connector management.
- Data synchronisation.
- Event processing.
- Change event handling.
- Retry mechanisms.
- Idempotent consumers.
- Migration extraction.
- Data transformation.
- Migration loading.
- Schema mapping.
- Incremental migration.
- Migration checkpointing.
- Migration validation.
- Data integrity auditing.
- Duplicate detection.
- Recovery utilities.
- Automated tests.
- Logging and error handling.

### LOC Integrity Rules

The 3,500 LOC figure is a planned target, not completed implementation.

Only meaningful implemented and reviewed code counts.

Do not use:

- Artificially padded files.
- Repeated boilerplate.
- Duplicate code.
- Empty functions.
- Unnecessary comments.
- Generated filler.

The objective is a reusable database selection, integration and migration engineering toolkit.

---

# 🔬 13. Engineering Experiment Standards

Every major experiment must include:

1. Objective.
2. Problem statement.
3. Hypothesis.
4. Source architecture.
5. Target architecture.
6. Dataset.
7. Configuration.
8. Execution procedure.
9. Observed behaviour.
10. Failure cases.
11. Validation results.
12. Performance impact.
13. Operational trade-offs.
14. Engineering conclusion.

### Example — MongoDB to PostgreSQL Migration

**Problem:**

A CampusFlow service needs to migrate selected records from MongoDB to PostgreSQL.

**Investigation:**

1. Identify source collections.
2. Identify target relational tables.
3. Define field mappings.
4. Define relationship mappings.
5. Extract source records.
6. Transform documents into relational structures.
7. Load target records.
8. Validate record counts.
9. Validate important field values.
10. Check duplicate records.
11. Test application queries.
12. Record migration duration.
13. Investigate failures.
14. Document rollback limitations.

**Important:** Successful record insertion alone does not prove a successful migration.

---

# 🏭 14. Industry Applications

| Industry | Database Engineering Problem |
|---|---|
| Banking | Migration and transaction correctness |
| E-commerce | Polyglot persistence and workload separation |
| Healthcare | Data integrity and controlled migration |
| Social networks | Graph, search and operational database integration |
| SaaS | Database-per-service architecture |
| Education | Multi-database learning platforms |
| Fintech | Transactional database architecture |
| AI platforms | Operational and vector database integration |
| Analytics | Operational-to-analytical data pipelines |
| IoT | High-volume ingestion and analytical storage |

For every case study, investigate:

- Business requirements.
- Data ownership.
- Workload characteristics.
- Database alternatives.
- Integration boundaries.
- Consistency requirements.
- Migration risks.
- Infrastructure costs.
- Operational complexity.

---

# 🎓 15. AKTU + GATE Integration

## AKTU Preparation

Relevant database concepts:

- Database architecture.
- Database selection.
- Distributed database systems.
- Database integration.
- Data independence.
- Data migration.
- Transactions.
- Database security.
- Query processing.
- Database administration.

Practice:

- Definitions.
- Short-answer questions.
- Long-answer questions.
- Architecture diagrams.
- Comparison questions.
- Scenario-based questions.

## GATE Preparation

Connect the module with:

- Relational data modelling.
- Functional dependencies.
- Normalisation.
- Transactions.
- Concurrency control.
- Serializability.
- Indexing.
- Query processing.
- Distributed database concepts.

The primary objective is to understand how theoretical database principles influence practical architecture decisions.

---

# 🧠 16. Chapter Teaching Standard

Every explained Markdown chapter follows our established learning progression:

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

### Teaching Expectations

Every chapter must:

- Start from zero assumptions.
- Explain technical terminology.
- Build intuition before complex theory.
- Explain why a technology or architecture exists.
- Explain internal working.
- Include accurate architecture diagrams.
- Include practical code.
- Include debugging examples.
- Include failure scenarios.
- Include industry applications.
- Include trade-off analysis.
- Include AKTU and GATE preparation.
- Finish with independent engineering challenges.

### Visual Learning

Use:

- Mermaid architecture diagrams.
- Data flow diagrams.
- Database interaction maps.
- Migration timelines.
- Source-to-target transformation illustrations.
- Failure scenario walkthroughs.
- Before-and-after architecture comparisons.
- Decision trees.
- Engineering trade-off matrices.

Concepts should be visualised wherever visual structure makes them easier to understand.

---

# 🏆 17. Final Module Assessment

## Assessment A — Database Selection

Given an application with multiple workloads:

- Identify requirements.
- Classify workloads.
- Evaluate candidate technologies.
- Create a selection matrix.
- Justify the final choice.

## Assessment B — Polyglot Persistence

Design a multi-database application.

Explain:

- Why each database exists.
- Which service owns its data.
- How applications communicate with it.
- What happens when a database becomes unavailable.

## Assessment C — Database Integration

Build a synchronisation pipeline.

Demonstrate:

- Event processing.
- Retry handling.
- Duplicate handling.
- Synchronisation validation.
- Recovery from failure.

## Assessment D — Database Migration

Migrate a defined dataset from MongoDB to PostgreSQL.

Demonstrate:

- Extraction.
- Transformation.
- Loading.
- Schema mapping.
- Incremental processing.
- Data validation.
- Recovery.

## Assessment E — Architecture Decision

Produce a final architecture decision record.

Include:

- Requirements.
- Alternatives.
- Selected architecture.
- Rejected alternatives.
- Risks.
- Costs.
- Consistency implications.
- Operational consequences.
- Supporting evidence.

---

# 📦 18. Final Deliverables

By the end of Module 04, the repository should contain:

- [ ] Five comprehensive explained Markdown chapters.
- [ ] Requirement analysis framework.
- [ ] Database selection evaluator.
- [ ] Workload classification engine.
- [ ] Database technology evaluation matrix.
- [ ] Multi-database architecture.
- [ ] Database adapter implementations.
- [ ] Data ownership definitions.
- [ ] Database integration utilities.
- [ ] Data synchronisation framework.
- [ ] Event-processing implementation.
- [ ] Idempotent event consumer.
- [ ] Migration extraction engine.
- [ ] Transformation engine.
- [ ] Migration loading engine.
- [ ] Incremental migration implementation.
- [ ] Migration checkpointing.
- [ ] Migration validation utilities.
- [ ] Data integrity auditing.
- [ ] Recovery experiments.
- [ ] Architecture decision records.
- [ ] Final engineering report.
- [ ] At least 3,000 meaningful implemented LOC.

---

# 🔗 19. Official Learning References

### MongoDB

- [MongoDB Manual](https://www.mongodb.com/docs/manual/)
- [MongoDB Data Modelling](https://www.mongodb.com/docs/manual/data-modeling/)
- [MongoDB Change Streams](https://www.mongodb.com/docs/manual/changeStreams/)
- [MongoDB Database Tools](https://www.mongodb.com/docs/database-tools/)

### Relational Databases

- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [SQLite Documentation](https://www.sqlite.org/docs.html)

### Other Database Technologies

- [Redis Documentation](https://redis.io/docs/latest/)
- [Qdrant Documentation](https://qdrant.tech/documentation/)
- [Neo4j Documentation](https://neo4j.com/docs/)
- [ClickHouse Documentation](https://clickhouse.com/docs/)

### Engineering Tools

- [Python Documentation](https://docs.python.org/3/)
- [SQLAlchemy Documentation](https://docs.sqlalchemy.org/)
- [Docker Documentation](https://docs.docker.com/)
- [Pytest Documentation](https://docs.pytest.org/)

---

# 🚀 20. What Comes Next?

We are approaching the final module of MongoDB L4.

```text
M01 — DATABASE TECHNOLOGY COMPARISON
                  |
                  v
M02 — DATA MODELLING & DISTRIBUTED TRADE-OFFS
                  |
                  v
M03 — BENCHMARK ENGINEERING & PERFORMANCE
                  |
                  v
M04 — DATABASE SELECTION & MIGRATION
                  |
                  v
M05 — ADR, TCO & ENGINEERING CAPSTONE
```

Module 01 taught us to compare technologies.

Module 02 taught us to evaluate data models and distributed behaviour.

Module 03 taught us to measure performance.

Module 04 teaches us to select, integrate and migrate databases.

Module 05 will combine everything into a complete engineering decision-making and capstone experience.

---

# ❤️ FINAL MESSAGE

A database engineer doesn't select a technology because it is trending.

A database engineer asks:

- What problem am I solving?
- What data am I managing?
- Which workload does the application generate?
- What consistency guarantees are required?
- What operational complexity can the team handle?
- How will different systems exchange information?
- How will the architecture evolve?
- What happens if migration fails?

And most importantly:

**Can I defend my architecture decision with technical evidence?**

Welcome to Module 04.

We are no longer just learning how to use databases.

We are learning how to engineer complete database ecosystems. 🧠🏗️🚀
