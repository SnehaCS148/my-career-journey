# 🏛️ Apache Cassandra — Level 01: UNDERSTAND
## Database and Distributed Systems Foundations

> 🧠 **Mission:** Database ko sirf use karna nahi, uske peeche hone wali engineering ko samajhna.
>
> 🎯 **Starting Point:** Absolute Beginner — Class 10 level.
>
> 🏆 **Destination:** Strong foundational understanding of databases, distributed systems and Apache Cassandra.

---

# 🌸 1. Welcome to Level 01!

Hey Engineer! 👋😎

Welcome to the first level of your Apache Cassandra journey.

Ek interesting question se start karte hain.

Imagine karo tum ek application bana rahe ho jahan:

- Millions of users hain. 👥
- Har second thousands of messages generate ho rahe hain. 💬
- Users different countries mein hain. 🌍
- Application ko continuously available rehna hai.
- Agar ek server fail ho jaye, toh application band nahi honi chahiye.

Ab question:

**Itna saara data store kahan karoge?**

Ek normal computer mein?

Ek single database server mein?

Ya multiple connected machines mein?

Yahin se distributed database engineering ki story start hoti hai.

Aur isi story mein Apache Cassandra enter karta hai. 🚀

Lekin Cassandra ko properly samajhne se pehle humein database ki duniya samajhni hogi.

Is level mein hum wahi karenge.

---

# 🎯 2. What Will You Become After This Level?

Level 01 complete karne ke baad tumhe:

| Skill | Expected Understanding |
|---|---|
| Database Fundamentals | Database kya hai aur kyun use hota hai |
| DBMS | Database management system ka role |
| Data Modelling | Data ko logically organise karna |
| SQL vs NoSQL | Different database approaches compare karna |
| Distributed Systems | Multiple computers milkar kaise kaam karte hain |
| Cassandra Fundamentals | Cassandra kya hai aur kis problem ko solve karta hai |
| CQL | Cassandra Query Language ki foundation |
| Cassandra Architecture | Nodes, clusters aur replication ka basic understanding |
| Storage Fundamentals | Data internally kaise organise hota hai |
| Engineering Thinking | Database choose karne ke decisions samajhna |

### 🧠 The real objective

Tumhe kisi interviewer ke question:

**"What is Apache Cassandra?"**

ka answer sirf definition mein nahi dena chahiye.

Tumhe explain karna aana chahiye:

1. Traditional databases ki limitations kya ho sakti hain?
2. Distributed database ki need kab hoti hai?
3. Cassandra ka architecture kaise work karta hai?
4. Data multiple nodes par kaise distribute hota hai?
5. Replication ka purpose kya hai?
6. Cassandra kis type ke applications ke liye suitable hai?
7. Cassandra use karna kab unnecessary ya inappropriate ho sakta hai?

That's the difference between memorising and understanding. 🧠✨

---

# 🗺️ 3. Level 01 — Complete Module Map

Level 01 contains five modules.

```text
             🏛️ APACHE CASSANDRA
                      |
                      |
              LEVEL 01: UNDERSTAND
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
       MODULE 01   MODULE 02   MODULE 03
       Foundations Fundamentals Architecture
          |           |           |
          └───────────┼───────────┘
                      |
             ┌────────┴────────┐
             ▼                 ▼
          MODULE 04         MODULE 05
          CQL & Operations  Storage Architecture
             |                 |
             └────────┬────────┘
                      |
                      ▼
               🏆 LEVEL CAPSTONE
          Cassandra Architecture and
             Data Modelling Explorer
```

## 📚 Module Directory

| Module | Name | Primary Objective |
|---|---|---|
| 01 | Database and Distributed Systems Foundations | Understand database fundamentals |
| 02 | Cassandra Fundamentals and Data Modelling | Understand Cassandra and its data model |
| 03 | Cassandra Architecture and Distributed Nodes | Understand cluster architecture |
| 04 | CQL and Core Database Operations | Learn Cassandra query operations |
| 05 | Storage Architecture and Internal Data Organisation | Understand how Cassandra organises stored data |

