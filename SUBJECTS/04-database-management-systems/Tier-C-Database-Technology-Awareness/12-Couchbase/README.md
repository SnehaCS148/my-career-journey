
# 🛋️ Couchbase
## Complete Technology Study — Tier C | Technology 12/12

> **The mission:** Understand Couchbase from absolute beginner level to practical engineering level. By the end, you should be able to explain its architecture, design its data model, write SQL++ queries, connect an application, understand distributed operations, and identify when Couchbase is the right database for a real product.

---

# 🌸 00. First, Meet Couchbase!

Imagine you're building an application like a shopping platform.

Your application needs to store:

- 👤 User profiles.
- 🛍️ Products.
- 🛒 Shopping carts.
- 📦 Orders.
- 💳 Payment-related transaction records.
- ⭐ Product reviews.
- 🔔 Notifications.
- 📊 User activity.

Now imagine that thousands or millions of people are using your application simultaneously.

Some users are:
- Browsing products.
- Updating their shopping carts.
- Searching for products.
- Placing orders.
- Checking their order history.

Your database must handle all these activities without becoming a sleepy tortoise. 🐢

Traditional relational databases are excellent at structured data and relationships, but applications sometimes need a different combination:

1. Very fast access to individual records.
2. Flexible data structures.
3. Horizontal scalability.
4. Distributed availability.
5. SQL-like querying.
6. Full-text search.
7. Mobile and offline data synchronization.

This is where Couchbase enters the room. 😎

## 0.1 What exactly is Couchbase?

**Couchbase is a distributed NoSQL database platform that primarily stores data as JSON documents and provides a high-performance key-value data-access system.**

Let's decode that sentence.

| Term | Meaning |
|---|---|
| NoSQL | A family of database systems that do not require the traditional relational-table model. |
| Distributed | Data and database responsibilities can be spread across multiple machines. |
| JSON | A text-based data format that represents information using objects, arrays and values. |
| Document database | A database that stores individual records as documents rather than requiring every record to follow a fixed table structure. |
| Key-value | A storage pattern in which a unique key identifies a corresponding value. |
| Horizontal scaling | Increasing capacity by adding more machines rather than only upgrading one machine. |

Couchbase combines several database capabilities:

- Key-value storage for fast document access.
- Document storage for flexible JSON data.
- SQL++ for querying JSON documents.
- Indexing for faster searches and queries.
- Full-text search for searching meaningful text.
- Analytics for large analytical workloads.
- Eventing for reacting to data changes.
- Replication for availability and geographic distribution.
- Mobile technologies for offline-first applications.

**Important:** Couchbase is not simply a JSON file storage system. It is a distributed database with multiple services, storage mechanisms, query engines and operational capabilities.

---

# 🧠 01. Database Fundamentals — Before We Go Deeper

Let's make sure the foundation is strong.

## 1.1 What is a database?

A database is an organized system for storing and retrieving information.

Think about a college:

- Student names.
- Roll numbers.
- Course registrations.
- Examination results.
- Attendance records.

A college needs a reliable way to store this information.

A database provides that system.

## 1.2 What is a record?

A record represents one individual piece of information.

For example:

```json
{
  "name": "Aman",
  "roll_number": 101,
  "branch": "CSE"
}
```

This JSON object represents one student record.

## 1.3 What is a document?

In Couchbase, a document is a data item stored under a unique key.

Example:

**Document key:**

```text
student::101
```

**Document value:**

```json
{
  "name": "Aman",
  "roll_number": 101,
  "branch": "CSE",
  "semester": 3
}
```

The key identifies the document. The JSON value contains its actual information.

Think of it like a library:

- Book accession number = document key.
- Actual book = document value.

The librarian can locate the book using its accession number without searching every book individually.

That's the basic idea behind key-value access.

## 1.4 What is JSON?

JSON stands for **JavaScript Object Notation**.

It is a lightweight data-interchange format used to represent structured information.

Example:

```json
{
  "name": "Aman",
  "age": 20,
  "is_student": true,
  "skills": ["C", "Python", "Java"],
  "address": {
    "city": "Varanasi",
    "country": "India"
  }
}
```

Let's understand its building blocks.

| JSON element | Example | Meaning |
|---|---|---|
| String | `"Aman"` | Text |
| Number | `20` | Numeric value |
| Boolean | `true` | True or false |
| Null | `null` | No assigned value |
| Array | `["C", "Python"]` | Ordered collection of values |
| Object | `{"city":"Varanasi"}` | Collection of key-value pairs |

### Nested JSON

Notice the `address` object inside the main object.

That is called a nested object.

```json
{
  "student": {
    "name": "Aman",
    "academic": {
      "semester": 3,
      "branch": "CSE"
    }
  }
}
```

Nested documents let us represent related information naturally.

For example, a product can contain:

- Product details.
- Specifications.
- Images.
- Ratings.
- Inventory information.

We don't necessarily need a separate table for every little thing.

**But remember:** Embedding everything into one document is not always the best design. Document boundaries should be chosen according to how the application reads and updates its data.

---

# 🆚 02. Relational Database vs NoSQL Database

Before studying Couchbase, let's compare two major database approaches.

## 2.1 Relational database

A relational database organizes data into tables.

Example:

### Students table

| ID | Name | Branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Sneha | IT |

### Courses table

| Course ID | Course Name |
|---|---|
| C01 | Data Structures |
| C02 | Operating Systems |

Each table contains rows and columns.

A row represents a record. A column represents a particular attribute.

Relational databases commonly use SQL to retrieve information.

Example:

```sql
SELECT *
FROM Students
WHERE Branch = 'CSE';
```

## 2.2 NoSQL database

NoSQL databases support data models beyond traditional relational tables.

Different NoSQL databases use different approaches:

| NoSQL type | How data is represented | Example |
|---|---|---|
| Document database | JSON-like documents | Couchbase |
| Key-value database | Keys and values | Redis |
| Wide-column database | Distributed column families | Cassandra |
| Graph database | Vertices and relationships | Neo4j |

Couchbase is primarily a document and key-value database.

## 2.3 Why do flexible documents matter?

Imagine that your shopping application has two product types.

A laptop:

```json
{
  "product_id": "P101",
  "name": "Laptop",
  "price": 65000,
  "ram": "16GB",
  "storage": "512GB SSD"
}
```

A T-shirt:

```json
{
  "product_id": "P102",
  "name": "T-shirt",
  "price": 799,
  "size": "L",
  "fabric": "Cotton"
}
```

Notice something?

Both products have a name and price, but their other attributes are different.

A document database can store both naturally.

A flexible schema means that documents in the same collection do not necessarily need identical fields.

However, flexible schema does not mean careless schema.

You should still establish application-level rules for:
- Required fields.
- Field types.
- Naming conventions.
- Validation.
- Versioning.

Otherwise, one document might store `price` as a number while another stores it as a string. Congratulations, you've created a future debugging festival. 😂

---

# 🏗️ 03. Couchbase Products and Deployment Models

Couchbase is an ecosystem, not just one executable.

Understanding its products is important because different products solve different problems.

## 3.1 Couchbase Server

**Couchbase Server** is the self-managed, distributed database platform.

You install and operate it on your own infrastructure.

It can run:
- On physical servers.
- On virtual machines.
- In containers.
- In Kubernetes environments.
- In supported cloud infrastructure.

You manage:
- Server installation.
- Cluster configuration.
- Database services.
- Memory allocation.
- Storage.
- Networking.
- Security.
- Backups.
- Upgrades.
- Monitoring.

Think of it as owning and operating your own restaurant. You control the kitchen, staff, equipment and daily operations.

## 3.2 Couchbase Capella

**Couchbase Capella** is Couchbase's managed database-as-a-service platform.

Instead of installing and maintaining every database component yourself, you provision a managed database environment through Capella.

It helps with:
- Cluster provisioning.
- Managed infrastructure.
- Database administration.
- Monitoring.
- Security configuration.
- Scaling.
- Operational management.

The exact responsibilities depend on the Capella service and deployment configuration.

Think of Capella as ordering a managed restaurant service instead of building the entire restaurant yourself.

### Couchbase Server vs Capella

| Feature | Couchbase Server | Couchbase Capella |
|---|---|---|
| Deployment | Self-managed | Managed cloud service |
| Infrastructure | Your responsibility | Managed service infrastructure |
| Installation | You install it | Provision through Capella |
| Configuration | Direct administrative control | Managed control plane and supported settings |
| Scaling | You plan and operate it | Managed scaling options |
| Maintenance | Your operational responsibility | More operational work is handled by the service |
| Customization | Depends on edition and deployment | Depends on Capella offering |

**Important distinction:** Capella is not another name for Couchbase Server. Capella provides managed Couchbase services, while Couchbase Server is the database software itself.

## 3.3 Couchbase Mobile

Couchbase Mobile is the ecosystem for applications that need local data storage and synchronization.

Its traditional core components are:

1. Couchbase Lite.
2. Sync Gateway.
3. Couchbase Server.

In managed deployments, Capella App Services can provide managed synchronization functionality.

We'll study this architecture in detail later.

---

# 🧱 04. Couchbase Architecture — The Big Picture

Now we reach one of the most important topics.

How does Couchbase actually work?

Imagine a database running on multiple computers.

Each computer is called a **node**.

Several nodes can work together as a **cluster**.

## 4.1 Node

A node is an individual machine or server instance participating in a Couchbase cluster.

Example:

```text
Node A
Node B
Node C
```

Each node can run selected Couchbase services.

A node has resources such as:
- CPU.
- RAM.
- Disk storage.
- Network interfaces.

CPU executes instructions. RAM stores data and working state in memory. Disk provides persistent storage.

## 4.2 Cluster

A cluster is a group of Couchbase nodes working together as one database system.

```text
             COUCHBASE CLUSTER
       ┌─────────┬─────────┬─────────┐
       │ Node A  │ Node B  │ Node C  │
       └─────────┴─────────┴─────────┘
              Shared cluster
               coordination
```

A cluster provides:
- Distributed data storage.
- Replication.
- Service distribution.
- High availability.
- Horizontal scaling.

**High availability** means designing a system to remain accessible despite certain failures.

For example, if one machine becomes unavailable, replicas and failover mechanisms can help the application continue operating.

## 4.3 Cluster Manager

The Cluster Manager coordinates cluster-wide activities.

Its responsibilities include:
- Managing cluster membership.
- Maintaining cluster configuration.
- Coordinating node changes.
- Helping manage failover.
- Coordinating rebalance operations.

