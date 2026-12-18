# Database Management Systems

> **Because storing important data in `final_final_v7_reallyfinal.json`
> is not a database strategy. 🗄️**

## 🌷 What is this subject, and why should I care?

A DBMS stores, retrieves, protects and coordinates access to data.
Database knowledge is essential for applications that need correctness,
concurrency, durability and useful queries.

## 🧭 Prerequisites

Basic programming, sets/relations and comfort reading structured data.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Data models and relational foundations

Understand database schemas, instances, tables, tuples, attributes,
domains, keys and integrity constraints. Learn how relational algebra
concepts relate to SQL queries.

### 2. SQL querying

Practise SELECT, filtering, sorting, grouping, aggregates, joins,
subqueries, common table expressions, views and data modification. Learn
NULL semantics and why joins can multiply rows.

### 3. Conceptual design

Translate requirements into entities, attributes and relationships. Draw
ER diagrams, identify cardinality and participation, then map the model
into tables and constraints.

### 4. Functional dependencies and normalization

Study functional dependencies, candidate keys, 1NF, 2NF, 3NF and BCNF.
Normalization reduces update anomalies; denormalization may be justified
for measured read performance.

### 5. Storage and indexing

Understand pages, records, disk I/O, B-trees/B+ trees, hash indexes,
clustered versus non-clustered indexes and the cost of maintaining
indexes during writes.

### 6. Query processing and optimization

Learn parsing, logical plans, physical plans, join algorithms,
selectivity, statistics and EXPLAIN plans. Optimise based on measured
query plans, not guesses.

### 7. Transactions and concurrency

Study ACID, isolation levels, dirty reads, non-repeatable reads, phantom
reads, locks, MVCC, deadlocks and serializability.

### 8. Recovery and reliability

Understand write-ahead logging, checkpoints, backups, restore testing
and crash recovery. A backup that has never been restored is only a
hopeful file.

### 9. NoSQL and distributed data

Compare document, key-value, wide-column and graph stores. Learn
replication, partitioning, consistency trade-offs and when relational
constraints are valuable.

## 👀 Concept visualisation

``` text
Application
    |
    v
SQL query --> Query planner --> Execution engine
                                  |
                                  v
                         Indexes + data pages
                                  |
                                  v
                         Durable storage / log
```

## 🏙️ Practical applications

-   Banking transfers require transaction correctness.
-   E-commerce catalogues use indexing and carefully modelled
    relationships.
-   Analytics systems use aggregation and columnar storage.
-   Messaging services may use relational and key-value stores for
    different workloads.

## 🧪 Practical labs

-   [ ] Design and populate a university database with constraints.
-   [ ] Write joins and aggregation queries for a sales dataset.
-   [ ] Use EXPLAIN ANALYZE to investigate a slow query.
-   [ ] Demonstrate a transaction rollback and concurrent update
    conflict.
-   [ ] Create a backup and verify a restore.

## 🧩 Problems and exercises

-   [ ] Find customers with no orders using joins or NOT EXISTS.
-   [ ] Return the top N products per category using window functions.
-   [ ] Detect duplicate records safely.
-   [ ] Explain which index supports a given filter and ordering.
-   [ ] Model a money transfer without partial updates.

## 🧠 Engineering case study

During checkout, two users try to purchase the final unit. Model
inventory updates as a transaction, choose an appropriate concurrency
strategy, and test that stock never becomes negative.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://www.postgresql.org/docs/
-   https://use-the-index-luke.com/
-   https://sqlbolt.com/
-   https://pgexercises.com/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
