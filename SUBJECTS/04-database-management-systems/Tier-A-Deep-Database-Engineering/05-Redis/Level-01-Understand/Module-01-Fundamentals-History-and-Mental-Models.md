# 🔴 REDIS — LEVEL 01 — MODULE 01
# FUNDAMENTALS, HISTORY AND MENTAL MODELS

### From Absolute Zero to Professional Conceptual Understanding

> 🧠 Learn like a curious 10-year-old.  
> 🔬 Question like a scientist.  
> 💻 Think like a programmer.  
> 🚀 Understand like a database engineer.

| Information | Details |
|---|---|
| Database | Redis |
| Tier | Tier A — Deep Database Engineering |
| Level | L01 — Understand |
| Module | M01 |
| Module name | Redis Fundamentals, History and Mental Models |
| Difficulty | Beginner → Intermediate → Advanced |
| Prerequisites | No database knowledge required |
| Main objective | Understand Redis, its purpose, architecture and real-world role |

---

# 🌍 00. OUR MISSION — WHY ARE WE HERE?

Imagine tum ek application use kar rahe ho.

Tumne shopping application open ki.

Screen par immediately ye information appear hoti hai:

- Product name.
- Product price.
- Product rating.
- Available stock.
- Shopping cart.
- User login status.
- Recommended products.

Ab imagine karo ki application ke paas 10 lakh users hain.

Har second thousands of requests aa rahi hain.

Kuch users same product dekh rahe hain.

Kuch users login kar rahe hain.

Kuch users cart update kar rahe hain.

Kuch users leaderboard check kar rahe hain.

Application ko bahut saara data repeatedly access karna pad raha hai.

Aur yahin se ek engineering problem start hoti hai.

### The problem 😵‍💫

```text
                  1,00,000 USERS
                        |
                        |
                        v
                  APPLICATION
                        |
                        |
                        v
                 PRIMARY DATABASE
                        |
              +---------+---------+
              |         |         |
              v         v         v
            READ      READ      READ
              |         |         |
              v         v         v
           PRODUCT   PRODUCT   PRODUCT
              |         |         |
              +---------+---------+
                        |
                        v
                 REPEATED WORK
```

Database ko same information repeatedly provide karni pad sakti hai.

Isse unnecessary workload increase ho sakta hai.

Possible consequences:

- Increased response latency.
- Higher CPU and storage workload.
- Increased infrastructure cost.
- Reduced application responsiveness.
- Poor user experience.

Now imagine ek intelligent fast-access layer available ho jo frequently needed information ko quickly provide kar sake.

**That is where Redis becomes interesting.** 🔴

Lekin Redis ko samajhne se pehle humein database ki duniya samajhni hogi.

---

# 🧭 01. MODULE LEARNING MAP

Is module mein hum 12 major learning domains cover karenge.

| Domain | What we will understand |
|---|---|
| D01 | Data and Information Fundamentals |
| D02 | What Is a Database? |
| D03 | Evolution and Types of Databases |
| D04 | Why Modern Applications Need Fast Data Access |
| D05 | Introduction to Redis |
| D06 | Redis History and Evolution |
| D07 | Key-Value Data Model |
| D08 | In-Memory Computing |
| D09 | Redis Architecture and Client-Server Mental Model |
| D10 | Redis Use Cases and Industry Applications |
| D11 | Redis Advantages, Limitations and Trade-offs |
| D12 | Redis Ecosystem and Technology Awareness |

By the end, you should be able to explain Redis to a complete beginner and also defend your technical understanding in an engineering discussion.

---

# 🧒 D01 — UNDERSTANDING DATA AND INFORMATION

## 1.1 What is Data?

Suppose tumhare paas ye information hai:

```text
Aman
19
CSE
Second Year
```

These are individual pieces of data.

Data represents facts, observations or values.

Examples:

- A student's name.
- A person's age.
- A product's price.
- A temperature reading.
- A bank transaction.
- A message.
- A photograph.
- A geographical location.

Computers work with data.

But computers need a way to store, organise, process and retrieve it.

### Imagine this situation

Tum apne school mein 100 students ke names remember karna chahte ho.

Initially, you may remember five names.

Then ten.

Then fifty.

But after some time, it becomes difficult.

What do you do?

You write them in a notebook.

That notebook becomes an external memory for you.

Computers also need organised storage.

This is one of the fundamental reasons databases exist.

## 1.2 Data vs Information

These two terms are related, but not identical.

Imagine you have:

```text
19
```

This is a value.

But what does 19 mean?

- Age?
- Marks?
- Number of students?
- Product quantity?

Without context, its meaning is unclear.

Now consider:

```text
Student Age = 19
```

The value has context.

It becomes meaningful information.

| Data | Information |
|---|---|
| 19 | Student age is 19 |
| 65000 | Laptop price is ₹65,000 |
| 98.6 | Temperature measurement |
| Aman | Student named Aman |
| 101 | Student ID 101 |

### Mental model 🧠

```text
RAW DATA
    |
    v
ORGANISATION
    |
    v
CONTEXT
    |
    v
MEANINGFUL INFORMATION
```

Data becomes useful when it is organised and interpreted in context.

## 1.3 What Are Different Forms of Data?

Computers store many kinds of information.

### A. Text Data

```text
"Hello World"
"Aman Singh"
"Computer Science"
```

### B. Numerical Data

```text
10
500
99.5
-25
```

### C. Boolean Data

Boolean data represents two logical states.

```text
true
false
```

For example:

```text
is_logged_in = true
is_verified = false
```

### D. Structured Data

Data that follows a predefined organisation.

Example:

| Student ID | Name | Age |
|---|---|---|
| 101 | Aman | 19 |
| 102 | Rahul | 20 |
| 103 | Sneha | 19 |

### E. Semi-Structured Data

Data that has some organisation but does not necessarily follow a fixed table structure.

Example JSON:

```json
{
  "name": "Aman",
  "age": 19,
  "skills": ["C", "Python", "Java"]
}
```

### F. Unstructured Data

Information without a fixed tabular structure.

Examples:

- Images.
- Audio.
- Video.
- Free-form documents.

Different database technologies are designed to manage different data models and workloads.

---

# 🏛️ D02 — WHAT IS A DATABASE?

## 2.1 Imagine a Digital Library 📚

Suppose your school has 20,000 books.

Every book has:

- A title.
- An author.
- A category.
- A unique identification number.

Students want to search for books.

