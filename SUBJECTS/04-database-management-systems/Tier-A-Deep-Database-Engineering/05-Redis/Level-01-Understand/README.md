# 🔴 REDIS — LEVEL 01: UNDERSTAND
## From Absolute Beginner to Deep Conceptual Mastery

> 🧠 Explain simply. Understand deeply.  
> 💻 Practise patiently. Think independently.  
> 🔬 Question everything. Engineer intelligently.

**Database:** Redis  
**Tier:** A — Deep Database Engineering  
**Level:** 01 — Understand  
**Modules:** 03  
**Learning philosophy:** Beginner-friendly explanations + professional technical depth.

---

# 🌍 OUR LEARNING MISSION

Imagine tum ek application bana rahe ho.

Application mein 10 lakh users hain.

Koi login kar raha hai, koi shopping kar raha hai, koi leaderboard check kar raha hai, koi notifications receive kar raha hai.

Har second thousands of requests aa rahi hain.

Application ko repeatedly information access karni pad rahi hai.

Ab problem ye hai:

- Kuch information baar-baar access hoti hai.
- Kuch information sirf kuch seconds ke liye useful hoti hai.
- Kuch information ko immediately update karna hota hai.
- Kuch information ko ranking mein arrange karna hota hai.
- Kuch information ko expire kar dena hota hai.
- Kuch events ko real time mein process karna hota hai.

Traditional database har problem ke liye ideal solution nahi hota.

Humein ek aisi technology chahiye jo frequently needed information ko efficiently access aur manipulate kar sake.

**Welcome to Redis.** 🚀

## What will we achieve in Level 01?

By the end of this level, you should be able to:

1. Explain what Redis is without memorising a definition.
2. Understand why Redis was developed.
3. Understand in-memory data management.
4. Understand the key-value model.
5. Explain Redis client-server architecture.
6. Understand keys, values and data structures.
7. Explain Redis memory organisation at a conceptual level.
8. Understand TTL and expiration.
9. Identify appropriate Redis data structures for real problems.
10. Execute fundamental Redis commands.
11. Understand Redis's advantages and limitations.
12. Analyse basic Redis-related industry problems.
13. Design simple Redis data models.
14. Explain the difference between Redis and traditional databases.

---

# 🗺️ LEVEL 01 — COMPLETE LEARNING MAP

```text
                    REDIS
                      |
                      v
               L01 — UNDERSTAND
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
         M01         M02         M03
          |           |           |
          v           v           v
       FUNDAMENTALS  ARCHITECTURE  DATA STRUCTURES
       HISTORY       MEMORY        CORE MECHANISMS
       MENTAL MODELS ORGANISATION  OPERATIONS
          |           |           |
          +-----------+-----------+
                      |
                      v
               LEVEL 01 MASTERY
                      |
                      v
               L02 — IMPLEMENT
```

| Module | Title | Main outcome |
|---|---|---|
| M01 | Redis Fundamentals, History and Mental Models | Understand Redis and its purpose |
| M02 | Redis Architecture, Memory and Data Organisation | Understand how Redis organises and manages information |
| M03 | Redis Data Structures and Core Mechanisms | Understand and use Redis's fundamental data structures |

---

# 📘 MODULE 01
# REDIS FUNDAMENTALS, HISTORY AND MENTAL MODELS

## 01.1 — First, What Is Data?

Before understanding databases, understand data.

Imagine tumhare paas ye information hai:

```text
Name: Aman
Age: 19
Branch: Computer Science
College Year: 2
```

These individual pieces of information are called data.

Data can represent:

- A person.
- A product.
- A transaction.
- A location.
- A message.
- A photograph.
- A temperature reading.
- A bank balance.

Computers store and process data so applications can use it.

### Real-world example

Imagine a university application.

It must remember:

- Student names.
- Roll numbers.
- Attendance.
- Marks.
- Courses.
- Examination results.

Without storing information somewhere, the application would forget everything after processing a request.

That is why data storage systems exist.

## 01.2 — What Is a Database?

A database is an organised system for storing, managing and retrieving information.

Think of a database as a digital library.

```text
                  DIGITAL LIBRARY
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
       STUDENTS        BOOKS          COURSES
          |              |              |
          v              v              v
       Records         Records        Records
          |              |              |
          +--------------+--------------+
                         |
                         v
                  SEARCH AND ACCESS
```

A database helps applications:

- Store information.
- Retrieve information.
- Update information.
- Delete information.
- Organise information.
- Control access.
- Handle multiple users.

### Important terminology

| Term | Meaning |
|---|---|
| Database | Organised data storage system |
| Record | A stored collection of related information |
| Query | A request to retrieve or manipulate information |
| Schema | Rules describing data organisation |
| Storage engine | Component responsible for storing and retrieving data |
| Index | Structure that helps locate information efficiently |
| Transaction | A logical unit of database operations |

You will encounter these terms repeatedly throughout our database engineering journey.

---

## 01.3 — Different Types of Databases

Not every database organises information in the same way.

Imagine storing student information.

Different technologies can organise the same information differently.

### A. Relational Database

Information is organised into tables.

```text
STUDENT TABLE

+--------+-------+-------+
| ID     | Name  | Age   |
+--------+-------+-------+
| 101    | Aman  | 19    |
| 102    | Rahul | 20    |
| 103    | Sneha | 19    |
+--------+-------+-------+
```

Examples:

- PostgreSQL
- MySQL
- SQLite

### B. Document Database

Information is stored as documents.

```json
{
  "id": 101,
  "name": "Aman",
  "age": 19,
  "branch": "CSE",
  "skills": ["C", "Python", "Java"]
}
```

Example: MongoDB.

### C. Key-Value Database

Information is organised using keys and their corresponding values.

```text
student:name  → Aman
student:age   → 19
student:roll  → 101
```

Example: Redis.

### D. Wide-Column Database

Information is organised using rows and flexible columns.

Example: Apache Cassandra.

### E. Graph Database

Information is represented through nodes and relationships.

Example: Neo4j.

### F. Vector Database

Information is represented using numerical vectors for similarity-based operations.

Example: Qdrant.

### Remember this:

Different databases solve different data-management problems.

There is no universal database that is automatically best for every application.

---

## 01.4 — Why Do We Need Redis?

Let's understand using a real problem.

Imagine an e-commerce website.

A user opens a product page.

The backend needs:

1. Product information.
2. Product price.
3. Product availability.
4. Product rating.
5. Product recommendations.

Suppose thousands of users request the same popular product.

If every request repeatedly performs expensive database operations, the primary database may experience unnecessary load.

This creates several possible problems:

- Higher response latency.
- Increased database workload.
- Higher infrastructure requirements.
- Reduced application responsiveness.
- Poor user experience.

### The library counter analogy 📚

Imagine the main library stores 50,000 books.

But 500 students repeatedly request the same 20 popular books.

Would you send the librarian to the main storage room every single time?

No.

You would keep frequently requested books at a nearby counter.

That is the basic idea behind caching.

### Redis enters the architecture

```text
                   USER REQUEST
                        |
                        v
                   APPLICATION
                        |
                        v
                  REDIS CACHE
                        |
                Is data available?
                   /        \
                 YES         NO
                  |           |
                  v           v
              RETURN DATA  PRIMARY DB
                  |           |
                  |           v
                  |       FETCH DATA
                  |           |
                  |           v
                  |       STORE IN CACHE
                  |           |
                  +-----------+
                        |
                        v
                   USER RESPONSE
```

This is a simplified cache-aside pattern.

The application first checks Redis.

If the requested information exists, it returns the cached value.

If the information does not exist, the application fetches it from the primary database and may store it in Redis for future requests.

### Important terms

**Cache hit:** Requested information was found in the cache.

**Cache miss:** Requested information was not found in the cache.

**Cache invalidation:** Removing or updating cached information when it becomes outdated.

**Cache expiration:** Automatically removing a key after a configured period.

We will study these mechanisms in greater depth in Level 02 and Level 04.

---

## 01.5 — What Is Redis?

Redis is an in-memory data structure server.

Let's break this definition into pieces.

