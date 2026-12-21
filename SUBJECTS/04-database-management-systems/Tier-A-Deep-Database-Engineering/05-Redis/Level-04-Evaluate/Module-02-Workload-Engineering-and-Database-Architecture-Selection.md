# 🧠 REDIS LEVEL 04 — MODULE 02
# WORKLOAD ENGINEERING & DATABASE ARCHITECTURE SELECTION

### Workload Analysis · Capacity Planning · Hot Keys · Cache Engineering · Sharding · Architecture Design

> 🎯 **Module Mission:** Learn how to analyse application workloads, understand data-access behaviour, estimate infrastructure requirements, engineer caching strategies, identify bottlenecks and design database architectures based on measurable requirements.

---

# 🌍 00. WELCOME TO WORKLOAD ENGINEERING

Imagine karo tum ek software engineer ho.

Tumhari company ek e-commerce application launch kar rahi hai.

Initially application par 100 users hain.

Everything works perfectly. 😊

Then:

- 10,000 users arrive.
- Product searches increase.
- Users repeatedly open the same products.
- Shopping carts generate frequent updates.
- Flash sales create sudden traffic spikes.
- Thousands of users request the same popular product.
- Database connections become exhausted.

Suddenly application slow ho jaati hai. 😭

Developer bolta hai:

> "Let's add more Redis servers!"

Lekin kya problem actually Redis ki hai?

Maybe not.

Possible problems:

- Poor database queries.
- Inefficient caching.
- Hot keys.
- Incorrect TTL policies.
- Connection exhaustion.
- Network bottlenecks.
- Memory pressure.
- Uneven workload distribution.
- Excessive database writes.
- Poor application architecture.

**The first rule of workload engineering: Never optimise a system before understanding its workload.**

---

# 🗺️ 01. MODULE LEARNING MAP

```text
             MODULE 02
       WORKLOAD ENGINEERING
                 |
     +-----------+-----------+
     |           |           |
     v           v           v
  WORKLOAD    CAPACITY     CACHE
  ANALYSIS    PLANNING    ENGINEERING
     |           |           |
     +-----------+-----------+
                 |
                 v
          DISTRIBUTION
                 |
       +---------+---------+
       |         |         |
       v         v         v
    HOT KEYS   SHARDING  SCALING
       |         |         |
       +---------+---------+
                 |
                 v
        ARCHITECTURE DESIGN
                 |
                 v
          E-COMMERCE LAB
```

## Module Topics

| No. | Topic | Main Objective |
|---|---|---|
| 01 | Understanding Application Workloads | Learn how applications use databases |
| 02 | Workload Measurement and Profiling | Measure actual access behaviour |
| 03 | Memory and Capacity Planning | Estimate infrastructure requirements |
| 04 | Hot Keys and Access Distribution | Identify concentrated traffic |
| 05 | TTL and Data Lifecycle Engineering | Manage data expiration and retention |
| 06 | Cache Architecture and Strategy Selection | Design efficient caching systems |
| 07 | Cache Failure Patterns | Handle stampede, penetration and avalanche |
| 08 | Sharding and Architecture Selection | Distribute workloads intelligently |
| 09 | Architecture Decision Framework | Select and justify database architectures |
| 10 | E-Commerce Architecture Case Study | Combine everything into a working system |

---

# 🧒 02. THE FOUNDATION — WHAT IS A WORKLOAD?

## 2.1 Understand the Concept First

Imagine a school library.

There are 1,000 books.

During examination season:

- Students frequently search for mathematics books.
- Some books are borrowed repeatedly.
- New books are added occasionally.
- Some books are rarely requested.

The library has a particular pattern of activity.

That activity pattern is its workload.

A database workload is the collection of operations and resource demands placed on a database by an application.

### Database Workload Includes

- Reads.
- Writes.
- Updates.
- Deletes.
- Queries.
- Transactions.
- Concurrent requests.
- Data size.
- Request frequency.
- Access distribution.
- Payload sizes.
- Data retention.
- Traffic variations.

### Visualise a Workload

```text
                  APPLICATION
                       |
                       v
                 DATABASE REQUESTS
                       |
          +------------+------------+
          |            |            |
          v            v            v
        READ         WRITE        UPDATE
          |            |            |
          v            v            v
       Retrieve      Insert       Modify
       existing      records      records
       records
          |
          v
        DELETE
          |
          v
       Remove data
```

A real workload may contain all these operations in different proportions.

---

## 2.2 What Is a Read Operation?

A read operation retrieves existing data.

Example:

```bash
GET product:101
```

Application asks Redis:

"Give me product 101."

Redis returns the stored value.

Other examples:

- Fetch user profile.
- Read shopping cart.
- Retrieve product details.
- Load dashboard information.

## 2.3 What Is a Write Operation?

A write operation creates or changes data.

Example:

```bash
SET product:101 "Laptop"
```

Other examples:

- Create a session.
- Update a counter.
- Store a shopping cart.
- Update product availability.

## 2.4 Understanding Read/Write Ratio

Suppose an application executes:

```text
READ REQUESTS  = 8,000
WRITE REQUESTS = 2,000
```

Total operations:

```text
8,000 + 2,000 = 10,000
```

Read percentage:

```text
8,000 / 10,000 × 100 = 80%
```

Write percentage:

```text
2,000 / 10,000 × 100 = 20%
```

Therefore:

```text
READ : WRITE = 80 : 20
```

This is an 80/20 read-heavy workload.

### Important Formulas

```text
Total Operations = Reads + Writes
```

```text
Read Ratio = Reads / Total Operations
```

```text
Write Ratio = Writes / Total Operations
```

```text
Read Percentage = Read Ratio × 100
```

```text
Write Percentage = Write Ratio × 100
```

## 2.5 Four Major Workload Types

### A. Read-Heavy Workload

```text
READ  ██████████████████ 90%
WRITE ██                 10%
```

Examples:

- Product browsing.
- News websites.
- Public dashboards.
- Frequently accessed profiles.

Potential engineering approaches:

- Caching.
- Read replicas.
- Query optimisation.
- Local caching.
- Data precomputation.

### B. Write-Heavy Workload

```text
READ  ████               20%
WRITE ████████████████   80%
```

Examples:

- IoT telemetry ingestion.
- Event collection.
- Logging.
- High-volume counters.

Potential approaches:

- Efficient write paths.
- Batching.
- Appropriate partitioning.
- Backpressure.
- Write amplification analysis.

### C. Balanced Workload

```text
READ  ██████████ 50%
WRITE ██████████ 50%
```

Examples:

- Social applications.
- Learning platforms.
- Business management systems.

### D. Burst Workload

Traffic is normally low but suddenly increases.

```text
REQUESTS
   |
   |                         ███
   |                         ███
   |                         ███
   |                         ███
   |       █                 ███
   |_______█_________________███______ TIME
          Normal            Flash Sale
```

Examples:

- Flash sales.
- Examination result announcements.
- Product launches.
- Ticket bookings.

### Practical Exercise 01

Create four workloads:

1. Read-heavy.
2. Write-heavy.
3. Balanced.
4. Burst.

Record their request distributions.

---

# 📊 03. WORKLOAD MEASUREMENT AND PROFILING

Understanding workload categories is only the beginning.

Now we need to measure what actually happens.

## 3.1 Why Measurement Matters

Suppose a developer says:

"Our application receives around 10,000 requests."

Ask:

- Per second?
- Per minute?
- Per hour?
- How many are reads?
- How many are writes?
- How many users are concurrent?
- What is the average payload size?
- What is the peak request rate?

Without these details, capacity planning becomes guesswork.

## 3.2 Requests Per Second — RPS

RPS means Requests Per Second.

Formula:

```text
RPS = Total Requests / Total Time in Seconds
```

Example:

```text
Total requests = 50,000
Time = 10 seconds

RPS = 50,000 / 10

RPS = 5,000
```

The system processed 5,000 requests per second on average during that measurement window.

### Important Distinction

RPS is an application-level request metric.

One application request may generate multiple database operations.

Therefore:

```text
Application RPS ≠ Database Operations Per Second
```