Teachers want to update records.

The librarian wants to remove outdated entries.

Managing everything manually becomes difficult.

Now imagine a computer system that can perform these tasks.

That is the basic idea behind a database.

### Definition

A database is an organised collection of data that can be stored, managed, retrieved and modified.

A database is not simply a folder containing files.

It provides a structured way to work with information.

## 2.2 What Problems Does a Database Solve?

Imagine an online university system.

It needs to manage:

```text
STUDENTS
COURSES
FACULTY
ATTENDANCE
EXAMINATIONS
RESULTS
PAYMENTS
```

Without a database, the application would need to manage information through scattered files and custom storage logic.

Possible problems:

1. Duplicate information.
2. Difficult searching.
3. Incorrect updates.
4. Difficult concurrent access.
5. Poor data organisation.
6. Difficult backup and recovery.
7. Security problems.
8. Application complexity.

Databases provide mechanisms to solve many of these problems.

## 2.3 Basic Database Operations

Most database systems provide ways to perform four fundamental operations.

These are commonly called CRUD.

| Operation | Full form | Meaning |
|---|---|---|
| C | Create | Add information |
| R | Read | Retrieve information |
| U | Update | Modify information |
| D | Delete | Remove information |

### Example: Student Record

Imagine the following student record:

```text
ID: 101
Name: Aman
Branch: CSE
Year: 2
```

Create:

```text
Add a new student.
```

Read:

```text
Find student 101.
```

Update:

```text
Change the student's year.
```

Delete:

```text
Remove student 101.
```

### Visualisation

```text
                 DATABASE
                     |
          +----------+----------+
          |          |          |
          v          v          v
        CREATE      READ      UPDATE
          |          |          |
          +----------+----------+
                     |
                     v
                   DELETE
```

Redis also provides these capabilities, but its commands and data models differ from traditional relational databases.

## 2.4 Database vs DBMS

Students often confuse these two terms.

Let's separate them.

**Database:** The organised collection of data.

**DBMS:** Database Management System — the software used to manage databases.

Imagine:

```text
BOOKS = Database
LIBRARIAN SYSTEM = DBMS
```

The books are the stored information.

The librarian system helps manage those books.

Examples of DBMS technologies:

- PostgreSQL.
- MySQL.
- MongoDB.
- Redis.
- SQLite.

## 2.5 Database vs Database Server

A database server is a running software service that accepts database requests.

For Redis:

```text
REDIS SERVER PROCESS
        |
        v
ACCEPT CLIENT CONNECTIONS
        |
        v
PROCESS REDIS COMMANDS
        |
        v
MANAGE DATA
        |
        v
RETURN RESPONSES
```

Redis can run as a server process on a computer.

Applications connect to it through compatible clients.

---

# 🌐 D03 — EVOLUTION AND TYPES OF DATABASES

## 3.1 Why Did Different Database Models Develop?

Imagine storing information about 1 million students.

One system might need tables and relationships.

Another might need flexible documents.

Another might need extremely fast counters.

Another might need geographical relationships.

One storage model cannot be ideal for every workload.

As computing requirements evolved, different database models developed.

## 3.2 Relational Databases

Imagine a school register.

Information is organised into tables.

```text
STUDENT

+--------+--------+-----+
| ID     | NAME   | AGE |
+--------+--------+-----+
| 101    | Aman   | 19  |
| 102    | Rahul  | 20  |
| 103    | Sneha  | 19  |
+--------+--------+-----+
```

Tables contain rows and columns.

Relational databases use relationships between tables and commonly support SQL.

Examples:

- PostgreSQL.
- MySQL.
- SQLite.

### Where are they useful?

- Banking applications.
- Enterprise systems.
- Financial records.
- Student management.
- Inventory management.

## 3.3 Document Databases

Imagine every student has a separate digital file.

```json
{
  "id": 101,
  "name": "Aman",
  "age": 19,
  "branch": "CSE",
  "skills": [
    "Python",
    "C",
    "Java"
  ]
}
```

Each record is stored as a document.

Example: MongoDB.

Useful for applications with flexible document-oriented data models.

## 3.4 Key-Value Databases

Imagine a cupboard.

Every box has a unique label.

You use the label to locate the box.

```text
student:name → Aman
student:age  → 19
student:roll → 101
```

This is the basic intuition behind a key-value data model.

Redis supports this model and extends it with rich data structures.

## 3.5 Wide-Column Databases

Imagine a very large table-like structure designed for distributed workloads.

Rows can contain different sets of columns.

Example: Apache Cassandra.

Commonly used in large-scale distributed data systems.

## 3.6 Graph Databases

Imagine a social network.

```text
AMAN
  |
  +------ FRIEND OF ------ RAHUL
  |
  +------ FRIEND OF ------ SNEHA
```

The important information is not just the individual people.

It is also the relationships between them.

Example: Neo4j.

## 3.7 Vector Databases

Imagine representing the meaning of a sentence as a collection of numerical values.

```text
"How to learn Python?"
       |
       v
[0.21, 0.87, -0.15, ...]
```

A vector database helps store and search vectors using similarity-based techniques.

Example: Qdrant.

## 3.8 Database Comparison

| Database model | Main idea | Example |
|---|---|---|
| Relational | Tables and relationships | PostgreSQL |
| Document | Flexible documents | MongoDB |
| Key-value | Keys and values | Redis |
| Wide-column | Distributed column families | Cassandra |
| Graph | Nodes and relationships | Neo4j |
| Vector | Numerical vectors and similarity | Qdrant |

### Important engineering lesson

A database should be selected according to the application's requirements.

Popularity is not a technical justification.

---

# ⚡ D04 — WHY MODERN APPLICATIONS NEED FAST DATA ACCESS

Now we reach the problem that makes Redis particularly interesting.

## 4.1 Imagine an E-Commerce Website

Suppose 10,000 users open the same product page.

Every request needs:

```text
Product Name
Price
Rating
Description
Availability
```

The application retrieves this information from its primary database.

Now imagine this happens repeatedly.

```text
USER 1 ----\
USER 2 -----\
USER 3 ------> APPLICATION ----> DATABASE
USER 4 -----/
USER 5 ----/
```

The database may need to perform many repeated operations.

Not every request is necessarily expensive, but repeated work can create unnecessary load.

## 4.2 What Is Latency?

Latency is the time taken for an operation or request to complete.

Imagine you ask a teacher a question.