**Learning sequence matters.**

Module 01 ke concepts samjhe bina directly Module 04 ke queries par jump karna aisa hai jaise bina alphabet seekhe Shakespeare padhne chale jaana. 😭📚

---

# 🧩 4. MODULE 01 — Database and Distributed Systems Foundations

## 🎯 Mission

Database ki duniya mein zero se entry.

Hum computer ke file system se start karenge aur gradually distributed database architecture tak pahunchेंगे.

### Topics Covered

#### 01. Understanding Data

- What is data?
- What is information?
- Raw data vs processed data.
- Data representation.
- Data types.
- Structured data.
- Semi-structured data.
- Unstructured data.
- Real-world examples of data.

#### 02. Understanding Databases

- What is a database?
- Why do applications need databases?
- Database vs file system.
- Database vs DBMS.
- What is a Database Management System?
- Database users and administrators.
- Database operations.
- CRUD operations:
  - Create
  - Read
  - Update
  - Delete

#### 03. Database Models

- Hierarchical database model.
- Network database model.
- Relational database model.
- Object-oriented database model.
- NoSQL database models.
- Document databases.
- Key-value databases.
- Wide-column databases.
- Graph databases.

#### 04. SQL vs NoSQL

- What is SQL?
- What is NoSQL?
- Relational database concepts.
- Tables, rows and columns.
- Primary keys.
- Foreign keys.
- Schema.
- Flexible data models.
- SQL vs NoSQL comparison.
- When to use SQL.
- When to consider NoSQL.

#### 05. Distributed Systems Foundations

- What is a computer system?
- What is a server?
- What is a client?
- Client-server architecture.
- What is a node?
- What is a cluster?
- Single-node vs multi-node systems.
- Distributed computing.
- Horizontal scaling.
- Vertical scaling.
- Network communication.
- Server failure.
- Fault tolerance.
- Availability.
- Reliability.
- Scalability.

#### 06. Distributed Database Fundamentals

- What is a distributed database?
- Centralised vs distributed databases.
- Data distribution.
- Data replication.
- Data partitioning.
- Consistency.
- Availability.
- Network partition.
- CAP theorem introduction.
- Distributed database use cases.

#### 07. Why Apache Cassandra?

- Problems Cassandra aims to solve.
- Distributed database requirements.
- High availability.
- Horizontal scalability.
- Peer-to-peer architecture.
- Multi-node data storage.
- Cassandra use cases.
- Cassandra limitations.
- When Cassandra is not the right choice.

### 🧪 Practical Learning

- Create structured data using JSON.
- Store and retrieve data using a basic database.
- Compare a file-based application with a database-backed application.
- Design a simple user database.
- Draw a client-server architecture.
- Simulate a multi-node distributed system on paper.
- Explain replication and partitioning using real-world examples.

### 🏆 Module Project

**Database Fundamentals Explorer**

Build an educational application that demonstrates:

1. Data vs information.
2. Database vs file system.
3. SQL vs NoSQL.
4. Database models.
5. Client-server architecture.
6. Single-node vs distributed architecture.
7. Horizontal vs vertical scaling.
8. Replication and partitioning.
9. Basic database operations.

### Expected Outcome

You should be able to explain what databases are, why distributed systems exist and what kind of problems Cassandra is designed to address.

---

# 🧩 5. MODULE 02 — Cassandra Fundamentals and Data Modelling

## 🎯 Mission

Ab hum Cassandra ki actual duniya mein enter karenge.

Module 01 mein humne database ka concept samjha.

Ab hum samjhenge ki Cassandra different databases se kaise alag hai.

### Topics Covered

#### 01. Introduction to Apache Cassandra

