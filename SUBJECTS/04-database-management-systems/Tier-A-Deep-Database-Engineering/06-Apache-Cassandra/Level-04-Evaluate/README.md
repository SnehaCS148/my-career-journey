# 🗄️ APACHE CASSANDRA
# LEVEL 04 — EVALUATE 🔬
## Database Evaluation, Architecture Selection and Performance Decision Science

> 🎯 **Level Mission:** Develop the ability to evaluate Cassandra against alternative database technologies, analyse workloads, benchmark database systems, optimise data models, and make evidence-based distributed database architecture decisions.

---

# 🌟 1. WELCOME TO LEVEL 04

Welcome back, database engineer! 😎

Let's imagine something.

A company wants to build a global e-commerce platform.

It needs to store:

- Millions of customer profiles.
- Product information.
- Shopping carts.
- Orders.
- Payment records.
- Inventory.
- User activity.
- Recommendations.
- Real-time events.

The engineering team has to choose a database.

Someone suggests PostgreSQL.

Someone suggests MongoDB.

Someone suggests Apache Cassandra.

Someone suggests Redis.

Now the important question:

**Which database should the company choose?**

Would choosing Cassandra automatically make the application scalable?

Would PostgreSQL automatically make it unsuitable for distributed workloads?

Is MongoDB always better for flexible documents?

Is Redis suitable for storing every kind of permanent business record?

Of course not!

Every database has strengths, limitations, architectural assumptions and operational costs.

A database engineer must understand those differences before selecting a technology.

That is precisely what Level 04 teaches.

## 1.1 Our learning transformation

```text
                 LEVEL 01
              UNDERSTAND
                   |
                   ▼
              LEVEL 02
              IMPLEMENT
                   |
                   ▼
              LEVEL 03
               ENGINEER
                   |
                   ▼
              LEVEL 04
               EVALUATE
                   |
                   ▼
          ARCHITECTURE DECISION
                   |
                   ▼
           EVIDENCE-BASED
           DATABASE ENGINEER
```

In the previous levels, we focused on understanding and engineering Cassandra.

Now we will evaluate it as one option among multiple database technologies.

## 1.2 What changes at Level 04?

| Previous mindset | Level 04 mindset |
|---|---|
| How does Cassandra work? | When should Cassandra be used? |
| How do I create a table? | Is this data model appropriate? |
| How do I configure replication? | Is the selected replication architecture justified? |
| How do I improve query performance? | How do I measure and compare performance? |
| How do I scale Cassandra? | Which scaling architecture is appropriate? |
| How do I use a database? | How do I make a defensible database decision? |

---

# 🧭 2. LEVEL 04 LEARNING OBJECTIVES

By the end of this level, you should be able to:

### Database Technology Understanding

- Understand relational databases.
- Understand document databases.
- Understand key-value databases.
- Understand wide-column databases.
- Understand graph databases.
- Understand time-series databases.
- Understand search-oriented databases.
- Compare database architecture and storage models.

### Architecture Evaluation

- Evaluate Cassandra against other database technologies.
- Analyse application workloads.
- Identify database requirements.
- Understand consistency and availability requirements.
- Evaluate scalability and operational complexity.
- Design database selection criteria.
- Identify architectural limitations.

### Performance Engineering

- Design meaningful benchmarks.
- Measure read and write throughput.
- Measure latency distributions.
- Understand P50, P95, P99 and maximum latency.
- Analyse resource utilisation.
- Understand throughput versus latency.
- Evaluate performance under increasing workloads.
- Interpret benchmark results correctly.

### Data Model Evaluation

- Evaluate partition-key choices.
- Identify hot partitions.
- Analyse query patterns.
- Evaluate data duplication.
- Understand denormalisation trade-offs.
- Analyse storage growth.
- Optimise data models for real workloads.

### Research and Decision Science

- Read database architecture papers.
- Analyse technical documentation.
- Evaluate benchmark methodology.
- Identify misleading performance claims.
- Produce architecture decision records.
- Write technical comparison reports.
- Defend architecture decisions using evidence.

---

# 🗺️ 3. COMPLETE LEVEL 04 ROADMAP

Level 04 contains five major modules.

Each module focuses on a different part of database evaluation.

| Module | Name | Primary objective |
|---|---|---|
| 01 | Cassandra vs Other Database Technologies | Understand database families and compare technologies |
| 02 | Workload Engineering and Architecture Selection | Match databases and architectures to workloads |
| 03 | Benchmarking and Performance Decision Science | Measure and evaluate database performance |
| 04 | Data Modelling Evaluation and Architecture Optimisation | Analyse and improve database models |
| 05 | Distributed Database Decision Research | Conduct independent technical research and defend decisions |

## Level 04 Capstone

# 🏗️ Distributed Database Architecture Evaluation Platform

A complete platform for comparing database technologies, analysing workloads, running benchmarks and generating evidence-based architecture recommendations.

---

# 🧠 MODULE 01 — CASSANDRA VS OTHER DATABASE TECHNOLOGIES

## Mission

Understand how different database technologies work and evaluate where Cassandra fits in the database ecosystem.

### Why is this module important?

Imagine two applications.

Application A:

- Stores banking account records.
- Needs relational transactions.
- Requires complex joins.
- Has strict consistency requirements.

Application B:

- Collects billions of IoT events.
- Receives continuous writes.
- Distributes data across multiple regions.
- Needs horizontal scaling.

Should both applications use the same database?

Not necessarily.

The database must match the workload.

### Chapter Roadmap

