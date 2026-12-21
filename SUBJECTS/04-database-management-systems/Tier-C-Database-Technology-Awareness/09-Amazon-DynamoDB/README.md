# 🟠 Amazon DynamoDB
## Complete Technology Study — Tier C | Technology 09/12

> 🧠 **Our mission:** Understand Amazon DynamoDB from the ground up. Not just memorize definitions. Understand how it stores data, how it finds data, how it scales, how applications communicate with it, and how engineers design reliable systems around it.
>
> 🦚 A database is not just a place where data sleeps. It's a system that must remember things, find them quickly, protect them, and survive when millions of people suddenly arrive asking questions.

---

# 🗺️ TABLE OF CONTENTS

1. What is Amazon DynamoDB?
2. Why was DynamoDB created?
3. Database fundamentals you must understand first
4. NoSQL databases and their different models
5. DynamoDB's architecture
6. AWS fundamentals: Regions, Availability Zones and accounts
7. Tables, items and attributes
8. Primary keys: partition keys and sort keys
9. How DynamoDB distributes data internally
10. Partition-key design and hot partitions
11. Data modeling: designing around access patterns
12. Single-table and multi-table design
13. CRUD operations
14. Query, Scan and GetItem
15. Conditional operations and expressions
16. Data types and document structures
17. Secondary indexes: GSI and LSI
18. Query pagination
19. Read consistency
20. Transactions and ACID properties
21. Capacity modes and scaling
22. DynamoDB performance engineering
23. DynamoDB Accelerator (DAX)
24. DynamoDB Streams and change data capture
25. Global tables and multi-Region architecture
26. Time to Live (TTL)
27. Backup, restore and disaster recovery
28. Security and access management
29. Encryption and network security
30. PartiQL
31. DynamoDB integrations and application development
32. Python implementation using Boto3
33. Node.js implementation
34. DynamoDB in real-world industry systems
35. Pricing and cost optimization
36. Monitoring and troubleshooting
37. Advantages and limitations
38. DynamoDB vs other databases
39. When should you use DynamoDB?
40. Complete practical project: E-commerce backend
41. Common engineering mistakes
42. Interview preparation
43. Hands-on engineering challenges
44. Complete glossary
45. Final knowledge checklist

---

# 1. 🟠 What Is Amazon DynamoDB?

Let's begin with the simplest possible explanation.

Imagine you own an online shopping application.

Thousands of people are using it:

- One person is adding a product to their cart.
- Another is checking their order.
- Someone else is updating their profile.
- Another customer is placing an order.
- A million other users are doing similar activities.

Your application needs a database that can respond to these requests quickly.

This is where **Amazon DynamoDB** enters the picture.

### Definition

Amazon DynamoDB is a fully managed, serverless, distributed NoSQL database service provided by Amazon Web Services (AWS).

It is designed to provide:

- Low-latency data access.
- Automatic scaling.
- High availability.
- Flexible data models.
- Managed infrastructure.
- Reliable data storage.

Let's understand every important word.

### What does fully managed mean?

In a traditional database deployment, engineers may need to:

1. Install database software.
2. Configure database servers.
3. Manage storage.
4. Monitor memory and CPU.
5. Configure replication.
6. Handle software updates.
7. Manage backups.
8. Maintain infrastructure.

DynamoDB handles much of this infrastructure management for you.

You concentrate on your application and data model instead of manually maintaining database servers.

### What does serverless mean?

Serverless does not mean that physical servers do not exist.

Of course they exist! Data does not magically float around in the clouds. ☁️😂

It means AWS manages the underlying infrastructure, and you interact with the database through managed service interfaces.

You do not manage the database machines yourself.

### What does distributed mean?

A distributed system uses multiple computers or storage components to work together as one service.

Imagine a school library with several storage rooms.

Instead of keeping every book in one cupboard, books are distributed among multiple rooms.

When someone requests a particular book, the library system knows where to find it.

DynamoDB similarly distributes data across its underlying infrastructure.

### What is low latency?

Latency means the time taken to complete an operation.

If your application asks:

```text
Find the shopping cart of user U101.
```

And the database responds very quickly, it has low latency.

DynamoDB is designed for consistent, single-digit millisecond performance for many supported operational workloads.

**Remember:** Low latency is not identical to high throughput.

- Latency: How long does one request take?
- Throughput: How many requests can the system process over time?

A database can have low latency but insufficient total throughput for a massive workload.

### What is DynamoDB mainly used for?

Examples include:

- Shopping carts.
- User profiles.
- Gaming leaderboards.
- Session storage.
- IoT device information.
- Order management.
- Event-driven applications.
- Real-time application state.
- High-scale key-value workloads.

---

# 2. 🕰️ Why Was DynamoDB Created?

To understand DynamoDB, we should understand the problem it was designed to address.

Imagine an e-commerce website that becomes extremely popular during a major sale.

On an ordinary day:

```text
1,000 requests per second
```

During a major sale:

```text
100,000 requests per second
```

The traditional database may struggle if its infrastructure cannot scale quickly enough.

This creates problems:

- Slow queries.
- Increased response times.
- Connection exhaustion.
- Database overload.
- Failed transactions.
- Poor customer experience.

Engineers need a system that can distribute workloads and scale without requiring them to manually manage every database server.

Amazon DynamoDB was introduced in 2012 as a managed NoSQL database service.

It evolved from the engineering lessons of large-scale distributed systems, including Amazon's earlier Dynamo architecture.

### The important distinction

The original Dynamo paper described a distributed key-value storage design.

Amazon DynamoDB is a managed AWS database service.

They are related historically, but they are not the same product.

### What problem does DynamoDB solve?

It is particularly useful when:

1. Applications have large numbers of small data operations.
2. Access patterns are predictable.
3. Response time must remain consistently low.
4. Data volume can grow substantially.
5. Infrastructure management should remain minimal.

---

# 3. 🧱 Database Fundamentals Before DynamoDB

Before entering the DynamoDB architecture, let's make sure our foundation is strong.

## 3.1 What is a database?

A database is an organized system for storing, retrieving and managing information.

Example:

```text
Student Database

StudentID | Name  | Branch | Semester
-------------------------------------
101       | Aman  | CSE    | 3
102       | Rahul | ECE    | 4
103       | Priya | IT     | 2
```

A database allows an application to perform operations such as:

- Insert new information.
- Retrieve existing information.
- Modify information.
- Delete information.

These are commonly called CRUD operations.

## 3.2 What is a DBMS?

DBMS stands for Database Management System.

It is software that manages databases.

Examples:

- PostgreSQL.
- MySQL.
- SQLite.
- MongoDB.
- Amazon DynamoDB.

A DBMS manages how data is stored, retrieved, updated and protected.

## 3.3 SQL databases

SQL databases commonly organize information into tables with rows and columns.

Example:

**Students**

| StudentID | Name | Branch |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |

**Courses**

| CourseID | CourseName |
|---|---|
| C01 | Data Structures |
| C02 | Operating Systems |

SQL databases can use relationships between tables.

For example:

```sql
SELECT Students.Name, Courses.CourseName
FROM Students
JOIN Enrollments
ON Students.StudentID = Enrollments.StudentID
JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;
```

The JOIN operation combines related records.

DynamoDB does not provide a traditional relational JOIN operator.

This difference is extremely important.

## 3.4 OLTP

OLTP means Online Transaction Processing.

It describes systems that handle everyday application transactions.

Examples:

- Adding products to a shopping cart.
- Updating an account balance.
- Creating an order.
- Recording a payment.
- Updating a user's profile.

OLTP workloads typically involve frequent small reads and writes.

DynamoDB is primarily designed for operational application workloads.

## 3.5 OLAP

OLAP means Online Analytical Processing.

It describes workloads that analyze large amounts of data.

Examples:

- Calculating annual sales.
- Analyzing customer behavior.
- Generating business reports.
- Comparing monthly revenue.

DynamoDB is not a general-purpose analytical warehouse.

For large-scale analytics, data is commonly exported or streamed into services such as Amazon S3 and Amazon Redshift.

---

# 4. 🌳 Understanding NoSQL Databases

NoSQL is commonly expanded as "Not Only SQL."

It refers to database systems that do not depend exclusively on the traditional relational table model.

NoSQL databases are not all identical.

There are several major categories.

## 4.1 Key-value databases

A key-value database stores information using a key and its associated value.

Think of a dictionary.

```text
Key              Value
----------------------------------
user:101         Aman
user:102         Rahul
user:103         Priya
```

You provide a key and retrieve the corresponding value.

Example:

```text
GET user:101
```

Result:

```text
Aman
```

This is useful when the application already knows the identifier of the required information.

DynamoDB supports key-value data access.

## 4.2 Document databases

Document databases store structured documents.

Example:

```json
{
  "userId": "U101",
  "name": "Aman",
  "department": "CSE",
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

Notice something interesting.

The document contains:

- Strings.
- Arrays.
- Nested objects.
- Multiple attributes.

DynamoDB supports document-style attributes through its Map and List data types.

## 4.3 Wide-column databases

Wide-column databases organize data using rows and flexible columns.

They are designed for particular distributed storage and query patterns.

Examples include Apache Cassandra and HBase.

DynamoDB is not a traditional wide-column database.

## 4.4 Graph databases

Graph databases represent information as:

- Nodes.
- Relationships.
- Properties.

Example:

```text
Aman ---- FRIEND_OF ---- Rahul
Rahul --- STUDIES_WITH -- Priya
```

They are useful for relationship-heavy queries.

A dedicated graph database such as Neo4j is often more suitable for complex graph traversal.

### Important conclusion

DynamoDB supports key-value and document data models.

It does not become a relational database merely because its data is displayed in a table.

---

# 5. 🏗️ DynamoDB Architecture

Now let's enter the interesting part.

How does DynamoDB actually work?

First, understand that AWS manages its internal physical infrastructure.

You interact with the service through API operations.

A simplified architecture looks like this:

```text
                👤 USER
                   |
                   v
            🌐 APPLICATION
                   |
                   v
             🔌 AWS SDK/API
                   |
                   v
          🟠 AMAZON DYNAMODB
                   |
          +--------+--------+
          |                 |
          v                 v
     KEY PROCESSING     REQUEST HANDLING
          |                 |
          +--------+--------+
                   |
                   v
          DISTRIBUTED STORAGE
                   |
          +--------+--------+
          |        |        |
          v        v        v
       Partition Partition Partition
          A        B        C
          |        |        |
          +--------+--------+
                   |
                   v
             DATA REPLICATION
