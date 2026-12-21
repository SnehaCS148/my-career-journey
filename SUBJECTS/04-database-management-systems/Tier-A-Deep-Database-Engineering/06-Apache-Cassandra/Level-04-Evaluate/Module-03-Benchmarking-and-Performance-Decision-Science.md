# 🚀 Apache Cassandra — Level 04, Module 03
# Benchmarking and Performance Decision Science

> 🧠 **Mission:** Learn how to measure database performance scientifically, identify bottlenecks, design realistic benchmarks, interpret results, and make evidence-based database architecture decisions.

Welcome to Module 03! 😎

Pichhle module mein humne workload engineering aur architecture selection seekha.

Ab maan lo tumne ek application banayi hai:

- 10 lakh registered users.
- 50,000 daily active users.
- Thousands of database operations every minute.
- Users continuously data read aur write kar rahe hain.
- Application multiple servers par deployed hai.

Developer bolta hai:

> "Bro, database bahut fast hai! Mere laptop par query 2 milliseconds mein chal rahi hai." 😂

Production engineer ka response:

> "Great. Ab 10,000 concurrent requests, realistic data, network latency, background compaction aur node failure ke saath test karte hain." 💀

Aur yahin se **Benchmarking and Performance Decision Science** start hoti hai.

---

# 🗺️ MODULE NAVIGATION

```text
LEVEL 04 — EVALUATE
│
├── Module 01: Cassandra vs Other Databases
│
├── Module 02: Workload Engineering
│
├── Module 03: Benchmarking and Performance
│                Decision Science  ◀ YOU ARE HERE
│
├── Module 04: Data Modelling Evaluation
│
└── Module 05: Distributed Database Decision Research
```

## 🎯 What Will You Become Capable Of?

By completing this module, you should be able to:

1. Explain what database benchmarking actually means.
2. Design a fair and reproducible benchmark.
3. Measure throughput and latency.
4. Understand P50, P95, P99 and tail latency.
5. Benchmark Cassandra using Cassandra Stress.
6. Understand YCSB and its workload models.
7. Monitor CPU, memory, disk, network and JVM performance.
8. Identify database bottlenecks.
9. Understand the impact of compaction and data distribution.
10. Perform load, stress, soak and failure testing.
11. Compare database architectures using measured evidence.
12. Produce a professional benchmark report.

---

# 🧩 PART 01 — UNDERSTANDING DATABASE PERFORMANCE

## Chapter 01 — What Is Database Performance?

Imagine two students solving the same mathematics problem.

- Student A completes it in 5 minutes.
- Student B completes it in 2 minutes.

Both got the correct answer, but Student B completed it faster.

Database performance has a similar idea.

A database receives operations and processes them.

Examples:

```sql
SELECT * FROM students WHERE student_id = 101;

INSERT INTO students (student_id, name)
VALUES (102, 'Aman');

UPDATE students
SET name = 'Rahul'
WHERE student_id = 102;
```

Every operation consumes resources and takes time.

Database performance tells us:

- How quickly operations complete.
- How many operations can be processed.
- How the database behaves under increasing load.
- How stable the system remains under pressure.
- How much hardware is required.

### 🧠 Five Important Performance Dimensions

| Dimension | Meaning | Example |
|---|---|---|
| Latency | Time taken by an operation | 10 ms |
| Throughput | Operations completed per second | 5,000 ops/sec |
| Concurrency | Simultaneous operations | 500 clients |
| Resource utilisation | Hardware consumption | CPU 65% |
| Reliability | Ability to keep functioning correctly | No unexpected failures |

### 🎮 Visualise a Database as a Restaurant

Imagine a restaurant.

```text
Customers arrive
      |
      ▼
   Reception
      |
      ▼
   Kitchen
      |
      ▼
  Food prepared
      |
      ▼
  Customer served
```

Translate this into database engineering:

| Restaurant | Database |
|---|---|
| Customer | Client request |
| Reception | Request handling |
| Kitchen | Database processing |
| Chefs | CPU and processing resources |
| Ingredients | Data |
| Preparation time | Processing latency |
| Customers served per minute | Throughput |

A restaurant that serves one customer in two minutes might still struggle if 10,000 customers arrive simultaneously.

Similarly, a database with excellent single-query latency may perform badly under heavy concurrency.

**Remember:** Fast individual queries do not automatically mean a high-performance system.

---

## Chapter 02 — What Is Database Benchmarking?

Benchmarking is the process of measuring system performance under controlled conditions.

It helps answer questions such as:

- How many writes can Cassandra handle?
- What is the read latency under heavy load?
- How does performance change when concurrency increases?
- What happens when the dataset becomes larger?
- Does compaction affect latency?
- How does the system behave when a node becomes unavailable?

### 🧪 Benchmarking Pipeline

```text
        DEFINE OBJECTIVE
               |
               ▼
        DESIGN WORKLOAD
               |
               ▼
       PREPARE ENVIRONMENT
               |
               ▼
         RUN BENCHMARK
               |
               ▼
        COLLECT METRICS
               |
               ▼
        ANALYSE RESULTS
               |
               ▼
        IDENTIFY BOTTLENECK
               |
               ▼
       REPEAT AND VALIDATE
               |
               ▼
       ENGINEERING DECISION
```

### Example

Suppose we want to evaluate Cassandra read performance.

We define:

```text
Database: Apache Cassandra

Operation: Read

Dataset: 100 GB

Replication Factor: 3

Consistency Level: LOCAL_QUORUM

Concurrent Clients: 100

Duration: 10 minutes

Measurement:
- Throughput
- Average latency
- P95 latency
- P99 latency
- CPU utilisation
- Disk utilisation
```

These are benchmark configuration choices, not measured results.

After running the experiment, we collect actual measurements.

### Benchmarking vs Testing vs Profiling

| Concept | Purpose |
|---|---|
| Benchmarking | Quantify performance |
| Load testing | Test expected traffic |
| Stress testing | Find system limits |
| Soak testing | Detect long-running problems |
| Profiling | Identify where resources are consumed |
| Monitoring | Observe system behaviour |
| Capacity testing | Determine sustainable system capacity |

They are related, but not interchangeable.

---

## Chapter 03 — Performance Metrics: The Language of Benchmarking

Before touching any tool, learn the language of performance engineering.

### 3.1 Latency

Latency is the time taken to complete an operation.

Imagine sending a message:

```text
Client sends request
       |
       |  Database processing
       |
Client receives response
```

If the request starts at 10:00:00.000 and completes at 10:00:00.020:

Latency = 20 milliseconds.

```text
Latency = Completion Time - Start Time
```

Common units:

| Unit | Meaning |
|---|---|
| ns | Nanosecond |
| µs | Microsecond |
| ms | Millisecond |
| s | Second |

Conversions:

```text
1 second = 1,000 milliseconds

1 millisecond = 1,000 microseconds

1 microsecond = 1,000 nanoseconds
```

### 3.2 Throughput

Throughput tells us how many operations a system completes within a unit of time.

```text
Throughput = Completed Operations / Time
```

Example:

A database completes 60,000 operations in 10 seconds.

```text
Throughput = 60,000 / 10

           = 6,000 operations/second
```

Common terms:

- RPS: Requests per second.
- QPS: Queries per second.
- TPS: Transactions per second.
- Ops/sec: Operations per second.

⚠️ These are not necessarily equal.

One API request may generate three database queries. One transaction may contain several operations.

Always define exactly what is being counted.

### 3.3 Concurrency

Concurrency means the number of operations or clients active at the same time.

Example:

```text
Client 1 ───── Request A
Client 2 ───── Request B
Client 3 ───── Request C
Client 4 ───── Request D
```

Four clients are simultaneously participating in the workload.

Increasing concurrency can increase throughput, but only until the system reaches a bottleneck.

Beyond that point, latency may increase dramatically.

### 3.4 Resource Utilisation

A database uses multiple resources.

```text
              DATABASE SERVER
                    |
       ┌────────────┼────────────┐
       |            |            |
      CPU         Memory        Disk
       |            |            |
  Processing    Caching       Storage
       |
     Network
       |
  Communication
```

Monitor:

- CPU utilisation.
- Memory consumption.
- Disk capacity.
- Disk IOPS.
- Disk throughput.
- Network throughput.
- JVM heap.
- Garbage collection.
- Thread activity.

A performance report that only shows query latency is incomplete.

---

# 🧩 PART 02 — UNDERSTANDING LATENCY DISTRIBUTIONS

## Chapter 04 — Why Average Latency Can Lie