| Chapter | Topic |
|---|---|
| 01 | Database Technology Landscape |
| 02 | Relational Database Architecture |
| 03 | SQL Databases and Transaction Processing |
| 04 | PostgreSQL Architecture and Capabilities |
| 05 | MySQL Architecture and Capabilities |
| 06 | Document Database Fundamentals |
| 07 | MongoDB Architecture and Data Modelling |
| 08 | Key-Value Database Fundamentals |
| 09 | Redis Architecture and Capabilities |
| 10 | Wide-Column Database Fundamentals |
| 11 | Apache Cassandra Architecture |
| 12 | HBase and Distributed Column-Family Storage |
| 13 | Graph Database Fundamentals |
| 14 | Neo4j Architecture and Graph Modelling |
| 15 | Time-Series Database Fundamentals |
| 16 | Search-Oriented Database Architecture |
| 17 | Distributed Database Architecture Comparison |
| 18 | Cassandra vs PostgreSQL vs MongoDB vs Redis |
| 19 | Database Selection Criteria and Trade-offs |
| 20 | Technology Evaluation and Comparative Analysis |

### What you will understand

#### A. Relational databases

Understand:

- Tables.
- Rows and columns.
- Primary keys.
- Foreign keys.
- Relationships.
- Joins.
- Normalisation.
- Transactions.
- Indexes.
- Query optimisation.

#### B. Document databases

Understand:

- Documents.
- Collections.
- JSON-like structures.
- Flexible schemas.
- Embedded documents.
- Document references.
- Document indexing.
- Document query patterns.

#### C. Key-value databases

Understand:

- Keys.
- Values.
- Hash structures.
- Lists.
- Sets.
- Sorted sets.
- Expiration.
- Caching.
- In-memory storage.

#### D. Wide-column databases

Understand:

- Partition-oriented storage.
- Column families.
- Distributed partitioning.
- Replication.
- Query-driven modelling.
- Horizontal scaling.

#### E. Graph databases

Understand:

- Nodes.
- Edges.
- Relationships.
- Properties.
- Traversal.
- Graph queries.
- Relationship-heavy applications.

#### F. Time-series databases

Understand:

- Time-based ingestion.
- Time buckets.
- Retention.
- Downsampling.
- Time-oriented indexing.
- Historical aggregation.

### Database comparison matrix

| Technology | Database family | Common strengths | Important considerations |
|---|---|---|---|
| PostgreSQL | Relational | SQL, transactions, complex queries | Scaling and workload architecture |
| MySQL | Relational | Mature SQL ecosystem | Workload-specific scaling |
| MongoDB | Document | Flexible document modelling | Data modelling and consistency choices |
| Redis | Key-value / data structures | Low-latency in-memory operations | Memory cost and persistence design |
| Cassandra | Wide-column | Distributed write-heavy workloads | Query-driven modelling and operations |
| HBase | Wide-column | Distributed storage on Hadoop ecosystem | Operational and ecosystem complexity |
| Neo4j | Graph | Relationship traversal | Graph workload and deployment requirements |
| InfluxDB | Time-series | Time-series ingestion and analysis | Time-series-specific query patterns |
| OpenSearch | Search-oriented | Full-text search and analytics | Search indexing and consistency characteristics |

These are broad architectural categories, not universal performance rankings.

### Practical work

- Build a comparison matrix for five database technologies.
- Design the same sample application using different database models.
- Compare data duplication.
- Compare query complexity.
- Identify operational dependencies.
- Write a technology selection report.

### Module deliverable

**Database Technology Comparison Laboratory**

A documented repository containing database architecture comparisons, example schemas, queries, workload assumptions and evaluation results.

---

# 🧠 MODULE 02 — WORKLOAD ENGINEERING AND ARCHITECTURE SELECTION

## Mission

Learn how to understand an application's workload before selecting a database architecture.

### The fundamental principle

A database should not be selected because it is popular.

It should be selected because its architecture satisfies the application's requirements.

Imagine a hospital application.

It may need:

- Patient records.
- Appointments.
- Medical history.
- Billing.
- Audit logs.
- Real-time monitoring.

Different components may have different data access and correctness requirements.

One database may not be the optimal solution for every component.

This is where workload engineering begins.

### Chapter Roadmap

| Chapter | Topic |
|---|---|
| 01 | Understanding Application Workloads |
| 02 | Read-Heavy and Write-Heavy Workloads |
| 03 | Mixed Workload Analysis |
| 04 | OLTP Fundamentals |
| 05 | OLAP Fundamentals |
| 06 | Analytical vs Transactional Database Requirements |
| 07 | Query Pattern Discovery |
| 08 | Read and Write Distribution Analysis |
| 09 | Data Volume and Growth Estimation |
| 10 | Latency and Throughput Requirements |
| 11 | Availability and Failure Requirements |
| 12 | Consistency and Correctness Requirements |
| 13 | Horizontal and Vertical Scaling |
| 14 | Data Locality and Geographic Distribution |
| 15 | Storage and Infrastructure Cost Analysis |
| 16 | Database Architecture Selection Framework |
| 17 | Polyglot Persistence |
| 18 | Distributed Database Architecture Patterns |
| 19 | Architecture Risk and Trade-off Analysis |
| 20 | Real-World Workload Architecture Design |

### Concepts to master

#### A. What is a workload?

A workload describes how an application uses its database.

For example:

```text
E-COMMERCE APPLICATION
         |
         ▼
    DATABASE WORKLOAD
         |
   ┌─────┼──────┐
   ▼     ▼      ▼
 Reads Writes Deletes
   |     |      |
   ▼     ▼      ▼
Products Orders Inventory
```

You must identify:

- Number of reads.
- Number of writes.
- Number of updates.
- Number of deletes.
- Query complexity.
- Data growth.
- Request distribution.
- Peak traffic.
- Geographic distribution.

#### B. OLTP versus OLAP

| Feature | OLTP | OLAP |
|---|---|---|
| Primary objective | Transaction processing | Analytical processing |
| Typical workload | Frequent operational queries | Large analytical queries |
| Data access | Often targeted records | Often large datasets |
| Example | Order placement | Sales trend analysis |
| Performance concern | Transaction latency | Query and aggregation efficiency |

#### C. Horizontal versus vertical scaling

Visualise:

```text
VERTICAL SCALING

     ┌──────────────┐
     │ Bigger Server│
     │ More CPU/RAM │
     └──────────────┘


HORIZONTAL SCALING

     ┌────────┐
     │ Node A │
     └────────┘
         |
     ┌────────┐
     │ Node B │
     └────────┘
         |
     ┌────────┐
     │ Node C │
     └────────┘
```

Vertical scaling increases the capacity of a machine.

Horizontal scaling distributes workload across multiple machines.

Both have costs and limitations.

#### D. Polyglot persistence

Polyglot persistence means using different database technologies for different application requirements.

Example:

```text
             E-COMMERCE PLATFORM
                      |
       ┌──────────────┼──────────────┐
       ▼              ▼              ▼
    PostgreSQL      Redis         Cassandra
       |              |              |
    Orders         Sessions       Activity
    Payments       Cache          Events
```

This is an illustrative architecture.

The correct design depends on consistency requirements, operational complexity, data ownership and failure handling.

### Practical work

1. Analyse an e-commerce workload.
2. Analyse an IoT ingestion workload.
3. Analyse a social networking workload.
4. Analyse a banking workload.
5. Create database requirement documents.
6. Select technologies and justify each selection.
7. Identify architectural risks.

### Module deliverable

**Workload and Architecture Selection Laboratory**

A collection of workload specifications, architecture diagrams, technology decisions and trade-off reports.

---

# 🧠 MODULE 03 — BENCHMARKING AND PERFORMANCE DECISION SCIENCE

## Mission

Learn how to measure database performance scientifically.

This is where we stop saying:

> Database A feels faster than Database B.

And start saying:

> Under a controlled workload, Database A achieved a measured throughput and latency distribution that satisfied the defined performance requirements.

Big difference! 😎

### Chapter Roadmap

| Chapter | Topic |
|---|---|
| 01 | Database Benchmarking Fundamentals |
| 02 | Performance Metrics and Measurement |
| 03 | Throughput and Operations per Second |
| 04 | Latency and Response-Time Analysis |
| 05 | P50, P95, P99 and Tail Latency |
| 06 | Read and Write Benchmark Design |
| 07 | Dataset Preparation and Data Generation |
| 08 | Benchmark Workload Modelling |
| 09 | Cassandra Benchmarking with Tools |
| 10 | YCSB and Database Workload Evaluation |
| 11 | Coordinated Omission and Measurement Bias |
| 12 | Concurrency and Thread Scaling |
| 13 | CPU, Memory and Disk Monitoring |
| 14 | Network Performance and Distributed Latency |
| 15 | Benchmark Reproducibility |
| 16 | Statistical Analysis of Results |
| 17 | Performance Regression Testing |
| 18 | Database Benchmark Comparison |
| 19 | Performance Bottleneck Identification |
| 20 | Performance Decision and Benchmark Reporting |

### Concepts to master

#### A. Throughput

Throughput measures how much work a system completes per unit of time.

Example:

```text
Database A:

10,000 operations per second

Database B:

7,000 operations per second
```

Under this particular test, Database A has higher throughput.

Does that automatically make it better?

No.

We also need latency, correctness, resource usage and workload relevance.

#### B. Latency

Latency is the time taken to complete an operation.

Example:

```text
Request sent
     |
     ▼
Database processes request
     |
     ▼
Response received
```

If the operation takes 20 milliseconds, its measured latency is 20 ms.

#### C. Percentile latency

Suppose 1,000 requests produce these percentile measurements:

| Metric | Meaning |
|---|---|
| P50 | 50% of measured requests completed at or below this latency |
| P95 | 95% completed at or below this latency |
| P99 | 99% completed at or below this latency |
| Maximum | Highest observed latency |

Why does P99 matter?

Because average latency can hide slow requests.

Imagine:

```text
Most requests: 5 ms
Some requests: 20 ms
Few requests: 500 ms
```

The average alone may not reveal the tail-latency problem.

#### D. Benchmark fairness

To compare two databases, control:

- Hardware.
- Dataset.
- Query patterns.
- Read/write ratio.
- Concurrency.
- Replication configuration.
- Consistency requirements.
- Cache state.
- Software versions.
- Network conditions.

Otherwise, the comparison may be misleading.

### Benchmarking toolset

| Tool | Purpose |
|---|---|
| Cassandra Stress | Cassandra workload generation |
| YCSB | Database benchmarking framework |
| JMeter | Performance and load testing |
| Python | Custom workload generation and analysis |
| Prometheus | Metrics collection |
| Grafana | Metrics visualisation |
| Linux `perf` | System performance profiling |
| `iostat` | Storage I/O monitoring |
| `vmstat` | System activity monitoring |

Use the official documentation for the tool versions being tested.

### Practical work

- Benchmark Cassandra reads.
- Benchmark Cassandra writes.
- Compare different concurrency levels.
- Measure P50, P95 and P99.
- Monitor disk and CPU.
- Run repeated experiments.
- Identify bottlenecks.
- Produce a reproducible benchmark report.

### Module deliverable

**Database Benchmarking and Performance Observatory**

A tested benchmarking environment with workload generators, metrics collection, performance visualisations and reproducible reports.

---

# 🧠 MODULE 04 — DATA MODELLING EVALUATION AND ARCHITECTURE OPTIMISATION

## Mission

Learn how to evaluate existing data models and identify architectural improvements.

A database can be correctly configured and still perform poorly because the data model is unsuitable.

Remember:

**A database architecture is only as good as its fit for the workload.**

### Chapter Roadmap