### In-memory

Redis primarily maintains its active dataset in RAM.

### Data structure

It provides specialised structures such as:

- Strings.
- Lists.
- Sets.
- Hashes.
- Sorted Sets.
- Streams.

### Server

Redis runs as a server process and accepts commands from connected clients.

### Key-value model

Each stored item is identified through a key, and that key points to a value.

Example:

```redis
SET student:name "Aman"
```

Here:

```text
KEY   = student:name
VALUE = Aman
```

Retrieve it:

```redis
GET student:name
```

Result:

```text
"Aman"
```

The command SET stores a value, while GET retrieves it.

**Official definition and introduction:** Redis documentation describes Redis as an in-memory data structure server used for caching, databases, messaging and other workloads.

---

## 01.6 — Redis History and Evolution

Redis originated as an open-source project created by Salvatore Sanfilippo.

It was first released in 2009.

The project evolved from an effort to solve demanding real-time data access problems into a widely used data structure server.

### Why was this important?

Traditional key-value systems often provide relatively simple operations.

Redis developed a richer model where the application can operate directly on specialised data structures.

For example:

```text
STRING      → Simple values
LIST        → Ordered collections
SET         → Unique collections
HASH        → Field-value records
SORTED SET  → Ranked collections
STREAM      → Append-oriented event data
```

This makes Redis useful beyond simple caching.

### Redis evolution — conceptual timeline

```text
2009
 |
 v
Redis project begins
 |
 v
Core key-value operations
 |
 v
Richer native data structures
 |
 v
Persistence and replication
 |
 v
Advanced scripting and messaging
 |
 v
Clustering and distributed operation
 |
 v
Modern Redis ecosystem
 |
 v
Specialised data capabilities
```

This is a conceptual progression, not a detailed release-by-release history.

### Licensing awareness

Redis licensing has evolved.

When studying Redis, distinguish between:

- Redis the open-source project.
- The licensing terms of a specific Redis release.
- Redis commercial offerings.
- Community and third-party extensions.

Do not assume every Redis version uses the same licence.

---

## 01.7 — What Does In-Memory Mean?

This is one of the most important concepts in Redis.

A computer has multiple storage layers.

Let's compare them.

| Component | Analogy | General characteristic |
|---|---|---|
| CPU registers | Information in your hand | Extremely close to processing |
| CPU cache | Small nearby notebook | Very fast, limited capacity |
| RAM | Your study table | Fast temporary working storage |
| SSD | Your cupboard | Persistent storage |
| HDD | Your warehouse | Persistent storage |

RAM is much faster to access than ordinary persistent storage.

However, RAM has limitations:

- It costs more per unit of capacity than many storage options.
- It is limited by the machine's available memory.
- It is generally volatile.

### What does volatile mean?

Imagine writing something on a whiteboard.

If someone erases the board, the information disappears.

RAM is similar in the sense that its contents are not inherently preserved through a power failure.

That is why Redis supports persistence mechanisms.

We will study RDB and AOF deeply in Level 03.

### Why is Redis fast?

Several design decisions contribute:

1. Active dataset operations primarily happen in memory.
2. Redis provides specialised data structures.
3. Many commands perform efficient operations.
4. Redis avoids unnecessary abstractions for common operations.
5. Its execution architecture is designed for low-latency command processing.
6. It provides efficient networking and memory-management mechanisms.

**Important:** RAM alone does not explain all performance. CPU, network, data structures, command complexity, memory allocation, persistence and workload also matter.

---

## 01.8 — Redis Is Not Just a Cache

This misunderstanding must disappear permanently. 😂

Redis can be used in several roles.

| Role | Explanation | Example |
|---|---|---|
| Cache | Keep frequently accessed information nearby | Product information |
| Database | Maintain application data | User sessions |
| Message broker | Distribute messages | Notifications |
| Streaming engine | Store and process event streams | Activity events |
| Counter engine | Update numerical values | Page views |
| Ranking engine | Maintain ordered scores | Gaming leaderboard |
| Coordination layer | Support distributed coordination patterns | Carefully designed locks |

The appropriate role depends on the application's durability, consistency, workload and operational requirements.

### Example: Gaming leaderboard

Imagine an online game.

Players earn points.

```text
Aman  → 1200
Rahul → 1500
Sneha → 1800
```

The application must display the top players.

A Redis Sorted Set can maintain members ordered by score.

```redis
ZADD game:leaderboard 1200 Aman
ZADD game:leaderboard 1500 Rahul
ZADD game:leaderboard 1800 Sneha
```

Retrieve the leaderboard:

```redis
ZREVRANGE game:leaderboard 0 -1 WITHSCORES
```

Result conceptually:

```text
Sneha 1800
Rahul 1500
Aman 1200
```

No need to manually sort all player records inside the application for every leaderboard request.

---

## 01.9 — Redis vs Traditional Databases

Let's compare Redis with PostgreSQL and MongoDB.

| Feature | Redis | PostgreSQL | MongoDB |
|---|---|---|---|
| Primary model | Key-value with typed data structures | Relational | Document |
| Active data | Primarily memory-resident | Disk-based with memory caching | Disk-based with memory caching |
| Query model | Commands by data type | SQL | Document query language |
| Relationships | Usually application-managed | Rich relational support | Embedded/referenced documents |
| Typical strengths | Low-latency operations, counters, caching, real-time structures | Relational integrity, joins, transactions | Flexible document modelling |
| Persistence | Configurable RDB/AOF | Durable database storage | Durable database storage |
| Common use | Cache, sessions, ranking, messaging | Transactional applications | Document-oriented applications |

### Does Redis replace PostgreSQL?

Not necessarily.

Imagine a banking application.

PostgreSQL may manage durable account records and financial transactions.

Redis may support:

- Session management.
- Rate limiting.
- Frequently accessed reference information.
- Temporary workflow state.

Each database handles the workloads for which it is appropriate.

### Engineering principle

**Choose a database based on workload requirements, not popularity.**

---

## 01.10 — Redis Advantages

### 1. Low-latency access

Memory-based operations can provide very low response times.

### 2. Rich data structures

Developers can use structures that map naturally to real-world problems.

### 3. Atomic commands

Many individual Redis commands execute atomically.

For example:

```redis
INCR page:views
```

A single increment command avoids the application-level read-modify-write sequence.

### 4. Expiration

Keys can automatically expire.

```redis
SET otp:101 482193 EX 60
```

The key receives a 60-second expiration.

### 5. Persistence

Redis supports different persistence options.

### 6. Replication

Redis can maintain replicas of data.

### 7. Ecosystem

Redis provides clients for many programming languages.

---

## 01.11 — Redis Limitations and Trade-offs

No database is magic.

Redis also has limitations.

### 1. Memory capacity

An in-memory dataset must fit within the available memory budget for the chosen deployment.

### 2. Memory cost

Large datasets may require expensive RAM capacity.

### 3. Persistence trade-offs

Different persistence configurations provide different durability and performance characteristics.

### 4. Complex relational queries

Redis is not a direct replacement for relational joins and complex SQL queries.

### 5. Application responsibility

Developers must carefully design:

- Key naming.
- Data modelling.
- Cache invalidation.
- Expiration.
- Memory limits.
- Failure handling.

### 6. Distributed-system complexity

Replication and clustering introduce operational and consistency considerations.

### 7. Not every command is equally fast

A command that processes thousands of elements may take significantly longer than a simple key lookup.

Always understand command complexity.

---

## 01.12 — When Should We Use Redis?

Good candidates:

- Session storage.
- Product caching.
- Rate limiting.
- Leaderboards.
- Real-time counters.
- Temporary authentication state.
- Lightweight messaging.
- Event processing.
- Frequently accessed application data.

Potentially poor candidates without additional architecture:

- Very large datasets that cannot reasonably fit in memory.
- Applications requiring complex relational joins.
- Financial systems requiring specific transactional and durability guarantees.
- Workloads where Redis's memory cost is unjustified.
- Systems requiring complex ad hoc querying that Redis does not provide natively.

---

## 01.13 — M01 Practical Laboratory