Think of the Cluster Manager as the school coordinator.

Teachers work in separate classrooms, but the coordinator maintains the overall schedule and organization.

## 4.4 Cluster topology

Topology means the arrangement and relationships of components in a system.

In Couchbase, cluster topology describes:
- Which nodes belong to the cluster.
- Which services run on each node.
- How data partitions are distributed.
- Where replicas are located.

Understanding topology becomes especially important when troubleshooting performance or failures.

---

# 🧩 05. Couchbase Data Hierarchy

This is an essential concept.

Couchbase organizes data using:

```text
Bucket
  └── Scope
        └── Collection
              └── Documents
```

Let's understand every level.

## 5.1 Bucket

A bucket is a top-level logical container for data.

Think of a bucket as a large cupboard.

Inside it, you can organize different categories of documents.

Example:

```text
Bucket: companion_os
```

This bucket might contain information belonging to your Companion OS application.

Buckets also have important configuration properties, such as:
- Memory quota.
- Replication settings.
- Durability settings.
- Storage configuration.
- Expiration behavior.

A bucket is not simply a folder on your computer. It is a database-level container with operational configuration.

## 5.2 Scope

A scope groups related collections inside a bucket.

Think of it as a department inside a company.

Example:

```text
Bucket: companion_os

Scopes:
  users
  learning
  projects
```

Each scope organizes a particular application domain.

## 5.3 Collection

A collection is the container that actually holds documents.

Example:

```text
Bucket: companion_os

Scope: users
  Collection: profiles
  Collection: sessions
  Collection: preferences
```

The `profiles` collection might store user profiles.

The `sessions` collection might store login-session information.

The `preferences` collection might store application preferences.

Collections help you organize data and apply access controls.

## 5.4 Document

A document is an individual stored data item.

Example:

```text
Document key:
user::101
```

Document value:

```json
{
  "name": "Aman",
  "email": "aman@example.com",
  "branch": "CSE",
  "semester": 3
}
```

The document belongs to a particular collection.

## 5.5 Complete hierarchy example

```text
Bucket: companion_os
│
├── Scope: users
│   ├── Collection: profiles
│   │   ├── user::101
│   │   └── user::102
│   │
│   └── Collection: preferences
│       ├── pref::101
│       └── pref::102
│
├── Scope: learning
│   ├── Collection: courses
│   └── Collection: progress
│
└── Scope: projects
    ├── Collection: metadata
    └── Collection: tasks
```

Now you understand how Couchbase separates application data logically.

### Important default containers

Couchbase automatically provides a `_default` scope and `_default` collection for a newly created bucket.

Documents created without a more specific namespace are placed in the default collection.

Do not confuse these default containers with a requirement to put your entire application into one collection.

For production systems, meaningful scopes and collections usually provide better organization.

---

# 🔑 06. Key-Value Data Model

This is the foundation of Couchbase's fast data-access pattern.

## 6.1 What is a key-value pair?

A key-value pair consists of:

```text
Key → Value
```

Example:

```text
Key:
user::101

Value:
{
  "name": "Aman",
  "branch": "CSE"
}
```

The key uniquely identifies the document within its collection.

## 6.2 Why use keys?

Suppose you want a user's profile.

You already know the user's ID.

Instead of searching every document, you can retrieve the document directly using its key.

Conceptually:

```text
GET user::101
```

This is called a **key-value lookup**.

A key-value operation is particularly useful when:
- The document ID is known.
- You need to retrieve one specific document.
- You need to update one specific document.
- You need predictable, low-latency access.

## 6.3 Key design

Good document keys are important.

Examples:

```text
user::101
order::5001
product::P101
session::abc123
```

A common pattern is:

```text
entity-type::unique-id
```

Why?

Because meaningful keys help developers understand the purpose of a document.

Avoid putting sensitive information such as passwords, access tokens or personal secrets directly into document keys.

Also avoid unnecessarily long keys because they increase storage and operational overhead.

---

# ⚡ 07. Couchbase Services

Couchbase uses specialized services to perform different database operations.

This architecture is important because different workloads require different resources.

For example:

- Data retrieval needs efficient key-value operations.
- SQL++ queries need query processing and indexes.
- Full-text search needs search-specific indexing.
- Analytics needs resources for larger analytical workloads.

Couchbase supports Multi-Dimensional Scaling, allowing services to be distributed across different nodes.

Let's study each service.

## 7.1 Data Service

The Data Service stores, retrieves and updates data items.

It supports:
- Document operations.
- Key-value operations.
- In-memory caching.
- Persistent storage.
- Replication-related data handling.

Example:

```text
GET user::101
```

The Data Service handles this operation.

It is the fundamental storage and access service.

## 7.2 Query Service

The Query Service executes SQL++ queries.

Example:

```sql
SELECT name, branch
FROM `companion_os`.`users`.`profiles`
WHERE branch = "CSE";
```

It:
1. Receives the query.
2. Parses the query.
3. Validates its structure.
4. Creates an execution plan.
5. Uses available indexes and data services.
6. Returns the result.

A query execution plan describes how the database intends to execute a query.

## 7.3 Index Service

The Index Service creates and maintains indexes.

An index is an additional data structure that helps the database find documents efficiently.

Imagine a textbook with 1,000 pages.

Without an index, you might need to inspect every page to find a topic.

With an index, you can jump directly to the relevant page.

Database indexes solve a similar problem.

## 7.4 Search Service

The Search Service supports specialized search operations.

Examples:
- Full-text search.
- Language-aware text search.
- Geospatial search.
- Numeric range search.
- Date and time search.
- Vector search capabilities in supported configurations.

Suppose your application searches for:

```text
wireless headphones
```

A full-text search engine can help find relevant documents based on their searchable text fields.

Unlike a simple equality filter, full-text search can use analyzers, tokenization and relevance scoring.

We'll explain those concepts shortly.

## 7.5 Analytics Service

The Analytics Service is designed for large analytical workloads.

Example questions:

- What were the most popular products last month?
- Which regions generated the highest sales?
- How does user activity differ by age group?
- Which categories have declining demand?

These workloads can involve:
- Large scans.
- Aggregations.
- Joins.
- Grouping.
- Analytical queries.

Operational queries and analytical queries are not the same.

An operational query might retrieve one customer's order.

An analytical query might calculate the total number of orders across millions of records.

Keeping these workloads separated can protect application performance.

## 7.6 Eventing Service

The Eventing Service allows JavaScript functions to execute in response to database changes or scheduled timers.

Imagine:

A user places an order.

The order document is created.

An Eventing Function detects that change and performs additional processing.

Possible actions:
- Update a summary document.
- Generate an activity record.
- Enrich a document.
- Trigger an external integration.
- Apply a business rule.

Eventing is useful for event-driven processing.

An event is something that happened in a system.

A document mutation is a change to a document, such as insertion, update, deletion or expiration.

## 7.7 Backup Service

The Backup Service supports database backup operations.

Backups help recover data after:
- Accidental deletion.
- Corruption.
- Operational mistakes.
- Infrastructure failures.

A backup is not the same thing as replication.

Replication helps maintain availability by keeping additional copies.

A backup provides a recovery point that can be restored later.

You need both strategies for a reliable production system.

## 7.8 Multi-Dimensional Scaling (MDS)

This is a major Couchbase architectural concept.

MDS means distributing different services across different nodes according to their workloads.

Example:

```text
Node 1 + Node 2
    Data Service

Node 3
    Index Service

Node 4
    Query Service

Node 5
    Search Service
```

Why do this?

Suppose the Search Service consumes a lot of CPU because users are searching millions of documents.

If Search shares a machine with critical Data workloads, the search workload might compete for resources.

MDS lets you allocate separate machines to different responsibilities.

### When is MDS useful?

- Large production deployments.
- Heavy search workloads.
- Analytical processing.
- Independent service scaling.
- Workload isolation.

**Engineering lesson:** Don't scale the entire database blindly. Identify the service that is under pressure and scale the appropriate component.

---

# 🧠 08. Distributed Data Architecture

Now let's understand how Couchbase distributes data across nodes.

This is where database engineering becomes interesting. 😎

## 8.1 What is partitioning?

Partitioning means dividing a larger dataset into smaller parts.

Suppose you have 10 million documents.

Keeping all of them on one machine may create storage and performance limitations.

Instead, the database distributes data across multiple nodes.

This allows the cluster to share the workload.

## 8.2 What is sharding?

Sharding is a technique in which a dataset is split into multiple partitions distributed across machines.

Each shard contains a portion of the overall data.

Example:

```text
Total documents: 1,000,000

Node A → Documents in partition group A
Node B → Documents in partition group B
Node C → Documents in partition group C
```

The application can access the cluster without manually deciding which machine holds each document.

## 8.3 What are vBuckets?

Couchbase uses **virtual buckets**, commonly called vBuckets, to partition bucket data.

A bucket is divided into 1,024 vBuckets.

These vBuckets are distributed across the available Data Service nodes.

A document's key is used to determine its vBucket.

Conceptually:

```text
Document key
     ↓
Hashing
     ↓
vBucket identification
     ↓
Locate active vBucket
     ↓
Read or write document
```

### What is hashing?

Hashing is the process of converting input data into a numerical or fixed-size representation using a hash function.

Couchbase uses key-based hashing as part of determining document partition placement.

The key idea is that the same document key consistently maps to the same logical partition under a given cluster configuration.

### Why virtual buckets?

Virtual buckets separate logical partitioning from physical machine placement.

Imagine dividing a city into many neighborhoods.

You can move neighborhoods between administrative zones without changing every resident's identity.

Similarly, vBuckets help Couchbase redistribute data when nodes are added or removed.

## 8.4 Active and replica vBuckets

An active vBucket is the primary partition responsible for handling normal operations for its documents.

A replica vBucket is another copy maintained for availability.

Example:

```text
Node A
  Active vBucket: 0

Node B
  Replica vBucket: 0
```

If Node A fails, a suitable replica can be promoted through failover procedures.

This helps the cluster continue serving data.

**Important:** A replica is not a backup. If an application accidentally deletes a document and that deletion is replicated, the replica will also reflect the deletion.

## 8.5 Database Change Protocol (DCP)

DCP stands for **Database Change Protocol**.

It is Couchbase's internal protocol for streaming data changes.

DCP is used for operations such as:
- Replicating data between nodes.
- Streaming changes between clusters.
- Supporting data movement.
- Feeding other services that consume database changes.

Think of DCP as a delivery system that communicates changes between database components.

When a document changes, relevant consumers can receive the change stream.