| Chapter | Topic |
|---|---|
| 01 | Data Model Evaluation Fundamentals |
| 02 | Query-Driven Data Modelling |
| 03 | Partition Key Evaluation |
| 04 | Clustering Key Evaluation |
| 05 | Partition Size and Distribution Analysis |
| 06 | Data Duplication and Denormalisation |
| 07 | Hot Partitions and Data Skew |
| 08 | Cardinality and Distribution Analysis |
| 09 | Read Path and Query Cost Evaluation |
| 10 | Write Path and Mutation Cost Evaluation |
| 11 | Secondary Index Evaluation |
| 12 | Materialised Views and Derived Data |
| 13 | Time-Series Data Modelling |
| 14 | Multi-Table Application Modelling |
| 15 | Data Retention and Lifecycle Design |
| 16 | Schema Evolution and Migration |
| 17 | Storage Cost and Data Growth Analysis |
| 18 | Data Model Anti-Patterns |
| 19 | Architecture Refactoring and Optimisation |
| 20 | Complete Data Model Evaluation |

### Concepts to master

#### A. Query-driven modelling

Traditional relational modelling often starts by identifying entities and relationships.

Cassandra modelling usually starts by identifying queries and access patterns.

Example:

Application requirement:

```text
Find all orders belonging to customer 101.
```

A Cassandra table might be:

```sql
CREATE TABLE orders_by_customer (
    customer_id int,
    order_time timestamp,
    order_id uuid,
    total_amount decimal,
    PRIMARY KEY (customer_id, order_time, order_id)
);
```

This is an illustrative model.

The correct design also requires decisions about:

- Partition size.
- Query ordering.
- Time-range access.
- Expected customer activity.
- Data retention.

#### B. Hot partitions

Imagine one partition receives a disproportionate share of requests.

```text
Node A → 100 requests
Node B → 100 requests
Node C → 100 requests

Node D → 10,000 requests
```

Even when data is distributed, a skewed workload can create hotspots.

You must identify:

- High-frequency partition keys.
- Uneven traffic distribution.
- Large partitions.
- Excessive writes to one key.
- Inefficient bucketing.

#### C. Denormalisation

In Cassandra, data is often duplicated to support different query patterns.

Example:

```text
orders_by_customer
orders_by_status
orders_by_date
```

The same logical order may appear in multiple tables.

This improves query access but creates additional write and consistency-management work.

#### D. Data model anti-patterns

Investigate:

- Unbounded partitions.
- Excessive collection growth.
- Large partitions.
- Poor partition-key selection.
- Frequent full scans.
- Excessive tombstones.
- Uncontrolled secondary-index use.
- Workload mismatch.

### Practical work

1. Evaluate an existing Cassandra schema.
2. Identify inefficient partition keys.
3. Detect hot-partition risks.
4. Estimate storage growth.
5. Design alternative schemas.
6. Compare query costs.
7. Write an optimisation proposal.
8. Validate changes with benchmarks.

### Module deliverable

**Cassandra Data Model Evaluation Laboratory**

A repository containing original schemas, workload analysis, alternative models, performance measurements and optimisation decisions.

---

# 🧠 MODULE 05 — DISTRIBUTED DATABASE DECISION RESEARCH

## Mission

Develop the ability to research distributed database architectures independently and defend technical decisions.

This module takes you beyond ordinary database tutorials.

You will learn to:

- Read research papers.
- Understand architecture trade-offs.
- Investigate database internals.
- Evaluate technical claims.
- Compare alternative designs.
- Produce evidence-based conclusions.

### Chapter Roadmap

| Chapter | Topic |
|---|---|
| 01 | Distributed Database Research Fundamentals |
| 02 | Research Questions and Problem Definition |
| 03 | Reading Database Architecture Papers |
| 04 | Distributed Database Design Principles |
| 05 | CAP Theorem and Its Practical Interpretation |
| 06 | Consistency Models and Guarantees |
| 07 | Distributed Transactions and Coordination |
| 08 | Partitioning and Replication Trade-offs |
| 09 | Failure Models and Fault Tolerance |
| 10 | Distributed Consensus and Coordination |
| 11 | Storage Engine Architecture Research |
| 12 | Distributed Database Scalability Research |
| 13 | Database Benchmark Research |
| 14 | Technical Claims and Evidence Evaluation |
| 15 | Reproducible Research Experiments |
| 16 | Architecture Decision Records |
| 17 | Cost, Reliability and Operational Trade-offs |
| 18 | Research Report Writing |
| 19 | Independent Database Architecture Evaluation |
| 20 | Distributed Database Decision Research Project |

### Concepts to master

#### A. Research question formulation

A weak research question:

> Is Cassandra better than PostgreSQL?

A stronger research question:

> Under a defined write-heavy workload with a specified dataset, hardware configuration and consistency requirement, how do Cassandra and PostgreSQL compare in throughput, P99 latency and operational resource utilisation?

Notice the difference.

The second question can be investigated scientifically.

#### B. CAP theorem

Understand:

- Consistency.
- Availability.
- Network partition tolerance.
- Network partitions.
- Trade-offs during partition scenarios.

Avoid simplistic statements such as:

"Cassandra is always AP."

The actual behaviour of a distributed system depends on the consistency model, operation, topology and failure scenario.

#### C. Architecture Decision Records

An Architecture Decision Record (ADR) documents an important technical decision.

Example structure:

```text
ADR-001: Database Selection

1. Context
2. Problem
3. Requirements
4. Options Considered
5. Decision
6. Reasons
7. Trade-offs
8. Risks
9. Alternatives Rejected
10. Validation Plan
```

This is a practical engineering skill.

#### D. Research evidence

A technical conclusion should be supported by:

- Official documentation.
- Source code.
- Research papers.
- Reproducible experiments.
- Benchmark data.
- Measured operational results.

Do not rely on marketing claims or isolated benchmark screenshots.

### Practical work

- Read distributed database research papers.
- Investigate Cassandra source architecture.
- Compare consistency models.
- Analyse benchmark methodologies.
- Reproduce a small experiment.
- Create an ADR.
- Write a technical evaluation report.

### Module deliverable

**Distributed Database Decision Research Repository**

A research portfolio containing papers, experiments, architecture decisions, benchmarks and technical reports.

