# 🧠 Redis Level 01 — Module 02
# Redis Architecture, Memory and Data Organisation

> **Level:** Redis L01 — Understand  
> **Module:** M02 — Architecture, Memory and Data Organisation  
> **Learning mode:** Zero to Advanced Conceptual Understanding  
> **Primary technology:** Redis  
> **Focus:** Server architecture, memory organisation, communication protocol, keyspace, expiration, memory management and internal execution flow.

---

# 🌸 Welcome to Redis's Brain!

Bhai, Module 01 mein humne Redis ko introduce kiya tha.

Ab imagine karo ki Redis ek extremely fast digital warehouse hai. 📦

Tum us warehouse ke bahar khade ho aur ek instruction bhejte ho:

```redis
SET user:101:name "Aman"
```

Redis ke andar kya hota hai?

- Tumhara command server tak kaise pahunchta hai?
- Server ko kaise pata chalta hai ki `SET` ka matlab kya hai?
- Redis data ko memory mein kahan rakhta hai?
- Redis ko kaise pata chalta hai ki `user:101:name` naam ki key already exist karti hai ya nahi?
- Agar memory full hone lage toh kya hoga?
- Agar key expire ho jaye toh Redis usse kaise handle karega?
- Client aur server ke beech communication ka actual format kya hota hai?

Ye saare questions isi module mein solve honge.

Aur haan, is module ke end tak tum Redis ko sirf ek database nahi, balki ek engineered software system ki tarah samajhne lagoge. 🚀

---

# 🗺️ MODULE NAVIGATION MAP

```text
                    REDIS INTERNAL WORLD
                            |
            ┌───────────────┴───────────────┐
            |                               |
       CLIENT SIDE                     REDIS SERVER
            |                               |
     Application Code               Network Listener
            |                               |
       Redis Client                    RESP Parser
            |                               |
       TCP / TLS                     Command Processor
            |                               |
            └───────────────┬───────────────┘
                            |
                     COMMAND EXECUTION
                            |
                    ┌───────┴───────┐
                    |               |
                 KEYSPACE       MEMORY ENGINE
                    |               |
                 Database        Allocation
                    |               |
                 Keys/Values     Expiration
                    |               |
                    └───────┬───────┘
                            |
                    RESPONSE TO CLIENT
```

## What you will master

| Domain | Knowledge you will develop |
|---|---|
| Server architecture | Redis process, event loop, clients and execution |
| Network communication | TCP, sockets, RESP and request-response |
| Command processing | Parsing, validation, execution and response |
| Keyspace | Keys, namespaces, logical databases and lookup |
| Memory organisation | Objects, data structures and memory allocation |
| Expiration | TTL, EXPIRE, lazy and active expiration |
| Memory management | Memory limits, eviction and fragmentation |
| Configuration | Redis configuration and runtime inspection |
| Production awareness | Performance, debugging and architecture trade-offs |

---

# 📚 D01 — Understanding the Redis Server

## 1.1 What is a server?

Pehle ek basic concept clear karte hain.

A server is a computer program that provides services to other programs called clients.

Example:

Tumhare laptop par ek Redis server run ho raha hai.

Tumhari Python application Redis server se data maangti hai.

```text
Python Application
       |
       | Request
       v
 Redis Server
       |
       | Response
       v
Python Application
```

Python application = Client

Redis process = Server

Important:

Server ka matlab necessarily ek separate physical computer nahi hota.

Client aur server same laptop par bhi run kar sakte hain.

## 1.2 Redis server process

Redis server ek running process hota hai.

Linux par commonly:

```bash
redis-server
```

Windows par Redis-compatible environment ke according server start kar sakte ho. Official Redis documentation aur supported installation instructions use karo.

Check server:

```bash
redis-cli PING
```

Expected output:

```text
PONG
```

What happened?

1. Redis CLI ne server se connection establish kiya.
2. CLI ne `PING` command send ki.
3. Redis server ne command process ki.
4. Redis ne `PONG` response return kiya.

Simple, right? 😂

But internally iske peeche networking, protocol parsing aur command execution ka mechanism hota hai.

## 1.3 Redis process mental model

Redis ko ek digital office samjho.

| Redis Component | Office Analogy |
|---|---|
| Redis server | Entire office |
| Client connection | Customer entering office |
| Command parser | Receptionist reading request |
| Command executor | Employee performing task |
| Keyspace | Filing cabinet |
| Memory allocator | Storage manager |
| Response | Final answer to customer |

Ye analogy concept samajhne ke liye hai. Actual implementation isse more complex hai.

---

# 📚 D02 — Redis Client-Server Architecture

## 2.1 What is client-server architecture?

Client-server architecture is a computing model where one system requests services and another system provides them.

Imagine:

Tum ek restaurant mein ho.

Tum waiter ko bolte ho:

"Ek pizza order karna hai."

Waiter request kitchen tak pahunchata hai.

Kitchen pizza prepare karta hai.

Waiter pizza tumhare paas laata hai.

Redis mein bhi similar request-response model hota hai.

```text
APPLICATION
    |
    | 1. Send command
    v
REDIS CLIENT LIBRARY
    |
    | 2. Encode request
    v
NETWORK CONNECTION
    |
    | 3. Transfer bytes
    v
REDIS SERVER
    |
    | 4. Parse command
    | 5. Execute operation
    | 6. Prepare response
    v
NETWORK CONNECTION
    |
    | 7. Return response
    v
REDIS CLIENT
    |
    v
APPLICATION RECEIVES RESULT
```

## 2.2 Redis client kya hota hai?

A Redis client is a program or library that communicates with a Redis server.

Examples:

- redis-py — Python
- node-redis — Node.js
- Jedis — Java
- Lettuce — Java
- go-redis — Go

Official client documentation:

- Python: https://redis.io/docs/latest/develop/clients/redis-py/
- Node.js: https://redis.io/docs/latest/develop/clients/nodejs/
- Java: https://redis.io/docs/latest/develop/clients/java/

Client library ka kaam:

1. Server se connection establish karna.
2. Commands ko protocol format mein encode karna.
3. Server ko commands send karna.
4. Responses receive karna.
5. Responses ko programming-language objects mein convert karna.
6. Connection management handle karna.

## 2.3 Redis connection

Redis commonly TCP networking use karta hai.

Default Redis TCP port:

```text
6379
```

Common connection address:

```text
127.0.0.1:6379
```

Break it:

| Part | Meaning |
|---|---|
| 127.0.0.1 | Local machine |
| 6379 | Redis server port |

Example:

```bash
redis-cli -h 127.0.0.1 -p 6379
```

Here:

- `-h` specifies host.
- `-p` specifies port.

### What is localhost?

`localhost` means the same machine on which the client is running.

It commonly resolves to:

```text
127.0.0.1
```

or an IPv6 loopback address.

Important distinction:

```text
localhost != Internet
```

A local Redis connection does not require the application to contact a remote server.

## 2.4 What happens when a connection is established?

Simplified connection lifecycle:

```text
CLIENT
  |
  | Connect request
  v
REDIS LISTENER
  |
  | Accept connection
  v
CLIENT CONNECTION CREATED
  |
  | Send command
  v
COMMAND PROCESSING
  |
  | Return response
  v
CONNECTION REMAINS OPEN
```

Redis can handle multiple clients.

Example:

```text
             REDIS SERVER
                  |
       ┌──────────┼──────────┐
       |          |          |
     Client A   Client B   Client C
       |          |          |
    Python       Node       Java
```

Each client can communicate with the same Redis server.

## 2.5 Connection lifecycle

A connection generally involves:

1. Establishing a network connection.
2. Optional authentication.
3. Optional client configuration.
4. Sending commands.
5. Receiving responses.
6. Closing the connection or returning it to a connection pool.

Production applications usually avoid creating a brand-new TCP connection for every single command.

Why?

Because connection establishment has overhead.

Connection pooling helps applications reuse established connections.

## 2.6 Connection pooling

Suppose your application handles 1,000 requests.

Bad approach:

```text
Request 1 -> Create connection -> Query -> Close
Request 2 -> Create connection -> Query -> Close
Request 3 -> Create connection -> Query -> Close
```

Better approach:

```text
              CONNECTION POOL
             /      |      \
          Conn 1  Conn 2  Conn 3
             \      |      /
              Application
```

A pool maintains reusable connections.

Benefits:

- Less connection-establishment overhead.
- Better resource management.
- More predictable application performance.

But a pool should not be infinitely large.

Too many connections can increase server resource consumption.

---

# 📚 D03 — Redis Network Protocol: RESP

Now comes an important engineering topic.

A computer does not directly understand a human-readable command such as:

```redis
SET name Aman
```