```

This is a conceptual diagram, not a complete representation of AWS's proprietary internal implementation.

Let's understand its components.

## 5.1 Application layer

This is the software communicating with DynamoDB.

For example:

- React frontend.
- FastAPI backend.
- Node.js server.
- Python application.
- Mobile application.

A frontend normally should not receive unrestricted database credentials.

Instead:

```text
React App
    |
    v
FastAPI Backend
    |
    v
DynamoDB
```

The backend authenticates users, validates requests and accesses the database using an appropriate AWS identity.

## 5.2 AWS SDK

SDK stands for Software Development Kit.

An SDK provides ready-made programming interfaces for communicating with a service.

Instead of manually constructing every HTTP request, you use programming methods.

For Python:

```python
import boto3

dynamodb = boto3.resource("dynamodb")
```

For JavaScript:

```javascript
import { DynamoDBClient } from "@aws-sdk/client-dynamodb";

const client = new DynamoDBClient({
    region: "ap-south-1"
});
```

## 5.3 Request processing

Your application sends an operation such as:

```text
GetItem
```

DynamoDB processes the request using the supplied key.

The database determines where the requested item belongs and retrieves it.

## 5.4 Distributed storage

DynamoDB stores data across internal storage partitions.

A partition is an allocation of storage within the distributed database infrastructure.

You do not manually create or maintain physical partitions.

DynamoDB manages their allocation and distribution.

## 5.5 Replication

Replication means maintaining additional copies of data to improve durability and availability.

DynamoDB automatically replicates data across multiple Availability Zones within an AWS Region.

An Availability Zone is an isolated infrastructure location inside an AWS Region.

Replication helps protect against infrastructure failures.

It does not mean that every possible application-level error is automatically prevented.

---

# 6. 🌍 AWS Fundamentals

DynamoDB is part of AWS, so three concepts matter.

## 6.1 AWS Account

An AWS account is the administrative boundary through which you access AWS resources.

It contains resources such as:

- DynamoDB tables.
- Lambda functions.
- S3 buckets.
- IAM identities.
- CloudWatch monitoring resources.

## 6.2 Region

A Region is a geographical AWS infrastructure area.

Examples:

```text
ap-south-1       Mumbai
ap-south-2       Hyderabad
us-east-1        N. Virginia
eu-west-1        Ireland
```

A DynamoDB table belongs to an AWS Region.

When an application communicates with the database, it generally uses the endpoint for that Region.

## 6.3 Availability Zone

A Region contains multiple Availability Zones.

Each Availability Zone has independent infrastructure designed to reduce correlated failures.

DynamoDB automatically replicates data across multiple Availability Zones.

### Why should you care?

Imagine one infrastructure location becomes unavailable.

Replication helps DynamoDB continue operating without requiring you to manually copy all your data to another server.

---

# 7. 📦 Tables, Items and Attributes

Now we reach the basic DynamoDB data model.

DynamoDB has three fundamental concepts:

1. Tables.
2. Items.
3. Attributes.

## 7.1 Table

A table is a collection of items.

Example:

```text
Users
```

A table resembles a SQL table in its visual representation, but the underlying data model is different.

## 7.2 Item

An item is an individual record inside a DynamoDB table.

Example:

```json
{
  "userId": "U101",
  "name": "Aman",
  "age": 20,
  "branch": "CSE"
}
```

This entire JSON-like structure represents one item.

You can think of an item as something similar to a row in a relational database.

## 7.3 Attribute

An attribute is an individual piece of information inside an item.

In this example:

```json
{
  "userId": "U101",
  "name": "Aman",
  "age": 20
}
```

The attributes are:

```text
userId
name
age
```

Each attribute has a name and a value.

## 7.4 Flexible schema

A relational database commonly defines a table schema before inserting data.

DynamoDB is more flexible.

Consider these items:

```json
{
  "userId": "U101",
  "name": "Aman",
  "branch": "CSE"
}
```

```json
{
  "userId": "U102",
  "name": "Rahul",
  "skills": ["Python", "Java"]
}
```

```json
{
  "userId": "U103",
  "name": "Priya",
  "age": 21,
  "location": {
    "city": "Delhi"
  }
}
```

These items can coexist in the same table if they satisfy its key schema.

Not every item must contain exactly the same non-key attributes.

However, key attributes must follow the table's defined key schema.

**Important:** Flexible schema does not mean unstructured chaos. Good applications still define and validate their own data contracts.

---

# 8. 🔑 Primary Keys: The Most Important Concept

Pay attention here.

If you understand partition keys and sort keys properly, you have understood one of DynamoDB's most important design principles.

A primary key uniquely identifies an item.

DynamoDB supports two primary-key designs.

## 8.1 Simple primary key

A simple primary key contains only a partition key.

Example:

```text
Users Table

Partition Key: userId
```

Data:

| userId | name |
|---|---|
| U101 | Aman |
| U102 | Rahul |
| U103 | Priya |

Here, `userId` uniquely identifies each item.

You cannot insert two different items with the same primary-key value.

## 8.2 Composite primary key

A composite primary key contains:

1. Partition key.
2. Sort key.

Example:

```text
Orders Table

Partition Key: customerId
Sort Key: orderId
```

Data:

| customerId | orderId | amount |
|---|---|---:|
| C101 | O001 | 500 |
| C101 | O002 | 900 |
| C101 | O003 | 1200 |
| C102 | O004 | 300 |

Notice something.

The customer ID repeats.

Why is that allowed?

Because the combination of `customerId` and `orderId` identifies an item.

```text
(C101, O001)
(C101, O002)
(C101, O003)
```

Each combination is unique.

## 8.3 Partition key

The partition key is the primary attribute used to distribute and locate items.

DynamoDB applies an internal hash function to the partition-key value.

The result helps determine the item's storage partition.

Think of a parcel delivery system.

Your parcel has a destination identifier.

The delivery system uses that identifier to determine where the parcel should go.

Similarly, DynamoDB uses the partition key to locate the appropriate data.

## 8.4 Sort key

The sort key provides an additional ordering dimension inside an item collection.

Example:

```text
Partition Key: CUSTOMER#101
Sort Key: ORDER#001
```

Another item:

```text
Partition Key: CUSTOMER#101
Sort Key: ORDER#002
```

Now all items belonging to customer 101 can be retrieved using one Query operation.

You can also apply conditions to the sort key.

For example:

```text
Find all orders belonging to CUSTOMER#101
whose order date is after 2026-01-01.
```

## 8.5 Item collection

An item collection is the group of items sharing the same partition-key value in a table that has a composite primary key.

Example:

```text
PK = CUSTOMER#101

    SK = PROFILE
    SK = ORDER#001
    SK = ORDER#002
    SK = ORDER#003
    SK = ADDRESS#HOME
```

These items form one logical item collection.

### Why is this powerful?

You can retrieve related information through a single Query operation without joining multiple tables.

---

# 9. ⚙️ How DynamoDB Distributes Data Internally

Let's go one level deeper.

Suppose we have:

```text
Partition Key = userId
```

Items:

```text
U101
U102
U103
U104
U105
```

DynamoDB hashes partition-key values.

Conceptually:

```text
hash("U101") ---> Partition A
hash("U102") ---> Partition C
hash("U103") ---> Partition B
hash("U104") ---> Partition A
hash("U105") ---> Partition C
```

The exact internal mapping is managed by DynamoDB and should not be manually assumed.

## 9.1 Hashing

A hash function converts input data into a numerical or fixed-format output.

Example:

```text
Input: U101
Hash: 8F2A...
```

The database uses the hash result to determine data placement.

## 9.2 Horizontal scaling

Horizontal scaling means increasing system capacity by distributing work across more resources.

Compare:

**Vertical scaling**

```text
Small server
    |
    v
Bigger server
    |
    v
Even bigger server
```

**Horizontal scaling**

```text
Server A
Server B
Server C
Server D
```

DynamoDB is designed to scale through managed distributed infrastructure.

## 9.3 Why partition-key cardinality matters

Cardinality means the number of distinct values in an attribute.

Consider two possible partition keys.

Bad example:

```text
country = India
```

If most users belong to India, this key has poor distribution.

Better example:

```text
userId = U101
userId = U102
userId = U103
```

User IDs usually provide many distinct values.

A high-cardinality partition key generally gives DynamoDB more opportunities to distribute workload evenly.

But remember:

High cardinality alone does not guarantee a perfect key.

The distribution of actual requests also matters.

---

# 10. 🔥 Hot Partitions and Partition-Key Design

A hot partition occurs when a particular partition receives disproportionately high traffic.

Imagine a shopping application.

You choose:

```text
PK = COUNTRY#INDIA
```

Millions of Indian customers access this same partition-key value.

This may create a concentrated workload.

A hot key can cause throttling even when the overall table appears to have available capacity.

## 10.1 Hot-key example

Imagine:

```text
PK = PRODUCT#IPHONE
```

A popular product receives an enormous number of requests.

Almost all requests target the same partition-key value.

This is a hot-key problem.

## 10.2 Possible solutions

### Solution 1: Better key distribution

Use identifiers that distribute requests more evenly.

### Solution 2: Write sharding

Write sharding means dividing a concentrated workload across multiple logical partition-key values.

Instead of:

```text
PK = PRODUCT#IPHONE
```

You could use:

```text
PK = PRODUCT#IPHONE#SHARD#0
PK = PRODUCT#IPHONE#SHARD#1
PK = PRODUCT#IPHONE#SHARD#2
PK = PRODUCT#IPHONE#SHARD#3
```

Requests are distributed among shards.

The application must know how to read or aggregate the relevant shards.

### Solution 3: Caching

Frequently accessed information may be served from a cache.

For example, a product's description might be cached rather than repeatedly retrieved from DynamoDB.

### Solution 4: Data-model redesign

Sometimes the correct solution is to change the access pattern or key structure entirely.

**Engineering lesson:** Never select a partition key simply because it looks meaningful. Select it because it supports both the data-access pattern and workload distribution.

---

# 11. 🧠 Data Modeling: Design Around Access Patterns

This is one of the biggest differences between relational database design and DynamoDB design.

In a relational database, developers often begin by identifying entities and their relationships.

In DynamoDB, you should begin by identifying access patterns.

An access pattern is a specific question your application needs the database to answer.

Imagine an e-commerce application.

Requirements:

1. Get a customer profile.
2. Get all orders of a customer.
3. Get one order by ID.
4. Get all pending orders.
5. Get all orders created during a date range.
6. Get all items in an order.

Before creating tables, write these down.

This is not optional paperwork. It is the foundation of a good DynamoDB model.

## 11.1 Why access patterns matter

DynamoDB does not support traditional SQL joins.

Suppose you store:

```text
Customers
Orders
OrderItems
Products
```

A relational database might combine them through JOIN operations.

In DynamoDB, you should design keys and indexes to retrieve the information efficiently.

This often involves:

- Denormalization.
- Composite keys.
- Secondary indexes.
- Item collections.
- Carefully chosen duplication.

## 11.2 Denormalization

Denormalization means intentionally storing repeated information to make reads simpler or faster.

Example:

An order item may contain:

```json
{
  "productId": "P101",
  "productName": "Laptop",
  "priceAtPurchase": 55000
}
```

The product name is also stored in the Products table.

Why duplicate it?

Because an order should preserve the product name and purchase price as they were when the customer placed the order.

If the product price changes tomorrow, historical orders should not suddenly display the new price.

Denormalization can therefore improve performance and preserve historical meaning.

But it introduces additional write and consistency responsibilities.

---

# 12. 🏛️ Single-Table and Multi-Table Design

DynamoDB supports both approaches.

Neither is universally correct.

## 12.1 Single-table design

Single-table design stores multiple entity types in one DynamoDB table.

Example:

```text
Table: ApplicationData