### Lab 01: Understand the key-value model

```redis
SET student:name "Aman"
GET student:name
```

Expected result:

```text
"Aman"
```

### Lab 02: Update an existing key

```redis
SET student:name "Rahul"
GET student:name
```

Expected result:

```text
"Rahul"
```

### Lab 03: Check whether a key exists

```redis
EXISTS student:name
```

Expected result:

```text
1
```

### Lab 04: Delete a key

```redis
DEL student:name
```

### Lab 05: Inspect the key's type

```redis
SET student:age "19"
TYPE student:age
```

Expected result:

```text
string
```

### Lab 06: Create a temporary key

```redis
SET otp:101 482193 EX 60
TTL otp:101
```

The TTL command reports the remaining lifetime in seconds.

### Lab 07: Increment a counter

```redis
SET page:views 0
INCR page:views
INCR page:views
GET page:views
```

Expected result:

```text
2
```

### Lab 08: Understand expiration

```redis
SET temporary:data "Hello" EX 5
TTL temporary:data
```

Wait approximately five seconds.

```redis
GET temporary:data
```

Expected result after expiration:

```text
(nil)
```

### Lab 09: Explore Redis commands

```redis
PING
INFO
DBSIZE
COMMAND INFO GET SET
```

These commands help explore server responsiveness, server information, database size and command metadata.

### Lab 10: Explore your own keyspace

```redis
SET user:101:name "Aman"
SET user:101:branch "CSE"
SET user:101:year "2"

KEYS user:*
```

For a small isolated learning database, this is useful.

**Production warning:** Avoid using `KEYS *` against large production keyspaces because it can block command processing while scanning the keyspace. Learn `SCAN` for incremental key discovery.

---

## 01.14 — M01 Industry Case Study: E-Commerce Product Cache

### Business problem

A shopping platform receives repeated requests for the same product.

The primary database performs unnecessary repeated reads.

### Proposed solution

Use Redis as a cache.

```text
                 PRODUCT REQUEST
                        |
                        v
                   APPLICATION
                        |
                        v
                 GET product:101
                        |
                 +------+------+
                 |             |
                 v             v
               HIT           MISS
                 |             |
                 v             v
             RETURN       QUERY PRIMARY DB
                              |
                              v
                         SAVE IN REDIS
                              |
                              v
                         RETURN PRODUCT
```

### Implementation concept

```redis
SET product:101:name "Laptop"
SET product:101:price "65000"
EXPIRE product:101:name 300
EXPIRE product:101:price 300
```

This is a basic demonstration, not a complete cache design.

In a real application, related fields may be stored together, and the cache should be invalidated or refreshed when product information changes.

### Questions

1. What happens when Redis does not contain the product?
2. What happens when the product price changes?
3. What if Redis becomes unavailable?
4. What if thousands of requests arrive simultaneously for an expired key?
5. Should every database record be cached?

These questions lead toward advanced caching engineering.

---

## 01.15 — M01 Independent Challenges

### Beginner

1. Store your name.
2. Store your branch.
3. Retrieve both values.
4. Update your branch.
5. Delete your name.

### Intermediate

6. Build a page-view counter.
7. Create an OTP with a 30-second TTL.
8. Store a temporary login token.
9. Create five product keys.
10. Inspect the type of every key.

### Advanced

11. Design a session-storage key naming convention.
12. Design a product-cache strategy.
13. Explain what happens when a cache miss occurs.
14. Identify situations where Redis should not be used.
15. Explain why memory capacity is an architectural concern.

### Expert thinking

16. A Redis instance has 16 GB RAM. Should you plan to use all 16 GB for application data?

Explain your answer considering operating-system memory, Redis overhead, fragmentation, replication and operational headroom.

17. A product cache returns outdated prices. Identify possible causes and propose a correction strategy.

---

# 📘 MODULE 02
# REDIS ARCHITECTURE, MEMORY AND DATA ORGANISATION

This module answers a very important question:

**Where does Redis keep information, how does it organise it, and what happens when an application sends a command?**

---

## 02.1 — Understand Redis Through a Restaurant

Imagine Redis is a restaurant.

| Restaurant | Redis |
|---|---|
| Customer | Client application |
| Waiter | Communication layer |
| Order | Redis command |
| Kitchen | Redis server |
| Recipe book | Command implementation |
| Ingredients | Stored data |
| Prepared order | Command result |

A customer asks for a dish.

The waiter receives the request.

The kitchen processes it.

The result is returned to the customer.

Redis follows a comparable client-server interaction model.

### Architecture diagram

```text
                 CLIENT APPLICATION
                         |
                         v
                 REDIS CLIENT LIBRARY
                         |
                         v
                   TCP CONNECTION
                         |
                         v
                REDIS SERVER PROCESS
                         |
            +------------+------------+
            |            |            |
            v            v            v
        PROTOCOL       COMMAND      CLIENT
        HANDLING       PROCESSING   MANAGEMENT
            |            |
            +------------+
                         |
                         v
                  DATA STRUCTURES
                         |
                         v
                      MEMORY
                         |
                         v
                   PERSISTENCE
                  (IF CONFIGURED)
```

This is a conceptual architecture. We will inspect the actual internal components in Level 03.

---

## 02.2 — What Is Client-Server Architecture?

A client is a program that requests a service.

A server is a program that provides that service.

Example:

```text
Python Application
       |
       | Redis command
       v
Redis Server
       |
       | Response
       v
Python Application
```

A Redis client can be:

- redis-cli.
- A Python application.
- A Node.js application.
- A Java application.
- Another compatible client.

### Why separate client and server?

Because multiple applications can use the same Redis service.

```text
       PYTHON APP
            |
            |
       NODE.JS APP
            |
            |
       JAVA APP
            |
            v
      REDIS SERVER
```

Each application communicates with Redis using the Redis protocol.

---

## 02.3 — What Happens When We Send a Redis Command?

Let's use:

```redis
SET student:name "Aman"
```

Conceptually, the process is:

### Step 1 — Client creates a request

The client prepares a Redis command.

### Step 2 — Request travels through the network

The command reaches the Redis server.

### Step 3 — Redis parses the request

The server interprets the incoming command and its arguments.

### Step 4 — Command is identified

Redis determines that the requested command is SET.

### Step 5 — Command executes

Redis updates the appropriate key-value entry.

### Step 6 — Response is generated

The server returns a response.

### Step 7 — Client receives the result

The application receives the result and continues its work.

```text
 APPLICATION
     |
     | SET student:name Aman
     v
 NETWORK
     |
     v
 REDIS SERVER
     |
     v
 PARSE REQUEST
     |
     v
 IDENTIFY COMMAND
     |
     v
 EXECUTE COMMAND
     |
     v
 UPDATE DATA
     |
     v
 GENERATE RESPONSE
     |
     v
 NETWORK
     |
     v
 APPLICATION
```

This is a simplified conceptual flow. Actual execution involves event handling, protocol processing, command metadata and internal data structures.

---

## 02.4 — What Is RESP?

RESP stands for Redis Serialization Protocol.

It is the protocol used by Redis clients and servers to communicate.

Imagine two people speaking different languages.

They need an agreed language so they can understand one another.

RESP provides a standard way to represent commands and responses.

For example:

```redis
PING
```

A simple response is:

```text
PONG
```

The client does not need to understand Redis's internal memory structures.

It only needs to understand the protocol.

### Why does this matter?

Because you may write a Python application today and a Java application tomorrow.

Both can communicate with the same Redis server through compatible clients.

The programming language changes.

The communication protocol remains the common interface.

---

## 02.5 — Redis Keys and Values

Redis organises data using keys and values.

Imagine a cupboard.

Each box has a label.

The label helps you locate the contents.

```text
KEY                 VALUE

student:name   →    Aman
student:age    →    19
student:roll   →    101
```

A key identifies an entry.

The value contains the associated data.

### Key naming conventions

Good key names should communicate their purpose.

Bad:

```text
a
b
x1
data
```

Better:

```text
student:101:name
student:101:age
product:500:price
session:user:101
```

### Why use separators?