---

# 🏗️ 4. LEVEL 04 FINAL CAPSTONE

# Distributed Database Architecture Evaluation Platform

This is the major engineering project of Level 04.

The objective is to create a platform that evaluates database technologies based on workload requirements and measured evidence.

## 4.1 Problem statement

Organisations often select databases using incomplete information.

A team may select a database because:

- It is popular.
- It is familiar.
- It has impressive benchmark numbers.
- Someone recommended it.
- It is already used by another company.

But technology selection should be based on actual requirements.

Your platform will help engineers compare database options systematically.

## 4.2 Core capabilities

The platform should support:

1. Database technology comparison.
2. Workload definition.
3. Architecture selection.
4. Schema evaluation.
5. Benchmark execution.
6. Performance analysis.
7. Resource monitoring.
8. Architecture risk analysis.
9. Cost estimation.
10. Decision report generation.

## 4.3 Supported databases

Start with:

- Apache Cassandra.
- PostgreSQL.
- MongoDB.
- Redis.

Additional technologies can be added later.

## 4.4 Suggested technology stack

| Layer | Technology |
|---|---|
| Frontend | React + TypeScript |
| Styling | Tailwind CSS |
| Visualisation | D3.js / Recharts |
| Backend | FastAPI |
| Language | Python |
| Database connectors | Official database drivers |
| Benchmarking | YCSB / Cassandra Stress / custom workloads |
| Metrics | Prometheus |
| Dashboards | Grafana |
| Testing | Pytest |
| API testing | HTTPX |
| Containerisation | Docker |
| Documentation | Markdown |

## 4.5 System architecture

```text
             DATABASE EVALUATION PLATFORM
                          |
              ┌───────────┴───────────┐
              ▼                       ▼
          FRONTEND                 BACKEND
        React + TS                 FastAPI
              |                       |
              |          ┌────────────┼────────────┐
              |          ▼            ▼            ▼
              |      Workload     Benchmark    Evaluation
              |      Engine        Engine       Engine
              |          |            |            |
              |          ▼            ▼            ▼
              |       Database    Performance   Decision
              |      Connectors    Analyzer     Framework
              |          |            |            |
              └──────────┴────────────┴────────────┘
                          |
                          ▼
                DATABASE TECHNOLOGIES
                          |
          ┌───────────────┼──────────────┐
          ▼               ▼              ▼
      Cassandra       PostgreSQL      MongoDB
                          |
                          ▼
                        Redis
```

## 4.6 Required modules

### Module A — Workload Designer

Allow users to define:

- Read/write ratio.
- Request rate.
- Dataset size.
- Query complexity.
- Data growth.
- Retention.
- Consistency requirements.
- Availability requirements.

### Module B — Database Comparison Engine

Compare technologies based on:

- Data model.
- Query support.
- Transactions.
- Consistency.
- Scaling.
- Replication.
- Operational complexity.
- Ecosystem.

### Module C — Benchmark Engine

Support controlled benchmark execution.

Record:

- Throughput.
- P50 latency.
- P95 latency.
- P99 latency.
- CPU usage.
- Memory usage.
- Disk utilisation.
- Network activity.

### Module D — Data Model Evaluator

Evaluate:

- Partition-key design.
- Query patterns.
- Partition-size risks.
- Denormalisation.
- Data duplication.
- Indexing.
- Retention.

### Module E — Decision Engine

Generate recommendations based on explicit criteria.

The platform must explain why a technology is recommended and identify its limitations.

Avoid presenting a simplistic weighted score as an objective universal truth.

### Module F — Research Report Generator

Generate reports containing:

- Problem statement.
- Workload requirements.
- Technologies evaluated.
- Benchmark methodology.
- Measured results.
- Architecture trade-offs.
- Decision rationale.
- Risks.
- Recommendations.

## 4.7 Suggested project structure

```text
distributed-database-evaluation/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── dashboards/
│   │   ├── visualizations/
│   │   └── services/
│   └── package.json
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── workload/
│   │   ├── benchmarking/
│   │   ├── evaluation/
│   │   ├── modelling/
│   │   ├── metrics/
│   │   ├── connectors/
│   │   └── reporting/
│   │
│   ├── tests/
│   └── requirements.txt
│
├── benchmarks/
│   ├── datasets/
│   ├── workloads/
│   ├── results/
│   └── methodology/
│
├── docs/
│   ├── architecture.md
│   ├── workload-specification.md
│   ├── benchmark-methodology.md
│   ├── database-comparison.md
│   ├── decision-records/
│   └── final-report.md
│
├── docker/
├── docker-compose.yml
└── README.md
```

## 4.8 Testing requirements

Test:

- Workload input validation.
- Database comparison logic.
- Benchmark data processing.
- Percentile calculations.
- Performance result aggregation.
- Architecture scoring.
- Risk analysis.
- Report generation.
- API correctness.

Run:

```bash
pytest -v
```

## 4.9 Final project evaluation

Your capstone must demonstrate:

- A working workload definition engine.
- At least three evaluated database technologies.
- Reproducible benchmark methodology.
- Measured performance results.
- Data model analysis.
- Transparent recommendation logic.
- Automated tests.
- Complete technical documentation.

A dashboard showing random benchmark numbers is not a benchmarking platform. 😭

The data must come from actual measurements or be clearly labelled as simulated.

---

# 🧪 5. LEVEL 04 PRACTICAL ENGINEERING LABS

Complete these labs across the five modules.