PK                 SK                   Entity
----------------------------------------------------
USER#101           PROFILE              User
USER#101           ORDER#001            Order
USER#101           ORDER#002            Order
ORDER#001          ITEM#001             OrderItem
ORDER#001          ITEM#002             OrderItem
PRODUCT#501        DETAILS              Product
```

The `PK` and `SK` attributes organize different entity types.

### Why use it?

Related data can be retrieved through a small number of Query operations.

It may reduce the need for multiple database requests.

### What is a composite sort-key pattern?

A composite sort key combines multiple logical values into one string.

Example:

```text
ORDER#2026-12-21#O001
```

This allows the application to organize and filter related records using predictable prefixes.

## 12.2 Multi-table design

Multi-table design stores different entity types in separate tables.

Example:

```text
Users
Orders
Products
Inventory
```

Advantages:

- Clearer separation.
- Independent capacity settings.
- Easier ownership boundaries.
- Easier understanding for many teams.
- Different operational requirements can be isolated.

## 12.3 Which one is better?

Single-table design is useful when entities have strongly related access patterns.

Multi-table design is useful when entities have independent operational characteristics.

Do not force single-table design merely because someone says professional DynamoDB engineers always use one table.

Good engineering means choosing the model that satisfies the requirements.

---

# 13. ✍️ CRUD Operations

CRUD means:

- Create.
- Read.
- Update.
- Delete.

These are the basic operations used to manage records.

DynamoDB provides dedicated API operations.

## 13.1 PutItem

Creates or replaces an item with the supplied primary key.

Example:

```json
{
  "userId": "U101",
  "name": "Aman",
  "branch": "CSE"
}
```

Important:

`PutItem` is not automatically an insert-only operation.

If an item with the same primary key already exists, the operation can replace that item.

Use a condition expression if you want insert-only behavior.

## 13.2 GetItem

Retrieves one item using its complete primary key.

Example:

```text
Get userId = U101
```

For a composite-key table, you must provide both key attributes.

## 13.3 UpdateItem

Modifies an existing item or can create an item if it does not already exist, depending on the operation.

Example:

```text
Increase account balance.
```

A typical update expression:

```text
SET balance = :newBalance
```

## 13.4 DeleteItem

Deletes an item using its primary key.

Example:

```text
Delete userId = U101
```

### CRUD summary

| Operation | Purpose |
|---|---|
| PutItem | Create or replace |
| GetItem | Retrieve one item |
| UpdateItem | Modify an item |
| DeleteItem | Remove an item |

---

# 14. 🔍 Query vs Scan vs GetItem

This distinction is extremely important for performance.

## 14.1 GetItem

GetItem retrieves one item using its complete primary key.

Example:

```text
Find order O001 belonging to customer C101.
```

This is generally the most direct way to retrieve a known item.

## 14.2 Query

Query retrieves items matching a specified partition-key value.

It can also apply conditions to the sort key.

Example:

```text
PK = CUSTOMER#101
```

Sort-key condition:

```text
SK begins_with ORDER#
```

This retrieves the customer's order items.

A Query is usually preferred when you know the partition key.

## 14.3 Scan

Scan examines items across a table or index.

Imagine a library.

Query:

```text
Find all books in shelf A.
```

Scan:

```text
Inspect every shelf and search for a particular book.
```

A Scan can be expensive because it reads items across the table or index.

A FilterExpression does not make the initial Scan free.

The database reads the evaluated items before applying the filter.

## 14.4 Example

Suppose the table contains one million items.

You want five records with:

```text
status = PENDING
```

A Scan might evaluate many items to find those five.

A better data model might create an index that allows a Query against pending records.

### Rule

Use:

- GetItem for one known item.
- Query for a known partition-key collection.
- Scan for exceptional cases where broad examination is genuinely required.

---

# 15. 🧩 Expressions and Conditional Operations

DynamoDB supports expressions that control reads and writes.

Let's understand the important ones.

## 15.1 KeyConditionExpression

Used with Query to specify the partition key and optionally the sort-key condition.

Example:

```text
PK = :customer
AND begins_with(SK, :orderPrefix)
```

This retrieves order records for a customer.

## 15.2 FilterExpression

Filters the results after the database evaluates the Query or Scan items.

Example:

```text
status = :pending
```

Important: A FilterExpression does not replace a proper key design.

## 15.3 ProjectionExpression

Specifies which attributes should be returned.

Example:

```text
name, email
```

This can reduce the amount of returned data.

However, it does not necessarily reduce the underlying read-capacity consumption for the item.

## 15.4 ConditionExpression

Allows a write to occur only when a condition is true.

Example:

```text
attribute_not_exists(PK)
```

This is useful for preventing accidental replacement of an existing item.

Another example:

```text
balance >= :amount
```

This prevents an account from spending more money than its current balance.

## 15.5 UpdateExpression

Defines how attributes should be modified.

Example:

```text
SET status = :newStatus
```

Another example:

```text
ADD loginCount :increment
```

## 15.6 Why conditional writes matter

Imagine two customers trying to purchase the final available item.

Both applications read:

```text
stock = 1
```

Both decide to purchase.

Without an appropriate concurrency-control mechanism, both may attempt to sell the same stock.

A conditional update can prevent this.

Example:

```text
SET stock = stock - :one
```

Condition:

```text
stock >= :one
```

Only a successful conditional update reduces the stock.

The other request fails its condition.

This is a fundamental technique for preventing overselling.

---

# 16. 🧬 DynamoDB Data Types

DynamoDB supports multiple attribute types.

Understanding them is important because data modeling and API serialization depend on them.

## 16.1 String (S)

Stores text.

```json
{
  "name": "Aman"
}
```

Examples:

- Names.
- Email addresses.
- Identifiers.
- Status values.

## 16.2 Number (N)

Stores numeric values.

Examples:

```text
age = 20
price = 500
balance = 1200.50
```

DynamoDB represents numbers using a decimal representation.

Do not confuse the DynamoDB Number type with separate SQL-style integer and floating-point attribute types.

## 16.3 Binary (B)

Stores binary data.

Binary data represents bytes rather than ordinary text.

Examples:

- Encoded file fragments.
- Binary identifiers.
- Application-specific binary values.

Large files are generally better stored in Amazon S3, with a reference stored in DynamoDB.

## 16.4 Boolean (BOOL)

Stores true or false.

```json
{
  "isActive": true
}
```

## 16.5 Null (NULL)

Represents an explicit null value.

It is different from an attribute that does not exist.

## 16.6 String Set (SS)

Stores a collection of unique strings.

Example:

```json
{
  "skills": ["Python", "Java", "C++"]
}
```

A DynamoDB set is unordered and cannot contain duplicate values.

## 16.7 Number Set (NS)

Stores unique numbers.

## 16.8 Binary Set (BS)

Stores unique binary values.

## 16.9 List (L)

Stores an ordered collection of values.

Example:

```json
{
  "skills": [
    "Python",
    "C++",
    "React"
  ]
}
```

A List can contain different data types.

Unlike a set, it can contain duplicate values and preserves ordering.

## 16.10 Map (M)

Stores nested key-value structures.

Example:

```json
{
  "address": {
    "city": "Varanasi",
    "state": "Uttar Pradesh",
    "country": "India"
  }
}
```

Maps are useful for nested document-like information.

### Set vs List

| Property | Set | List |
|---|---|---|
| Duplicate values | Not allowed | Allowed |
| Ordering | Not guaranteed | Preserved |
| Different element types | No mixed-type set | Can contain different types |
| Typical use | Unique tags | Ordered collections |

### Practical advice

Use the simplest type that accurately represents the information.

Do not store every value as a JSON string just because it is convenient.

---

# 17. 📚 Secondary Indexes: GSI and LSI

Suppose you have this table:

```text
Orders

PK = customerId
SK = orderId
```

Your application can retrieve orders by customer ID.

But what if you need:

```text
Find all orders with status = PENDING.
```

Your existing primary key may not support this query efficiently.

This is why DynamoDB provides secondary indexes.

A secondary index creates another way to organize and retrieve the data.

## 17.1 Global Secondary Index (GSI)

A Global Secondary Index has its own partition key and optional sort key.

These keys can differ from the base table's keys.

Example:

Base table:

```text
PK = customerId
SK = orderId
```

GSI:

```text
GSI1PK = orderStatus
GSI1SK = createdAt
```

Now you can query:

```text
orderStatus = PENDING
```

And sort or filter by the creation timestamp.

### Important characteristics

- GSI can have a different partition key.
- GSI can have a different sort key.
- GSI spans the base table's data through its own index structure.
- GSI has independent throughput management when provisioned mode is used.
- GSI reads are eventually consistent.
- GSI entries are maintained as the base table changes.

## 17.2 Local Secondary Index (LSI)

A Local Secondary Index uses:

- The same partition key as the base table.
- A different sort key.

Example:

Base table:

```text
PK = customerId
SK = orderId
```

LSI:

```text
PK = customerId
LSI_SK = orderDate
```

Now you can query a customer's records using an alternate sort-key ordering.

### Important characteristics

- LSI must be created when the table is created.
- It shares the base table's partition key.
- It shares the base table's throughput.
- Strongly consistent reads are supported.
- It has an item-collection size constraint.

## 17.3 GSI vs LSI

| Feature | GSI | LSI |
|---|---|---|
| Partition key | Can differ | Same as base table |
| Sort key | Can differ | Different from base table |
| Creation | Can be added later | Must be created with table |
| Throughput | Independent in provisioned mode | Shares base table capacity |
| Strongly consistent reads | No | Yes |
| Main purpose | New access pattern | Alternate sorting within same partition |

## 17.4 Sparse indexes

A sparse index contains entries only for items that have the required index-key attributes.

Example:

Suppose you have:

```text
Orders
```

Only pending orders contain:

```text
GSI1PK = PENDING
```

Completed orders do not contain that attribute.

The GSI therefore contains only the relevant pending-order items.

This can make a sparse index efficient for queries involving a small subset of records.

---

# 18. 📄 Query Pagination

Imagine a Query returns thousands of items.

Returning everything in one response is not always practical.

DynamoDB supports pagination.

Pagination means dividing a large result into smaller pages.

Example:

```text
Page 1: Orders 1–100
Page 2: Orders 101–200
Page 3: Orders 201–300
```

DynamoDB uses a value called `LastEvaluatedKey`.

When a response contains this value, the application can use it as `ExclusiveStartKey` in the next request.

Conceptually:

```text
Request 1
    |
    v