This is one of the most important concepts in performance engineering.

Suppose ten database requests have these latencies:

```text
2 ms
3 ms
3 ms
4 ms
4 ms
5 ms
5 ms
6 ms
7 ms
100 ms
```

Average:

```text
Average = Sum of all latencies / Number of requests

        = 139 / 10

        = 13.9 ms
```

But notice something interesting.

Nine requests completed within 7 ms.

One request took 100 ms.

The average alone hides the distribution.

### 📊 Percentiles

Percentiles tell us how a latency distribution behaves.

#### P50 — Median Latency

50% of observations are at or below this value.

It represents the middle of the distribution.

#### P95

95% of observations are at or below this value.

Approximately 5% are slower.

#### P99

99% of observations are at or below this value.

Approximately 1% are slower.

#### P99.9

99.9% of observations are at or below this value.

Useful for understanding very slow requests in high-volume systems.

### 🎯 Visual Distribution

```text
Fastest -------------------------------- Slowest

|---------- P50 ----------|--- P95 ---|-- P99 --|

  Most requests are here       Tail latency
```

This diagram is conceptual. Actual percentile positions depend on the measured distribution.

### Example Benchmark Result

The following numbers are hypothetical.

| Metric | Latency |
|---|---:|
| P50 | 4 ms |
| P95 | 12 ms |
| P99 | 45 ms |
| P99.9 | 110 ms |

Interpretation:

- Typical requests are relatively fast.
- Some requests are substantially slower.
- A small fraction of requests experience high latency.

### Why Does Tail Latency Matter?

Imagine an e-commerce checkout.

```text
Payment Service
      |
      ├── Inventory Database
      |
      ├── Customer Database
      |
      ├── Order Database
      |
      └── Payment Gateway
```

If checkout depends on all four operations, one slow dependency can delay the complete request.

This is why distributed systems care deeply about tail latency.

### Common Causes of Tail Latency

- Garbage collection pauses.
- Disk I/O spikes.
- Network congestion.
- Large partitions.
- Hot partitions.
- Compaction activity.
- Cache misses.
- Queueing.
- Retries.
- Node failures.
- Uneven data distribution.

### ⚠️ Important

P99 is not the maximum latency.

P99 does not tell you exactly how slow the slowest request was.

Always inspect the complete latency distribution when the application requires strict latency guarantees.

---

## Chapter 05 — Latency and Throughput Relationship

Latency and throughput are related, but they are not the same thing.

Imagine a highway.

```text
Low traffic:
🚗       🚗       🚗

High traffic:
🚗🚗🚗🚗🚗🚗🚗🚗

Congestion:
🚗🚗🚗🚗🚗🚗🚗🚗🚗🚗
```

Initially, adding vehicles increases the number of vehicles passing through the road.

Eventually, congestion appears.

The same happens with databases.

### Performance Curve

```text
Throughput
   ^
   |                  _________
   |               /
   |            /
   |         /
   |      /
   |_____/
   +--------------------------> Concurrency
```

This is a conceptual curve, not a measured Cassandra performance graph.

At first:

- More clients.
- More active operations.
- Higher throughput.

Eventually:

- CPU becomes saturated.
- Disk queues increase.
- Network becomes congested.
- Requests wait longer.
- Throughput stops increasing.

The system may enter a saturation region.

### The Saturation Point

The saturation point is where additional offered load no longer produces proportional useful throughput.

After saturation:

```text
More traffic
     |
     ▼
More waiting
     |
     ▼
Higher latency
     |
     ▼
Timeouts and retries
     |
     ▼
Potential overload
```

This is why a benchmark should test several concurrency levels instead of just one.

---

## Chapter 06 — Little's Law and Queueing

Little's Law is a foundational concept in queueing theory.

```text
L = λ × W
```

Where:

- L = Average number of items in the system.
- λ = Average arrival rate.
- W = Average time spent in the system.

Example:

A system receives 100 requests per second.

Average time spent in the system is 0.2 seconds.

```text
L = 100 × 0.2

L = 20
```

The average number of requests in the system is 20.

### Visualise It

```text
100 requests/sec
        |
        ▼
  ┌─────────────┐
  │   DATABASE  │
  │             │
  │  20 average │
  │  requests   │
  │  in system  │
  └─────────────┘
        |
        ▼
   Responses
```

This relationship applies to stable systems under the relevant averaging assumptions.

It does not mean that every system will remain stable at any arbitrary arrival rate.

### Why Database Engineers Need It

It helps reason about:

- Concurrent requests.
- Request queues.
- Service time.
- System capacity.
- Latency growth.

---

# 🧩 PART 03 — DESIGNING A FAIR BENCHMARK

## Chapter 07 — Benchmark Design Fundamentals

A benchmark is only useful when its design is meaningful.

Suppose two teams compare database performance.

Team A uses:

```text
Dataset: 10 GB
Replication Factor: 1
Concurrency: 10
```

Team B uses:

```text
Dataset: 500 GB
Replication Factor: 3
Concurrency: 500
```

Can we directly compare their throughput?

No.

The conditions are different.

### Benchmark Fairness Checklist

A reproducible benchmark must document:

| Parameter | Why it matters |
|---|---|
| Hardware | CPU, RAM, disk differences |
| Database version | Behaviour changes between releases |
| JVM version | Affects Cassandra runtime |
| Dataset size | Affects storage and caching |
| Data distribution | Affects partition access |
| Replication factor | Affects storage and network work |
| Consistency level | Affects coordination and responses |
| Query mix | Determines workload behaviour |
| Concurrency | Changes offered load |
| Network | Influences communication latency |
| Cache state | Changes read behaviour |
| Compaction | Can consume resources |
| Duration | Determines whether results are stable |

### The Golden Rule

**Change one major variable at a time when trying to understand its effect.**

For example:

Experiment A:

```text
Concurrency = 50
```

Experiment B:

```text
Concurrency = 100
```

Keep other relevant conditions constant.

This helps isolate the impact of concurrency.

For complex interactions, use a designed experiment that deliberately varies multiple factors.

---

## Chapter 08 — Benchmark Workload Design

A database benchmark needs a workload.

A workload describes what operations are performed and how often.

Imagine a social media application.

Users:

- Read posts.
- Publish posts.
- Like posts.
- Read comments.
- Follow accounts.

A realistic benchmark should represent these operations.

### Example Workload

```text
READ POSTS       60%
CREATE POSTS     15%
READ COMMENTS    15%
ADD LIKES        10%
```

These percentages are illustrative.

### Read-Heavy Workload

```text
READ  = 90%
WRITE = 10%
```

Examples:

- Product catalog.
- Public content feed.
- Read-dominated profile service.

### Write-Heavy Workload

```text
READ  = 10%
WRITE = 90%
```

Examples:

- IoT ingestion.
- Telemetry collection.
- Event capture.

### Mixed Workload

```text
READ  = 60%
WRITE = 40%
```

Examples:

- Social applications.
- Online learning platforms.
- Activity tracking.

### Workload Dimensions

A realistic benchmark should consider:

1. Operation distribution.
2. Request arrival pattern.
3. Key distribution.
4. Data size.
5. Record size.
6. Read/write ratio.
7. Query complexity.
8. Concurrency.
9. Data locality.
10. Data growth.

### Uniform vs Skewed Data Distribution

Uniform distribution:

```text
Key 1 → 10 requests
Key 2 → 10 requests
Key 3 → 10 requests
Key 4 → 10 requests
```

Skewed distribution:

```text
Key 1 → 900 requests
Key 2 → 50 requests
Key 3 → 30 requests
Key 4 → 20 requests
```

The second distribution may create a hot key or hot partition.

A benchmark using only uniform access can hide production problems.

### Dataset Size and Cache Behaviour

Suppose:

```text
RAM = 32 GB
Dataset = 2 GB
```

A large part of the dataset may fit in available memory, depending on the system and cache configuration.

Now suppose:

```text
RAM = 32 GB
Dataset = 500 GB
```

The access pattern may involve substantially more storage I/O.

These are simplified examples.

Actual Cassandra memory behaviour depends on heap, off-heap structures, operating-system page cache, SSTables, indexes and workload.

**Never assume that a small synthetic dataset represents production behaviour.**

---

## Chapter 09 — Benchmark Reproducibility

A benchmark should be repeatable.

If you run the same experiment tomorrow, the results should be explainable.

### Record Everything

Create an experiment record:

```yaml
experiment:
  name: cassandra-read-benchmark
  database: Apache Cassandra
  database_version: "<exact version>"
  jdk_version: "<exact version>"

environment:
  nodes: 3
  replication_factor: 3
  consistency_level: LOCAL_QUORUM
  dataset_size: "<measured size>"

workload:
  operation: read
  concurrency: 100
  duration: 600s

metrics:
  - throughput
  - p50_latency
  - p95_latency
  - p99_latency
  - cpu
  - memory
  - disk_io
  - network_io
```

This is an illustrative configuration template.

Replace placeholders with actual values.

### Benchmark Run Stages

```text
1. Environment preparation
          |
2. Dataset generation
          |
3. Warm-up
          |
4. Measurement
          |
5. Monitoring
          |
6. Result export
          |
7. Repeated experiment
          |
8. Analysis
```

### Warm-Up

Why warm up?

Because the first few moments may involve:

- JVM initialisation.
- JIT compilation.
- Cache population.
- Connection establishment.
- Background activity.

A benchmark should define whether warm-up measurements are excluded.

### Benchmark Duration

Very short benchmarks can produce misleading conclusions.

Longer tests help reveal:

- Compaction interference.
- Memory pressure.
- Garbage collection behaviour.
- Cache changes.
- Queue growth.
- Resource exhaustion.

The correct duration depends on the question being investigated.

---

# 🧩 PART 04 — CASSANDRA BENCHMARKING TOOLS

## Chapter 10 — Cassandra Stress

Cassandra Stress is a workload-generation and benchmarking tool distributed with Apache Cassandra.

It can generate read and write workloads and report performance measurements.

### What Can It Help Measure?

- Write throughput.
- Read throughput.
- Latency.
- Operation distributions.
- Behaviour under different concurrency levels.
- Behaviour with different data models.

### Verify Your Installation

Depending on how Cassandra was installed, the command may be available through its `tools/bin` directory.

```bash
cassandra-stress version
```

If the command is not found, locate the Cassandra installation and inspect its tools directory.

### Example: Write Workload

```bash
cassandra-stress write n=1000000 \
  -rate threads=50
```

This asks the tool to generate one million write operations using the configured thread count.

The actual behaviour depends on tool version and configuration.

### Example: Read Workload

```bash
cassandra-stress read n=1000000 \
  -rate threads=50
```

### Example: Mixed Workload

```bash
cassandra-stress mixed n=1000000 \
  -rate threads=50
```

The default mixed profile should not be assumed to represent your application.

### Custom Profile

A custom YAML profile can describe a schema and workload.

Example structure:

```yaml
keyspace: benchmark
keyspace_definition: |
  CREATE KEYSPACE benchmark
  WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 3
  };

table: users
table_definition: |
  CREATE TABLE users (
    id uuid PRIMARY KEY,
    name text,
    email text,
    created_at timestamp
  );

columnspec:
  - name: id
    size: fixed(16)

insert:
  partitions: fixed(1)
  select: fixed(1)/1

queries:
  read_by_id:
    cql: SELECT * FROM users WHERE id = ?
    fields: samerow
```

This is a learning example. Validate the complete profile against the Cassandra Stress version you actually use.

For a production-like multi-datacenter setup, prefer NetworkTopologyStrategy with DC names matching the real topology.

### Benchmark Experiment

Try these concurrency levels:

```text
10
25
50
100
200
```

Record:

- Operations per second.
- Mean latency.
- P95 latency.
- P99 latency.
- Errors.
- CPU.
- Disk activity.

Do not assume that the highest concurrency value produces the best performance.

---

## Chapter 11 — YCSB: Yahoo! Cloud Serving Benchmark

YCSB is a popular framework for evaluating cloud-serving and database systems.

It provides standardised workload patterns and a framework for comparing systems.

### Why Use YCSB?

Because different databases can be evaluated using similar workload definitions.

However, similar workload definitions do not automatically make results fair.

You must control:

- Database configuration.
- Hardware.
- Client resources.
- Data volume.
- Replication.
- Consistency.
- Driver settings.
- Query implementation.
- Cache state.

### YCSB Workload Types

Common workload profiles include:

| Workload | Read | Update | Main purpose |
|---|---:|---:|---|
| A | 50% | 50% | Read/update mix |
| B | 95% | 5% | Read-heavy |
| C | 100% | 0% | Read-only |
| D | 95% | 5% | Read-latest pattern |
| E | Scan-heavy | Insert-heavy | Range-oriented workload |
| F | 50% | 50% | Read-modify-write |

These percentages describe common YCSB core workload definitions. Consult the exact YCSB version and workload files before using them.

### Conceptual Example

```text
YCSB Workload A

Read  ───────── 50%
Update ───────── 50%
```

### Typical YCSB Workflow

```text
Install YCSB
     |
     ▼
Configure Database Binding
     |
     ▼
Load Dataset
     |
     ▼
Select Workload
     |
     ▼
Run Benchmark
     |
     ▼
Collect Results
     |
     ▼
Analyse Latency and Throughput
```

### Example Command Structure

A typical YCSB execution pattern is:

```bash
./bin/ycsb load cassandra-cql \
  -P workloads/workloada \
  -p hosts=127.0.0.1
```

Then:

```bash
./bin/ycsb run cassandra-cql \
  -P workloads/workloada \
  -p hosts=127.0.0.1
```

⚠️ The binding name and parameters must match the YCSB version and installed Cassandra binding.

Do not assume that every YCSB distribution contains the same connector.

### YCSB vs Cassandra Stress

| Feature | Cassandra Stress | YCSB |
|---|---|---|
| Main purpose | Cassandra workload benchmarking | General database benchmarking framework |
| Workloads | Cassandra-oriented profiles | Standardised workload families |
| Database integration | Native Cassandra tool | Database-specific bindings |
| Customisation | Stress profiles | Workload and binding configuration |
| Cross-database studies | Less general | Commonly used |

Neither tool automatically produces a scientifically fair comparison.

---

## Chapter 12 — Apache JMeter and Application-Level Benchmarking

Database-level benchmarking and application-level benchmarking answer different questions.

Cassandra Stress may tell you how Cassandra behaves under a generated workload.

JMeter can help test an application API that uses Cassandra.

Example:

```text
User
 |
 ▼
API Gateway
 |
 ▼
Application Backend
 |
 ▼
Cassandra
```

If an API is slow, the database may not be the only cause.

Possible bottlenecks:

- API processing.
- Authentication.
- Connection pools.
- Serialisation.
- Network.
- Database.
- External services.

### Two Benchmark Perspectives

**Database-level benchmark**

```text
Benchmark Client → Cassandra
```

**Application-level benchmark**

```text
Load Generator
      |
      ▼
Application API
      |
      ▼
Cassandra
```

Use both when evaluating a real application.

---

# 🧩 PART 05 — CASSANDRA PERFORMANCE BOTTLENECKS

## Chapter 13 — Understanding the Database Bottleneck

A bottleneck is a component that restricts the performance of the complete system.

Imagine a water pipeline.

```text
Large Pipe
    |
    ▼
Small Pipe
    |
    ▼
Large Pipe
```

The small pipe limits the flow.

In a database:

```text
Client
  |
  ▼
Network
  |
  ▼
Coordinator
  |
  ▼
Replica Nodes
  |
  ▼
Storage
```

Any component can become the limiting factor.

### 13.1 CPU Bottleneck

Possible symptoms:

- High CPU utilisation.
- Increasing latency.
- Reduced throughput growth.
- Heavy processing or garbage collection.

Potential causes:

- Too much concurrent work.
- Expensive queries.
- Compression overhead.
- Encryption overhead.
- Compaction.
- Excessive garbage collection.

### 13.2 Memory Bottleneck

Possible symptoms:

- Frequent garbage collection.
- Memory pressure.
- Reduced cache effectiveness.
- Increased page faults.
- Process instability.

Investigate:

- JVM heap.
- Off-heap memory.
- Memtables.
- Bloom filters.
- Index summaries.
- Operating-system page cache.

Do not confuse Cassandra JVM heap with total process memory.

### 13.3 Disk Bottleneck

Possible symptoms:

- High I/O wait.
- Increasing disk latency.
- Disk queues.
- Slow compaction.
- Reduced throughput.

Investigate:

- Disk latency.
- Read/write IOPS.
- Sequential throughput.
- Disk queue depth.
- Storage saturation.

### 13.4 Network Bottleneck

Possible symptoms:

- Network utilisation near available capacity.
- Increased inter-node latency.
- Request timeouts.
- High retransmission activity.

Investigate:

- Bandwidth.
- Packet loss.
- Latency.
- Network congestion.
- Cross-datacenter traffic.