If the teacher answers in 1 second, the response feels immediate.

If the answer takes 10 seconds, you notice the delay.

That delay is analogous to latency.

For applications:

```text
REQUEST SENT
     |
     v
PROCESSING
     |
     v
RESPONSE RECEIVED
```

The elapsed time between sending the request and receiving the response is request latency.

## 4.3 What Is Throughput?

Throughput measures how much work a system completes per unit of time.

Imagine a cashier.

Cashier A serves 10 customers per minute.

Cashier B serves 30 customers per minute.

Cashier B has higher throughput.

For databases, throughput may be measured in:

- Operations per second.
- Requests per second.
- Transactions per second.

### Latency vs Throughput

| Latency | Throughput |
|---|---|
| Time for an operation | Work completed per unit of time |
| Measured in time units | Measured in operations or requests per time unit |
| Lower is generally desirable | Higher is generally desirable |

A system can have high throughput but still have poor tail latency.

Both metrics matter.

## 4.4 What Is Caching?

Imagine your teacher repeatedly asks for the same textbook.

Instead of going to the library every time, you keep a copy on your desk.

Now the textbook is quickly available.

This is caching.

A cache stores copies of information that can be retrieved more quickly than repeatedly obtaining them from the original source.

### Cache architecture

```text
                 USER
                   |
                   v
              APPLICATION
                   |
                   v
                CACHE
                   |
            +------+------+
            |             |
            v             v
          HIT           MISS
            |             |
            v             v
        RETURN DATA   PRIMARY DB
                          |
                          v
                     FETCH DATA
                          |
                          v
                    UPDATE CACHE
                          |
                          v
                     RETURN DATA
```

### Cache hit

The required information is already available in the cache.

### Cache miss

The required information is not available in the cache.

### Cache invalidation

The application removes or updates cached information when it becomes stale.

### Why is invalidation difficult?

Suppose:

```text
PRODUCT PRICE = ₹50,000
```

Redis stores this value.

Then the primary database updates the price:

```text
NEW PRICE = ₹55,000
```

But Redis still contains:

```text
₹50,000
```

The application may now show an outdated price.

This is called stale cached data.

Cache invalidation is one of the important challenges in distributed application design.

## 4.5 Why Not Cache Everything?

Because caching has costs.

- RAM is limited.
- Memory is expensive.
- Cached information can become outdated.
- Cache management adds complexity.
- Cache misses still need handling.
- Cache failures must be considered.

Caching is an engineering decision, not a universal solution.

## 4.6 What Is an In-Memory Data Store?

An in-memory data store primarily maintains its active dataset in RAM.

RAM provides very fast access compared with ordinary persistent storage.

Redis is an important example.

But remember:

Redis supports persistence options too.

"In-memory" does not mean that Redis is incapable of saving data to disk.

It means that its active data-management model is primarily memory-oriented.

---

# 🔴 D05 — INTRODUCTION TO REDIS

## 5.1 What Is Redis?

Redis is an in-memory data structure server.

Let's understand every word.

### Redis

The name of the technology.

### In-memory

Its active dataset is primarily maintained in memory.

### Data structure

It supports specialised ways of organising information.

### Server

It runs as a server process and accepts commands from clients.

### Complete understanding

Redis allows applications to store, retrieve and manipulate information using keys and specialised data structures.

## 5.2 Why Is Redis Different?

Traditional key-value storage might allow:

```text
name → Aman
age  → 19
```

Redis supports richer structures.

For example:

```text
STRING      → Single value
HASH        → Field-value pairs
LIST        → Ordered elements
SET         → Unique elements
SORTED SET  → Ranked elements
STREAM      → Ordered events
```

This makes Redis useful for many application patterns.

## 5.3 Redis Is More Than a Cache

This is an important concept.

Redis can be used as:

| Role | Example |
|---|---|
| Cache | Product information |
| Session store | Login sessions |
| Counter system | Page views |
| Ranking engine | Game leaderboard |
| Messaging mechanism | Notifications |
| Event data structure | Activity events |
| Temporary storage | OTP information |
| Coordination mechanism | Distributed workflows |

The actual design depends on workload requirements.

## 5.4 Redis Is Not a Replacement for Every Database

Imagine a banking system.

It needs durable financial records and carefully controlled transactions.

A relational database may be the appropriate primary system of record.

Redis may support:

- Login sessions.
- Temporary state.
- Rate limiting.
- Caching.
- Selected real-time operations.

A multi-database architecture can use different technologies for different responsibilities.

### Example architecture

```text
                  BANKING APP
                       |
                       v
                   BACKEND API
                       |
             +---------+---------+
             |                   |
             v                   v
          REDIS              POSTGRESQL
             |                   |
             v                   v
         SESSIONS             ACCOUNTS
         CACHE                TRANSACTIONS
         RATE LIMITS          DURABLE RECORDS
```

This is an example architecture, not a universal banking design.

---

# 🕰️ D06 — REDIS HISTORY AND EVOLUTION

## 6.1 Who Created Redis?

Redis originated as an open-source project created by Salvatore Sanfilippo.

The project began in 2009.

Its development was motivated by the need for fast data access and useful in-memory data structures.

Redis evolved from a relatively simple key-value system into a more capable data structure server.

## 6.2 Why Was Redis Important?

Traditional database access patterns did not always provide the performance or convenience required by every real-time workload.

Redis introduced a combination of:

- Memory-oriented data access.
- Rich data structures.
- Simple command-based interaction.
- Expiration.
- Persistence options.
- Replication.
- Programmability.
- Distributed deployment capabilities.

This combination made Redis useful in many different applications.

## 6.3 Conceptual Evolution

```text
              2009
                |
                v
         REDIS PROJECT BEGINS
                |
                v
        BASIC KEY-VALUE MODEL
                |
                v
       RICH DATA STRUCTURES
                |
                v
          PERSISTENCE
                |
                v
           REPLICATION
                |
                v
       ADVANCED PROGRAMMABILITY
                |
                v
       DISTRIBUTED CAPABILITIES
                |
                v
        MODERN REDIS ECOSYSTEM
```

This is a conceptual history, not a complete release timeline.

## 6.4 Redis Today

Redis has evolved into a broader ecosystem.

Depending on the product, version and distribution, Redis-related capabilities may include:

- Core data structures.
- Persistence.
- Replication.
- Cluster support.
- Lua scripting.
- Redis Functions.
- JSON capabilities.
- Time-series capabilities.
- Vector search capabilities.
- Additional probabilistic structures.