- What is Apache Cassandra?
- History and evolution.
- Cassandra's distributed database philosophy.
- Wide-column database model.
- Open-source ecosystem.
- Apache Cassandra project.
- Cassandra use cases.
- Strengths and limitations.

#### 02. Cassandra vs Other Databases

- Cassandra vs MySQL.
- Cassandra vs PostgreSQL.
- Cassandra vs MongoDB.
- Cassandra vs Redis.
- Cassandra vs DynamoDB.
- Relational vs wide-column database.
- Workload-based database selection.

#### 03. Cassandra Data Model

- Keyspace.
- Table.
- Row.
- Column.
- Primary key.
- Partition key.
- Clustering column.
- Composite primary key.
- Compound partition key.
- Static columns.
- Collections.
- User-defined types.
- Data types.

#### 04. Data Modelling Philosophy

- Query-driven data modelling.
- Access patterns.
- Denormalisation.
- Data duplication.
- Partition design.
- Row organisation.
- Wide partitions.
- Data locality.
- Query-oriented schema design.

#### 05. Understanding Cassandra Keys

- Primary key structure.
- Partition key responsibilities.
- Clustering column responsibilities.
- Composite keys.
- Partition identity.
- Row ordering.
- Key design mistakes.

#### 06. Data Modelling in Practice

Case study: Student Management System.

Design tables for:

- Students by ID.
- Students by department.
- Students by semester.
- Student attendance.
- Student examination records.

Important engineering lesson:

Cassandra mein relational database jaisa ek universal schema bana kar har possible query efficiently execute karne ki expectation nahi rakhni chahiye.

Instead, tumhe pehle application ke queries aur access patterns samajhne honge.

**Queries influence the data model.**

### 🧪 Practical Learning

- Install Cassandra.
- Explore Cassandra's environment.
- Open `cqlsh`.
- Create a keyspace.
- Create a table.
- Define primary keys.
- Insert sample records.
- Query data.
- Experiment with partition keys.
- Experiment with clustering columns.
- Compare alternative table designs.

### 🏆 Module Project

**Cassandra Data Modelling Laboratory**

Create a collection of practical database schemas for:

1. Student management.
2. E-commerce orders.
3. Social media posts.
4. IoT sensor readings.
5. Messaging application.

For every schema, document:

- Application requirements.
- Query patterns.
- Table design.
- Primary key.
- Partition key.
- Clustering columns.
- Expected access pattern.
- Design limitations.

### Expected Outcome

You should be able to design basic Cassandra tables based on application requirements instead of blindly copying relational database schemas.

---

# 🧩 6. MODULE 03 — Cassandra Architecture and Distributed Nodes

## 🎯 Mission

Ab database ke andar jhaankne ka time hai. 🔬

Ek Cassandra database sirf ek computer par depend nahi karta.

It can operate as a distributed cluster containing multiple nodes.

Hum samjhenge ki ye nodes communicate kaise karte hain aur data ka distribution kaise hota hai.

### Topics Covered

#### 01. Cassandra Architecture Overview

- Cassandra architecture.
- Distributed architecture.
- Peer-to-peer architecture.
- Leaderless architecture.
- Node responsibilities.
- Cluster responsibilities.
- Data ownership.
- Request routing.

#### 02. Nodes and Clusters

- What is a node?
- What is a cluster?
- Node membership.
- Cluster topology.
- Data centres.
- Racks.
- Multi-node architecture.
- Single-node development environment.
- Multi-node deployment concepts.

#### 03. Data Distribution

- Partitioning.
- Partition key hashing.
- Token concept.
- Token ring.
- Consistent hashing.
- Virtual nodes.
- Token ownership.
- Data placement.
- Partition distribution.

#### 04. Replication

- What is replication?
- Why replication matters.
- Replication factor.
- Replica nodes.
- SimpleStrategy.
- NetworkTopologyStrategy.
- Data centre awareness.
- Rack awareness.
- Replica placement.

#### 05. Request Lifecycle