### 13.5 JVM Bottleneck

Cassandra runs on the JVM.

Important areas:

- Garbage collection.
- Heap sizing.
- Allocation rate.
- Thread scheduling.
- JIT compilation.
- Pause times.

A database may have sufficient CPU and disk resources but still experience latency spikes due to runtime behaviour.

---

## Chapter 14 — Cassandra Read and Write Performance

Let's understand why read and write benchmarks can behave differently.

### Cassandra Write Path

```text
Client
  |
  ▼
Coordinator
  |
  ▼
Replica Nodes
  |
  ├── Commit Log
  |
  └── Memtable
        |
        ▼
      Flush
        |
        ▼
      SSTable
```

Cassandra uses an LSM-tree-oriented storage design.

Writes are generally appended to the commit log and applied to memtables before being flushed into SSTables.

This design can provide efficient write behaviour, but it does not mean writes have zero cost.

Write performance is influenced by:

- Replication.
- Consistency level.
- Network.
- Commit-log configuration.
- Memtable activity.
- Flush activity.
- Disk performance.
- Compaction.
- Data model.

### Cassandra Read Path

```text
Client
  |
  ▼
Coordinator
  |
  ▼
Replica Nodes
  |
  ├── Memtable
  |
  └── SSTables
        |
        ├── Bloom Filter
        ├── Index Structures
        └── Data Files
  |
  ▼
Result
```

Read performance is influenced by:

- Partition design.
- Number of SSTables consulted.
- Bloom filter effectiveness.
- Cache behaviour.
- Compaction strategy.
- Disk access.
- Consistency level.
- Replica coordination.

### Why Can Reads Become Slow?

Imagine the same partition has data across many SSTables.

The database may need to examine multiple storage files to reconstruct the requested result.

This can increase read work.

Compaction helps reorganise SSTables, but compaction itself consumes resources.

Therefore, benchmark results should include background storage activity.

---

## Chapter 15 — Compaction and Benchmark Performance

Compaction is the process of merging SSTables.

Imagine having multiple notebooks:

```text
Notebook A: Records 1–100
Notebook B: Records 50–150
Notebook C: Records 100–200
```

Compaction reorganises overlapping storage data into new SSTables and removes obsolete data when safe.

### Why Compaction Matters

It can influence:

- Read amplification.
- Write amplification.
- Disk I/O.
- CPU.
- Space amplification.
- Tombstone handling.
- Latency.

### Compaction Strategies

| Strategy | Typical use case |
|---|---|
| STCS | Size-tiered workloads |
| LCS | Read-oriented workloads where lower overlap can help |
| TWCS | Time-series and time-window-oriented workloads |
| UCS | Unified strategy in supported Cassandra versions |

Selection depends on workload, Cassandra version and operational requirements.

### Benchmark Experiment

Run an experiment:

1. Measure baseline performance.
2. Introduce a realistic write workload.
3. Observe compaction activity.
4. Measure read latency during compaction.
5. Compare throughput and latency.
6. Repeat under equivalent conditions.

Do not conclude that compaction is harmful merely because it consumes resources.

Compaction is essential storage maintenance.

The goal is to understand its cost and choose an appropriate strategy.

---

## Chapter 16 — Partition Design and Performance

Bad partition design can destroy performance.

Imagine a table where millions of records are stored under one partition key.

```text
Partition A
│
├── Record 1
├── Record 2
├── Record 3
├── ...
└── Record 10,000,000
```

Potential problems:

- Large partitions.
- Uneven distribution.
- Hot partitions.
- Excessive request work.
- Operational difficulties.

### Hot Partition

A hot partition receives disproportionately high traffic.

```text
Partition A → 90,000 requests
Partition B → 5,000 requests
Partition C → 3,000 requests
Partition D → 2,000 requests
```

The system may struggle even if average cluster traffic looks reasonable.

### Benchmarking Hot Partitions

Create two experiments.

**Experiment A: Uniform access**

```text
Keys are selected uniformly.
```

**Experiment B: Skewed access**

```text
A small number of keys receive most requests.
```

Compare:

- Throughput.
- P95 latency.
- P99 latency.
- Coordinator CPU.
- Replica CPU.
- Network traffic.

This reveals whether the data model handles uneven demand.

---

# 🧩 PART 06 — LOAD, STRESS, SOAK AND FAILURE TESTING

## Chapter 17 — Load Testing

Load testing checks system behaviour under expected traffic.

Example:

```text
Expected production load:

2,000 operations/sec
```

We test the system at approximately that target, using a realistic workload.

Questions:

- Does latency remain within the target?
- Are requests failing?
- Is CPU stable?
- Does the system maintain throughput?
- Is there sufficient capacity headroom?

---

## Chapter 18 — Stress Testing

Stress testing deliberately pushes the system beyond expected operating conditions.

```text
1,000 ops/sec
      |
2,000 ops/sec
      |
4,000 ops/sec
      |
8,000 ops/sec
      |
16,000 ops/sec
```

These are hypothetical test stages.

The objective is to find:

- Saturation point.
- Failure threshold.
- Latency explosion.
- Resource exhaustion.
- Error behaviour.

Perform stress testing only in an approved environment.

---

## Chapter 19 — Soak Testing

Soak testing runs a workload for an extended duration.

Why?

Some issues only appear over time.

Examples:

- Memory leaks.
- Increasing garbage collection pressure.
- Compaction backlog.
- Disk exhaustion.
- Growing latency.
- Resource leaks.

```text
Time
 |
 |  ─────────────────────────────
 |  Stable workload
 |
 +-------------------------------->
```

A short benchmark cannot reliably reveal every long-running problem.

---

## Chapter 20 — Failure Testing

Distributed databases must be evaluated under failure.

Possible scenarios:

- A node becomes unavailable.
- Network connectivity is interrupted.
- A node restarts.
- A replica becomes slow.
- A datacenter becomes unavailable.

### Example Experiment

```text
Normal cluster
      |
      ▼
Run baseline workload
      |
      ▼
Make one test node unavailable
      |
      ▼
Observe cluster behaviour
      |
      ▼
Restore node
      |
      ▼
Observe recovery and repair
```

Measure:

- Successful operations.
- Failed operations.
- Timeout rate.
- Latency.
- Throughput.
- Recovery time.
- Data consistency.

⚠️ Failure tests must be performed only in a disposable or explicitly approved environment.

Do not experiment with production nodes without a controlled operational plan.

### Availability Is Not Just Node Count

A cluster with multiple nodes can still become unavailable to an operation if the required replicas cannot satisfy its consistency level.

The result depends on:

- Replication factor.
- Replica placement.
- Failure pattern.
- Consistency level.
- Datacenter topology.
- Network connectivity.

---

# 🧩 PART 07 — MONITORING AND OBSERVABILITY

## Chapter 21 — Monitoring Cassandra During Benchmarks

Benchmarking without monitoring is like driving a car with your eyes closed. 😭

You know the car is moving, but you do not know what is happening inside.

Monitor both client-side and server-side behaviour.

### Client-Side Metrics

- Request latency.
- Throughput.
- Error count.
- Timeout count.
- Connection count.
- Client CPU.
- Client memory.

### Server-Side Metrics

- CPU.
- Memory.
- JVM heap.
- Garbage collection.
- Disk I/O.
- Network.
- Compaction.
- Pending tasks.
- Read/write latency.
- Dropped messages.

### Useful Monitoring Tools

| Tool | Purpose |
|---|---|
| Prometheus | Metrics collection |
| Grafana | Metrics visualisation |
| JMX | JVM and Cassandra management metrics |
| nodetool | Cassandra operational inspection |
| Linux tools | OS-level resource inspection |
| JFR | JVM profiling and diagnostics |
| async-profiler | CPU and allocation profiling |

### Cassandra nodetool Commands

Inspect cluster status:

```bash
nodetool status
```

Inspect table statistics:

```bash
nodetool tablestats
```

Inspect compaction:

```bash
nodetool compactionstats
```

Inspect thread pools:

```bash
nodetool tpstats
```

Inspect information about the node:

```bash
nodetool info
```

Inspect JVM-related information where supported:

```bash
nodetool gcstats
```

Available output and metric names vary by Cassandra version.

### Linux Monitoring

CPU and process:

```bash
top
```

Memory:

```bash
free -h
```

Disk activity:

```bash
iostat -xz 1
```

Network:

```bash
sar -n DEV 1
```

Disk usage:

```bash
df -h
```

Process details:

```bash
ps aux
```