Response + LastEvaluatedKey
    |
    v
Request 2 using ExclusiveStartKey
    |
    v
Next page
```

### Important detail

The API's maximum response size is limited, and Query and Scan operations can stop at a page boundary.

A page may contain fewer items than expected.

Your application must continue until no continuation key remains if it needs the complete result.

---

# 19. 🔄 Read Consistency

Consistency describes how recently written data is reflected in read operations.

DynamoDB supports different read-consistency behavior.

## 19.1 Eventually consistent read

An eventually consistent read may not immediately reflect a recently completed write.

Example:

```text
Write balance = 1000
Read balance
```

A read may briefly return an older value depending on the read path.

If you read again after replication or propagation, the latest value should become available.

Eventually consistent reads are less expensive than strongly consistent reads.

## 19.2 Strongly consistent read

A strongly consistent read returns the latest successful writes for the supported local table or LSI read path.

Example:

```text
Write balance = 1000
Strongly consistent read
Result = 1000
```

Strongly consistent reads are supported on tables and LSIs.

They are not supported on GSIs or DynamoDB Streams.

## 19.3 Read-committed isolation

DynamoDB provides read-committed isolation for its reads.

This means reads return committed values rather than exposing an uncommitted write that ultimately fails.

However, it does not prevent another transaction from modifying the item immediately after a read.

## 19.4 When should you use strong consistency?

Use it when your application requires the latest committed value from the relevant regional table.

Examples:

- Critical inventory checks.
- Financial application reads.
- State transitions where stale data is unacceptable.

Do not use strong consistency automatically for every request.

Choose based on the application's correctness requirements.

---

# 20. 💳 Transactions and ACID Properties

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

Both changes must succeed together.

What if the first update succeeds but the second fails?

Your money would appear to disappear.

This is why transactions matter.

## 20.1 ACID

ACID represents four important transaction properties.

### Atomicity

All operations succeed, or the transaction fails as a whole.

No partial result should be committed.

### Consistency

The transaction must preserve the application's defined data rules.

For example, account balances must not become invalid.

### Isolation

Concurrent transactions should not interfere in ways that violate the transaction's guarantees.

### Durability

Once a transaction is successfully committed, its result is durably stored.

## 20.2 DynamoDB transaction APIs

DynamoDB provides:

`TransactWriteItems`

Allows multiple write operations to be performed atomically.

`TransactGetItems`

Allows multiple items to be retrieved transactionally.

Transactions can span multiple items and tables, subject to DynamoDB's transaction limits.

## 20.3 When should you use transactions?

Examples:

- Account transfers.
- Inventory and order coordination.
- Multi-item business state changes.
- Operations requiring all-or-nothing updates.

### Important trade-off

Transactions have additional capacity and processing costs.

Do not use them for every simple write.

A single conditional UpdateItem may be sufficient for many operations.

---

# 21. ⚡ Capacity Modes and Scaling

DynamoDB provides two primary capacity modes.

1. On-demand.
2. Provisioned.

Understanding these modes is important for cost and performance.

## 21.1 On-demand capacity

On-demand mode automatically adjusts to application traffic.

You do not specify a fixed read/write capacity target for normal operation.

You pay based on consumed request units.

Example:

```text
Monday: 100 requests
Tuesday: 10,000 requests
Wednesday: 1,000,000 requests
```

DynamoDB manages capacity according to the workload and service scaling behavior.

### When should you use it?

- New applications.
- Unpredictable workloads.
- Traffic spikes.
- Variable request volumes.
- Applications where operational simplicity matters.

## 21.2 Provisioned capacity

In provisioned mode, you specify expected read and write capacity.

DynamoDB allocates throughput capacity based on those settings.

Two units matter:

- RCU: Read Capacity Unit.
- WCU: Write Capacity Unit.

## 21.3 Read Capacity Unit

For provisioned capacity:

One RCU supports:

- One strongly consistent read per second for an item up to 4 KB.
- Two eventually consistent reads per second for an item up to 4 KB.

Transactional reads consume twice the normal strongly consistent read capacity.

## 21.4 Write Capacity Unit

One WCU supports one standard write per second for an item up to 1 KB.

Transactional writes consume twice the normal write capacity.

## 21.5 Example calculation

Suppose your application writes one 2 KB item every second.

The item consumes two 1 KB write-capacity units.

Therefore:

```text
2 KB item × 1 write per second
= 2 WCUs
```

Now suppose you write 100 such items every second:

```text
2 × 100
= 200 WCUs
```

This is a simplified capacity calculation. Index maintenance, transaction behavior, item-size details and workload distribution can change actual consumption.

## 21.6 Read request units and write request units

On-demand mode uses:

- RRU: Read Request Unit.
- WRU: Write Request Unit.

The pricing model uses item-size increments.

For example:

A standard eventually consistent read of an item up to 4 KB consumes 0.5 RRU.

A strongly consistent read of the same size consumes 1 RRU.

A standard write of an item up to 1 KB consumes 1 WRU.

Transactional operations consume additional units.

## 21.7 Auto Scaling

Auto Scaling automatically adjusts provisioned capacity within configured limits.

Example:

```text
Minimum WCU = 100
Maximum WCU = 1000
Target utilization = 70%
```

The system can increase or decrease provisioned capacity as workload changes.

Auto Scaling is not the same as unlimited instantaneous capacity.

Traffic spikes, scaling behavior and partition distribution still matter.

---

# 22. 🚀 Performance Engineering

Fast databases are not created by selecting a fast database name.

They are created by designing the workload correctly.

Let's understand the major performance factors.

## 22.1 Choose good partition keys

A high-cardinality, evenly accessed key helps distribute requests.

Avoid concentrated traffic whenever possible.

## 22.2 Prefer Query over Scan

Query retrieves records using a known partition key.

Scan examines a broader set of items.

Frequent full-table scans can become expensive as the dataset grows.

## 22.3 Keep items appropriately sized

Large items require more read and write capacity.

Do not store unnecessary information inside every item.

Store large binary files in object storage such as Amazon S3.

Keep a reference or metadata record in DynamoDB.

## 22.4 Avoid unnecessary indexes

Every index creates additional storage and maintenance work.

Writes to indexed attributes can require index updates.

Create indexes for real application access patterns.

## 22.5 Use projection carefully

A projection determines which attributes are stored in or returned from an index.

Possible projection types include:

- KEYS_ONLY.
- INCLUDE.
- ALL.

A smaller index can reduce storage and write-maintenance costs.

## 22.6 Use caching

Repeated reads of popular data can be served from a cache.

This reduces repeated database requests.

## 22.7 Batch operations

BatchGetItem can retrieve multiple items.

BatchWriteItem can write or delete multiple items.

BatchWriteItem is not an atomic transaction.

Unprocessed items may be returned and should be retried using appropriate backoff.

## 22.8 Exponential backoff

Exponential backoff is a retry strategy.

Instead of retrying immediately after a throttled request, the application waits for progressively longer intervals.

Example:

```text
Retry 1: wait 100 ms
Retry 2: wait 200 ms
Retry 3: wait 400 ms
Retry 4: wait 800 ms
```

In production, add random jitter.

Jitter means adding randomness to retry delays so that many clients do not retry simultaneously.

This helps prevent retry storms.

---

# 23. 🧊 DynamoDB Accelerator (DAX)

DAX stands for DynamoDB Accelerator.

It is a managed, in-memory caching service designed specifically for DynamoDB.

Let's understand the problem.

Suppose your application repeatedly requests the same product information.

```text
Get product P101
Get product P101
Get product P101
Get product P101
```

Every request could otherwise reach DynamoDB.

A cache stores frequently accessed information in memory.

```text
Application
    |
    v
   DAX
    |
    +---- Cache hit ----> Return cached value
    |
    +---- Cache miss ---> DynamoDB
```

## 23.1 What is an in-memory cache?

RAM is much faster to access than many forms of persistent storage.

A cache stores selected data in memory to accelerate repeated access.

## 23.2 What does DAX provide?

DAX provides:

- Managed caching.
- Read acceleration.
- Cache management.
- Integration with DynamoDB-compatible APIs.

It can deliver microsecond read latency for cache hits in appropriate workloads.

## 23.3 When should you use DAX?

Use DAX when:

- The workload is read-heavy.
- The same data is frequently requested.
- Very low read latency is important.
- Cache behavior matches application requirements.

Do not assume DAX improves every workload.

For applications with constantly changing data and few repeated reads, its benefits may be limited.

### DAX vs Redis

DAX is specifically designed as a DynamoDB acceleration layer.

Redis is a general-purpose in-memory data structure store.

Redis supports a broader set of data structures and use cases.

Choose based on the actual caching and application requirements.

---

# 24. 🌊 DynamoDB Streams and Change Data Capture

This is a very important concept for modern event-driven systems.

Imagine a user updates their profile.

```text
name: Aman
```

Changes to:

```text
name: Aman Singh
```

Your application may need to:

- Send an event to another service.
- Update a search index.
- Generate an audit record.
- Trigger a notification.
- Update an analytics pipeline.

How can another system know that the data changed?

This is where change data capture comes in.

## 24.1 What is CDC?

CDC means Change Data Capture.

It is a technique for capturing changes made to database records.

Instead of repeatedly asking:

```text
Did anything change?
```

A system receives change events.

## 24.2 DynamoDB Streams

DynamoDB Streams captures item-level changes in a table.

It can record:

- New items.
- Modified items.
- Deleted items.

A stream record can contain information about the change, depending on the configured stream view type.

## 24.3 Stream view types

DynamoDB supports four stream view types.

### KEYS_ONLY

Contains the item's key attributes.

### NEW_IMAGE

Contains the item's new image after modification.

### OLD_IMAGE

Contains the item's previous image.

### NEW_AND_OLD_IMAGES

Contains both the previous and updated versions.

## 24.4 Event-driven architecture

Event-driven architecture is a design where components communicate through events.

Example:

```text
Customer places order
        |
        v
   DynamoDB write
        |
        v
  DynamoDB Streams
        |
        v
   AWS Lambda
        |
        +------> Send email
        |
        +------> Update analytics
        |
        +------> Notify inventory
