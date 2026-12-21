
# 🟦 Azure Cosmos DB
## Complete Technology Study — Tier C | Technology 10/12

> 🦚 **Our learning promise:** Every concept introduced in this README will be explained here. No mysterious terminology, no unexplained architecture diagrams, and no "we'll learn this in another chapter" escape routes.
>
> Imagine we're two friends building a huge application together. I'll explain what we're building, why we're building it, what can go wrong, and how professional engineers solve those problems. ☕😄

---

# 🗺️ COMPLETE TABLE OF CONTENTS

| No. | Topic |
|---|---|
| 01 | What is Azure Cosmos DB? |
| 02 | Why was Cosmos DB created? |
| 03 | Database fundamentals |
| 04 | Understanding NoSQL and distributed databases |
| 05 | Azure cloud fundamentals |
| 06 | Cosmos DB resource hierarchy |
| 07 | Cosmos DB APIs and data models |
| 08 | Cosmos DB architecture |
| 09 | Databases, containers and items |
| 10 | JSON document structure |
| 11 | IDs and partition keys |
| 12 | Logical and physical partitions |
| 13 | Horizontal scaling and distribution |
| 14 | Data modeling and access patterns |
| 15 | CRUD operations |
| 16 | Query language and SQL syntax |
| 17 | Indexing architecture |
| 18 | Query execution and optimization |
| 19 | Request Units (RU/s) |
| 20 | Throughput and scaling |
| 21 | Five consistency levels |
| 22 | Replication and global distribution |
| 23 | Multi-region writes and conflict resolution |
| 24 | Transactions and ACID |
| 25 | Change Feed and event-driven architecture |
| 26 | Time to Live (TTL) |
| 27 | Backup and point-in-time recovery |
| 28 | Security and authentication |
| 29 | Monitoring and troubleshooting |
| 30 | Serverless and autoscale |
| 31 | Vector search and AI applications |
| 32 | Geospatial and advanced queries |
| 33 | Azure ecosystem integrations |
| 34 | Python implementation |
| 35 | Node.js implementation |
| 36 | Real-world industry applications |
| 37 | Pricing and cost optimization |
| 38 | Advantages and limitations |
| 39 | Cosmos DB vs DynamoDB |
| 40 | Cosmos DB vs MongoDB |
| 41 | Cosmos DB vs PostgreSQL |
| 42 | Complete practical project |
| 43 | Production engineering mistakes |
| 44 | Interview preparation |
| 45 | Hands-on challenges |
| 46 | Complete glossary |
| 47 | Final knowledge checklist |

---

# 1. 🟦 What Is Azure Cosmos DB?

Let's start with a simple situation.

Imagine you build a social media application.

Initially, you have 100 users.

Everything works perfectly.

Then:

- 10,000 people join.
- 100,000 people start posting.
- Users upload millions of comments.
- People from different countries start using your application.
- Some users are in India, some in America, and some in Europe.

Now your database has a serious responsibility.

It must:

1. Store enormous amounts of data.
2. Process requests quickly.
3. Support users in different geographical locations.
4. Keep data available during infrastructure failures.
5. Distribute workload across multiple machines.
6. Maintain the required level of data consistency.

A traditional database deployment might require substantial infrastructure planning to achieve this.

**Azure Cosmos DB** is designed to make globally distributed database applications easier to build and operate.

### Definition

Azure Cosmos DB is a fully managed, globally distributed database service provided by Microsoft Azure.

It supports multiple data models and APIs, automatic data distribution, configurable consistency, elastic throughput, and managed availability.

Its major design goals include:

- Low-latency data access.
- Horizontal scalability.
- Global distribution.
- High availability.
- Flexible data models.
- Managed infrastructure.
- Predictable request-based throughput.

Let's understand these terms.

### 1.1 Fully managed

In a self-managed database deployment, you might need to:

- Install database software.
- Configure servers.
- Manage storage.
- Configure replication.
- Handle database updates.
- Monitor infrastructure.
- Manage failover.
- Maintain backups.

Cosmos DB manages much of the underlying infrastructure.

You focus more on your application and data model.

### 1.2 Globally distributed

Global distribution means maintaining database replicas across multiple geographical Azure Regions.

For example:

```text
                   🌍 COSMOS DB
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
        India         Europe        America
       Region         Region        Region
          |             |             |
          v             v             v
       Users          Users         Users
```

A user in India can access a nearby database Region rather than always sending requests to a database located in America.

This can reduce network latency.

### 1.3 Low latency

Latency is the time taken to complete a request.

Imagine:

```text
Request sent
     |
     v
Database processes request
     |
     v
Response received
```

If the complete operation takes a short amount of time, latency is low.

Cosmos DB is designed for low-latency operations, including single-digit millisecond reads and writes in supported workloads and configurations.

However, remember:

**Database latency is not the same as complete application response time.**

Your application may also spend time on:

- Network communication.
- Authentication.
- Business logic.
- API processing.
- External service calls.

### 1.4 Horizontal scalability

Horizontal scaling means distributing work across multiple computing resources instead of depending on one increasingly powerful machine.

```text
VERTICAL SCALING

Small server
     |
     v
Bigger server
     |
     v
Very powerful server


HORIZONTAL SCALING

Server A
Server B
Server C
Server D
Server E
```

Cosmos DB is designed around distributed, horizontally scalable infrastructure.

### 1.5 Fully managed does not mean unlimited free resources

Please remember this before your cloud bill starts behaving like a horror movie. 😭

Cosmos DB still has:

- Throughput consumption.
- Storage charges.
- Replication costs.
- Networking considerations.
- Configuration limits.
- Service quotas.

Managed infrastructure reduces operational responsibility. It does not eliminate engineering decisions.

---

# 2. 🕰️ Why Was Cosmos DB Created?

Let's understand the engineering problem behind globally distributed databases.

Imagine your application stores all data in one geographical location.

```text
                  APPLICATION
                       |
                       v
                DATABASE IN USA
                       |
             +---------+---------+
             |                   |
             v                   v
          US Users           India Users
```

For US users, the database may be geographically close.

For Indian users, requests must travel a much longer network distance.

This can increase latency.

Now imagine the database infrastructure becomes unavailable.

Your entire application may be affected.

Engineers therefore need to solve two major problems:

**Problem A — Geographic distance**

Users around the world need fast access to data.

**Problem B — Infrastructure failures**

Applications must continue operating when individual machines or locations fail.

Cosmos DB was developed to address these kinds of distributed application requirements.

### Historical background

Cosmos DB evolved from Microsoft's earlier Azure DocumentDB service and was introduced as Azure Cosmos DB in 2017.

It expanded the platform beyond a document-oriented database into a globally distributed, multi-model database service.

### Why is this important?

Different applications need different database capabilities.

Consider:

| Application | Important requirement |
|---|---|
| Online shopping | Fast product and order access |
| Gaming | Low-latency player state |
| Social media | Large volumes of user activity |
| IoT | Continuous device information |
| Financial systems | Carefully defined consistency |
| Global applications | Multi-region availability |

Cosmos DB provides features intended to support these different requirements.

---

# 3. 🧱 Database Fundamentals

Before learning the architecture, let's build our foundation.

## 3.1 What is a database?

A database is an organized system for storing, retrieving and managing information.

Example:

```text
Students

StudentID | Name  | Branch
--------------------------
101       | Aman  | CSE
102       | Rahul | ECE
103       | Priya | IT
```

Applications use databases to:

- Insert records.
- Retrieve records.
- Update records.
- Delete records.

## 3.2 What is a DBMS?

DBMS means Database Management System.

It is software that manages data storage and access.

Examples:

- PostgreSQL.
- MySQL.
- SQLite.
- MongoDB.
- Microsoft SQL Server.
- Azure Cosmos DB.

## 3.3 Relational databases

Relational databases store information using tables.

They support relationships between tables.

Example:

**Students**

| StudentID | Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |

**Courses**

| CourseID | CourseName |
|---|---|
| C01 | Data Structures |
| C02 | Operating Systems |

**Enrollments**

| StudentID | CourseID |
|---|---|
| 101 | C01 |
| 101 | C02 |
| 102 | C01 |

A relational database can use JOIN operations to combine related information.

```sql
SELECT Students.Name, Courses.CourseName
FROM Students
JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;
```

## 3.4 NoSQL databases

NoSQL means "Not Only SQL."

It describes database systems that do not rely exclusively on traditional relational tables.

NoSQL databases support different models:

- Key-value.
- Document.
- Wide-column.
- Graph.

Cosmos DB supports multiple database models through its APIs.

## 3.5 OLTP

OLTP means Online Transaction Processing.

It handles everyday application operations.

Examples:

- Creating an order.
- Updating a shopping cart.
- Saving a user profile.
- Recording a payment.
- Updating inventory.

Cosmos DB is frequently used for operational application workloads.

## 3.6 OLAP

OLAP means Online Analytical Processing.

It focuses on analyzing large amounts of data.

Examples:

- Annual revenue reports.
- Customer behavior analysis.
- Monthly sales comparison.
- Business intelligence dashboards.

Cosmos DB can integrate with analytical services, but it should not automatically be treated as a replacement for a dedicated analytical warehouse.

---

# 4. 🌳 Understanding NoSQL and Distributed Databases

Let's understand the different models before studying Cosmos DB's APIs.

## 4.1 Key-value model

A key-value database stores information as a key and its corresponding value.

Example:

```text
Key             Value
---------------------------
user:101        Aman
user:102        Rahul
user:103        Priya
```

You know the key, so you can retrieve the value.

This is useful for:

- User sessions.
- Application state.
- Cached information.
- Simple lookups.

## 4.2 Document model

A document database stores information in document-like structures.

Example:

```json
{
  "id": "U101",
  "name": "Aman",
  "branch": "CSE",
  "skills": [
    "Python",
    "C++",
    "React"
  ],
  "address": {
    "city": "Varanasi",
    "country": "India"
  }
}
```

Notice the structure:

- Text values.
- Arrays.
- Nested objects.
- Numbers.
- Boolean values.

The document can represent a complete application entity.

Cosmos DB for NoSQL uses a JSON-oriented document model.

## 4.3 Graph model

A graph database represents information through:

- Vertices.
- Edges.
- Properties.

A vertex represents an entity.

An edge represents a relationship between entities.

Example:

```text
Aman ---- FRIEND_OF ---- Rahul
  |
  |
FOLLOWS
  |
  v
Priya
```

Graph models are useful when relationships are central to the application.

Cosmos DB provides an Apache Gremlin API for graph workloads.

## 4.4 Wide-column model

Wide-column databases organize information into rows and columns with distributed storage characteristics.

They are useful for specific large-scale workloads.

Cosmos DB provides an Apache Cassandra API for applications using Cassandra-compatible data access.

## 4.5 What is a distributed database?

A distributed database stores and processes data across multiple computing resources.

Imagine a large university library.

Instead of keeping every book in one room, the library distributes books across different sections.

The library system remembers where every book belongs.

A distributed database does something similar with data.

It distributes records across infrastructure and coordinates access to them.

### Benefits

- Horizontal scaling.
- High availability.
- Geographic distribution.
- Workload distribution.
- Fault tolerance.

### Challenges

Distributed databases must deal with:

- Network delays.
- Replication.
- Data consistency.
- Concurrent writes.
- Regional failures.
- Conflict resolution.

A distributed database is powerful, but its engineering is more complicated than simply saving data into a file.

---

# 5. ☁️ Azure Cloud Fundamentals