| Lab | Experiment | Expected learning |
|---|---|---|
| 01 | Compare Cassandra and PostgreSQL | Understand architectural differences |
| 02 | Compare Cassandra and MongoDB | Understand data-model trade-offs |
| 03 | Compare Cassandra and Redis | Understand persistence and workload differences |
| 04 | Design a relational workload | Understand OLTP requirements |
| 05 | Design a write-heavy workload | Understand distributed ingestion |
| 06 | Analyse a read-heavy workload | Understand read optimisation |
| 07 | Measure throughput | Understand operations per second |
| 08 | Measure P99 latency | Understand tail latency |
| 09 | Benchmark concurrency | Understand load behaviour |
| 10 | Monitor CPU and disk | Identify resource bottlenecks |
| 11 | Evaluate Cassandra partition keys | Understand data distribution |
| 12 | Detect hot partitions | Understand skew |
| 13 | Compare compaction strategies | Understand storage trade-offs |
| 14 | Evaluate data duplication | Understand denormalisation |
| 15 | Design a multi-database architecture | Understand polyglot persistence |
| 16 | Analyse failure requirements | Understand resilience |
| 17 | Write an ADR | Practise engineering decisions |
| 18 | Read a research paper | Practise technical research |
| 19 | Reproduce a benchmark | Practise experimental methodology |
| 20 | Complete the final capstone | Combine all Level 04 knowledge |

---

# 🧩 6. INDUSTRY CASE STUDIES

These case studies help connect database theory with real engineering situations.

## Case Study 01 — Global E-commerce Platform

### Requirements

- Customer accounts.
- Product catalogues.
- Shopping carts.
- Orders.
- Inventory.
- Recommendations.
- Activity feeds.

### Engineering questions

1. Which workloads need transactions?
2. Which workloads need high write throughput?
3. Which data is cacheable?
4. Which queries need search?
5. Which components can be geographically distributed?
6. Would one database be sufficient?

### Expected engineering approach

Evaluate different database technologies for different application domains.

Consider polyglot persistence only when its benefits justify additional operational complexity.

---

## Case Study 02 — IoT Monitoring Platform

### Requirements

- Millions of sensor readings.
- Continuous ingestion.
- Historical data.
- Time-based queries.
- Retention policies.

### Engineering questions

1. How should data be partitioned?
2. Which database supports the ingestion workload?
3. How should data expire?
4. What are the storage costs?
5. How should historical analytics work?

Evaluate Cassandra alongside purpose-built time-series technologies.

---

## Case Study 03 — Banking Platform

### Requirements

- Account records.
- Transactions.
- Transfers.
- Audit trails.
- Financial reporting.

### Engineering questions

1. What consistency guarantees are required?
2. Which operations need transactions?
3. How should concurrent updates be handled?
4. What auditability is required?
5. Which database architecture satisfies the correctness requirements?

A financial workload should not be assigned to Cassandra simply because it can distribute data across nodes.

Evaluate the exact transaction and correctness requirements first.

---

## Case Study 04 — Social Networking Platform

### Requirements

- User profiles.
- Friend relationships.
- Activity feeds.
- Messages.
- Notifications.
- Real-time interactions.

### Engineering questions

1. Which queries dominate?
2. Which data structures are suitable?
3. Where can denormalisation help?
4. Which components require caching?
5. Would graph traversal be a major requirement?

Evaluate multiple database families according to each workload.

---

## Case Study 05 — Global Event Platform

### Requirements

- High-volume event ingestion.
- Multiple regions.
- Continuous reads.
- Historical queries.
- Large data growth.

### Engineering questions

1. How should events be partitioned?
2. What replication factor is appropriate?
3. What latency targets are required?
4. What happens during a regional outage?
5. How will the database be benchmarked?

---

# 🎤 7. LEVEL 04 INTERVIEW PREPARATION

## Database Fundamentals

1. What are the major database families?
2. What is the difference between relational and non-relational databases?
3. What is a document database?
4. What is a wide-column database?
5. What is a key-value database?
6. What is a graph database?
7. What is an OLTP workload?
8. What is an OLAP workload?

## Database Selection

9. How would you choose a database for an application?
10. When would PostgreSQL be preferable to Cassandra?
11. When would Cassandra be preferable to a relational database?
12. What is polyglot persistence?
13. What are the disadvantages of using multiple databases?
14. How do data relationships affect database selection?
15. What is workload-driven architecture design?

## Performance

16. What is throughput?
17. What is latency?
18. What is P99 latency?
19. Why is average latency insufficient?
20. What is read amplification?
21. What is write amplification?
22. How do you design a fair database benchmark?
23. What is coordinated omission?
24. How does concurrency affect performance?

## Architecture

25. What is horizontal scaling?
26. What is vertical scaling?
27. What is a hot partition?
28. What is data skew?
29. What is denormalisation?
30. What is data locality?
31. How does replication affect performance?
32. What is a distributed database failure model?

## Research and Decision Science

33. What is an Architecture Decision Record?
34. How do you evaluate a benchmark claim?
35. What is reproducible research?
36. How does CAP theorem relate to network partitions?
37. What is tail latency?
38. How do you identify misleading performance comparisons?
39. How do you defend a database architecture decision?
40. What should an architecture evaluation report contain?

---

# 💻 8. CODING AND ANALYSIS CHALLENGES

Complete these using Python.

## Challenge 01 — Workload analyser

Input:

```python
workload = {
    "reads": 8000,
    "writes": 2000
}
```

Calculate:

- Total operations.
- Read percentage.
- Write percentage.
- Read/write ratio.

## Challenge 02 — Percentile calculator

Given a list of latency measurements, calculate:

- P50.
- P95.
- P99.
- Maximum latency.

Use a documented percentile method and test it against known sample data.

## Challenge 03 — Throughput calculator

Implement:

```python
def calculate_throughput(
    total_operations: int,
    duration_seconds: float
) -> float:
    pass
```

## Challenge 04 — Storage growth estimator

Calculate projected storage requirements using:

- Current dataset size.
- Daily growth.
- Replication factor.
- Retention period.

Clearly distinguish logical data size from approximate replicated storage.

## Challenge 05 — Database evaluation matrix

Create a structured comparison for:

- Cassandra.
- PostgreSQL.
- MongoDB.
- Redis.

Use explicit workload requirements and explain the reasoning behind every rating.