## 8.6 Rebalance

Rebalance redistributes data and service workloads when the cluster topology changes.

Suppose your cluster has three nodes:

```text
Node A
Node B
Node C
```

You add Node D.

The database needs to redistribute its data and workload across the available nodes.

That operation is called rebalance.

### Rebalance process

Conceptually:

1. A new node joins the cluster.
2. Cluster configuration is updated.
3. The cluster calculates the new data distribution.
4. vBuckets are moved or copied.
5. Replica placement is adjusted.
6. Service workloads are redistributed.
7. The cluster reaches its new balanced configuration.

### Why is rebalance important?

Without redistribution, the newly added node might remain underutilized while the original nodes continue doing most of the work.

Rebalance helps use the available infrastructure more evenly.

**Production warning:** Rebalance consumes network, disk and CPU resources. Plan major topology changes carefully, particularly when the cluster is already under heavy load.

---

# 💾 09. Memory, Storage and Persistence

Couchbase is known for its integrated memory and storage architecture.

Let's understand what that means.

## 9.1 RAM

RAM stands for Random Access Memory.

It is fast, temporary working memory used by a computer.

When an application accesses frequently requested data, keeping useful data in memory can reduce access latency.

Latency means the time taken to complete an operation.

## 9.2 Disk storage

Disk storage provides persistent storage.

Persistent means the data is intended to remain stored even when the process or machine restarts, subject to the storage system's durability guarantees.

Couchbase manages memory and disk storage as part of its data architecture.

## 9.3 Memory caching

A cache stores data so that future requests can access it more quickly.

Imagine you frequently open the same textbook.

Instead of retrieving it from a distant library every time, you keep it on your desk.

That is caching.

Couchbase's Data Service uses memory to provide fast access to data.

## 9.4 Ejection

Ejection means removing an item from the in-memory cache while retaining its persistent copy on disk.

Suppose a bucket's memory quota is reached.

Couchbase can eject less recently used data from memory to make room for other items.

If the application requests that data later, it can be loaded from disk.

**Important:** Ejection is not the same as deleting a document.

- Ejection: Remove from memory, retain on disk.
- Deletion: Remove the document from the database.

## 9.5 Storage engines

Couchbase supports storage-engine options with different performance and resource characteristics.

For example, the Magma storage engine is designed for storage-efficient workloads and is useful for larger datasets.

Storage-engine selection affects:
- Memory usage.
- Disk behavior.
- Write performance.
- Storage efficiency.
- Operational characteristics.

Don't choose a storage engine based only on its name. Evaluate the workload and the supported configuration for your deployment.

---

# 🔍 10. SQL++ — Querying Couchbase Documents

Now for one of Couchbase's most important features.

**SQL++ is Couchbase's SQL-family query language designed for JSON data.**

It was previously known as N1QL.

If you've learned SQL, you'll recognize many of its concepts.

However, SQL++ supports JSON documents, nested objects, arrays and flexible document structures.

Let's learn it from zero.

## 10.1 What is a query?

A query is a request asking a database to retrieve or manipulate information.

Example:

```sql
SELECT *
FROM `companion_os`.`users`.`profiles`;
```

This asks Couchbase to retrieve documents from a particular collection.

## 10.2 Keyspace

A keyspace is the namespace used to identify a data source in SQL++.

In Couchbase, the fully qualified form is:

```text
bucket.scope.collection
```

Example:

```text
companion_os.users.profiles
```

Backticks are used to quote identifiers when required:

```sql
SELECT *
FROM `companion_os`.`users`.`profiles`;
```

## 10.3 SELECT

`SELECT` retrieves information.

```sql
SELECT name, branch
FROM `companion_os`.`users`.`profiles`;
```

Instead of returning every field, this query returns only the selected fields.

## 10.4 WHERE

`WHERE` filters documents according to a condition.

```sql
SELECT *
FROM `companion_os`.`users`.`profiles`
WHERE branch = "CSE";
```

Only documents satisfying the condition are returned.

## 10.5 LIMIT

`LIMIT` restricts the number of returned results.

```sql
SELECT *
FROM `companion_os`.`users`.`profiles`
LIMIT 5;
```

This returns at most five results.

## 10.6 ORDER BY

`ORDER BY` sorts results.

```sql
SELECT name, semester
FROM `companion_os`.`users`.`profiles`
ORDER BY semester DESC;
```

`DESC` means descending order.

`ASC` means ascending order.

## 10.7 INSERT

`INSERT` creates a document with a specified key.

```sql
INSERT INTO `companion_os`.`users`.`profiles`
(KEY, VALUE)
VALUES (
  "user::101",
  {
    "name": "Aman",
    "branch": "CSE",
    "semester": 3
  }
);
```

If the key already exists, an insertion conflict occurs.

## 10.8 UPSERT

`UPSERT` inserts a document if the key does not exist or replaces the existing document if the key already exists.

```sql
UPSERT INTO `companion_os`.`users`.`profiles`
(KEY, VALUE)
VALUES (
  "user::101",
  {
    "name": "Aman",
    "branch": "CSE",
    "semester": 4
  }
);
```

Be careful.

UPSERT can replace the complete document value. If you need to change only one field, use an appropriate update operation.

## 10.9 UPDATE

`UPDATE` modifies existing documents.

```sql
UPDATE `companion_os`.`users`.`profiles`
SET semester = 4
WHERE name = "Aman";
```

This changes the semester field for matching documents.

## 10.10 DELETE

`DELETE` removes matching documents.

```sql
DELETE FROM `companion_os`.`users`.`profiles`
WHERE name = "Aman";
```

Be extremely careful with DELETE queries.

A missing or incorrect condition can remove far more documents than intended.

## 10.11 GROUP BY

`GROUP BY` groups records that share a particular value.

Example:

```sql
SELECT branch, COUNT(*) AS total_students
FROM `companion_os`.`users`.`profiles`
GROUP BY branch;
```

Possible result:

```json
[
  {
    "branch": "CSE",
    "total_students": 120
  },
  {
    "branch": "ECE",
    "total_students": 80
  }
]
```

`COUNT(*)` counts the matching documents in each group.

## 10.12 Aggregate functions

Aggregate functions calculate values from multiple records.

Common examples:

| Function | Purpose |
|---|---|
| COUNT | Count records |
| SUM | Add numeric values |
| AVG | Calculate average |
| MIN | Find minimum |
| MAX | Find maximum |

Example:

```sql
SELECT AVG(price) AS average_price
FROM `store`.`inventory`.`products`;
```

## 10.13 Working with nested objects

Suppose a document looks like this:

```json
{
  "name": "Aman",
  "address": {
    "city": "Varanasi",
    "country": "India"
  }
}
```

You can access nested fields using dot notation.

```sql
SELECT name, address.city
FROM `companion_os`.`users`.`profiles`;
```

This is useful when documents contain nested JSON structures.

## 10.14 Working with arrays

Suppose:

```json
{
  "name": "Aman",
  "skills": ["C", "Python", "Java"]
}
```

SQL++ supports array operations.

Example:

```sql
SELECT name, skills
FROM `companion_os`.`users`.`profiles`
WHERE "Python" IN skills;
```

This searches for documents whose `skills` array contains Python.

## 10.15 UNNEST

`UNNEST` expands array elements into separate query rows.

Imagine:

```json
{
  "name": "Aman",
  "skills": ["C", "Python", "Java"]
}
```

Using UNNEST conceptually transforms the array into:

| Name | Skill |
|---|---|
| Aman | C |
| Aman | Python |
| Aman | Java |

Example:

```sql
SELECT p.name, skill
FROM `companion_os`.`users`.`profiles` AS p
UNNEST p.skills AS skill;
```

This is particularly useful when you need to query individual array elements.

## 10.16 JOIN

A JOIN combines information from different data sources.

Suppose you have:

**Users**

```json
{
  "user_id": 101,
  "name": "Aman"
}
```

**Orders**

```json
{
  "order_id": 501,
  "user_id": 101,
  "total": 1500
}
```

You can combine them:

```sql
SELECT
  u.name,
  o.order_id,
  o.total
FROM `store`.`users`.`profiles` AS u
JOIN `store`.`orders`.`records` AS o
ON u.user_id = o.user_id;
```

This returns matching user and order information.

Document databases do not eliminate relationships or joins. They simply offer different data-modeling choices.

## 10.17 LET

`LET` defines an expression or calculated value that can be reused within a query.

```sql
SELECT
  name,
  LET full_name = name
  IN full_name
FROM `companion_os`.`users`.`profiles`;
```

In practical queries, LET can make complex expressions easier to understand.

## 10.18 CASE

`CASE` provides conditional logic.

```sql
SELECT
  name,
  CASE
    WHEN semester <= 2 THEN "Beginner"
    WHEN semester <= 4 THEN "Intermediate"
    ELSE "Advanced"
  END AS level
FROM `companion_os`.`users`.`profiles`;
```

This assigns a label based on the semester.

## 10.19 Query parameters

Never build SQL++ statements by blindly concatenating untrusted user input.

Instead, use parameterized queries.

Conceptual query:

```sql
SELECT *
FROM `companion_os`.`users`.`profiles`
WHERE branch = $branch;
```

Parameter:

```json
{
  "branch": "CSE"
}
```

Benefits:
- Safer input handling.
- Reduced injection risk.
- Cleaner application code.
- Better query-plan reuse opportunities.

## 10.20 Prepared statements

A prepared statement allows a frequently used query plan to be reused.

A query generally needs parsing, optimization and planning.

When a query is executed repeatedly, reusing a prepared plan can reduce repeated planning overhead.

This is useful for frequently executed application queries.

---

# 🗂️ 11. Indexing — Why Queries Need Indexes

This is one of the most important performance topics.

Let's imagine a collection containing 10 million product documents.

You execute:

```sql
SELECT *
FROM `store`.`inventory`.`products`
WHERE category = "Laptop";
```

How does the database find matching documents?

One possibility is to inspect every document.

That is called a sequential scan.

A sequential scan can be expensive for large datasets.

An index helps avoid unnecessary document inspection.

## 11.1 What is an index?

An index is an additional data structure that organizes information about selected document fields.

Think of a book's index.

You want to find the word "database."

Without an index, you inspect every page.

With an index, you find the page reference directly.

## 11.2 Primary index

A primary index is based on document keys.

Example:

```sql
CREATE PRIMARY INDEX
ON `store`.`inventory`.`products`;
```

It can support queries that do not have suitable secondary indexes.

However, a primary index is not automatically the best choice for production query performance.