Cosmos DB belongs to Microsoft Azure.

Let's understand the basic Azure environment.

## 5.1 Azure Account

An Azure account provides access to Azure services and subscriptions.

## 5.2 Subscription

A subscription is a billing and resource-management boundary.

Resources are created under an Azure subscription.

## 5.3 Resource Group

A Resource Group is a logical container for related Azure resources.

Example:

```text
Resource Group: CompanionOS-Production

    |
    +---- Cosmos DB Account
    |
    +---- Azure Function
    |
    +---- Application Service
    |
    +---- Storage Account
```

It helps organize, manage and control related resources.

## 5.4 Azure Region

A Region is a geographical area containing Azure infrastructure.

Examples include:

- Central India.
- South India.
- West Europe.
- East US.
- Southeast Asia.

Your Cosmos DB account can be configured to distribute data across supported Azure Regions.

## 5.5 Availability Zones

Availability Zones are separate physical locations within an Azure Region.

They are designed to improve availability by reducing dependence on one physical location.

Do not confuse:

```text
Region = Geographical area

Availability Zone = Isolated location within a Region
```

## 5.6 Azure Portal

The Azure Portal is a graphical interface for creating and managing Azure resources.

You can use it to:

- Create Cosmos DB accounts.
- Configure regions.
- Create databases.
- Create containers.
- Monitor request units.
- Configure networking.
- Manage backups.
- Inspect queries.

You can also use Azure CLI, PowerShell, SDKs and infrastructure-as-code tools.

---

# 6. 🏛️ Cosmos DB Resource Hierarchy

Now let's understand how Cosmos DB organizes information.

The basic hierarchy for the NoSQL API is:

```text
AZURE SUBSCRIPTION
        |
        v
RESOURCE GROUP
        |
        v
COSMOS DB ACCOUNT
        |
        v
DATABASE
        |
        v
CONTAINER
        |
        v
ITEM
        |
        v
ATTRIBUTES
```

Let's understand every level.

## 6.1 Cosmos DB Account

The account is the top-level Cosmos DB resource.

It defines important configuration such as:

- API type.
- Regions.
- Consistency configuration.
- Networking.
- Backup settings.
- Identity and access configuration.

Think of it as the main database service environment.

## 6.2 Database

A database is a logical management boundary for containers.

Example:

```text
Account: CompanionOS

Databases:
    UsersDB
    OrdersDB
    AnalyticsDB
```

It helps organize application data.

## 6.3 Container

A container is where Cosmos DB stores items.

For the NoSQL API, a container is conceptually similar to a relational table, but it is a distributed storage and throughput unit.

Example:

```text
Database: UsersDB

Containers:
    Users
    Sessions
    UserActivity
```

When creating a container, you configure important properties such as:

- Container name.
- Partition key.
- Throughput settings.
- Indexing policy.
- TTL configuration.

## 6.4 Item

An item is an individual JSON document inside a container.

Example:

```json
{
  "id": "U101",
  "name": "Aman",
  "branch": "CSE"
}
```

## 6.5 Attribute or property

A property is one piece of information inside a document.

For example:

```json
{
  "name": "Aman",
  "age": 20
}
```

Properties:

- name.
- age.

### Quick comparison

| Cosmos DB | Relational database analogy |
|---|---|
| Account | Database service environment |
| Database | Logical database |
| Container | Table-like collection |
| Item | Row/document |
| Property | Column-like attribute |

These are analogies, not exact architectural equivalences.

---

# 7. 🔌 Cosmos DB APIs and Data Models

This is an extremely important topic.

Cosmos DB supports multiple APIs.

An API is an interface through which applications communicate with a service.

Different APIs allow developers to use different data models, query languages and client libraries.

## 7.1 Azure Cosmos DB for NoSQL

This is our primary learning and coding API.

It provides:

- JSON document storage.
- SQL-like query syntax.
- Automatic indexing.
- Partition-based distribution.
- Request Unit-based throughput.
- Configurable consistency.

Example query:

```sql
SELECT *
FROM c
WHERE c.name = "Aman"
```

Here, `c` is an alias representing an item.

Use this API when you want Cosmos DB's native NoSQL document model.

## 7.2 Azure Cosmos DB for MongoDB

This API provides compatibility with supported MongoDB client protocols and commands.

MongoDB developers can use familiar tools and drivers.

However, compatibility is not identical to running every MongoDB feature or version.

Always verify supported commands and features.

## 7.3 Azure Cosmos DB for Apache Cassandra

This API supports Cassandra-compatible applications using CQL.

CQL means Cassandra Query Language.

Example:

```sql
SELECT * FROM users
WHERE userid = 'U101';
```

It is useful when modernizing or integrating applications built around Cassandra-compatible access patterns.

## 7.4 Azure Cosmos DB for Apache Gremlin

This API supports graph-based applications.

It uses Gremlin traversal language.

Example conceptual traversal:

```text
Find a user
    |
    v
Find their friends
    |
    v
Find friends of those friends
```

Useful for:

- Social networks.
- Recommendation relationships.
- Network analysis.
- Connected data.

## 7.5 Azure Cosmos DB for Table

This API provides an Azure Table Storage-compatible programming model.

It is useful for applications using key-value-like entities with partition and row keys.

## 7.6 Azure Cosmos DB for PostgreSQL

Cosmos DB's broader product ecosystem has also included a distributed PostgreSQL offering.

It provides a relational PostgreSQL-compatible model with distributed capabilities.

Its architecture and operational model differ from the native NoSQL API.

Do not assume it is simply another query-language option inside a NoSQL container.

### API comparison

| API | Data model | Main query/interface |
|---|---|---|
| NoSQL | JSON documents | Cosmos DB SQL-like query language |
| MongoDB | Documents | MongoDB-compatible interface |
| Cassandra | Wide-column | CQL |
| Gremlin | Graph | Gremlin traversal |
| Table | Key-value/table entities | Table-compatible API |
| PostgreSQL offering | Relational | PostgreSQL SQL |

### Important engineering rule

Choose the API based on the application's data model, existing code and required features.

The APIs are not interchangeable.

---

# 8. 🏗️ Cosmos DB Architecture

Now let's look under the hood.

A simplified architecture:

```text
                  👤 USER
                     |
                     v
              🌐 APPLICATION
                     |
                     v
                AZURE SDK
                     |
                     v
              COSMOS DB ACCOUNT
                     |
          +----------+----------+
          |                     |
          v                     v
       REGION A              REGION B
          |                     |
          v                     v
      Container              Container
          |                     |
          v                     v
    Physical Partitions    Physical Partitions
          |                     |
          v                     v
       Replicas              Replicas
          |                     |
          +----------+----------+
                     |
                     v
             DISTRIBUTED DATA
```

This is a conceptual architecture diagram, not a complete description of Microsoft's internal service implementation.

Let's understand the components.

## 8.1 Application layer

This is the software that needs database access.

Examples:

- React frontend.
- FastAPI backend.
- Node.js backend.
- Mobile application.
- IoT service.

A typical application architecture:

```text
React Frontend
      |
      v
FastAPI Backend
      |
      v
Cosmos DB SDK
      |
      v
Azure Cosmos DB
```

The backend should validate requests and enforce authorization.

Do not expose privileged database credentials in frontend JavaScript.

## 8.2 SDK layer

SDK means Software Development Kit.

An SDK provides programming interfaces for interacting with a service.

Instead of manually constructing every network request, developers use methods such as:

```python
container.create_item(...)
```

## 8.3 Partition layer

Cosmos DB distributes data into logical partitions.

These logical partitions are mapped onto physical partitions.

The service manages physical placement.

## 8.4 Replica layer

A replica is another copy of data.

Replica sets help provide:

- Durability.
- Availability.
- Consistency.
- Failure tolerance.

## 8.5 Replication between Regions

If your account is configured for multiple Regions, data is replicated according to the account's configuration and consistency model.

This allows applications to access data from different geographical locations.

---

# 9. 📦 Databases, Containers and Items

Let's create a practical example.

Suppose we are developing a student-management application.

Our structure:

```text
Account: CollegeApplication

Database: StudentDB

Container: Students

Items:
    Student 101
    Student 102
    Student 103
```

An item:

```json
{
  "id": "101",
  "name": "Aman",
  "branch": "CSE",
  "semester": 3,
  "active": true
}
```

Another item:

```json
{
  "id": "102",
  "name": "Rahul",
  "branch": "ECE",
  "semester": 4,
  "skills": [
    "Java",
    "Python"
  ]
}
```

Notice something.

The second item contains an additional property called `skills`.

The first item does not.

This is allowed in the NoSQL data model.

### What is schema flexibility?

Schema flexibility means the container does not require every item to contain exactly the same predefined set of non-key properties.

This is useful when application data evolves.

However, it does not mean you should insert random, inconsistent documents.

Your application should still validate data.

For example:

```python
def validate_student(student):
    required = ["id", "name", "branch"]

    for field in required:
        if field not in student:
            raise ValueError(f"Missing field: {field}")
```

A flexible database schema still benefits from well-defined application schemas.

---

# 10. 📄 JSON Document Structure

Cosmos DB for NoSQL stores JSON documents.

JSON stands for JavaScript Object Notation.

It is a lightweight format for representing structured information.

Let's understand its components.

## 10.1 Object

An object contains key-value pairs.

```json
{
  "name": "Aman",
  "age": 20
}
```

Here:

- `name` is a property.
- `"Aman"` is its value.
- `age` is another property.
- `20` is its value.

## 10.2 String

Text information:

```json
{
  "name": "Aman"
}
```

## 10.3 Number

Numeric information:

```json
{
  "age": 20,
  "price": 1500.50
}
```

## 10.4 Boolean

A true or false value:

```json
{
  "isActive": true
}
```

## 10.5 Array

An array stores an ordered collection.

```json
{
  "skills": [
    "Python",
    "C++",
    "React"
  ]
}
```

## 10.6 Nested object

An object inside another object:

```json
{
  "name": "Aman",
  "address": {
    "city": "Varanasi",
    "state": "Uttar Pradesh"
  }
}
```

### Why use nested documents?

Suppose a user profile contains an address.

If the address belongs exclusively to that user and is normally retrieved with the profile, storing it inside the same document can simplify reads.

However, if address records are shared, independently updated or queried across many users, a separate model may be more suitable.

The data model should reflect application access patterns.

---

# 11. 🔑 IDs and Partition Keys

Now we reach one of the most important concepts in Cosmos DB.

Every item in a NoSQL container has an `id` property.

An ID identifies an item within its partition.

But an ID alone is not necessarily sufficient to identify an item globally.

The complete item identity uses:

- Partition key value.
- Item ID.

Example:

```json
{
  "id": "101",
  "studentId": "STUDENT#101",
  "name": "Aman"
}
```

Suppose the partition key is `/studentId`.

The complete logical identity is:

```text
Partition key = STUDENT#101
ID            = 101
```

## 11.1 What is a partition key?

A partition key is a property selected when creating a container.

Cosmos DB uses the partition-key value to distribute and locate data.

Think of a huge warehouse.

Every package receives a category label.

The warehouse uses the label to determine which section should hold the package.

The partition key performs a similar routing role.

## 11.2 Example

Suppose:

```text
Partition Key = /userId
```

Items:

```json
{
  "id": "1",
  "userId": "U101",
  "name": "Aman"
}
```

```json
{
  "id": "2",
  "userId": "U102",
  "name": "Rahul"
}
```

```json
{
  "id": "3",
  "userId": "U103",
  "name": "Priya"
}
```