- Client request.
- Coordinator node.
- Replica communication.
- Read request.
- Write request.
- Response handling.
- Request routing.
- Consistency-level preview.

#### 06. Failure and Recovery Fundamentals

- Node failure.
- Network failure.
- Replica availability.
- Failure detection.
- Gossip protocol.
- Failure recovery.
- Hinted handoff.
- Repair concepts.
- High availability.

### 🧠 Visualise the Architecture

Imagine a university with three library buildings.

```text
                 🏫 UNIVERSITY
                      |
              Central Application
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
       NODE A       NODE B       NODE C
       Library 1    Library 2    Library 3
          |           |           |
          └───────────┼───────────┘
                      |
              Distributed Data
```

Suppose a student record is stored across multiple nodes.

Replication means copies of the data can exist on multiple nodes.

If one node becomes unavailable, another replica may still serve the request, depending on replication placement, consistency level and failure conditions.

**Important:** Replication does not automatically mean every request succeeds. Cassandra's consistency configuration and the availability of replicas matter.

### 🧪 Practical Learning

- Run a local Cassandra node.
- Explore node information.
- Use `nodetool status`.
- Inspect cluster topology.
- Explore token ownership.
- Configure replication strategies.
- Observe replication factor.
- Examine coordinator and replica roles.
- Simulate node availability changes in a controlled environment.

### 🏆 Module Project

**Cassandra Cluster Architecture Simulator**

Build a simulator that demonstrates:

1. Multiple Cassandra nodes.
2. Cluster membership.
3. Partition distribution.
4. Token ownership.
5. Replica placement.
6. Replication factor.
7. Node failure.
8. Replica availability.
9. Request routing.

### Expected Outcome

You should be able to draw Cassandra's architecture and explain how data is distributed across nodes.

---

# 🧩 7. MODULE 04 — CQL and Core Database Operations

## 🎯 Mission

Theory se implementation ki taraf move karte hain. 💻

Ab tum Cassandra ke saath interact karna seekhoge.

Cassandra uses **Cassandra Query Language (CQL)**.

CQL SQL jaisa dikhta hai, lekin iska data model aur query behaviour relational SQL se different hai.

### Topics Covered

#### 01. CQL Fundamentals

- Introduction to CQL.
- CQL syntax.
- CQL shell.
- Statements.
- Identifiers.
- Keywords.
- Data types.
- Comments.
- Query execution.

#### 02. Keyspace Operations

- Creating keyspaces.
- Altering keyspaces.
- Dropping keyspaces.
- Replication configuration.
- SimpleStrategy.
- NetworkTopologyStrategy.

#### 03. Table Operations

- Creating tables.
- Altering tables.
- Dropping tables.
- Truncating tables.
- Describing tables.
- Inspecting schema.
- Primary key definitions.

#### 04. CRUD Operations

- INSERT.
- SELECT.
- UPDATE.
- DELETE.
- WHERE clause.
- LIMIT.
- ORDER BY.
- TTL.
- Timestamp basics.

#### 05. Cassandra Data Types

- Text.
- Varchar.
- Int.
- Bigint.
- Boolean.
- Float.
- Double.
- Decimal.
- UUID.
- TimeUUID.
- Timestamp.
- Date.
- Time.
- Blob.
- List.
- Set.
- Map.
- Tuple.
- User-defined types.

#### 06. Query Restrictions

- Partition-key restrictions.
- Clustering-column restrictions.
- Query filtering.
- ALLOW FILTERING.
- Query design limitations.
- Why arbitrary relational queries are not always supported.
- Efficient query patterns.

#### 07. Lightweight Transactions Introduction

- Conditional writes.
- IF EXISTS.
- IF NOT EXISTS.
- Compare-and-set behaviour.
- Lightweight transaction fundamentals.
- Paxos introduction.
- Performance considerations.

### 🧪 Practical Learning