For example:

One API request might perform:

- One Redis GET.
- One PostgreSQL SELECT.
- One Redis SET.

That is one application request but three database operations.

---

## 3.3 Operations Per Second — OPS

OPS measures the number of database operations completed per second.

Formula:

```text
OPS = Total Database Operations / Time
```

Suppose:

```text
Database operations = 120,000
Duration = 30 seconds

OPS = 120,000 / 30

OPS = 4,000
```

## 3.4 Concurrent Connections

A concurrent connection is an active connection between an application client and a database server.

Imagine:

- 100 users are browsing.
- 50 users are purchasing.
- 20 background workers are running.

The number of users does not automatically equal the number of database connections.

Applications may reuse connections through connection pools.

Important concepts:

- Connection pool.
- Maximum connections.
- Idle connections.
- Active connections.
- Connection timeout.
- Connection exhaustion.
- Pool waiting time.

### Visualisation

```text
           APPLICATION
                |
       +--------+--------+
       |        |        |
       v        v        v
     WORKER   WORKER   WORKER
       |        |        |
       +--------+--------+
                |
                v
          CONNECTION POOL
                |
        +-------+-------+
        |       |       |
        v       v       v
      CONN 1  CONN 2  CONN 3
        |       |       |
        +-------+-------+
                |
                v
             DATABASE
```

A pool helps manage connection reuse.

But a pool that is too large can overload the database.

---

## 3.5 Average Request Size

Payload size affects:

- Network bandwidth.
- Serialization time.
- Memory consumption.
- Database storage.
- Cache memory.
- Latency.

Suppose:

```text
Average payload = 2 KB
Requests/second = 5,000
```

Approximate data transferred per second:

```text
5,000 × 2 KB = 10,000 KB/s
```

Approximately 10 MB/s, ignoring protocol overhead, response-size differences and other traffic.

Always distinguish request payload from response payload.

---

## 3.6 Cache Hit Ratio

This is one of the most important caching metrics.

A cache hit occurs when the requested data is found in the cache.

A cache miss occurs when the requested data is not found.

### Example

```text
Total cache requests = 10,000
Cache hits = 9,000
Cache misses = 1,000
```

Formula:

```text
Cache Hit Ratio =
    Cache Hits / Total Cache Requests × 100
```

Result:

```text
9,000 / 10,000 × 100 = 90%
```

Cache miss ratio:

```text
Miss Ratio = 100% - Hit Ratio
```

Therefore:

```text
Miss Ratio = 10%
```

### Visualisation

```text
          10,000 REQUESTS
                 |
        +--------+--------+
        |                 |
        v                 v
     9,000             1,000
      HITS              MISSES
       |                  |
       v                  v
     REDIS             DATABASE
```

### Is a 90% Hit Ratio Always Good?

No.

Imagine:

- Cache hit ratio = 99%.
- One extremely popular key is overloaded.
- p99 latency is very high.
- Redis CPU is saturated.

The hit ratio looks excellent, but the system still has a problem.

Always evaluate multiple metrics together.

---

## 3.7 Key Access Distribution

Not every key receives equal traffic.

Imagine an online store with 100,000 products.

Most users may repeatedly access a small group of popular products.

We need to understand:

- Uniform access.
- Random access.
- Skewed access.
- Hot-key access.
- Sequential access.
- Zipf-like distributions.

### Uniform Distribution

Every key has approximately equal probability of being accessed.

```text
KEY 101  █████
KEY 102  █████
KEY 103  █████
KEY 104  █████
KEY 105  █████
```

### Skewed Distribution

Some keys receive much more traffic.

```text
KEY 101  ███████████████████
KEY 102  █████
KEY 103  ██
KEY 104  █
KEY 105  █
```

This difference becomes extremely important when designing distributed systems.

---

## 3.8 Workload Profiling Project

Build a Python tool that analyses database request logs.

### Suggested Input

```json
{
  "timestamp": "2026-12-21T10:00:00Z",
  "operation": "GET",
  "key": "product:101",
  "latency_ms": 2.4,
  "payload_bytes": 1024,
  "status": "success"
}
```

### Required Output

```text
WORKLOAD PROFILE
----------------

Total operations: 100000

Reads: 85000
Writes: 15000

Read ratio: 85%
Write ratio: 15%

Average latency: Calculated
p50 latency: Calculated
p95 latency: Calculated
p99 latency: Calculated

Unique keys: Calculated
Top accessed keys: Calculated

Successful operations: Calculated
Failed operations: Calculated
```

### Implementation Requirements

- Parse JSON logs.
- Validate records.
- Count operations.
- Calculate ratios.
- Calculate latency statistics.
- Identify frequent keys.
- Detect failed operations.
- Generate CSV reports.
- Generate JSON reports.
- Add automated tests.

---

# 🧮 04. MEMORY AND CAPACITY PLANNING

Now we reach an extremely important engineering subject.

Imagine your application stores 10 million Redis keys.

How much RAM do you need?

Can you simply multiply the number of keys by the average value size?

Not accurately.

Let's understand why.

## 4.1 What Is Capacity Planning?

Capacity planning is the process of estimating the resources required to run a system under expected workloads.

Resources include:

- RAM.
- CPU.
- Disk.
- Network.
- Connections.
- Replicas.
- Operational headroom.

In this module, we focus especially on Redis memory and database capacity.

---

## 4.2 Basic Dataset Memory Calculation

Suppose:

```text
Number of keys = 1,000,000

Average estimated memory per key = 1 KB
```

Then:

```text
Dataset Memory =
    Number of Keys × Average Memory per Key
```

Calculation:

```text
1,000,000 × 1 KB

= 1,000,000 KB

≈ 1 GB
```

This is an initial estimate, not an accurate Redis memory prediction.

Why?

Because each key has additional memory overhead.

---

## 4.3 What Does Redis Actually Store?

A Redis entry may require memory for:

- Key bytes.
- Value bytes.
- Redis object metadata.
- Dictionary entry.
- Internal data-structure representation.
- Allocator overhead.
- Expiration metadata where applicable.

Visualise it:

```text
           ONE REDIS KEY
                 |
      +----------+----------+
      |          |          |
      v          v          v
     KEY       VALUE     METADATA
      |          |          |
      +----------+----------+
                 |
                 v
          ALLOCATOR OVERHEAD
                 |
                 v
           ACTUAL MEMORY
```

Therefore:

```text
Actual Memory ≠ Value Size
```

Use `MEMORY USAGE` to inspect individual key memory consumption.

---

## 4.4 Memory Inspection Commands

Inspect overall memory:

```bash
redis-cli INFO memory
```

Inspect an individual key:

```bash
redis-cli MEMORY USAGE product:101
```

Inspect memory statistics:

```bash
redis-cli MEMORY STATS
```

Inspect configuration:

```bash
redis-cli CONFIG GET maxmemory
```

Inspect eviction policy:

```bash
redis-cli CONFIG GET maxmemory-policy
```

Important: Some managed Redis services restrict administrative commands.

---

## 4.5 Memory Fragmentation

Imagine you have a cupboard.

You have enough total empty space, but the empty spaces are distributed awkwardly.

Memory allocation can behave similarly.

Redis memory fragmentation can occur because the memory allocator manages memory blocks differently from the logical size of stored data.

A commonly inspected metric is:

```text
mem_fragmentation_ratio
```

This ratio is useful diagnostically, but it should not be interpreted in isolation.

You should also inspect:

- RSS.
- Allocated memory.
- Resident memory.
- Allocator statistics.
- Operating-system behaviour.

---

## 4.6 maxmemory

Redis can be configured with a memory limit.

Example:

```conf
maxmemory 2gb
```

This defines a maximum memory budget for Redis-managed data according to Redis configuration semantics.

The operating system and Redis process still require additional memory.

Do not assume that setting `maxmemory 2gb` means the machine needs exactly 2 GB RAM.

---

## 4.7 Eviction Policies

What happens when Redis reaches its configured memory limit?

Depending on the configured policy, Redis may evict keys or reject writes.

Important policies:

| Policy | Meaning |
|---|---|
| noeviction | Reject writes that require additional memory when the limit is reached |
| allkeys-lru | Evict keys using approximate LRU |
| volatile-lru | Evict eligible keys with expiration using approximate LRU |
| allkeys-lfu | Evict keys using approximate LFU |
| volatile-lfu | Evict eligible expiring keys using approximate LFU |
| allkeys-random | Evict random keys |
| volatile-random | Evict random eligible expiring keys |
| volatile-ttl | Evict eligible keys with the shortest remaining TTL |

### LRU vs LFU

**LRU — Least Recently Used**

Evicts keys that have not been accessed recently, using Redis's approximate eviction mechanism.

**LFU — Least Frequently Used**

Evicts keys with lower access frequency, using an approximate frequency-based mechanism.

### Practical Question

Imagine:

- Product A was accessed 100 times recently.
- Product B was accessed once.
- Product C was accessed 10,000 times last month but not recently.

Which key should be evicted?

The answer depends on the workload.

LRU and LFU make different assumptions about future access patterns.

---

## 4.8 Capacity Planning Model

A more useful planning model:

```text
TOTAL MEMORY REQUIREMENT
          |
          +-- Dataset Memory
          |
          +-- Metadata Overhead
          |
          +-- Allocator Overhead
          |
          +-- Client and Buffer Memory
          |
          +-- Replication Buffers
          |
          +-- Persistence-related Memory
          |
          +-- Operational Headroom
```

For replicas, calculate the memory requirements of each node separately.

Do not simply add a replication percentage without considering the topology and placement of replicas.

### Capacity Planning Exercise

Suppose:

```text
Keys: 2,000,000

Measured average memory per key: 1.5 KB
```

Approximate dataset memory:

```text
2,000,000 × 1.5 KB

= 3,000,000 KB

≈ 3 GB
```

Now estimate:

- Additional process memory.
- Fragmentation allowance.
- Replication.
- Persistence overhead.
- Growth.
- Safety headroom.

You must measure actual memory consumption using representative data.

---

## 4.9 Copy-on-Write and Persistence Memory

Redis persistence operations can affect memory usage.

When Redis creates a background persistence process, operating-system memory-management behaviour can result in copy-on-write overhead as pages are modified.

Therefore:

A server that normally uses 3 GB may need additional RAM during persistence activity.

This is one reason production capacity planning must include peak memory, not just steady-state memory.

### Practical Labs

1. Generate 100,000 keys.
2. Generate 500,000 keys.
3. Generate 1 million keys where hardware permits.
4. Measure `MEMORY USAGE`.
5. Compare data structures.
6. Inspect `INFO MEMORY`.
7. Test eviction policies.
8. Observe memory during persistence.
9. Produce a capacity report.

---

# 🔥 05. HOT KEYS AND ACCESS DISTRIBUTION

Now imagine a shopping website.

There are 100,000 products.

But one product becomes viral.

Suddenly, thousands of users request the same product information.

That product's Redis key receives a disproportionate number of requests.

This is called a **hot key**.

## 5.1 What Is a Hot Key?

A hot key is a key that receives a disproportionately high request volume compared with other keys.

Example:

```text
product:101  -> 80,000 requests
product:102  -> 1,000 requests
product:103  -> 500 requests
product:104  -> 200 requests
```

`product:101` is a hot key.

## 5.2 Why Hot Keys Are Dangerous

Potential effects:

- CPU concentration.
- Network concentration.
- Uneven workload.
- Increased latency.
- Replica load.
- Shard imbalance.
- Application bottlenecks.

In Redis Cluster, one key belongs to one hash slot and therefore one primary shard at a time.

Distributing the cluster across multiple nodes does not automatically distribute the load of a single hot key.

## 5.3 Hot-Key Detection

Track:

- Key request frequency.
- Access distribution.
- Latency.
- Node-level traffic.
- CPU.
- Network throughput.

Redis provides diagnostic tools such as:

```bash
redis-cli --hotkeys
```

This command is useful under supported configurations, particularly with an appropriate eviction policy and sample-based analysis. It is not a universal complete request-frequency profiler.

Other tools and approaches include:

- Application-level instrumentation.
- Proxy-level metrics.
- Controlled workload logs.
- Sampling.
- Redis monitoring platforms.

## 5.4 Hot-Key Mitigation

### Strategy A — Local Application Cache

Frequently accessed values may be cached within application processes.

Advantages:

- Reduces Redis requests.
- Reduces network traffic.

Trade-offs:

- Multiple application instances may have inconsistent local copies.
- Invalidation becomes harder.

### Strategy B — Request Coalescing

If many requests need the same missing value, allow one request to fetch it while others wait for the same result.

```text
         100 REQUESTS
               |
               v
         SINGLE-FLIGHT
               |
               v
         ONE DATABASE QUERY
               |
               v
          SHARE RESULT
```

### Strategy C — Data Duplication

Sometimes a hot value can be represented across multiple keys or partitions.

This must be designed carefully because updates and consistency become more complicated.

### Strategy D — Read Replicas

For suitable read workloads, replicas may distribute reads.

However, a single hot key still requires a deliberate routing strategy.

### Strategy E — Rate Limiting

Limit excessive access from abusive or malfunctioning clients.

### Practical Labs

1. Generate uniform key traffic.
2. Generate skewed traffic.
3. Create one extremely hot key.
4. Measure per-node traffic.
5. Implement a hot-key detector.
6. Test local caching.
7. Implement request coalescing.
8. Compare latency before and after mitigation.

---

# ⏳ 06. TTL AND DATA LIFECYCLE ENGINEERING

## 6.1 What Is TTL?

TTL means Time To Live.

It defines how long a key should remain valid before expiration.

Imagine a temporary login code.

You do not want that code to remain valid forever.

Example:

```bash
SET otp:101 "483921" EX 300
```

This key has a TTL of 300 seconds.

## 6.2 Inspect TTL

```bash
TTL otp:101
```

Possible responses:

- Positive number: Remaining TTL in seconds.
- `-1`: Key exists without an expiration.
- `-2`: Key does not exist.

## 6.3 Why TTL Matters

TTL helps manage:

- Sessions.
- Temporary verification codes.
- Cached product data.
- Temporary counters.
- Short-lived application state.

However, TTL is not automatically a security guarantee.

Applications must also validate token ownership, scope and expiry according to their security design.

---

## 6.4 Expiration vs Deletion

Deleting a key:

```bash
DEL product:101
```

Setting expiration:

```bash
EXPIRE product:101 300
```

The first explicitly removes the key.

The second schedules the key to expire according to Redis expiration behaviour.

Expiration processing may involve both passive checks during access and active background expiration work.

It should not be treated as a precise real-time timer that executes at an exact millisecond.

---

## 6.5 Expiration Storms

Imagine one million keys are created simultaneously.

Every key receives:

```text
TTL = 300 seconds
```

After approximately five minutes, many keys may expire around the same period.

If those keys are immediately requested again, the backend may receive a large burst of cache misses.

This is an expiration storm.

### Visualisation

```text
TIME
 |
 |  CREATE 1M KEYS
 |       |
 |       v
 |   [TTL = 300s]
 |       |
 |       |
 |       |
 |       v
 |   MANY EXPIRATIONS
 |       |
 |       v
 |   CACHE MISS BURST
 |       |
 |       v
 |   DATABASE PRESSURE
 |
 +--------------------------------->
```

## 6.6 TTL Jitter

TTL jitter introduces variation into expiration times.

Example:

```text
Base TTL = 300 seconds

Random jitter = 0 to 60 seconds

Actual TTL = 300 + Random(0, 60)
```

Possible expiration times:

```text
301 seconds
315 seconds
327 seconds
344 seconds
359 seconds
```

This spreads expiration activity.

### Python Example

```python
import random
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)


def cache_product(product_id, product_data):
    base_ttl = 300
    jitter = random.randint(0, 60)

    actual_ttl = base_ttl + jitter

    client.set(
        f"product:{product_id}",
        product_data,
        ex=actual_ttl
    )
```

This example demonstrates TTL jitter for a simple cache.