## Challenge 06 — Benchmark result analyser

Read benchmark results from CSV and calculate:

- Average throughput.
- Percentile latency.
- Throughput variance.
- Performance changes between runs.

## Challenge 07 — Architecture risk analyser

Create a model that evaluates:

- Availability risk.
- Consistency risk.
- Scaling risk.
- Operational complexity.
- Cost risk.

The result should explain the underlying assumptions rather than simply output one unexplained score.

## Challenge 08 — Decision report generator

Accept a workload specification and evaluation results.

Generate a Markdown report containing:

- Requirements.
- Options.
- Evidence.
- Trade-offs.
- Decision.
- Risks.
- Validation plan.

---

# 📚 9. LEVEL 04 TECHNICAL VOCABULARY

| Term | Meaning |
|---|---|
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| Workload | Pattern of database operations |
| Throughput | Operations completed per unit time |
| Latency | Time taken to complete an operation |
| P50 | 50th percentile latency |
| P95 | 95th percentile latency |
| P99 | 99th percentile latency |
| Tail Latency | Slow end of the latency distribution |
| Benchmark | Controlled performance evaluation |
| Data Skew | Uneven distribution of data or workload |
| Hot Partition | Partition receiving disproportionate traffic |
| Denormalisation | Intentional duplication or restructuring of data |
| Polyglot Persistence | Using different databases for different needs |
| Horizontal Scaling | Adding machines or nodes |
| Vertical Scaling | Increasing machine resources |
| ADR | Architecture Decision Record |
| Reproducibility | Ability to repeat an experiment under documented conditions |
| Resource Utilisation | Consumption of CPU, memory, disk and network resources |
| Failure Model | Description of possible system failures |
| Trade-off | Benefit gained at the cost of another property |

---

# 📊 10. LEVEL 04 ASSESSMENT FRAMEWORK

You should not complete Level 04 just because you have read all five module READMEs.

You must demonstrate that you can evaluate database architectures independently.

## Module 01 — Technology Evaluation

- [ ] Understand major database families.
- [ ] Compare Cassandra and PostgreSQL.
- [ ] Compare Cassandra and MongoDB.
- [ ] Compare Cassandra and Redis.
- [ ] Understand relational and non-relational modelling.
- [ ] Explain database selection trade-offs.
- [ ] Complete the comparison laboratory.

## Module 02 — Workload Engineering

- [ ] Analyse read-heavy workloads.
- [ ] Analyse write-heavy workloads.
- [ ] Understand OLTP and OLAP.
- [ ] Estimate data growth.
- [ ] Understand consistency requirements.
- [ ] Evaluate scaling requirements.
- [ ] Design a workload-specific architecture.

## Module 03 — Benchmarking

- [ ] Understand throughput.
- [ ] Understand latency.
- [ ] Calculate percentiles.
- [ ] Design fair benchmarks.
- [ ] Use benchmarking tools.
- [ ] Monitor system resources.
- [ ] Analyse performance results.
- [ ] Produce a reproducible benchmark report.

## Module 04 — Data Model Evaluation

- [ ] Evaluate partition keys.
- [ ] Identify hot partitions.
- [ ] Understand data skew.
- [ ] Evaluate denormalisation.
- [ ] Analyse partition sizes.
- [ ] Identify data model anti-patterns.
- [ ] Propose measurable optimisations.

## Module 05 — Research

- [ ] Read technical papers.
- [ ] Form research questions.
- [ ] Analyse distributed systems trade-offs.
- [ ] Evaluate benchmark methodology.
- [ ] Write ADRs.
- [ ] Conduct independent experiments.
- [ ] Produce a technical research report.

## Final Capstone

- [ ] Build the evaluation platform.
- [ ] Support multiple database technologies.
- [ ] Implement workload modelling.
- [ ] Implement benchmark analysis.
- [ ] Collect actual performance measurements.
- [ ] Implement architecture comparison.
- [ ] Generate decision reports.
- [ ] Document limitations and assumptions.

---

# 🧠 11. HOW TO THINK LIKE A DATABASE ARCHITECT

Let's build a mental framework.

Whenever you receive a database selection problem, ask these questions.

## Question 01 — What is the application?

Understand the business purpose.

Example:

```text
Application:
Global learning platform
```

## Question 02 — What data does it manage?

```text
Users
Courses
Lessons
Progress
Quiz attempts
Notifications
Events
```

## Question 03 — How is the data accessed?

```text
User profile lookup
Course catalogue search
Progress updates
Quiz submissions
Activity history
```

## Question 04 — What are the correctness requirements?

Does the system require:

- Strong transactional guarantees?
- Conditional updates?
- Eventual consistency?
- Auditable changes?
- Cross-region acknowledgement?

## Question 05 — What are the performance requirements?

Define:

- Expected throughput.
- Target latency.
- Peak traffic.
- Dataset size.
- Growth rate.

## Question 06 — What are the operational constraints?

Consider:

- Team expertise.
- Infrastructure cost.
- Backup requirements.
- Monitoring.
- Deployment.
- Security.
- Recovery.

## Question 07 — Which architecture fits?

Compare candidate technologies.

Do not select a database before understanding the problem.

### Complete decision flow

```text
              BUSINESS PROBLEM
                     |
                     ▼
              DATA REQUIREMENTS
                     |
                     ▼
              ACCESS PATTERNS
                     |
                     ▼
             CORRECTNESS NEEDS
                     |
                     ▼
              PERFORMANCE TARGETS
                     |
                     ▼
             OPERATIONAL CONSTRAINTS
                     |
                     ▼
              DATABASE CANDIDATES
                     |
                     ▼
              BENCHMARK AND TEST
                     |
                     ▼
              COMPARE EVIDENCE
                     |
                     ▼
              ARCHITECTURE DECISION
                     |
                     ▼
                DOCUMENT RISKS
```

This is the thinking process we want to develop.

---