## 11.3 Secondary index

A secondary index is built on one or more document fields.

Example:

```sql
CREATE INDEX idx_category
ON `store`.`inventory`.`products`(category);
```

Now queries filtering by category can use that index.

## 11.4 Composite index

A composite index contains multiple fields.

Example:

```sql
CREATE INDEX idx_category_price
ON `store`.`inventory`.`products`(category, price);
```

This can support queries involving the indexed fields.

Field order matters.

Index design should consider:
- Filter conditions.
- Sort conditions.
- Query patterns.
- Selectivity.
- Write workload.
- Storage overhead.

**Selectivity** describes how effectively an indexed field narrows down the number of matching records.

For example:

- A field with only two possible values may be less selective.
- A field with thousands of distinct values may be more selective.

The actual usefulness depends on the data distribution and query.

## 11.5 Array indexes

Documents can contain arrays.

Example:

```json
{
  "name": "Aman",
  "skills": ["C", "Python", "Java"]
}
```

An array index can support queries involving array elements.

Example:

```sql
CREATE INDEX idx_skills
ON `companion_os`.`users`.`profiles`
(DISTINCT ARRAY skill FOR skill IN skills END);
```

Array indexes are useful when the application frequently filters documents based on array contents.

## 11.6 Index maintenance

Indexes are not free.

When documents change, relevant indexes must also be updated.

Indexes consume:
- Disk space.
- Memory and other system resources.
- CPU.
- Maintenance work.

Creating an index for every field is not a good strategy.

Build indexes according to actual query requirements.

## 11.7 EXPLAIN

`EXPLAIN` helps inspect the execution plan for a query.

Example:

```sql
EXPLAIN
SELECT *
FROM `store`.`inventory`.`products`
WHERE category = "Laptop";
```

It helps you understand:
- Which index may be used.
- Whether a sequential scan occurs.
- How the query is planned.
- Which operations are involved.

### Practical debugging

If a query is unexpectedly slow:

1. Inspect the query.
2. Check its execution plan.
3. Verify whether a suitable index exists.
4. Examine the indexed fields and query predicates.
5. Review the amount of data scanned.
6. Measure performance after making changes.

Do not assume that a query is slow simply because Couchbase is slow.

The query might be asking the database to perform unnecessary work.

---

# 🔎 12. Full-Text Search

SQL++ filtering and full-text search solve related but different problems.

Consider a product description:

```text
Powerful wireless headphones with active noise cancellation.
```

A normal equality condition searches for an exact value.

But a search engine can understand searchable terms and find relevant documents.

## 12.1 What is tokenization?

Tokenization breaks text into smaller units called tokens.

Example:

```text
"Wireless headphones are comfortable"
```

Might become:

```text
["wireless", "headphones", "are", "comfortable"]
```

These tokens can be processed and indexed.

## 12.2 What is stemming?

Stemming attempts to reduce related word forms to a common root.

Example:

```text
running
runs
runner
```

A stemming process may map some of these forms toward a common root.

This helps search systems find related word forms.

## 12.3 What is an analyzer?

An analyzer defines how text is processed before indexing and searching.

It may include:
- Tokenization.
- Lowercasing.
- Stop-word removal.
- Stemming.
- Character filtering.

A stop word is a commonly occurring word, such as "the" or "is", that may be ignored in some search configurations.

## 12.4 Relevance scoring

A search engine may assign scores to matching documents.

A document containing more relevant matches may receive a higher score.

The exact score depends on the search configuration and algorithm.

This helps order results by relevance rather than simply alphabetical order.

## 12.5 Geospatial search

Geospatial search works with location-related information.

Example:

```json
{
  "name": "Coffee Shop",
  "location": {
    "lat": 25.3176,
    "lon": 82.9739
  }
}
```

A location-based application might search for nearby shops.

Geospatial indexes can support spatial queries, such as finding points inside an area or near a particular location.

## 12.6 Vector search

Vector search is particularly relevant to modern AI applications.

A vector is an ordered list of numbers representing information in numerical form.

Example:

```text
[0.12, -0.31, 0.77, 0.04]
```

An embedding model converts content such as text or images into vectors.

Similar content can have vectors that are close according to a chosen distance or similarity measure.

For example:

```text
"How do I learn Python?"
"Best way to start programming in Python"
```

These sentences use different words but may express similar meaning.

An embedding model can represent them as semantically similar vectors.

Couchbase Search supports vector-search capabilities in supported deployments and configurations.

### Vector search vs keyword search

| Keyword search | Vector search |
|---|---|
| Looks for matching terms | Looks for numerical similarity |
| Often focuses on exact or analyzed text | Can identify semantic similarity |
| Useful for names and specific terms | Useful for meaning-based retrieval |
| Uses text-search indexes | Uses vector indexes and similarity operations |

### Hybrid search

Hybrid search combines multiple retrieval approaches.

For example:
- Keyword matching.
- Vector similarity.
- Metadata filters.
- Numeric constraints.

A hybrid system can retrieve documents that are both semantically relevant and satisfy specific conditions.

### Why this matters for AI applications

Imagine Companion OS contains thousands of learning notes.

A student asks:

> Explain how a computer remembers information temporarily.

A keyword system might struggle if the note uses the term "RAM."

A semantic search system may identify the relevant note because the concepts are related.

Couchbase can be used as part of a retrieval system that combines document storage, vector search and application-level generation.

Remember: vector search retrieves relevant content. A language model generates the final explanation. They are different responsibilities.

---

# 🔄 13. CRUD Operations

CRUD stands for:

| Letter | Operation | Meaning |
|---|---|---|
| C | Create | Add data |
| R | Read | Retrieve data |
| U | Update | Modify data |
| D | Delete | Remove data |

Let's understand each operation using an example.

## 13.1 Create

```json
{
  "name": "Aman",
  "branch": "CSE"
}
```

Store this document under:

```text
user::101
```

## 13.2 Read

Retrieve:

```text
user::101
```

The database returns the corresponding document.

## 13.3 Update

Change the branch or semester information.

For a targeted field update, use an appropriate mutation operation rather than unnecessarily replacing the entire document.

## 13.4 Delete

Remove the document associated with the key.

This is a destructive operation.

Always verify that you are deleting the intended document.

## 13.5 Sub-document operations

Couchbase supports operations on parts of a document.

Imagine this document:

```json
{
  "name": "Aman",
  "profile": {
    "city": "Varanasi",
    "country": "India"
  },
  "skills": ["C", "Python"]
}
```

Suppose you only want to update the city.

A complete document replacement would send the entire JSON object again.

A sub-document mutation can target the specific path.

Conceptually:

```text
profile.city = "Lucknow"
```

Benefits:
- Less data transferred.
- More targeted modifications.
- Reduced unnecessary document replacement.

## 13.6 Atomic counters

An atomic counter safely increments or decrements a numeric value through an atomic operation.

Example use cases:
- Page views.
- Download counts.
- Inventory counters.
- Activity counts.

Atomic means the operation is performed as one indivisible action from the perspective of competing operations.

Two simultaneous increments should not simply overwrite one another.

---

# 🔐 14. CAS — Compare and Swap

CAS stands for **Compare And Swap**.

It is an important concurrency-control mechanism in Couchbase.

First, understand concurrency.

Concurrency means multiple operations happen during overlapping periods.

Imagine two users updating the same product.

Initial stock:

```text
10
```

User A reads 10.

User B reads 10.

User A updates stock to 9.

User B also updates stock to 9.

The expected result after two purchases should be 8, but the final result is 9.

One update has been lost.

This is called a lost update.

## 14.1 How CAS helps

CAS associates a version-like token with a document.

An application reads the document and its CAS value.

When updating, it supplies the expected CAS value.

The database checks whether the document still has that value.

- If yes, the update can proceed.
- If not, the document has changed and the operation can fail.

The application can then read the latest document and retry safely.

### Example

```text
Initial document CAS: 100

User A reads CAS 100.
User B reads CAS 100.

User A updates successfully.
New CAS: 101.

User B attempts update using CAS 100.
Database rejects stale update.
```

This prevents an old read from silently overwriting a newer update when CAS is used correctly.

## 14.2 Optimistic concurrency control

CAS is commonly used for optimistic concurrency control.

The system assumes conflicts are relatively uncommon.

It does not lock the document for the entire time the application is working with it.

Instead, it checks for changes when the update occurs.

This is useful in applications where many users may modify the same data.

---

# 🔒 15. Transactions and ACID

A transaction groups multiple database operations into a logical unit of work.

Suppose a banking application transfers ₹1,000 from Account A to Account B.

Two operations are required:

1. Subtract ₹1,000 from Account A.
2. Add ₹1,000 to Account B.

What if the first operation succeeds but the second fails?

The accounts become inconsistent.

Transactions help handle such multi-step operations safely.

## 15.1 ACID properties

ACID represents four important transaction properties.

### A — Atomicity

All operations in the transaction succeed together or the transaction is rolled back.

Rollback means undoing the uncommitted changes.

### C — Consistency

A transaction should move the database from one valid application state to another.

For example, a transfer should not create money or silently lose money.

Couchbase does not automatically enforce every business rule. Your application must define and validate its own invariants.

An invariant is a condition that must remain true.

### I — Isolation

Concurrent transactions should not observe uncommitted intermediate changes as if they were final.

Couchbase transactions provide documented isolation guarantees, including Read Committed behavior and stronger properties for transactional reads.

### D — Durability

After a transaction commits successfully, its committed changes should survive failures according to the configured durability requirements.

## 15.2 Transaction example

Conceptually:

```text
BEGIN TRANSACTION

Subtract 1000 from Account A.

Add 1000 to Account B.

COMMIT
```

If an operation fails:

```text
ROLLBACK
```

The transaction should not leave a partially completed transfer.

## 15.3 Durability levels

Couchbase supports configurable durability requirements.

Examples include:

- `majority`
- `majorityAndPersistActive`
- `persistToMajority`

The names describe different requirements for replication and persistence before a successful write is acknowledged.

Stronger durability generally requires more work and can increase latency.

Choose the durability level based on the importance of the data and the application's failure-tolerance requirements.

## 15.4 Transactions are not free

Transactions add coordination and validation work.

Use them when multiple related changes must succeed or fail together.

For a simple update to one document, a normal atomic document operation may be sufficient.

---

# 🌊 16. Consistency Models

Consistency describes what data a read operation is allowed to observe.

Imagine:

1. You update a user's profile.
2. Immediately afterward, you query the profile.

Will the query return the latest update?