Network communication transfers bytes.

Therefore, client and server need a common communication format.

Redis uses RESP.

## 3.1 What is RESP?

RESP stands for Redis Serialization Protocol.

It is the protocol Redis uses to represent commands and responses between clients and servers.

Think of RESP as a common language.

```text
Python Client  ----\
                    \
Node Client   -------> RESP -------> Redis Server
                    /
Java Client   -----/
```

Different programming languages can communicate with Redis because they follow the same protocol.

## 3.2 RESP data types

Important RESP2 types include:

| Prefix | Type | Meaning |
|---|---|---|
| `+` | Simple string | Simple textual response |
| `-` | Error | Error response |
| `:` | Integer | Integer response |
| `$` | Bulk string | Binary-safe string |
| `*` | Array | Collection of elements |

RESP3 introduces additional types and richer representations.

For this module, first master RESP2 because it makes the basic wire format easy to understand.

## 3.3 Simple string

Example response:

```text
+OK\r\n
```

Breakdown:

- `+` = Simple string.
- `OK` = Content.
- `\r\n` = End of response line.

Redis CLI normally displays:

```text
OK
```

The protocol markers are hidden by the CLI.

## 3.4 Integer response

Example:

```text
:100\r\n
```

Meaning:

Redis returned the integer:

```text
100
```

## 3.5 Error response

Example:

```text
-ERR unknown command 'HELLOX'\r\n
```

Meaning:

The server could not process the supplied command.

## 3.6 Bulk string

Example:

```text
$5\r\n
Hello\r\n
```

Meaning:

- `$5` says the payload contains five bytes.
- `Hello` is the actual payload.
- `\r\n` terminates the payload.

Notice:

The number represents bytes, not necessarily the number of visible characters.

This distinction becomes important when working with UTF-8 and non-ASCII text.

## 3.7 Array

Example:

```text
*3\r\n
$3\r\n
SET\r\n
$4\r\n
name\r\n
$4\r\n
Aman\r\n
```

This represents:

```redis
SET name Aman
```

The first line:

```text
*3
```

means the array has three elements.

The three elements are:

1. SET
2. name
3. Aman

## 3.8 Visualising command encoding

Human-readable command:

```redis
SET user:1 Aman
```

Conceptual RESP2 representation:

```text
*3
$3
SET
$6
user:1
$4
Aman
```

Actual network representation includes CRLF delimiters after the relevant protocol components.

## 3.9 Why RESP matters

RESP helps Redis clients and servers communicate consistently.

It provides:

- Structured request representation.
- Structured responses.
- Error representation.
- Binary-safe bulk strings.
- Support for arrays and nested structures.
- A common communication mechanism across languages.

### Engineering connection

Suppose your Python application sends a command but receives an unexpected result.

Understanding RESP helps investigate:

- Incorrect argument encoding.
- Protocol parsing problems.
- Unexpected response types.
- Binary data handling.
- Client/server compatibility.

## 3.10 Practical protocol awareness

Use Redis CLI:

```bash
redis-cli PING
```

Try:

```redis
SET course Redis
GET course
EXISTS course
DEL course
```

Observe the output.

You are seeing a human-friendly rendering of Redis protocol responses.

### Challenge

Without using a Redis client library, explain how a client can communicate with Redis using a network socket and RESP.

Do not implement a complete Redis client yet. First understand the protocol.

---

# 📚 D04 — Redis Command Processing Pipeline

This is where Redis starts becoming interesting. 🧠

When a command reaches Redis, it must be interpreted and executed.

## 4.1 Command lifecycle

Consider:

```redis
SET student:101:name "Aman"
```

Simplified processing pipeline:

```text
      CLIENT SENDS COMMAND
                |
                v
       NETWORK INPUT ARRIVES
                |
                v
       PROTOCOL INPUT PARSING
                |
                v
       COMMAND IDENTIFICATION
                |
                v
       ARGUMENT VALIDATION
                |
                v
       COMMAND EXECUTION
                |
                v
       DATA / KEYSPACE UPDATE
                |
                v
       RESPONSE GENERATION
                |
                v
       CLIENT RECEIVES RESPONSE
```

This is a conceptual pipeline. Exact internal execution details can vary by Redis version and command path.

## 4.2 Step 1 — Request reception

Client sends encoded command data over its connection.

Redis receives bytes from the network.

## 4.3 Step 2 — Protocol parsing

Redis interprets the incoming data according to the protocol.

For example:

```redis
SET student:101:name Aman
```

The server needs to identify:

```text
Command: SET
Key: student:101:name
Value: Aman
```

## 4.4 Step 3 — Command identification

Redis identifies the command.

Examples:

| Command | Purpose |
|---|---|
| SET | Store string value |
| GET | Retrieve string value |
| DEL | Delete keys |
| EXISTS | Check key existence |
| EXPIRE | Set expiration |
| HGET | Retrieve hash field |

## 4.5 Step 4 — Validation

Redis checks whether the command is valid.

Examples of potential problems:

- Unknown command.
- Incorrect number of arguments.
- Invalid argument type.
- Wrong operation for the stored data type.
- Permission restrictions.

Example:

```redis
SET
```

This command lacks required arguments.

Redis returns an error.

## 4.6 Step 5 — Execution

Redis performs the operation.

Example:

```redis
SET student:101:name Aman
```

Redis stores the requested value under the supplied key.

## 4.7 Step 6 — Response

Redis returns a result.

Example:

```text
OK
```

The client receives and interprets that response.

## 4.8 Why Redis is often fast

Redis is designed around efficient in-memory data operations.

Important contributors include:

- Memory-resident data access.
- Efficient data structures.
- Optimised command implementations.
- Event-driven networking.
- Reduced disk-access dependency for ordinary in-memory operations.
- Low-overhead request processing.

However, do not conclude that every Redis command is automatically fast.

Command complexity, data size, network latency, persistence, CPU availability and contention all matter.

---

# 📚 D05 — Redis Execution Model and Event Loop

## 5.1 What is an event loop?

Imagine a receptionist handling several customers.

Instead of creating a separate receptionist for every customer, the receptionist keeps checking:

- Is someone sending a request?
- Is a response ready?
- Is a connection waiting?
- Is there another event to process?

This is the basic intuition behind an event loop.

An event loop processes events as they become ready.

## 5.2 Redis event-driven architecture

Redis uses event-driven networking.

A simplified representation:

```text
                REDIS SERVER
                     |
              EVENT LOOP MODEL
                     |
       ┌─────────────┼─────────────┐
       |             |             |
    Client A      Client B      Client C
       |             |             |
    Request       Request       Request
       |             |             |
       └─────────────┼─────────────┘
                     |
              Ready Events
                     |
              Process Events
```

The server monitors network events and processes ready connections.

## 5.3 Is Redis single-threaded?

This question is very common in interviews.

The correct answer requires nuance.

Redis has historically used a predominantly single-threaded command execution model.

But modern Redis is not accurately described as a program in which absolutely everything runs on one thread.

Redis can use multiple threads for selected work, such as:

- Network I/O in supported configurations.
- Background tasks.
- Persistence-related operations.
- Other internal activities depending on version and configuration.

The core command execution model remains designed to avoid many forms of concurrent data mutation.

## 5.4 Why single-threaded command execution can be useful

Imagine two employees editing the same document simultaneously.

Potential problem:

```text
Employee A reads balance = 100
Employee B reads balance = 100

Employee A adds 50 -> 150
Employee B adds 20 -> 120
```

If updates are not coordinated, one update may overwrite another.

This is a race condition.

A controlled command execution model helps simplify many concurrency concerns.

Redis commands are generally executed atomically with respect to other commands on the server.

Important:

Atomic command execution does not mean every multi-command application workflow is automatically atomic.

For multi-step workflows, you may need:

- Transactions.
- Lua scripts.
- Redis Functions.
- Appropriate atomic commands.

## 5.5 The long-command problem

Suppose a command takes a long time to execute.

Other clients may experience delay while the server processes it.

This is why command complexity matters.

Example:

```redis
KEYS *
```

This can scan the entire keyspace and become expensive on large datasets.

For production keyspace iteration, prefer:

```redis
SCAN 0
```

`SCAN` provides incremental iteration.

It is not a perfect snapshot of the keyspace, so applications must account for its iteration semantics.

### Golden rule

Never choose a command only because its name sounds convenient.

Understand its time complexity and operational behaviour.

---

# 📚 D06 — Redis Keyspace: How Redis Organises Data

Now we reach the heart of Redis data organisation.

## 6.1 What is a key?

A key is an identifier used to locate a value in Redis.

Example:

```redis
SET user:101:name "Aman"
```

Here:

```text
user:101:name
```

is the key.

```text
Aman
```

is the value.

Think of the key as a label on a storage box.

```text
┌────────────────────────────┐
│ KEY: user:101:name         │
├────────────────────────────┤
│ VALUE: Aman                │
└────────────────────────────┘
```

## 6.2 What is a keyspace?

A keyspace is the collection of keys stored within a Redis database.

Example:

```text
DATABASE
   |
   ├── user:101:name
   ├── user:101:email
   ├── user:102:name
   ├── product:500:name
   └── session:abc123
```

The keyspace is the logical namespace in which keys exist.

## 6.3 Key naming conventions

Redis does not require a particular naming convention.

However, readable keys are essential for maintainable applications.

Recommended examples:

```text
user:101:name
user:101:email
user:102:name

product:500:price
product:500:stock

session:abc123
session:def456

course:redis:progress
course:python:progress
```

The colon `:` is commonly used to separate logical key components.

Important:

Redis does not interpret the colon as a database hierarchy.

It is simply a character in the key name.

This:

```text
user:101:name
```

is still one key.

## 6.4 Key naming design

Compare:

Bad:

```text
x1
a2
temp
data
thing
```

Better:

```text
user:101:profile
user:101:session
order:9001:status
product:500:inventory
```

Good key names communicate intent.

## 6.5 Keyspace commands

### SET

```redis
SET user:101:name Aman
```

### GET

```redis
GET user:101:name
```

### EXISTS

```redis
EXISTS user:101:name
```

### TYPE

```redis
TYPE user:101:name
```

### DEL

```redis
DEL user:101:name
```

### DBSIZE

```redis
DBSIZE
```

Returns the number of keys in the currently selected database.

### SCAN

```redis
SCAN 0
```

Incrementally iterates through the keyspace.

### KEYS

```redis
KEYS *
```

Useful in small development datasets, but potentially dangerous in production because it performs a full keyspace scan as one command.

## 6.6 Key lookup mental model

Conceptually:

```text
GET user:101:name
        |
        v
   Locate Key
        |
        v
  Does it exist?
      /   \
    YES    NO
     |      |
     v      v
  Return   Return
  Value    Null
```

Actual Redis implementation uses internal data structures and lookup mechanisms. This diagram is a simplified mental model.

## 6.7 Keyspace is not a folder system

Important misconception:

```text
user:101:name
```

does not mean Redis created:

```text
user/
   101/
      name
```

No such folder hierarchy is automatically created.

Key naming conventions only provide logical organisation.

---

# 📚 D07 — Logical Databases in Redis

## 7.1 What is a logical database?

A logical database is a separate keyspace within the same Redis server.

Redis commonly provides multiple numbered logical databases.

For example:

```text
Redis Server
     |
     ├── DB 0
     |
     ├── DB 1
     |
     ├── DB 2
     |
     ├── DB 3
     |
     └── ...
```

The default selected database is commonly DB 0.

The configured number of databases depends on server configuration and deployment mode.

## 7.2 Selecting a database

```redis
SELECT 0
```

Selects database 0.

```redis
SELECT 1
```

Selects database 1.

Example:

```redis
SELECT 0
SET app:name "DHritii"
```

Now:

```redis
SELECT 1
GET app:name
```

The key will not normally be found in DB 1 because it was created in DB 0.

## 7.3 Why logical databases exist

They provide lightweight separation of keyspaces.

Example:

```text
DB 0 -> Application data
DB 1 -> Temporary development data
DB 2 -> Testing data
```

However, logical databases are not equivalent to fully isolated database instances.

They share the same Redis server process and many server-level resources and configurations.

## 7.4 Production limitations

Do not treat logical databases as strong multi-tenant isolation.

Potential concerns:

- Shared memory resources.
- Shared server availability.
- Shared configuration.
- Operational coupling.
- Limited compatibility with Redis Cluster database selection.

Redis Cluster supports database 0 rather than arbitrary logical database selection.

For strong production isolation, separate Redis instances or appropriately isolated deployments may be more suitable.

## 7.5 FLUSHDB versus FLUSHALL

This distinction is extremely important.

```redis
FLUSHDB
```

Deletes all keys in the currently selected database.

```redis
FLUSHALL
```

Deletes keys across all logical databases.

⚠️ These are destructive operations.

Never execute them against production without a verified recovery and change-control plan.

---

# 📚 D08 — Redis Memory Architecture

Welcome to the memory laboratory. 🧪

Redis is known for its in-memory data model.

But what exactly does in-memory mean?

## 8.1 What is RAM?

RAM stands for Random Access Memory.

It is temporary working memory used by running programs.

Examples of data stored in RAM:

- Variables.
- Application objects.
- Active data structures.
- Runtime metadata.
- Cached information.

RAM is generally much faster to access than traditional storage devices.

But RAM is also volatile.

If power is lost, ordinary RAM contents do not automatically survive.

This is one reason persistence mechanisms matter.

## 8.2 Redis and RAM

Redis primarily serves data from memory.

Simplified model:

```text
             REDIS SERVER
                  |
             MEMORY SPACE
                  |
       ┌──────────┼──────────┐
       |          |          |
      KEY        KEY        KEY
       |          |          |
     VALUE      VALUE      VALUE
```

When a client executes:

```redis
SET user:101:name Aman
```

Redis stores the key and value in its memory-managed data structures.

## 8.3 Why in-memory access is useful

Traditional disk-based database operations may involve storage I/O.

Redis is designed to keep active data accessible in memory.

Benefits:

- Low-latency operations.
- High-throughput workloads.
- Efficient caching.
- Fast counters.
- Fast session access.
- Real-time application support.

But this does not mean Redis has zero latency.

Network communication, CPU work, data structure complexity and system scheduling still matter.

## 8.4 Redis memory is more than values

Suppose you store:

```redis
SET user:101:name Aman
```

Memory consumption includes more than the four visible characters in `Aman`.

There can be overhead for:

- Key storage.
- Value representation.
- Internal object structures.
- Data structure metadata.
- Allocator bookkeeping.
- Expiration metadata, where applicable.
- Client buffers and other server-level allocations.

Therefore:

```text
Memory usage != Total length of visible values
```

## 8.5 Memory representation

Conceptual view:

```text
REDIS MEMORY
    |
    ├── Key: user:101:name
    |
    ├── Value: Aman
    |
    ├── Object metadata
    |
    ├── Data structure metadata
    |
    └── Allocator overhead
```

Redis uses optimised internal representations.

These representations can differ according to:

- Data type.
- Value size.
- Number of elements.
- Redis version.
- Configuration.
- Internal encoding choices.

Do not assume every Redis string or collection is stored as one simple C string.

## 8.6 Redis object model

Redis internally represents values using object and data structure mechanisms.

A conceptual Redis object can contain information about:

- Type.
- Encoding.
- Reference information.
- Pointer to the underlying representation.

The exact internal structure is implementation-specific and can evolve across versions.

This distinction matters because the logical Redis data type and its physical internal encoding are not necessarily identical.

Example:

A Redis List is a logical data type.

Its internal representation may use a compact or linked structure depending on implementation and version.

## 8.7 Logical type versus internal encoding

| Logical Type | Meaning |
|---|---|
| String | String-like value |
| List | Ordered collection |
| Set | Unique collection |
| Hash | Field-value collection |
| Sorted Set | Members with scores |

Internal encoding describes how Redis represents the logical value in memory.

Inspect encoding:

```redis
OBJECT ENCODING user:101:name
```

The returned encoding can vary with the value and Redis version.

Use it to learn, not to build application logic that depends on a specific encoding.

## 8.8 Memory hierarchy

A useful computer architecture reminder:

```text
          CPU Registers
                |
              Cache
                |
               RAM
                |
          SSD / HDD
                |
         Remote Storage
```

This is a simplified hierarchy.

Generally, higher levels provide faster access and lower capacity, while lower levels provide larger capacity but higher access latency.

Redis primarily operates in RAM, while persistence can use disk storage.

---

# 📚 D09 — Redis Memory Allocation and Consumption

## 9.1 What is memory allocation?

Memory allocation means reserving memory so a program can store data.

Imagine a warehouse.

You receive a new package.

You need to assign storage space to it.

Similarly, Redis needs memory to store:

- Keys.
- Values.
- Collections.
- Metadata.
- Client buffers.
- Internal structures.

## 9.2 Memory allocator

A memory allocator manages requests for memory.

Redis commonly uses an allocator such as jemalloc in standard builds, though allocator choice can vary.

Allocator responsibilities include:

- Allocating memory.
- Releasing memory.
- Reusing memory blocks.
- Managing memory fragments.
- Tracking allocation structures.