Redis does not require a hierarchical folder structure for keys.

The colon is simply a naming convention.

It helps developers organise the keyspace logically.

```text
student:101:name
student:101:branch
student:102:name
student:102:branch
```

Think of it as a labelled address.

### Important distinction

The colon does not create a real nested object or directory.

It is part of the key's name.

---

## 02.6 — What Is a Keyspace?

A keyspace is the collection of keys maintained by a Redis database.

Imagine a school register containing thousands of student records.

The entire collection is comparable to a keyspace.

```text
                REDIS KEYSPACE
                       |
          +------------+------------+
          |            |            |
          v            v            v
       student:1    student:2    product:1
          |            |            |
          v            v            v
        VALUE        VALUE        VALUE
```

Redis keyspaces are logically organised around keys.

The developer is responsible for naming and grouping keys appropriately.

### Keyspace exploration

```redis
DBSIZE
```

Returns the number of keys in the currently selected logical database.

```redis
SCAN 0
```

Begins incremental keyspace scanning.

For a small development environment:

```redis
KEYS *
```

can be useful for learning.

But it should not become a habit in production.

---

## 02.7 — What Are Logical Databases?

Redis supports numbered logical databases in standalone configurations.

For example:

```redis
SELECT 0
```

Selects database 0.

```redis
SELECT 1
```

Selects database 1.

Imagine one building containing multiple labelled rooms.

```text
              REDIS INSTANCE
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
       DB 0        DB 1        DB 2
        |           |           |
        v           v           v
      USERS       TESTING     TEMP DATA
```

These databases are logical namespaces within the same Redis instance.

They are not independent servers.

They do not provide separate memory budgets or independent failure boundaries.

In Redis Cluster, multiple logical databases are not supported in the same way; database 0 is used.

### Practical example

```redis
SELECT 0
SET message "Hello from DB0"

SELECT 1
SET message "Hello from DB1"

GET message
```

The last GET returns the value stored in the currently selected database.

### Industry advice

For many applications, separate Redis instances or carefully designed key namespaces are preferable to using logical databases as strong isolation boundaries.

---

## 02.8 — Redis Memory Model

Now let's investigate memory.

Imagine a large warehouse.

It contains shelves, boxes and labels.

Redis maintains its active dataset in memory.

Conceptually:

```text
                REDIS MEMORY
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        KEYS        VALUES      METADATA
          |           |           |
          +-----------+-----------+
                      |
                      v
               MEMORY MANAGEMENT
```

A stored key-value entry involves more than just the visible text.

Memory may be required for:

- Key bytes.
- Value bytes.
- Data structure metadata.
- Internal pointers.
- Allocator overhead.
- Expiration metadata.
- Dictionary organisation.

This explains why the total memory usage is greater than simply adding the lengths of all values.

### Example

Suppose you store:

```redis
SET user:name "Aman"
```

Visible data:

```text
user:name
Aman
```

But internally Redis also needs bookkeeping information.

Therefore, actual memory consumption is not simply:

```text
length("user:name") + length("Aman")
```

This is a fundamental memory-engineering concept.

---

## 02.9 — Memory Is Limited

Imagine you have a study table.

You can place only a certain number of books on it.

When the table is full, you need another storage arrangement.

A Redis instance also has a finite memory capacity.

When memory approaches configured limits, Redis behaviour depends on configuration and the command being executed.

Redis provides memory policies that determine how keys may be evicted.

We will study these policies deeply in L03 and L04.

### Important memory concepts

| Concept | Meaning |
|---|---|
| Used memory | Memory reported as used by Redis |
| Peak memory | Highest observed memory usage |
| Memory fragmentation | Difference between allocated memory and useful data footprint |
| Eviction | Removing keys to make room |
| Maxmemory | Configured memory limit for the dataset |
| Headroom | Reserved memory for operational safety |

### Useful commands

```redis
INFO memory
```

Shows memory-related server information.

```redis
MEMORY USAGE student:name
```

Estimates memory used by a key and its value.

```redis
MEMORY STATS
```

Shows memory statistics.

```redis
CONFIG GET maxmemory
```

Reads the configured memory limit where permitted.

---

## 02.10 — What Is TTL?

TTL stands for Time To Live.

It describes how long a key has remaining before expiration.

Imagine an OTP.

You receive a one-time password.

It should not remain valid forever.

It may be valid for only 60 seconds.

```redis
SET otp:101 482193 EX 60
```

This stores the OTP with a 60-second expiration.

Check remaining time:

```redis
TTL otp:101
```

Possible result:

```text
42
```

That means approximately 42 seconds remain.

### Visualisation

```text
              OTP CREATED
                   |
                   v
             TTL = 60 SEC
                   |
                   v
              TIME PASSES
                   |
                   v
             TTL = 30 SEC
                   |
                   v
              TIME PASSES
                   |
                   v
              TTL EXPIRES
                   |
                   v
              KEY EXPIRES
```

### Important TTL results

```redis
TTL some:key
```

Common responses:

- Positive integer: Remaining seconds.
- `-1`: Key exists without an expiration.
- `-2`: Key does not exist.

### Millisecond precision

```redis
SET session:101 active PX 30000
```

This sets an expiration in milliseconds.

### Remove expiration

```redis
PERSIST session:101
```

This removes the expiration associated with an existing key.

---

## 02.11 — Expiration vs Deletion

These concepts are related but different.

### Deletion

You explicitly remove a key.

```redis
DEL student:name
```

### Expiration

You configure a key to expire automatically.

```redis
EXPIRE student:name 60
```

### Why is expiration useful?

- OTPs.
- Temporary sessions.
- Short-lived tokens.
- Cache entries.
- Temporary verification codes.
- Rate-limiting counters.

### Industry scenario

A login token should expire after a defined duration.

Without expiration, old tokens may remain stored unnecessarily.

With TTL, Redis can automatically remove expired entries.

However, expiration alone does not replace proper authentication, revocation or security controls.

---

## 02.12 — Redis Expiration Behaviour

A common beginner misconception is that Redis must run a timer for every key and delete each one at the exact millisecond.

That is not the complete model.

Redis uses expiration mechanisms that include:

- Passive expiration when an expired key is accessed.
- Active expiration work that periodically checks keys.

Therefore, expiration processing is not equivalent to maintaining a separate exact real-time timer for every key.

The important application-level guarantee is that an expired key is treated as expired when accessed.

### Practical experiment

```redis
SET demo:expiry "hello" EX 3
TTL demo:expiry
```

Wait several seconds.

```redis
GET demo:expiry
```

The key should no longer be available.

---

## 02.13 — Redis Memory Inspection Laboratory

Execute these commands:

```redis
SET user:101:name "Aman"
SET user:101:branch "CSE"
SET user:101:year "2"

INFO memory
```

Inspect individual keys:

```redis
MEMORY USAGE user:101:name
MEMORY USAGE user:101:branch
MEMORY USAGE user:101:year
```

Inspect key count:

```redis
DBSIZE
```

Inspect types:

```redis
TYPE user:101:name
TYPE user:101:branch
```

Check expiration:

```redis
EXPIRE user:101:name 120
TTL user:101:name
```

Remove temporary data:

```redis
DEL user:101:name
```

### What should you observe?

1. Memory consumption is not equal to visible value length.
2. Redis reports key counts.
3. Each key has an associated type.
4. TTL decreases as time passes.
5. Expired keys become unavailable.
6. Deleting a key removes it explicitly.

---

## 02.14 — M02 Industry Case Study: Session Management

Imagine a university application.

A student logs in.

The application must maintain session information.

Example:

```text
Session ID: sess_abc123
User ID: 101
Role: student
Status: active
```

A Redis key can represent this session.

```redis
HSET session:sess_abc123 user_id 101 role student status active
EXPIRE session:sess_abc123 1800
```

Retrieve session:

```redis
HGETALL session:sess_abc123
```

Check remaining time:

```redis
TTL session:sess_abc123
```

### Architecture