Some commands require the `sysstat` package.

---

## Chapter 22 — Prometheus and Grafana Observability

Prometheus collects time-series metrics.

Grafana visualises them.

```text
Cassandra Nodes
      |
      ▼
Metrics Exporter
      |
      ▼
Prometheus
      |
      ▼
Grafana Dashboard
      |
      ▼
Performance Analysis
```

A Cassandra monitoring setup may use JMX-based metrics exporters.

### Useful Dashboard Panels

Create panels for:

1. Read throughput.
2. Write throughput.
3. Read latency.
4. Write latency.
5. CPU utilisation.
6. JVM heap.
7. Garbage collection pauses.
8. Disk utilisation.
9. Network traffic.
10. Compaction activity.
11. Pending tasks.
12. Error and timeout counts.

### What Does a Good Dashboard Answer?

Not merely:

> "Is the system running?"

It should answer:

- Is latency increasing?
- Is throughput saturated?
- Is compaction falling behind?
- Is one node behaving differently?
- Is the cluster unevenly loaded?
- Are timeouts increasing?
- Is memory pressure growing?

---

# 🧩 PART 08 — ADVANCED PERFORMANCE ENGINEERING

## Chapter 23 — Coordinated Omission

This is an important benchmarking trap.

Imagine a load generator that sends the next request only after the previous one finishes.

If a request takes one second, the generator may stop sending requests during that second.

The benchmark does not account properly for the requests that would have arrived during the delay.

This can make the latency distribution look better than the actual user experience.

This problem is called **coordinated omission**.

### Visual Example

```text
Expected arrivals:

R1  R2  R3  R4  R5  R6
|   |   |   |   |   |

Slow response:

R1 ---------------------->

Naive closed-loop generator:

R1 ----------------------> R2
```

The generator may underrepresent the delay that real users would experience.

### Why It Matters

A benchmark must model the intended traffic pattern.

Two common approaches:

**Closed-loop workload**

The next operation depends on completion of previous operations.

**Open-loop workload**

Requests are scheduled independently of previous completion.

Neither is universally correct.

Choose based on the real application arrival pattern.

Use a measurement tool that correctly accounts for scheduled request delays when open-loop latency is important.

---

## Chapter 24 — Read Amplification, Write Amplification and Space Amplification

These concepts help explain storage performance.

### Read Amplification

The system performs more read work than the logical request might suggest.

Example:

A single logical read requires consulting multiple SSTables.

### Write Amplification

The physical amount of data written can exceed the logical amount written by the application.

Example:

Compaction rewrites existing SSTable data.

### Space Amplification

The physical storage occupied can exceed the logical live dataset size.

Possible reasons:

- Multiple SSTables.
- Tombstones.
- Temporary compaction files.
- Snapshots.
- Replication.
- Index structures.

### The Three Amplifications

```text
           STORAGE ENGINE
                 |
      ┌──────────┼──────────┐
      |          |          |
     READ       WRITE      SPACE
      |          |          |
  Extra read  Extra write  Extra space
     work        work       consumed
```

These concepts help explain why logical application traffic does not directly reveal physical storage cost.

---

## Chapter 25 — Benchmarking Replication and Consistency

Cassandra distributes data across replicas.

Therefore, replication and consistency settings influence benchmark behaviour.

Consider:

```text
Replication Factor = 3
```

A write may need acknowledgements according to the selected consistency level.

### Experiment Design

Compare:

```text
LOCAL_ONE
LOCAL_QUORUM
```

For a multi-replica local datacenter.

Measure:

- Write throughput.
- Write latency.
- Read latency.
- Timeout rate.
- Availability under a controlled failure.

### Important Distinction

Consistency levels define the acknowledgement or response requirements for operations.

They are not universal guarantees of serialisable transactions.

Results depend on replica placement, topology, operation type and concurrent writes.

Use equivalent consistency settings when comparing systems or configurations.

---

## Chapter 26 — Benchmarking Cluster Scalability

Scalability asks:

> What happens when we add resources?

Imagine:

```text
Cluster A: 3 Nodes

Cluster B: 6 Nodes

Cluster C: 9 Nodes
```

A useful experiment measures whether additional nodes improve the required workload.

### Horizontal Scaling

```text
       3 Nodes
          |
          ▼
       6 Nodes
          |
          ▼
       9 Nodes
```

Measure:

- Throughput.
- Latency.
- CPU per node.
- Network traffic.
- Data distribution.
- Compaction.
- Rebalancing impact.

### Linear Scalability

If resources double and throughput approximately doubles under comparable conditions, that suggests near-linear scaling for that workload and range.

But distributed systems rarely guarantee perfect linear scaling.

Potential limits:

- Network.
- Coordination.
- Hot partitions.
- Uneven distribution.
- Client bottlenecks.
- Storage.
- Background work.

### Important Experiment

Do not compare a three-node cluster and a six-node cluster without considering:

- Data redistribution.
- Warm-up.
- Dataset placement.
- Replication.
- Hardware equivalence.
- Client generator capacity.

---

## Chapter 27 — Benchmarking Multi-Datacenter Cassandra

Multi-datacenter deployments introduce additional variables.

```text
            Application
                 |
          ┌──────┴──────┐
          |             |
         DC1           DC2
          |             |
      Cassandra     Cassandra
       Replicas      Replicas
```

Measure:

- Local read latency.
- Local write latency.
- Cross-DC traffic.
- Replication behaviour.
- Network delay.
- Failure behaviour.
- Recovery.

### Questions to Investigate

1. Does the application use LOCAL_QUORUM?
2. Does it need cross-DC acknowledgements?
3. How much inter-DC traffic is generated?
4. What happens when a remote DC becomes unavailable?
5. Is data distribution balanced?
6. What is the recovery behaviour?

Use real network characteristics or a clearly documented simulation.

A benchmark run on one local machine does not reproduce real geographic network conditions.

---

# 🧩 PART 09 — ANALYSING AND INTERPRETING RESULTS

## Chapter 28 — How to Read Benchmark Results

Suppose you run two experiments.

The following dataset is hypothetical.

| Metric | Experiment A | Experiment B |
|---|---:|---:|
| Throughput | 5,000 ops/sec | 7,000 ops/sec |
| P50 | 4 ms | 5 ms |
| P95 | 10 ms | 20 ms |
| P99 | 18 ms | 70 ms |
| CPU | 55% | 85% |

Which experiment is better?

It depends on the objective.

Experiment B provides higher throughput.

But its tail latency is much worse.

If the application needs low P99 latency, Experiment A may be preferable.

If the application prioritises maximum throughput and can tolerate the latency, Experiment B may be acceptable.

**Performance decisions require service objectives, not one impressive number.**

---

## Chapter 29 — Throughput vs Latency Trade-Off

```text
                PERFORMANCE
                    |
          ┌─────────┴─────────┐
          |                   |
       THROUGHPUT           LATENCY
          |                   |
   More work completed    Faster response
          |                   |
          └─────────┬─────────┘
                    |
              APPLICATION
              REQUIREMENTS
```

A system can improve throughput while making individual requests slower.

This is why benchmark reports should always present multiple metrics.

### Questions to Ask

- Did throughput improve?
- Did P99 worsen?
- Did errors increase?
- Did CPU reach saturation?
- Did disk queues grow?
- Did one node become overloaded?
- Did the workload remain realistic?

---

## Chapter 30 — Detecting Benchmark Errors

Sometimes the benchmark itself becomes the bottleneck.

Imagine:

```text
Benchmark Client
      |
      ▼
 Client CPU at 100%
      |
      ▼
 Cassandra receives less traffic
```

You might incorrectly conclude that Cassandra has reached its performance limit.

### Client-Side Bottlenecks

- Insufficient CPU.
- Memory pressure.
- Network saturation.
- Connection limitations.
- Poorly configured thread pools.
- Driver overhead.

### Other Benchmark Mistakes

1. Dataset too small.
2. Unrealistic access pattern.
3. Different replication settings.
4. Inconsistent hardware.
5. No warm-up.
6. No repeated experiments.
7. Only average latency reported.
8. Background compaction ignored.
9. Client resources not monitored.
10. Version differences ignored.

A good benchmark validates both the database and the measurement system.

---

## Chapter 31 — Statistical Thinking for Benchmarking

A benchmark result is an observation, not an absolute truth.

Repeated experiments can vary due to:

- OS scheduling.
- Network conditions.
- JVM behaviour.
- Background tasks.
- Cache state.
- Storage variation.

### Repeat Experiments

Example:

```text
Run 1: 5,100 ops/sec
Run 2: 5,050 ops/sec
Run 3: 5,180 ops/sec
Run 4: 5,090 ops/sec
```

These are illustrative measurements.

Record:

- Number of runs.
- Median result.
- Variability.
- Test duration.
- Environmental differences.

### Median vs Mean

Mean is the arithmetic average.

Median is the middle observation after sorting.

Median can be useful when a few unusual benchmark runs distort the average.

### Confidence and Interpretation

For serious performance research, consider:

- Variance.
- Standard deviation.
- Confidence intervals.
- Sample size.
- Outlier policy.
- Measurement bias.

Do not remove an unusual run merely because it makes the results look worse.

Investigate why it was unusual.

---

# 🧩 PART 10 — SERVICE OBJECTIVES AND PERFORMANCE ACCEPTANCE

## Chapter 32 — SLI, SLO and SLA

These concepts connect benchmark engineering to production requirements.

### SLI — Service Level Indicator

A measured property of the service.

Examples:

- Request latency.
- Availability.
- Error rate.
- Successful request percentage.

### SLO — Service Level Objective

A target for an SLI.

Example:

```text
99% of requests should complete
within the defined latency objective.
```

The exact threshold must come from product requirements.

### SLA — Service Level Agreement

A formal agreement that may define service commitments and consequences.

### Relationship

```text
SLI = What we measure

SLO = What we aim to achieve

SLA = What we formally commit to
```

### Benchmark Acceptance Criteria

A benchmark can be judged against:

- Minimum throughput.
- Maximum P95 latency.
- Maximum P99 latency.
- Maximum error rate.
- CPU headroom.
- Storage headroom.
- Failure recovery objectives.

Do not choose arbitrary thresholds simply to make a benchmark pass.

They should be derived from business and application requirements.

---

# 🧪 PART 11 — PRACTICAL LABORATORY

## Lab 01 — Cassandra Benchmark Environment Audit

### Objective

Understand the environment before running performance tests.

### Tasks

Record:

```text
Cassandra version:
JDK version:
Operating system:
CPU:
RAM:
Storage:
Network:
Node count:
Replication factor:
Datacenter topology:
```

### Commands

```bash
nodetool status
nodetool info
nodetool tablestats
```

### Deliverable

`environment-audit.md`

---

## Lab 02 — Baseline Write Benchmark

### Objective

Measure write behaviour.

Run an appropriate write workload in a disposable environment.

Example:

```bash
cassandra-stress write n=1000000 \
  -rate threads=25
```

Record:

- Throughput.
- Latency.
- Errors.
- CPU.
- Disk activity.

Repeat with different concurrency values.

Deliverable:

`write-benchmark-results.csv`

---

## Lab 03 — Read Benchmark

### Objective

Measure read performance.

Example:

```bash
cassandra-stress read n=1000000 \
  -rate threads=25
```

Compare results with the write experiment.

Deliverable:

`read-benchmark-results.csv`

---

## Lab 04 — Concurrency Experiment

Run experiments using:

```text
10 threads
25 threads
50 threads
100 threads
200 threads
```

Create a comparison table.

| Threads | Throughput | P95 | P99 | CPU |
|---:|---:|---:|---:|---:|
| 10 | Measure | Measure | Measure | Measure |
| 25 | Measure | Measure | Measure | Measure |
| 50 | Measure | Measure | Measure | Measure |
| 100 | Measure | Measure | Measure | Measure |
| 200 | Measure | Measure | Measure | Measure |

Do not fill this table with invented values.

---

## Lab 05 — Hot Partition Investigation

### Objective

Understand how skewed access affects Cassandra.

Steps:

1. Design a uniformly distributed workload.
2. Run the workload.
3. Record latency and throughput.
4. Create a skewed workload.
5. Repeat the benchmark.
6. Compare results.
7. Identify potential hot partitions.

Deliverable:

`hot-partition-analysis.md`

---

## Lab 06 — Compaction Impact Experiment

### Objective

Observe the relationship between compaction and performance.

Steps:

1. Prepare a realistic dataset.
2. Run a read/write workload.
3. Observe compaction statistics.
4. Collect read and write latency.
5. Compare measurements across equivalent conditions.
6. Document the effect.

Useful command:

```bash
nodetool compactionstats
```

Deliverable:

`compaction-performance-study.md`

---

## Lab 07 — Monitoring Dashboard

### Objective

Create a Cassandra monitoring dashboard.

Include:

- CPU.
- Memory.
- JVM.
- Garbage collection.
- Read latency.
- Write latency.
- Throughput.
- Compaction.
- Disk.
- Network.

Deliverable:

`cassandra-performance-dashboard`

---

## Lab 08 — Load and Stress Testing

### Objective

Find the saturation region.

Run gradually increasing workloads.

```text
Low Load
   |
   ▼
Medium Load
   |
   ▼
High Load
   |
   ▼
Stress Load
```

Record the point where:

- Throughput stops increasing proportionally.
- Latency increases sharply.
- Errors appear.
- Resources approach saturation.

Deliverable:

`load-stress-analysis.md`

---

## Lab 09 — Soak Testing

### Objective

Understand long-running system behaviour.

Run a stable workload for an extended period in an approved environment.

Monitor:

- Memory.
- Garbage collection.
- Compaction.
- Disk.
- Latency.
- Throughput.

Deliverable:

`soak-test-report.md`

---

## Lab 10 — Controlled Node Failure

### Objective

Study performance during a node failure.

Only use a disposable cluster.

Steps:

1. Record baseline performance.
2. Introduce a controlled node outage.
3. Continue the workload.
4. Observe request success and latency.
5. Restore the node.
6. Observe recovery.
7. Document the result.

Deliverable:

`failure-benchmark-report.md`

---

## Lab 11 — YCSB Workload Comparison

### Objective

Evaluate multiple workload patterns.

Compare:

- Workload A.
- Workload B.
- Workload C.

Record:

- Throughput.
- P50.
- P95.
- P99.
- Errors.
- Resource utilisation.

Deliverable:

`ycsb-workload-comparison.md`

---

## Lab 12 — Reproducible Benchmark Framework

### Objective

Build a small framework to organise experiments.

Features:

- Experiment configuration.
- Workload metadata.
- Run identification.
- Results storage.
- Metrics aggregation.
- Comparison reports.
- Environment documentation.

Deliverable:

`benchmark-framework/`

---

# 🏗️ PART 12 — CAPSTONE PROJECT

# Performance Observatory — Distributed Database Benchmark and Decision Platform

## Project Vision

Build a platform that helps engineers understand database performance using benchmark data.

The platform should not simply show numbers.

It should help answer:

- Which workload performs better?
- Where is the bottleneck?
- How does latency change with concurrency?
- Is performance stable?
- Which configuration meets the SLO?
- What evidence supports the architecture decision?

### System Architecture

```text
            BENCHMARK TOOLS
                   |
          ┌────────┼────────┐
          |        |        |
      Cassandra   YCSB    JMeter
       Stress
          |        |        |
          └────────┼────────┘
                   |
                   ▼
            RESULT COLLECTOR
                   |
                   ▼
            METRICS STORAGE
                   |
                   ▼
           ANALYSIS ENGINE
                   |
           ┌───────┴───────┐
           |               |
       PERFORMANCE      BOTTLENECK
        ANALYSIS         ANALYSIS
           |               |
           └───────┬───────┘
                   |
                   ▼
             DASHBOARD
                   |
                   ▼
          DECISION REPORT
```

## Suggested Technology Stack

| Layer | Technology |
|---|---|
| Backend | Python + FastAPI |
| Frontend | React + TypeScript |
| Database | PostgreSQL or SQLite for benchmark metadata |
| Metrics | Prometheus |
| Visualisation | Grafana or custom charts |
| Benchmarking | Cassandra Stress and YCSB |
| Analysis | Python |
| Testing | Pytest |
| Deployment | Docker |

This platform can store benchmark metadata and results separately from the Cassandra cluster being evaluated.

### Project Folder Structure

```text
performance-observatory/
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── models/
│   │   ├── services/
│   │   ├── analysis/
│   │   └── main.py
│   │
│   └── tests/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── charts/
│   │   └── services/
│
├── benchmark/
│   ├── cassandra-stress/
│   ├── ycsb/
│   ├── profiles/
│   └── scripts/
│
├── datasets/
│
├── reports/
│
├── monitoring/
│
├── docs/
│
└── README.md
```

### Core Features

#### Feature 01 — Experiment Management