Production code should also validate data, handle serialization and use appropriate error handling.

---

## 6.7 Data Lifecycle Management

Every piece of data has a lifecycle.

```text
          DATA CREATED
               |
               v
          DATA STORED
               |
               v
          DATA ACCESSED
               |
               v
          DATA UPDATED
               |
               v
        DATA EXPIRES / DELETED
```

Questions:

- How long should data live?
- Is it temporary?
- Is it sensitive?
- Can it be regenerated?
- Must it be retained?
- What happens when it expires?
- Can expired data be reconstructed?

### Practical Labs

1. Create keys with TTL.
2. Observe expiration.
3. Compare TTL values.
4. Build a synchronized-expiration simulator.
5. Implement jitter.
6. Measure miss bursts.
7. Implement cache refresh.
8. Design lifecycle policies for sessions and products.

---

# 🧊 07. CACHE ARCHITECTURE AND STRATEGY SELECTION

Now we understand workloads and data lifecycle.

Let's design caching systems.

## 7.1 What Is Caching?

Caching means temporarily storing data that can be accessed more quickly than retrieving or recomputing it from the original source.

Imagine:

A teacher repeatedly asks students for the same textbook information.

Instead of searching the library every time, the teacher keeps a frequently used reference nearby.

That nearby reference is the cache.

## 7.2 Why Cache?

Potential benefits:

- Reduced database load.
- Lower response latency.
- Better throughput.
- Reduced repeated computation.
- Improved handling of repeated reads.

But caching also introduces:

- Stale data.
- Invalidation complexity.
- Additional infrastructure.
- Memory costs.
- Failure-handling requirements.

---

## 7.3 Cache-Aside Pattern

This is one of the most important caching strategies.

### How It Works

1. Application checks cache.
2. If data exists, return it.
3. If data is missing, query the database.
4. Store the result in cache.
5. Return the result.

### Visualisation

```text
                 REQUEST
                    |
                    v
               CHECK CACHE
                /       \
              HIT       MISS
               |          |
               v          v
           RETURN      QUERY DB
                          |
                          v
                     CACHE RESULT
                          |
                          v
                        RETURN
```

### Python Example

```python
import json
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)


def get_product(product_id, database):
    key = f"product:{product_id}"

    cached = client.get(key)

    if cached is not None:
        return json.loads(cached)

    product = database.get_product(product_id)

    if product is None:
        return None

    client.set(
        key,
        json.dumps(product),
        ex=300
    )

    return product
```

This assumes `database.get_product()` is a working database repository method.

---

## 7.4 Read-Through Cache

In read-through caching, the cache abstraction handles loading data from the backing store when the requested item is missing.

```text
       APPLICATION
            |
            v
          CACHE
            |
        +---+---+
        |       |
       HIT     MISS
        |       |
        v       v
      VALUE  DATA SOURCE
```

The application interacts with the cache abstraction instead of explicitly implementing every cache miss.

---

## 7.5 Write-Through Cache

A write-through architecture updates the cache and backing store as part of the write path.

```text
       APPLICATION
            |
            v
          CACHE
            |
            v
        DATABASE
```

The exact ordering and failure semantics depend on the implementation.

### Benefits

- Cache can remain up to date after successful writes.
- Simplifies some read paths.

### Challenges

- Additional write latency.
- Partial failures.
- Cross-system consistency.
- Transaction coordination.

---

## 7.6 Write-Behind Cache

Write-behind systems accept writes into a cache or queue and persist them asynchronously.

```text
       APPLICATION
            |
            v
         CACHE /
       WRITE BUFFER
            |
            v
       BACKGROUND WORKER
            |
            v
         DATABASE
```

Potential benefits:

- Lower foreground write latency.
- Write batching.
- Asynchronous persistence.

Potential risks:

- Data loss if the buffer is not durable.
- Delayed persistence.
- Recovery complexity.
- Ordering issues.
- Duplicate processing.

Do not implement financial transactions using a simple in-memory write-behind queue without a proper durability strategy.

---

## 7.7 Write-Around Cache

In write-around caching:

- Writes go directly to the backing database.
- Cache is populated later when the data is read.

```text
         WRITE
           |
           v
        DATABASE

         READ
           |
           v
          CACHE
           |
         MISS
           |
           v
        DATABASE
           |
           v
       POPULATE CACHE
```

This avoids filling the cache with data that may never be read.

---

## 7.8 Multi-Level Caching

Some systems use multiple caching layers.

```text
              APPLICATION
                   |
                   v
              L1 LOCAL CACHE
                   |
                 MISS
                   |
                   v
               L2 REDIS
                   |
                 MISS
                   |
                   v
              PRIMARY DB
```

### L1 Cache

Usually application-local.

### L2 Cache

A shared cache such as Redis.

### Primary Database

The authoritative source for the stored records.

### Engineering Challenges

- Cache consistency.
- Invalidation propagation.
- Memory consumption.
- Failure handling.
- Stale values.
- Versioning.

---

## 7.9 Cache Consistency

Suppose:

```text
Database:
Product Price = ₹1,000

Redis:
Product Price = ₹1,000
```

Now a seller updates the price:

```text
Database:
Product Price = ₹1,200

Redis:
Product Price = ₹1,000
```

Redis now contains stale information.

This is a cache consistency problem.

### Possible Strategies

- Explicit invalidation.
- Write-through updates.
- Short TTL.
- Versioned cache keys.
- Event-driven invalidation.
- Cache refresh.
- Read-after-write bypass.

No single strategy is perfect for every application.

---

## 7.10 Negative Caching

Suppose users repeatedly request:

```text
product:999999
```

But the product does not exist.

Without negative caching, every request may reach the database.

Negative caching temporarily caches the absence of a record.

Example:

```python
NOT_FOUND = "__NOT_FOUND__"
```

Conceptual flow:

```text
             PRODUCT REQUEST
                    |
                    v
               CHECK CACHE
                    |
             +------+------+
             |             |
          FOUND          MISSING
             |             |
             v             v
          RETURN       QUERY DATABASE
                           |
                    +------+------+
                    |             |
                  EXISTS       NOT FOUND
                    |             |
                    v             v
                 CACHE         CACHE
                 VALUE      ABSENCE MARKER
```

Use a short TTL and ensure that new records invalidate the negative cache entry.

---

## 7.11 Cache Warming

Cache warming means populating the cache before expected demand arrives.

Example:

A college result portal expects a traffic spike when results are published.

Frequently requested result summaries may be prepared in advance.

Possible strategies:

- Background preload.
- Scheduled refresh.
- Event-driven population.
- Controlled batch loading.

Cache warming should avoid overwhelming the backing database.

---

## 7.12 Cache Strategy Comparison

| Strategy | Read Behaviour | Write Behaviour | Main Trade-off |
|---|---|---|---|
| Cache-aside | Application checks cache | Usually DB update + invalidation | Simple but requires invalidation |
| Read-through | Cache handles miss | Separate write policy | Centralised loading |
| Write-through | Cache participates in read path | Updates cache and store | More write coordination |
| Write-behind | Cache serves reads | Async persistence | Durability and recovery complexity |
| Write-around | Cache serves reads | Direct database write | May reduce unnecessary cache population |

### Practical Labs

1. Implement cache-aside.
2. Implement a read-through abstraction.
3. Implement write-through.
4. Simulate write-behind using a durable queue.
5. Implement write-around.
6. Build an L1/L2 caching example.
7. Simulate stale cache.
8. Implement versioned keys.
9. Implement negative caching.
10. Implement cache warming.

---

# 🚨 08. CACHE FAILURE PATTERNS

Three major problems deserve special attention.

## 8.1 Cache Stampede

### Beginner Explanation

Imagine one classroom has a single water cooler.

Suddenly, 100 students arrive.

The cooler is empty.

Everyone goes to the same water supply room.

The supply room becomes overloaded.

This resembles cache stampede.

### Technical Explanation

A cache stampede occurs when many requests simultaneously attempt to regenerate the same missing or expired cache entry.