Different users have different partition-key values.

This helps distribute their data.

## 11.3 Why is the partition key important?

It influences:

1. Data distribution.
2. Query routing.
3. Throughput distribution.
4. Storage distribution.
5. Transaction boundaries.
6. Scalability.

A poor partition key can cause serious performance problems.

## 11.4 Partition-key selection

A good partition key should ideally have:

- High cardinality.
- Balanced data distribution.
- Balanced request distribution.
- Relevance to common queries.
- Sufficient growth capacity.

### High cardinality

Cardinality means the number of distinct values.

Consider:

```text
country
```

Possible values might be:

```text
India
USA
Germany
Japan
```

This may be insufficiently distributed for a very large application.

Now consider:

```text
userId
```

Possible values:

```text
U101
U102
U103
U104
...
```

This usually offers many more distinct values.

### But high cardinality is not enough!

Imagine one user receives 90% of all application traffic.

Even though `userId` has millions of possible values, that particular user can become a hot logical partition.

Therefore, consider both:

- Data distribution.
- Request distribution.

## 11.5 Can you change the partition key later?

Changing a container's partition-key design is not a simple property update.

In many cases, it requires creating a new container and migrating data.

So please choose carefully.

This is not a field you should select randomly during a five-minute tutorial. 😂

---

# 12. 🧩 Logical and Physical Partitions

This is a very important architectural distinction.

Cosmos DB uses logical partitions and physical partitions.

They are related, but they are not the same thing.

## 12.1 Logical partition

A logical partition contains items that share the same partition-key value.

Example:

```text
Partition Key = userId
```

All items with:

```text
userId = U101
```

belong to the same logical partition.

```text
LOGICAL PARTITION: U101

    Profile
    Preferences
    Orders
    Notifications
```

## 12.2 Physical partition

A physical partition is an underlying storage and throughput allocation managed by Cosmos DB.

Multiple logical partitions can map to a physical partition.

Example:

```text
PHYSICAL PARTITION A

    Logical partition U101
    Logical partition U102
    Logical partition U103
```

Another physical partition:

```text
PHYSICAL PARTITION B

    Logical partition U104
    Logical partition U105
```

The service manages the mapping.

## 12.3 Why do we need both?

Logical partitions provide a way to organize application data.

Physical partitions provide the underlying distributed storage and throughput architecture.

## 12.4 Partition limits

For the standard Cosmos DB for NoSQL model, a logical partition has a storage limit of 20 GB.

A physical partition can support up to 10,000 RU/s and 50 GB of storage under the documented limits.

These limits make partition-key design important.

A single logical partition can become a bottleneck even when the overall container has substantial capacity.

Always check current service limits and partitioning options before designing a production system.

## 12.5 Transactions and logical partitions

For Cosmos DB for NoSQL, transactional batches and JavaScript stored procedures operate within one logical partition.

This means related records that must participate in the same transaction should be designed with the same partition-key value.

This is a major data-modeling consideration.

---

# 13. 📈 Horizontal Scaling and Data Distribution

Let's imagine our application initially has:

```text
1,000 users
```

Then:

```text
100,000 users
```

Then:

```text
10 million users
```

The database must handle growing data and workload.

Cosmos DB supports horizontal scaling through partition distribution.

## 13.1 Hash-based distribution

The service uses partition-key values to determine logical partition placement.

A simplified conceptual process:

```text
Input partition key
        |
        v
Hash calculation
        |
        v
Logical partition
        |
        v
Physical partition placement
```

You do not manually calculate the production partition placement.

Cosmos DB manages it.

## 13.2 Automatic partition management

As data and throughput requirements grow, Cosmos DB can manage physical partition distribution.

The application continues to use the same logical data model.

## 13.3 Hot partitions

A hot partition occurs when one logical partition receives a disproportionate amount of traffic.

Example:

```text
Partition: PRODUCT#IPHONE

Requests:
    90% of all reads
```

This can create a bottleneck.

### Possible solutions

**1. Better partition key**

Choose a value that distributes requests more evenly.

**2. Hierarchical partition keys**

A hierarchical partition key combines multiple properties to provide more distribution flexibility for suitable workloads.

For example:

```text
/storeId
/productCategory
/productId
```

The hierarchy can support more granular distribution.

**3. Application caching**

Frequently requested, relatively stable information can be cached.

**4. Data-model redesign**

Sometimes the actual solution is to distribute a high-volume workload across more logical keys.

### Engineering lesson

Do not choose a partition key merely because it looks meaningful.

Choose it because it supports your data distribution and application queries.

---

# 14. 🧠 Data Modeling and Access Patterns

This is where database engineering becomes interesting.

Imagine an e-commerce application.

It needs to:

1. Retrieve a customer profile.
2. Retrieve a customer's orders.
3. Retrieve one order.
4. Retrieve all pending orders.
5. Retrieve all products in a category.
6. Retrieve order items.

Before designing the database, write down these access patterns.

An access pattern is a specific way the application needs to retrieve or modify data.

## 14.1 Why access patterns matter

Different databases support different query styles.

A relational database may use JOIN operations.

Cosmos DB for NoSQL uses document queries and partition-aware access.

The database model should make the common application operations efficient.

## 14.2 Example: customer document

```json
{
  "id": "CUSTOMER#101",
  "customerId": "CUSTOMER#101",
  "name": "Aman",
  "email": "aman@example.com",
  "address": {
    "city": "Varanasi"
  }
}
```

Partition key:

```text
/customerId
```

## 14.3 Example: order document

```json
{
  "id": "ORDER#001",
  "customerId": "CUSTOMER#101",
  "orderId": "ORDER#001",
  "status": "PENDING",
  "amount": 2500
}
```

If customers and orders must be accessed independently, their container and partition design should reflect that.

## 14.4 Denormalization

Denormalization means intentionally duplicating some information to improve read efficiency.

Example:

An order document stores:

```json
{
  "productId": "P101",
  "productName": "Laptop",
  "priceAtPurchase": 55000
}
```

The product name also exists in the Products container.

Why duplicate it?

Because the historical order should preserve the product name and price at the time of purchase.

If the product price changes later, the old order must not change its historical meaning.

### Trade-off

Denormalization may reduce the number of reads.

But it can increase:

- Storage.
- Write operations.
- Update complexity.
- Data consistency responsibilities.

---

# 15. ✍️ CRUD Operations

CRUD means:

- Create.
- Read.
- Update.
- Delete.

These are the basic operations for managing application data.

## 15.1 Create

Creates a new item.

Example:

```json
{
  "id": "U101",
  "userId": "U101",
  "name": "Aman"
}
```

## 15.2 Read

Retrieves an item.

For a point read, you provide:

- Item ID.
- Partition-key value.

Example:

```text
id = U101
partition key = U101
```

## 15.3 Update

Changes an existing item.

Example:

```json
{
  "id": "U101",
  "userId": "U101",
  "name": "Aman Singh"
}
```

The SDK provides operations such as replace and patch.

### Replace

Replaces the item with a new document representation.

### Patch

Modifies selected properties without requiring the application to send a complete replacement document.

For example:

```text
Set /name = "Aman Singh"
```

Patch can be useful when changing only a few properties.

## 15.4 Delete

Removes an item using its ID and partition-key value.

### Upsert

Upsert means:

- Update if the item exists.
- Insert if the item does not exist.

This is useful when the application wants create-or-replace behavior.

But do not use it blindly for financial operations or inventory updates.

Those operations may require conditional logic.

---

# 16. 🔍 Cosmos DB SQL Query Language

Cosmos DB for NoSQL supports a SQL-like query language.

It resembles SQL, but it operates on JSON documents rather than traditional relational tables.

Let's understand it.

## 16.1 SELECT

Retrieves data.

```sql
SELECT *
FROM c
```

Here:

- `SELECT` chooses returned data.
- `*` means all properties.
- `FROM` specifies the container alias.
- `c` is the alias representing each item.

## 16.2 WHERE

Filters records.

```sql
SELECT *
FROM c
WHERE c.branch = "CSE"
```

This retrieves items whose branch property is CSE.

## 16.3 SELECT specific properties

```sql
SELECT c.name, c.branch
FROM c
```

This returns only the selected properties.

## 16.4 Comparison operators

Common operators include:

| Operator | Meaning |
|---|---|
| `=` | Equal |
| `!=` | Not equal |
| `>` | Greater than |
| `<` | Less than |
| `>=` | Greater than or equal |
| `<=` | Less than or equal |

Example:

```sql
SELECT *
FROM c
WHERE c.age >= 18
```

## 16.5 AND and OR

```sql
SELECT *
FROM c
WHERE c.branch = "CSE"
AND c.semester = 3
```

Both conditions must be satisfied.

Using OR:

```sql
SELECT *
FROM c
WHERE c.branch = "CSE"
OR c.branch = "IT"
```

Either condition may be satisfied.

## 16.6 ORDER BY

Sorts query results.

```sql
SELECT *
FROM c
ORDER BY c.age DESC
```

`DESC` means descending order.

`ASC` means ascending order.

The query must satisfy the applicable indexing and partitioning requirements.

## 16.7 TOP

Limits the number of returned results.

```sql
SELECT TOP 5 *
FROM c
```

## 16.8 ARRAY_CONTAINS

Checks whether an array contains a value.

Example document:

```json
{
  "id": "U101",
  "skills": [
    "Python",
    "C++",
    "React"
  ]
}
```

Query:

```sql
SELECT *
FROM c
WHERE ARRAY_CONTAINS(c.skills, "Python")
```

## 16.9 JOIN

Cosmos DB for NoSQL supports JOIN-like operations over nested arrays within a document.

Example:

```json
{
  "id": "ORDER#1",
  "items": [
    {
      "product": "Laptop",
      "price": 50000
    },
    {
      "product": "Mouse",
      "price": 500
    }
  ]
}
```

Query:

```sql
SELECT
    c.id,
    item.product,
    item.price
FROM c
JOIN item IN c.items
```

This expands array elements into query results.

Important:

This is not the same as a relational JOIN between independently stored containers.

## 16.10 Parameterized queries

Parameterized queries separate query structure from supplied values.

Example:

```sql
SELECT *
FROM c
WHERE c.userId = @userId
```

Parameter:

```python
[
    {
        "name": "@userId",
        "value": "U101"
    }
]
```

Why use parameters?

- Safer query construction.
- Avoids manually concatenating user input.
- Improves code clarity.
- Supports reusable query logic.

---

# 17. 📚 Indexing Architecture

Now let's understand how Cosmos DB finds information quickly.

Imagine a library containing one million books.

You want to find:

```text
All books written by a particular author.
```

Without a catalogue, you might inspect every book.

That is slow.

A database index is an additional data structure that helps locate relevant records without examining everything.

## 17.1 What is indexing?

Indexing means maintaining an organized structure that helps queries locate data efficiently.

## 17.2 Automatic indexing

One important Cosmos DB for NoSQL feature is automatic indexing.

New containers generally use a default indexing policy that indexes item properties.

This reduces the need to manually create traditional indexes for every property.

## 17.3 Indexing policy

An indexing policy defines how the container indexes its data.

It can control:

- Included property paths.
- Excluded property paths.
- Index types.
- Composite indexes.
- Spatial indexes.
- Vector indexes.

## 17.4 Range indexes

Range indexes support comparisons and ordering over supported values.

Example:

```sql
SELECT *
FROM c
WHERE c.age > 20
```

## 17.5 Composite indexes