## 9.3 Memory fragmentation

Imagine a bookshelf.

You remove several books.

Some empty spaces remain, but they may not be arranged into one convenient large block.

This is a useful analogy for fragmentation.

Memory fragmentation occurs when free memory is divided into separated blocks, making efficient reuse more complicated.

## 9.4 Memory fragmentation ratio

Redis exposes a metric called:

```text
mem_fragmentation_ratio
```

It helps compare memory reported by the operating system with memory allocated by Redis.

Conceptually:

```text
Fragmentation Ratio =
    RSS / Allocated Memory
```

RSS means Resident Set Size.

It represents the physical memory currently resident for the process.

Important:

The ratio is not a perfect direct measurement of unusable fragmentation.

It can also be affected by:

- Allocator behaviour.
- Shared memory.
- Memory mapping.
- Operating-system accounting.
- Process memory overhead.

A ratio greater than 1 does not automatically indicate a serious problem.

## 9.5 Memory inspection commands

### INFO MEMORY

```redis
INFO MEMORY
```

Displays memory-related server statistics.

Important fields can include:

```text
used_memory
used_memory_human
used_memory_rss
used_memory_peak
mem_fragmentation_ratio
maxmemory
```

### MEMORY USAGE

```redis
SET student:101 Aman
MEMORY USAGE student:101
```

Returns an estimate of memory used by the specified key.

### MEMORY STATS

```redis
MEMORY STATS
```

Provides detailed memory statistics.

### MEMORY DOCTOR

```redis
MEMORY DOCTOR
```

Provides diagnostic suggestions based on memory statistics.

### OBJECT ENCODING

```redis
OBJECT ENCODING student:101
```

Displays the internal encoding used for the key's value.

## 9.6 Used memory versus RSS

This distinction matters in production.

| Metric | Meaning |
|---|---|
| used_memory | Memory allocated by Redis according to its accounting |
| used_memory_rss | Resident memory reported for the process |
| used_memory_peak | Highest recorded Redis memory usage |
| maxmemory | Configured memory limit, if any |

Example:

```text
used_memory      = 100 MB
used_memory_rss  = 130 MB
```

The difference can be influenced by allocator overhead, fragmentation and other resident memory.

Do not blindly subtract the numbers and assume the result is entirely wasted memory.

## 9.7 Memory overhead

Suppose your application stores 1 million tiny keys.

Even if each value is only a few bytes, the total memory usage may be much larger than the combined value lengths.

Why?

Each key-value entry has associated metadata and internal representation costs.

This is why data modelling affects memory efficiency.

---

# 📚 D10 — Redis Expiration and TTL

One of Redis's most useful capabilities is automatic key expiration.

## 10.1 What is TTL?

TTL means Time To Live.

It represents how long a key remains valid before expiration.

Example:

```redis
SET otp:123456 987654
EXPIRE otp:123456 60
```

The key is configured to expire after 60 seconds.

This is useful for:

- OTPs.
- Temporary sessions.
- Cache entries.
- Short-lived tokens.
- Temporary verification state.

## 10.2 TTL mental model

Imagine a milk packet.

It has an expiry date.

After that date, it should no longer be considered valid.

Redis keys can also have expiration deadlines.

```text
KEY: otp:123456

CREATED
   |
   v
TTL = 60 seconds
   |
   v
TIME PASSES
   |
   v
EXPIRATION DEADLINE
   |
   v
KEY BECOMES UNAVAILABLE
```

## 10.3 Setting expiration directly

Use:

```redis
SET session:abc123 active EX 300
```

This stores the value with a 300-second expiration.

You can also use:

```redis
SET session:abc123 active PX 30000
```

This sets expiration in milliseconds.

## 10.4 EXPIRE

```redis
SET cache:homepage "HTML"
EXPIRE cache:homepage 120
```

The key receives a 120-second TTL.

## 10.5 PEXPIRE

```redis
PEXPIRE cache:homepage 5000
```

Sets expiration in milliseconds.

## 10.6 TTL command

```redis
TTL cache:homepage
```

Possible results:

- Positive integer: remaining time in seconds.
- `-1`: key exists without an expiration.
- `-2`: key does not exist.

Example:

```redis
SET permanent:key value
TTL permanent:key
```

Expected:

```text
(integer) -1
```

Then:

```redis
EXPIRE permanent:key 60
TTL permanent:key
```

The result should be a positive number that decreases over time.

## 10.7 PTTL

```redis
PTTL permanent:key
```

Returns remaining TTL in milliseconds.

## 10.8 Persist

Sometimes you want to remove expiration.

```redis
PERSIST cache:homepage
```

This removes the expiration deadline while keeping the key.

## 10.9 Expiration behaviour

A key with an expiration deadline becomes logically expired once its deadline passes.

But how does Redis discover expired keys?

It uses more than one mechanism.

Two important mechanisms are:

1. Lazy expiration.
2. Active expiration.

---

# 📚 D11 — Lazy and Active Expiration

## 11.1 Lazy expiration

Lazy expiration means Redis checks whether a key is expired when the key is accessed.

Example:

```text
Client requests key
       |
       v
Redis checks expiration
       |
       v
Is the key expired?
       |
   ┌───┴───┐
   |       |
  NO      YES
   |       |
Return   Treat as
value    unavailable
```

This avoids continuously checking every expiring key.

## 11.2 Active expiration

Redis also performs background expiration work.

It periodically samples keys with expiration metadata and removes expired entries.

Why is this needed?

Imagine 10,000 expired keys that nobody accesses again.

Lazy expiration alone would not immediately discover all of them.

Active expiration helps reclaim memory from expired keys that are never accessed again.

## 11.3 Why both mechanisms?

| Mechanism | Purpose |
|---|---|
| Lazy expiration | Check keys when accessed |
| Active expiration | Periodically discover and remove expired keys |

Together they balance correctness and memory reclamation.

## 11.4 Important timing detail

Expiration does not guarantee that every expired key is physically deleted at the exact millisecond its TTL reaches zero.

There can be a delay before physical memory reclamation.

However, Redis treats expired keys as unavailable according to its expiration semantics.

## 11.5 Expiration and application design

Example: OTP verification.

```redis
SET otp:user:101 483921 EX 120
```

Your application verifies:

```redis
GET otp:user:101
```

After expiration, the key is no longer available.

Application logic should handle missing keys correctly.

Do not assume the OTP remains valid because a user still has the message on their phone.

## 11.6 Expiration versus deletion

These operations are related but different.

```redis
DEL session:abc123
```

Explicitly deletes the key.

```redis
EXPIRE session:abc123 60
```

Schedules expiration.

The first is an immediate deletion command.

The second establishes a time-based expiration deadline.

---

# 📚 D12 — Redis Memory Limits and Eviction

Now imagine Redis is running on a machine with limited RAM.

Your application keeps inserting data.

Eventually, available memory becomes limited.

What should happen?

This is where memory limits and eviction policies become important.

## 12.1 What is maxmemory?

Redis supports a configurable memory limit.

Example configuration:

```conf
maxmemory 256mb
```

This sets a configured memory limit.

You can inspect it:

```redis
CONFIG GET maxmemory
```

And inspect the policy:

```redis
CONFIG GET maxmemory-policy
```

Runtime configuration changes may be possible depending on permissions and deployment configuration.

## 12.2 What happens when memory reaches the limit?

Redis behaviour depends on the configured eviction policy.

Possible outcomes:

- Redis evicts eligible keys.
- Redis rejects commands that require additional memory.
- Existing keys remain available while new writes fail.

The exact outcome depends on the policy and command.

## 12.3 What is eviction?

Eviction means removing existing keys to make room for new data.

Imagine a small classroom cupboard.

There is no space for a new book.

You decide which old book can be removed.

Redis eviction policies automate similar decisions.

## 12.4 Important eviction policies

| Policy | Behaviour |
|---|---|
| noeviction | Do not evict keys; memory-consuming writes can fail |
| allkeys-lru | Evict keys using an LRU approximation |
| volatile-lru | Evict expiring keys using an LRU approximation |
| allkeys-lfu | Evict keys using an LFU approximation |
| volatile-lfu | Evict expiring keys using an LFU approximation |
| allkeys-random | Evict random keys |
| volatile-random | Evict random expiring keys |
| volatile-ttl | Prefer expiring keys with shorter remaining TTL |

The exact policy names and supported behaviours should be checked against the Redis version in use.

## 12.5 LRU

LRU stands for Least Recently Used.

The basic idea:

Remove a key that has not been used recently.

Example:

```text
Key A -> Used 2 seconds ago
Key B -> Used 5 minutes ago
Key C -> Used 1 hour ago
```