```text
               STUDENT LOGIN
                     |
                     v
               BACKEND API
                     |
                     v
              VALIDATE LOGIN
                     |
                     v
              CREATE SESSION
                     |
                     v
              STORE IN REDIS
                     |
                     v
             SET SESSION TTL
                     |
                     v
              RETURN SESSION
```

### Industry challenges

- What happens when a session expires?
- What happens if Redis is unavailable?
- What happens if a user logs out?
- What happens if two devices log in simultaneously?
- How do we invalidate a stolen session?
- Should session identifiers be predictable?

We will address secure session design in Level 02 and Level 05.

---

## 02.15 — M02 Independent Challenges

### Beginner

1. Create five keys.
2. Check their types.
3. Count the keys.
4. Delete one key.
5. Set TTL on two keys.

### Intermediate

6. Create temporary OTP storage.
7. Create a session with a 30-minute TTL.
8. Inspect memory usage.
9. Compare two differently sized values.
10. Create keys using a consistent naming convention.

### Advanced

11. Design a Redis keyspace for 10,000 university students.
12. Explain why logical databases do not provide strong resource isolation.
13. Explain why memory usage exceeds the visible data size.
14. Explain active versus passive expiration.
15. Design a memory monitoring strategy.

### Expert thinking

16. Redis reports 2 GB of used memory, but the visible application data is only 1.1 GB. What could explain the difference?

17. Your Redis instance reaches its memory limit during a traffic spike. What engineering questions should you investigate before changing the configuration?

18. A session expires earlier than the application expects. Identify possible causes and how you would debug them.

---

# 📘 MODULE 03
# REDIS DATA STRUCTURES AND CORE MECHANISMS

This is the heart of Redis.

Remember:

Redis is not simply a box where we store text.

It provides specialised data structures.

A data structure is a particular method of organising information so that certain operations become easier or more efficient.

Let's understand them through everyday examples.

---

## 03.1 — What Is a Data Structure?

Imagine a school.

Different information requires different organisation.

- Students waiting for admission: Queue.
- Unique student IDs: Set.
- Student details: Record.
- Exam leaderboard: Ranked collection.
- Event history: Log.

Why not use one structure for everything?

Because different structures support different operations efficiently.

This is exactly why Redis provides multiple data types.

---

# 🧵 03.2 — REDIS STRINGS

## What is a String?

A string is a sequence of bytes.

In simple language, it can store text, numbers represented as text, or binary data.

Imagine one labelled box containing one value.

```text
KEY              VALUE
----------------------
student:name  →  Aman
```

### Basic commands

```redis
SET student:name "Aman"
GET student:name
```

### Update a value

```redis
SET student:name "Rahul"
```

### Check whether a key exists

```redis
EXISTS student:name
```

### Delete a key

```redis
DEL student:name
```

### Store a numerical counter

```redis
SET page:views 0
INCR page:views
INCR page:views
GET page:views
```

Result:

```text
2
```

### Increment by a specific amount

```redis
INCRBY page:views 10
```

### Decrement

```redis
DECR page:views
```

### Append text

```redis
APPEND message "Hello"
```

### Get string length

```redis
STRLEN message
```

### Set expiration

```redis
SET otp:101 482193 EX 60
```

### Real-world applications

- Page-view counters.
- Temporary tokens.
- Simple cached values.
- Application flags.
- Numeric counters.
- Short messages.

### Complexity intuition

A basic GET or SET operation is generally O(1) with respect to the stored key lookup, while operations involving larger values can also depend on the amount of data processed.

Do not assume every string-related operation has identical cost.

---

# 🧑‍🎓 03.3 — REDIS HASHES

## What is a Hash?

Imagine a student record.

```text
Student ID: 101

Name: Aman
Age: 19
Branch: CSE
Year: 2
```

Instead of storing every field as an independent key, Redis Hashes allow related field-value pairs to be stored under one key.

### Visualisation

```text
             student:101
                  |
        +---------+---------+
        |         |         |
        v         v         v
       name      age      branch
        |         |         |
        v         v         v
       Aman      19        CSE
```

### Create a Hash

```redis
HSET student:101 name "Aman" age 19 branch "CSE"
```

### Retrieve all fields

```redis
HGETALL student:101
```

### Retrieve one field

```redis
HGET student:101 name
```

### Update a field

```redis
HSET student:101 age 20
```

### Retrieve multiple fields

```redis
HMGET student:101 name age branch
```

### Check field existence

```redis
HEXISTS student:101 name
```

### Delete a field

```redis
HDEL student:101 age
```

### Count fields

```redis
HLEN student:101
```

### Increment a numerical field

```redis
HINCRBY student:101 attendance 1
```

### Real-world applications

- User profiles.
- Product attributes.
- Application settings.
- Session metadata.
- Configuration records.

### Important distinction

A Redis Hash is not identical to a JSON document database.

It stores field-value pairs, and each field's value is represented as a Redis string.

For nested structured documents, specialised JSON capabilities may be appropriate where available.

---

# 📋 03.4 — REDIS LISTS

## What is a List?

Imagine students standing in a line.

```text
FRONT                         BACK

[Aman] → [Rahul] → [Sneha] → [Riya]
```

A list is an ordered collection of elements.

Redis Lists support insertion and removal operations at both ends.

### Add elements from the left

```redis
LPUSH tasks "Learn Redis"
LPUSH tasks "Practise Commands"
LPUSH tasks "Build Project"
```

### Retrieve elements

```redis
LRANGE tasks 0 -1
```

### Add from the right

```redis
RPUSH tasks "Testing"
```

### Remove from the left

```redis
LPOP tasks
```

### Remove from the right

```redis
RPOP tasks
```

### Count elements

```redis
LLEN tasks
```

### Retrieve a particular index

```redis
LINDEX tasks 0
```

### Visualisation

```text
LPUSH
  |
  v
[NEW] → [OLD] → [OLDER]


RPUSH
  |
  v
[OLD] → [OLDER] → [NEW]
```

### Industry applications

- Simple queues.
- Recent activity lists.
- Ordered task collections.
- Limited history lists.
- Lightweight work distribution.

### Important warning

Redis Lists can support simple queue patterns, but production-grade job processing requires careful handling of acknowledgement, retries, duplicate delivery and failure recovery.

Redis Streams may be more appropriate for some event-processing workloads.

---

# 🎯 03.5 — REDIS SETS

## What is a Set?

Imagine a classroom attendance list.

A student should appear only once.

```text
Aman
Rahul
Sneha
Riya
```

A Set stores unique members.

If you add Aman twice, the Set still contains one Aman.

### Add members

```redis
SADD course:students Aman Rahul Sneha
```

### Retrieve members

```redis
SMEMBERS course:students
```

### Check membership

```redis
SISMEMBER course:students Aman
```

### Remove a member

```redis
SREM course:students Rahul
```

### Count members

```redis
SCARD course:students
```

### Add a duplicate

```redis
SADD course:students Aman
```

The Set does not create a second Aman entry.

### Set operations

Suppose:

```redis
SADD course:python Aman Rahul Sneha
SADD course:java Rahul Sneha Riya
```

#### Intersection

Students learning both courses:

```redis
SINTER course:python course:java
```

Expected members:

```text
Rahul
Sneha
```

#### Union

Students learning either course:

```redis
SUNION course:python course:java
```

#### Difference

Students learning Python but not Java:

```redis
SDIFF course:python course:java
```

### Real-world applications

- Unique users.
- Tags.
- Membership systems.
- Permissions.
- Common-interest calculations.
- Feature membership.

---

# 🏆 03.6 — REDIS SORTED SETS

This is one of the most powerful structures for real-time ranking problems.

## What is a Sorted Set?

Imagine a gaming leaderboard.

```text
Aman   → 1200 points
Rahul  → 1500 points
Sneha  → 1800 points
```

We need to maintain players according to their scores.

A Sorted Set stores unique members associated with numerical scores.

Members are ordered according to their scores.

### Add members

```redis
ZADD game:leaderboard 1200 Aman
ZADD game:leaderboard 1500 Rahul
ZADD game:leaderboard 1800 Sneha
```

### Retrieve ascending order