Composite indexes support queries that involve multiple properties, particularly certain combinations of filtering and ordering.

Example:

```sql
SELECT *
FROM c
ORDER BY c.branch ASC, c.age DESC
```

A suitable composite index can improve query efficiency.

## 17.6 Spatial indexes

Spatial indexes support location-based queries.

Examples:

- Find restaurants near a location.
- Find devices inside a geographical area.
- Find points within a radius.

## 17.7 Vector indexes

Vector indexes support similarity search over numerical vector representations.

We'll explore this in the AI section.

## 17.8 Included and excluded paths

Imagine you store:

```json
{
  "id": "U101",
  "name": "Aman",
  "branch": "CSE",
  "temporaryDebugData": "..."
}
```

If an application never queries `temporaryDebugData`, you may decide not to index it.

Excluding unnecessary paths can reduce index storage and write-maintenance overhead.

But if you later query an excluded property, the query may not be supported efficiently or may require an indexing-policy change.

### Important lesson

Automatic indexing is convenient, but production engineers should understand what is being indexed and why.

---

# 18. ⚙️ Query Execution and Optimization

Let's understand what happens when your application sends a query.

Example:

```sql
SELECT *
FROM c
WHERE c.userId = "U101"
```

A simplified execution process:

```text
Application sends query
          |
          v
Query parsing
          |
          v
Query planning
          |
          v
Partition routing
          |
          v
Index lookup
          |
          v
Data retrieval
          |
          v
Result aggregation
          |
          v
Response returned
```

## 18.1 Query parsing

The database checks the query syntax.

For example, it verifies whether the query structure is valid.

## 18.2 Query planning

The query engine determines how to execute the requested operation.

## 18.3 Partition routing

If the query contains a partition-key condition, Cosmos DB can route the request to the relevant partition.

Without a partition-key condition, a query may need to examine multiple partitions.

## 18.4 Index lookup

The database uses relevant index structures to locate candidate items.

## 18.5 Result processing

The database evaluates conditions and prepares the response.

## 18.6 Cross-partition queries

A cross-partition query accesses multiple logical or physical partition ranges.

Example:

```sql
SELECT *
FROM c
WHERE c.status = "PENDING"
```

If `status` is not the partition key and the query cannot be routed to a specific partition, the service may need to query multiple partitions.

This can increase request-unit consumption.

### How to optimize queries

1. Include partition-key filters when possible.
2. Avoid retrieving unnecessary properties.
3. Use appropriate indexing policies.
4. Avoid unnecessary cross-partition queries.
5. Inspect request charge.
6. Use pagination.
7. Design documents around common access patterns.

---

# 19. ⚡ Request Units (RU/s)

This is one of the most important Cosmos DB concepts.

DynamoDB uses capacity concepts such as RCU and WCU.

Cosmos DB uses **Request Units**, commonly abbreviated as RU.

An RU is a normalized measure of the resources required to perform a database operation.

It abstracts the underlying work performed by the service.

Instead of directly configuring CPU and disk operations, you work with request-based throughput.

## 19.1 What consumes RUs?

Examples:

- Reading an item.
- Writing an item.
- Updating an item.
- Deleting an item.
- Executing a query.
- Maintaining indexes.

The cost depends on the operation and data involved.

## 19.2 Simple example

Imagine:

```text
Read operation = 1 RU
Write operation = 5 RU
Query operation = 10 RU
```

These are fictional values for understanding the idea, not guaranteed Cosmos DB charges.

Actual RU consumption must be measured.

## 19.3 RU/s

RU/s means Request Units per second.

Suppose your container has:

```text
Throughput = 1,000 RU/s
```

This represents the configured throughput capacity available to process requests.

It does not mean exactly 1,000 database operations per second.

One operation may consume 1 RU.

Another may consume 20 RU.

The number of operations depends on their RU consumption.

## 19.4 What affects RU consumption?

Important factors include:

- Item size.
- Query complexity.
- Number of retrieved items.
- Index maintenance.
- Number of accessed partitions.
- Consistency configuration.
- Operation type.

## 19.5 Request charge

Cosmos DB returns request-charge information for operations.

In the Python SDK, you can inspect response headers or relevant SDK diagnostics.

Example:

```python
result = container.read_item(
    item="U101",
    partition_key="U101"
)

print(result)
```

For production measurements, inspect the response metadata and SDK diagnostics associated with the operation.

### Why is this important?

Because RU consumption directly influences throughput and cost.

A query that looks simple in code may consume a surprising amount of capacity.

Always measure real workloads.

---

# 20. 📈 Throughput and Scaling

Cosmos DB offers different throughput models.

Let's understand the major ones.

## 20.1 Provisioned throughput

You configure a throughput amount.

Example:

```text
1,000 RU/s
```

Your container or database receives the configured capacity.

You pay for provisioned throughput according to the pricing model and configuration.

## 20.2 Autoscale throughput

Autoscale automatically adjusts throughput within a configured maximum.

Example:

```text
Maximum = 10,000 RU/s
```

The service can scale throughput based on workload demand within its supported behavior.

This is useful when traffic changes throughout the day.

## 20.3 Serverless capacity

Serverless is designed for workloads where paying for provisioned throughput continuously may not be appropriate.

You pay based on consumed request units and storage under the serverless pricing model.

It is useful for:

- Development environments.
- Infrequent workloads.
- Variable or intermittent applications.
- Smaller applications.

Serverless has specific feature and scalability constraints. It should not be assumed to behave identically to provisioned-throughput accounts.

## 20.4 Shared database throughput

A database can have throughput shared among multiple containers.

This is useful when containers have variable workload demands.

However, shared throughput requires careful capacity planning because multiple containers compete for the same configured capacity.

## 20.5 Dedicated container throughput

A container can have its own configured throughput.

This can be useful when one workload needs independent capacity management.

### Comparison

| Model | How it works | Typical use |
|---|---|---|
| Provisioned | Fixed configured throughput | Predictable workloads |
| Autoscale | Adjusts within configured maximum | Variable workloads |
| Serverless | Pay for consumed operations | Intermittent workloads |

---

# 21. 🔄 Five Consistency Levels

Now comes one of Cosmos DB's most important distributed-systems concepts.

Consistency determines what a reader is allowed to observe after writes occur.

Imagine:

```text
User updates profile:

name = "Aman"
```

Another application instance immediately reads the profile.

Should it always see the latest update?

The answer depends on the consistency model.

Cosmos DB offers five consistency levels for the supported APIs.

From strongest to weakest:

1. Strong.
2. Bounded Staleness.
3. Session.
4. Consistent Prefix.
5. Eventual.

Let's understand them one by one.

## 21.1 Strong consistency

Strong consistency guarantees that reads return the latest committed write according to the model's linearizability guarantee.

Imagine:

```text
Write balance = 1000
Read balance
```

The read returns the latest committed value.

This is the strongest consistency option.

### Trade-off

Strong consistency can increase latency, particularly with geographically distributed writes.

It also introduces availability trade-offs during certain failures.

## 21.2 Bounded Staleness

Bounded staleness guarantees that reads do not fall behind writes beyond a configured bound.

The bound can be specified using:

- Number of versions.
- Time interval.

Imagine:

```text
Latest version = 100
Reader sees = 98
```

If the configured bound permits this difference, the read can satisfy bounded staleness.

It provides a compromise between strong and weaker consistency models.

## 21.3 Session consistency

Session consistency provides useful guarantees within a client session.

For example:

```text
User updates profile
        |
        v
Same session reads profile
        |
        v
User sees their update
```

Important guarantees include:

- Read your writes.
- Monotonic reads.
- Monotonic writes.
- Consistent-prefix behavior within the session.

Session consistency is a common choice for interactive applications.

## 21.4 Consistent Prefix

Consistent Prefix guarantees that reads do not observe writes out of order.

Imagine the database receives:

```text
Write A
Write B
Write C
```

A reader may temporarily see:

```text
A
```

or:

```text
A, B
```

or:

```text
A, B, C
```

But it should not see:

```text
B, A
```

The order is preserved.

## 21.5 Eventual consistency

Eventual consistency provides weaker ordering and freshness guarantees.

Different replicas may temporarily return different versions.

However, if updates stop and replication completes, replicas eventually converge.

Example:

```text
Region A: likes = 101
Region B: likes = 100
```

For a short period, different users may observe different values.

Eventually, the replicas converge.

This can be suitable for information such as:

- Non-critical counters.
- Social engagement metrics.
- Certain analytics-oriented application state.

## 21.6 Comparison

| Consistency | Main guarantee |
|---|---|
| Strong | Latest committed value |
| Bounded Staleness | Staleness remains within a configured bound |
| Session | Session-level guarantees such as read-your-writes |
| Consistent Prefix | Writes are observed in order |
| Eventual | Replicas eventually converge |

### How to choose?

Ask:

**What incorrect result can my application tolerate?**

For a critical financial workflow, stale reads may be unacceptable.

For a social-media like counter, a brief difference may be acceptable.

Consistency is a business requirement, not merely a database setting.

---

# 22. 🌍 Replication and Global Distribution

Let's say your application has users in:

- India.
- Germany.
- United States.
- Japan.

You can configure a Cosmos DB account to distribute data across multiple Azure Regions.

## 22.1 Replication

Replication means maintaining multiple copies of data.

Example:

```text
                DATA
                 |
       +---------+---------+
       |         |         |
       v         v         v
    India     Germany     USA
    Replica   Replica   Replica
```

## 22.2 Read Regions

A read Region serves read requests.

Applications can route users to an appropriate Region.

## 22.3 Write Region

In a single-write-region configuration, one Region is the designated write Region.

Other Regions replicate changes.

## 22.4 Multi-region writes

Cosmos DB can also be configured to accept writes in multiple Regions.

This is useful for globally distributed applications.

A user can write to a nearby Region.

## 22.5 Failover

Failover means switching operations to another available Region when the preferred Region becomes unavailable.

Cosmos DB supports managed regional failover capabilities depending on account configuration.

However, applications should still understand:

- Regional routing.
- Consistency requirements.
- Failure detection.
- Retry behavior.
- Data conflicts.

---

# 23. ⚔️ Multi-Region Writes and Conflict Resolution

Now imagine:

A user edits their profile from India.

At nearly the same time, another device edits the same profile from America.

Both Regions accept writes.

What happens?

This is a write conflict.

## 23.1 What is a conflict?

A conflict occurs when multiple operations attempt incompatible updates to the same logical data.

Example:

```text
India:
name = "Aman Singh"

America:
name = "Aman Kumar"
```

Both updates target the same item.

The database needs a conflict-resolution policy.

## 23.2 Last Writer Wins

Cosmos DB supports a last-writer-wins conflict-resolution policy.

It uses a selected property to determine which conflicting update wins.

The default behavior commonly uses the system timestamp property.

## 23.3 Custom conflict resolution

Applications can define custom conflict-resolution logic for supported APIs and configurations.

For example, an application might preserve the highest version number or apply a business-specific rule.

## 23.4 Why should you care?

Imagine inventory.

Two Regions independently update:

```text
Stock = 10
```

One region sells 4 units.

Another sells 5 units.

Naively overwriting the item with one regional version can produce an incorrect inventory value.

You need business-aware coordination.

### Engineering lesson

Multi-region writes improve geographic write availability, but they do not automatically merge business operations correctly.

Design conflict resolution around application semantics.

---

# 24. 💳 Transactions and ACID

A transaction is a group of operations treated as one logical unit.

Imagine transferring ₹1,000 between two accounts.