```

AWS Lambda is a serverless compute service that executes code in response to configured triggers.

## 24.5 Stream retention

DynamoDB Streams retains stream records for 24 hours.

Consumers should process records reliably within the available retention window.

For longer-term or different streaming requirements, consider Kinesis Data Streams integration.

## 24.6 Delivery and idempotency

A stream consumer must be designed to tolerate retries and duplicate processing.

Idempotency means repeating the same logical operation does not create an incorrect additional effect.

Example:

If an event says:

```text
Order O101 was paid.
```

Processing that event twice should not charge the customer twice.

Use event IDs, conditional writes, deduplication records or other appropriate safeguards.

---

# 25. 🌐 Global Tables and Multi-Region Architecture

Now imagine your application has users in:

- India.
- Europe.
- America.
- Japan.

If every request travels to one distant database Region, network latency can increase.

Global tables help solve this problem.

## 25.1 What are global tables?

Global tables are a DynamoDB feature that replicates table data across multiple AWS Regions.

Each Region contains a replica.

Applications can access a nearby replica.

Conceptually:

```text
                Global Table
                     |
        +------------+------------+
        |            |            |
        v            v            v
    Mumbai       Frankfurt     Virginia
     Replica      Replica       Replica
        |            |            |
        v            v            v
    India Users   EU Users    US Users
```

## 25.2 Multi-active architecture

Multi-active means multiple replicas can accept application reads and writes.

This is different from a traditional primary-secondary architecture where only one database accepts writes.

## 25.3 MREC

MREC means Multi-Region Eventual Consistency.

In this mode:

- Writes are accepted in a Region.
- Changes replicate asynchronously.
- Replication commonly occurs within approximately a second, though no fixed delay should be assumed.
- Replicas may temporarily contain different versions of an item.

### Conflict resolution

Suppose the same item is modified in two Regions around the same time.

DynamoDB's MREC conflict-resolution mechanism uses a last-writer-wins approach based on internal timestamps.

This means one update can overwrite another at the item level.

Do not design business logic that assumes conflicting writes will automatically merge independent attributes.

## 25.4 MRSC

MRSC means Multi-Region Strong Consistency.

It provides strongly consistent reads across supported participating Regions.

Important architectural requirements:

- Exactly three participating Regions.
- Either three replicas or two replicas and one witness.
- Higher write and strongly consistent read latency compared with MREC.
- Zero recovery point objective for acknowledged writes under the supported architecture.

A witness participates in the consistency architecture but does not serve normal application reads and writes.

MRSC is not simply a faster version of MREC. It is a different consistency and availability trade-off.

## 25.5 MREC vs MRSC

| Feature | MREC | MRSC |
|---|---|---|
| Replication | Asynchronous | Strongly consistent replication model |
| Consistency | Eventual across Regions | Strong across Regions |
| Writes | Lower-latency regional writes | Higher latency trade-off |
| Regions | Flexible supported Region selection | Exactly three participating Regions |
| Conflict behavior | Last writer wins | Strong consistency coordination |
| Typical choice | Global applications tolerant of replication delay | Workloads requiring strong cross-Region consistency |

## 25.6 When should you use global tables?

Examples:

- Global user-profile services.
- Worldwide gaming applications.
- Multi-Region shopping applications.
- Business continuity systems.
- Applications requiring regional access to replicated data.

### Important engineering warning

Multi-Region replication does not automatically solve every distributed-systems problem.

You must still consider:

- Conflict resolution.
- Idempotency.
- Application routing.
- Regional failure detection.
- Data ownership.
- Cost.
- Consistency requirements.

---

# 26. ⏰ Time to Live (TTL)

TTL stands for Time to Live.

It is a mechanism for automatically marking items for expiration.

Imagine storing temporary login sessions.

```json
{
  "sessionId": "S101",
  "userId": "U101",
  "expiresAt": 1790000000
}
```

The `expiresAt` value represents a Unix timestamp in seconds.

A Unix timestamp is the number of seconds since January 1, 1970 UTC.

You configure DynamoDB TTL using the chosen numeric timestamp attribute.

When an item expires, DynamoDB can delete it automatically.

## 26.1 Where is TTL useful?

- Temporary sessions.
- OTP-related records.
- Short-lived application state.
- Temporary reservations.
- Expiring cache-like records.
- Time-limited tokens.

## 26.2 Is TTL deletion immediate?

No.

TTL deletion is asynchronous.

An expired item may remain physically present for some time after its expiration timestamp.

Your application must not assume that an expired item disappears instantly.

If the business rule requires immediate rejection of expired data, check the expiration timestamp in application logic.

## 26.3 TTL and streams

TTL-driven deletions can appear in DynamoDB Streams.

This can be useful for cleanup workflows and event-driven processing.

---

# 27. 💾 Backup, Restore and Disaster Recovery

Databases must protect data against accidental deletion, application bugs and infrastructure incidents.

DynamoDB provides backup and recovery capabilities.

## 27.1 On-demand backups

You can create backups at a selected point in time.

These backups can be retained according to your recovery requirements.

## 27.2 Point-in-Time Recovery (PITR)

PITR stands for Point-in-Time Recovery.

It allows recovery to a selected point within the supported recovery window.

DynamoDB supports a continuous backup window of up to 35 days.

For example:

```text
Monday: Data is correct
Tuesday: Application bug modifies records
Wednesday: Bug is discovered
```

PITR can help restore the table to a suitable point before the problematic changes.

## 27.3 Restore

Restoring creates a new table.

You should not assume that restoration simply rewinds the existing table in place.

The restored table must be validated and application traffic must be switched appropriately.

## 27.4 RPO and RTO

These two terms are essential in enterprise engineering.

### RPO — Recovery Point Objective

RPO describes how much data loss, measured in time, an organization can tolerate.

Example:

```text
RPO = 15 minutes
```

The business can tolerate losing at most approximately 15 minutes of recent data under its recovery plan.

### RTO — Recovery Time Objective

RTO describes how long a system can remain unavailable before recovery must be completed.

Example:

```text
RTO = 1 hour
```

The system must be restored within one hour.

### RPO vs RTO

| Term | Question |
|---|---|
| RPO | How much data loss can we tolerate? |
| RTO | How long can the system remain unavailable? |

---

# 28. 🔐 Security and Access Management

A database may be fast, reliable and scalable.

But if unauthorized users can access it, the system is still poorly engineered.

DynamoDB uses AWS Identity and Access Management.

## 28.1 IAM

IAM stands for Identity and Access Management.

It controls who can access AWS resources and which operations they can perform.

Examples:

```text
ApplicationRole:
    dynamodb:GetItem
    dynamodb:PutItem
```

A read-only service might receive only read permissions.

Another service might receive write permissions for specific tables.

## 28.2 IAM users, roles and policies

### IAM User

An identity representing a person or application that requires credentials.

### IAM Role

An identity that can be assumed by a trusted entity to obtain temporary permissions.

### IAM Policy

A document describing allowed or denied actions.

Example policy concept:

```json
{
  "Effect": "Allow",
  "Action": [
    "dynamodb:GetItem",
    "dynamodb:Query"
  ],
  "Resource": "arn:aws:dynamodb:ap-south-1:123456789012:table/Users"
}
```

This is a simplified policy illustration. Production policies should use exact resources and appropriate conditions.

## 28.3 Least privilege

Least privilege means granting only the permissions required to perform a task.

Bad:

```text
Give every application administrator access.
```

Better:

```text
Profile service:
    Read and update profile records.

Reporting service:
    Read permitted records only.
```

## 28.4 Fine-grained access control

DynamoDB supports IAM-based controls that can restrict access using conditions, including selected attributes and leading-key values.

This can help isolate customer data.

For example:

```text
Customer A can access CUSTOMER#A records.
Customer B can access CUSTOMER#B records.
```

Do not rely on frontend filtering for database authorization.

The backend and IAM policy must enforce access restrictions.

---

# 29. 🔒 Encryption and Network Security

## 29.1 Encryption at rest

Encryption at rest protects stored data.

DynamoDB encrypts data at rest.

AWS Key Management Service (KMS) can be used to manage encryption keys under supported configurations.

KMS is a managed service for creating and managing cryptographic keys.

## 29.2 Encryption in transit

Encryption in transit protects data while it travels between the application and the service.

Use HTTPS and TLS.

TLS stands for Transport Layer Security.

It protects communication from interception and unauthorized modification.

## 29.3 VPC endpoints

A VPC is a Virtual Private Cloud.

It is a logically isolated network environment in AWS.

A DynamoDB gateway endpoint allows resources in a VPC to access DynamoDB without requiring the traffic to traverse the public internet.

Network architecture should be designed alongside IAM permissions.

A private network path does not replace authorization.

## 29.4 Secrets management

Never hard-code long-term AWS credentials inside:

- Source code.
- Git repositories.
- Frontend JavaScript.
- Public configuration files.

Use IAM roles and appropriate credential providers.

For secrets that must be stored, use a suitable secrets-management service.

---

# 30. 🗣️ PartiQL

PartiQL is a SQL-compatible query language supported by DynamoDB.

It allows developers familiar with SQL-style syntax to interact with DynamoDB data.

Example:

```sql
SELECT *
FROM Users
WHERE userId = 'U101';
```

An update example:

```sql
UPDATE Users
SET name = 'Aman Singh'
WHERE userId = 'U101';
```

A delete example:

```sql
DELETE FROM Users
WHERE userId = 'U101';
```

## 30.1 Does PartiQL turn DynamoDB into PostgreSQL?

No.

This is important.

PartiQL provides SQL-compatible syntax for supported DynamoDB operations.

It does not provide the complete relational database feature set.

You still need to understand:

- Primary keys.
- Partition keys.
- Sort keys.
- Indexes.
- Access patterns.
- DynamoDB's consistency behavior.

PartiQL is a query interface, not a replacement for DynamoDB's data model.

---

# 31. 🔌 DynamoDB Integrations

DynamoDB becomes especially useful when integrated with other AWS services.

## 31.1 AWS Lambda

Lambda runs application code in response to events or requests.

Example:

```text
API Request
    |
    v