```redis
ZRANGE game:leaderboard 0 -1 WITHSCORES
```

### Retrieve descending order

```redis
ZREVRANGE game:leaderboard 0 -1 WITHSCORES
```

### Retrieve highest-scoring player

```redis
ZREVRANGE game:leaderboard 0 0 WITHSCORES
```

### Increment score

```redis
ZINCRBY game:leaderboard 100 Aman
```

### Find rank

```redis
ZREVRANK game:leaderboard Aman
```

### Count members

```redis
ZCARD game:leaderboard
```

### Visualisation

```text
              LEADERBOARD
                   |
          +--------+--------+
          |        |        |
          v        v        v
        Sneha    Rahul     Aman
         1800     1500     1200
          |
          v
       TOP PLAYER
```

### Why not use an ordinary List?

Because a Sorted Set is designed for score-based ordering and ranking operations.

### Industry applications

- Gaming leaderboards.
- Priority rankings.
- Ranking-based recommendation systems.
- Real-time scoreboards.
- Time-based ranking models.

---

# 📡 03.7 — REDIS STREAMS

Now let's understand a different problem.

Imagine a university platform.

Every time something happens, we want to record an event.

```text
Student logged in
Course opened
Assignment submitted
Payment completed
```

We need an ordered event history.

A Redis Stream provides an append-oriented data structure for this purpose.

### Add an event

```redis
XADD university:events * student_id 101 action login
```

Another event:

```redis
XADD university:events * student_id 102 action assignment_submitted
```

### Read events

```redis
XRANGE university:events - +
```

### Visualisation

```text
              EVENT STREAM
                    |
                    v
        +-----------+-----------+
        |           |           |
        v           v           v
      EVENT 1     EVENT 2     EVENT 3
        |           |           |
        v           v           v
      LOGIN      COURSE      PAYMENT
                 OPENED
```

### Why Streams?

They support:

- Ordered event records.
- Stream IDs.
- Range-based reading.
- Consumer groups.
- Message acknowledgement.
- Pending-entry tracking.

### Industry applications

- Event processing.
- Activity tracking.
- Background workflows.
- Asynchronous processing.
- Event-driven architectures.

### Streams versus Pub/Sub

Streams maintain stored entries that consumers can read later.

Pub/Sub primarily distributes messages to currently subscribed clients.

They solve different messaging problems.

We will study this difference more deeply in Level 02.

---

# 🧮 03.8 — REDIS BITMAPS

Imagine tracking whether 1,000 students attended class.

For each student:

```text
1 = Present
0 = Absent
```

Instead of storing a separate word such as "present" for every student, a bitmap can use individual bits.

### Example

```redis
SETBIT attendance:2026-12-21 0 1
SETBIT attendance:2026-12-21 1 0
SETBIT attendance:2026-12-21 2 1
```

Read values:

```redis
GETBIT attendance:2026-12-21 0
GETBIT attendance:2026-12-21 1
```

### Visualisation

```text
STUDENT INDEX

0   1   2   3   4   5
|   |   |   |   |   |
1   0   1   1   0   1

1 = Present
0 = Absent
```

### Industry applications

- Daily activity tracking.
- Feature flags.
- Attendance tracking.
- Compact boolean information.
- User activity analysis.

### Important detail

Redis Bitmaps operate on bits inside string values.

They are not a completely separate physical storage object.

---

# 🔢 03.9 — REDIS BITFIELDS

Bitfields allow Redis strings to represent multiple fixed-width integer values at specified bit offsets.

Imagine packing several small numerical values into one compact storage area.

### Example

```redis
BITFIELD game:stats SET u8 0 10
```

This stores an unsigned 8-bit integer at bit offset 0.

Read it:

```redis
BITFIELD game:stats GET u8 0
```

### Why are Bitfields useful?

They can help represent compact numerical information and perform atomic operations on encoded integer fields.

### Industry applications

- Compact counters.
- Packed numerical state.
- Efficient bit-level data representation.

We will investigate overflow behaviour and signed versus unsigned integer representations in later modules.

---

# 📊 03.10 — REDIS HYPERLOGLOG

Imagine a website receives 10 million visits.

You want to estimate how many unique visitors came to the website.

Maintaining a complete exact set of every visitor may require substantial memory.

HyperLogLog is a probabilistic data structure that estimates the cardinality of a set.

Cardinality means the number of distinct elements.

### Example

```redis
PFADD visitors:today user1 user2 user3
PFADD visitors:today user2 user4
```

Estimate unique visitors:

```redis
PFCOUNT visitors:today
```

### Visualisation

```text
VISITORS

user1
user2
user3
user2
user4
user1

        |
        v
UNIQUE VISITORS

user1
user2
user3
user4

        |
        v
HYPERLOGLOG ESTIMATE
```

### Important limitation

HyperLogLog provides an approximate count, not an exact list of users.

Use it when approximate cardinality is acceptable.

---

# 🌍 03.11 — REDIS GEOSPATIAL INDEXES

Imagine a food-delivery application.

A user wants to find nearby restaurants.

We need to represent geographical coordinates.

Redis provides geospatial commands built on Sorted Set functionality.

### Add locations

```redis
GEOADD restaurants 77.2090 28.6139 DelhiCafe
GEOADD restaurants 72.8777 19.0760 MumbaiCafe
```

The coordinates are longitude followed by latitude.

### Search nearby locations

```redis
GEOSEARCH restaurants
  FROMLONLAT 77.2090 28.6139
  BYRADIUS 100 KM
  ASC
  WITHDIST
```

This is a conceptual nearby-search example.

### Industry applications

- Nearby restaurants.
- Delivery tracking.
- Location-based services.
- Store discovery.
- Geographical proximity searches.

### Important note

Geospatial calculations and distance approximations have limitations. Production systems must choose appropriate coordinate systems, accuracy requirements and geographic constraints.

---

# 🧠 03.12 — PROBABILISTIC DATA STRUCTURES

Some applications need to answer questions approximately.

For example:

"Have we probably seen this user before?"

A probabilistic data structure can provide memory-efficient answers with controlled error characteristics.

Redis supports several specialised probabilistic capabilities depending on the available Redis distribution and modules.

Examples include:

- Bloom Filters.
- Cuckoo Filters.
- Count-Min Sketch.
- Top-K.
- HyperLogLog.
- t-digest.

### Bloom Filter intuition

Imagine a security guard checking whether someone may be on a visitor list.

A Bloom Filter can say:

- Definitely not present.
- Possibly present.

It may produce false positives.

It does not produce false negatives under its standard assumptions.

### Why useful?

It can reduce expensive lookups when dealing with very large sets of possible elements.

### Important availability distinction

Some advanced probabilistic data structures are provided through Redis modules or specialised distributions rather than being interchangeable with every core Redis command set.

Always verify the capabilities of your actual server.

---

# 📦 03.13 — REDIS JSON AND SPECIALISED DATA CAPABILITIES

Redis's ecosystem includes capabilities for JSON documents, time-series information and vector search.

These are important to know about, but we must distinguish them from the basic core data structures.

### JSON

A JSON-oriented capability allows applications to store and manipulate structured JSON documents.

Example:

```json
{
  "student": {
    "name": "Aman",
    "branch": "CSE",
    "year": 2
  }
}
```

### Time Series

Useful for time-stamped measurements.

Example:

```text
10:00 → 25°C
10:01 → 26°C
10:02 → 25°C
```

### Vector Sets

Specialised structures for vector similarity operations.

Useful in areas such as:

- Semantic search.
- Recommendations.
- Retrieval-augmented generation.
- Similarity-based retrieval.

### Important

Availability, command syntax and feature behaviour depend on the Redis version, distribution and installed capabilities.

We will study specialised integrations and advanced data capabilities separately rather than pretending every installation exposes exactly the same feature set.

---

# 🧠 03.14 — DATA STRUCTURE COMPARISON

Now let's compare all the important structures.