The answer depends on the access path and consistency settings.

## 16.1 Immediate consistency

An immediate read sees writes that completed before the read began, according to the relevant consistency guarantees.

Couchbase key-value access to the active document is immediately consistent.

## 16.2 Eventual consistency

Eventual consistency means different derived copies or indexes may temporarily lag behind the latest write but can catch up later.

For example, after a document changes:
- A search index may need time to update.
- A secondary index may need time to catch up.
- A replica may receive the change asynchronously.
- An XDCR destination may receive it later.

This is why a document can be successfully written while a search query does not immediately find it.

## 16.3 Read-your-own-writes

Read-your-own-writes means that after an application writes data, it can subsequently read the updated data through a suitable consistency mechanism.

This is especially important in user-facing applications.

Imagine updating your profile picture.

You don't want the application to keep showing the old picture simply because a search index has not caught up.

Use the appropriate access path and consistency settings for the requirement.

---

# 🌍 17. Replication and XDCR

Replication means maintaining additional copies of data.

It is essential for distributed systems.

## 17.1 Why replication?

Suppose you have one database node.

If that node fails, the application might lose access to the data.

Replication maintains additional copies on other nodes.

This helps support availability and failover.

## 17.2 Cross Data Center Replication (XDCR)

XDCR stands for **Cross Data Center Replication**.

It replicates data between Couchbase clusters.

Example:

```text
          REGION A
       Couchbase Cluster
              |
              | XDCR
              |
          REGION B
       Couchbase Cluster
```

Why is this useful?

- Disaster recovery.
- Geographic distribution.
- Regional application access.
- Business continuity.
- Maintaining remote copies of data.

## 17.3 Active-passive architecture

In an active-passive architecture:

- The primary cluster serves normal application traffic.
- The secondary cluster maintains replicated data.
- The secondary can be used during an appropriate recovery procedure.

This is useful when you want a standby environment.

## 17.4 Active-active architecture

In active-active architecture, multiple clusters can serve application traffic.

Each region can accept writes.

However, this introduces conflict-management challenges.

### What is a replication conflict?

Suppose two clusters independently modify the same document.

Cluster A:

```json
{
  "name": "Aman",
  "city": "Varanasi"
}
```

Cluster B:

```json
{
  "name": "Aman",
  "city": "Lucknow"
}
```

Both changes may need to be reconciled.

The system needs a conflict-resolution strategy.

**Important:** Active-active replication does not automatically make every business operation safe. Applications must carefully design conflict handling, ownership and transactional behavior.

---

# 🛡️ 18. High Availability and Failover

High availability is the ability of a system to remain operational despite certain failures.

Let's understand the terms.

## 18.1 Failover

Failover means switching operations from a failed or unavailable component to another available component.

Suppose:

```text
Node A → Active data
Node B → Replica data
```

If Node A fails, the cluster may promote the replica on Node B.

## 18.2 Automatic failover

Automatic failover allows the cluster to respond to certain node failures without requiring an administrator to manually initiate every action.

It must be configured carefully.

Aggressive failover settings can create problems during temporary network interruptions.

## 18.3 Replica count

A bucket can maintain replica copies of its data.

More replicas can improve failure tolerance but also consume:
- Memory.
- Disk space.
- Network bandwidth.
- Replication resources.

Replica count should reflect the desired availability and infrastructure design.

## 18.4 Server groups

Server groups allow nodes to be organized according to infrastructure locations or failure domains.

A failure domain is a group of resources that may fail together.

For example:
- Different racks.
- Different availability zones.
- Different physical locations.

Distributing replicas across separate failure domains can reduce the risk of losing both active and replica copies during a localized infrastructure failure.

---

# 🔐 19. Security

A database may contain sensitive application information.

Security is not an optional decoration. It is part of the architecture.

## 19.1 Authentication

Authentication answers:

> Who are you?

Examples:
- Username and password.
- Supported certificate-based authentication.
- Other supported identity mechanisms.

## 19.2 Authorization

Authorization answers:

> What are you allowed to do?

A user may be authenticated but still lack permission to delete documents.

For example:

```text
Developer:
  Read documents
  Write documents

Analyst:
  Read selected data
  Run permitted queries

Administrator:
  Manage cluster configuration
```

## 19.3 RBAC

RBAC stands for **Role-Based Access Control**.

Permissions are assigned through roles.

Instead of giving every user unrestricted access, administrators assign roles according to responsibilities.

Benefits:
- Least-privilege access.
- Easier administration.
- Reduced accidental damage.
- Better security boundaries.

## 19.4 Least privilege

Least privilege means granting only the permissions required to perform a task.

A reporting application that only reads data should not receive permission to delete the entire collection.

## 19.5 TLS

TLS stands for Transport Layer Security.

It protects network communication using encryption.

Without encryption, network traffic may expose sensitive information to an attacker who can observe it.

TLS helps protect data while it travels between systems.

## 19.6 Encryption at rest

Encryption at rest protects stored information.

Depending on the deployment, encryption may involve:
- Cloud-provider storage encryption.
- Database-supported encryption features.
- Encryption-key management.
- Encrypted backup storage.

## 19.7 Network security

A production deployment should restrict database access to trusted networks and application services.

Examples:
- Private networking.
- Firewall rules.
- Network segmentation.
- Restricted database ports.
- Secure administrative access.

Do not expose database administration interfaces directly to the public internet without a properly designed security boundary.

## 19.8 Secrets management

Passwords, certificates and application credentials should not be hard-coded into source code.

Use an appropriate secrets-management system.

Never commit real production credentials to GitHub.

---

# 💽 20. Backup and Recovery

Let's say an engineer accidentally deletes an important collection.

A replica will not necessarily save the situation because the deletion may also be replicated.

This is why backups matter.

## 20.1 What is a backup?

A backup is a recoverable copy of data captured at a particular point or over a defined backup process.

It can be used to restore information after data loss.

## 20.2 Full backup

A full backup captures the selected data according to the backup configuration.

It provides a comprehensive recovery baseline.

## 20.3 Incremental backup

An incremental backup captures changes since an earlier backup point.

It can reduce the amount of data that needs to be copied each time.

## 20.4 Backup retention

Retention defines how long backups are kept.

For example:

```text
Daily backups:
Keep 7 days

Weekly backups:
Keep 4 weeks

Monthly backups:
Keep 12 months
```

The exact policy depends on business and regulatory requirements.

## 20.5 RPO and RTO

These are important disaster-recovery concepts.

**RPO — Recovery Point Objective**

The maximum acceptable amount of data loss measured in time.

Example:

If RPO is 15 minutes, the recovery strategy should aim to limit data loss to approximately the last 15 minutes.

**RTO — Recovery Time Objective**

The target maximum time required to restore the service.

Example:

If RTO is 2 hours, the recovery plan should aim to restore service within two hours.

## 20.6 Backup testing

A backup that has never been restored is an assumption, not a proven recovery strategy.

Test:
- Backup creation.
- Backup integrity.
- Restoration.
- Application compatibility.
- Recovery time.
- Access permissions.

A reliable production system tests restoration before an actual disaster happens.

---

# 📱 21. Couchbase Mobile — Offline-First Applications

This is one of Couchbase's distinctive areas.

Imagine a mobile application used by field workers.

They may work in locations where:
- Internet access is unavailable.
- Network connectivity is unstable.
- Data connections are slow.
- The device frequently disconnects.

A traditional cloud-only application may become unusable.

Couchbase Mobile addresses this problem through local data storage and synchronization.

## 21.1 What is an offline-first application?

An offline-first application is designed to remain useful even when the internet is unavailable.

Instead of requiring every operation to contact a remote server, the application can read and write local data.

When connectivity returns, changes can synchronize with the remote system.

Example:

A field worker records inspection details without internet.

The application saves the information locally.

Later, when the device reconnects, it synchronizes those changes.

## 21.2 Couchbase Lite

Couchbase Lite is an embedded document database that runs directly inside an application or on a supported device.

It provides:
- Local document storage.
- CRUD operations.
- Query capabilities.
- Full-text search capabilities.
- Local indexing.
- Synchronization support.

Embedded means the database runs as part of the application environment rather than requiring a separate remote database server for every local operation.

Example:

```text
Android application
       |
       v
Couchbase Lite
       |
       v
Local device storage
```

The application can access local data without making a network request for every read.

## 21.3 Sync Gateway

Sync Gateway is a synchronization server used in Couchbase Mobile deployments.

It helps synchronize data between Couchbase Lite devices and Couchbase Server.

It also supports:
- Authentication-related integration.
- Access control.
- Data routing.
- Synchronization rules.
- REST-based communication.

## 21.4 Capella App Services

Capella App Services provides a managed synchronization option in the Couchbase Capella ecosystem.

It performs the synchronization role associated with managed mobile deployments.

It is related to Sync Gateway, but do not assume every feature is identical across the self-managed and managed offerings.

## 21.5 Couchbase Mobile architecture

A self-managed deployment may look like this:

```text
       MOBILE APPLICATION
               |
               v
         Couchbase Lite
               |
               | Synchronization
               v
          Sync Gateway
               |
               v
        Couchbase Server
```

In a managed Capella deployment:

```text
       MOBILE APPLICATION
               |
               v
         Couchbase Lite
               |
               | Synchronization
               v
        Capella App Services
               |
               v
       Capella Operational
            Cluster
```

## 21.6 Bidirectional synchronization

Bidirectional synchronization means changes can flow in both directions.

Example:

Device A creates a document.

It synchronizes to the server.

Device B receives the synchronized document.

Device B modifies the document.

The update can synchronize back through the synchronization system.

## 21.7 Conflict resolution

Suppose two devices edit the same document while offline.

Device A:

```json
{
  "task": "Complete assignment",
  "status": "completed"
}
```

Device B:

```json
{
  "task": "Complete assignment",
  "status": "in_progress"
}
```

When both reconnect, the synchronization system must deal with the conflict.

Applications need an appropriate conflict-resolution policy.

Possible approaches include:
- Last-write-wins strategies where appropriate.
- Custom conflict resolution.
- Field-level merging.
- Application-level ownership rules.

Do not blindly use last-write-wins for every business operation. Important changes may be lost.

## 21.8 Couchbase Edge Server

Couchbase Edge Server is a lightweight database option designed for resource-constrained edge environments.

Edge computing means processing or storing data closer to where it is generated.

Examples:
- Industrial devices.
- Point-of-sale terminals.
- Embedded systems.
- Local gateways.