```text
                CACHE MISS
                    |
       +------------+------------+
       |            |            |
       v            v            v
     REQ 1        REQ 2        REQ 3
       |            |            |
       +------------+------------+
                    |
                    v
                DATABASE
                    |
                    v
             MANY DUPLICATE QUERIES
```

### Why It Happens

- Popular key expires.
- Many requests arrive together.
- Every request observes a miss.
- All requests query the backing database.

### Mitigation A — Request Coalescing

Only one request performs the expensive operation.

Other requests wait for the result.

### Mitigation B — Distributed Locking

A carefully designed lock may coordinate cache regeneration across application instances.

However, locks introduce failure, lease and fencing-token considerations.

### Mitigation C — Probabilistic Early Refresh

Refresh a frequently accessed entry before it expires based on a probabilistic policy.

### Mitigation D — Stale-While-Revalidate

Serve an acceptable stale value while refreshing it in the background.

This is only appropriate when the application can tolerate bounded staleness.

### Practical Lab

Build a simulator:

```text
100 simultaneous requests
          |
          v
     EMPTY CACHE
          |
          v
    DATABASE QUERY
          |
          v
  COMPARE REQUEST COUNTS
```

Implement request coalescing and compare database load.

---

## 8.2 Cache Penetration

### Beginner Explanation

Imagine someone repeatedly asks a librarian for a book that does not exist.

Every time, the librarian searches the entire library.

That wastes resources.

### Technical Explanation

Cache penetration occurs when requests repeatedly target nonexistent data and the cache cannot prevent those requests from reaching the backing database.

### Mitigation

- Negative caching.
- Request validation.
- Rate limiting.
- Bloom filters where suitable.
- Input constraints.

### Bloom Filter

A Bloom filter is a probabilistic data structure that can quickly test whether an element may belong to a set.

It can produce false positives.

It does not produce false negatives under its standard assumptions and correctly maintained state.

Therefore:

- "Definitely not present" can be useful.
- "Possibly present" still requires checking the authoritative data source.

### Practical Lab

1. Generate requests for nonexistent IDs.
2. Measure database request volume.
3. Implement negative caching.
4. Introduce a Bloom filter.
5. Measure false-positive behaviour.
6. Compare database load.

---

## 8.3 Cache Avalanche

### Beginner Explanation

Imagine an entire city's water supply stops at once.

Everyone suddenly searches for alternative sources.

Similarly, if many cache entries expire or a cache service becomes unavailable, the backing database can receive a massive traffic increase.

### Technical Explanation

Cache avalanche describes a sudden broad loss of cache effectiveness that causes a surge in requests to the backing system.

Possible causes:

- Synchronized expiration.
- Cache outage.
- Mass invalidation.
- Large-scale cache eviction.

### Mitigation

- TTL jitter.
- Gradual cache warming.
- Circuit breakers.
- Request rate limiting.
- Stale data strategies.
- Controlled fallback.
- Backend capacity protection.

### Practical Lab

Simulate:

1. Normal cache operation.
2. Simultaneous expiration.
3. Redis outage.
4. Sudden database request increase.
5. Recovery.

Measure the resulting load.

---

# 🧭 09. SHARDING AND ARCHITECTURE SELECTION

Now let's move into distributed architecture.

## 9.1 Why Do We Need Scaling?

Imagine a single Redis instance is running on one machine.

Over time:

- Dataset grows.
- Traffic increases.
- Memory requirements rise.
- CPU utilisation increases.
- Network throughput becomes insufficient.

We may need more resources.

There are two broad scaling approaches.

---

## 9.2 Vertical Scaling

Vertical scaling means increasing the resources of an existing machine.

Example:

```text
BEFORE

Redis Server
RAM: 4 GB
CPU: 2 cores

        |
        v

AFTER

Redis Server
RAM: 32 GB
CPU: 16 cores
```

### Advantages

- Simpler architecture.
- Fewer distributed coordination concerns.
- Easier initial operations.

### Limitations

- Hardware ceiling.
- Cost.
- Single-node failure domain.
- Possible scaling constraints.

---

## 9.3 Horizontal Scaling

Horizontal scaling means adding more machines or nodes.

```text
             APPLICATION
                  |
                  v
            REDIS CLUSTER
                  |
       +----------+----------+
       |          |          |
       v          v          v
     NODE A     NODE B     NODE C
```

### Advantages

- Data distribution.
- Increased aggregate resources.
- Multiple failure domains.

### Challenges

- Network communication.
- Partitioning.
- Rebalancing.
- Distributed failure.
- Cross-shard operations.
- Monitoring complexity.

---

## 9.4 What Is Partitioning?

Partitioning means dividing a dataset into smaller logical pieces.

Example:

```text
ALL STUDENT RECORDS
        |
   +----+----+
   |         |
   v         v
GROUP A    GROUP B
```

Instead of managing all records as one undivided group, records are distributed according to a defined strategy.

## 9.5 What Is Sharding?

Sharding is horizontal partitioning in which data is distributed across separate database nodes or servers.

Example:

```text
             APPLICATION
                  |
                  v
              SHARD ROUTER
                  |
       +----------+----------+
       |          |          |
       v          v          v
    SHARD A    SHARD B    SHARD C
       |          |          |
    USERS      USERS      USERS
    1-1000     1001-2000  2001-3000
```

This is an illustrative range-partitioned design.

---

## 9.6 Range-Based Sharding

Data is divided into ranges.

Example:

```text
Shard A: IDs 1–1000
Shard B: IDs 1001–2000
Shard C: IDs 2001–3000
```

Advantages:

- Easy to understand.
- Useful for certain range-oriented access patterns.

Disadvantages:

- Uneven distribution.
- Hot partitions.
- Rebalancing challenges.

---

## 9.7 Hash-Based Sharding

A hash function determines where data belongs.

Conceptual example:

```text
SHARD = HASH(KEY) MOD NUMBER_OF_SHARDS
```

Example:

```text
student:101 -> HASH -> SHARD A
student:102 -> HASH -> SHARD C
student:103 -> HASH -> SHARD B
```

Advantages:

- Often distributes keys more evenly.

Disadvantages:

- Changing the shard count may move many keys.
- Range queries may become harder.
- Hot keys remain hot.

---

## 9.8 Consistent Hashing

Consistent hashing is a technique for distributing keys across nodes while reducing the number of keys that need remapping when nodes are added or removed.

### Conceptual Ring

```text
             NODE A
                |
        +-------+-------+
        |               |
     NODE D           NODE B
        |               |
        +-------+-------+
                |
             NODE C
```

Keys and nodes are mapped onto a logical hash space.

A key is assigned according to the chosen traversal and ownership rule.

Virtual nodes can help improve distribution.

Redis Cluster uses hash slots rather than directly exposing a traditional consistent-hashing ring model.

---

## 9.9 Redis Cluster Hash Slots

Redis Cluster divides the keyspace into:

```text
16,384 HASH SLOTS
```

Each key maps to a slot.

The cluster distributes these slots across primary nodes.

```text
            REDIS CLUSTER
                  |
       +----------+----------+
       |          |          |
       v          v          v
    PRIMARY A  PRIMARY B  PRIMARY C
       |          |          |
       v          v          v
    Slots      Slots      Slots
    0-5000     5001-11000 11001-16383
```

The ranges are illustrative, not fixed defaults.

### Hash Tags

Redis supports hash tags to place related keys in the same slot.

Example:

```bash
SET order:{101}:status "created"

SET order:{101}:total "1500"
```

The substring inside `{}` determines the hash input.

This can enable certain multi-key operations that require keys to share a slot.

### Important Limitation

Putting too many popular keys into one hash tag can create a hot slot.

---

## 9.10 Replication vs Sharding

These concepts are not the same.

### Replication

Maintains copies of data across multiple nodes.

```text
       PRIMARY
          |
    +-----+-----+
    |           |
    v           v
 REPLICA A   REPLICA B
```

### Sharding

Distributes different portions of data across nodes.

```text
     SHARD A    SHARD B    SHARD C
       |          |          |
     DATA A     DATA B     DATA C
```

Replication improves redundancy and can support availability.

Sharding distributes data and workload.

A distributed system may use both.