| Data Structure | Organisation | Best suited for |
|---|---|---|
| String | Single byte sequence | Simple values and counters |
| Hash | Field-value pairs | Records |
| List | Ordered sequence | Queue-like operations |
| Set | Unique unordered members | Membership |
| Sorted Set | Unique members with scores | Ranking |
| Stream | Ordered event entries | Event processing |
| Bitmap | Bits inside strings | Boolean tracking |
| Bitfield | Packed integer fields | Compact numerical data |
| HyperLogLog | Probabilistic cardinality | Unique-count estimation |
| Geospatial | Geographic coordinates | Nearby search |

### The engineering decision rule

Ask:

1. What information am I storing?
2. What operations will be performed?
3. Do I need ordering?
4. Do I need uniqueness?
5. Do I need ranking?
6. Do I need expiration?
7. Do I need exact or approximate results?
8. How much memory will the structure consume?

Choose the data structure based on the required operations.

---

## 03.15 — Redis Data Structure Complexity

Understanding Big-O notation helps predict how operations scale.

| Operation | Typical complexity |
|---|---|
| GET | O(1) |
| SET | O(1) for basic key assignment |
| INCR | O(1) |
| HGET | O(1) |
| HSET | O(1) per field operation on average |
| LPUSH | O(1) |
| RPUSH | O(1) |
| LPOP | O(1) |
| RPOP | O(1) |
| SISMEMBER | O(1) on average |
| SADD | O(1) per element on average |
| ZADD | O(log N) per element |
| ZRANGE | O(log N + M) for the relevant range |
| SCARD | O(1) |
| LLEN | O(1) |
| HLEN | O(1) |

Where:

- N = number of elements.
- M = number of returned elements.

These are typical documented complexity models, not guarantees of identical execution time across all workloads.

Always inspect the complexity of the exact command you use.

---

## 03.16 — ATOMICITY OF INDIVIDUAL COMMANDS

Consider this operation:

```redis
INCR bank:account:views
```

Redis performs the increment as one command.

An individual command is atomic: another command cannot observe a partially completed execution of that command.

This is useful for counters and similar operations.

But do not confuse this with a complete multi-step SQL-style transaction.

Consider:

```text
GET balance
Calculate new balance
SET balance
```

If the application performs these as separate commands, other clients may interfere between steps.

For complex multi-step operations, Redis provides mechanisms such as:

- MULTI/EXEC.
- WATCH.
- Lua scripting.
- Redis Functions.

We will investigate them in Level 02.

---

## 03.17 — DATA MODELLING IN REDIS

Now let's apply everything.

Suppose CampusFlow requires:

- Student information.
- Student sessions.
- Course membership.
- Course ranking.
- Activity events.
- Page views.

We can design the keyspace like this:

```text
student:101
    |
    v
   HASH
    |
    +-- name
    +-- branch
    +-- year


session:abc123
    |
    v
   HASH + TTL


course:python:students
    |
    v
   SET


course:leaderboard
    |
    v
  SORTED SET


campus:events
    |
    v
   STREAM


page:views
    |
    v
  STRING COUNTER
```

### Example implementation

```redis
HSET student:101 name Aman branch CSE year 2

HSET session:abc123 student_id 101 status active
EXPIRE session:abc123 1800

SADD course:python:students 101 102 103

ZADD course:leaderboard 1200 Aman
ZADD course:leaderboard 1500 Rahul

XADD campus:events * student_id 101 action login

SET page:views 0
INCR page:views
```

Now retrieve:

```redis
HGETALL student:101

TTL session:abc123

SMEMBERS course:python:students

ZREVRANGE course:leaderboard 0 -1 WITHSCORES

XRANGE campus:events - +

GET page:views
```

This is our first integrated Redis data model.

---

## 03.18 — M03 INDUSTRY CASE STUDY: REAL-TIME UNIVERSITY PLATFORM

Let's build a conceptual system.

### Business requirements

CampusFlow needs to:

1. Store student profiles.
2. Track login sessions.
3. Maintain course membership.
4. Show live leaderboards.
5. Track activity events.
6. Count page visits.
7. Identify active users.

### Data structure selection

| Requirement | Redis structure |
|---|---|
| Student profile | Hash |
| Session | Hash + TTL |
| Course membership | Set |
| Leaderboard | Sorted Set |
| Activity events | Stream |
| Page views | String counter |
| Daily attendance flags | Bitmap |
| Approximate unique visitors | HyperLogLog |

### Architecture

```text
                  CAMPUSFLOW
                       |
                       v
                  BACKEND API
                       |
           +-----------+-----------+
           |           |           |
           v           v           v
         HASH         SET       SORTED SET
           |           |           |
           v           v           v
        STUDENTS     COURSES    LEADERBOARD
           |
           +-----------------------+
           |
           v
         REDIS
           |
      +----+----+
      |         |
      v         v
   STREAM    COUNTERS
      |         |
      v         v
   ACTIVITY   ANALYTICS
```

### Engineering questions

1. What if Redis restarts?
2. What if the leaderboard contains millions of users?
3. What if a user submits duplicate events?
4. What if a session expires while the user is active?
5. What if Redis memory becomes full?
6. What if the same key is updated by multiple clients?
7. What if an event consumer fails halfway through processing?

These are the questions that transform a database learner into an engineer.

---

# 🧪 03.19 — COMPLETE LEVEL 01 PRACTICAL LAB

## Lab Project: Redis Student Management Playground

### Objective

Build a small Redis-based data model for a university.

### Requirements

- Student profiles.
- Temporary sessions.
- Course membership.
- Leaderboards.
- Activity history.
- Page-view counters.
- Attendance flags.

### Step 1 — Student profiles

```redis
HSET student:101 name Aman branch CSE year 2
HSET student:102 name Rahul branch CSE year 2
HSET student:103 name Sneha branch IT year 2
```

### Step 2 — Student sessions

```redis
HSET session:101 user_id 101 status active
EXPIRE session:101 1800
```

### Step 3 — Course membership

```redis
SADD course:python:students 101 102
SADD course:java:students 102 103
```

### Step 4 — Leaderboard

```redis
ZADD coding:leaderboard 150 Aman
ZADD coding:leaderboard 200 Rahul
ZADD coding:leaderboard 180 Sneha
```

### Step 5 — Activity history

```redis
XADD campus:activity * user 101 action login

XADD campus:activity * user 102 action course_opened

XADD campus:activity * user 103 action assignment_submitted
```

### Step 6 — Page-view counter

```redis
SET dashboard:views 0

INCR dashboard:views
INCR dashboard:views
INCR dashboard:views
```

### Step 7 — Attendance bitmap

```redis
SETBIT attendance:today 0 1
SETBIT attendance:today 1 0
SETBIT attendance:today 2 1
```

### Step 8 — Inspect everything

```redis
HGETALL student:101

TTL session:101

SMEMBERS course:python:students

ZREVRANGE coding:leaderboard 0 -1 WITHSCORES

XRANGE campus:activity - +

GET dashboard:views

BITCOUNT attendance:today
```

### Step 9 — Cleanup

```redis
DEL student:101
DEL student:102
DEL student:103

DEL session:101

DEL course:python:students
DEL course:java:students

DEL coding:leaderboard
DEL campus:activity

DEL dashboard:views
DEL attendance:today
```

**Warning:** These cleanup commands are for your isolated practice dataset. Never copy broad deletion patterns into a production database without verifying exactly what they affect.

---

# 🎯 04. LEVEL 01 CONSOLIDATED PRACTICE

Now test your understanding.

## Beginner Questions 🟢

1. What is data?
2. What is a database?
3. What is Redis?
4. What does in-memory mean?
5. What is a key?
6. What is a value?
7. What is a key-value store?
8. What is a cache?
9. What is a cache hit?
10. What is a cache miss?

## Intermediate Questions 🔵

11. Explain Redis client-server architecture.
12. What is RESP?
13. What is a keyspace?
14. What are logical Redis databases?
15. What is TTL?
16. Explain key expiration.
17. Why does Redis need memory management?
18. Why is Redis not simply a cache?
19. What is the difference between a Hash and a String?
20. What is the difference between a List and a Set?

## Advanced Questions 🟠

