# 🧩 TIER B — APPLIED ENGINEERING
## Master Roadmap for Specialised Database Technologies

> 🎯 **Mission:** Develop the ability to understand, implement, integrate, optimise and operate specialised database technologies used in modern software engineering.

---

# 1. 🌍 Introduction to Tier B

Welcome to Tier B!

In Tier A, our focus was developing strong database foundations and understanding database engineering.

Now we're moving into a different engineering environment.

Modern applications don't depend on a single database technology.

Consider a large technology platform:

- PostgreSQL manages relational application data.
- TimescaleDB processes time-series information.
- Elasticsearch powers search functionality.
- CockroachDB distributes transactional workloads.
- DuckDB performs local analytical processing.
- Milvus handles vector similarity searches.
- ScyllaDB manages high-throughput distributed workloads.

Each technology addresses a different engineering challenge.

Our objective is to understand these differences and learn how to use the appropriate technology for the appropriate problem.

### What will Tier B develop?

By completing Tier B, you should be able to:

1. Understand specialised database architectures.
2. Identify the problems each technology solves.
3. Design suitable database schemas and data models.
4. Implement database-backed applications.
5. Integrate databases with backend services and application systems.
6. Analyse query execution and storage behaviour.
7. Diagnose performance bottlenecks.
8. Understand distributed systems and data consistency.
9. Configure security, reliability and recovery mechanisms.
10. Evaluate database technologies using technical evidence.
11. Build production-oriented database projects.
12. Understand the open-source ecosystems surrounding these technologies.

---

# 2. 🗺️ Complete Technology Roadmap

Tier B consists of seven specialised technologies.

| No. | Technology | Category | Primary Engineering Focus |
|---|---|---|---|
| 01 | TimescaleDB | Time-series database | Time-series processing and analytics |
| 02 | Elasticsearch | Search and analytics engine | Full-text search and distributed indexing |
| 03 | CockroachDB | Distributed SQL database | Distributed transactions and resilience |
| 04 | TiDB | Distributed SQL database | Horizontal scalability and HTAP |
| 05 | DuckDB | Embedded analytical database | Local analytical query processing |
| 06 | Milvus | Vector database | Vector similarity search and AI retrieval |
| 07 | ScyllaDB | Distributed NoSQL database | High-throughput, low-latency data processing |

## Technology Selection Perspective

### 01. TimescaleDB
**Engineering question:** How do we efficiently store, query and analyse continuously arriving time-based data?

Applications:
- IoT monitoring
- Industrial sensors
- Infrastructure monitoring
- Financial time-series
- Application metrics
- Energy consumption analytics

### 02. Elasticsearch
**Engineering question:** How do we search enormous collections of information efficiently?

Applications:
- Website search
- Product search
- Log analytics
- Application observability
- Document discovery
- Search-powered applications

### 03. CockroachDB
**Engineering question:** How do we operate a relational database across multiple nodes while maintaining transactional correctness and resilience?

Applications:
- Globally distributed applications
- Financial platforms
- Multi-region SaaS
- Distributed transactional systems
- Resilient application backends

### 04. TiDB
**Engineering question:** How do we support scalable transactional and analytical workloads using a distributed SQL architecture?

Applications:
- Enterprise applications
- High-volume transaction processing
- Real-time analytical workloads
- Large-scale SaaS platforms
- Financial and business systems

### 05. DuckDB
**Engineering question:** How can we perform powerful analytical queries without operating a traditional database server?

Applications:
- Data science
- Local analytics
- Data exploration
- ETL pipelines
- Parquet analytics
- Embedded analytical applications

### 06. Milvus
**Engineering question:** How do we search information based on semantic similarity rather than exact keyword matching?

Applications:
- Retrieval-Augmented Generation (RAG)
- Semantic document search
- Recommendation systems
- Image similarity
- Multimodal retrieval
- AI-powered knowledge systems