---

## 9.11 When Should You Introduce Sharding?

Before introducing sharding, investigate:

1. Is memory insufficient?
2. Is CPU saturated?
3. Is network bandwidth saturated?
4. Is traffic increasing beyond current capacity?
5. Can the dataset be partitioned?
6. Are cross-shard queries common?
7. Can hot keys be managed?
8. Can the system tolerate distributed failure?
9. Is the operational cost justified?

Do not introduce a distributed cluster just because it sounds advanced.

More nodes do not automatically mean better architecture.

### Practical Labs

1. Build a single-node Redis baseline.
2. Create a multi-node Redis Cluster.
3. Inspect hash slots.
4. Experiment with hash tags.
5. Observe key distribution.
6. Create an intentionally skewed workload.
7. Inspect hot slots.
8. Add and remove cluster nodes in a test environment.
9. Study resharding.
10. Compare single-node and clustered operation.

---

# 🏛️ 10. ARCHITECTURE DECISION FRAMEWORK

We have learned:

- Workloads.
- Memory.
- Hot keys.
- TTL.
- Caching.
- Sharding.

Now we need to combine these concepts.

## 10.1 What Is Architecture Selection?

Architecture selection means choosing a system design that satisfies application requirements while accounting for trade-offs.

Imagine a company asks:

"Should we use Redis, PostgreSQL or both?"

You must answer with evidence.

## 10.2 Step-by-Step Decision Process

```text
             START
               |
               v
       UNDERSTAND THE APP
               |
               v
       CLASSIFY THE DATA
               |
               v
       MEASURE THE WORKLOAD
               |
               v
       IDENTIFY REQUIREMENTS
               |
               v
       ESTIMATE CAPACITY
               |
               v
       IDENTIFY BOTTLENECKS
               |
               v
       EVALUATE DATABASES
               |
               v
       DESIGN ARCHITECTURE
               |
               v
       BUILD PROTOTYPE
               |
               v
       RUN EXPERIMENTS
               |
               v
       REVIEW TRADE-OFFS
               |
               v
           DECISION
```

## 10.3 Important Requirements

### Functional Requirements

Describe what the system must do.

Examples:

- Store student profiles.
- Retrieve products.
- Create orders.
- Maintain sessions.

### Non-Functional Requirements

Describe how well the system must work.

Examples:

- Latency.
- Availability.
- Scalability.
- Security.
- Durability.
- Maintainability.

## 10.4 Latency Requirements

Suppose:

```text
Product API:
p95 target < 100 ms

Authentication API:
p95 target < 50 ms
```

These are hypothetical requirements.

The complete request path must fit the latency budget.

For example:

```text
TOTAL REQUEST LATENCY
          |
          +-- API processing
          |
          +-- Network
          |
          +-- Cache lookup
          |
          +-- Database query
          |
          +-- Serialization
```

Do not evaluate only Redis command latency when the actual application includes multiple processing stages.

## 10.5 Durability Requirements

Ask:

- Can the data be regenerated?
- Is data loss acceptable?
- How much data loss is acceptable?
- How quickly must the system recover?
- Are backups required?
- Is replication required?

## 10.6 Availability Requirements

Ask:

- Can the application temporarily stop?
- Does it need read-only fallback?
- Can stale cached data be served?
- What happens if Redis is unavailable?
- What happens if the primary database fails?

## 10.7 Operational Complexity

Consider:

- Deployment.
- Monitoring.
- Scaling.
- Upgrades.
- Backups.
- Recovery.
- Debugging.
- Team knowledge.

A technically impressive architecture may be inappropriate if the team cannot operate it reliably.

---

# 📝 11. ARCHITECTURE DECISION RECORDS

Every important architecture decision should be documented.

This is known as an ADR.

Create a file:

`docs/architecture-decisions/ADR-001-database-selection.md`

```markdown
# ADR-001: Database Architecture Selection

## Status
Proposed

## Context

Describe the application and the problem.

## Workload

- Average requests per second:
- Peak requests per second:
- Read ratio:
- Write ratio:
- Dataset size:
- Average payload:
- Peak concurrency:

## Functional Requirements

List required application features.

## Non-Functional Requirements

- Latency:
- Availability:
- Durability:
- Consistency:
- Scalability:
- Security:

## Options Considered

1. PostgreSQL only.
2. Redis only.
3. PostgreSQL + Redis.
4. MongoDB + Redis.

## Selected Architecture

Describe the chosen design.

## Reasons

Explain why it satisfies the requirements.

## Trade-offs

Describe limitations and costs.

## Risks

Identify possible failure scenarios.

## Validation

List experiments that will verify the decision.

## Review Date

Add the planned review date.
```

## 11.1 Architecture Decision Exercise

Create three ADRs:

1. Database selection.
2. Cache strategy selection.
3. Scaling strategy selection.

Each decision must include evidence or a clearly labelled assumption.

---

# 🛒 12. E-COMMERCE ARCHITECTURE CASE STUDY

Now we combine everything.

## Scenario

Build an e-commerce application.

Required features:

- User registration.
- Authentication.
- Product catalogue.
- Product search.
- Shopping cart.
- Inventory.
- Orders.
- Payments.
- Notifications.
- Analytics.

We need to decide how data should be managed.

## 12.1 Identify Data Categories

| Data | Characteristics |
|---|---|
| User records | Persistent, structured |
| Product information | Structured or document-oriented |
| Shopping cart | Frequently accessed, mutable |
| Session information | Temporary |
| Order records | Transactional |
| Payment records | Critical transactional information |
| Product popularity | Frequently updated counters |
| Notifications | Event-driven |
| Analytics history | Historical data |

## 12.2 Select Responsibilities

A possible design:

| Responsibility | Candidate |
|---|---|
| Orders | PostgreSQL |
| Payment records | PostgreSQL or another suitable transactional system |
| Product documents | PostgreSQL or MongoDB depending on data and query model |
| Product caching | Redis |
| Shopping cart | Redis with an appropriate persistence and recovery strategy, or primary DB plus Redis cache |
| Sessions | Redis |
| Rate limiting | Redis |
| Event distribution | Kafka or Redis Streams |
| Analytics | Dedicated analytical storage |

Important:

A payment system must not treat a volatile cache as the sole authority for financial records.

Payment workflows require durable transaction records, idempotency, reconciliation and carefully designed recovery.

## 12.3 Reference Architecture

```text
                  CLIENT APPLICATIONS
                           |
                           v
                      API GATEWAY
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
          USER API      PRODUCT API    ORDER API
             |             |             |
             v             v             v
         PostgreSQL      Redis       PostgreSQL
             |             |             |
             |         Cache Layer       |
             |             |             |
             +-------------+-------------+
                           |
                           v
                    EVENT PROCESSING
                           |
                +----------+----------+
                |                     |
                v                     v
           INVENTORY SERVICE    NOTIFICATION SERVICE
                |                     |
                v                     v
            DATABASE              EVENT WORKERS
```

This is a logical reference design. Actual service boundaries and storage choices depend on requirements and measured workload.

---

# 🔬 13. PRACTICAL IMPLEMENTATION LABORATORY

This is where the module becomes real engineering.

## Lab 01 — Workload Generator

Create a configurable workload generator.

Requirements:

- Read operations.
- Write operations.
- Configurable read/write ratio.
- Configurable request count.
- Configurable concurrency.
- Configurable key distribution.
- Configurable payload size.

## Lab 02 — Workload Profiler

Analyse:

- Request counts.
- Read/write ratios.
- Latency.
- Key frequency.
- Failed operations.

## Lab 03 — Memory Estimator

Build a tool that:

- Generates representative keys.
- Measures memory.
- Estimates total memory.
- Calculates capacity headroom.
- Generates reports.

## Lab 04 — Eviction Simulator

Test:

- noeviction.
- allkeys-lru.
- volatile-lru.
- allkeys-lfu.
- volatile-lfu.

Record actual behaviour.

## Lab 05 — Hot-Key Generator

Generate uniform and skewed traffic.

Identify the most frequently accessed keys.

## Lab 06 — Hot-Key Mitigation