AWS Lambda
    |
    v
DynamoDB
```

Useful for serverless APIs and event-driven workflows.

## 31.2 Amazon API Gateway

API Gateway allows developers to create and manage APIs.

A typical architecture:

```text
Mobile App
    |
    v
API Gateway
    |
    v
Lambda
    |
    v
DynamoDB
```

## 31.3 Amazon S3

S3 is an object-storage service.

Use it for:

- Images.
- Videos.
- Documents.
- Large files.
- Data exports.

Store the file itself in S3 and its metadata or object key in DynamoDB.

## 31.4 Amazon Kinesis

Kinesis provides services for streaming data.

DynamoDB Streams and Kinesis Data Streams can support event-driven and data-processing pipelines.

## 31.5 AWS Glue

AWS Glue is a managed data integration and ETL service.

ETL means:

- Extract.
- Transform.
- Load.

It can help move and transform data for analytics workflows.

## 31.6 Amazon Redshift

Redshift is a cloud data warehouse.

It is designed for analytical SQL workloads.

A common architecture is:

```text
Application
    |
    v
DynamoDB
    |
    v
Export / Streaming Pipeline
    |
    v
S3 / Data Processing
    |
    v
Redshift
    |
    v
Analytics Dashboard
```

DynamoDB handles operational data access, while Redshift handles analytical queries.

---

# 32. 🐍 Python Implementation Using Boto3

Now let's stop talking only about theory.

We are going to interact with DynamoDB using Python.

## 32.1 What is Boto3?

Boto3 is the AWS SDK for Python.

It allows Python applications to interact with AWS services.

Install it:

```bash
pip install boto3
```

## 32.2 Configure AWS credentials

For local development, use an appropriate AWS credential profile or another supported credential provider.

Example:

```bash
aws configure
```

Never commit credentials to GitHub.

For deployed applications, prefer IAM roles and temporary credentials.

## 32.3 Connect to DynamoDB

```python
import boto3

dynamodb = boto3.resource(
    "dynamodb",
    region_name="ap-south-1"
)

print("Connected to DynamoDB resource")
```

This creates a DynamoDB resource object.

It does not prove that every future database operation will succeed. Permissions, network access and resource existence still matter.

## 32.4 Create a table

```python
import boto3

dynamodb = boto3.resource(
    "dynamodb",
    region_name="ap-south-1"
)

table = dynamodb.create_table(
    TableName="Users",
    KeySchema=[
        {
            "AttributeName": "userId",
            "KeyType": "HASH"
        }
    ],
    AttributeDefinitions=[
        {
            "AttributeName": "userId",
            "AttributeType": "S"
        }
    ],
    BillingMode="PAY_PER_REQUEST"
)

table.wait_until_exists()

print("Users table created")
```

Understand the terminology:

- `HASH` means partition key.
- `RANGE` means sort key.
- `S` means String.
- `N` means Number.
- `B` means Binary.
- `PAY_PER_REQUEST` selects on-demand capacity.

## 32.5 Insert an item

```python
table.put_item(
    Item={
        "userId": "U101",
        "name": "Aman",
        "branch": "CSE",
        "semester": 3
    }
)
```

## 32.6 Read an item

```python
response = table.get_item(
    Key={
        "userId": "U101"
    }
)

item = response.get("Item")

print(item)
```

## 32.7 Update an item

```python
response = table.update_item(
    Key={
        "userId": "U101"
    },
    UpdateExpression="SET #n = :name",
    ExpressionAttributeNames={
        "#n": "name"
    },
    ExpressionAttributeValues={
        ":name": "Aman Singh"
    },
    ReturnValues="ALL_NEW"
)

print(response["Attributes"])
```

Why use `#n`?

Expression attribute names are useful when an attribute name conflicts with a reserved word or needs special handling.

## 32.8 Delete an item

```python
table.delete_item(
    Key={
        "userId": "U101"
    }
)
```

## 32.9 Conditional write

```python
from botocore.exceptions import ClientError

try:
    table.put_item(
        Item={
            "userId": "U102",
            "name": "Rahul"
        },
        ConditionExpression="attribute_not_exists(userId)"
    )

    print("New user inserted")

except ClientError as error:
    if error.response["Error"]["Code"] == "ConditionalCheckFailedException":
        print("User already exists")
    else:
        raise
```

This prevents replacing an existing item with the same key.

## 32.10 Query using a composite key

Suppose we have:

```text
Table: Orders

Partition key: customerId
Sort key: orderId
```

Example:

```python
from boto3.dynamodb.conditions import Key

orders = dynamodb.Table("Orders")

response = orders.query(
    KeyConditionExpression=(
        Key("customerId").eq("C101")
    )
)

for item in response["Items"]:
    print(item)
```

## 32.11 Scan example

```python
response = table.scan()

for item in response["Items"]:
    print(item)
```

This is suitable for small demonstrations, not automatically for large production tables.

For large datasets, implement pagination.

## 32.12 Error handling

Production code should handle:

- Permission errors.
- Conditional-check failures.
- Throttling.
- Network errors.
- Validation errors.
- Missing resources.

Use SDK retry behavior appropriately and design operations to be safely retryable.

---

# 33. 🟨 Node.js Implementation

DynamoDB is also commonly used with JavaScript and TypeScript applications.

Install the AWS SDK packages:

```bash
npm install @aws-sdk/client-dynamodb @aws-sdk/lib-dynamodb
```

## 33.1 Create a client

```javascript
import { DynamoDBClient } from "@aws-sdk/client-dynamodb";
import { DynamoDBDocumentClient } from "@aws-sdk/lib-dynamodb";

const client = new DynamoDBClient({
    region: "ap-south-1"
});

const db = DynamoDBDocumentClient.from(client);
```

The DocumentClient abstraction makes working with ordinary JavaScript objects more convenient.

## 33.2 Insert an item

```javascript
import { PutCommand } from "@aws-sdk/lib-dynamodb";

await db.send(
    new PutCommand({
        TableName: "Users",
        Item: {
            userId: "U101",
            name: "Aman",
            branch: "CSE"
        }
    })
);
```

## 33.3 Read an item

```javascript
import { GetCommand } from "@aws-sdk/lib-dynamodb";

const result = await db.send(
    new GetCommand({
        TableName: "Users",
        Key: {
            userId: "U101"
        }
    })
);

console.log(result.Item);
```

## 33.4 Update an item

```javascript
import { UpdateCommand } from "@aws-sdk/lib-dynamodb";

await db.send(
    new UpdateCommand({
        TableName: "Users",
        Key: {
            userId: "U101"
        },
        UpdateExpression: "SET #n = :name",
        ExpressionAttributeNames: {
            "#n": "name"
        },
        ExpressionAttributeValues: {
            ":name": "Aman Singh"
        }
    })
);
```

## 33.5 Application architecture

For a React application, use a backend service to enforce authorization and business logic.

```text
React + TypeScript
        |
        v
FastAPI / Node.js
        |
        v
AWS SDK
        |
        v
DynamoDB
```

Do not expose privileged AWS credentials in frontend code.

---

# 34. 🏢 Real-World Industry Applications

Let's connect DynamoDB to real engineering problems.

## 34.1 E-commerce shopping carts

A shopping cart is usually retrieved by customer ID.

Example:

```text
PK = USER#101
SK = CART#ACTIVE
```

Cart information can be retrieved using a Query or direct key-based read, depending on the model.

## 34.2 Gaming leaderboards

A leaderboard may require sorting players by score.

A suitable key and index design can support leaderboard queries.

However, a global leaderboard with extreme write concentration requires careful partitioning and aggregation design.

## 34.3 Session management

Applications store:

- Session ID.
- User ID.
- Expiration timestamp.
- Session metadata.

TTL can help remove expired records.

## 34.4 IoT systems

IoT stands for Internet of Things.

It describes physical devices connected to networks.

Examples:

- Smart meters.
- Industrial sensors.
- Smart-home devices.
- Vehicle monitoring systems.

DynamoDB can store device state, metadata and recent operational information.

Large-scale time-series analytics may require additional services.

## 34.5 User-profile services

Applications can retrieve profile information using a stable user identifier.

This is a natural key-value access pattern.

## 34.6 Order management

A composite key can group all orders belonging to a customer.

A GSI can support queries such as pending orders.

---

# 35. 💰 Pricing and Cost Optimization

DynamoDB cost is not determined only by the amount of data stored.

You must consider:

- Read requests.
- Write requests.
- Storage.
- Secondary indexes.
- Backups.
- Streams.
- Global table replication.
- Data transfer.
- Additional services such as DAX.

## 35.1 Table classes

DynamoDB offers:

### Standard

The default table class.

It is appropriate for most workloads.

### Standard-Infrequent Access

Designed for workloads where storage cost is more important and data is accessed less frequently.

It has different storage and request pricing.

## 35.2 On-demand pricing

You pay based on request consumption.

Useful when traffic is unpredictable.

## 35.3 Provisioned pricing

You pay for provisioned read/write capacity.

It can be more economical for predictable, consistently utilized workloads.

## 35.4 Global table costs

Global tables introduce additional replication-related costs.

Writing to a replicated table can incur replicated write charges across participating Regions.

## 35.5 Cost optimization strategies

1. Choose the right capacity mode.
2. Avoid unnecessary Scan operations.
3. Keep item sizes appropriate.
4. Avoid unnecessary indexes.
5. Use projections wisely.
6. Monitor consumed capacity.
7. Use Standard-IA only when the access pattern justifies it.
8. Evaluate global replication requirements.
9. Configure backup retention appropriately.
10. Avoid repeatedly reading data that could be cached.

### Important

Never optimize cost by weakening a critical consistency or security requirement without understanding the consequences.

---

# 36. 📊 Monitoring and Troubleshooting

A production database must be observable.

Observability means having enough information to understand what a system is doing and why it behaves in a particular way.

DynamoDB integrates with Amazon CloudWatch.

CloudWatch provides monitoring and alerting capabilities.

## 36.1 Important metrics

### ConsumedReadCapacityUnits

Shows consumed read capacity.

### ConsumedWriteCapacityUnits

Shows consumed write capacity.

### ReadThrottleEvents