### 07. ScyllaDB
**Engineering question:** How do we process enormous amounts of distributed data with predictable, low-latency access?

Applications:
- Real-time applications
- IoT platforms
- Event storage
- Gaming infrastructure
- Messaging systems
- High-throughput services

---

# 3. 🏗️ Standard Three-Module Architecture

Every technology will follow the same three-module learning architecture.

There will be no artificial chapter hierarchy.

Each module will contain a complete, logically organised syllabus covering all relevant concepts within its scope.

## MODULE 01 — Foundations & Core Engineering

**Objective:** Understand the technology from fundamental concepts to its internal architecture.

### Complete coverage areas

- Introduction and historical development
- Problems the technology solves
- Database category and ecosystem
- Core terminology
- Fundamental architecture
- Internal components and their responsibilities
- Data models and data representation
- Storage architecture
- Query languages and APIs
- Data insertion, retrieval, modification and deletion
- Indexing and data organisation
- Query processing fundamentals
- Data consistency and transaction fundamentals
- Configuration and deployment fundamentals
- Operating system and hardware relationships
- Installation and development environment
- Fundamental practical laboratories
- Comparison with related technologies

**Expected outcome:** Understand how the technology works and confidently perform its fundamental operations.

## MODULE 02 — Applied & Industry-Level Engineering

**Objective:** Learn to build real applications and solve practical engineering problems.

### Complete coverage areas

- Advanced data modelling
- Advanced queries and data operations
- Application and backend integration
- API development
- Data ingestion and processing
- Performance engineering
- Query optimisation
- Index optimisation
- Storage optimisation
- Memory and CPU utilisation
- Concurrency and workload management
- Distributed processing where applicable
- Replication and availability
- Security and access management
- Monitoring and observability
- Backup and recovery
- Deployment and configuration management
- Failure diagnosis
- Production troubleshooting
- Industry architecture patterns
- End-to-end application development

**Expected outcome:** Build, integrate, optimise and operate database-powered applications.

## MODULE 03 — Advanced Engineering & Professional Practice

**Objective:** Develop deeper technical understanding and professional engineering capabilities.

### Complete coverage areas

- Advanced architecture and internal mechanisms
- Distributed systems and coordination
- Advanced storage and indexing mechanisms
- Advanced query execution
- Performance profiling and benchmarking
- Reliability and failure analysis
- Advanced security considerations
- Scalability and capacity planning
- Advanced deployment architectures
- Source-code and repository exploration
- Debugging and root-cause analysis
- Testing and regression engineering
- Research papers and technical literature
- Ecosystem and open-source contribution
- Architectural decision-making
- Advanced industry use cases
- Independent experimentation
- Final engineering capstone

**Expected outcome:** Make informed architectural decisions, investigate complex problems and develop professional-level engineering solutions.

---

# 4. 📚 Complete Module Allocation

| Technology | Module 01 | Module 02 | Module 03 |
|---|---|---|---|
| TimescaleDB | Foundations | Industry Engineering | Advanced Engineering |
| Elasticsearch | Foundations | Industry Engineering | Advanced Engineering |
| CockroachDB | Foundations | Industry Engineering | Advanced Engineering |
| TiDB | Foundations | Industry Engineering | Advanced Engineering |
| DuckDB | Foundations | Industry Engineering | Advanced Engineering |
| Milvus | Foundations | Industry Engineering | Advanced Engineering |
| ScyllaDB | Foundations | Industry Engineering | Advanced Engineering |

**Total: 7 technologies × 3 modules = 21 comprehensive modules.**

---

# 5. 🔬 Technology-Specific Advanced Coverage

The common three-module architecture does not mean every database will be taught identically.

Each technology has specialised engineering concepts that must receive dedicated coverage.

## A. TimescaleDB — Specialised Coverage

The curriculum must account for:

- PostgreSQL integration
- Time-series data modelling
- Hypertables
- Chunks and time partitioning
- Time-based indexing
- Time buckets and aggregation
- Continuous aggregates
- Compression and columnstore functionality
- Retention policies
- Data lifecycle management
- Real-time aggregation behaviour
- Distributed and multi-node architectural history and current capabilities
- PostgreSQL extensions and ecosystem
- Backup, recovery and replication
- IoT and monitoring architectures

## B. Elasticsearch — Specialised Coverage

- Elasticsearch architecture
- Cluster, node and shard architecture
- Index and document models
- Mapping and field types
- Inverted indexes
- Analyzers and tokenisation
- Full-text search
- Query DSL
- Relevance scoring
- BM25 and ranking fundamentals
- Aggregations
- Index lifecycle management
- Shard allocation and rebalancing
- Replication and cluster resilience
- Elasticsearch ingest pipelines
- Log and event processing
- Elastic Stack ecosystem
- Security and observability
- Search performance engineering

## C. CockroachDB — Specialised Coverage

- Distributed SQL architecture
- Relational data modelling
- Range-based data distribution
- Replication architecture
- Raft consensus
- Distributed transactions
- Serializable isolation
- MVCC
- Transaction retries
- Distributed query execution
- SQL compatibility
- Multi-region configuration
- Replication and locality
- Schema changes
- Changefeeds
- Backup and restore
- Failure recovery
- Cluster operations
- Performance troubleshooting

## D. TiDB — Specialised Coverage

- Distributed SQL architecture
- TiDB, TiKV and PD components
- SQL layer
- Distributed key-value storage
- Region architecture
- Placement Driver
- Raft replication
- MVCC
- Transaction processing
- Optimistic and pessimistic transactions
- Cost-based query optimisation
- Coprocessor architecture
- TiFlash
- HTAP architecture
- Columnar analytical processing
- Change Data Capture
- TiDB Lightning and data migration
- Cluster deployment
- Performance and reliability engineering

## E. DuckDB — Specialised Coverage

- Embedded database architecture
- In-process execution
- Columnar vectorised execution
- Analytical query processing
- SQL dialect and functionality
- Storage architecture
- Buffer management
- Query optimisation
- Parallel execution
- Memory management
- Out-of-core processing
- Parquet integration
- CSV and JSON processing
- Data lake integration
- Python and R integration
- C/C++ APIs
- Extensions
- Analytical benchmarking
- ETL and local analytics
- Embedded application development

## F. Milvus — Specialised Coverage

- Vector database fundamentals
- Embeddings and vector representations
- Similarity metrics
- ANN search
- KNN search
- IVF indexes
- HNSW
- DiskANN
- Product quantisation
- Vector collection architecture
- Schema and metadata
- Scalar filtering
- Hybrid search
- Dense and sparse vectors
- Multivector and multimodal retrieval
- Distributed architecture
- Index building
- Search performance
- Consistency and data management
- RAG integration
- AI retrieval pipelines
- Vector database benchmarking

## G. ScyllaDB — Specialised Coverage

- Distributed NoSQL architecture
- Cassandra data model and compatibility
- Partition keys and clustering keys
- Data distribution
- Token ring and partitioning
- Replication strategies
- Consistency levels
- Tunable consistency
- Lightweight transactions
- Compaction strategies
- SSTables
- Memtables
- Commit log
- Caching
- ScyllaDB shard-per-core architecture
- Seastar framework
- Asynchronous programming
- High-throughput query engineering
- Repair and recovery
- Monitoring and benchmarking
- Production cluster operations

*Technical note: Features and terminology evolve. The detailed technology syllabi must distinguish currently supported capabilities from historical, deprecated or experimental functionality.*

---

# 6. 🛠️ Practical Engineering Portfolio

We will not treat theoretical understanding as the final destination.

Every technology should contribute to a practical project.