Create a Cassandra database for an online learning platform.

Tables:

```text
learning_platform
│
├── students
├── courses
├── lessons_by_course
├── enrollments_by_student
└── progress_by_student
```

Perform:

- Database creation.
- Table creation.
- Record insertion.
- Data retrieval.
- Data updates.
- Record deletion.
- TTL-based expiration.
- Conditional updates.
- Query restriction experiments.

### 🏆 Module Project

**Cassandra Learning Platform Database**

Create a working database backend that supports:

1. Student registration records.
2. Course information.
3. Lessons organised by course.
4. Student enrolments.
5. Learning progress.
6. Basic record management.

Document every query and explain why its table design supports that query.

### Expected Outcome

You should be able to create Cassandra schemas and perform fundamental database operations using CQL.

---

# 🧩 8. MODULE 05 — Storage Architecture and Internal Data Organisation

## 🎯 Mission

Ab hum Cassandra ke internal storage engine ko understand karenge.

Application ne data insert kar diya.

Lekin database ke andar actual mein kya hua?

Data kahan gaya?

Disk par kaise store hua?

Updates kaise handle hue?

Ye module unhi questions ka answer hai.

### Topics Covered

#### 01. Cassandra Write Path

- Overview of write path.
- Coordinator role.
- Replica write.
- Commit log.
- Memtable.
- SSTable.
- Write acknowledgement.
- Durable writes.

#### 02. Cassandra Read Path

- Read request.
- Coordinator.
- Replica reads.
- Memtable lookup.
- SSTable lookup.
- Bloom filters.
- Partition indexes.
- Data retrieval.
- Read reconciliation.

#### 03. Storage Components

- Commit log.
- Memtables.
- SSTables.
- Partition indexes.
- Summary structures.
- Bloom filters.
- Compression.
- Data files.
- Metadata files.

#### 04. Compaction

- What is compaction?
- Why compaction is required.
- SSTable merging.
- Tombstones.
- Data cleanup.
- Compaction strategies.
- SizeTieredCompactionStrategy.
- LeveledCompactionStrategy.
- TimeWindowCompactionStrategy.

#### 05. Deletion and Expiration

- Delete operations.
- Tombstones.
- TTL.
- Expired data.
- Garbage collection concepts.
- Tombstone accumulation.
- Grace period.
- Compaction interaction.

#### 06. Storage Engineering

- Write amplification.
- Read amplification.
- Disk utilisation.
- Memory usage.
- Storage efficiency.
- Compaction overhead.
- Read performance.
- Write performance.

### 🧠 Visualise the Write Path

```text
       APPLICATION
            |
            ▼
       CASSANDRA NODE
            |
            ▼
       WRITE REQUEST
            |
       ┌────┴─────┐
       |          |
       ▼          ▼
   COMMIT LOG   MEMTABLE
       |          |
       |          ▼
       |       MEMORY
       |          |
       └────┬─────┘
            |
            ▼
       FLUSH TO DISK
            |
            ▼
         SSTABLE
            |
            ▼
         STORAGE
```

This is a simplified learning diagram.

In real Cassandra, the write path involves coordination, replication and replica-specific persistence behaviour. The exact implementation details depend on the Cassandra version.

### 🧪 Practical Learning

- Insert records.
- Observe SSTable creation.
- Inspect table storage.
- Explore `nodetool tablestats`.
- Explore `nodetool cfstats` where supported by the selected version.
- Observe commit log configuration.
- Study memtable flushing.
- Inspect compaction behaviour.
- Explore tombstones.
- Observe TTL expiration.
- Compare storage behaviour under different workloads.

### 🏆 Module Project

**Cassandra Storage Architecture Explorer**

Build an educational tool that demonstrates:

1. Write path.
2. Read path.
3. Commit log.
4. Memtable.
5. SSTable.
6. Flush operation.
7. Compaction.
8. Tombstones.
9. TTL expiration.
10. Basic storage statistics.