```text
Account A = ₹5,000
Account B = ₹2,000
```

You want:

```text
Account A = ₹4,000
Account B = ₹3,000
```

Both changes should succeed together.

## 24.1 ACID

ACID represents:

- Atomicity.
- Consistency.
- Isolation.
- Durability.

### Atomicity

Either every operation succeeds or the transaction fails.

### Consistency

The transaction preserves the application's data rules.

### Isolation

Concurrent operations do not produce an invalid intermediate result under the transaction's guarantees.

### Durability

Committed changes are durably stored.

## 24.2 Cosmos DB transactional scope

For Cosmos DB for NoSQL, ACID transactions are supported within a single logical partition.

This is important.

A transactional batch cannot freely combine arbitrary items from unrelated partition keys.

## 24.3 Transactional Batch

Transactional Batch groups point operations sharing the same partition-key value.

Example:

```text
Transaction:
    1. Create order
    2. Create order item
    3. Update order status

If one fails:
    Roll back the complete batch
```

This is useful for related operations that must succeed together.

## 24.4 Stored procedures

Cosmos DB for NoSQL also supports JavaScript stored procedures.

A stored procedure executes database-side logic.

Stored procedures and triggers operate within a logical partition.

## 24.5 When should you use transactions?

- Order creation.
- Related inventory records.
- Coordinated state changes.
- Multiple updates that must succeed together.

For operations spanning different partition keys, you may need application-level coordination, a saga pattern or another architecture.

### What is a saga?

A saga is a distributed transaction pattern where a larger workflow is divided into smaller local transactions.

If a later operation fails, compensating actions attempt to reverse or correct earlier operations.

Example:

```text
Reserve inventory
       |
       v
Create order
       |
       v
Process payment
       |
       v
Payment fails
       |
       v
Release inventory
```

A saga is useful when one ACID transaction cannot cover the entire workflow.

---

# 25. 🌊 Change Feed and Event-Driven Architecture

This is an important feature for modern cloud applications.

Imagine a user creates an order.

Your application must:

- Send a confirmation email.
- Update analytics.
- Notify the inventory service.
- Trigger another workflow.

How can these services know that a document has changed?

This is where Change Feed helps.

## 25.1 What is Change Feed?

Change Feed is a persistent record of changes made to items in a Cosmos DB container.

Applications can read these changes and process them asynchronously.

## 25.2 Example

```text
Customer creates order
        |
        v
Cosmos DB write
        |
        v
Change Feed
        |
        +------> Email service
        |
        +------> Inventory service
        |
        +------> Analytics
        |
        +------> Notification service
```

## 25.3 What is event-driven architecture?

Event-driven architecture is a system design where components communicate through events.

An event represents something that happened.

Example:

```json
{
  "eventType": "ORDER_CREATED",
  "orderId": "O101"
}
```

A consumer receives the event and performs a task.

## 25.4 Change Feed Processor

The Change Feed Processor is a library that reads changes and distributes processing work among consumers.

It uses a lease container to coordinate ownership and progress.

### What is a lease?

A lease is a coordination record that helps determine which processor instance is responsible for processing a particular range of changes.

### What is checkpointing?

Checkpointing means recording how far a consumer has successfully processed.

If the consumer restarts, it can continue from the saved progress.

## 25.5 Delivery guarantees

The Change Feed Processor provides at-least-once processing semantics.

This means an event may be delivered again if processing fails before the checkpoint is safely advanced.

Your consumer must be idempotent.

### Idempotency

Idempotency means processing the same logical event multiple times does not create unintended duplicate effects.

Example:

If an order-confirmation event is received twice, the application should not send two payments or create two separate orders.

Use:

- Event identifiers.
- Deduplication records.
- Conditional writes.
- Idempotency keys.

## 25.6 Change Feed modes

Cosmos DB supports different change-feed modes.

The traditional latest-version mode focuses on current item changes.

The all-versions-and-deletes mode can provide a richer change history, including deletes and TTL expirations, subject to its account and feature requirements.

Always verify the selected mode's retention and configuration behavior.

---

# 26. ⏰ Time to Live (TTL)

TTL means Time to Live.

It allows Cosmos DB to automatically remove items after a configured time.

Imagine storing temporary login sessions.

```json
{
  "id": "SESSION#101",
  "userId": "U101",
  "sessionType": "TEMPORARY"
}
```

You may want the record to expire after a certain duration.

## 26.1 How TTL works

TTL is configured in seconds.

It can be set at the container level and overridden for individual items.

Example:

```text
Default TTL = 3600 seconds
```

This is one hour.

## 26.2 Where is TTL useful?

- Temporary sessions.
- Short-lived tokens.
- Temporary application state.
- Expiring records.
- Temporary reservations.
- Certain event-retention workflows.

## 26.3 Does TTL delete an item at the exact second?

TTL expiration is handled asynchronously.

An expired item stops appearing in normal query results after expiration, while physical cleanup may occur later.

Your application should still validate time-sensitive business rules where immediate enforcement matters.

---

# 27. 💾 Backup and Point-in-Time Recovery

Databases must protect data against:

- Accidental deletion.
- Application bugs.
- Incorrect updates.
- Human mistakes.
- Operational incidents.

Cosmos DB provides backup and restore capabilities.

## 27.1 Periodic backup

Periodic backup takes backups at configured intervals.

The recovery point depends on the backup schedule and available backups.

## 27.2 Continuous backup

Continuous backup maintains backups that support point-in-time restoration.

The supported retention period depends on the selected tier and account configuration.

Current continuous-backup options include retention windows of 7, 30 or 35 days under the applicable tiers.

## 27.3 Point-in-Time Restore

Point-in-Time Restore allows restoration to a selected point within the supported retention period.

Example:

```text
Monday:
Database is healthy.

Tuesday:
Application bug modifies records.

Wednesday:
Problem discovered.
```

You may restore to a suitable point before the incorrect modifications.

## 27.4 Important restore behavior

Restoration generally creates a restored account or resources rather than magically rewinding the active production database in place.

You must validate the restored data and plan application traffic switching.

## 27.5 RPO and RTO

RPO means Recovery Point Objective.

It describes how much data loss, measured in time, the organization can tolerate.

RTO means Recovery Time Objective.

It describes how long the application can remain unavailable before recovery must be completed.

Example:

```text
RPO = 10 minutes
RTO = 1 hour
```

These are business targets, not automatic guarantees.

---

# 28. 🔐 Security and Authentication

A database must protect data from unauthorized access.

Cosmos DB integrates with Azure security services.

## 28.1 Microsoft Entra ID

Microsoft Entra ID is Microsoft's identity and access-management service.

It supports authentication and identity management.

Applications can use managed identities or other supported identity credentials.

## 28.2 Managed Identity

A managed identity provides an Azure-managed identity for an application or service.

Example:

```text
Azure Function
      |
      v
Managed Identity
      |
      v
Cosmos DB
```

The application can authenticate without storing a long-term database key in source code.

## 28.3 Role-Based Access Control (RBAC)

RBAC means Role-Based Access Control.

It assigns permissions through roles.

Example:

```text
Application Role:
    Read Items

Admin Role:
    Manage Containers

Reporting Role:
    Read Selected Data
```

The principle is least privilege.

Least privilege means giving an identity only the permissions it needs.

## 28.4 Account keys

Cosmos DB also supports account keys for authentication in applicable configurations.

Account keys provide broad access and must be protected carefully.

Avoid:

- Committing keys to GitHub.
- Embedding keys in frontend applications.
- Sharing keys in public messages.
- Reusing one privileged key across unrelated services.

## 28.5 Encryption at rest

Encryption at rest protects stored information.

Cosmos DB provides encryption at rest, with supported customer-managed key options.

## 28.6 Encryption in transit

Encryption in transit protects communication between applications and the service.

Use HTTPS and TLS.

## 28.7 Network security

Cosmos DB supports networking controls such as:

- IP-based firewall rules.
- Virtual Network integration.
- Private endpoints.
- Public network access restrictions.

A private endpoint allows private network connectivity to the service through an Azure virtual network.

Remember:

Network security does not replace identity-based authorization.

A private connection still needs appropriate permissions.

---

# 29. 📊 Monitoring and Troubleshooting

A production database must be observable.

Observability means having enough information to understand system behavior and investigate failures.

Cosmos DB integrates with Azure Monitor.

## 29.1 Azure Monitor

Azure Monitor collects and presents monitoring information from Azure resources.

It supports:

- Metrics.
- Logs.
- Alerts.
- Diagnostic settings.

## 29.2 Important metrics

### Total Requests

Tracks request activity.

### Total Request Units

Tracks request-unit consumption.

### Normalized RU Consumption

Helps understand throughput utilization relative to provisioned capacity.

### Server-side Latency

Measures database-side processing latency.

### Throttled Requests

Shows requests affected by throughput limits.

### Availability

Helps monitor service availability.

### Data Usage

Tracks storage consumption.

## 29.3 What is throttling?

Throttling occurs when requests exceed the available throughput capacity or applicable limits.

Cosmos DB can return HTTP status code:

```text
429 — Too Many Requests
```

The response can include retry guidance.

## 29.4 How to troubleshoot throttling

Step 1: Inspect request-unit consumption.

Step 2: Identify the affected container and partition range.

Step 3: Check whether a logical partition is hot.

Step 4: Inspect expensive queries.

Step 5: Review indexing policies.

Step 6: Evaluate provisioned throughput or autoscale limits.

Step 7: Implement appropriate retries.

Step 8: Redesign the partition key if required.

## 29.5 Retry behavior

Cosmos DB SDKs include retry behavior for certain transient failures and throttling responses.

Your application should still use appropriate timeout, cancellation and error-handling strategies.

Do not create an uncontrolled retry loop.

That can make an overloaded database even more overloaded.

---

# 30. ⚡ Serverless and Autoscale

Let's compare two important operational models.

## 30.1 Serverless

Serverless is designed for workloads that do not need continuously provisioned throughput.

You pay for consumed request units and storage under the applicable model.

Example:

```text
Monday:
Very few requests.

Tuesday:
No requests.

Wednesday:
A small burst of requests.
```

This can be attractive for intermittent workloads.

## 30.2 Autoscale

Autoscale allows throughput to adjust within a configured maximum.

Example:

```text
Maximum throughput = 10,000 RU/s
```

The service adjusts capacity according to workload behavior.

## 30.3 When should you use each?

| Requirement | Suitable option |
|---|---|
| Rare or intermittent requests | Serverless |
| Predictable sustained workload | Provisioned |
| Variable workload with peaks | Autoscale |
| Development environment | Often serverless or emulator |

The correct choice depends on throughput, availability, workload patterns and pricing.

---

# 31. 🤖 Vector Search and AI Applications

Now let's connect Cosmos DB with modern AI systems.

Imagine you are building a chatbot that answers questions from your personal notes.

A normal database can store the notes.

But how can the application find notes that are semantically similar to a question?

This is where embeddings and vector search become useful.

## 31.1 What is an embedding?

An embedding is a numerical representation of information.

An AI model converts text into a vector.

Example:

```text
"How do databases store information?"
             |
             v
      Embedding Model
             |
             v
[0.12, 0.84, -0.31, 0.55, ...]
```

The numbers represent learned semantic features.

## 31.2 What is a vector?

A vector is an ordered collection of numbers.

Example:

```text
[0.12, 0.84, -0.31, 0.55]
```

The vector can represent text, images or other information depending on the embedding model.

## 31.3 What is vector similarity?