| Technology | Primary Project | Engineering Skills |
|---|---|---|
| TimescaleDB | IoT Monitoring Platform | Time-series ingestion, aggregation and retention |
| Elasticsearch | Intelligent Search Platform | Indexing, relevance and distributed search |
| CockroachDB | Distributed E-commerce Backend | Transactions, replication and resilience |
| TiDB | Enterprise Transaction Analytics | Distributed SQL and HTAP |
| DuckDB | Local Data Intelligence Engine | Analytical SQL and data processing |
| Milvus | Semantic Knowledge Retrieval | Embeddings, vector search and RAG |
| ScyllaDB | High-Throughput Event Platform | Distributed data modelling and low-latency operations |

## Integrated Portfolio Project

### 🌐 Unified Multi-Database Intelligence Platform

After completing the seven technologies, an integrated project can demonstrate how specialised databases work together.

Proposed architecture:

```text
                  ┌──────────────────────┐
                  │    React Frontend    │
                  └──────────┬───────────┘
                             │
                  ┌──────────▼───────────┐
                  │   FastAPI Backend    │
                  └──────────┬───────────┘
                             │
          ┌──────────────────┼──────────────────┐
          │                  │                  │
   ┌──────▼──────┐    ┌──────▼──────┐    ┌──────▼──────┐
   │ TimescaleDB │    │ Elasticsearch│    │   Milvus    │
   │ Time-Series │    │ Full Search  │    │ Vector RAG  │
   └─────────────┘    └─────────────┘    └─────────────┘
          │                  │                  │
          └──────────────────┼──────────────────┘
                             │
                  ┌──────────▼───────────┐
                  │ Analytics & Services │
                  └──────────┬───────────┘
                             │
               ┌─────────────┼─────────────┐
               │             │             │
          ┌────▼────┐  ┌─────▼────┐  ┌─────▼─────┐
          │ DuckDB  │  │ Cockroach│  │ ScyllaDB  │
          │Analytics│  │DB / TiDB │  │ Event Data│
          └─────────┘  └──────────┘  └───────────┘
```

This is a conceptual integration architecture, not a requirement that all seven databases must always be deployed together.

We will select components based on actual workload requirements.

---

# 7. 🧠 Engineering Problem-Solving Framework

Every major practical problem should be approached systematically.

```text
        IDENTIFY THE PROBLEM
                 │
                 ▼
       UNDERSTAND THE WORKLOAD
                 │
                 ▼
       SELECT THE TECHNOLOGY
                 │
                 ▼
       DESIGN THE ARCHITECTURE
                 │
                 ▼
        IMPLEMENT THE SYSTEM
                 │
                 ▼
       TEST AND BENCHMARK
                 │
                 ▼
       IDENTIFY BOTTLENECKS
                 │
                 ▼
         OPTIMISE THE SYSTEM
                 │
                 ▼
       DOCUMENT THE DECISION
```

For every engineering solution, understand:

- What was the original problem?
- Why did the existing approach fail?
- What characteristics did the workload have?
- Why was this database selected?
- What alternatives were considered?
- What trade-offs were introduced?
- How was correctness verified?
- How was performance measured?
- What happens when components fail?

The goal is to develop engineering judgement rather than memorise technology-specific commands.

---

# 8. 🧪 Practical Learning Standards

Every module must provide meaningful practical coverage.

### Technical laboratories

- Installation and environment configuration
- Database initialisation
- Data modelling
- Query execution
- Index creation
- Data ingestion
- Application integration
- Performance measurement
- Monitoring
- Backup and recovery
- Troubleshooting
- Security configuration

### Engineering exercises

- Diagnose slow queries.
- Investigate inefficient storage.
- Identify incorrect data models.
- Simulate workload spikes.
- Investigate consistency problems.
- Compare alternative architectures.
- Measure throughput and latency.
- Analyse memory and CPU consumption.
- Investigate node or service failures where applicable.

### Documentation standards

Each module README must include:

1. Complete syllabus.
2. Learning objectives.
3. Technical prerequisites.
4. Important terminology.
5. Conceptual relationships.
6. Practical implementation expectations.
7. Engineering exercises.
8. Expected deliverables.
9. Technology-specific resources.
10. Completion criteria.

---

# 9. 🎓 Academic and Professional Relevance

Tier B should support both university-level understanding and professional development.

## Academic connections

Relevant topics include:

- Database Management Systems
- Distributed Systems
- Operating Systems
- Computer Networks
- Data Structures and Algorithms
- Computer Architecture
- Information Retrieval
- Big Data Analytics
- Cloud Computing
- Artificial Intelligence

We will explicitly distinguish:

**Academic fundamentals:** General concepts that apply across databases.

**Technology-specific engineering:** How an individual database implements those concepts.

**Industry applications:** How organisations use those implementations in production.

## Career relevance

The knowledge developed through Tier B can support preparation for roles such as:

- Database Engineer
- Backend Engineer
- Data Engineer
- Search Engineer
- Distributed Systems Engineer
- Infrastructure Engineer
- AI Infrastructure Engineer
- Database Performance Engineer
- Software Engineer

These are potential career pathways, not guaranteed outcomes.

---

# 10. 📁 Recommended GitHub Repository Structure

```text
TIER-B-APPLIED-ENGINEERING/
│
├── README.md
│
├── 01-TIMESCALEDB/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
├── 02-ELASTICSEARCH/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
├── 03-COCKROACHDB/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
├── 04-TIDB/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
├── 05-DUCKDB/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
├── 06-MILVUS/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
├── 07-SCYLLADB/
│   ├── README.md
│   ├── MODULE-01-FOUNDATIONS.md
│   ├── MODULE-02-INDUSTRY-ENGINEERING.md
│   └── MODULE-03-ADVANCED-ENGINEERING.md
│
└── INTEGRATED-PROJECTS/
    └── MULTI-DATABASE-INTELLIGENCE-PLATFORM/
```

---

# 11. ✅ Tier B Completion Criteria

Tier B will be considered complete when:

- [ ] All seven technology READMEs are complete.
- [ ] All 21 module READMEs are complete.
- [ ] Every promised syllabus area has been delivered.
- [ ] Fundamental concepts have been understood.
- [ ] Practical implementation exercises have been performed.
- [ ] Industry-oriented projects have been developed.
- [ ] Performance and reliability concepts have been investigated.
- [ ] Technology comparisons have been documented.
- [ ] Relevant advanced concepts have been explored.
- [ ] Integrated engineering project has been developed.

**Important:** Completing the README files establishes the learning roadmap. It does not mean the practical learning, implementation or projects are already complete.

---

# 12. 🚀 Final Mission

Tier B is about developing the ability to work with specialised database technologies as an engineer.

Not just knowing what Elasticsearch is.

But understanding how indexing works, why search relevance matters, how distributed shards behave, how performance degrades and how to investigate the problem.

Not just knowing what Milvus is.

But understanding embeddings, approximate nearest-neighbour algorithms, index selection, retrieval quality and the engineering behind AI-powered search.

Not just knowing what CockroachDB is.

But understanding distributed transactions, consistency, replication and the trade-offs involved in building resilient systems.

That is the level of understanding we're targeting.

```text
                TIER B
           APPLIED ENGINEERING
                    │
          ┌─────────┴─────────┐
          │                   │
      7 DATABASES        3 MODULES EACH
          │                   │
          └─────────┬─────────┘
                    │
           21 COMPREHENSIVE
                MODULES
                    │
                    ▼
          PRACTICAL ENGINEERING
                    │
                    ▼
          INDUSTRY-READY SKILLS
                    │
                    ▼
          PROFESSIONAL GROWTH 🚀
```

**The mission is simple: Learn the technology. Understand its engineering. Build something meaningful with it.**