21. Why are Sorted Sets useful for leaderboards?
22. Why are Redis Streams different from Pub/Sub?
23. Why can HyperLogLog not provide an exact unique-user list?
24. Why can actual memory usage exceed the visible data size?
25. Why is `KEYS *` dangerous in production?
26. Explain active and passive expiration.
27. What is the difference between Redis and PostgreSQL?
28. Why does atomicity of a command not automatically guarantee correctness of an entire business workflow?
29. How would you design session storage?
30. How would you design a real-time leaderboard?

## Expert Questions 🔴

31. Design a Redis data model for an e-commerce application.

32. An application receives 100,000 repeated product requests. Explain how Redis might reduce primary database workload.

33. Redis memory consumption is increasing continuously. Develop an investigation plan.

34. A cache contains outdated product prices. Design an invalidation strategy.

35. A session expires while a user is still working. Identify possible design problems.

36. A leaderboard updates incorrectly during simultaneous score changes. Investigate possible causes.

37. A notification system loses messages when subscribers disconnect. Would you choose Pub/Sub or Streams? Justify your decision.

38. Design a temporary OTP system with appropriate expiration and security considerations.

39. A Redis keyspace contains millions of keys. How would you inspect it safely?

40. A team wants to store all business data in Redis. Explain the architectural risks.

---

# 🧠 05. LEVEL 01 MASTERY ASSESSMENT

Score yourself honestly.

| Skill | Required evidence |
|---|---|
| Redis fundamentals | Explain Redis without notes |
| Database understanding | Compare major database models |
| In-memory model | Explain RAM and persistence |
| Architecture | Draw client-server flow |
| Keyspace | Design consistent key names |
| TTL | Implement temporary keys |
| Strings | Implement counters |
| Hashes | Store structured records |
| Lists | Implement ordered collections |
| Sets | Implement unique membership |
| Sorted Sets | Build a leaderboard |
| Streams | Record ordered events |
| Bitmaps | Track boolean information |
| HyperLogLog | Explain approximate cardinality |
| Data modelling | Build CampusFlow data model |

### Mastery rules

- At least 80% in conceptual assessment.
- Complete the integrated practical lab.
- Explain all five major data structures independently.
- Solve at least three advanced industry challenges.
- Correctly explain Redis's limitations and trade-offs.

These are curriculum completion targets, not externally certified scores.

---

# 🏢 06. INDUSTRY CASE STUDY COLLECTION

Before leaving Level 01, investigate these scenarios.

| No. | Scenario | Primary concept |
|---|---|---|
| 01 | Product pages load slowly | Caching |
| 02 | OTP remains valid too long | TTL |
| 03 | Gaming leaderboard updates | Sorted Sets |
| 04 | Unique student membership | Sets |
| 05 | Login session expires | Expiration |
| 06 | Student activity history | Streams |
| 07 | Attendance tracking | Bitmaps |
| 08 | Unique visitor estimation | HyperLogLog |
| 09 | Popular content counters | Strings |
| 10 | Student profiles | Hashes |

For every scenario, write:

1. Problem description.
2. Business requirements.
3. Selected data structure.
4. Redis commands.
5. Expected output.
6. Potential failure cases.
7. Alternative solution.
8. Design limitations.

---

# 🔬 07. ADVANCED KNOWLEDGE PREVIEW

Level 01 gives us the conceptual foundation.

The following topics will receive dedicated engineering treatment in later levels.

| Advanced topic | Upcoming level |
|---|---|
| Event loop internals | L03 |
| Internal dictionaries | L03 |
| Dynamic strings | L03 |
| Hash table resizing | L03 |
| Quicklist internals | L03 |
| Skiplist internals | L03 |
| Memory allocation | L03 |
| Memory fragmentation | L03 |
| RDB persistence | L03 / L05 |
| AOF persistence | L03 / L05 |
| Transactions | L02 |
| WATCH and optimistic locking | L02 |
| Lua scripting | L02 |
| Redis Functions | L02 |
| Replication | L03 / L05 |
| Sentinel | L03 / L05 |
| Redis Cluster | L03 / L05 |
| Benchmarking | L04 |
| Eviction policies | L03 / L04 |
| Security and ACL | L05 |
| Source-code research | L06 |

We are not skipping these topics.

We are placing them where their prerequisites make sense.

---

# 📚 08. OFFICIAL TECHNICAL REFERENCES

Use official documentation as the primary source of truth.

1. Redis Getting Started
2. Redis Data Types
3. Redis Commands Reference
4. Redis Keyspace
5. Redis Memory Optimisation
6. Redis Expiration
7. Redis Protocol
8. Redis University learning material
9. Redis source repository

Important technical references:

- https://redis.io/docs/latest/get-started/
- https://redis.io/docs/latest/develop/data-types/
- https://redis.io/docs/latest/commands/
- https://redis.io/docs/latest/develop/reference/keyspace/
- https://redis.io/docs/latest/develop/reference/eviction/
- https://github.com/redis/redis

Always check command availability and behaviour against the Redis version you are actually using.

---

# 🏆 09. LEVEL 01 FINAL COMPLETION CHECKLIST

## Module 01 — Fundamentals

- [ ] Understand what data is.
- [ ] Understand databases.
- [ ] Understand database categories.
- [ ] Understand Redis history.
- [ ] Understand key-value architecture.
- [ ] Understand in-memory storage.
- [ ] Understand caching.
- [ ] Understand Redis use cases.
- [ ] Understand Redis limitations.
- [ ] Complete M01 practical labs.

## Module 02 — Architecture and Memory

- [ ] Understand client-server architecture.
- [ ] Understand RESP.
- [ ] Understand keys and values.
- [ ] Understand keyspace.
- [ ] Understand logical databases.
- [ ] Understand memory organisation.
- [ ] Understand TTL.
- [ ] Understand expiration.
- [ ] Inspect memory statistics.
- [ ] Complete M02 practical labs.

## Module 03 — Data Structures

- [ ] Understand Strings.
- [ ] Understand Hashes.
- [ ] Understand Lists.
- [ ] Understand Sets.
- [ ] Understand Sorted Sets.
- [ ] Understand Streams.
- [ ] Understand Bitmaps.
- [ ] Understand Bitfields.
- [ ] Understand HyperLogLog.
- [ ] Understand Geospatial indexes.
- [ ] Understand specialised data capabilities.
- [ ] Complete the CampusFlow data-model lab.

## Overall Level 01

- [ ] Complete conceptual assessment.
- [ ] Complete independent challenges.
- [ ] Investigate industry scenarios.
- [ ] Complete integrated practical project.
- [ ] Explain the Redis architecture independently.
- [ ] Demonstrate correct data-structure selection.

---

# 🚀 10. WHAT COMES NEXT?

Congratulations! You have reached the end of the Redis Level 01 learning document.

But remember:

**Reading is not mastery. Understanding is demonstrated through implementation.**

Our next destination is:

# 🥈 LEVEL 02 — IMPLEMENT

| Module | Title |
|---|---|
| M01 | Redis Development Environment, CLI and Client Programming |
| M02 | Advanced Data Operations and Application Integration |
| M03 | Full-Stack Redis Application Engineering |

We will move from knowing Redis to building real applications with it.

---

# ❤️ FINAL MESSAGE

Aman, ek baat yaad rakhna.

Database engineering ka matlab sirf commands yaad karna nahi hota.

Ek engineer ko samajhna hota hai:

- Information kaise organise hoti hai.
- Data access expensive kyun hota hai.
- Different structures different problems kyun solve karte hain.
- Memory kaise consume hoti hai.
- Applications database ke saath kaise communicate karti hain.
- Real systems mein failures kyun hote hain.
- Aur sabse important: correct solution kaise choose karna hai.

Kabhi Redis command error degi.

Kabhi output unexpected aayega.

Kabhi application slow hogi.

Kabhi memory usage samajh nahi aayega.

Panic nahi karna. 😂

Error is not the end of learning.

Error is evidence that we have something to investigate.

**Understand like a beginner. Reason like a computer scientist. Build like an engineer.**

🔴 END OF REDIS — LEVEL 01: UNDERSTAND.