### Expected Outcome

You should be able to explain how Cassandra handles writes, reads and disk storage at a foundational level.

---

# 🏆 9. LEVEL 01 CAPSTONE PROJECT

# Cassandra Architecture and Data Modelling Explorer

This is the main project of Level 01.

Ab tak humne five modules mein different concepts study kiye.

Now we combine them into one engineering project.

## 🎯 Project Objective

Build an interactive educational and technical explorer for Apache Cassandra.

It should help a beginner understand Cassandra while also demonstrating actual database concepts.

## Required Components

### Component 01 — Database Fundamentals

- Data vs information.
- Database vs DBMS.
- SQL vs NoSQL.
- Database models.

### Component 02 — Distributed Systems Visualiser

- Client-server communication.
- Multiple nodes.
- Cluster formation.
- Horizontal scaling.
- Vertical scaling.

### Component 03 — Cassandra Data Model Explorer

- Keyspaces.
- Tables.
- Rows.
- Columns.
- Partition keys.
- Clustering columns.
- Composite primary keys.

### Component 04 — Cluster Architecture Visualiser

- Node representation.
- Token ownership.
- Partition distribution.
- Replication.
- Replica placement.

### Component 05 — CQL Playground

- Create keyspace.
- Create table.
- Insert records.
- Select records.
- Update records.
- Delete records.

### Component 06 — Storage Architecture Explorer

- Commit log.
- Memtable.
- SSTable.
- Flush.
- Compaction.
- Tombstones.

### Component 07 — Learning and Assessment

- Concept explanations.
- Interactive diagrams.
- Practical exercises.
- Quizzes.
- Scenario-based challenges.
- Technical documentation.

## 🧰 Suggested Technology Stack

| Layer | Suggested Technology |
|---|---|
| Frontend | React + TypeScript |
| Styling | CSS / Tailwind CSS |
| Backend | Python + FastAPI |
| Database | Apache Cassandra |
| Database Client | Python Cassandra driver |
| Testing | Pytest |
| Version Control | Git + GitHub |
| Documentation | Markdown |
| Deployment | Docker |

Technology selection can change if the project requirements justify it.

## 📏 Engineering Quality Requirements

The project should include:

- Meaningful modular code.
- Clear architecture.
- Reusable components.
- Error handling.
- Input validation.
- Automated tests.
- Technical documentation.
- Installation instructions.
- API documentation where applicable.
- Reproducible development environment.

### Code Quality Target

For implementation-heavy modules, maintain a target of **3,000+ meaningful lines of implementation code per module**, where the scope justifies it.

Important:

- Generated files do not count as meaningful implementation.
- Repeated boilerplate does not count as meaningful engineering.
- Tests and documentation should be tracked separately.
- LOC targets are engineering goals, not proof of project completion.

---

# 🧠 10. How We Will Learn Every Topic

Our learning system follows six stages.

```text
       🧠 UNDERSTAND
              |
              ▼
       💻 IMPLEMENT
              |
              ▼
       🏗️ ENGINEER
              |
              ▼
       🔬 EVALUATE
              |
              ▼
       ⚙️ OPERATE
              |
              ▼
       🚀 INNOVATE
```

Even inside Level 01, we will progressively develop these six ways of thinking.

## Stage 1 — Understand

Start from the simplest explanation.

Example:

What is a database?

We will explain it using a school library analogy before introducing technical definitions.

## Stage 2 — Implement

Write actual commands and code.

Example:

Create a keyspace and insert a record.

## Stage 3 — Engineer

Understand why the implementation works.

Example:

Why does Cassandra require a partition key?

## Stage 4 — Evaluate

Compare different approaches.

Example:

When is Cassandra a better choice than PostgreSQL?

## Stage 5 — Operate

Understand how a real system behaves.

Example:

What happens when a Cassandra node becomes unavailable?

## Stage 6 — Innovate