An LRU-style policy may prefer removing Key C.

Redis uses an approximation rather than maintaining a perfect global LRU ordering.

## 12.6 LFU

LFU stands for Least Frequently Used.

The basic idea:

Remove keys that are accessed less frequently.

Example:

```text
Key A -> Accessed 500 times
Key B -> Accessed 20 times
Key C -> Accessed 2 times
```

An LFU-style policy may prefer removing Key C.

Redis uses an approximate frequency-based mechanism.

## 12.7 LRU versus LFU

| Feature | LRU | LFU |
|---|---|---|
| Full form | Least Recently Used | Least Frequently Used |
| Main consideration | Recent access | Access frequency |
| Useful when | Recent activity predicts future use | Popularity predicts future use |
| Weakness | Previously popular data may remain less useful | Old popularity may distort current relevance |

## 12.8 noeviction

With:

```conf
maxmemory-policy noeviction
```

Redis does not automatically remove keys to make space.

Commands that require additional memory may return an out-of-memory error.

This can be useful when automatic deletion is unacceptable.

But the application must be prepared to handle write failures.

## 12.9 Eviction is not expiration

Very important:

```text
Expiration = Key becomes invalid after its deadline.

Eviction = Redis removes a key because memory pressure
           and the configured policy require it.
```

Do not confuse them.

## 12.10 Production example

Imagine a shopping application.

Redis stores:

```text
product:101:details
product:102:details
product:103:details
```

These are cache entries.

An LRU or LFU policy might be appropriate depending on traffic patterns.

But imagine Redis also stores:

```text
payment:order:9001:state
```

If this represents critical business state, casually allowing eviction could be dangerous.

Data placement and eviction policy must be designed together.

---

# 📚 D13 — Redis Configuration and Runtime Inspection

## 13.1 What is configuration?

Configuration controls how Redis operates.

Examples:

- Port.
- Bind address.
- Memory limit.
- Eviction policy.
- Persistence settings.
- Authentication.
- Protected mode.
- Logging.
- Client limits.

## 13.2 redis.conf

Redis commonly uses a configuration file.

Example:

```conf
port 6379
maxmemory 256mb
maxmemory-policy allkeys-lru
```

This is only an illustrative configuration fragment, not a complete production security configuration.

## 13.3 Inspect server information

```redis
INFO
```

Redis returns server information divided into sections.

Examples:

```redis
INFO server
INFO clients
INFO memory
INFO stats
INFO keyspace
INFO persistence
```

## 13.4 Server section

```redis
INFO server
```

Useful for learning:

- Redis version.
- Operating system.
- Process information.
- Server uptime.
- Executable and configuration details where available.

## 13.5 Clients section

```redis
INFO clients
```

Useful for understanding:

- Connected clients.
- Blocked clients.
- Client buffer-related information.

## 13.6 Memory section

```redis
INFO memory
```

Useful for:

- Allocated memory.
- RSS.
- Peak memory.
- Fragmentation.
- Memory policy context.

## 13.7 Stats section

```redis
INFO stats
```

Useful for:

- Command activity.
- Network activity.
- Keyspace-related statistics.
- Server operation metrics.

## 13.8 Keyspace section

```redis
INFO keyspace
```

Provides information about databases containing keys.

Example-style output:

```text
db0:keys=100,expires=20,avg_ttl=50000
```

Interpretation:

- `keys`: number of keys.
- `expires`: number of keys with expiration.
- `avg_ttl`: average remaining TTL, where reported.

Actual output depends on server state.

## 13.9 MONITOR

```redis
MONITOR
```

MONITOR streams commands processed by Redis.

This can be useful for debugging.

But be careful.

It can generate significant overhead and expose sensitive command data.

Do not leave it running casually on production systems.

## 13.10 CLIENT LIST

```redis
CLIENT LIST
```

Displays connected client information.

Useful for diagnosing:

- Unexpected connections.
- Connection counts.
- Client names.
- Idle connections.
- Connection-related behaviour.

---

# 📚 D14 — Redis Persistence: The Memory and Disk Relationship

Module 01 introduced Redis as an in-memory database.

But does that mean Redis cannot preserve data across restarts?

No.

Redis provides persistence mechanisms.

We will explore their deeper internals in future engineering work, but their architecture belongs in this module.

## 14.1 Why persistence matters

RAM is volatile.

If Redis stores all data only in RAM and the server crashes, the in-memory state can be lost.

Persistence provides ways to save data to durable storage.

## 14.2 RDB snapshots

RDB creates point-in-time snapshots of the dataset.

Think of it as taking a photograph of the database.

```text
LIVE REDIS DATA
       |
       v
 SNAPSHOT PROCESS
       |
       v
   RDB FILE
       |
       v
  DISK STORAGE
```

Benefits:

- Compact snapshot representation.
- Useful backup mechanism.
- Efficient recovery in many scenarios.

Trade-off:

Changes made after the last snapshot may not be present in the snapshot.

## 14.3 AOF

AOF stands for Append Only File.

It records write operations so Redis can reconstruct the dataset by replaying them.

Conceptually:

```text
SET user:1 Aman
INCR counter
DEL temporary:key
```

These write operations can be recorded in the append-only persistence mechanism.

On restart, Redis can replay the recorded operations.

## 14.4 RDB versus AOF

| Feature | RDB | AOF |
|---|---|---|
| Main idea | Dataset snapshots | Record write operations |
| Recovery | Load snapshot | Replay operation history |
| File characteristics | Snapshot-oriented | Operation-log-oriented |
| Potential data-loss window | Depends on snapshot frequency | Depends on fsync policy |
| Main use | Backup and recovery | More granular durability |

Redis also supports configurations that combine persistence approaches.

## 14.5 Persistence is not the same as replication

Persistence:

```text
Redis -> Durable storage
```

Replication:

```text
Primary Redis -> Replica Redis
```

These solve different problems.

Persistence helps recover data from durable files.

Replication helps maintain copies across Redis servers.

A replica is not automatically a substitute for a backup.

---

# 📚 D15 — Redis Security and Architecture Awareness

Architecture is not complete without security.

A fast database with weak security is still a bad production system.

## 15.1 Bind address

Redis can be configured to listen on specific network interfaces.

Do not expose a development Redis instance to an untrusted network without appropriate security controls.

## 15.2 Authentication

Redis supports authentication mechanisms including password-based authentication and ACLs.

Example:

```redis
AUTH username password
```

Use secure credential management.

Never commit production credentials to GitHub.

## 15.3 ACL

ACL stands for Access Control List.

Redis ACLs help control which users can execute which commands and access which key patterns.

This supports least-privilege access.

Example conceptual permissions:

```text
Application User A:
  Allowed: GET, SET
  Key pattern: app:cache:*

Application User B:
  Allowed: HGET, HSET
  Key pattern: app:profile:*
```

This is a conceptual example, not a ready-to-use ACL command.

## 15.4 TLS

TLS helps protect network communication.

Without appropriate transport security, sensitive data sent over an untrusted network may be exposed.

## 15.5 Protected mode

Protected mode provides safeguards against unsafe exposure in certain configurations.

It is not a replacement for:

- Authentication.
- Network restrictions.
- Firewall rules.
- TLS.
- ACLs.
- Secure deployment practices.

## 15.6 Production security checklist

- [ ] Do not expose Redis publicly without a deliberate security design.
- [ ] Use authentication and ACLs appropriately.
- [ ] Restrict network access.
- [ ] Use TLS where required.
- [ ] Protect credentials.
- [ ] Disable unnecessary commands or permissions where appropriate.
- [ ] Monitor client connections.
- [ ] Review logs.
- [ ] Maintain backups.
- [ ] Test recovery procedures.

---

# 📚 D16 — Redis Architecture in Real Applications

Now let's connect everything.

We will use a fictional application called CampusFlow.

CampusFlow is a student platform.

It supports:

- Student login.
- Course progress.
- Notifications.
- Temporary verification codes.
- Product-like resource catalogues.
- Learning dashboards.

## 16.1 CampusFlow architecture

```text
                  STUDENT
                     |
                     v
              WEB APPLICATION
                     |
                     v
               BACKEND API
                     |
            ┌────────┴────────┐
            |                 |
         DATABASE           REDIS
            |                 |
       Durable Data      Fast Operations
            |                 |
            └────────┬────────┘
                     |
              APPLICATION LOGIC
                     |
                     v
                  RESPONSE
```

Redis is not automatically a replacement for the primary database.

The application can use Redis for workloads where its data model and performance characteristics are appropriate.

## 16.2 Session storage

Example:

```redis
SET session:student:101 "authenticated" EX 1800
```

The session expires after 30 minutes.

Architecture:

```text
Student Login
      |
      v
Backend validates credentials
      |
      v
Generate session identifier
      |
      v
Store session in Redis
      |
      v
Session expires automatically
```

## 16.3 OTP storage

```redis
SET otp:student:101 483921 EX 120
```

The OTP is short-lived.

Production design should also consider:

- Rate limiting.
- Attempt limits.
- Secure OTP generation.
- Hashing or other appropriate protection.
- Replay prevention.
- Verification workflow.
- Abuse detection.

Redis expiration alone does not make an OTP system secure.

## 16.4 Cache storage

```redis
SET course:redis:metadata '{"title":"Redis"}' EX 600
```

This example stores JSON as a string.

The key expires after 10 minutes.

Architecture:

```text
Application requests course
          |
          v
       Redis GET
          |
      ┌───┴────┐
      |        |
    Found    Missing
      |        |
      v        v
   Return   Read primary DB
               |
               v
          Populate cache
               |
               v
          Return response
```

This is a cache-aside pattern.

## 16.5 Memory planning

Suppose CampusFlow stores:

- 10,000 active sessions.
- 20,000 cache entries.
- 5,000 temporary OTP records.

The application must estimate:

- Average key length.
- Average value size.
- Metadata overhead.
- Expiration metadata.
- Client buffers.
- Replication overhead, if applicable.
- Operational headroom.

Never size Redis memory using only the combined number of characters in the values.

---

# 📚 D17 — Performance and Operational Trade-offs

## 17.1 Fast does not mean unlimited

Redis can process many operations efficiently.

But performance depends on:

- CPU.
- RAM.
- Network.
- Command complexity.
- Dataset size.
- Client concurrency.
- Persistence configuration.
- Eviction policy.
- Server configuration.

## 17.2 Network latency

Imagine a Redis operation takes very little time inside the server.

But your application is on another continent.

Network travel can dominate total request time.

Therefore:

```text
Total Operation Time =
    Client Overhead
  + Network Time
  + Server Processing
  + Response Transfer
```

This is a simplified model, but useful for performance reasoning.

## 17.3 Pipelining

Pipelining allows a client to send multiple commands without waiting for each individual response before sending the next.

Without pipelining:

```text
SEND A -> WAIT
SEND B -> WAIT
SEND C -> WAIT
```

With pipelining:

```text
SEND A
SEND B
SEND C
WAIT FOR RESPONSES
```

Benefits:

- Reduced round-trip overhead.
- Better throughput for batches of independent commands.

Pipelining does not automatically make the commands one atomic transaction.

## 17.4 Batching versus pipelining

Batching is a general application technique.

Pipelining is a communication technique that reduces request-response waiting.

A pipeline can carry many commands in one sequence.

## 17.5 Monitoring latency

Useful command:

```redis
LATENCY DOCTOR
```

Redis provides latency monitoring capabilities.

Other useful inspection commands include:

```redis
INFO
SLOWLOG GET
```

Slowlog records commands that exceed configured execution-time thresholds.

Monitoring must be interpreted alongside application metrics.

---

# 🧪 PRACTICAL LABS — LEARN BY BUILDING

Theory bina practice ke aisi hai jaise gym membership leke sirf mirror dekhna. 😂

Let's work.

## Lab 01 — Redis server inspection

### Objective

Understand the running Redis server.

Commands:

```redis
PING
INFO SERVER
INFO CLIENTS
INFO MEMORY
INFO STATS
```

Tasks:

1. Find the Redis version.
2. Identify the server uptime.
3. Inspect connected clients.
4. Inspect memory usage.
5. Find the number of processed commands.

Deliverable:

```text
reports/lab-01-server-inspection.md
```

## Lab 02 — Client communication

### Objective

Understand the request-response cycle.

Commands:

```redis
PING
SET app:name CampusFlow
GET app:name
EXISTS app:name
TYPE app:name
DEL app:name
```

Tasks:

1. Record every command.
2. Record every response.
3. Explain which operation reads data.
4. Explain which operation changes data.
5. Identify which responses are integers and which are strings.

Deliverable:

```text
reports/lab-02-client-communication.md
```

## Lab 03 — RESP protocol study

### Objective

Understand how Redis commands are represented.

Study:

```text
*3
$3
SET
$4
name
$5
Aman
```

Tasks:

1. Identify the array length.
2. Identify the command.
3. Identify the key.
4. Identify the value.
5. Explain CRLF delimiters.
6. Compare the conceptual RESP representation with the command entered in redis-cli.

Deliverable:

```text
reports/lab-03-resp-protocol.md
```

## Lab 04 — Keyspace organisation

### Objective

Design a meaningful key namespace.

Commands:

```redis
SET user:101:name Aman
SET user:101:email aman@example.test
SET user:102:name Riya
SET product:500:name Redis
SET product:500:price 499
```

Now inspect:

```redis
DBSIZE
SCAN 0
TYPE user:101:name
EXISTS user:101:name
```

Tasks:

1. Create 20 logically named keys.
2. Group them into logical namespaces.
3. Explain why colon-separated naming is useful.
4. Identify duplicate naming patterns.
5. Document your naming convention.

Deliverable:

```text
reports/lab-04-keyspace-design.md
```

## Lab 05 — Logical database isolation

### Objective

Understand logical database selection.

```redis
SELECT 0
SET app:environment development

SELECT 1
GET app:environment

SELECT 0
GET app:environment
```

Tasks:

1. Store a key in DB 0.
2. Switch to DB 1.
3. Attempt to retrieve the key.
4. Switch back to DB 0.
5. Explain the result.

Deliverable:

```text
reports/lab-05-logical-databases.md
```

## Lab 06 — Memory investigation

### Objective

Inspect memory usage.

```redis
SET sample:key "Redis Memory Study"
MEMORY USAGE sample:key
OBJECT ENCODING sample:key
INFO MEMORY
MEMORY STATS
```

Tasks:

1. Record memory usage.
2. Compare small and larger values.
3. Inspect object encoding.
4. Identify allocated memory.
5. Compare Redis memory and RSS.
6. Explain why actual memory usage exceeds the visible value size.

Deliverable:

```text
reports/lab-06-memory-investigation.md
```

## Lab 07 — TTL laboratory

### Objective

Understand expiration.

```redis
SET otp:101 123456 EX 30
TTL otp:101
PTTL otp:101
```

Wait a few seconds and repeat.

Then:

```redis
PERSIST otp:101
TTL otp:101
```

Tasks:

1. Observe TTL decrease.
2. Test PTTL.
3. Remove expiration with PERSIST.
4. Test a missing key.
5. Explain `-1` and `-2`.

Deliverable:

```text
reports/lab-07-ttl.md
```

## Lab 08 — Expiration versus eviction

### Objective

Understand the difference.

Study:

```text
Expiration:
  Time-based invalidation.

Eviction:
  Memory-pressure-based removal.
```

Tasks:

1. Explain lazy expiration.
2. Explain active expiration.
3. Explain LRU.
4. Explain LFU.
5. Explain noeviction.
6. Design a policy for a cache-only application.

Deliverable:

```text
reports/lab-08-expiration-eviction.md
```

## Lab 09 — Configuration inspection

### Objective

Inspect runtime configuration.

```redis
CONFIG GET maxmemory
CONFIG GET maxmemory-policy
INFO MEMORY
INFO KEYSPACE
CLIENT LIST
```

Tasks:

1. Identify the memory limit.
2. Identify the eviction policy.
3. Inspect keyspace information.
4. Inspect connected clients.
5. Explain why configuration changes require care.

Deliverable:

```text
reports/lab-09-configuration.md
```

## Lab 10 — Persistence awareness

### Objective

Understand durability mechanisms.

Study:

- RDB snapshots.
- AOF.
- Persistence configuration.
- Recovery.
- Backup and restore.

Tasks:

1. Explain the RDB model.
2. Explain the AOF model.
3. Compare both.
4. Explain why replication is different.
5. Document a backup strategy for CampusFlow.

Deliverable:

```text
reports/lab-10-persistence.md
```

---

# 🏗️ IMPLEMENTATION ENGINEERING TRACK

## Mandatory practical implementation target

The module's implementation track must contain **at least 3,000 meaningful lines of practical code**.

This is a development target, not a claim that the code has already been written or tested.

No artificial padding, duplicate boilerplate or meaningless generated lines.

The code should implement useful functionality, tests, tools and realistic engineering workflows.

### Suggested implementation architecture