Edge Server can participate in architectures that connect local devices with wider cloud synchronization systems.

---

# ☁️ 22. Couchbase Capella — Managed Database Operations

Let's look more closely at managed Couchbase.

## 22.1 What is DBaaS?

DBaaS stands for Database as a Service.

A cloud provider or database vendor offers database infrastructure as a managed service.

The user provisions database resources rather than operating every server manually.

## 22.2 Operational database

An operational database supports the application's regular read and write workload.

Examples:
- Retrieving a user profile.
- Updating an order.
- Saving a shopping cart.
- Checking inventory.

Capella Operational is designed for this kind of workload.

## 22.3 Database deployment

A managed deployment generally involves:

1. Creating an account and project.
2. Selecting a supported cloud provider and region.
3. Choosing a cluster configuration.
4. Configuring networking.
5. Configuring database access.
6. Creating buckets and collections.
7. Connecting an application.
8. Monitoring resource usage.

The available choices depend on the current Capella offering and account configuration.

## 22.4 Networking

Your application needs a secure route to the database.

Possible networking configurations include:
- Public connectivity with appropriate restrictions.
- Private networking options.
- IP allowlists.
- Secure cloud connectivity.

Production applications should use the narrowest network access that satisfies their requirements.

## 22.5 Managed vs self-managed decision

Choose self-managed Couchbase Server when you need the infrastructure control and operational flexibility it provides.

Choose Capella when managed operations and supported cloud deployment options better fit the team and product.

The decision should account for:
- Team expertise.
- Compliance requirements.
- Infrastructure control.
- Deployment constraints.
- Performance requirements.
- Operational cost.
- Vendor and cloud strategy.

---

# 🐍 23. Using Couchbase with Python

Now let's connect Couchbase to an actual programming language.

Python is commonly used for:
- Backend APIs.
- Data processing.
- Automation.
- AI applications.
- Microservices.

Couchbase provides a Python SDK.

The SDK is a software development kit: a collection of libraries and APIs that allows an application to communicate with a database.

## 23.1 Install the Python SDK

```bash
pip install couchbase
```

## 23.2 Basic connection

```python
from couchbase.cluster import Cluster
from couchbase.auth import PasswordAuthenticator
from couchbase.options import ClusterOptions

connection_string = "couchbase://localhost"

username = "Administrator"
password = "your_password"

auth = PasswordAuthenticator(username, password)

cluster = Cluster(
    connection_string,
    ClusterOptions(auth)
)

cluster.wait_until_ready(timeout=10)
```

Let's understand the components.

`Cluster` represents the connection to the Couchbase cluster.

`PasswordAuthenticator` provides username-and-password authentication.

`ClusterOptions` contains connection configuration.

`wait_until_ready()` waits for the cluster connection to become ready within the specified timeout.

For a remote Capella cluster, use the secure connection string and certificate/network configuration supplied for your deployment. Do not blindly reuse a local `couchbase://localhost` connection string.

## 23.3 Access a collection

```python
bucket = cluster.bucket("companion_os")

scope = bucket.scope("users")

collection = scope.collection("profiles")
```

Now the application has a reference to the target collection.

## 23.4 Insert a document

```python
profile = {
    "name": "Aman",
    "branch": "CSE",
    "semester": 3
}

collection.insert("user::101", profile)
```

`insert()` creates a document under the supplied key.

It does not silently replace an existing document with the same key.

## 23.5 Read a document

```python
result = collection.get("user::101")

print(result.content_as[dict])
```

The SDK retrieves the document by key.

## 23.6 Replace a document

```python
updated_profile = {
    "name": "Aman",
    "branch": "CSE",
    "semester": 4
}

collection.replace("user::101", updated_profile)
```

This replaces the document value.

If you need concurrency protection, use CAS-aware operations.

## 23.7 Remove a document

```python
collection.remove("user::101")
```

This deletes the document.

Only perform destructive operations after validating the target key and authorization.

## 23.8 SQL++ query using Python

```python
from couchbase.options import QueryOptions

query = """
SELECT name, branch, semester
FROM `companion_os`.`users`.`profiles`
WHERE branch = $branch
"""

result = cluster.query(
    query,
    QueryOptions(
        named_parameters={
            "branch": "CSE"
        }
    )
)

for row in result:
    print(row)
```

This executes a parameterized SQL++ query.

## 23.9 Application architecture

A real Python application should not put every database operation directly inside its HTTP route.

A cleaner architecture is:

```text
FastAPI Route
     |
     v
Service Layer
     |
     v
Repository Layer
     |
     v
Couchbase Python SDK
     |
     v
Couchbase Cluster
```

### Route layer

Receives HTTP requests and returns HTTP responses.

### Service layer

Contains business logic.

### Repository layer

Contains database-access code.

### SDK layer

Communicates with Couchbase.

This separation makes the application easier to test, maintain and extend.

---

# 🟨 24. Using Couchbase with Node.js

Couchbase also provides a Node.js SDK.

This is useful for:
- Express applications.
- NestJS applications.
- React application backends.
- TypeScript services.
- Server-side JavaScript.

## 24.1 Install the SDK

```bash
npm install couchbase
```

## 24.2 Connect

```javascript
const couchbase = require("couchbase");

async function main() {
  const cluster = await couchbase.connect(
    "couchbase://localhost",
    {
      username: "Administrator",
      password: "your_password"
    }
  );

  const bucket = cluster.bucket("companion_os");

  const scope = bucket.scope("users");

  const collection = scope.collection("profiles");

  console.log("Connected to Couchbase");

  await cluster.close();
}

main().catch(console.error);
```

## 24.3 Insert a document

```javascript
await collection.insert("user::101", {
  name: "Aman",
  branch: "CSE",
  semester: 3
});
```

## 24.4 Retrieve a document

```javascript
const result = await collection.get("user::101");

console.log(result.content);
```

## 24.5 Execute SQL++

```javascript
const result = await cluster.query(
  `
    SELECT name, branch
    FROM \`companion_os\`.\`users\`.\`profiles\`
    WHERE branch = $branch
  `,
  {
    parameters: {
      branch: "CSE"
    }
  }
);

console.log(result.rows);
```

### Important engineering practice

A frontend application should generally not connect directly to a production database using administrator credentials.

Use a backend API to:
- Authenticate users.
- Validate requests.
- Enforce authorization.
- Execute database operations.
- Protect database credentials.

---

# 🔗 25. Integrations and Ecosystem

Couchbase can work with different parts of an application architecture.

Let's understand common integration categories.

## 25.1 Backend frameworks

Couchbase can be integrated with applications written using supported SDKs.

Examples:
- Python backends.
- Node.js services.
- Java applications.
- .NET applications.
- Go services.
- PHP applications.

## 25.2 Microservices

A microservice is a small independently deployable application component that performs a defined business responsibility.

Example:

```text
User Service
Order Service
Inventory Service
Payment Service
Notification Service
```

Each service can access Couchbase according to its data requirements and security permissions.

## 25.3 Event-driven systems

Couchbase Eventing can react to document mutations.

Applications may also consume database change streams and integrate them with other systems.

## 25.4 Search applications

Couchbase Search can provide full-text and supported vector-search capabilities.

This can be useful for:
- Product discovery.
- Document search.
- Knowledge retrieval.
- Content discovery.

## 25.5 AI applications

Couchbase can participate in retrieval systems that combine:
- JSON document storage.
- Embeddings.
- Vector search.
- Metadata filtering.
- Application-level ranking.
- Language-model generation.

The database stores and retrieves information; the AI application controls the complete reasoning and generation workflow.

---

# 🏭 26. Real-World Use Cases

Let's understand where Couchbase can actually be useful.

## 26.1 E-commerce

An e-commerce application needs:
- Product catalogues.
- Shopping carts.
- User sessions.
- Orders.
- Product search.
- Inventory access.

Couchbase can support flexible product documents and fast key-value operations.

## 26.2 Gaming

A multiplayer game may need:
- Player profiles.
- Session information.
- Inventory.
- Game state.
- Leaderboard-related data.

Low-latency access is particularly important in interactive systems.

## 26.3 Travel applications

Travel systems manage:
- Customer profiles.
- Bookings.
- Search information.
- Itinerary data.
- User preferences.

Flexible documents can be useful when different travel products have different attributes.

## 26.4 Financial services

Financial applications may use Couchbase for:
- Customer-facing application data.
- Session management.
- Account-related application state.
- Transactional workloads where supported and correctly configured.

Do not assume a database is suitable for every financial workload merely because it supports transactions.

Regulatory, consistency, audit and business requirements must be evaluated separately.

## 26.5 Internet of Things

IoT means Internet of Things.

It refers to physical devices connected to networks.

Examples:
- Sensors.
- Smart meters.
- Industrial equipment.
- Tracking devices.

Couchbase Mobile and edge-related technologies can support environments where connectivity is intermittent.

## 26.6 Offline field applications

Examples:
- Field inspections.
- Delivery applications.
- Healthcare data collection.
- Industrial maintenance.
- Remote inventory management.

Local storage and synchronization are useful when devices cannot maintain constant internet access.

---

# ⚖️ 27. Couchbase vs Other Databases

A database engineer must understand not only how a database works, but also when not to use it.

Let's compare Couchbase with technologies from the previous chapters.

## 27.1 Couchbase vs MongoDB

Both are document-oriented NoSQL databases.

| Feature | Couchbase | MongoDB |
|---|---|---|
| Main model | JSON document and key-value | BSON document |
| Query language | SQL++ | MongoDB Query API |
| Key-value access | Core capability | Document access through identifiers |
| Search | Search Service | MongoDB Search capabilities |
| Distribution | Distributed cluster architecture | Replica sets and sharding |
| Mobile ecosystem | Couchbase Lite and synchronization ecosystem | Different mobile product ecosystem |
| Typical strength | Integrated key-value, SQL++ and distributed services | Flexible document database and broad ecosystem |

The correct choice depends on workload, team expertise, deployment needs and required features.

## 27.2 Couchbase vs Amazon DynamoDB

| Feature | Couchbase | DynamoDB |
|---|---|---|
| Deployment | Self-managed Server or Capella | AWS-managed service |
| Data model | JSON documents and key-value | Key-value and document |
| Query | SQL++ | DynamoDB query operations and PartiQL support |
| Indexing | Multiple index and search capabilities | Primary keys and secondary indexes |
| Infrastructure | Server or managed Capella | AWS-managed infrastructure |
| Ecosystem | Couchbase ecosystem | AWS ecosystem |

Choose based on access patterns, operational requirements, integration needs and cloud strategy.

## 27.3 Couchbase vs Azure Cosmos DB

Both provide distributed data-platform capabilities, but their architecture and APIs differ.

| Feature | Couchbase | Azure Cosmos DB |
|---|---|---|
| Primary ecosystem | Couchbase | Microsoft Azure |
| Data model | JSON documents and key-value | Multiple supported APIs and data models |
| Query | SQL++ | API-specific query capabilities |
| Distribution | Couchbase cluster and XDCR architecture | Azure-managed global distribution |
| Mobile | Couchbase Mobile | Different service ecosystem |
| Deployment | Server and Capella | Azure-managed service |

## 27.4 Couchbase vs Redis

Redis is primarily known for high-performance in-memory data structures and caching.

Couchbase provides document storage, persistent database capabilities and a broader set of database services.

Redis is commonly useful for:
- Caching.
- Counters.
- Queues and streams.
- Ephemeral data.
- Fast data structures.

Couchbase is useful when the application needs a distributed document database with SQL++ querying and integrated services.

They can also complement each other.

## 27.5 Couchbase vs PostgreSQL

PostgreSQL is a relational database with strong SQL capabilities and support for JSON data.

Couchbase is a distributed document and key-value database with SQL++.

| Requirement | PostgreSQL | Couchbase |
|---|---|---|
| Relational constraints | Strong relational model | Application-level modeling and supported database features |
| JSON support | JSON and JSONB | Native JSON document model |
| SQL | SQL | SQL++ |
| Joins | Core relational capability | Supported through SQL++ |
| Distributed document architecture | Different architecture and extensions | Core architectural focus |
| Key-value access | Available through application/database operations | Core capability |

Do not choose a database because it is fashionable.

Choose it because its data model and operational characteristics fit the application.

---

# 🚀 28. Practical Project — Build a Student Learning Platform

Let's build a realistic project that uses the concepts we've learned.

## Project: LearnSphere 🎓

A learning platform where students can:
- Register.
- Create profiles.
- Browse courses.
- Enroll in courses.
- Track progress.
- Search learning content.
- Save notes.

### 28.1 Architecture

```text
        React Frontend
              |
              v
        FastAPI Backend
              |
      ┌───────┴────────┐
      |                |
      v                v
 User Service     Learning Service
      |                |
      └───────┬────────┘
              |
              v
         Couchbase
              |
    ┌─────────┼─────────┐
    |         |         |
  Data     Query     Search
 Service  Service   Service