Some specialised capabilities are provided through modules or specific distributions.

Do not assume every Redis installation has identical features.

## 6.5 Licensing Awareness

Licensing is important for software engineers.

Redis licensing has changed over time.

When studying a particular release, check its actual licence rather than assuming all releases use identical terms.

Important distinctions:

- Redis project.
- Specific Redis release.
- Redis Open Source distribution.
- Redis commercial offerings.
- Third-party integrations.

Official licence and project information should be consulted before using Redis in commercial redistribution or hosted-service scenarios.

---

# 🔑 D07 — THE KEY-VALUE MENTAL MODEL

This is one of the most important concepts in Redis.

## 7.1 Imagine a Cupboard

Suppose your cupboard has boxes.

Each box has a label.

```text
LABEL             CONTENT

BOX-A         →   Books
BOX-B         →   Clothes
BOX-C         →   Notebook
```

You do not need to open every box.

You use the label to find the correct box.

A key-value system works using a similar concept.

```text
KEY             VALUE

student:name → Aman
student:age  → 19
student:roll → 101
```

The key identifies an entry.

The value contains the associated information.

## 7.2 What Is a Key?

A key is the identifier used to access a stored entry.

Example:

```text
student:name
```

This is a key.

## 7.3 What Is a Value?

A value is the information associated with a key.

Example:

```text
Aman
```

This is the value.

### Visualisation

```text
        KEY                VALUE
          |                  |
          v                  v
    student:name  -------> Aman
```

## 7.4 Key Naming

Bad key names:

```text
a
b
x1
temp
data
```

Better key names:

```text
student:101:name
student:101:branch
product:500:price
session:user:101
```

Why?

Because good names communicate meaning.

The colon is a naming convention.

It does not create an actual folder hierarchy inside Redis.

## 7.5 Redis Basic Commands

Let's perform some operations.

### Store a value

```redis
SET student:name "Aman"
```

### Retrieve a value

```redis
GET student:name
```

Output:

```text
"Aman"
```

### Update a value

```redis
SET student:name "Rahul"
```

### Check existence

```redis
EXISTS student:name
```

### Delete a key

```redis
DEL student:name
```

### Check key type

```redis
TYPE student:name
```

These commands introduce the basic Redis interaction model.

## 7.6 Why Are Keys Important?

Applications use keys to identify information.

Poor key design can create problems:

- Difficult debugging.
- Naming collisions.
- Confusing ownership.
- Difficult maintenance.
- Unclear expiration policies.

A consistent naming convention is part of good database engineering.

---

# 🧠 D08 — IN-MEMORY COMPUTING

Now let's understand the word that makes Redis particularly interesting.

**In-memory.**

## 8.1 Computer Storage Hierarchy

Imagine your room.

You have:

- Your hand.
- Your study desk.
- Your cupboard.
- A storage room.

Different places have different access speeds and capacities.

Computers also have different storage layers.

| Component | Analogy | Purpose |
|---|---|---|
| CPU registers | Information in your hand | Very fast working storage |
| CPU cache | Nearby notebook | Fast data access |
| RAM | Study table | Active working memory |
| SSD | Cupboard | Persistent storage |
| HDD | Warehouse | Large persistent storage |

This is a simplified analogy. Actual computer memory architecture is more detailed.

## 8.2 What Is RAM?

RAM stands for Random Access Memory.

It is working memory used by a computer while programs execute.

When a program needs information, it may keep that information in RAM for fast access.

### Why is RAM important?

Because accessing information from RAM is generally much faster than accessing ordinary SSD or HDD storage.

But RAM has limitations:

1. Limited capacity.
2. Higher cost per unit of capacity than many storage devices.
3. Volatility.

## 8.3 What Does Volatile Mean?

Imagine writing a message on a whiteboard.

You turn off the lights and someone erases the board.

The information disappears.

RAM is volatile.

Its contents are not inherently preserved when power is lost.

This is why persistent storage mechanisms matter.

## 8.4 Why Does Redis Use Memory?

Redis is designed around efficient access to an active in-memory dataset.

This makes it suitable for workloads requiring low-latency operations.

Examples:

- Frequently accessed data.
- Counters.
- Sessions.
- Leaderboards.
- Real-time state.
- Temporary information.

## 8.5 Does Redis Store Data Only in RAM?

No.

This is a common misunderstanding.

Redis supports persistence mechanisms.

Two major persistence approaches are:

**RDB:** Creates point-in-time snapshots of the dataset.

**AOF:** Records write operations in an append-only log.

We will study both in Level 03 and Level 05.

The key distinction is:

- RAM is used for the active dataset.
- Persistence mechanisms can preserve information on disk.

## 8.6 Why Is Redis Fast?

Several factors contribute.

1. Active dataset operations primarily happen in memory.
2. Redis provides specialised data structures.
3. Many commands have efficient algorithmic complexity.
4. Its architecture is designed for efficient command processing.
5. It uses optimised internal representations.
6. It provides efficient client-server communication.

But performance also depends on:

- CPU.
- Network.
- Dataset size.
- Command complexity.
- Memory allocation.
- Persistence configuration.
- Concurrency.
- Deployment architecture.

**Never explain Redis performance using only the sentence "because it uses RAM."**

That is incomplete engineering reasoning.

## 8.7 RAM vs Disk — Practical Example

Imagine retrieving a frequently used value.

```text
                REQUEST
                   |
                   v
              DATA LOCATION
                   |
             +-----+-----+
             |           |
             v           v
            RAM         DISK
             |           |
             v           v
         MEMORY       STORAGE
         ACCESS       ACCESS
```

RAM is generally much faster to access.

However, persistent storage offers different capacity, durability and cost characteristics.

The engineering decision is about balancing these properties.

---

# 🏗️ D09 — REDIS ARCHITECTURE AND CLIENT-SERVER MENTAL MODEL

## 9.1 What Is a Server?

Imagine a restaurant.

Customers request food.

The restaurant receives the requests, processes them and returns food.

A server works similarly.

It receives requests and provides services.

## 9.2 What Is a Client?

A client is a program that requests a service from a server.

Examples:

- Redis CLI.
- Python application.
- Node.js application.
- Java application.

## 9.3 Redis Client-Server Architecture