Vector similarity measures how close two vectors are according to a selected mathematical measure.

Common measures include:

- Cosine similarity.
- Euclidean distance.
- Dot product.

### Cosine similarity

Cosine similarity compares the angle between two vectors.

A larger cosine similarity generally indicates greater directional similarity.

### Euclidean distance

Euclidean distance measures the straight-line distance between vectors.

Smaller distance indicates greater closeness.

## 31.4 Vector search

Vector search finds stored vectors similar to a query vector.

Example:

```text
User asks:
"Explain database partitioning."

         |
         v
Create query embedding
         |
         v
Search stored embeddings
         |
         v
Retrieve similar documents
         |
         v
Send relevant context to AI model
```

## 31.5 What is RAG?

RAG means Retrieval-Augmented Generation.

It combines information retrieval with language-model generation.

A typical RAG workflow:

```text
DOCUMENTS
    |
    v
CHUNKING
    |
    v
EMBEDDINGS
    |
    v
VECTOR STORAGE
    |
    v
USER QUESTION
    |
    v
QUERY EMBEDDING
    |
    v
VECTOR SEARCH
    |
    v
RELEVANT DOCUMENTS
    |
    v
LLM
    |
    v
ANSWER
```

Cosmos DB supports vector-search capabilities for suitable configurations and APIs.

## 31.6 Hybrid search

Hybrid search combines multiple retrieval methods.

For example:

- Keyword search.
- Full-text search.
- Vector similarity search.

Why is this useful?

A user may search:

```text
"React authentication"
```

Keyword search finds documents containing those words.

Vector search may find conceptually similar documents using different wording.

Combining them can improve retrieval.

## 31.7 Important limitations

Vector search requires careful design.

You must consider:

- Embedding model.
- Vector dimensions.
- Similarity metric.
- Index configuration.
- Data freshness.
- Retrieval quality.
- RU consumption.
- Metadata filtering.

A vector database does not automatically produce accurate AI answers.

The quality of the embedding model and retrieval pipeline still matters.

---

# 32. 🌍 Geospatial and Advanced Queries

Cosmos DB supports geospatial operations for supported APIs and data types.

## 32.1 What is geospatial data?

Geospatial data represents information about geographical locations and shapes.

Examples:

- Latitude and longitude.
- Points.
- Lines.
- Polygons.

Example:

```json
{
  "id": "STORE#101",
  "name": "Store A",
  "location": {
    "type": "Point",
    "coordinates": [
      82.97,
      25.31
    ]
  }
}
```

Coordinates are commonly represented as:

```text
[longitude, latitude]
```

## 32.2 Geospatial queries

Possible applications:

- Find nearby stores.
- Find devices inside a geographical area.
- Track delivery locations.
- Identify locations within a service boundary.

## 32.3 Full-text search

Full-text search helps search textual content based on words and linguistic matching rather than only exact property equality.

It is useful for:

- Product descriptions.
- Articles.
- User-generated content.
- Document search.

Availability and behavior depend on the API and supported configuration.

---

# 33. 🔌 Azure Ecosystem Integrations

Cosmos DB becomes especially useful when combined with other Azure services.

## 33.1 Azure Functions

Azure Functions is a serverless compute service.

It executes code in response to triggers.

Example:

```text
Cosmos DB Change Feed
        |
        v
Azure Functions
        |
        v
Send Notification
```

## 33.2 Azure App Service

App Service hosts web applications and APIs.

Example:

```text
React Frontend
      |
      v
Azure App Service
      |
      v
Cosmos DB
```

## 33.3 Azure Kubernetes Service (AKS)

AKS is a managed Kubernetes service.

It can host containerized applications that communicate with Cosmos DB.

## 33.4 Azure Event Hubs

Event Hubs is a large-scale event-ingestion service.

It can collect events from applications and devices.

A pipeline may look like:

```text
IoT Devices
     |
     v
Event Hubs
     |
     v
Processing Service
     |
     v
Cosmos DB
```

## 33.5 Azure Data Factory

Azure Data Factory is a managed data integration service.

It helps move and transform data between supported systems.

## 33.6 Microsoft Fabric

Microsoft Fabric provides an integrated analytics platform.

Cosmos DB can integrate with Fabric-related analytics capabilities, allowing operational data to participate in analytical workflows.

## 33.7 Azure AI ecosystem

Cosmos DB can be used in AI application architectures for:

- User context.
- Conversation history.
- Document metadata.
- Vector retrieval.
- Application state.

---

# 34. 🐍 Python Implementation

Now let's write actual code.

We'll use:

**Azure Cosmos DB for NoSQL + Python SDK**

## 34.1 What is the Python SDK?

An SDK is a collection of libraries that allows an application to communicate with a service.

For Cosmos DB:

```bash
pip install azure-cosmos azure-identity
```

`azure-cosmos` provides Cosmos DB client functionality.

`azure-identity` provides Azure authentication mechanisms.

## 34.2 Configure authentication

For local development, use an appropriate Azure identity or credential.

For example:

```bash
az login
```

This authenticates through the Azure CLI.

For deployed applications, a managed identity is generally preferable where supported.

## 34.3 Connect to Cosmos DB

```python
from azure.cosmos import CosmosClient
from azure.identity import DefaultAzureCredential

ENDPOINT = "https://YOUR-ACCOUNT.documents.azure.com:443/"

credential = DefaultAzureCredential()

client = CosmosClient(
    ENDPOINT,
    credential=credential
)

print("Connected to Cosmos DB")
```

`DefaultAzureCredential` attempts supported authentication methods in an appropriate sequence.

The identity must have the necessary Cosmos DB data-plane permissions.

## 34.4 Get a database

```python
database = client.get_database_client(
    "StudentDB"
)
```

This retrieves a client for the database.

## 34.5 Get a container

```python
container = database.get_container_client(
    "Students"
)
```

## 34.6 Create a database and container

```python
from azure.cosmos import CosmosClient
from azure.identity import DefaultAzureCredential

client = CosmosClient(
    "https://YOUR-ACCOUNT.documents.azure.com:443/",
    credential=DefaultAzureCredential()
)

database = client.create_database_if_not_exists(
    id="StudentDB"
)

container = database.create_container_if_not_exists(
    id="Students",
    partition_key="/studentId"
)

print("Database and container ready")
```

The partition key is defined when the container is created.

## 34.7 Create an item

```python
student = {
    "id": "101",
    "studentId": "STUDENT#101",
    "name": "Aman",
    "branch": "CSE",
    "semester": 3
}

created = container.create_item(
    body=student
)

print(created)
```

## 34.8 Read an item

```python
student = container.read_item(
    item="101",
    partition_key="STUDENT#101"
)

print(student)
```

Notice that we provide both:

- Item ID.
- Partition-key value.

This is a point read.

## 34.9 Query items

```python
query = """
SELECT *
FROM c
WHERE c.branch = @branch
"""

items = container.query_items(
    query=query,
    parameters=[
        {
            "name": "@branch",
            "value": "CSE"
        }
    ],
    enable_cross_partition_query=True
)

for item in items:
    print(item)
```

## 34.10 Upsert an item

```python
student = {
    "id": "101",
    "studentId": "STUDENT#101",
    "name": "Aman Singh",
    "branch": "CSE",
    "semester": 4
}

container.upsert_item(
    body=student
)
```

If the item exists, it is replaced.

If it does not exist, it is created.

## 34.11 Replace an item

```python
student = container.read_item(
    item="101",
    partition_key="STUDENT#101"
)

student["semester"] = 5

updated = container.replace_item(
    item="101",
    body=student
)

print(updated)
```

## 34.12 Delete an item

```python
container.delete_item(
    item="101",
    partition_key="STUDENT#101"
)
```

## 34.13 Error handling

Production code should handle:

- Authentication failures.
- Permission errors.
- Resource-not-found errors.
- Throttling.
- Network failures.
- Invalid queries.
- Request timeouts.

Example:

```python
from azure.cosmos.exceptions import CosmosHttpResponseError

try:
    item = container.read_item(
        item="101",
        partition_key="STUDENT#101"
    )

    print(item)

except CosmosHttpResponseError as error:
    print("Cosmos DB request failed")
    print(error.status_code)
    print(error.message)
```

## 34.14 Understanding request charge

The SDK exposes response metadata and diagnostics that help investigate request cost.

Inspect the relevant response headers and diagnostics for your SDK version.

Do not assume every SDK method returns exactly the same metadata structure.

---

# 35. 🟨 Node.js Implementation

Cosmos DB also supports JavaScript and TypeScript applications.

## 35.1 Install the package

```bash
npm install @azure/cosmos
```

## 35.2 Connect to Cosmos DB

```javascript
import { CosmosClient } from "@azure/cosmos";

const client = new CosmosClient({
    endpoint: process.env.COSMOS_ENDPOINT,
    key: process.env.COSMOS_KEY
});
```

For production, prefer supported identity-based authentication instead of embedding account keys.

## 35.3 Get database and container

```javascript
const database = client.database("StudentDB");

const container = database.container("Students");
```

## 35.4 Create an item

```javascript
const student = {
    id: "101",
    studentId: "STUDENT#101",
    name: "Aman",
    branch: "CSE"
};

const result = await container.items.create(student);

console.log(result.resource);
```

## 35.5 Read an item

```javascript
const { resource } = await container
    .item("101", "STUDENT#101")
    .read();

console.log(resource);
```

## 35.6 Query items

```javascript
const querySpec = {
    query: `
        SELECT *
        FROM c
        WHERE c.branch = @branch
    `,
    parameters: [
        {
            name: "@branch",
            value: "CSE"
        }
    ]
};

const { resources } = await container.items
    .query(querySpec)
    .fetchAll();

console.log(resources);
```

### Important

The JavaScript SDK's query iterator can support paginated processing.

For large result sets, avoid blindly loading everything into memory with `fetchAll()`.

---

# 36. 🏢 Real-World Industry Applications

Let's understand where Cosmos DB can be useful.

## 36.1 E-commerce

Store:

- Customer profiles.
- Shopping carts.
- Product metadata.
- Orders.
- Application state.

## 36.2 Gaming

Store:

- Player profiles.
- Game state.
- Preferences.
- Session information.
- Leaderboard-related data.

High-volume leaderboard designs still need careful partitioning and aggregation.

## 36.3 Internet of Things

IoT devices generate large amounts of data.

Examples:

- Temperature readings.
- Device status.
- Sensor information.
- Equipment metadata.

Cosmos DB can store operational device information.

For large-scale analytical time-series processing, additional services may be appropriate.

## 36.4 Social media

Possible use cases:

- User profiles.
- Comments.
- User preferences.
- Activity records.
- Relationships through appropriate models.

## 36.5 Personalization systems

An application can store:

- User interests.
- Preferences.
- Recent interactions.
- Recommendation context.

AI services can use this information to generate personalized experiences.

## 36.6 AI assistants

A conversational application may store:

- Conversation metadata.
- User settings.
- Message records.
- Document references.
- Embeddings.
- Agent execution state.

This makes Cosmos DB relevant to modern AI application architectures.

---

# 37. 💰 Pricing and Cost Optimization

Cosmos DB costs depend on several factors.

Important cost components include:

- Provisioned throughput.
- Consumed request units.
- Storage.
- Regional replication.
- Backup storage.
- Networking.
- Additional services.

## 37.1 Provisioned throughput cost

You pay for configured throughput according to the pricing model.

This is useful for predictable workloads.

## 37.2 Serverless cost