```

### 28.2 Database structure

Bucket:

```text
learnsphere
```

Scopes:

```text
users
learning
activity
```

Collections:

```text
users.profiles
users.preferences

learning.courses
learning.enrollments
learning.notes

activity.events
activity.progress
```

### 28.3 User document

Key:

```text
user::101
```

Value:

```json
{
  "name": "Aman",
  "email": "aman@example.com",
  "branch": "CSE",
  "semester": 3,
  "created_at": "2026-12-21T10:00:00Z"
}
```

### 28.4 Course document

Key:

```text
course::cpp-basics
```

Value:

```json
{
  "title": "C++ Fundamentals",
  "category": "Programming",
  "difficulty": "Beginner",
  "modules": [
    {
      "module_id": "M01",
      "title": "Introduction"
    },
    {
      "module_id": "M02",
      "title": "Variables and Data Types"
    }
  ]
}
```

### 28.5 Enrollment document

Key:

```text
enrollment::101::cpp-basics
```

Value:

```json
{
  "user_id": 101,
  "course_id": "cpp-basics",
  "status": "active",
  "progress": 35
}
```

### 28.6 Search functionality

Students should be able to search:

```text
C++ pointers for beginners
```

A search system can retrieve relevant course and learning-note documents.

For semantic search, documents can be embedded into vectors and searched using supported vector-search capabilities.

### 28.7 Progress tracking

When a student completes a lesson:

1. The backend validates the request.
2. The progress document is updated.
3. The application calculates the updated completion percentage.
4. The updated information is returned.
5. Optional event-driven processing can update summary information.

### 28.8 Engineering considerations

A production implementation should address:

- Authentication.
- Authorization.
- Document validation.
- Idempotency.
- Concurrency.
- Query indexing.
- Error handling.
- Backup and restoration.
- Monitoring.
- Rate limiting.
- Data retention.

**Idempotency** means that repeating an operation does not unintentionally create additional effects.

For example, sending the same course-completion request twice should not award progress twice.

---

# 🧯 29. Common Production Mistakes

Let's discuss mistakes that can make a database application unreliable.

## Mistake 1: Using SQL++ for every operation

If you already know the document key and need one document, a key-value operation is generally more efficient than running a general SQL++ query.

Use the correct access path.

## Mistake 2: Creating too many indexes

Every index has a maintenance cost.

Too many indexes can consume resources and slow down writes.

Create indexes based on actual query patterns.

## Mistake 3: Ignoring document-key design

Poor document keys can make debugging and organization difficult.

Use meaningful, predictable and appropriately unique key patterns.

## Mistake 4: Treating replicas as backups

Replication protects availability.

It does not protect against every form of logical data loss.

Maintain independent backups and test restoration.

## Mistake 5: Ignoring consistency requirements

A search index may not reflect a write immediately.

Do not build application logic that assumes every access path has identical consistency behavior.

## Mistake 6: Overusing transactions

Transactions are useful when multiple operations must succeed together.

They also introduce overhead.

Use simpler atomic operations when they satisfy the requirement.

## Mistake 7: Ignoring CAS

Concurrent updates can overwrite each other.

Use CAS or an appropriate transactional approach where concurrent modification is possible.

## Mistake 8: Exposing database credentials

Never place administrator credentials in frontend code.

Use a backend service and least-privilege database accounts.

## Mistake 9: Ignoring rebalance impact

Rebalance consumes resources.

Plan cluster changes according to workload and operational requirements.

## Mistake 10: Never testing recovery

A backup strategy is incomplete until restoration has been tested.

---

# 📊 30. Performance Engineering

A database that works with 100 documents may behave very differently with 10 million documents.

Let's understand the factors that affect performance.

## 30.1 Latency

Latency is the time required to complete an operation.

Lower latency is generally desirable for interactive applications.

## 30.2 Throughput

Throughput measures how much work a system completes within a period.

Example:

```text
10,000 requests per second
```

A high-throughput system can process many operations in a given time.

## 30.3 Bottleneck

A bottleneck is the component limiting overall system performance.

Examples:
- Insufficient memory.
- Slow disk operations.
- CPU saturation.
- Network congestion.
- Expensive queries.
- Poor index design.

## 30.4 Horizontal scaling

Add more nodes to distribute work.

This can increase capacity when the workload and architecture scale effectively.

## 30.5 Vertical scaling

Increase the resources of an existing machine.

Examples:
- More RAM.
- More CPU cores.
- Faster storage.

## 30.6 Connection management

Applications should use appropriate long-lived cluster connections rather than creating a new database connection for every request.

Connection management affects:
- Resource consumption.
- Latency.
- Network overhead.
- Application stability.

## 30.7 Query optimization

To optimize SQL++ queries:

1. Avoid retrieving unnecessary fields.
2. Use suitable indexes.
3. Filter early where appropriate.
4. Use parameterized queries.
5. Inspect execution plans.
6. Avoid unnecessary joins and scans.
7. Measure query latency.
8. Test with realistic data volumes.

## 30.8 Monitoring

Monitor:
- CPU utilization.
- Memory utilization.
- Disk activity.
- Network traffic.
- Query latency.
- Index health.
- Replication status.
- Rebalance activity.
- Failed operations.
- Application connection errors.

Performance engineering is measurement-driven.

Do not randomly increase memory because a query feels slow.

Find the bottleneck first.

---

# 💰 31. Pricing and Cost Optimization

Database cost depends on deployment type and resource usage.

For self-managed Couchbase Server, costs may include:
- Infrastructure.
- Storage.
- Network.
- Licensing or edition-related considerations.
- Operations and maintenance.
- Backup infrastructure.

For Capella, costs depend on the applicable managed service configuration and commercial offering.

Possible cost drivers include:
- Cluster size.
- Compute capacity.
- Memory.
- Storage.
- Replication.
- Network transfer.
- Additional services.
- Backup and retention requirements.

### Cost optimization practices

1. Right-size cluster resources.
2. Avoid unnecessary replicas.
3. Review unused indexes.
4. Monitor storage growth.
5. Avoid oversized analytical workloads on operational nodes.
6. Use service separation where justified.
7. Review backup retention.
8. Measure query efficiency.
9. Reevaluate cluster capacity as workloads change.

**Important:** Always consult current Capella pricing and the applicable Couchbase licensing terms before estimating production cost. Pricing changes and varies by deployment.

---

# 🧪 32. Hands-On Learning Challenges

Now, theory must meet practice.

Don't just read this chapter and declare yourself a Couchbase engineer. 😂

Build something.

## Challenge 1 — Document Basics

Create a bucket named:

```text
college
```

Create a scope:

```text
students
```

Create a collection:

```text
profiles
```

Insert five student documents.

**Goal:** Understand buckets, scopes, collections and document keys.

## Challenge 2 — SQL++ Practice

Write queries to:

1. Retrieve all students.
2. Find CSE students.
3. Retrieve only names.
4. Sort students by semester.
5. Count students by branch.
6. Update one student's semester.
7. Delete one test record.

**Goal:** Become comfortable with SQL++.

## Challenge 3 — Indexing

Create an index on:

```text
branch
```

Run a query filtering by branch.

Inspect the query execution plan.

**Goal:** Understand how indexing influences query execution.

## Challenge 4 — Python Integration

Create a Python program that:

1. Connects to Couchbase.
2. Inserts a student.
3. Retrieves the student.
4. Updates the student.
5. Executes an SQL++ query.

**Goal:** Learn database integration through an SDK.

## Challenge 5 — Concurrency

Create a program where two simulated users attempt to update the same document.

Use CAS to prevent stale updates from overwriting newer data.

**Goal:** Understand concurrency control.

## Challenge 6 — Full-Text Search

Create product documents with descriptions.

Configure a Search index.

Search for related words and compare the results with ordinary SQL++ equality filtering.

**Goal:** Understand the difference between database filtering and search-engine retrieval.

## Challenge 7 — Offline-First Application

Build a small mobile application that:

1. Stores notes locally.
2. Allows editing without internet.
3. Synchronizes when connectivity returns.
4. Handles conflicting changes.

**Goal:** Understand Couchbase Mobile.

## Challenge 8 — Production Architecture

Design a three-node cluster with:
- Data Service.
- Query Service.
- Index Service.
- Replica configuration.
- Monitoring.
- Backup strategy.

Explain why each component is placed where it is.

**Goal:** Think like a database engineer.

---

# 🎤 33. Interview Questions and Answers

## Q1. What is Couchbase?

Couchbase is a distributed NoSQL database platform that stores JSON documents and provides key-value access, SQL++ querying, indexing, search and other database services.

## Q2. What is a document database?

A document database stores records as documents, commonly using JSON-like structures, instead of requiring all records to follow a traditional relational-table schema.

## Q3. What is a bucket?

A bucket is a top-level logical data container in Couchbase.

## Q4. What is a scope?

A scope groups related collections within a bucket.

## Q5. What is a collection?

A collection is a container that stores documents.

## Q6. What is SQL++?

SQL++ is Couchbase's SQL-family query language designed to work with JSON documents.

## Q7. What is the difference between SQL++ and key-value access?

Key-value access retrieves a document using its known key. SQL++ retrieves or manipulates documents using declarative queries and conditions.

## Q8. What is a vBucket?

A vBucket is a logical partition used by Couchbase to distribute bucket data across Data Service nodes.

## Q9. What is rebalance?

Rebalance redistributes data and service workloads when cluster topology changes.

## Q10. What is DCP?

Database Change Protocol is Couchbase's protocol for streaming data changes between relevant database components.

## Q11. What is XDCR?

Cross Data Center Replication replicates data between Couchbase clusters.

## Q12. What is CAS?

Compare And Swap is a mechanism used to detect concurrent modifications and prevent stale updates.

## Q13. What is an index?

An index is an additional data structure that helps a database locate matching documents efficiently.

## Q14. What is a primary index?

A primary index is based on document keys and can support general queries on a keyspace.

## Q15. What is a secondary index?

A secondary index is built on document fields and supports queries that filter or sort using those fields.

## Q16. What is Couchbase Lite?

Couchbase Lite is an embedded document database that runs locally within supported applications and devices.

## Q17. What is Sync Gateway?

Sync Gateway is a synchronization server used to coordinate data synchronization between Couchbase Lite clients and Couchbase Server.

## Q18. What is Capella?

Couchbase Capella is Couchbase's managed cloud database platform.

## Q19. What is Eventing?

Eventing executes JavaScript functions in response to document changes or scheduled timers.

## Q20. What is Multi-Dimensional Scaling?

MDS allows Couchbase services to be distributed and scaled independently across cluster nodes.

## Q21. What is eventual consistency?

Eventual consistency means some derived data structures or replicas may temporarily lag behind a write but can catch up later.

## Q22. What is an ACID transaction?

An ACID transaction provides atomicity, consistency, isolation and durability guarantees for a group of related operations.

## Q23. Why are backups different from replicas?

Replicas maintain additional copies for availability. Backups provide recovery points that can be restored after data loss or operational mistakes.

## Q24. What is vector search?

Vector search retrieves information based on similarity between numerical representations called embeddings.

## Q25. When would you choose Couchbase?

Couchbase can be a strong choice when an application benefits from distributed JSON document storage, low-latency key-value access, SQL++ queries, integrated search and flexible scaling.

---

# 🧾 34. Complete Technical Glossary

No unexplained vocabulary left behind. Let's revise the important terminology.

| Term | Meaning |
|---|---|
| NoSQL | Database approaches beyond the traditional relational model |
| Document | A structured record stored under a unique key |
| JSON | JavaScript Object Notation |
| Key-value | Data access through a key associated with a value |
| Bucket | Top-level Couchbase data container |
| Scope | Container grouping collections |
| Collection | Container holding documents |
| Node | Individual machine participating in a cluster |
| Cluster | Group of cooperating database nodes |
| Cluster Manager | Component coordinating cluster operations |
| Distributed database | Database whose data and responsibilities are spread across machines |
| Sharding | Dividing data into partitions |
| Partition | A logical portion of a dataset |
| vBucket | Couchbase's logical data partition |
| Hashing | Mapping input data to a hash representation |
| Replica | Additional copy of data |
| Active vBucket | Primary partition serving its documents |
| Rebalance | Redistribution of data and workloads |
| DCP | Database Change Protocol |
| XDCR | Cross Data Center Replication |
| SQL++ | Couchbase's SQL-family JSON query language |
| Query | Request for database information or operations |
| Keyspace | Namespace identifying a data source |
| Index | Data structure helping locate matching documents |
| Primary index | Index based on document keys |
| Secondary index | Index built on document fields |
| Composite index | Index built using multiple fields |
| Array index | Index supporting queries over array elements |
| Query plan | Description of how a query will execute |
| EXPLAIN | Command used to inspect a query plan |
| Tokenization | Breaking text into tokens |
| Stemming | Reducing related word forms to common roots |
| Analyzer | Configuration defining text-processing behavior |
| Relevance score | Measure used to rank search results |
| Vector | Ordered collection of numerical values |
| Embedding | Numerical representation of content |
| Semantic search | Search based on meaning and similarity |
| Hybrid search | Combination of multiple retrieval approaches |
| CRUD | Create, Read, Update, Delete |
| CAS | Compare And Swap |
| Concurrency | Overlapping execution of operations |
| Lost update | An update accidentally overwriting another update |
| Optimistic locking | Concurrency control that checks for conflicts at update time |
| Transaction | Group of related operations treated as one logical unit |
| ACID | Atomicity, Consistency, Isolation, Durability |
| Commit | Successfully finalize a transaction |
| Rollback | Undo uncommitted transactional changes |
| Durability | Protection of committed changes against failures |
| Consistency | Rules governing which data states and reads are valid |
| Eventual consistency | Data copies or indexes may temporarily lag before converging |
| Failover | Switching from a failed component to another |
| High availability | Designing a service to remain available despite failures |
| Failure domain | Resources that may fail together |
| Authentication | Verifying identity |
| Authorization | Determining permitted actions |
| RBAC | Role-Based Access Control |
| Least privilege | Granting only required permissions |
| TLS | Transport Layer Security |
| Encryption at rest | Encryption of stored data |
| Backup | Recoverable copy of data |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| DBaaS | Database as a Service |
| Offline-first | Application design that remains useful without internet |
| Couchbase Lite | Embedded local document database |
| Sync Gateway | Synchronization server for Couchbase Mobile |
| App Services | Managed Capella mobile synchronization service |
| Edge computing | Processing data closer to where it is generated |
| Latency | Time required for an operation |
| Throughput | Amount of work completed per unit time |
| Bottleneck | Component limiting overall system performance |
| Idempotency | Repeating an operation without unintended additional effects |
| MDS | Multi-Dimensional Scaling |

---

# 🏁 35. Final Knowledge Completion Checklist

Before marking Couchbase as completed, verify that you can explain the following without copying this README.

## Foundations

- [ ] Explain NoSQL and document databases.
- [ ] Explain JSON objects, arrays and nested values.
- [ ] Compare relational and document databases.
- [ ] Explain key-value access.
- [ ] Explain Couchbase Server and Capella.

## Architecture

- [ ] Explain nodes and clusters.
- [ ] Explain Cluster Manager.
- [ ] Explain buckets, scopes and collections.
- [ ] Explain Couchbase services.
- [ ] Explain Multi-Dimensional Scaling.
- [ ] Explain vBuckets.
- [ ] Explain active and replica vBuckets.
- [ ] Explain DCP.
- [ ] Explain rebalance.

## Querying and indexing

- [ ] Write SQL++ SELECT queries.
- [ ] Use WHERE, ORDER BY and LIMIT.
- [ ] Perform INSERT, UPSERT, UPDATE and DELETE.
- [ ] Query nested JSON.
- [ ] Work with arrays and UNNEST.
- [ ] Understand JOIN and GROUP BY.
- [ ] Explain primary and secondary indexes.
- [ ] Create composite and array indexes.
- [ ] Inspect query plans using EXPLAIN.
- [ ] Explain full-text search.
- [ ] Explain tokenization, stemming and analyzers.
- [ ] Explain vector and hybrid search.

## Distributed systems

- [ ] Explain partitioning and sharding.
- [ ] Explain memory caching and disk persistence.
- [ ] Explain replication and XDCR.
- [ ] Explain failover and high availability.
- [ ] Explain consistency models.
- [ ] Explain CAS and concurrency.
- [ ] Explain ACID transactions.
- [ ] Explain durability levels.

## Security and operations

- [ ] Explain authentication and authorization.
- [ ] Explain RBAC and least privilege.
- [ ] Explain TLS and encryption at rest.
- [ ] Explain backup and restoration.
- [ ] Explain RPO and RTO.
- [ ] Understand monitoring and performance optimization.
- [ ] Understand pricing factors and cost optimization.

## Application engineering

- [ ] Connect Python to Couchbase.
- [ ] Perform CRUD using the Python SDK.
- [ ] Execute SQL++ from Python.
- [ ] Connect Node.js to Couchbase.
- [ ] Explain Couchbase Mobile.
- [ ] Explain Couchbase Lite and Sync Gateway.
- [ ] Understand offline-first synchronization.
- [ ] Understand conflict resolution.
- [ ] Design a production-oriented database architecture.

---

# 🌟 36. Final Words — Tier C Complete!

And just like that...

**Couchbase — Technology 12/12 — COMPLETED.** 🎉

Let's look at what you've studied across Tier C:

| Technology | Number | Main learning area |
|---|---:|---|
| Amazon DynamoDB | 09 | Managed distributed key-value and document database |
| Azure Cosmos DB | 10 | Globally distributed multi-model database |
| Amazon Neptune | 11 | Managed graph database |
| Couchbase | 12 | Distributed JSON document and key-value database |

Four technologies. Four different approaches to storing and retrieving information.

But here's the real lesson:

A good engineer doesn't simply memorize database names.

A good engineer asks:

- What kind of data am I storing?
- How will the application access it?
- What consistency does the business require?
- How much traffic should the system handle?
- What happens when a node fails?
- How will the system recover?
- How will I secure the data?
- What will happen when the application grows?

That is the difference between knowing database terminology and understanding database engineering.

Keep learning patiently. Don't be afraid of difficult concepts. Break them into smaller pieces, understand the reason behind them, and practice until they become natural.

And remember: **the goal is not to become someone who has read 100 technologies. The goal is to become someone who can build reliable systems using the right technology.** ❤️

**Tier C: 12/12 — COMPLETE.** 🏆