Tracks read throttling events.

### WriteThrottleEvents

Tracks write throttling events.

### SuccessfulRequestLatency

Measures successful request latency.

### SystemErrors

Tracks service-side errors.

### ThrottledRequests

Helps identify requests affected by throttling.

### ReplicationLatency

Useful for monitoring global table replication delay.

## 36.2 What is throttling?

Throttling occurs when requests exceed available or permitted throughput for the relevant resource or key distribution.

The application may receive a throttling-related exception.

## 36.3 How to troubleshoot throttling

Step 1: Inspect CloudWatch metrics.

Step 2: Identify whether the issue is read or write related.

Step 3: Examine table and index capacity.

Step 4: Investigate hot partition keys.

Step 5: Review item sizes and request patterns.

Step 6: Evaluate on-demand or provisioned capacity settings.

Step 7: Implement suitable retries with exponential backoff and jitter.

Step 8: Redesign the data model if traffic is concentrated.

## 36.4 CloudTrail

AWS CloudTrail records account activity and API events.

It can help investigate who performed particular AWS management or data-plane actions, depending on the configured event logging.

CloudTrail and CloudWatch solve different observability problems.

---

# 37. ⚖️ Advantages and Limitations

## Advantages

### 1. Managed infrastructure

You do not maintain database servers.

### 2. Low latency

It is designed for low-latency operational workloads.

### 3. Automatic scaling

It supports managed scaling through on-demand and provisioned capacity modes.

### 4. High availability

Data is replicated across multiple Availability Zones.

### 5. Flexible schema

Items can have different non-key attributes.

### 6. Global tables

Supports multi-Region data replication.

### 7. Transactions

Supports ACID transactional operations.

### 8. Event-driven integration

Streams can trigger downstream processing.

### 9. Security integration

IAM provides fine-grained permission management.

## Limitations

### 1. No traditional relational JOIN

You must design data access patterns carefully.

### 2. Access-pattern dependence

Poor key design can make required queries inefficient.

### 3. Hot partitions

Concentrated traffic can cause throttling.

### 4. Cost complexity

Indexes, transactions, replication and capacity choices affect costs.

### 5. Limited analytical querying

It is not a replacement for a general-purpose analytical warehouse.

### 6. Eventual consistency in some read paths

GSIs and streams do not support strongly consistent reads.

### 7. Vendor ecosystem dependence

DynamoDB is an AWS-managed service, and applications built around it can become dependent on AWS-specific APIs and operational patterns.

---

# 38. 🆚 DynamoDB vs Other Databases

## 38.1 DynamoDB vs PostgreSQL

| Feature | DynamoDB | PostgreSQL |
|---|---|---|
| Model | Key-value/document | Relational |
| Query language | API operations, PartiQL | SQL |
| JOIN | No traditional JOIN | Yes |
| Schema | Flexible non-key attributes | Structured schema |
| Scaling | Managed distributed service | Multiple deployment and scaling options |
| Transactions | Supported | Supported |
| Best suited for | Key-based operational workloads | Relational and complex SQL workloads |

Choose PostgreSQL when relationships, joins, complex queries and relational integrity are central.

Choose DynamoDB when predictable key-based access and managed scale are central.

## 38.2 DynamoDB vs MongoDB

| Feature | DynamoDB | MongoDB |
|---|---|---|
| Model | Key-value/document | Document |
| Query | Key-based API, PartiQL | Rich document query language |
| Operations | AWS managed service | Multiple deployment options |
| Scaling | Managed AWS architecture | Replica sets and sharding |
| Cloud dependency | AWS | Atlas or self-managed deployments |

MongoDB may be more suitable when rich document querying is a major requirement.

DynamoDB may be more suitable when AWS-native, key-driven operational access is the priority.

## 38.3 DynamoDB vs Redis

Redis is an in-memory data structure store.

DynamoDB is a persistent managed NoSQL database.

Redis is commonly used for:

- Caching.
- Fast counters.
- Temporary state.
- Pub/sub.
- Specialized in-memory data structures.

DynamoDB is commonly used for durable application data.

They can complement each other.

## 38.4 DynamoDB vs Cassandra

Both are distributed NoSQL systems.

However, their operational models differ.

DynamoDB is an AWS-managed service.

Apache Cassandra is an open-source distributed database that can be self-managed or consumed through managed offerings.

Cassandra may suit organizations requiring more infrastructure control or deployment flexibility.

DynamoDB is attractive when managed AWS integration and reduced operational overhead are priorities.

---

# 39. 🎯 When Should You Use DynamoDB?

Use DynamoDB when:

- Your application has predictable key-based access patterns.
- You need low-latency operational reads and writes.
- You want managed infrastructure.
- Your workload can grow significantly.
- You need event-driven integrations.
- You require multi-Region replication.
- Your data model can be designed around partition and sort keys.

Avoid choosing it automatically when:

- Your application depends heavily on complex JOINs.
- You require flexible ad hoc SQL queries.
- Your workload is primarily analytical.
- Your data relationships are highly relational and frequently traversed.
- Your access patterns are not yet understood.

### A useful decision rule

Ask yourself:

**Can I clearly describe how the application will retrieve and update its data?**

If yes, DynamoDB may be a good candidate.

If your application constantly asks arbitrary questions across many unrelated entities, a relational database or analytical system may be more suitable.

---

# 40. 🛒 Practical Project: E-Commerce Backend

Now let's combine the concepts.

We are designing a small e-commerce backend.

Our application must support:

1. User profiles.
2. Shopping carts.
3. Orders.
4. Order items.
5. Product information.
6. Pending-order queries.

## 40.1 Access patterns

| Requirement | Access pattern |
|---|---|
| Get profile | GetItem |
| Get customer orders | Query |
| Get one order | GetItem or Query |
| Get cart | GetItem |
| Get order items | Query |
| Get pending orders | GSI Query |
| Update inventory | Conditional UpdateItem |

## 40.2 Proposed table

Table:

```text
Commerce
```

Primary key:

```text
PK = partition key
SK = sort key
```

Example records:

```json
{
  "PK": "USER#101",
  "SK": "PROFILE",
  "name": "Aman",
  "email": "aman@example.com"
}
```

```json
{
  "PK": "USER#101",
  "SK": "ORDER#O001",
  "status": "PENDING",
  "amount": 2500,
  "createdAt": "2026-12-21T10:00:00Z"
}
```

```json
{
  "PK": "ORDER#O001",
  "SK": "ITEM#P101",
  "productId": "P101",
  "quantity": 2,
  "priceAtPurchase": 1250
}
```

## 40.3 Add a GSI

For pending-order queries:

```text
GSI1PK = orderStatus
GSI1SK = createdAt
```

An order can contain:

```json
{
  "GSI1PK": "PENDING",
  "GSI1SK": "2026-12-21T10:00:00Z"
}
```

Now the application can query the GSI for pending orders.

## 40.4 Inventory update

Suppose:

```text
stock = 5
```

A customer orders two units.

Use a conditional update:

```text
SET stock = stock - :quantity
```

Condition:

```text
stock >= :quantity
```

This prevents the inventory from becoming negative through that operation.

For more complicated order workflows, use transactions or a carefully designed state machine.

## 40.5 Event processing

When an order is created:

```text
DynamoDB
    |
    v
DynamoDB Streams
    |
    v
Lambda
    |
    +----> Email service
    |
    +----> Analytics pipeline
    |
    +----> Notification service
```

## 40.6 Security

Create separate IAM roles for:

- User-profile service.
- Order service.
- Inventory service.
- Reporting service.

Give each role only the required permissions.

## 40.7 Reliability

Configure:

- Point-in-time recovery.
- Appropriate backups.
- CloudWatch alarms.
- Error handling.
- Idempotent event consumers.
- Retry policies.

### Project completion criteria

Your backend should demonstrate:

- Correct primary-key design.
- Query-based access patterns.
- A working GSI.
- Conditional inventory updates.
- Secure AWS credentials.
- Pagination.
- Error handling.
- Stream-based event processing.
- Monitoring and backup configuration.

---

# 41. 🚨 Common Engineering Mistakes

Let's save ourselves from some painful production incidents.

### Mistake 1: Designing like SQL

Trying to reproduce a normalized relational schema without understanding DynamoDB access patterns.

**Fix:** Begin with application queries and design keys around them.

### Mistake 2: Using Scan everywhere

Scanning a large table for ordinary application requests.

**Fix:** Use Query, appropriate indexes and better keys.

### Mistake 3: Poor partition-key selection

Choosing a key that creates concentrated traffic.

**Fix:** Evaluate cardinality and actual request distribution.

### Mistake 4: Creating too many GSIs

Every index adds storage and maintenance overhead.

**Fix:** Create indexes only for real access patterns.

### Mistake 5: Assuming TTL is immediate

Expired items may remain available for some time.

**Fix:** Validate expiry in application logic where necessary.

### Mistake 6: Ignoring pagination

Applications may silently process only the first page.

**Fix:** Continue using the returned pagination key.

### Mistake 7: Retrying writes without idempotency

A repeated request can create duplicate business effects.

**Fix:** Use conditional writes, idempotency tokens or deduplication.

### Mistake 8: Exposing AWS credentials

Putting credentials in frontend code or GitHub repositories.

**Fix:** Use IAM roles and temporary credentials.

### Mistake 9: Assuming global tables merge conflicts

Conflicting writes can result in one item version winning.

**Fix:** Design conflict-aware application logic.

### Mistake 10: Ignoring index consistency

Expecting GSI results to reflect every write immediately.

**Fix:** Understand eventual consistency and choose the correct read path.

---

# 42. 🎤 Interview Preparation

These questions test whether you understand DynamoDB beyond definitions.

## Beginner Questions

**Q1. What is Amazon DynamoDB?**

A fully managed, serverless, distributed NoSQL database service from AWS.

**Q2. What are its basic data structures?**

Tables, items and attributes.

**Q3. What is a partition key?**

An attribute used by DynamoDB to distribute and locate data through an internal hashing mechanism.

**Q4. What is a sort key?**

An optional key attribute that organizes items within a partition-key collection.

**Q5. What is a composite primary key?**

A primary key containing both partition and sort keys.

**Q6. Does DynamoDB support SQL JOIN?**

It does not support traditional relational JOIN operations.

**Q7. What is Boto3?**

The AWS SDK for Python.

## Intermediate Questions

**Q8. What is the difference between Query and Scan?**

Query retrieves items using a specified partition-key value. Scan examines items across a table or index.

**Q9. What is a GSI?**