Implement request coalescing and local caching.

Compare the results.

## Lab 07 — TTL Simulator

Create thousands of keys with expiration.

Observe expiration patterns.

## Lab 08 — TTL Jitter

Implement random expiration variation.

Compare miss bursts.

## Lab 09 — Cache-Aside Application

Build a Redis-backed caching layer over PostgreSQL.

## Lab 10 — Cache Invalidation

Implement invalidation after database updates.

## Lab 11 — Negative Caching

Cache nonexistent records using short-lived markers.

## Lab 12 — Cache Stampede

Generate simultaneous requests for an expired key.

Implement a mitigation.

## Lab 13 — Cache Penetration

Generate requests for nonexistent records.

Test negative caching and Bloom filters.

## Lab 14 — Cache Avalanche

Simulate mass expiration and cache unavailability.

## Lab 15 — Multi-Level Cache

Implement local cache + Redis + primary database.

## Lab 16 — Sharding Simulation

Distribute keys across simulated partitions.

## Lab 17 — Redis Cluster

Inspect hash slots and cluster distribution.

## Lab 18 — Hot Slot Analysis

Generate concentrated traffic and inspect node-level effects.

## Lab 19 — Architecture Selection

Create an ADR using measured workload information.

## Lab 20 — Final E-Commerce Integration

Combine workload generation, caching, failure handling and database integration.

---

# 🧰 14. IMPLEMENTATION STACK

Use Python as the main implementation language.

## Core Libraries

| Library | Purpose |
|---|---|
| redis | Redis connectivity |
| psycopg | PostgreSQL |
| pymongo | MongoDB |
| pydantic | Configuration and validation |
| pytest | Testing |
| pandas | Data analysis |
| matplotlib | Visualisation |
| numpy | Numerical operations |
| typer | CLI tools |
| httpx | HTTP workload generation |
| asyncio | Concurrent execution |

## Infrastructure

- Redis.
- PostgreSQL.
- Docker.
- Docker Compose.
- Linux.
- Git.
- GitHub Actions.

## Engineering Practices

- Type hints.
- Structured logging.
- Configuration management.
- Exception handling.
- Environment variables.
- Automated tests.
- Reproducible experiments.
- Resource monitoring.
- Documentation.

---

# 📁 15. COMPLETE REPOSITORY STRUCTURE

```text
redis-level-04-evaluate/
│
└── module-02-workload-engineering/
    │
    ├── README.md
    │
    ├── workload-fundamentals/
    │   ├── read-heavy.md
    │   ├── write-heavy.md
    │   ├── mixed-workloads.md
    │   ├── burst-workloads.md
    │   ├── concurrency.md
    │   └── request-distribution.md
    │
    ├── workload-profiler/
    │   ├── parser/
    │   ├── analyzers/
    │   ├── statistics/
    │   ├── reports/
    │   └── tests/
    │
    ├── capacity-planning/
    │   ├── memory-estimator/
    │   ├── dataset-generator/
    │   ├── fragmentation-analysis/
    │   ├── eviction-experiments/
    │   ├── persistence-memory/
    │   └── reports/
    │
    ├── hot-key-engineering/
    │   ├── workload-generator/
    │   ├── detector/
    │   ├── local-cache/
    │   ├── request-coalescing/
    │   └── experiments/
    │
    ├── ttl-engineering/
    │   ├── expiration-simulator/
    │   ├── jitter/
    │   ├── lifecycle-policies/
    │   └── experiments/
    │
    ├── caching-strategies/
    │   ├── cache-aside/
    │   ├── read-through/
    │   ├── write-through/
    │   ├── write-behind/
    │   ├── write-around/
    │   ├── multi-level-cache/
    │   ├── invalidation/
    │   └── negative-caching/
    │
    ├── failure-simulations/
    │   ├── cache-stampede/
    │   ├── cache-penetration/
    │   ├── cache-avalanche/
    │   ├── cache-outage/
    │   └── recovery/
    │
    ├── sharding/
    │   ├── range-sharding/
    │   ├── hash-sharding/
    │   ├── consistent-hashing/
    │   ├── redis-cluster/
    │   ├── hash-slots/
    │   └── resharding/
    │
    ├── architecture-design/
    │   ├── requirements/
    │   ├── decision-matrices/
    │   ├── adr/
    │   └── diagrams/
    │
    ├── e-commerce-case-study/
    │   ├── backend/
    │   ├── database/
    │   ├── cache/
    │   ├── workload/
    │   ├── failure-testing/
    │   └── reports/
    │
    ├── experiments/
    ├── datasets/
    ├── reports/
    ├── diagrams/
    ├── tests/
    ├── docker/
    ├── scripts/
    │
    ├── .env.example
    ├── .gitignore
    ├── pyproject.toml
    └── requirements.txt
```

---

# 📈 16. IMPLEMENTATION REQUIREMENTS

## Minimum Meaningful LOC Target: 3,000+

| Component | Target |
|---|---:|
| Workload generator | 350+ |
| Workload profiler | 350+ |
| Capacity planning tools | 350+ |
| Hot-key detection | 300+ |
| TTL engineering | 250+ |
| Caching implementations | 500+ |
| Failure simulations | 350+ |
| Sharding experiments | 300+ |
| Architecture tooling | 200+ |
| Automated tests | 400+ |
| **Total** | **3,000+** |

These are implementation targets, not completed or verified line counts.

### Meaningful LOC Rules

Count:

- Working implementations.
- Algorithms.
- Test cases.
- Data-processing tools.
- Database integrations.
- Workload generators.
- Monitoring utilities.
- Report generation.
- Useful automation.

Do not count:

- Empty files.
- Artificial padding.
- Repeated boilerplate.
- Duplicate code.
- Comments pretending to be implementation.

---

# 🧪 17. PRACTICAL LAB REQUIREMENTS

Minimum target: **25+ practical labs and experiments.**

Every lab must document:

```text
LAB REPORT
==========

1. Lab Number
2. Objective
3. Concepts
4. Environment
5. Configuration
6. Implementation
7. Execution Steps
8. Expected Behaviour
9. Actual Observations
10. Metrics
11. Failure Scenarios
12. Analysis
13. Conclusion
14. Further Experiments
```

Every performance observation must include its environment and measurement conditions.

Do not copy benchmark results from the internet and present them as your own.

---

# 🛠️ 18. INDUSTRY DEBUGGING CHALLENGES

Complete these scenarios without immediately changing infrastructure.

## Challenge 01 — Redis Memory Exhaustion

Your Redis instance reaches its memory limit.

Investigate:

- Dataset size.
- Key count.
- Memory overhead.
- TTL.
- Eviction.
- Memory fragmentation.

## Challenge 02 — High Cache Miss Ratio

Your application has a 30% cache hit ratio.

Investigate:

- Key design.
- TTL.
- Working-set size.
- Request distribution.
- Cache warming.

## Challenge 03 — Hot Product

One product receives 70% of all product requests.

Investigate:

- Key concentration.
- Request coalescing.
- Local caching.
- Read distribution.
- Application behaviour.

## Challenge 04 — Database Overload

PostgreSQL CPU becomes saturated during cache expiration.

Investigate:

- Cache stampede.
- TTL synchronisation.
- Query amplification.
- Backend protection.

## Challenge 05 — Stale Product Prices

Redis returns old product prices.

Investigate:

- Invalidation.
- Update ordering.
- Race conditions.
- Versioning.
- TTL.

## Challenge 06 — Slow Application Despite Fast Redis

Redis commands are fast, but API responses are slow.

Investigate:

- Network latency.
- Serialization.
- Connection pools.
- Application CPU.
- Database calls.
- External services.

## Challenge 07 — Uneven Cluster Load

One Redis Cluster primary receives substantially more traffic than others.

Investigate:

- Hash-slot distribution.
- Hot keys.
- Key design.
- Access skew.
- Client routing.

## Challenge 08 — Cache Outage

Redis becomes unavailable.

Investigate:

- Fallback strategy.
- Circuit breaker.
- Backend capacity.
- Retry behaviour.
- Recovery.

---