```text
                 APPLICATIONS
                      |
         +------------+------------+
         |            |            |
         v            v            v
       PYTHON       NODE.JS       JAVA
         |            |            |
         +------------+------------+
                      |
                      v
                 REDIS CLIENT
                      |
                      v
                NETWORK CONNECTION
                      |
                      v
                +-------------+
                | REDIS SERVER|
                +-------------+
                |             |
                |  COMMANDS   |
                |             |
                | DATA MODEL  |
                |             |
                |  MEMORY     |
                |             |
                | PERSISTENCE |
                +-------------+
```

This is a conceptual overview.

The detailed internal architecture will be investigated in Level 03.

## 9.4 How Does Communication Happen?

Imagine Python wants to store a student's name.

The application sends:

```redis
SET student:name "Aman"
```

Redis processes the command and sends a response.

```text
PYTHON APPLICATION
       |
       | SET student:name Aman
       |
       v
REDIS SERVER
       |
       | Process command
       |
       v
STORE INFORMATION
       |
       v
RETURN RESPONSE
       |
       v
PYTHON APPLICATION
```

The client does not directly manipulate Redis's internal memory.

It communicates through the supported protocol.

## 9.5 What Is a Redis Command?

A command is an instruction sent to Redis.

Examples:

| Command | Purpose |
|---|---|
| PING | Test server responsiveness |
| SET | Store a string value |
| GET | Retrieve a string value |
| DEL | Delete a key |
| EXISTS | Check key existence |
| INCR | Increment a counter |
| EXPIRE | Set key expiration |
| TTL | Inspect remaining expiration |

## 9.6 What Is RESP?

RESP stands for Redis Serialization Protocol.

It is the protocol used for communication between Redis clients and servers.

Think of it as a common language.

```text
PYTHON CLIENT
      |
      v
RESP REQUEST
      |
      v
REDIS SERVER
      |
      v
RESP RESPONSE
      |
      v
PYTHON CLIENT
```

The client and server use this protocol to exchange commands and results.

We will investigate its structure in Level 02.

## 9.7 What Is a Redis Instance?

A Redis instance generally refers to a running Redis server process.

One Redis instance can manage many keys.

It can serve multiple connected clients.

```text
             REDIS INSTANCE
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      CLIENT 1    CLIENT 2    CLIENT 3
        |           |           |
        +-----------+-----------+
                    |
                    v
              REDIS KEYSPACE
```

## 9.8 What Happens When Redis Receives a Request?

Consider:

```redis
SET student:name "Aman"
```

Conceptually:

1. Client prepares the request.
2. Request travels to Redis.
3. Redis parses the protocol.
4. Redis identifies the command.
5. Redis executes the operation.
6. Redis updates the relevant data structure.
7. Redis generates a response.
8. Client receives the response.

```text
CLIENT
  |
  v
REQUEST
  |
  v
NETWORK
  |
  v
PROTOCOL PARSING
  |
  v
COMMAND IDENTIFICATION
  |
  v
COMMAND EXECUTION
  |
  v
DATA UPDATE
  |
  v
RESPONSE
  |
  v
CLIENT
```

This is the conceptual execution path.

We will investigate the actual server event loop and command-processing implementation in L03.

---

# 🏢 D10 — REDIS USE CASES AND INDUSTRY APPLICATIONS

Now we connect everything to actual engineering problems.

Redis becomes much easier to understand when we see the problems it solves.

## 10.1 Application Caching

### Problem

An application repeatedly requests the same product information.

### Solution

Keep frequently accessed information in Redis.

```text
APPLICATION
    |
    v
REDIS
    |
    +---- CACHE HIT ----> RETURN
    |
    +---- CACHE MISS ---> PRIMARY DB
                              |
                              v
                         SAVE CACHE
```

### Where used?

- E-commerce.
- News platforms.
- Social media.
- Content delivery backends.
- Application APIs.

## 10.2 Session Management

### Problem

Users log into applications.

The application needs to maintain session information.

### Solution

Store session state in Redis with suitable expiration.

Example:

```text
session:user:101 → active
```

### Where used?

- University portals.
- E-commerce.
- SaaS platforms.
- Web applications.

Security note: Session identifiers must be unpredictable, protected and appropriately invalidated.

## 10.3 Rate Limiting

### Problem

A user sends too many API requests.

This may cause:

- Resource exhaustion.
- Abuse.
- Automated attacks.
- Unfair usage.

### Solution

Maintain request counters and enforce limits.

Example:

```text
user:101:requests → 20
```

Redis atomic operations and expiration can support rate-limiting implementations.

### Where used?

- Authentication APIs.
- Public APIs.
- Payment APIs.
- SaaS platforms.

## 10.4 Gaming Leaderboards

### Problem

A game needs to rank millions of players.

### Solution

Use Sorted Sets.

```text
PLAYER → SCORE

Aman  → 1200
Rahul → 1500
Sneha → 1800
```

The Sorted Set supports score-based ranking.

## 10.5 Real-Time Counters

### Problem

A website wants to track page views.

### Solution

Use atomic increment commands.

```redis
INCR page:views
```

## 10.6 Messaging and Event Processing

### Problem

Applications need to exchange messages or process event history.

Redis provides:

- Pub/Sub.
- Streams.

They have different delivery and storage semantics.

Pub/Sub is useful for live message distribution.

Streams provide stored entries and consumer-group capabilities.

## 10.7 Geospatial Applications

### Problem

A food-delivery application wants to locate nearby restaurants.

Redis provides geospatial commands.

Possible applications:

- Restaurant discovery.
- Nearby stores.
- Delivery tracking.
- Location-based services.

## 10.8 Temporary Information

### Problem

An OTP should expire automatically.

### Solution

Store it with a TTL.

```redis
SET otp:101 482193 EX 60
```

The key receives a 60-second expiration.

## 10.9 Summary — Industry Mapping

| Industry problem | Redis capability |
|---|---|
| Repeated database reads | Caching |
| User sessions | Key-value storage and TTL |
| Too many API requests | Counters and expiration |
| Gaming rankings | Sorted Sets |
| Real-time counters | Atomic increments |
| Event history | Streams |
| Live notifications | Pub/Sub |
| Nearby locations | Geospatial |
| Unique visitor estimation | HyperLogLog |
| Boolean activity tracking | Bitmaps |

---

# ⚖️ D11 — REDIS ADVANTAGES, LIMITATIONS AND TRADE-OFFS

A good engineer does not blindly praise a technology.

A good engineer understands both its strengths and weaknesses.

## 11.1 Redis Advantages