A Global Secondary Index that provides an alternate key structure for querying data.

**Q10. What is an LSI?**

A Local Secondary Index that shares the base table's partition key but uses a different sort key.

**Q11. What is a hot partition?**

A partition receiving disproportionately high traffic.

**Q12. What is denormalization?**

Intentionally duplicating data to simplify reads or improve performance.

**Q13. What is TTL?**

Time to Live, a mechanism for automatically deleting expired items asynchronously.

**Q14. What is DynamoDB Streams?**

A service feature that captures item-level changes in a table.

**Q15. What is DAX?**

DynamoDB Accelerator, a managed in-memory cache for DynamoDB.

## Advanced Questions

**Q16. What is the difference between MREC and MRSC?**

MREC uses asynchronous cross-Region replication and eventual consistency. MRSC provides cross-Region strong consistency with a more restrictive three-Region architecture and higher latency trade-offs.

**Q17. Why can Scan be expensive?**

It evaluates items across the table or index, potentially reading a large amount of data.

**Q18. Why are conditional writes useful?**

They allow an operation to proceed only when a specified condition is satisfied, helping enforce concurrency-sensitive business rules.

**Q19. What is write sharding?**

Dividing a concentrated write workload across multiple partition-key values.

**Q20. Why does DynamoDB need data modeling before implementation?**

Because its key and index design determines which access patterns can be executed efficiently.

**Q21. Are GSI reads strongly consistent?**

No. GSI reads are eventually consistent.

**Q22. Is BatchWriteItem transactional?**

No. It does not provide all-or-nothing transaction semantics.

**Q23. What is idempotency?**

A property where repeating the same logical operation does not create additional unintended effects.

**Q24. What is PITR?**

Point-in-Time Recovery, which allows restoration to a selected point within the supported backup window.

**Q25. Can DynamoDB replace every relational database?**

No. It is designed for different data-access and workload patterns.

---

# 43. 🧪 Hands-On Engineering Challenges

Time to check whether our knowledge can survive outside the README. 😭😂

## Challenge 1: Student Records

Create a DynamoDB table:

```text
Students
```

Requirements:

- Partition key: studentId.
- Store name, branch and semester.
- Insert five students.
- Retrieve one student.
- Update a student's semester.
- Delete a student.

**Learning objective:** Understand tables, items and CRUD operations.

## Challenge 2: Student Examination Results

Create a table:

```text
ExamResults
```

Keys:

```text
PK = studentId
SK = subjectId
```

Requirements:

- Store multiple subject results for one student.
- Query all subjects for one student.
- Retrieve a particular result.

**Learning objective:** Understand composite keys and item collections.

## Challenge 3: Pending Orders

Requirements:

- Create an Orders table.
- Add a GSI for order status.
- Insert pending and completed orders.
- Query pending orders through the GSI.

**Learning objective:** Understand secondary indexes.

## Challenge 4: Inventory Protection

Requirements:

- Create a product inventory table.
- Store stock quantity.
- Update stock using a condition expression.
- Prevent negative inventory.

**Learning objective:** Understand conditional writes and concurrency control.

## Challenge 5: Temporary Sessions

Requirements:

- Store session records.
- Configure TTL.
- Set expiration timestamps.
- Verify that expired records are treated as invalid by the application.

**Learning objective:** Understand TTL and expiration logic.

## Challenge 6: Event-Driven Order Processing

Requirements:

- Enable DynamoDB Streams.
- Configure a Lambda consumer.
- Detect new orders.
- Generate a notification event.
- Make event processing idempotent.

**Learning objective:** Understand CDC and event-driven architecture.

## Challenge 7: Multi-Region Architecture

Design a global application.

Requirements:

- Select two or more supported Regions for an MREC design.
- Explain local reads and writes.
- Explain replication delay.
- Explain conflict resolution.
- Design a regional failure strategy.

**Learning objective:** Understand global tables.

## Challenge 8: Performance Investigation

Simulate a popular product receiving concentrated traffic.

Requirements:

- Identify the hot-key problem.
- Propose a partition-key redesign.
- Evaluate write sharding.
- Explain how the application retrieves aggregated results.

**Learning objective:** Understand distributed workload design.

---

# 44. 📖 Complete Glossary

| Term | Meaning |
|---|---|
| DynamoDB | AWS managed NoSQL database |
| NoSQL | Non-relational database family |
| Serverless | Infrastructure managed by the cloud provider |
| Distributed system | System operating across multiple computing resources |
| Table | Collection of DynamoDB items |
| Item | Individual record |
| Attribute | Named piece of information |
| Primary key | Unique item identifier |
| Partition key | Key used to distribute and locate data |
| Sort key | Key used to organize items within a collection |
| Composite key | Combination of partition and sort keys |
| Hashing | Mapping an input to a hash value |
| Partition | Managed storage allocation |
| Cardinality | Number of distinct values |
| Hot partition | Concentrated traffic on a partition |
| Sharding | Dividing workload or data across multiple logical partitions |
| CRUD | Create, Read, Update, Delete |
| Query | Retrieve items using a partition-key value |
| Scan | Examine items across a table or index |
| GSI | Global Secondary Index |
| LSI | Local Secondary Index |
| Sparse index | Index containing only qualifying items |
| Denormalization | Intentional data duplication |
| Access pattern | A defined way an application retrieves or updates data |
| Pagination | Dividing large results into smaller pages |
| RCU | Read Capacity Unit |
| WCU | Write Capacity Unit |
| RRU | Read Request Unit |
| WRU | Write Request Unit |
| On-demand | Pay-per-request capacity mode |
| Provisioned | Capacity configured by the user |
| Auto Scaling | Automatic adjustment of provisioned capacity |
| DAX | DynamoDB Accelerator |
| Cache | Temporary fast-access data storage |
| CDC | Change Data Capture |
| Stream | Ordered record of table changes |
| TTL | Time to Live |
| PITR | Point-in-Time Recovery |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| IAM | Identity and Access Management |
| KMS | Key Management Service |
| VPC | Virtual Private Cloud |
| TLS | Transport Layer Security |
| ACID | Atomicity, Consistency, Isolation, Durability |
| Transaction | Group of operations treated as one logical unit |
| Idempotency | Repeated operation produces no unintended additional effect |
| MREC | Multi-Region Eventual Consistency |
| MRSC | Multi-Region Strong Consistency |
| Replica | Another copy of data |
| Availability Zone | Isolated AWS infrastructure location |
| Region | Geographical AWS infrastructure area |
| PartiQL | SQL-compatible query language |
| Boto3 | AWS SDK for Python |
| Lambda | Serverless compute service |
| API Gateway | Managed API service |
| S3 | AWS object-storage service |
| Redshift | AWS cloud data warehouse |
| CloudWatch | AWS monitoring service |
| CloudTrail | AWS account activity and API event logging |
| Exponential backoff | Retry strategy using increasing delays |
| Jitter | Randomized delay added to retry intervals |

---

# 45. ✅ Final Knowledge Checklist

Before marking this technology complete, make sure you can explain each item without simply memorizing the heading.

## Foundations

- [ ] Explain what DynamoDB is.
- [ ] Explain why NoSQL databases exist.
- [ ] Distinguish key-value and document models.
- [ ] Explain OLTP and OLAP.
- [ ] Explain serverless architecture.

## Architecture

- [ ] Explain DynamoDB's managed distributed architecture.
- [ ] Explain Regions and Availability Zones.
- [ ] Explain tables, items and attributes.
- [ ] Explain how partition hashing works.
- [ ] Explain horizontal scaling.

## Data Modeling

- [ ] Design simple primary keys.
- [ ] Design composite primary keys.
- [ ] Explain item collections.
- [ ] Design access patterns.
- [ ] Explain single-table and multi-table designs.
- [ ] Explain denormalization.
- [ ] Identify hot partitions.
- [ ] Explain write sharding.

## Database Operations

- [ ] Use PutItem.
- [ ] Use GetItem.
- [ ] Use UpdateItem.
- [ ] Use DeleteItem.
- [ ] Understand Query and Scan.
- [ ] Understand expressions.
- [ ] Use conditional writes.
- [ ] Implement pagination.

## Advanced Database Features

- [ ] Explain GSI and LSI.
- [ ] Explain sparse indexes.
- [ ] Explain read consistency.
- [ ] Explain ACID transactions.
- [ ] Explain DAX.
- [ ] Explain DynamoDB Streams.
- [ ] Explain TTL.
- [ ] Explain PartiQL.

## Distributed Systems

- [ ] Explain MREC.
- [ ] Explain MRSC.
- [ ] Explain replication.
- [ ] Explain conflict resolution.
- [ ] Explain idempotency.
- [ ] Explain disaster recovery.
- [ ] Explain RPO and RTO.

## Security and Operations

- [ ] Explain IAM policies and roles.
- [ ] Explain least privilege.
- [ ] Explain encryption at rest and in transit.
- [ ] Explain VPC endpoints.
- [ ] Explain PITR.
- [ ] Explain CloudWatch metrics.
- [ ] Troubleshoot throttling.
- [ ] Understand cost optimization.

## Implementation

- [ ] Connect using Python Boto3.
- [ ] Perform CRUD operations.
- [ ] Implement Query.
- [ ] Implement conditional updates.
- [ ] Understand Node.js integration.
- [ ] Design a complete application data model.
- [ ] Understand event-driven integration.

---

# 🏁 FINAL MISSION

You have now studied Amazon DynamoDB from its fundamentals to its advanced distributed-system capabilities.

But remember one thing:

**Knowing the API is not the same as knowing the database.**

A developer knows how to call:

```python
table.put_item(...)
```

A database engineer understands:

- Why that item has a particular partition key.
- How the key distributes workload.
- Which access pattern it supports.
- Whether an index is required.
- What happens during concurrent updates.
- How retries affect correctness.
- What happens during a regional failure.
- How much the operation costs.
- How the system will behave when millions of requests arrive.

That is the difference between simply using DynamoDB and engineering with DynamoDB.

🦚 **A little final reminder from your learning companion:**

Don't be afraid of big technical concepts. A distributed database, a transaction, a hash function or a replication protocol may sound intimidating when you first encounter it.

Break it into smaller pieces.

Understand the problem first. Then understand the mechanism. Then write the code. Finally, test what happens when something goes wrong.

And please, don't just memorize those 25 interview questions and declare yourself a database architect. 😂

Build the project. Break it. Debug it. Fix it.

That's how real engineering knowledge grows.

**Tier C — Technology 09/12: Amazon DynamoDB — Complete Conceptual Study.**