Explore deeper technical possibilities.

Example:

How could a distributed database visualiser help developers understand data placement?

---

# 🔬 11. Industry Case Studies

Theory without practical context is incomplete.

Throughout Level 01, we will study realistic engineering scenarios.

## Case Study 01 — Social Media Platform

Imagine a social media platform.

Users create:

- Posts.
- Comments.
- Likes.
- Activity records.
- Notifications.

Questions:

- How much data can be generated?
- Which queries must be fast?
- How can records be distributed?
- Which data should be replicated?
- What happens if one node fails?

## Case Study 02 — IoT Infrastructure

Imagine thousands of sensors continuously sending information.

```text
SENSOR 01 ─┐
SENSOR 02 ─┤
SENSOR 03 ─┼────► DISTRIBUTED DATABASE
SENSOR 04 ─┤
SENSOR 05 ─┘
```

Questions:

- How should sensor data be organised?
- How do we handle continuous writes?
- How should time-based records be queried?
- How do we manage large volumes of historical data?

## Case Study 03 — Messaging Application

Imagine a messaging application.

It needs:

- Message storage.
- Conversation history.
- User activity.
- Message delivery information.
- Multiple users communicating simultaneously.

Questions:

- How should conversations be modelled?
- What happens when a server fails?
- How can messages remain accessible?
- How should data be distributed?

## Case Study 04 — Multi-Region Application

Imagine an application operating in India, Europe and North America.

Questions:

- Where should data be stored?
- How should replicas be distributed?
- What happens during network interruptions?
- How does geographical distance affect latency?

These case studies will help connect Cassandra concepts with real engineering requirements.

---

# 🛠️ 12. Development Environment and Tools

We will gradually use the following tools.

| Tool | Purpose |
|---|---|
| Apache Cassandra | Main distributed database |
| `cqlsh` | Cassandra command-line interface |
| Docker | Containerised development environment |
| Python | Application development and experiments |
| Java | Understanding Cassandra ecosystem |
| Git | Version control |
| GitHub | Source code and documentation |
| Pytest | Automated testing |
| `nodetool` | Cassandra administration |
| Prometheus | Monitoring |
| Grafana | Visualisation |

Not every tool is required on day one.

We will introduce each tool when the relevant module needs it.

## Version Awareness

Cassandra evolves over time.

Therefore:

- Select a specific supported Cassandra release.
- Record its exact version.
- Follow documentation for that release.
- Verify commands before using them.
- Document version-dependent behaviour.
- Avoid blindly copying old tutorials.

Official documentation:

- Apache Cassandra: https://cassandra.apache.org/doc/
- Cassandra Source Code: https://github.com/apache/cassandra
- Docker: https://docs.docker.com/
- Python: https://www.python.org/
- Java: https://dev.java/

---

# 📚 13. Learning Resources

## Official Resources