Create and track benchmark experiments.

#### Feature 02 — Result Import

Import benchmark result files.

#### Feature 03 — Latency Analysis

Visualise:

- P50.
- P95.
- P99.
- P99.9.

#### Feature 04 — Throughput Analysis

Compare throughput across experiments.

#### Feature 05 — Resource Analysis

Track:

- CPU.
- Memory.
- Disk.
- Network.

#### Feature 06 — Bottleneck Detection

Identify suspicious patterns using documented rules.

Example:

```text
High CPU
+
Increasing P99
+
Flat Throughput
=
Possible CPU Saturation
```

This is a diagnostic hypothesis, not proof.

The platform should request supporting metrics before declaring a bottleneck.

#### Feature 07 — Benchmark Comparison

Compare configurations under documented conditions.

#### Feature 08 — Decision Reports

Generate reports containing:

- Objective.
- Environment.
- Workload.
- Methodology.
- Measurements.
- Limitations.
- Conclusion.

### Advanced Extensions

1. Automated benchmark scheduling.
2. Regression detection.
3. Historical performance comparison.
4. Workload replay.
5. Multi-node comparison.
6. Statistical analysis.
7. Anomaly detection.
8. Benchmark reproducibility validation.
9. Cost-performance analysis.
10. Architecture recommendation support.

### Capstone Acceptance Criteria

The project is complete when:

- Experiments can be created and documented.
- Results can be imported.
- Latency percentiles can be analysed.
- Throughput can be compared.
- Resource metrics can be visualised.
- Benchmark conditions are recorded.
- Reports distinguish measured values from estimates.
- Automated tests validate analysis logic.
- Documentation explains limitations.

---

# 🏢 PART 13 — INDUSTRY CASE STUDIES

## Case Study 01 — Social Media Feed

### Problem

Millions of users access feeds.

The application experiences:

- High read traffic.
- Uneven popularity.
- Bursty access.
- Hot accounts.

### Benchmark Strategy

Test:

- Read-heavy workloads.
- Skewed key distributions.
- Concurrent feed access.
- P95 and P99 latency.
- Partition distribution.

### Engineering Lesson

A benchmark with only uniformly distributed user IDs may fail to represent popular accounts.

---

## Case Study 02 — IoT Platform

### Problem

Thousands of devices continuously generate telemetry.

### Workload

```text
Devices
   |
   ▼
Continuous Events
   |
   ▼
Cassandra Writes
```

### Benchmark Strategy

Test:

- High write throughput.
- Time-series data.
- TTL behaviour.
- Compaction.
- Storage growth.
- Disk throughput.

### Engineering Lesson

A write benchmark should also investigate the long-term storage consequences of the workload.

---

## Case Study 03 — Banking Application

### Problem

A financial application needs predictable latency and correctness.

### Benchmark Strategy

Test:

- Read latency.
- Write latency.
- Consistency requirements.
- Failure behaviour.
- Recovery.
- Application-level latency.

### Engineering Lesson

High throughput does not automatically mean that a system satisfies financial correctness requirements.

Performance must be evaluated alongside data correctness and business rules.

---

## Case Study 04 — E-Commerce Platform

### Problem

Traffic increases dramatically during major sales.

### Benchmark Strategy

Test:

- Burst traffic.
- Mixed reads and writes.
- Hot products.
- Concurrent requests.
- P99 latency.
- Recovery after overload.

### Engineering Lesson

Average daily traffic is not a sufficient basis for peak capacity planning.

---

## Case Study 05 — Online Learning Platform

### Problem

Students access lessons, quizzes and course material simultaneously.

### Benchmark Strategy

Test:

- Read-heavy lesson access.
- Concurrent quiz submissions.
- Mixed workloads.
- Peak-hour traffic.
- API-level latency.

### Engineering Lesson

The database benchmark should represent the application request path, not merely isolated database operations.

---

# 🎓 PART 14 — INTERVIEW PREPARATION

## Beginner Questions

### Q1. What is database benchmarking?

Benchmarking is the controlled measurement of database performance under a defined workload.

### Q2. What is latency?

Latency is the time taken to complete an operation.

### Q3. What is throughput?

Throughput is the number of completed operations per unit of time.

### Q4. What is concurrency?

Concurrency is the number of operations or clients active at the same time.

### Q5. What is a bottleneck?

A bottleneck is a resource or component that restricts overall system performance.

### Q6. Why is average latency insufficient?

Because a small number of very slow requests can be hidden by the average.

### Q7. What is P99 latency?

The latency value at or below which approximately 99% of observations fall.

### Q8. What is load testing?

Testing system behaviour under expected or specified traffic.

### Q9. What is stress testing?

Testing system behaviour beyond normal expected operating conditions.

### Q10. What is soak testing?

Testing system behaviour over an extended period.

## Intermediate Questions

### Q11. What is the difference between RPS and QPS?

RPS counts requests per second, while QPS counts queries per second. One request may generate multiple queries.

### Q12. Why can increasing concurrency increase latency?

Because additional requests can create queueing and resource contention.

### Q13. What is tail latency?

The slower end of a latency distribution, commonly studied using high percentiles such as P95 and P99.

### Q14. Why is benchmark warm-up important?

It helps reduce distortion from initialisation, JIT compilation, connection establishment and cache population.

### Q15. What is a hot partition?

A partition that receives disproportionately high traffic.

### Q16. Why monitor the benchmark client?

The client may become a bottleneck and prevent the database from receiving the intended workload.

### Q17. What is coordinated omission?

A measurement problem where a load generator fails to account for requests that should have arrived during a slow response.

### Q18. Why does compaction affect performance?

It consumes CPU, disk I/O and storage resources while reorganising SSTables.

### Q19. What is read amplification?

Additional physical read work required to satisfy a logical read.

### Q20. What is write amplification?

Additional physical write work beyond the application's logical writes.

## Advanced Questions

### Q21. How would you design a fair Cassandra benchmark?

Control hardware, Cassandra version, JDK, data model, dataset, replication, consistency, workload, concurrency, network, warm-up and duration.

### Q22. How would you identify a CPU bottleneck?

Correlate CPU utilisation, throughput, latency, queueing and profiling evidence.

### Q23. How would you investigate P99 latency spikes?

Inspect workload distribution, node-level metrics, GC, disk I/O, network, compaction, hot partitions and request retries.

### Q24. Why is a uniform workload sometimes misleading?

It may hide hot keys, skewed partitions and real-world traffic concentration.

### Q25. How would you test Cassandra scalability?

Benchmark equivalent workloads across cluster sizes while controlling hardware, topology, data distribution and client capacity.

### Q26. Why can two YCSB results be incomparable?

Because database versions, hardware, binding implementations, configuration and workload execution may differ.

### Q27. How do consistency levels affect benchmark results?

They influence replica acknowledgement and response requirements, which can affect latency, throughput and availability behaviour.

### Q28. What is the difference between client-side and server-side latency?

Client-side latency includes the complete observed request interval from the client's perspective. Server-side latency measures processing within the server's defined boundaries.

### Q29. Why should benchmarks be repeated?

Repeated runs help reveal variability and reduce dependence on one potentially unusual observation.

### Q30. Can one benchmark prove that a database is universally faster?

No. Performance depends on workload, configuration, hardware and operational conditions.

---

# 🧠 PART 15 — KNOWLEDGE CHECK

## MCQ 01

What does throughput measure?

A. Data size  
B. Operations completed per unit time  
C. CPU temperature  
D. Number of database tables

**Answer: B**

## MCQ 02

P99 latency means:

A. All requests have equal latency.  
B. 99% of observations are at or below that latency.  
C. The maximum latency.  
D. Average latency.

**Answer: B**

## MCQ 03

Which tool is commonly used for Cassandra-specific stress workloads?

A. Photoshop  
B. Cassandra Stress  
C. Excel  
D. Git

**Answer: B**

## MCQ 04

Which test helps identify long-running performance degradation?

A. Soak testing  
B. Unit testing  
C. Syntax checking  
D. Compilation

**Answer: A**

## MCQ 05

A hot partition is:

A. A partition with high temperature.  
B. A partition receiving disproportionately high traffic.  
C. A deleted partition.  
D. An empty partition.

**Answer: B**

## MCQ 06

Which metric helps reveal tail latency?

A. P99  
B. Database name  
C. Table count  
D. File extension

**Answer: A**

## MCQ 07

Why should benchmark clients be monitored?

A. To change the database schema.  
B. To detect client-side bottlenecks.  
C. To remove replicas.  
D. To delete SSTables.