You pay for consumed operations and storage under the serverless model.

This can be attractive for intermittent workloads.

## 37.3 Autoscale cost

Autoscale charges depend on its configured maximum and consumption model.

## 37.4 Multi-region cost

Adding Regions can increase costs because data is replicated and resources operate across multiple geographical locations.

## 37.5 Storage cost

Stored data and index storage contribute to the overall cost.

## 37.6 Cost optimization

1. Select an appropriate partition key.
2. Avoid unnecessary cross-partition queries.
3. Review indexing policies.
4. Reduce unnecessary document size.
5. Use patch operations where appropriate.
6. Measure actual RU consumption.
7. Choose a suitable throughput model.
8. Avoid unnecessary Regions.
9. Monitor backup costs.
10. Inspect expensive queries.

### One important warning

A low RU query is not automatically a good business operation.

Correctness, availability and security remain more important than saving a few request units.

---

# 38. ⚖️ Advantages and Limitations

## Advantages

### 1. Global distribution

Data can be replicated across multiple Azure Regions.

### 2. Multiple APIs

Supports different application data models and compatibility options.

### 3. Horizontal scalability

Data and throughput can scale across distributed infrastructure.

### 4. Configurable consistency

Offers five consistency levels for supported APIs.

### 5. Automatic indexing

Reduces manual indexing work for many document workloads.

### 6. Managed infrastructure

Reduces database infrastructure maintenance.

### 7. Event-driven integration

Change Feed supports downstream processing.

### 8. Flexible documents

JSON documents can evolve without requiring a rigid relational schema.

### 9. AI integration

Supports vector-search scenarios and AI application architectures.

## Limitations

### 1. Partition-key design is critical

Poor partitioning can cause hot partitions and inefficient queries.

### 2. RU complexity

Developers must understand request-unit consumption.

### 3. Cost management

Multi-region distribution, throughput and indexing can become expensive.

### 4. Transaction scope

For the NoSQL API, transactional batches are limited to one logical partition.

### 5. API differences

Not every API supports the same features or query behavior.

### 6. Not a universal relational replacement

Applications requiring complex relational joins and traditional relational modeling may be better suited to PostgreSQL or SQL Server.

### 7. Distributed-system complexity

Global writes, replication and conflict resolution require careful design.

---

# 39. 🆚 Cosmos DB vs DynamoDB

We just completed DynamoDB, so this comparison is important.

| Feature | Azure Cosmos DB | Amazon DynamoDB |
|---|---|---|
| Cloud provider | Microsoft Azure | AWS |
| Main model | Multiple APIs and models | Key-value/document |
| Primary document format | JSON | Attribute-based document model |
| Capacity model | RU/s | RCU/WCU or RRU/WRU |
| Partitioning | Partition-key based | Partition-key based |
| Global distribution | Multi-region replication | Global tables |
| Consistency | Five levels for supported APIs | Strong/eventual regional read options and global-table consistency modes |
| Query | SQL-like NoSQL query language | Key-based API, PartiQL |
| Indexing | Automatic indexing policies | GSIs and LSIs |
| Event integration | Change Feed | DynamoDB Streams |
| Serverless option | Yes | Managed on-demand mode |
| AI/vector capabilities | Supported in appropriate configurations | Different integration and architecture options |

### When should you choose Cosmos DB?

When:

- You are building on Azure.
- Global distribution is important.
- You want configurable consistency.
- Your workload fits its document or other supported APIs.
- You need Azure-native integration.

### When should you choose DynamoDB?

When:

- You are building on AWS.
- Your application is strongly key-driven.
- You want AWS-native serverless database infrastructure.
- Your access patterns fit DynamoDB's model.

Neither is universally superior.

The correct choice depends on workload requirements and cloud architecture.

---

# 40. 🆚 Cosmos DB vs MongoDB

| Feature | Cosmos DB | MongoDB |
|---|---|---|
| Provider | Microsoft Azure | MongoDB ecosystem |
| Document model | JSON-oriented | BSON document model |
| Query interface | Cosmos DB SQL-like language for NoSQL | MongoDB query language |
| Distribution | Managed Azure architecture | Replica sets and sharding |
| Global deployment | Managed multi-region features | Atlas and self-managed deployment options |
| Indexing | Automatic indexing policies | Configurable indexes |
| Deployment | Azure managed service | Atlas or self-managed |

MongoDB may be more suitable when its native query ecosystem and deployment flexibility are important.

Cosmos DB may be more suitable when Azure-native global distribution and managed integration are priorities.

---

# 41. 🆚 Cosmos DB vs PostgreSQL

| Feature | Cosmos DB for NoSQL | PostgreSQL |
|---|---|---|
| Model | Document-oriented | Relational |
| Data representation | JSON documents | Tables and rows |
| JOIN | Nested-document JOIN operations | Relational JOIN |
| Schema | Flexible | Structured with JSON support |
| Query | Cosmos DB SQL-like language | SQL |
| Transactions | Logical-partition transactional scope | Relational transaction capabilities |
| Scaling | Managed distributed partitioning | Multiple scaling and deployment approaches |

Choose PostgreSQL when relational integrity, complex joins and flexible SQL queries are central.

Choose Cosmos DB for NoSQL when globally distributed document access and managed horizontal scaling are central.

---

# 42. 🛒 Complete Practical Project: Global E-Commerce Backend

Now we combine everything.

We will design an e-commerce application.

The system must support:

1. User profiles.
2. Shopping carts.
3. Products.
4. Orders.
5. Order history.
6. Notifications.
7. Global access.
8. Monitoring.
9. Backup and recovery.

## 42.1 Architecture

```text
              👤 CUSTOMER
                   |
                   v
             REACT FRONTEND
                   |
                   v
             FASTAPI BACKEND
                   |
                   v
           COSMOS DB SDK
                   |
                   v
             AZURE COSMOS DB
                   |
        +----------+----------+
        |          |          |
        v          v          v
      USERS      ORDERS     PRODUCTS
        |          |          |
        +----------+----------+
                   |
                   v
               CHANGE FEED
                   |
                   v
             AZURE FUNCTIONS
                   |
          +--------+--------+
          |                 |
          v                 v
       EMAIL             ANALYTICS
```

## 42.2 Database design

Account:

```text
CommerceAccount
```

Database:

```text
CommerceDB
```

Containers:

```text
Users
Products
Orders
```

## 42.3 Users container

Partition key:

```text
/userId
```

Document:

```json
{
  "id": "U101",
  "userId": "U101",
  "name": "Aman",
  "email": "aman@example.com",
  "city": "Varanasi"
}
```

## 42.4 Products container

Partition key:

```text
/categoryId
```

Document:

```json
{
  "id": "P101",
  "categoryId": "ELECTRONICS",
  "name": "Laptop",
  "price": 55000,
  "stock": 10
}
```

This design supports category-based access.

However, a category with an extremely large or highly concentrated workload could become a hot partition. Production designs should evaluate the actual distribution.

## 42.5 Orders container

Partition key:

```text
/customerId
```

Document:

```json
{
  "id": "O101",
  "customerId": "U101",
  "status": "PENDING",
  "amount": 55000,
  "createdAt": "2026-12-21T10:00:00Z",
  "items": [
    {
      "productId": "P101",
      "quantity": 1,
      "priceAtPurchase": 55000
    }
  ]
}
```

This allows customer-specific order access.

## 42.6 Create order

The backend should:

1. Authenticate the customer.
2. Validate the cart.
3. Verify product information.
4. Validate inventory.
5. Calculate the amount.
6. Create the order.
7. Record the result.
8. Trigger downstream processing.

## 42.7 Event processing

When a new order is created:

```text
Order Created
      |
      v
Cosmos DB Change Feed
      |
      v
Azure Function
      |
      +----> Send confirmation
      |
      +----> Update analytics
      |
      +----> Notify inventory service
```

## 42.8 Global distribution

Configure supported Azure Regions according to the customer base.

Define:

- Preferred read Regions.
- Write strategy.
- Consistency level.
- Failover configuration.
- Conflict-resolution strategy.

## 42.9 Security

Use:

- Microsoft Entra ID.
- Managed identities.
- RBAC.
- Private endpoints where required.
- TLS.
- Secure secret management.

## 42.10 Reliability

Configure:

- Appropriate backup mode.
- Point-in-time restore.
- Monitoring.
- Alerting.
- Retry policies.
- Idempotent event processing.

### Project completion criteria

Your application should demonstrate:

- Database and container creation.
- Appropriate partition-key selection.
- CRUD operations.
- Parameterized queries.
- Indexing awareness.
- RU monitoring.
- Error handling.
- Change Feed integration.
- Secure authentication.
- Backup and recovery planning.

---

# 43. 🚨 Common Engineering Mistakes

Let's save ourselves from production headaches.

### Mistake 1: Choosing a random partition key

**Problem:** Uneven distribution and hot partitions.

**Solution:** Analyze access patterns, cardinality and workload distribution.

### Mistake 2: Ignoring RU consumption

**Problem:** Expensive queries and unexpected throttling.

**Solution:** Measure actual request charges.

### Mistake 3: Using cross-partition queries unnecessarily

**Problem:** More partitions may need to participate.

**Solution:** Include partition-key filters when appropriate.

### Mistake 4: Creating huge documents

**Problem:** Larger reads and writes consume more resources.

**Solution:** Keep documents appropriately sized and separate independently managed data.

### Mistake 5: Assuming global replication means immediate synchronization

**Problem:** Different Regions can temporarily observe different versions depending on consistency configuration.

**Solution:** Choose a consistency level based on business requirements.

### Mistake 6: Ignoring transaction boundaries

**Problem:** Related operations may not be atomic across different logical partitions.

**Solution:** Design transaction-related records around a suitable partition key or use a distributed workflow pattern.

### Mistake 7: Ignoring indexing policies

**Problem:** Unnecessary indexing increases storage and write overhead.

**Solution:** Review indexed paths based on actual queries.

### Mistake 8: Exposing account keys

**Problem:** Unauthorized users may access database resources.

**Solution:** Use managed identity and least-privilege authorization.

### Mistake 9: Assuming Change Feed consumers process every event exactly once

**Problem:** Retries can produce repeated processing.

**Solution:** Implement idempotent consumers.

### Mistake 10: Treating Cosmos DB as a universal database

**Problem:** Relational workloads may become unnecessarily complicated.

**Solution:** Choose the database based on actual application requirements.

---

# 44. 🎤 Interview Preparation

Let's check whether we understand the concepts.

## Beginner Questions

**Q1. What is Azure Cosmos DB?**

A fully managed, globally distributed database service provided by Microsoft Azure.

**Q2. What is a container?**

A distributed storage and throughput unit containing items.

**Q3. What is an item?**

An individual JSON document in a NoSQL container.

**Q4. What is a partition key?**

A property used to distribute and locate data.

**Q5. What is a logical partition?**

A group of items sharing the same partition-key value.

**Q6. What is a physical partition?**

An underlying storage and throughput allocation managed by Cosmos DB.

**Q7. What is RU/s?**

Request Units per second, a measure of configured database throughput.

**Q8. What is a Cosmos DB API?**

An interface that allows applications to access Cosmos DB through a particular data model and query protocol.

## Intermediate Questions

**Q9. What is horizontal scaling?**

Increasing system capacity by distributing workload across multiple resources.

**Q10. What is automatic indexing?**

A feature that maintains indexes based on the container's indexing policy.

**Q11. What is a hot partition?**

A logical partition receiving disproportionately high traffic.