```text
redis-architecture-lab/
│
├── README.md
│
├── infrastructure/
│   ├── redis.conf
│   ├── docker-compose.yml
│   └── healthcheck/
│
├── python/
│   ├── client/
│   ├── connection/
│   ├── protocol/
│   ├── keyspace/
│   ├── memory/
│   ├── expiration/
│   ├── configuration/
│   └── monitoring/
│
├── node/
│   ├── client/
│   ├── connection/
│   ├── keyspace/
│   └── monitoring/
│
├── tools/
│   ├── redis-inspector/
│   ├── memory-profiler/
│   ├── ttl-monitor/
│   └── keyspace-analyser/
│
├── experiments/
│   ├── resp/
│   ├── event-loop/
│   ├── memory/
│   ├── expiration/
│   └── eviction/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── performance/
│
├── reports/
│
└── docs/
```

## Meaningful LOC allocation

| Engineering Domain | Planned LOC |
|---|---:|
| Redis server and connection engineering | 550 |
| RESP protocol and client communication | 550 |
| Keyspace and logical database engineering | 500 |
| Memory and expiration investigation tools | 650 |
| Configuration, monitoring and diagnostics | 450 |
| Testing, integration and engineering utilities | 400 |
| **Total** | **3,100 LOC** |

These are planned targets. Count meaningful source code only after implementation.

## Engineering Project 01 — Redis Inspector

Build a tool that inspects:

- Server information.
- Redis version.
- Memory consumption.
- Connected clients.
- Database key counts.
- Runtime configuration.

Features:

- Structured output.
- Error handling.
- Connection validation.
- Configurable host and port.
- Report generation.

## Engineering Project 02 — Keyspace Analyser

Build a tool that:

- Iterates through keys using SCAN.
- Groups keys by naming convention.
- Counts key namespaces.
- Identifies keys with expiration.
- Reports key types.
- Produces a keyspace summary.

Do not use KEYS * as the default production scanning strategy.

## Engineering Project 03 — TTL Monitor

Build a monitoring tool that:

- Checks selected keys.
- Reads TTL values.
- Detects missing keys.
- Tracks expiration behaviour.
- Reports keys approaching expiration.
- Handles connection failures.

## Engineering Project 04 — Memory Profiler

Build a tool that:

- Collects INFO MEMORY.
- Inspects selected key memory usage.
- Tracks memory changes.
- Reports fragmentation metrics.
- Compares memory usage over time.
- Produces diagnostic summaries.

## Engineering Project 05 — RESP Learning Client

Build an educational RESP client.

It should demonstrate:

- TCP socket connection.
- RESP command encoding.
- RESP response parsing.
- Simple strings.
- Errors.
- Integers.
- Bulk strings.
- Arrays.
- Null responses.

Scope it as a learning client, not a production replacement for mature Redis client libraries.

---

# 🧠 INDUSTRY ENGINEERING CASE STUDIES

## Case Study 01 — Redis memory suddenly increases

### Situation

An application previously used 200 MB of Redis memory.

Now it uses 2 GB.

### Possible causes

- More cache entries.
- Missing expiration policies.
- Larger values.
- More metadata.
- Increased session volume.
- Memory fragmentation.
- Unexpected application behaviour.

### Investigation

```redis
INFO MEMORY
INFO KEYSPACE
MEMORY STATS
```

Use controlled keyspace inspection and application metrics.

### Engineering approach

1. Confirm actual memory growth.
2. Identify which workload changed.
3. Inspect key count.
4. Inspect key sizes.
5. Inspect TTL coverage.
6. Review application write patterns.
7. Evaluate maxmemory and eviction policy.
8. Establish capacity headroom.

Do not randomly restart Redis as the first diagnostic step.

## Case Study 02 — Users randomly lose sessions

### Situation

Students report that they are being logged out unexpectedly.

Possible causes:

- Session TTL too short.
- Expiration logic bug.
- Eviction policy removing session keys.
- Application generating inconsistent session IDs.
- Redis memory pressure.
- Deployment or failover behaviour.

### Investigation

Inspect:

```redis
TTL session:student:101
INFO MEMORY
INFO STATS
```

Then correlate Redis observations with application logs.

### Engineering lesson

A missing key does not automatically mean its TTL expired.

It might have been deleted, evicted or lost during a recovery event.

## Case Study 03 — Redis commands become slow

### Situation

An application experiences higher response times.

Possible causes:

- Expensive commands.
- Large payloads.
- Network congestion.
- CPU saturation.
- Excessive client connections.
- Persistence-related resource pressure.
- Server contention.

### Investigation

```redis
SLOWLOG GET
INFO STATS
CLIENT LIST
LATENCY DOCTOR
```

### Engineering lesson

Performance investigation should identify the bottleneck rather than assume Redis itself is the problem.

## Case Study 04 — Unexpected write failures

### Situation

The application can read existing keys but some writes fail.

Possible causes:

- Memory limit reached.
- noeviction policy.
- Permission restrictions.
- Invalid command.
- Resource constraints.

### Investigation

```redis
INFO MEMORY
CONFIG GET maxmemory
CONFIG GET maxmemory-policy
```

### Engineering lesson

Application code must handle Redis errors gracefully.

A successful connection does not guarantee every write will succeed.

---

# 🎓 AKTU + GATE + CORE CSE CONNECTIONS

This module also strengthens your general Computer Science foundation.

## 1. Computer Networks

Concepts:

- Client-server architecture.
- TCP connections.
- Ports.
- Request-response communication.
- Application-layer protocols.
- Serialization.
- Network latency.

Important question:

**How does a Redis client communicate with a Redis server?**

Answer:

The client establishes a network connection, sends commands encoded using RESP, and receives structured responses from the server.

## 2. Operating Systems

Concepts:

- Processes.
- Threads.
- Event-driven I/O.
- Memory allocation.
- Virtual memory.
- Resident Set Size.
- Resource management.

Important question:

**What is memory fragmentation?**

Answer:

Memory fragmentation occurs when available memory is divided into separated blocks, potentially making efficient allocation and reuse more difficult.

## 3. Data Structures

Concepts:

- Hash tables.
- Linked structures.
- Dynamic arrays.
- Internal encodings.
- Lookup complexity.
- Memory overhead.

Important question:

**Why can two values with similar visible sizes consume different amounts of memory?**

Answer:

Their internal representations, metadata, allocation behaviour and data structure overhead can differ.

## 4. Database Systems

Concepts:

- Keyspace.
- Logical databases.
- Persistence.
- Expiration.
- Eviction.
- Durability.
- Replication.

Important question:

**What is the difference between persistence and replication?**

Answer:

Persistence stores data in durable storage for recovery, while replication maintains copies of data across Redis servers.

---

# 🎤 INTERVIEW PREPARATION

## Beginner questions

1. What is Redis?
2. What is a Redis server?
3. What is a Redis client?
4. What is client-server architecture?
5. What is RESP?
6. What is a keyspace?
7. What is a logical database?
8. What is TTL?
9. What is memory allocation?
10. What is an eviction policy?

## Intermediate questions

11. Explain Redis request processing.
12. How does RESP represent commands?
13. Why does Redis use an event-driven architecture?
14. Is Redis completely single-threaded?
15. Explain lazy expiration.
16. Explain active expiration.
17. What is memory fragmentation?
18. Explain used_memory versus used_memory_rss.
19. Compare LRU and LFU.
20. Explain maxmemory.

## Advanced questions

21. Why can Redis have memory usage greater than the visible dataset size?
22. What is the difference between expiration and eviction?
23. Why can a Redis key disappear before an application expects it?
24. Why is KEYS * potentially dangerous in production?
25. Why are logical databases not strong tenant-isolation boundaries?
26. How does pipelining reduce communication overhead?
27. Why does pipelining not automatically provide transaction semantics?
28. How do RDB and AOF differ?
29. How would you diagnose Redis memory growth?
30. How would you investigate unexpectedly slow Redis operations?

---

# 🧩 MODULE CHALLENGE ZONE

These challenges are designed to test whether you understand the mechanisms rather than merely memorising command names.

## Challenge 01 — Architecture reconstruction

Draw the complete lifecycle of:

```redis
SET student:101:name Aman
```

Include:

- Client.
- Network.
- RESP.
- Server.
- Parsing.
- Execution.
- Keyspace.
- Response.

## Challenge 02 — Keyspace design

Design a Redis key naming strategy for:

- 10,000 students.
- 500 courses.
- Student progress.
- Temporary sessions.
- OTP records.
- Learning notifications.

Explain how your naming strategy avoids collisions.

## Challenge 03 — Memory investigation

You observe:

```text
used_memory      = 500 MB
used_memory_rss  = 650 MB
```

Explain:

1. What these metrics mean.
2. Why they differ.
3. Whether the difference automatically proves a memory leak.
4. What else you would inspect.

## Challenge 04 — Expiration experiment

Create three keys:

```redis
SET key:permanent A
SET key:temporary B EX 60
SET key:short C EX 5
```

Investigate their TTL behaviour.

Explain why the three keys eventually behave differently.

## Challenge 05 — Eviction design

You are building a cache-only Redis deployment.

Choose an eviction policy.

Explain:

- Your selected policy.
- Why it fits the workload.
- What happens when memory fills.
- What happens to frequently accessed keys.
- How you would monitor eviction.

## Challenge 06 — Production debugging

A production application reports:

```text
Redis connection successful.
GET operations successful.
Some SET operations failing.
```

Develop a debugging procedure.

Do not jump to conclusions.

Investigate memory, configuration, permissions, errors and application behaviour.

---

# 📝 KNOWLEDGE CHECK

## Multiple Choice Questions

**Q1. What is RESP?**

A. Redis Execution Storage Process  
B. Redis Serialization Protocol  
C. Remote Server Execution Protocol  
D. Redis Security Encryption Process

**Q2. What is the default Redis TCP port commonly used?**

A. 3000  
B. 5432  
C. 6379  
D. 8080

**Q3. Which command displays Redis memory information?**

A. INFO MEMORY  
B. SHOW RAM  
C. MEMORY LIST ALL  
D. RAM STATUS

**Q4. What does TTL return when a key exists without expiration?**

A. -2  
B. -1  
C. 0  
D. NULL

**Q5. Which command selects logical database 1?**

A. USE 1  
B. DATABASE 1  
C. SELECT 1  
D. SWITCH 1

**Q6. What does LRU mean?**

A. Last Redis Update  
B. Least Recently Used  
C. Local Resource Usage  
D. Least Redis Utility

**Q7. Which mechanism periodically discovers expired keys?**

A. Active expiration  
B. Manual expiration  
C. Network expiration  
D. Persistent expiration

**Q8. Which command can display a key's internal encoding?**

A. TYPE  
B. ENCODING  
C. OBJECT ENCODING  
D. INFO OBJECT

**Q9. What does RDB primarily provide?**

A. Network encryption  
B. Point-in-time snapshots  
C. Client authentication  
D. Command pipelining

**Q10. Which command incrementally iterates through keys?**

A. KEYS  
B. SCAN  
C. GETALL  
D. LISTKEYS

### Answer Key

```text
Q1  -> B
Q2  -> C
Q3  -> A
Q4  -> B
Q5  -> C
Q6  -> B
Q7  -> A
Q8  -> C
Q9  -> B
Q10 -> B
```

---

# 📖 MODULE GLOSSARY

| Term | Meaning |
|---|---|
| Server | Program that provides services |
| Client | Program requesting services |
| TCP | Transmission Control Protocol |
| RESP | Redis Serialization Protocol |
| Event Loop | Mechanism for processing events |
| Keyspace | Collection of keys in a database |
| Logical Database | Separate keyspace in one Redis server |
| RAM | Random Access Memory |
| Allocator | Component managing memory allocation |
| RSS | Resident Set Size |
| Fragmentation | Inefficiently divided memory |
| TTL | Time To Live |
| Expiration | Time-based key invalidation |
| Eviction | Removing keys under memory pressure |
| LRU | Least Recently Used |
| LFU | Least Frequently Used |
| RDB | Redis snapshot persistence |
| AOF | Append Only File |
| Pipeline | Sending multiple commands without waiting after each one |
| Persistence | Saving data for recovery |
| Replication | Maintaining copies across servers |

---

# 🏁 MODULE COMPLETION CRITERIA

You should not mark this module complete just because you have read the README.

A module is complete when you can explain, demonstrate and troubleshoot its core concepts.

## Conceptual mastery

- [ ] Explain Redis server architecture.
- [ ] Explain client-server communication.
- [ ] Understand TCP connection basics.
- [ ] Understand RESP2 and RESP3 at a conceptual level.
- [ ] Explain the command-processing lifecycle.
- [ ] Understand the event-driven execution model.
- [ ] Explain Redis's predominantly single-threaded command execution.
- [ ] Understand keyspace organisation.
- [ ] Understand logical databases.
- [ ] Explain Redis memory organisation.
- [ ] Understand internal encoding.
- [ ] Explain memory allocation and fragmentation.
- [ ] Understand TTL and expiration.
- [ ] Explain lazy and active expiration.
- [ ] Compare eviction policies.
- [ ] Understand runtime configuration.
- [ ] Explain RDB and AOF.
- [ ] Understand the difference between persistence and replication.

## Practical mastery

- [ ] Complete server inspection lab.
- [ ] Complete client communication lab.
- [ ] Complete RESP study lab.
- [ ] Complete keyspace lab.
- [ ] Complete logical database lab.
- [ ] Complete memory investigation lab.
- [ ] Complete TTL lab.
- [ ] Complete eviction study.
- [ ] Complete configuration lab.
- [ ] Complete persistence study.
- [ ] Build Redis Inspector.
- [ ] Build Keyspace Analyser.
- [ ] Build TTL Monitor.
- [ ] Build Memory Profiler.
- [ ] Build educational RESP Client.
- [ ] Write tests.
- [ ] Document findings.

## Engineering mastery

- [ ] Explain the architecture without notes.
- [ ] Diagnose memory growth.
- [ ] Explain unexpected key disappearance.
- [ ] Investigate write failures.
- [ ] Identify expensive commands.
- [ ] Explain network latency.
- [ ] Design key naming conventions.
- [ ] Choose a suitable eviction policy.
- [ ] Explain operational trade-offs.
- [ ] Complete at least 3,000 meaningful implementation LOC across the practical engineering track.

---

# 🔗 OFFICIAL LEARNING RESOURCES

Use official documentation as the technical reference.

1. Redis Documentation  
   https://redis.io/docs/latest/

2. Redis Clients  
   https://redis.io/docs/latest/develop/clients/

3. Redis Protocol Specification  
   https://redis.io/docs/latest/develop/reference/protocol-spec/

4. Redis Commands  
   https://redis.io/docs/latest/commands/

5. Redis Keyspace  
   https://redis.io/docs/latest/develop/use/keyspace/

6. Redis Memory Optimization  
   https://redis.io/docs/latest/operate/oss_and_stack/management/optimization/memory-optimization/

7. Redis Configuration  
   https://redis.io/docs/latest/operate/oss_and_stack/management/config/

8. Redis Persistence  
   https://redis.io/docs/latest/operate/oss_and_stack/management/persistence/

9. Redis Security  
   https://redis.io/docs/latest/operate/oss_and_stack/management/security/

---

# 🚀 WHAT COMES NEXT?

## Redis Level 01 — Module 03

# Redis Data Structures and Core Mechanisms

Ab tak humne Redis ke server aur memory architecture ko samjha.

Next module mein hum Redis ke actual data structures ko deeply explore karenge.

### Upcoming topics

```text
              REDIS DATA STRUCTURES
                       |
       ┌───────────────┼────────────────┐
       |               |                |
     STRINGS         HASHES           LISTS
       |               |                |
       └───────────────┼────────────────┘
                       |
       ┌───────────────┼────────────────┐
       |               |                |
      SETS        SORTED SETS         STREAMS
       |               |                |
       └───────────────┼────────────────┘
                       |
          SPECIALISED DATA STRUCTURES
                       |
       ┌───────────────┼────────────────┐
       |               |                |
    BITMAPS        BITFIELDS       HYPERLOGLOG
       |               |                |
       └───────────────┼────────────────┘
                       |
               GEOSPATIAL DATA
                       |
               PROBABILISTIC
                STRUCTURES
```

We will study:

- How every data structure works.
- Which problem it solves.
- Its commands and operations.
- Time complexity.
- Memory implications.
- Internal representations.
- Real application use cases.
- Data modelling decisions.
- Common mistakes.
- Production-level challenges.

---

# ❤️ FINAL NOTE

Bhai, ek baat yaad rakhna.

Redis seekhne ka goal sirf ye nahi hai ki tumhe:

```redis
SET
GET
DEL
EXPIRE
```

yaad ho jaayein.

Real engineering knowledge tab aati hai jab tum explain kar sako:

**"Maine ye data structure kyun choose kiya, Redis is data ko internally kaise handle karta hai, memory par kya impact padega, aur production mein kuch galat hua toh main debug kaise karunga?"**

Yehi difference hai command memorisation aur database engineering ke beech. 🧠

Keep experimenting. Keep breaking things in your local lab. Keep reading the actual output.

Aur production Redis ko bina samjhe `FLUSHALL` mat kar dena. 😂💀

**Module 02 — Conceptual learning material complete.**

**Implementation status — Separate engineering track; completion must be verified through actual code, tests and documented results.**