# 🏆 12. LEVEL 04 FINAL DELIVERABLES

At the end of Level 04, your repository should contain the following.

```text
level-04-evaluate/
│
├── README.md
│
├── module-01-database-technology-comparison/
│   ├── README.md
│   ├── comparisons/
│   ├── experiments/
│   └── reports/
│
├── module-02-workload-engineering/
│   ├── README.md
│   ├── workload-specifications/
│   ├── architecture-designs/
│   └── reports/
│
├── module-03-benchmarking/
│   ├── README.md
│   ├── benchmarks/
│   ├── datasets/
│   ├── measurements/
│   └── reports/
│
├── module-04-data-model-evaluation/
│   ├── README.md
│   ├── schemas/
│   ├── analysis/
│   ├── optimisation/
│   └── reports/
│
├── module-05-decision-research/
│   ├── README.md
│   ├── papers/
│   ├── experiments/
│   ├── adr/
│   └── research-reports/
│
└── capstone/
    ├── README.md
    ├── frontend/
    ├── backend/
    ├── benchmarks/
    ├── docs/
    └── reports/
```

## Expected engineering portfolio

By completing the level, you should have:

1. A database technology comparison report.
2. Multiple workload specifications.
3. Database architecture diagrams.
4. Reproducible benchmark experiments.
5. Performance analysis reports.
6. Data model evaluation reports.
7. Architecture Decision Records.
8. A research portfolio.
9. A working database evaluation platform.
10. A final architecture recommendation.

---

# 📖 13. RECOMMENDED LEARNING AND RESEARCH RESOURCES

Use the documentation and source material corresponding to the versions you evaluate.

### Database documentation

- [Apache Cassandra](https://cassandra.apache.org/doc/latest/)
- [PostgreSQL](https://www.postgresql.org/docs/)
- [MongoDB](https://www.mongodb.com/docs/)
- [Redis](https://redis.io/docs/)
- [Apache HBase](https://hbase.apache.org/book.html)
- [Neo4j](https://neo4j.com/docs/)
- [InfluxDB](https://docs.influxdata.com/)
- [OpenSearch](https://docs.opensearch.org/)

### Benchmarking and observability

- [Yahoo Cloud Serving Benchmark — YCSB](https://github.com/brianfrankcooper/YCSB)
- [Cassandra Stress](https://cassandra.apache.org/doc/latest/cassandra/managing/tools/cassandra_stress.html)
- [Prometheus](https://prometheus.io/docs/)
- [Grafana](https://grafana.com/docs/)
- [Apache JMeter](https://jmeter.apache.org/)

### Research

- [ACM Digital Library](https://dl.acm.org/)
- [IEEE Xplore](https://ieeexplore.ieee.org/)
- [USENIX](https://www.usenix.org/)
- [arXiv](https://arxiv.org/)

### Research topics to explore

1. Distributed database consistency.
2. Storage-engine architecture.
3. LSM-tree optimisation.
4. Distributed transactions.
5. Replication protocols.
6. Database benchmarking methodology.
7. Tail-latency optimisation.
8. Distributed failure detection.
9. Workload-aware database design.
10. Database scalability and cost.

---

# 🎓 14. FINAL LEVEL 04 MENTAL MODEL

Let's summarise the complete journey.

```text
                   LEVEL 04
                    EVALUATE
                       |
        ┌──────────────┼──────────────┐
        ▼              ▼              ▼
    TECHNOLOGY      WORKLOAD       BENCHMARK
    COMPARISON      ANALYSIS       ENGINEERING
        |              |              |
        └──────────────┼──────────────┘
                       |
                       ▼
                DATA MODEL REVIEW
                       |
                       ▼
                ARCHITECTURE
                 OPTIMISATION
                       |
                       ▼
                 RESEARCH AND
                  VALIDATION
                       |
                       ▼
              EVIDENCE-BASED
             ARCHITECTURE DECISION
                       |
                       ▼
                FINAL CAPSTONE
```

## Five lessons to remember

| Lesson | Engineering meaning |
|---|---|
| No database is universally best | Select according to workload |
| Benchmarks need controlled conditions | Performance claims require evidence |
| Data modelling affects performance | Poor models can undermine good infrastructure |
| Every architecture has trade-offs | Evaluate costs and limitations |
| Decisions must be defensible | Document assumptions, evidence and risks |

---

# 🏁 LEVEL 04 COMPLETION GOAL

At the beginning of this level, you may have asked:

**"Which database is the fastest?"**

By the end, you should be asking:

- Fastest for which workload?
- Under which hardware configuration?
- With what consistency requirement?
- At what dataset size?
- At what concurrency?
- With what latency distribution?
- At what infrastructure cost?
- With what operational complexity?
- Under which failure scenarios?

That change in thinking is the real achievement of Level 04.

You are no longer just learning how to operate a database.

You are learning how to **evaluate, compare, justify and design database architectures**.

And that is a major step towards becoming a serious database and distributed systems engineer. 🧠🚀

---

# 🔓 NEXT LEVEL UNLOCKED

# LEVEL 05 — OPERATE
## Production Database Operations, Reliability and Infrastructure Engineering

The next level moves from evaluation to production operations.

We will explore:

| Module | Name |
|---|---|
| 01 | Cassandra Cluster Deployment and Infrastructure |
| 02 | Monitoring, Observability and Performance Operations |
| 03 | Backup, Restore and Disaster Recovery |
| 04 | Security and Production Hardening |
| 05 | Production Reliability and Incident Engineering |

### Level 05 mission

Learn how to deploy, monitor, secure, maintain, recover and operate Cassandra in real production environments.

Because knowing how to design a database is important.

But knowing how to keep it reliable at 3 AM when production starts misbehaving? 😭

That's another level of engineering.

**LEVEL 04 — EVALUATE: COMPLETE LEARNING ROADMAP 🔬**

**Next destination: LEVEL 05 — OPERATE ⚙️**