**Q12. What is Change Feed?**

A feature that exposes item changes for downstream processing.

**Q13. What is TTL?**

A feature that automatically removes expired items.

**Q14. What is session consistency?**

A consistency model that provides useful session-level guarantees such as read-your-writes.

**Q15. What is a cross-partition query?**

A query that accesses multiple partitions.

## Advanced Questions

**Q16. What are the five consistency levels?**

Strong, Bounded Staleness, Session, Consistent Prefix and Eventual.

**Q17. Why is partition-key design important?**

It affects data distribution, request distribution, query routing and transaction boundaries.

**Q18. What is a Request Unit?**

A normalized measure of the resources consumed by a database operation.

**Q19. What is the purpose of transactional batch?**

It executes multiple operations atomically when they share the same partition-key value.

**Q20. What is a Change Feed Processor lease?**

A coordination record used to distribute processing ownership and track progress.

**Q21. What is idempotency?**

A property where repeating an operation does not produce unintended additional effects.

**Q22. What is multi-region write?**

A configuration allowing supported write operations in multiple Regions.

**Q23. What is conflict resolution?**

A mechanism for deciding how concurrent conflicting writes should be handled.

**Q24. What is a vector embedding?**

A numerical representation of information generated by an embedding model.

**Q25. Why use Cosmos DB in an AI application?**

It can store operational documents, metadata, application state and vector-search information in suitable architectures.

---

# 45. 🧪 Hands-On Engineering Challenges

Time to test our understanding. 😭😂

## Challenge 1 — Student Database

Create:

```text
Database: StudentDB
Container: Students
Partition key: /studentId
```

Requirements:

- Insert five students.
- Retrieve one student.
- Update a semester.
- Delete a student.

**Concepts:** Resource hierarchy and CRUD.

## Challenge 2 — Student Examination Records

Create:

```text
Container: ExamResults
Partition key: /studentId
```

Requirements:

- Store subject-wise marks.
- Retrieve all records for one student.
- Query students with marks above a specified value.
- Compare query charges.

**Concepts:** Documents, queries and partitioning.

## Challenge 3 — Product Catalogue

Create:

```text
Container: Products
Partition key: /categoryId
```

Requirements:

- Insert products.
- Query by category.
- Sort results.
- Create an appropriate indexing policy.
- Measure RU consumption.

**Concepts:** Query optimization and indexing.

## Challenge 4 — Session Expiration

Requirements:

- Create session records.
- Configure TTL.
- Set different expiration durations.
- Validate expiry in application logic.

**Concepts:** TTL and temporary data.

## Challenge 5 — Change Feed

Requirements:

- Create an orders container.
- Enable a Change Feed consumer.
- Detect new orders.
- Send a notification.
- Prevent duplicate notifications.

**Concepts:** Event-driven architecture and idempotency.

## Challenge 6 — Global Application

Requirements:

- Design a multi-region account.
- Select a consistency level.
- Explain regional routing.
- Design conflict handling.
- Define failover requirements.

**Concepts:** Global distribution.

## Challenge 7 — RU Optimization

Requirements:

- Create a test dataset.
- Execute a point read.
- Execute a partition-scoped query.
- Execute a cross-partition query.
- Compare request charges.
- Explain why the results differ.

**Concepts:** Request units and performance.

## Challenge 8 — Mini RAG System

Requirements:

- Store documents.
- Generate embeddings.
- Store vectors.
- Configure vector indexing.
- Retrieve similar documents.
- Pass retrieved context to an AI model.

**Concepts:** Vector search and retrieval-augmented generation.

---

# 46. 📖 Complete Glossary

| Term | Meaning |
|---|---|
| Azure Cosmos DB | Microsoft's managed distributed database service |
| NoSQL | Database family not restricted to relational models |
| DBMS | Database Management System |
| Database | Organized information storage |
| Account | Top-level Cosmos DB resource |
| Database resource | Logical container for database containers |
| Container | Distributed storage and throughput unit |
| Item | Individual document |
| Property | Attribute inside a document |
| JSON | JavaScript Object Notation |
| Schema flexibility | Ability to store documents with varying non-key properties |
| API | Application Programming Interface |
| SDK | Software Development Kit |
| Region | Geographical cloud infrastructure area |
| Availability Zone | Isolated infrastructure location within a Region |
| Replication | Maintaining multiple data copies |
| Replica | One copy of data |
| Partition key | Property used to distribute data |
| Logical partition | Items sharing one partition-key value |
| Physical partition | Managed underlying storage allocation |
| Cardinality | Number of distinct values |
| Hot partition | Partition receiving excessive workload |
| Horizontal scaling | Increasing capacity across multiple resources |
| CRUD | Create, Read, Update, Delete |
| SQL-like query | Query language resembling SQL |
| Index | Data structure used to improve retrieval |
| Indexing policy | Rules defining which properties are indexed |
| Range index | Index supporting range-based operations |
| Composite index | Index involving multiple properties |
| Spatial index | Index for geographical data |
| Vector index | Index for vector similarity search |
| RU | Request Unit |
| RU/s | Request Units per second |
| Throughput | Rate of database work supported |
| Autoscale | Automatically adjusting throughput |
| Serverless | Consumption-based managed operating model |
| Consistency | Guarantees about what data reads can observe |
| Strong consistency | Reads observe the latest committed value |
| Bounded Staleness | Reads remain within a configured freshness bound |
| Session consistency | Session-level read and write guarantees |
| Consistent Prefix | Preserves write ordering |
| Eventual consistency | Replicas eventually converge |
| Multi-region writes | Accepting writes in multiple Regions |
| Conflict resolution | Handling concurrent conflicting changes |
| ACID | Atomicity, Consistency, Isolation, Durability |
| Transactional Batch | Atomic group of operations sharing a partition key |
| Change Feed | Record of changes in a container |
| Lease | Coordination record for processing ownership |
| Checkpoint | Saved processing progress |
| Idempotency | Repeated operation causes no unintended duplicate effect |
| TTL | Time to Live |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| RBAC | Role-Based Access Control |
| Managed Identity | Azure-managed application identity |
| Microsoft Entra ID | Microsoft's identity platform |
| TLS | Transport Layer Security |
| Private Endpoint | Private network connection to an Azure service |
| Azure Monitor | Azure monitoring platform |
| Throttling | Limiting requests when throughput constraints are reached |
| RAG | Retrieval-Augmented Generation |
| Embedding | Numerical representation of information |
| Vector | Ordered collection of numbers |
| Vector Search | Similarity-based vector retrieval |
| Cosine Similarity | Similarity measure based on vector angle |
| Euclidean Distance | Straight-line distance between vectors |
| Geospatial Data | Information about geographical locations |
| Event-driven Architecture | Architecture based on events |
| Azure Functions | Serverless compute service |
| Azure App Service | Managed application hosting service |
| AKS | Azure Kubernetes Service |
| Event Hubs | Azure event-ingestion service |
| Data Factory | Azure data integration service |
| Failover | Switching operations to another available resource or Region |
| Denormalization | Intentional duplication of data |
| Access Pattern | A defined way an application reads or writes data |
| Saga | Distributed workflow pattern using local transactions and compensating actions |

---

# 47. ✅ Final Knowledge Checklist

Before marking Cosmos DB complete, make sure you can explain the following without reading the definitions.

## Foundations

- [ ] Explain Azure Cosmos DB.
- [ ] Explain why distributed databases are needed.
- [ ] Explain NoSQL data models.
- [ ] Explain document databases.
- [ ] Explain Azure Regions and Availability Zones.
- [ ] Explain the Cosmos DB resource hierarchy.

## APIs and Architecture

- [ ] Explain the NoSQL API.
- [ ] Explain the MongoDB API.
- [ ] Explain the Cassandra API.
- [ ] Explain the Gremlin API.
- [ ] Explain the Table API.
- [ ] Explain the PostgreSQL offering's different model.
- [ ] Explain logical and physical partitions.
- [ ] Explain replication.
- [ ] Explain horizontal scaling.

## Data Modeling

- [ ] Design JSON documents.
- [ ] Explain IDs and partition keys.
- [ ] Choose a suitable partition key.
- [ ] Identify hot partitions.
- [ ] Explain denormalization.
- [ ] Understand access patterns.
- [ ] Understand transaction boundaries.

## Querying and Performance

- [ ] Perform CRUD operations.
- [ ] Write SELECT queries.
- [ ] Use WHERE and ORDER BY.
- [ ] Understand array queries.
- [ ] Understand indexing policies.
- [ ] Explain composite indexes.
- [ ] Explain vector indexes.
- [ ] Understand cross-partition queries.
- [ ] Explain RU/s.
- [ ] Measure request consumption.
- [ ] Troubleshoot throttling.

## Distributed Systems

- [ ] Explain all five consistency levels.
- [ ] Explain global distribution.
- [ ] Explain multi-region writes.
- [ ] Explain conflict resolution.
- [ ] Explain ACID.
- [ ] Explain transactional batch.
- [ ] Explain Change Feed.
- [ ] Explain idempotency.
- [ ] Explain TTL.
- [ ] Explain backup and recovery.

## Security and Operations

- [ ] Explain Microsoft Entra ID.
- [ ] Explain Managed Identity.
- [ ] Explain RBAC.
- [ ] Explain encryption.
- [ ] Explain Private Endpoints.
- [ ] Explain Azure Monitor.
- [ ] Understand backup tiers.
- [ ] Explain RPO and RTO.
- [ ] Understand cost optimization.

## Implementation

- [ ] Connect using Python.
- [ ] Connect using Node.js.
- [ ] Create a database.
- [ ] Create a container.
- [ ] Insert documents.
- [ ] Read documents.
- [ ] Update documents.
- [ ] Delete documents.
- [ ] Execute parameterized queries.
- [ ] Handle errors.
- [ ] Build a Change Feed consumer.
- [ ] Understand vector retrieval.

---

# 🏁 FINAL MISSION — THINK LIKE A DATABASE ENGINEER

Let's finish with one important distinction.

A beginner knows how to execute:

```python
container.create_item(body=item)
```

A developer understands how to build an application using Cosmos DB.

But a database engineer asks deeper questions:

- Why did we select this partition key?
- How will the data distribute as the application grows?
- Will one logical partition become hot?
- How many RU/s will this operation consume?
- Does the query require cross-partition execution?
- Is the indexing policy appropriate?
- What consistency does the business require?
- Can related operations participate in one transaction?
- What happens if two Regions update the same item?
- Can the Change Feed consumer safely process duplicate events?
- What happens if an entire Region becomes unavailable?
- How much will the architecture cost at ten million users?

That is the mindset we are building.

🦚 **A little reminder before we close:**

Don't let technical terminology scare you.

A logical partition is simply a way of grouping related data.

A physical partition is an underlying storage allocation.

An RU is a measurement of database work.

A consistency level defines what a reader is allowed to observe.

A Change Feed tells other parts of your application that something changed.

And a vector is just an ordered collection of numbers that can help an AI system understand similarity.

See? Even the scary-looking concepts become manageable when we break them down. 😄

But don't stop at reading.

Write the code. Run the queries. Observe the request charges. Change the partition key in a test design. Trigger errors. Investigate them.

**Understanding comes from connecting the concept to the behavior of a real system.**

---

## 🎓 TECHNOLOGY COMPLETION STATUS

**Tier C — Technology 10/12**

**Azure Cosmos DB — Complete Conceptual Study**

Next in the fixed sequence:

**Technology 11/12 — Amazon Neptune.**