### A. Low-latency data access

Its memory-oriented architecture supports very fast access for suitable workloads.

### B. Rich data structures

It provides structures for many different application problems.

### C. Atomic commands

Many individual operations execute atomically.

### D. Expiration

Keys can automatically expire.

### E. Persistence

Redis supports persistence mechanisms.

### F. Replication

Redis can maintain replicas.

### G. Broad language support

Clients are available for many programming languages.

### H. Versatile application patterns

Redis can support caching, counters, rankings, sessions and messaging.

## 11.2 Redis Limitations

### A. Memory capacity

An active dataset must be accommodated within the available memory budget.

### B. RAM cost

Large datasets may become expensive to maintain entirely in memory.

### C. Complex relational queries

Redis is not a direct replacement for SQL joins and relational query capabilities.

### D. Cache invalidation complexity

Cached information can become stale.

### E. Durability configuration

Persistence settings must match application durability requirements.

### F. Distributed complexity

Replication and clustering introduce operational challenges.

### G. Command complexity

Not all commands have the same execution cost.

## 11.3 Redis vs PostgreSQL vs MongoDB

| Dimension | Redis | PostgreSQL | MongoDB |
|---|---|---|---|
| Data model | Key-value and data structures | Relational | Document |
| Primary storage orientation | Memory-oriented | Persistent storage with caching | Persistent storage with caching |
| Main interface | Redis commands | SQL | Document query language |
| Relationships | Usually application-managed | Native relational model | Embedded/referenced documents |
| Common strengths | Low-latency operations and real-time data structures | Relational integrity and complex queries | Flexible document model |
| Persistence | RDB/AOF options | Durable database storage | Durable database storage |
| Common applications | Cache, sessions, rankings | Transactional applications | Document applications |

### Engineering decision

Suppose your application needs:

- Bank transactions.
- User sessions.
- Product caching.
- Gaming leaderboard.

One possible architecture:

```text
                  APPLICATION
                       |
             +---------+---------+
             |                   |
             v                   v
           REDIS              POSTGRESQL
             |                   |
             v                   v
         SESSIONS             TRANSACTIONS
         CACHE                ACCOUNT DATA
         LEADERBOARD          BUSINESS RECORDS
```

The technologies complement each other.

## 11.4 When Should We Avoid Redis?

Redis may not be the right primary solution when:

1. The dataset is too large for the available memory budget.
2. Complex relational queries dominate the workload.
3. Specific durability guarantees are not achievable with the intended configuration.
4. The application needs sophisticated ad hoc analytical queries.
5. Memory cost is unjustified.
6. The team cannot support the operational complexity.

This does not mean Redis is incapable of handling every large or persistent workload.

It means architectural requirements must be evaluated carefully.

---

# 🌐 D12 — REDIS ECOSYSTEM AND TECHNOLOGY AWARENESS

## 12.1 Redis Is Not Just One Command-Line Program

The Redis ecosystem includes several components.

```text
                 REDIS ECOSYSTEM
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       SERVER         CLIENTS       TOOLS
          |             |             |
          v             v             v
        Redis         Python        redis-cli
        Process       Node.js       Monitoring
                      Java          Benchmarking
                      Go            Management
```

## 12.2 Redis Server

The running service that accepts commands and manages data.

## 12.3 Redis CLI

A command-line client used to interact with Redis.

Example:

```bash
redis-cli PING
```

Expected response:

```text
PONG
```

## 12.4 Redis Clients

Programming-language libraries allow applications to communicate with Redis.

Examples:

- redis-py.
- node-redis.
- Jedis.
- Lettuce.

## 12.5 Redis Documentation

The official documentation is our primary technical reference.

We will use it to verify:

- Commands.
- Data structures.
- Configuration.
- Persistence.
- Replication.
- Security.
- Performance.

## 12.6 Redis Source Code

Source-code research becomes particularly important in Level 03 and Level 06.

It allows us to understand how the server actually implements its mechanisms.

---

# 💻 13. FIRST HANDS-ON REDIS EXPERIENCE

Theory ke baad ab computer ko bhi kaam par lagate hain. 😂

This section introduces Redis through simple experiments.

## 13.1 Environment Requirements

You need:

- A computer.
- Redis server or an accessible Redis-compatible instance.
- Redis CLI.
- Terminal.

You can use a local Linux installation or Docker.

### Docker example

```bash
docker run -d \
  --name redis-learning \
  -p 6379:6379 \
  redis:latest
```

This starts a Redis container for local learning.

For a more reproducible environment, use a specific Redis image version rather than relying on the moving `latest` tag.

### Connect to Redis

```bash
docker exec -it redis-learning redis-cli
```

You should now see a Redis CLI prompt.

## 13.2 Experiment 01 — Is Redis Responding?

```redis
PING
```

Expected:

```text
PONG
```

### What happened?

The client sent a command.

The Redis server processed it.

The server returned a response.

This demonstrates basic client-server communication.

## 13.3 Experiment 02 — Store Information

```redis
SET student:name "Aman"
```

Expected:

```text
OK
```

Retrieve:

```redis
GET student:name
```

Expected:

```text
"Aman"
```

### Understand what happened

```text
KEY   = student:name
VALUE = Aman
```

## 13.4 Experiment 03 — Update Information

```redis
SET student:name "Rahul"
```

Retrieve:

```redis
GET student:name
```

Expected:

```text
"Rahul"
```

The value associated with the key was updated.

## 13.5 Experiment 04 — Check Existence

```redis
EXISTS student:name
```

A result of 1 indicates the key exists.

A result of 0 indicates it does not.

## 13.6 Experiment 05 — Inspect the Type

```redis
TYPE student:name
```

Expected:

```text
string
```

## 13.7 Experiment 06 — Delete a Key

```redis
DEL student:name
```

Now:

```redis
GET student:name
```

Expected:

```text
(nil)
```

## 13.8 Experiment 07 — Create a Counter

```redis
SET page:views 0

INCR page:views

INCR page:views

GET page:views
```

Expected:

```text
2
```

## 13.9 Experiment 08 — Create Temporary Data

```redis
SET otp:101 482193 EX 60
```

Inspect remaining time:

```redis
TTL otp:101
```

The returned value should decrease as time passes.

## 13.10 Experiment 09 — Inspect Redis Information

```redis
INFO
```

This displays server information grouped into sections.

For memory-related information:

```redis
INFO memory
```

For statistics:

```redis
INFO stats
```

For server information:

```redis
INFO server
```

## 13.11 Experiment 10 — Count Keys

```redis
DBSIZE
```

This returns the number of keys in the currently selected logical database.

---

# 🏢 14. INDUSTRY CASE STUDY — CAMPUSFLOW

Now let's connect the module to one complete business scenario.

## 14.1 The Problem

Imagine we are building CampusFlow.

It is a university management platform.

It has:

- Thousands of students.
- Courses.
- Login sessions.
- Assignment submissions.
- Leaderboards.
- Notifications.
- Activity tracking.

The application needs fast access to selected information.

## 14.2 Initial Architecture

```text
                   CAMPUSFLOW
                        |
                        v
                   BACKEND API
                        |
                        v
                  PRIMARY DATABASE
```

Every operation depends on the primary database.

As traffic increases, repeated reads may create unnecessary workload.

## 14.3 Improved Architecture

```text
                    CAMPUSFLOW
                         |
                         v
                    BACKEND API
                         |
              +----------+----------+
              |                     |
              v                     v
             REDIS              DATABASE
              |                     |
       +------+------+              |
       |      |      |              |
       v      v      v              v
      CACHE SESSION COUNTER      DURABLE DATA
```

Redis handles selected low-latency and temporary workloads.

The primary database remains responsible for durable business records.

## 14.4 Business Requirements

| Requirement | Possible Redis role |
|---|---|
| Product/course cache | Cache |
| Student session | Temporary state |
| Page views | Counter |
| Course ranking | Sorted Set |
| Online presence | Temporary state |
| Activity history | Stream |
| API rate limiting | Counter and expiration |

## 14.5 Engineering Questions

1. What information should be cached?
2. What information must remain durable?
3. How long should sessions live?
4. How will stale cache entries be invalidated?
5. What happens if Redis becomes unavailable?
6. How much memory will the workload require?
7. What happens during sudden traffic spikes?
8. Should every application instance use the same Redis service?

These questions become the foundation of advanced Redis engineering.

---

# 🧪 15. PRACTICAL CHALLENGE LABORATORY

Complete these tasks independently.

## Challenge 01 — Personal Information Store 🟢

Create a small key-value collection containing:

- Name.
- Branch.
- Year.
- College.
- Favourite programming language.

Requirements:

- Store information.
- Retrieve information.
- Update information.
- Delete one key.
- Inspect key types.

## Challenge 02 — Page View Counter 🟢

Build a page-view counter.

Requirements:

1. Start at zero.
2. Increment for every visit.
3. Display the total.
4. Reset the counter.

## Challenge 03 — Temporary OTP System 🔵

Design a temporary OTP storage model.

Requirements:

- Store an OTP.
- Set an expiration.
- Retrieve the remaining TTL.
- Handle missing keys.
- Explain security considerations.

## Challenge 04 — Product Cache Design 🔵

Design a cache for an e-commerce product.

Include:

- Product ID.
- Product name.
- Product price.
- Cache expiration.
- Invalidation strategy.

## Challenge 05 — Architecture Design 🟠

Design an architecture for a university application using:

- Redis.
- PostgreSQL.
- Backend API.

Explain the responsibility of each component.

## Challenge 06 — Redis Failure Investigation 🔴

Imagine Redis becomes unavailable.

Investigate:

1. What happens to application requests?
2. Which application features fail?
3. What should the fallback mechanism be?
4. What should be monitored?
5. How can service be restored safely?

## Challenge 07 — Technology Selection 🔴

A startup wants to store all information in Redis.

Prepare a technical report explaining:

- Advantages.
- Limitations.
- Cost considerations.
- Durability requirements.
- Alternative databases.
- A recommended architecture.

Do not assume Redis should be the primary database merely because it is fast.

---

# 🎓 16. AKTU + GATE + COMPUTER SCIENCE CONNECTION

Redis is a practical technology, but understanding it also strengthens foundational CSE knowledge.

## 16.1 Data Structures

Redis connects directly to:

- Arrays.
- Linked lists.
- Hash tables.
- Trees.
- Skip lists.
- Sets.
- Queues.
- Bit manipulation.

## 16.2 Operating Systems

Redis connects to:

- RAM.
- Virtual memory.
- Processes.
- System calls.
- Networking.
- Memory allocation.
- Process scheduling.

## 16.3 Computer Networks

Redis connects to:

- Client-server architecture.
- TCP connections.
- Application protocols.
- Network latency.
- Request-response communication.

## 16.4 DBMS

Redis connects to:

- Data models.
- Transactions.
- Indexing.
- Persistence.
- Concurrency.
- Database architecture.

## 16.5 AKTU-Oriented Questions

1. Define a database.
2. Explain DBMS.
3. Differentiate between relational and non-relational databases.
4. Explain key-value data models.
5. What is in-memory computing?
6. Explain client-server architecture.
7. Define latency and throughput.
8. What is caching?
9. Explain the role of data structures in databases.
10. Compare Redis with relational databases.

## 16.6 GATE-Oriented Concepts

Focus on the underlying computer science concepts:

- Hashing.
- Time complexity.
- Trees.
- Memory hierarchy.
- Networking.
- Concurrency.
- Database fundamentals.

Redis itself is not a substitute for studying these topics formally.

---

# 🎤 17. INTERVIEW PREPARATION

## Beginner Questions

**Q1. What is Redis?**

Redis is an in-memory data structure server that provides key-value operations and specialised data structures.

**Q2. Is Redis only a cache?**

No. It can also be used for sessions, counters, rankings, messaging and other workloads.

**Q3. What does in-memory mean?**

The active dataset is primarily maintained in RAM.

**Q4. What is a key-value store?**

A data model where an identifier called a key is associated with a value.

**Q5. What is a cache?**

A storage layer that keeps information for faster future access.

## Intermediate Questions

**Q6. Why is Redis fast?**

Its memory-oriented design, efficient data structures and optimised command-processing architecture contribute to low-latency operations.

**Q7. Does Redis support persistence?**

Yes. Redis supports RDB snapshots and AOF persistence.

**Q8. What is the difference between Redis and PostgreSQL?**

Redis provides an in-memory data-structure-oriented model, while PostgreSQL is a relational database with SQL, relational constraints and extensive query capabilities.

**Q9. What is a cache miss?**

A requested entry is not present in the cache.

**Q10. Why is cache invalidation difficult?**