# 🏆 19. MODULE CAPSTONE — WORKLOAD-AWARE E-COMMERCE BACKEND

## Mission

Build an e-commerce backend whose database architecture is designed around measured workloads.

### Functional Requirements

- User management.
- Product catalogue.
- Shopping cart.
- Order processing.
- Session management.
- Product caching.
- Rate limiting.
- Event generation.
- Notifications.

### Workload Requirements

Generate:

- Read-heavy traffic.
- Write-heavy traffic.
- Mixed traffic.
- Burst traffic.
- Hot-key traffic.
- Cache-miss traffic.

### Engineering Requirements

Implement:

1. Workload generator.
2. Workload profiler.
3. Memory estimator.
4. Redis caching.
5. TTL jitter.
6. Hot-key detector.
7. Cache invalidation.
8. Request coalescing.
9. Negative caching.
10. Cache failure handling.
11. Database fallback.
12. Redis Cluster experiment.
13. Architecture decision records.
14. Automated tests.
15. Performance reports.

### Capstone Architecture

```text
                 CLIENTS
                    |
                    v
               API GATEWAY
                    |
                    v
              APPLICATION
                    |
          +---------+---------+
          |         |         |
          v         v         v
        USERS    PRODUCTS   ORDERS
          |         |         |
          v         v         v
       DATABASE  CACHE + DB  DATABASE
                    |
                    v
                   REDIS
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      CACHE      SESSIONS    RATE LIMIT
                    |
                    v
             EVENT PROCESSING
                    |
                    v
            NOTIFICATION WORKERS
```

## Final Deliverables

### A. Source Code

Complete working implementation.

### B. Workload Reports

Include actual request distributions.

### C. Capacity Reports

Include memory estimates and measured values.

### D. Cache Reports

Include hit ratio, miss ratio and invalidation observations.

### E. Failure Reports

Include cache failure and recovery experiments.

### F. Architecture Decisions

Include documented technology choices and trade-offs.

### G. Test Results

Include automated and integration test results.

---

# 🎓 20. EXAMINATION AND INTERVIEW PREPARATION

## Core Concepts

1. What is a database workload?
2. What is a read-heavy workload?
3. What is a write-heavy workload?
4. What is a burst workload?
5. What is RPS?
6. What is OPS?
7. What is concurrency?
8. What is a cache hit ratio?
9. What is workload profiling?
10. What is capacity planning?

## Memory Engineering

11. How is Redis memory consumed?
12. Why is value size different from actual memory usage?
13. What is memory fragmentation?
14. What is maxmemory?
15. What is the difference between LRU and LFU?
16. What is copy-on-write?
17. Why should capacity planning include headroom?

## Hot Keys and TTL

18. What is a hot key?
19. Why can hot keys affect Redis Cluster?
20. What is TTL?
21. What is TTL jitter?
22. What causes expiration storms?
23. How do you detect hot keys?

## Caching

24. What is cache-aside?
25. What is read-through?
26. What is write-through?
27. What is write-behind?
28. What is write-around?
29. What is cache invalidation?
30. What is negative caching?
31. What is cache warming?
32. What is multi-level caching?

## Cache Failures

33. What is cache stampede?
34. What is cache penetration?
35. What is cache avalanche?
36. How does request coalescing work?
37. What is a Bloom filter?
38. How should an application behave during Redis failure?

## Distributed Architecture

39. What is vertical scaling?
40. What is horizontal scaling?
41. What is partitioning?
42. What is sharding?
43. What is consistent hashing?
44. What are Redis hash slots?
45. What is the difference between replication and sharding?
46. What is resharding?

## Architecture Decisions

47. How do you estimate Redis memory requirements?
48. When should caching be introduced?
49. When should sharding be introduced?
50. How do you select an architecture using workload measurements?

---

# ✅ 21. MODULE COMPLETION CHECKLIST

## Workload Fundamentals

- [ ] Understand workload classification.
- [ ] Calculate read/write ratios.
- [ ] Understand RPS and OPS.
- [ ] Understand concurrency.
- [ ] Measure payload sizes.
- [ ] Understand access distribution.

## Workload Profiling

- [ ] Build workload generator.
- [ ] Build workload profiler.
- [ ] Calculate cache hit ratio.
- [ ] Analyse key frequency.
- [ ] Generate workload reports.

## Capacity Planning

- [ ] Understand Redis memory consumption.
- [ ] Inspect MEMORY USAGE.
- [ ] Inspect INFO MEMORY.
- [ ] Understand fragmentation.
- [ ] Configure maxmemory.
- [ ] Test eviction policies.
- [ ] Estimate capacity.
- [ ] Include operational headroom.

## Hot Keys and TTL

- [ ] Detect hot keys.
- [ ] Generate skewed workloads.
- [ ] Understand TTL.
- [ ] Implement TTL jitter.
- [ ] Simulate expiration storms.
- [ ] Implement hot-key mitigations.

## Cache Engineering

- [ ] Implement cache-aside.
- [ ] Implement read-through abstraction.
- [ ] Implement write-through.
- [ ] Understand write-behind durability.
- [ ] Implement write-around.
- [ ] Implement cache invalidation.
- [ ] Implement negative caching.
- [ ] Understand cache warming.
- [ ] Implement multi-level caching.

## Failure Engineering

- [ ] Simulate cache stampede.
- [ ] Simulate cache penetration.
- [ ] Simulate cache avalanche.
- [ ] Implement request coalescing.
- [ ] Implement failure fallback.
- [ ] Verify recovery behaviour.

## Distributed Architecture

- [ ] Understand vertical scaling.
- [ ] Understand horizontal scaling.
- [ ] Understand partitioning.
- [ ] Understand sharding.
- [ ] Understand consistent hashing.
- [ ] Understand Redis hash slots.
- [ ] Analyse hot slots.
- [ ] Perform Redis Cluster experiments.

## Final Completion

- [ ] Complete 25+ practical labs.
- [ ] Complete 3,000+ meaningful LOC.
- [ ] Pass automated tests.
- [ ] Complete the e-commerce capstone.
- [ ] Produce workload reports.
- [ ] Produce capacity reports.
- [ ] Produce architecture decision records.
- [ ] Document actual experiment results.

---

# 🌟 22. FINAL ENGINEERING LESSON

Let's finish with one important visualisation.

```text
          A DATABASE SYSTEM IS NOT JUST A DATABASE
                           |
                           v
                    APPLICATION NEEDS
                           |
                           v
                     WORKLOAD PATTERN
                           |
                           v
                     DATA DISTRIBUTION
                           |
                           v
                    RESOURCE CAPACITY
                           |
                           v
                     CACHE STRATEGY
                           |
                           v
                   FAILURE MANAGEMENT
                           |
                           v
                  DISTRIBUTED ARCHITECTURE
                           |
                           v
                    MEASURED EVIDENCE
                           |
                           v
                   ENGINEERING DECISION
```

Remember these principles:

1. More RAM does not automatically solve every performance problem.
2. More Redis nodes do not automatically solve hot-key problems.
3. Higher cache hit ratio does not automatically mean lower tail latency.
4. Lower latency does not automatically mean better durability.
5. Caching introduces consistency responsibilities.
6. Sharding introduces distributed-system complexity.
7. TTL is a lifecycle policy, not a universal data-retention solution.
8. A database fallback must be designed for failure conditions.
9. Measure the actual workload before selecting an architecture.
10. Every important engineering decision should have evidence.

---

# 🚀 MODULE 02 — FINAL MISSION

By the end of this module, you should be capable of receiving a real application requirement and answering:

- What workload does this application generate?
- How much memory will it need?
- Which keys are likely to become hot?
- What caching strategy should be used?
- How should data expire?
- What happens during cache failure?
- Is sharding necessary?
- Which database architecture fits the workload?
- How can we validate the design?

**The goal is not to build the biggest database infrastructure. The goal is to build the smallest, simplest and most reliable architecture that satisfies the actual requirements.**

Build carefully. Measure honestly. Debug systematically. Design intelligently.

**That's workload engineering. That's database architecture. That's engineering.** 🧠🚀