1. [Apache Cassandra Documentation](https://cassandra.apache.org/doc/)
2. [Apache Cassandra GitHub](https://github.com/apache/cassandra)
3. [Cassandra Query Language Reference](https://cassandra.apache.org/doc/latest/cassandra/developing/cql/index.html)
4. [Apache Cassandra Architecture](https://cassandra.apache.org/doc/latest/cassandra/architecture/overview.html)

## Distributed Systems Foundations

Study these concepts alongside Cassandra:

- Distributed computing.
- Computer networks.
- Operating systems.
- Data structures.
- Database management systems.
- Computer architecture.
- System design.

These subjects are connected.

For example, understanding networking helps explain node communication, while understanding operating systems helps explain memory, disk I/O and process behaviour.

---

# 📝 14. Assessment System

Every module will include multiple types of assessments.

| Assessment | Purpose |
|---|---|
| Concept Questions | Check theoretical understanding |
| Visual Exercises | Test architecture comprehension |
| Coding Challenges | Develop implementation skills |
| CQL Exercises | Develop database query skills |
| Debugging Tasks | Build problem-solving ability |
| Design Challenges | Test engineering judgement |
| Case Studies | Connect concepts with industry |
| Interviews | Prepare for technical discussions |

## Module Completion Conditions

A module is complete only when:

- [ ] All listed topics have been studied.
- [ ] Concepts can be explained independently.
- [ ] Visual diagrams can be drawn.
- [ ] Practical exercises have been completed.
- [ ] Code or database experiments have been performed.
- [ ] Common mistakes are understood.
- [ ] Project requirements have been implemented.
- [ ] Automated tests pass where applicable.
- [ ] Documentation is complete.
- [ ] Interview questions can be answered with reasoning.

Reading a README is not the same as completing a module.

We measure actual understanding and implementation. 😎

---

# 🎓 15. Final Level 01 Mastery Checklist

Before moving to Level 02, verify the following.

## Database Foundations

- [ ] I understand data and information.
- [ ] I understand databases and DBMS.
- [ ] I can explain SQL and NoSQL.
- [ ] I understand relational and non-relational databases.
- [ ] I understand database models.

## Distributed Systems

- [ ] I understand client-server architecture.
- [ ] I understand nodes and clusters.
- [ ] I understand distributed computing.
- [ ] I can explain horizontal and vertical scaling.
- [ ] I understand availability and fault tolerance.
- [ ] I understand partitioning and replication.
- [ ] I can explain the basic idea of CAP theorem.

## Cassandra Fundamentals

- [ ] I can explain what Apache Cassandra is.
- [ ] I understand the wide-column data model.
- [ ] I understand keyspaces and tables.
- [ ] I understand partition keys.
- [ ] I understand clustering columns.
- [ ] I understand Cassandra's peer-to-peer architecture.
- [ ] I understand basic replication concepts.

## CQL and Storage

- [ ] I can execute basic CQL operations.
- [ ] I can create tables.
- [ ] I can insert and retrieve data.
- [ ] I understand the basic write path.
- [ ] I understand the basic read path.
- [ ] I understand commit logs, memtables and SSTables.
- [ ] I understand why compaction exists.

## Engineering

- [ ] I have completed the required practical exercises.
- [ ] I have built the module projects.
- [ ] I have documented my decisions.
- [ ] I can explain the architecture without memorised definitions.
- [ ] I can identify situations where Cassandra is not suitable.

---

# 🚀 16. What Comes Next?

Once Level 01 is complete, we move to:

# LEVEL 02 — IMPLEMENT

In Level 02, we will move beyond foundational understanding and begin building real applications using Cassandra.

Our next five modules will cover:

1. Development Environment and Client Programming.
2. Advanced CQL and Data Access Engineering.
3. Application Architecture and Cassandra Integration.
4. Full-Stack Distributed Application Development.
5. Real-World Cassandra Application Engineering.

The objective will be to transform theoretical understanding into working software.

---

# 💌 Final Message

Hey future engineer! 🥹

Ek baat yaad rakhna.

Database engineering ka matlab sirf SQL queries likhna nahi hota.

It means understanding:

- Data kaise organise hota hai.
- Systems kaise communicate karte hain.
- Servers kaise cooperate karte hain.
- Failures kaise handle hote hain.
- Applications kaise scale hoti hain.
- Engineering decisions kaise liye jaate hain.

Hum Cassandra ko sirf ek database ki tarah nahi padhenge.

Hum ise distributed systems, storage engineering, architecture aur production software development samajhne ke ek practical medium ki tarah use karenge.

Slowly. Properly. Deeply.

**No blind memorisation. No skipping fundamentals. No fake project completion.**

One concept at a time. One implementation at a time. 🧠💻

## 🏁 LEVEL 01 — UNDERSTAND

**Status:** Curriculum roadmap defined.

**Next Mission:** Module 01 — Database and Distributed Systems Foundations.

Let's build the fundamentals first. 🚀