Because cached copies can become outdated when the original information changes.

## Advanced Questions

**Q11. Why should Redis not automatically replace a relational database?**

Because data models, query requirements, durability expectations and consistency requirements differ.

**Q12. What determines Redis performance?**

Memory, CPU, networking, command complexity, data structures, configuration and workload characteristics.

**Q13. Why is memory capacity important?**

Redis primarily maintains its active dataset in memory, so memory requirements directly influence deployment capacity and cost.

**Q14. Can Redis be used for messaging?**

Yes. Pub/Sub and Streams provide different messaging and event-processing capabilities.

**Q15. What is the difference between latency and throughput?**

Latency measures time taken by an operation, while throughput measures completed work per unit of time.

---

# 🧠 18. MODULE 01 MASTERY ASSESSMENT

Now comes the real test.

No copying from the document. Try explaining the concepts in your own words.

## Part A — Conceptual Understanding

1. What is data?
2. What is information?
3. What is a database?
4. What is a DBMS?
5. Why do applications need databases?
6. What is a key-value model?
7. What is Redis?
8. What is in-memory computing?
9. What is caching?
10. Why was Redis developed?

## Part B — Technical Understanding

11. Explain Redis's client-server architecture.
12. Explain the relationship between keys and values.
13. Explain how Redis differs from PostgreSQL.
14. Explain why Redis can provide low-latency access.
15. Explain why Redis needs memory management.
16. Explain why Redis supports persistence.
17. Explain the role of a Redis client.
18. Explain what a Redis server does.
19. Explain the difference between latency and throughput.
20. Explain Redis's primary limitations.

## Part C — Industry Reasoning

21. Design a basic product caching architecture.
22. Design a temporary login-session system.
23. Explain how Redis can help implement rate limiting.
24. Explain why a leaderboard is a good Redis use case.
25. Identify when Redis should not be selected.

## Part D — Independent Engineering Thinking

26. An application becomes slow after traffic increases. How would you investigate whether caching could help?

27. An application displays outdated product information. What could be wrong?

28. Redis memory usage increases continuously. What information would you investigate?

29. A startup wants to replace PostgreSQL completely with Redis. What questions would you ask before accepting the design?

30. Design a multi-database architecture for an e-commerce application and explain the role of Redis.

### Assessment target

- Conceptual understanding: 80% or higher.
- All beginner practical challenges completed.
- At least three advanced challenges completed.
- Ability to explain Redis architecture independently.
- Ability to justify when Redis is appropriate and when it is not.

---

# 📋 19. MODULE 01 COMPLETION CHECKLIST

## Fundamental Knowledge

- [ ] Understand data and information.
- [ ] Understand databases.
- [ ] Understand DBMS.
- [ ] Understand CRUD.
- [ ] Understand database categories.
- [ ] Understand database evolution.

## Redis Knowledge

- [ ] Explain Redis.
- [ ] Understand Redis history.
- [ ] Understand its key-value model.
- [ ] Understand in-memory computing.
- [ ] Understand its client-server model.
- [ ] Understand Redis use cases.
- [ ] Understand Redis limitations.
- [ ] Understand Redis ecosystem.

## Practical Knowledge

- [ ] Connect to a Redis server.
- [ ] Execute PING.
- [ ] Store a value.
- [ ] Retrieve a value.
- [ ] Update a value.
- [ ] Delete a value.
- [ ] Increment a counter.
- [ ] Create temporary information.
- [ ] Inspect server information.

## Engineering Knowledge

- [ ] Explain caching.
- [ ] Explain cache hits and misses.
- [ ] Explain cache invalidation.
- [ ] Explain memory limitations.
- [ ] Compare Redis with PostgreSQL.
- [ ] Design a basic Redis application architecture.
- [ ] Complete CampusFlow architecture exercise.

## Mastery

- [ ] Complete conceptual assessment.
- [ ] Complete practical challenges.
- [ ] Complete industry case study.
- [ ] Explain Redis without referring to notes.

---

# 📚 20. OFFICIAL LEARNING REFERENCES

Use these resources for deeper investigation.

| Resource | Purpose |
|---|---|
| Redis Official Documentation | Main technical reference |
| Redis Getting Started | Initial learning |
| Redis Data Types | Data-structure understanding |
| Redis Commands | Command reference |
| Redis GitHub | Source-code research |
| Redis University | Structured learning |

### Official references

1. https://redis.io/docs/latest/
2. https://redis.io/docs/latest/get-started/
3. https://redis.io/docs/latest/develop/data-types/
4. https://redis.io/docs/latest/commands/
5. https://redis.io/docs/latest/develop/
6. https://github.com/redis/redis

Always verify version-specific functionality, licensing and deployment capabilities against the actual release being used.

---

# 🚀 21. KNOWLEDGE BRIDGE — WHAT COMES NEXT?

Congratulations! You have completed the learning material for:

**REDIS — LEVEL 01 — MODULE 01**

But we are not finished with Level 01.

Our next module is:

## 📘 L01 — M02
### Redis Architecture, Memory and Data Organisation

We will investigate:

1. Redis server architecture.
2. Client-server communication.
3. Redis command processing.
4. RESP fundamentals.
5. Keyspace organisation.
6. Logical databases.
7. Memory organisation.
8. Memory consumption.
9. TTL and expiration.
10. Memory inspection.
11. Configuration fundamentals.
12. Practical architecture experiments.

M01 taught us what Redis is and why it exists.

M02 will help us understand how Redis organises and manages information.

M03 will then take us into Redis's major data structures.

---

# ❤️ FINAL WORD

Aman, ek important baat.

Aaj tumne Redis ke commands se zyada important cheez seekhi hai.

Tumne samjha:

- Data ko organise karne ki zarurat kyun padti hai.
- Databases kyun exist karte hain.
- Different database models kyun develop hue.
- Modern applications ko fast data access kyun chahiye.
- Redis kis problem ko solve karta hai.
- Redis ki strengths aur limitations kya hain.

Yahi conceptual foundation aage ke advanced topics ko understandable banayegi.

Aur haan, agar Redis ka naam sunte hi ab tumhare dimaag mein sirf "fast cache" aata hai, toh humne abhi aadha kaam kiya hai. 😂

Redis is a much richer engineering system.

**Understand the problem first. Understand the technology second. Choose the solution intelligently.**

🔴 END OF MODULE 01 — REDIS FUNDAMENTALS, HISTORY AND MENTAL MODELS.