**Answer: B**

## MCQ 08

What does compaction do?

A. Merges and reorganises SSTables.  
B. Creates API routes.  
C. Encrypts user passwords.  
D. Replaces replication.

**Answer: A**

## MCQ 09

What does Little's Law describe?

A. Relationship between average system population, arrival rate and time in the system.  
B. Database authentication.  
C. Data encryption.  
D. SQL syntax.

**Answer: A**

## MCQ 10

Can two benchmark results be compared directly when their test conditions differ significantly?

A. Always.  
B. No, not without accounting for those differences.  
C. Only by looking at CPU.  
D. Only by comparing database names.

**Answer: B**

---

# 💻 PART 16 — PROGRAMMING AND ANALYSIS CHALLENGES

## Challenge 01 — Throughput Calculator

Write a Python program that accepts:

- Total completed operations.
- Total execution time.

Calculate throughput.

Formula:

```text
Throughput = Operations / Seconds
```

## Challenge 02 — Latency Statistics

Create a Python program that accepts a list of latency values and calculates:

- Mean.
- Median.
- Minimum.
- Maximum.
- P95.
- P99.

Document the percentile calculation method.

Different percentile algorithms can produce slightly different results for small datasets.

## Challenge 03 — Benchmark Comparison

Given two experiment result sets, determine:

- Throughput difference.
- P95 difference.
- P99 difference.
- CPU difference.

Explain whether the second experiment is genuinely better for a stated application objective.

## Challenge 04 — Bottleneck Classifier

Create a rule-based diagnostic system.

Example:

```text
IF CPU is high
AND throughput stops growing
AND latency increases

THEN investigate CPU saturation.
```

Do not automatically claim the CPU is the proven cause.

## Challenge 05 — Benchmark Report Generator

Build a Python application that converts benchmark JSON or CSV files into Markdown reports.

Include:

- Experiment metadata.
- Workload description.
- Throughput.
- Latency distribution.
- Resource usage.
- Limitations.
- Conclusion.

---

# 📚 PART 17 — IMPORTANT GLOSSARY

| Term | Meaning |
|---|---|
| Benchmark | Controlled performance measurement |
| Latency | Time taken by an operation |
| Throughput | Completed operations per time unit |
| Concurrency | Simultaneous activity |
| RPS | Requests per second |
| QPS | Queries per second |
| TPS | Transactions per second |
| P50 | Median latency |
| P95 | 95th percentile |
| P99 | 99th percentile |
| Tail latency | Slow end of latency distribution |
| Saturation | Resource or capacity limit |
| Bottleneck | Performance-limiting component |
| Load testing | Expected traffic testing |
| Stress testing | Beyond-normal-load testing |
| Soak testing | Long-duration testing |
| Profiling | Resource and execution analysis |
| Read amplification | Extra read work |
| Write amplification | Extra physical write work |
| Space amplification | Extra storage consumption |
| Hot partition | Disproportionately accessed partition |
| Coordinated omission | Missing delay in load measurement |
| Warm-up | Initialisation before measurement |
| Reproducibility | Ability to repeat an experiment meaningfully |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |

---

# 🏁 PART 18 — MODULE COMPLETION CHECKLIST

## Conceptual Understanding

- [ ] Understand database performance.
- [ ] Understand benchmarking.
- [ ] Understand latency.
- [ ] Understand throughput.
- [ ] Understand concurrency.
- [ ] Understand P50, P95 and P99.
- [ ] Understand Little's Law.
- [ ] Understand saturation.
- [ ] Understand coordinated omission.

## Benchmark Design

- [ ] Design a realistic workload.
- [ ] Understand uniform and skewed distributions.
- [ ] Understand benchmark fairness.
- [ ] Record environment metadata.
- [ ] Perform warm-up.
- [ ] Repeat experiments.
- [ ] Analyse statistical variation.

## Cassandra Benchmarking

- [ ] Run Cassandra Stress.
- [ ] Understand custom profiles.
- [ ] Understand YCSB.
- [ ] Compare read and write workloads.
- [ ] Understand replication effects.
- [ ] Understand compaction effects.
- [ ] Investigate hot partitions.

## Monitoring

- [ ] Inspect Cassandra with nodetool.
- [ ] Monitor CPU.
- [ ] Monitor memory.
- [ ] Monitor JVM.
- [ ] Monitor disk.
- [ ] Monitor network.
- [ ] Understand Prometheus.
- [ ] Understand Grafana.

## Advanced Engineering

- [ ] Perform load testing.
- [ ] Perform stress testing.
- [ ] Perform soak testing.
- [ ] Perform controlled failure testing.
- [ ] Understand amplification.
- [ ] Understand scalability.
- [ ] Interpret latency distributions.
- [ ] Produce a reproducible report.

## Capstone

- [ ] Build Performance Observatory.
- [ ] Import benchmark results.
- [ ] Analyse latency.
- [ ] Compare throughput.
- [ ] Visualise resource metrics.
- [ ] Generate decision reports.
- [ ] Document benchmark limitations.

---

# 📖 PART 19 — OFFICIAL LEARNING RESOURCES

Use official documentation and source repositories as the technical reference.

1. Apache Cassandra documentation:  
   https://cassandra.apache.org/doc/latest/

2. Cassandra Stress documentation:  
   https://cassandra.apache.org/doc/latest/cassandra/managing/tools/cassandra_stress.html

3. Apache Cassandra source repository:  
   https://github.com/apache/cassandra

4. YCSB repository:  
   https://github.com/brianfrankcooper/YCSB

5. Prometheus documentation:  
   https://prometheus.io/docs/

6. Grafana documentation:  
   https://grafana.com/docs/

7. Apache JMeter documentation:  
   https://jmeter.apache.org/usermanual/

8. Java Flight Recorder documentation:  
   https://docs.oracle.com/en/java/javase/

Always check the documentation for the exact Cassandra, JDK and benchmarking-tool versions used in your experiments.

---

# 🎯 FINAL MISSION — THINK LIKE A PERFORMANCE ENGINEER

Let's finish with one real engineering scenario.

A company reports:

```text
Application:
Social Media Platform

Problem:
High traffic during peak hours.

Observed:
- P50 latency looks acceptable.
- P99 latency is increasing.
- CPU utilisation is high on some nodes.
- Throughput has stopped growing.
- Some partitions receive much more traffic.
```

Your task is to investigate.

Do not immediately increase the number of nodes.

First ask:

1. Is the benchmark client saturated?
2. Is CPU saturation occurring on specific nodes?
3. Is the workload skewed?
4. Are hot partitions present?
5. Is compaction contributing to resource pressure?
6. Is the network saturated?
7. Are retries increasing request amplification?
8. Is the query model appropriate?
9. Does the system have sufficient capacity headroom?
10. Can the results be reproduced?

Then prepare an evidence-based engineering report.

```text
OBSERVATION
     |
     ▼
HYPOTHESIS
     |
     ▼
EXPERIMENT
     |
     ▼
MEASUREMENT
     |
     ▼
ANALYSIS
     |
     ▼
VALIDATION
     |
     ▼
ENGINEERING DECISION
```

This is the mindset we want to develop.

A good engineer does not say:

> "I think this database is slow."

A good engineer says:

> "Under the documented workload and environment, P99 latency increased as concurrency grew. Node-level CPU and queueing metrics suggest a saturation problem. We reproduced the result and identified the limiting component."

Now THAT is engineering. 😎

---

# 🚀 WHAT COMES NEXT?

## Level 04 — Module 04
### Data Modelling Evaluation and Architecture Optimisation

In the next module, we will investigate:

- How to evaluate Cassandra data models.
- How to identify inefficient partition designs.
- How to analyse query patterns.
- How to evaluate denormalisation.
- How to identify modelling trade-offs.
- How to optimise storage and access patterns.
- How to evaluate schema evolution.
- How to compare alternative data models.
- How to build an evidence-based optimisation strategy.

The question will change from:

**"How fast is our database?"**

To:

**"Is our data model designed in a way that makes this performance possible?"** 🧠

---

## 🏆 MODULE 03 FINAL STATUS

**Module:** Benchmarking and Performance Decision Science

**Level:** 04 — Evaluate

**Database:** Apache Cassandra

**Focus:** Performance measurement, experimental design, workload benchmarking, observability and engineering decisions.

**Learning Outcome:** You should now understand how to design, execute and interpret database benchmarks instead of trusting random performance claims.

**Remember:**

> Measure first. Understand second. Optimise third. Claim victory last. 🧪🔥
