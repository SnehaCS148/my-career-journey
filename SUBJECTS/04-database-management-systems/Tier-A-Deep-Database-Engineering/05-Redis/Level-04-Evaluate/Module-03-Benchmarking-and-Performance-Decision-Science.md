# 🧠 REDIS LEVEL 04 — MODULE 03
# BENCHMARKING & PERFORMANCE DECISION SCIENCE

### Database Benchmarking · Latency Analysis · Throughput Engineering · Profiling · Statistical Evaluation · Performance Intelligence

> 🎯 **MODULE MISSION:** Learn how to benchmark database technologies scientifically, measure real-world performance, identify bottlenecks, analyse experimental results, compare architectures fairly and make evidence-based engineering decisions.

---

# 🌍 00. WELCOME TO PERFORMANCE ENGINEERING

Imagine karo tum ek company mein database engineer ho.

Company ke paas ek e-commerce application hai.

Application uses:

- PostgreSQL for permanent records.
- Redis for caching.
- MongoDB for product documents.
- Kafka for event processing.

One day, your manager asks:

**"Redis actually kitna fast hai? Kya PostgreSQL se better hai? Kya humein more Redis nodes add karne chahiye?"**

Ab tumhare paas do possible answers hain.

### Answer A — Guessing

"Redis bahut fast hai. Maine internet par padha tha. More servers add kar dete hain."

😭 Ye engineering decision nahi hai.

### Answer B — Scientific Engineering

"Let's measure the existing workload, define the performance requirements, build controlled experiments, measure latency and throughput, analyse resource consumption, identify bottlenecks and compare the alternatives."

🔥 This is engineering.

Is module mein hum Answer B develop karenge.

## The Performance Engineering Mindset

```text
             ENGINEERING QUESTION
                      |
                      v
                DEFINE PROBLEM
                      |
                      v
                BUILD HYPOTHESIS
                      |
                      v
               DESIGN EXPERIMENT
                      |
                      v
                RUN BENCHMARK
                      |
                      v
                COLLECT METRICS
                      |
                      v
               ANALYSE RESULTS
                      |
                      v
              IDENTIFY BOTTLENECK
                      |
                      v
               VALIDATE CHANGES
                      |
                      v
              ENGINEERING DECISION
```

**Golden Rule: Never claim that a system is faster without defining the workload and measuring the result.**

---

# 🗺️ 01. MODULE LEARNING MAP

```text
                    MODULE 03
           PERFORMANCE DECISION SCIENCE
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   BENCHMARKING        METRICS          PROFILING
       |                 |                 |
       v                 v                 v
   Test design         Latency          CPU analysis
   Workloads           Throughput       Memory analysis
   Repetition          Percentiles      Network analysis
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                  DATABASE COMPARISON
                         |
              +----------+----------+
              |          |          |
              v          v          v
            REDIS      SQL DB    DOCUMENT DB
              |          |          |
              +----------+----------+
                         |
                         v
                  STATISTICAL ANALYSIS
                         |
                         v
                  BOTTLENECK DETECTION
                         |
                         v
                  PERFORMANCE DECISIONS
                         |
                         v
                    FINAL CAPSTONE
```

## Topics Covered

| No. | Topic | Main Objective |
|---|---|---|
| 01 | Fundamentals of Database Benchmarking | Understand benchmarking and experimental design |
| 02 | Performance Metrics and Measurement | Understand latency, throughput and resource metrics |
| 03 | Benchmark Workload Engineering | Build representative and reproducible workloads |
| 04 | Redis Benchmarking Tools | Master Redis performance testing tools |
| 05 | Cross-Database Benchmarking | Compare Redis with other database technologies |
| 06 | Latency Distribution and Statistical Analysis | Understand percentiles and statistical reliability |
| 07 | Performance Profiling and Bottleneck Detection | Identify why systems become slow |
| 08 | Performance Optimisation and Validation | Optimise systems and verify improvements |
| 09 | Cost-Performance and Architecture Evaluation | Evaluate performance against infrastructure cost |
| 10 | Database Performance Intelligence Capstone | Build an end-to-end evaluation platform |

## Learning Outcomes

By the end of this module, you should be able to:

- Explain database benchmarking.
- Design controlled experiments.
- Understand latency and throughput.
- Calculate p50, p95 and p99 latency.
- Understand concurrency.
- Measure database operations per second.
- Generate representative workloads.
- Benchmark Redis.
- Benchmark PostgreSQL and other databases.
- Compare caching and non-caching architectures.
- Detect performance bottlenecks.
- Analyse CPU, RAM and network utilisation.
- Understand profiling.
- Perform statistical comparisons.
- Calculate cost per operation.
- Produce reproducible benchmark reports.
- Make evidence-based architecture decisions.

---

# 🧒 02. TOPIC 01 — FUNDAMENTALS OF DATABASE BENCHMARKING

## 2.1 What Is Benchmarking?

Imagine two students preparing for an examination.

Student A solves 20 questions in 30 minutes.

Student B solves 20 questions in 20 minutes.

If both solve the same questions correctly, Student B has a faster completion time.

We can compare their performance because:

- The task is identical.
- The conditions are controlled.
- The result is measurable.

Database benchmarking follows the same principle.

**Database benchmarking is the process of measuring database performance under a defined workload and environment.**

It helps answer questions like:

- How many operations can a database process?
- How long does a request take?
- How does performance change with more clients?
- How much memory is consumed?
- What happens when the dataset grows?
- What happens during peak traffic?

## 2.2 What Is a Benchmark?

A benchmark is a defined test used to evaluate performance.

Example:

```text
BENCHMARK: REDIS STRING GET

Operation: GET
Key count: 100,000
Clients: 50
Payload size: 1 KB
Duration: 60 seconds

Measurements:
- Operations per second
- Average latency
- p95 latency
- p99 latency
- CPU usage
- Memory usage
```

Notice something important.

A benchmark is not simply running a command and looking at the output.

It requires a defined environment and repeatable conditions.

## 2.3 Benchmarking vs Testing

These concepts are related but different.

| Testing | Benchmarking |
|---|---|
| Checks correctness | Measures performance |
| Finds functional defects | Finds performance limitations |
| Validates expected behaviour | Measures resource and response behaviour |
| Example: Does GET return the correct value? | Example: How many GET operations can be processed per second? |

You need both.

A fast database that returns incorrect results is useless.

A correct database that cannot meet the application's performance requirements may also be unsuitable.

## 2.4 Benchmarking vs Profiling

Benchmarking tells us **how the system performs**.

Profiling helps us understand **where resources are being consumed**.

Example:

Benchmark:

```text
API p95 latency = 250 ms
```

Profiling may reveal:

```text
Database query       = 20 ms
Network communication = 15 ms
JSON serialization    = 180 ms
Application logic     = 35 ms
```

The database was not the main bottleneck.

This distinction will become extremely important later.

## 2.5 Types of Benchmarking

### A. Microbenchmark

Measures a small isolated operation.

Examples:

- Redis GET.
- Redis SET.
- SQL SELECT.
- JSON serialisation.

### B. Component Benchmark

Measures one component in a larger architecture.

Examples:

- Redis connection pool.
- PostgreSQL query layer.
- Cache service.

### C. Application Benchmark

Measures an entire application request.

Example:

```text
GET /api/products/101
```

This includes the application and its dependencies.

### D. End-to-End Benchmark

Measures a complete user workflow.

Example:

```text
LOGIN
  |
  v
SEARCH PRODUCT
  |
  v
ADD TO CART
  |
  v
CREATE ORDER
  |
  v
PAYMENT WORKFLOW
```

### E. Stress Test

Pushes the system beyond its expected operating conditions to identify its limits and failure behaviour.

### F. Load Test

Tests a system under a specified expected workload.

### G. Spike Test

Introduces a sudden increase in traffic.

### H. Soak Test

Runs a sustained workload for an extended period to detect issues such as memory growth, resource leaks and performance degradation.

### I. Scalability Test

Measures how performance changes as resources or workload increase.

---

# 🧪 03. TOPIC 02 — PERFORMANCE METRICS AND MEASUREMENT

Now we learn the language of performance engineering.

Without metrics, benchmarking is just guessing with extra steps. 😂

## 3.1 Latency

Latency is the time required to complete an operation or respond to a request.

Example:

```text
Request sent: 10:00:00.000
Response received: 10:00:00.025
```

Latency:

```text
25 milliseconds
```

Latency is commonly measured in:

- Nanoseconds.
- Microseconds.
- Milliseconds.
- Seconds.

### Important Units

```text
1 second = 1,000 milliseconds

1 millisecond = 1,000 microseconds

1 microsecond = 1,000 nanoseconds
```

### Latency Visualisation

```text
REQUEST
   |
   |----------------------|
                          |
                          v
                       RESPONSE

       <--- LATENCY --->
```

## 3.2 Average Latency

Suppose five requests take:

```text
10 ms
20 ms
15 ms
25 ms
30 ms
```

Average:

```text
(10 + 20 + 15 + 25 + 30) / 5

= 100 / 5

= 20 ms
```

Formula:

```text
Average Latency =
    Sum of Request Latencies / Number of Requests
```

### Why Average Latency Is Not Enough

Imagine:

```text
Request 1 = 10 ms
Request 2 = 10 ms
Request 3 = 10 ms
Request 4 = 10 ms
Request 5 = 2,000 ms
```

Average:

```text
2040 / 5 = 408 ms
```

Four requests were fast, but one was extremely slow.

An average hides important distribution information.

Therefore, we need percentiles.

---

## 3.3 Latency Percentiles

Percentiles tell us how request latency is distributed.

### p50 — Median Latency

50% of observed requests completed at or below this latency.

### p95

95% of observed requests completed at or below this latency.

### p99

99% of observed requests completed at or below this latency.

Example:

```text
p50 = 10 ms
p95 = 40 ms
p99 = 120 ms
```

Interpretation:

- Half the requests completed within approximately 10 ms.
- 95% completed within approximately 40 ms.
- 99% completed within approximately 120 ms.

The remaining tail may be slower.

### Visualisation

```text
REQUEST LATENCY DISTRIBUTION

FAST REQUESTS                  SLOW REQUESTS
      |                              |
      v                              v

  [p50]-----------[p95]---------[p99]------>

   10 ms           40 ms         120 ms
```

### Important Correction

A p99 of 120 ms does not mean exactly 1% of requests take 120 ms.

It means approximately 99% of the measured distribution is at or below the reported percentile, subject to the percentile calculation method.

---

## 3.4 Throughput

Throughput measures how much work a system completes per unit of time.

For databases, we commonly measure:

- Operations per second.
- Transactions per second.
- Requests per second.
- Bytes per second.

Formula:

```text
Throughput =
    Completed Operations / Time
```

Example:

```text
Completed operations = 100,000

Duration = 20 seconds

Throughput = 100,000 / 20

Throughput = 5,000 OPS
```

## 3.5 Latency vs Throughput

These are not interchangeable.

Imagine a restaurant:

- Latency = Time taken to prepare one customer's order.
- Throughput = Number of orders completed per hour.

A restaurant might prepare one order quickly but have limited capacity to handle many customers.

Similarly, a database can have low single-request latency but limited aggregate throughput.

```text
                 DATABASE
                     |
           +---------+---------+
           |                   |
           v                   v
         LATENCY            THROUGHPUT
           |                   |
           v                   v
      Time per request     Work per second
```

## 3.6 Concurrency

Concurrency means multiple operations are in progress during overlapping periods.

Example:

```text
CLIENT 1  ---- REQUEST ---- RESPONSE
CLIENT 2  ------ REQUEST ------ RESPONSE
CLIENT 3  --- REQUEST -- RESPONSE
CLIENT 4  -------- REQUEST -------- RESPONSE
```

Increasing concurrency may improve throughput initially.

But excessive concurrency can increase:

- Queueing.
- Context switching.
- Memory consumption.
- Connection contention.
- CPU pressure.
- Tail latency.

More clients do not always mean more performance.

## 3.7 Error Rate

A system may process many requests but fail a significant percentage.

Formula:

```text
Error Rate =
    Failed Requests / Total Requests × 100
```

Example:

```text
Total requests = 100,000
Failed requests = 500

Error rate = 0.5%
```

A benchmark that ignores failed requests can produce misleading results.

## 3.8 Resource Utilisation

Measure:

| Resource | What to Observe |
|---|---|
| CPU | Processing pressure |
| RAM | Memory consumption |
| Disk | Storage activity |
| Network | Bytes transferred and bandwidth |
| Connections | Active and waiting clients |
| I/O | Read/write operations |
| File descriptors | Open resource usage |

## 3.9 Saturation

Saturation occurs when a resource approaches or reaches its usable capacity.

Examples:

- CPU near full utilisation.
- Network bandwidth exhausted.
- Connection pool fully occupied.
- Memory pressure.
- Storage I/O bottleneck.

A saturated system often experiences increasing queueing and tail latency.

### Practical Exercise

Create a table containing:

```text
Test Name
Total Requests
Successful Requests
Failed Requests
Average Latency
p50
p95
p99
Throughput
CPU
Memory
Network
```

This table will become the foundation of your benchmark reporting system.

---

# 📐 04. TOPIC 03 — BENCHMARK WORKLOAD ENGINEERING

A benchmark is only useful if the workload represents the real application.

Imagine comparing two cars.

One is tested on a smooth highway.

The other is tested on a muddy road.

Can we fairly conclude which car is faster?

No.

The test conditions are different.

The same rule applies to databases.

## 4.1 What Is a Benchmark Workload?

A benchmark workload defines the operations and traffic pattern used during performance testing.

It includes:

- Operation types.
- Read/write ratio.
- Key distribution.
- Dataset size.
- Payload size.
- Concurrency.
- Request arrival pattern.
- Duration.
- Data lifecycle.
- Transaction complexity.

## 4.2 Workload Dimensions

### Dimension A — Operation Type

```text
GET
SET
HSET
LPUSH
ZADD
SELECT
INSERT
UPDATE
DELETE
```

### Dimension B — Read/Write Ratio

Examples:

```text
100% READ
80% READ / 20% WRITE
50% READ / 50% WRITE
20% READ / 80% WRITE
100% WRITE
```

### Dimension C — Payload Size

Test:

- 100 bytes.
- 1 KB.
- 10 KB.
- 100 KB.
- Larger payloads where appropriate.

### Dimension D — Key Distribution

Test:

- Uniform.
- Random.
- Skewed.
- Hot-key.
- Sequential.

### Dimension E — Dataset Size

Test different dataset sizes.

For example:

```text
10,000 keys
100,000 keys
1,000,000 keys
```

Use sizes appropriate for the available hardware.

### Dimension F — Concurrency

Test:

```text
1 client
10 clients
25 clients
50 clients
100 clients
```

The purpose is to observe how the system behaves as concurrent demand increases.

---

## 4.3 Open-Loop vs Closed-Loop Workloads

This is a very important benchmarking concept.

### Closed-Loop Workload

A client sends a request, waits for the response and then sends another request.

```text
SEND REQUEST
     |
     v
WAIT FOR RESPONSE
     |
     v
SEND NEXT REQUEST
```

If the server becomes slower, the client naturally sends fewer requests.

This can hide overload because offered traffic falls as response time increases.

### Open-Loop Workload

Requests are scheduled independently of the previous response completion.

```text
REQUEST 1  ---->
REQUEST 2  ---->
REQUEST 3  ---->
REQUEST 4  ---->
REQUEST 5  ---->
```

This allows the benchmark to maintain a specified arrival rate even as latency increases, within the generator's capabilities.

### Why Does This Matter?

Suppose your application normally receives 5,000 requests per second.

You need to understand how it behaves when 5,000 requests continue arriving even if the database slows down.

An open-loop test can help investigate that situation.

But open-loop generators must account for queueing, dropped requests and coordinated omission.

## 4.4 Coordinated Omission

A benchmark may fail to record latency during periods when it is not issuing requests because previous requests are taking too long.

This can make measured latency look better than the actual user experience.

This issue is called coordinated omission.

To avoid misleading results:

- Choose an appropriate workload model.
- Record scheduled request times where relevant.
- Record actual completion times.
- Include queueing delays.
- Track dropped and delayed requests.
- Use tools with suitable measurement methodology.

## 4.5 Warm-Up Period

Databases and applications may need time to reach steady operating conditions.

Warm-up can involve:

- Establishing connections.
- Loading data.
- Populating caches.
- Warming indexes and operating-system page caches.
- Initialising application components.

Do not mix initialisation time with steady-state measurements unless startup performance is the subject of the experiment.

## 4.6 Repeated Experiments

A single benchmark run is not enough.

Run experiments multiple times.

Record:

- Each run.
- Environment.
- Dataset.
- Configuration.
- Result.
- Variability.

A result that changes dramatically between runs requires investigation.

## 4.7 Benchmark Reproducibility

Every benchmark must include a manifest.

Example:

```yaml
benchmark:
  name: redis-string-get
  version: 1

environment:
  operating_system: Linux
  cpu: documented-cpu-model
  memory_gb: 16
  redis_version: documented-version

workload:
  operation: GET
  clients: 50
  key_count: 100000
  payload_bytes: 1024
  duration_seconds: 60
  warmup_seconds: 15

runs:
  repetitions: 5

measurements:
  - throughput
  - p50
  - p95
  - p99
  - errors
  - cpu
  - memory
```

Replace placeholder hardware and version values with actual observations.

### Practical Labs

1. Build a fixed workload.
2. Build a random workload.
3. Build a read-heavy workload.
4. Build a write-heavy workload.
5. Build a hot-key workload.
6. Build a burst workload.
7. Compare open-loop and closed-loop generation.
8. Implement warm-up.
9. Run repeated experiments.
10. Generate benchmark manifests.

---

# ⚡ 05. TOPIC 04 — REDIS BENCHMARKING TOOLS

Now we start working with real tools.

## 5.1 redis-benchmark

`redis-benchmark` is the benchmarking utility distributed with Redis.

It can generate Redis command workloads and report throughput and latency-related results.

Check availability:

```bash
redis-benchmark --help
```

Check Redis connectivity:

```bash
redis-cli PING
```

Expected:

```text
PONG
```

### Basic Benchmark

```bash
redis-benchmark -n 100000
```

This executes a benchmark workload with a configured total number of requests.

### Test GET

```bash
redis-benchmark -t get -n 100000
```

### Test SET

```bash
redis-benchmark -t set -n 100000
```

### Test Multiple Clients

```bash
redis-benchmark -t get,set -n 100000 -c 50
```

### Test Pipeline

```bash
redis-benchmark -t set -n 100000 -P 16
```

`-P` controls pipeline size.

Pipelining sends multiple commands without waiting for an individual response after each command.

It can improve throughput by reducing communication overhead.

However, pipelining changes the workload and may increase buffering and latency characteristics.

### Test Different Payload Sizes

```bash
redis-benchmark -t set -n 100000 -d 1024
```

This tests a payload size of approximately 1 KB for the generated values.

### Important Options to Explore

| Option | Purpose |
|---|---|
| `-n` | Number of requests |
| `-c` | Number of parallel clients |
| `-P` | Pipeline size |
| `-d` | Data size |
| `-t` | Selected tests |
| `-r` | Random key range |
| `-h` | Server host |
| `-p` | Server port |
| `-a` | Authentication password |
| `--threads` | Benchmark client threads where supported |
| `--csv` | CSV output where supported |

Always inspect the installed version's help output because supported options can vary.

---

## 5.2 Benchmarking Redis Hashes

Example:

```bash
redis-benchmark \
  -t hset,hget \
  -n 100000 \
  -c 50
```

## 5.3 Benchmarking Different Concurrency Levels

```bash
redis-benchmark -t get -n 100000 -c 1

redis-benchmark -t get -n 100000 -c 10

redis-benchmark -t get -n 100000 -c 50

redis-benchmark -t get -n 100000 -c 100
```

Record the results.

Do not assume throughput will increase linearly.

## 5.4 Benchmarking Pipeline Behaviour

Compare:

```bash
redis-benchmark -t set -n 100000 -c 50 -P 1
```

```bash
redis-benchmark -t set -n 100000 -c 50 -P 8
```

```bash
redis-benchmark -t set -n 100000 -c 50 -P 32
```

Investigate:

- Throughput.
- Latency.
- CPU.
- Memory.
- Network.

A larger pipeline is not automatically better.

## 5.5 memtier_benchmark

`memtier_benchmark` is another useful workload generator for Redis and Memcached-compatible benchmarking.

It supports configurable workloads and traffic patterns.

Explore:

- Client count.
- Threads.
- Pipeline depth.
- Key patterns.
- Data sizes.
- Read/write ratio.
- Run duration.
- Latency reporting.

Official project:

https://github.com/RedisLabs/memtier_benchmark

## 5.6 YCSB

YCSB stands for Yahoo! Cloud Serving Benchmark.

It is a framework for evaluating cloud-serving and database workloads.

It can help compare systems using defined workload patterns.

Study:

- Workload A.
- Workload B.
- Workload C.
- Workload D.
- Workload E.
- Workload F.

The exact supported database bindings and client behaviour must be checked for the versions you use.

Official repository:

https://github.com/brianfrankcooper/YCSB

## 5.7 Custom Benchmarking

Built-in tools are useful, but real applications often require custom workloads.

For example:

```text
LOGIN
  |
  v
FETCH USER PROFILE
  |
  v
FETCH PRODUCT
  |
  v
CHECK INVENTORY
  |
  v
ADD TO CART
```

A custom benchmark can reproduce this workflow.

### Practical Labs

1. Benchmark Redis GET.
2. Benchmark Redis SET.
3. Benchmark Redis HGET.
4. Benchmark Redis HSET.
5. Compare pipeline sizes.
6. Compare client counts.
7. Compare payload sizes.
8. Explore memtier_benchmark.
9. Explore YCSB.
10. Build a custom application benchmark.

---

# 🗄️ 06. TOPIC 05 — CROSS-DATABASE BENCHMARKING

Now we compare different database technologies.

But remember:

**A fair comparison requires equivalent workloads and clearly defined semantics.**

Redis GET and PostgreSQL SELECT are not automatically equivalent operations.

They may involve different data models, network paths, consistency requirements and processing work.

## 6.1 Redis vs PostgreSQL

Consider two architectures:

### Architecture A — PostgreSQL Only

```text
APPLICATION
     |
     v
POSTGRESQL
```

### Architecture B — Redis + PostgreSQL

```text
APPLICATION
     |
     v
   REDIS
     |
   MISS
     |
     v
POSTGRESQL
```

Measure:

- Cache-hit latency.
- Cache-miss latency.
- Database-only latency.
- Overall application latency.
- Cache hit ratio.
- Database load.
- Memory usage.

Do not compare only the fastest Redis hit against a complete PostgreSQL transaction and call it a universal database comparison.

Compare equivalent application responsibilities.

## 6.2 Redis vs MySQL

Evaluate:

- Point lookup.
- Insert.
- Update.
- Transaction workload.
- Indexed query.
- Cache-assisted read.

Measure actual results under the same documented workload.

## 6.3 Redis vs MongoDB

Compare:

- Key-based access.
- Document lookup.
- Document update.
- Indexed filtering.
- Aggregation where relevant.
- Redis caching of document results.

## 6.4 Redis vs Memcached

Compare:

- Simple GET/SET workloads.
- Payload sizes.
- Expiration.
- Client concurrency.
- Memory usage.
- Application-level behaviour.

## 6.5 Redis vs Cassandra

Compare:

- Key-oriented access.
- Partition-key-based access.
- Write-heavy workloads.
- Read workloads.
- Replication configuration.
- Consistency requirements.

Do not compare a single Redis node with a multi-node Cassandra cluster without clearly explaining the architectural differences.

## 6.6 Redis vs SQLite

Compare:

- Local file-based access.
- Redis network access.
- Read/write behaviour.
- Transaction characteristics.
- Concurrency.
- Application deployment model.

## 6.7 Redis vs Kafka

This is not a simple database benchmark.

Kafka is an event-streaming platform.

Compare relevant event-processing responsibilities:

- Publish throughput.
- Consume throughput.
- End-to-end event latency.
- Retention.
- Replay.
- Consumer recovery.
- Durability configuration.

Compare Redis Pub/Sub, Redis Streams and Kafka according to the exact delivery and durability requirements.

---

## 6.8 Fair Benchmarking Rules

Every comparison must document:

### Rule 01 — Equivalent Workload

Both systems must perform equivalent logical work.

### Rule 02 — Equivalent Data

Use equivalent datasets where the data models permit.

### Rule 03 — Documented Configuration

Record:

- Persistence settings.
- Replication.
- Indexes.
- Memory.
- Cache state.
- Transaction configuration.
- Durability settings.

### Rule 04 — Equivalent Hardware

Use the same hardware or clearly disclose differences.

### Rule 05 — Same Client Conditions

Document:

- Connection count.
- Client implementation.
- Pipeline behaviour.
- Serialization.
- Network path.

### Rule 06 — Repeated Runs

Run multiple experiments.

### Rule 07 — Correctness Validation

Verify that both systems return correct results.

### Rule 08 — Failure Behaviour

Measure error behaviour and recovery where relevant.

### Rule 09 — Report Trade-Offs

A faster result under weaker durability settings is not necessarily a better architecture.

### Rule 10 — Publish Raw Results

Keep the raw measurements, not only the final chart.

---

# 📈 07. TOPIC 06 — LATENCY DISTRIBUTION AND STATISTICAL ANALYSIS

Now we enter performance decision science.

This section helps distinguish genuine performance improvements from random variation.

## 7.1 Why Statistical Analysis?

Suppose you run the same benchmark five times.

```text
RUN 1 = 10 ms
RUN 2 = 12 ms
RUN 3 = 9 ms
RUN 4 = 18 ms
RUN 5 = 11 ms
```

Why are results different?

Possible reasons:

- CPU scheduling.
- Background processes.
- Network variation.
- Cache state.
- Operating-system behaviour.
- Thermal conditions.
- Database background tasks.

One measurement cannot tell the full story.

## 7.2 Median

The median is the middle value after sorting.

Example:

```text
10, 12, 9, 18, 11
```

Sorted:

```text
9, 10, 11, 12, 18
```

Median:

```text
11 ms
```

## 7.3 Minimum and Maximum

Minimum:

```text
9 ms
```

Maximum:

```text
18 ms
```

They show the observed range, but they are sensitive to individual extreme measurements.

## 7.4 Range

```text
Range = Maximum - Minimum
```

```text
18 - 9 = 9 ms
```

## 7.5 Variance

Variance measures how spread out values are around the mean.

For population variance:

```text
Variance =
    Sum of (Value - Mean)² / Number of Values
```

For sample variance:

```text
Sample Variance =
    Sum of (Value - Sample Mean)² / (n - 1)
```

Use sample variance when analysing a sample intended to represent a broader population.

## 7.6 Standard Deviation

Standard deviation is the square root of variance.

It describes the typical spread of measurements around the mean.

A high standard deviation can indicate unstable or variable performance.

## 7.7 Percentile Calculation

Consider:

```text
4, 5, 6, 7, 8, 9, 10, 12, 15, 30
```

After sorting, percentile calculations depend on the selected convention.

Different tools may use different interpolation methods.

Therefore, document the method when precise comparison matters.

## 7.8 Confidence Intervals

A confidence interval provides a range of plausible values for a population parameter under a specified statistical method.

For example, a confidence interval around mean latency helps express uncertainty in the estimated mean.

Do not confuse:

- A confidence interval for the mean.
- A percentile of individual request latency.

They answer different questions.

## 7.9 Statistical Significance

Suppose:

```text
Architecture A = 10.0 ms average latency

Architecture B = 9.8 ms average latency
```

Is B genuinely faster?

Maybe.

But the difference may be smaller than the measurement variation.

You need:

- Repeated runs.
- Appropriate statistical analysis.
- Adequate sample sizes.
- Controlled conditions.
- Practical significance assessment.

A tiny statistically detectable improvement may not justify substantial architectural complexity.

---

## 7.10 Python Statistical Analysis

Install:

```bash
pip install numpy pandas matplotlib scipy
```

Create:

`latency_analysis.py`

```python
import numpy as np
import pandas as pd


latencies = [
    4, 5, 6, 7, 8,
    9, 10, 12, 15, 30
]

values = np.array(latencies, dtype=float)

results = {
    "count": len(values),
    "mean": np.mean(values),
    "median": np.median(values),
    "minimum": np.min(values),
    "maximum": np.max(values),
    "std_dev": np.std(values, ddof=1),
    "p50": np.percentile(values, 50),
    "p95": np.percentile(values, 95),
    "p99": np.percentile(values, 99),
}

for metric, value in results.items():
    print(f"{metric}: {value:.2f}")
```

This is a basic demonstration.

For production benchmark analysis, use an explicitly documented percentile convention and sufficiently large samples.

## 7.11 Comparing Two Benchmark Runs

```python
import numpy as np


baseline = np.array([
    20, 22, 19, 21, 23,
    20, 22, 21, 24, 20
])

optimised = np.array([
    15, 16, 14, 15, 17,
    15, 16, 14, 15, 16
])


baseline_mean = baseline.mean()
optimised_mean = optimised.mean()

improvement = (
    (baseline_mean - optimised_mean)
    / baseline_mean
) * 100

print("Baseline:", baseline_mean)
print("Optimised:", optimised_mean)
print("Improvement:", improvement, "%")
```

This example demonstrates percentage improvement in average latency.

For serious conclusions, compare full distributions and repeated independent runs.

## 7.12 Visualising Latency

Useful plots:

- Histogram.
- Box plot.
- Cumulative distribution function.
- Time-series plot.
- Percentile comparison.
- Throughput vs concurrency.
- Latency vs concurrency.

### Histogram

Shows the frequency distribution of latency values.

### CDF

A cumulative distribution function shows the proportion of observations at or below each latency.

### Time-Series Plot

Shows how latency changes during the experiment.

### Practical Labs

1. Calculate average latency.
2. Calculate median.
3. Calculate percentiles.
4. Calculate standard deviation.
5. Compare repeated runs.
6. Build latency histograms.
7. Build CDF charts.
8. Compare two benchmark distributions.
9. Investigate measurement variation.
10. Produce statistical reports.

---

# 🔍 08. TOPIC 07 — PERFORMANCE PROFILING AND BOTTLENECK DETECTION

Now imagine your application is slow.

You have already measured the problem.

But you do not know why.

This is where profiling becomes useful.

## 8.1 What Is a Bottleneck?

A bottleneck is a component or resource that limits the performance of a system.

Imagine a road with five lanes that eventually becomes one lane.

Even if the rest of the road is wide, the narrow section limits traffic.

A database application can have similar bottlenecks.

```text
APPLICATION
     |
     v
NETWORK
     |
     v
CONNECTION POOL
     |
     v
DATABASE
     |
     v
STORAGE
```

Any stage may limit overall performance.

## 8.2 CPU Bottleneck

Symptoms:

- High CPU utilisation.
- Increased processing time.
- Queueing.
- Throughput stops increasing.

Investigate:

- Expensive commands.
- Application CPU.
- Serialization.
- Encryption.
- Background tasks.
- Context switching.

Useful Linux commands:

```bash
top
```

```bash
htop
```

```bash
mpstat -P ALL 1
```

```bash
pidstat 1
```

## 8.3 Memory Bottleneck

Symptoms:

- Memory pressure.
- Swapping.
- OOM events.
- Unexpected latency.
- Evictions.
- Memory fragmentation.

Inspect:

```bash
free -h
```

```bash
vmstat 1
```

Redis:

```bash
redis-cli INFO memory
```

## 8.4 Network Bottleneck

Symptoms:

- High network utilisation.
- Packet retransmissions.
- High round-trip latency.
- Large payload overhead.
- Connection delays.

Useful commands:

```bash
ip -s link
```

```bash
ss -s
```

```bash
sar -n DEV 1
```

Where available, inspect:

- Packet drops.
- TCP retransmissions.
- Interface throughput.
- Network latency.

## 8.5 Disk I/O Bottleneck

Relevant for persistent database workloads.

Useful commands:

```bash
iostat -xz 1
```

```bash
iotop
```

Investigate:

- Read/write throughput.
- I/O wait.
- Queue depth.
- Storage latency.
- Persistence activity.

## 8.6 Connection Bottleneck

A connection pool may be exhausted.

Symptoms:

- Requests wait for connections.
- Pool acquisition latency increases.
- Database connections remain occupied.
- Application latency rises.

Measure:

- Active connections.
- Idle connections.
- Waiting requests.
- Connection creation rate.
- Connection lifetime.

## 8.7 Redis-Specific Diagnostics

### General Information

```bash
redis-cli INFO
```

### Memory

```bash
redis-cli INFO memory
```

### Statistics

```bash
redis-cli INFO stats
```

### Clients

```bash
redis-cli CLIENT LIST
```

### Latency Monitoring

```bash
redis-cli LATENCY LATEST
```

### Slow Log

```bash
redis-cli SLOWLOG GET 20
```

### Command Statistics

```bash
redis-cli INFO commandstats
```

Important:

`SLOWLOG` measures command execution time according to Redis's slow-log semantics. It does not represent the entire client-observed network round-trip latency.

A command can have low server execution time and still produce a slow application response because of network, queuing or application overhead.

## 8.8 Redis Latency Doctor

Explore:

```bash
redis-cli LATENCY DOCTOR
```

It can help interpret recorded latency events when latency monitoring is configured and supported.

## 8.9 Application Profiling

Database performance is only one part of application performance.

For Python, study:

- `cProfile`.
- `py-spy`.
- `tracemalloc`.
- `time.perf_counter`.
- Async task monitoring.

Example:

```python
import cProfile


def calculate():
    return sum(i * i for i in range(1_000_000))


profiler = cProfile.Profile()

profiler.enable()

calculate()

profiler.disable()

profiler.print_stats(sort="cumulative")
```

This helps identify Python execution hotspots.

## 8.10 Flame Graphs

A flame graph visualises where a program spends execution time.

It can help identify expensive call paths.

Learn the workflow using suitable profiling tools such as:

- `perf`.
- FlameGraph utilities.
- Language-specific profilers.

### Practical Labs

1. Measure CPU utilisation.
2. Measure Redis memory.
3. Inspect network statistics.
4. Inspect disk I/O.
5. Analyse Redis command statistics.
6. Inspect slow logs.
7. Use latency monitoring.
8. Profile Python application code.
9. Generate a flame graph.
10. Identify an actual performance bottleneck.

---

# ⚙️ 09. TOPIC 08 — PERFORMANCE OPTIMISATION AND VALIDATION

Finding a bottleneck is only half the job.

Now we need to improve the system.

## 9.1 The Optimisation Cycle

```text
          BASELINE BENCHMARK
                  |
                  v
           IDENTIFY BOTTLENECK
                  |
                  v
            FORM HYPOTHESIS
                  |
                  v
             CHANGE ONE THING
                  |
                  v
           RUN SAME BENCHMARK
                  |
                  v
           COMPARE THE RESULTS
                  |
            +-----+-----+
            |           |
            v           v
        IMPROVED     NOT IMPROVED
            |           |
            v           v
        VALIDATE     INVESTIGATE
```

Do not change ten variables simultaneously.

Otherwise, you may not know which change caused the improvement or regression.

## 9.2 Redis Optimisation Areas

### A. Reduce Unnecessary Network Round Trips

Use pipelining when appropriate.

### B. Choose Appropriate Data Structures

Select data structures based on the operations required.

### C. Avoid Expensive Command Patterns

Understand command complexity and the impact of large data structures.

### D. Control Payload Sizes

Avoid transferring unnecessary data.

### E. Use Connection Reuse

Configure connection pools appropriately.

### F. Review Key Design

Avoid accidental concentration of traffic.

### G. Review Expiration

Avoid unnecessary mass expiration.

### H. Monitor Persistence Impact

Measure the effects of persistence and background work.

### I. Optimise Client Behaviour

The client can be the bottleneck.

## 9.3 Pipelining Experiment

Baseline:

```python
import redis
import time

client = redis.Redis(
    host="localhost",
    port=6379
)

start = time.perf_counter()

for i in range(1000):
    client.set(f"item:{i}", i)

elapsed = time.perf_counter() - start

print("Duration:", elapsed)
```

Pipelined:

```python
import redis
import time

client = redis.Redis(
    host="localhost",
    port=6379
)

start = time.perf_counter()

pipeline = client.pipeline()

for i in range(1000):
    pipeline.set(f"item:{i}", i)

pipeline.execute()

elapsed = time.perf_counter() - start

print("Duration:", elapsed)
```

The examples demonstrate sequential requests versus pipelining.

For fair measurement:

- Repeat runs.
- Include warm-up.
- Measure latency and throughput.
- Control payload size.
- Account for server and client conditions.
- Avoid assuming the fastest single run represents normal performance.

## 9.4 Optimisation Trade-Offs

Every optimisation can introduce costs.

| Optimisation | Possible Benefit | Possible Cost |
|---|---|---|
| Pipelining | Fewer round trips | Larger batches and buffering |
| Local cache | Fewer network calls | Stale data risk |
| More connections | More parallelism | Resource pressure |
| Larger memory | More cache capacity | Infrastructure cost |
| Replicas | Read distribution | Replication lag and complexity |
| Sharding | Distributed capacity | Operational complexity |
| Compression | Lower network/storage size | CPU overhead |

## 9.5 Before-and-After Validation

Example report:

```text
OPTIMISATION: PIPELINING

BASELINE
--------
Throughput: 10,000 OPS
p95 latency: 12 ms
CPU: 45%

AFTER
-----
Throughput: 25,000 OPS
p95 latency: 15 ms
CPU: 65%
```

This is an illustrative example, not an actual benchmark result.

Notice:

Throughput improved, but p95 latency and CPU increased.

Whether the optimisation is acceptable depends on the application's performance objectives.

### Practical Labs

1. Optimise a sequential request loop.
2. Implement pipelining.
3. Compare connection-pool sizes.
4. Compare payload sizes.
5. Test local caching.
6. Test Redis data structures.
7. Investigate expensive command patterns.
8. Measure before-and-after results.
9. Document trade-offs.
10. Verify that correctness remains intact.

---

# 💰 10. TOPIC 09 — COST-PERFORMANCE AND ARCHITECTURE EVALUATION

A system that performs well but costs ten times more may not be the right solution.

Performance engineering must consider cost.

## 10.1 What Is Cost-Performance?

Cost-performance evaluates how much useful work a system performs relative to its infrastructure and operational cost.

Example:

```text
Architecture A:
Cost = ₹10,000/month
Throughput = 10,000 OPS

Architecture B:
Cost = ₹20,000/month
Throughput = 25,000 OPS
```

Cost per 1,000 operations per second:

Architecture A:

```text
10,000 / 10 = ₹1,000
```

Architecture B:

```text
20,000 / 25 = ₹800
```

Architecture B has a lower illustrative cost per unit of throughput.

But this does not prove that B is better overall.

You must also consider:

- Latency.
- Durability.
- Availability.
- Failure behaviour.
- Maintenance.
- Backup.
- Engineering time.
- Scaling characteristics.

## 10.2 Cost Metrics

Possible measurements:

- Monthly infrastructure cost.
- Cost per million requests.
- Cost per successful transaction.
- Cost per GB of stored data.
- Cost per 1,000 OPS.
- Cost per unit of throughput.

## 10.3 Performance per Resource

Calculate:

```text
CPU Efficiency =
    Successful Operations / CPU Time
```

```text
Memory Efficiency =
    Successful Operations / Memory Used
```

These are simplified analytical metrics.

Use consistent measurement units and define the observation period.

## 10.4 Architecture Comparison Matrix

Suppose we compare:

- PostgreSQL only.
- Redis + PostgreSQL.
- PostgreSQL with read replicas.

Example scoring framework:

| Criterion | Weight |
|---|---:|
| p95 latency | 20% |
| Throughput | 20% |
| Durability | 20% |
| Availability | 15% |
| Cost | 15% |
| Operational complexity | 10% |

Each candidate receives a score based on documented evidence.

### Important

A weighted score should not override mandatory requirements.

For example, if a system requires durable transactional records, an architecture that cannot satisfy that requirement should be rejected regardless of its aggregate performance score.

## 10.5 Cost-Performance Report

Create:

`reports/cost-performance.md`

Include:

```text
Architecture:
Infrastructure:
Monthly Cost:
Dataset Size:
Average Throughput:
p95 Latency:
p99 Latency:
CPU:
Memory:
Network:
Failure Behaviour:
Operational Complexity:
Cost per Million Operations:
Limitations:
Recommendation:
```

### Practical Labs

1. Calculate monthly infrastructure estimates.
2. Calculate cost per million operations.
3. Compare cost per throughput unit.
4. Compare resource efficiency.
5. Build a weighted architecture score.
6. Identify mandatory architecture constraints.
7. Write a cost-performance report.

---

# 🧰 11. TOPIC 10 — DATABASE PERFORMANCE INTELLIGENCE PLATFORM

Now we combine the complete module into one project.

## Project Name

**DB Performance Intelligence Platform**

## Mission

Build a system that can:

1. Define benchmark workloads.
2. Execute experiments.
3. Collect performance measurements.
4. Analyse latency.
5. Calculate throughput.
6. Inspect resource consumption.
7. Compare multiple database architectures.
8. Detect performance regressions.
9. Generate reports.
10. Produce evidence-based recommendations.

This is not just a benchmark script.

It is a complete engineering tool.

---

## 11.1 Platform Architecture

```text
                DB PERFORMANCE PLATFORM
                          |
              +-----------+-----------+
              |           |           |
              v           v           v
          WORKLOAD     BENCHMARK    CONFIGURATION
          MANAGER      EXECUTOR      MANAGER
              |           |           |
              +-----------+-----------+
                          |
                          v
                   DATABASE ADAPTERS
                          |
       +------------------+------------------+
       |         |        |        |         |
       v         v        v        v         v
     Redis  PostgreSQL  MySQL  MongoDB   Other
       |         |        |        |         |
       +---------+--------+--------+---------+
                          |
                          v
                  METRICS COLLECTOR
                          |
                          v
                  RESULTS STORAGE
                          |
                          v
                  ANALYTICS ENGINE
                          |
              +-----------+-----------+
              |           |           |
              v           v           v
           LATENCY    THROUGHPUT    RESOURCE
           ANALYSIS    ANALYSIS     ANALYSIS
              |           |           |
              +-----------+-----------+
                          |
                          v
                  COMPARISON ENGINE
                          |
                          v
                   REPORT GENERATOR
                          |
                          v
                  PERFORMANCE DASHBOARD
```

---

## 11.2 Core Components

### Component A — Workload Manager

Responsibilities:

- Define workload.
- Select operations.
- Configure concurrency.
- Configure payload size.
- Configure dataset size.
- Configure duration.
- Save workload definitions.

Example:

```yaml
name: product-read-workload

operation:
  type: read
  ratio: 100

dataset:
  keys: 100000
  payload_bytes: 1024

execution:
  clients: 50
  duration_seconds: 60
  warmup_seconds: 15
  repetitions: 5
```

### Component B — Benchmark Executor

Responsibilities:

- Connect to database.
- Prepare data.
- Execute workload.
- Record timestamps.
- Capture errors.
- Track completed operations.
- Store results.

### Component C — Database Adapters

Use a common interface.

Example:

```python
from typing import Protocol, Any


class DatabaseAdapter(Protocol):

    def connect(self) -> None:
        ...

    def set_value(
        self,
        key: str,
        value: Any
    ) -> None:
        ...

    def get_value(
        self,
        key: str
    ) -> Any:
        ...

    def close(self) -> None:
        ...
```

Implement adapters for:

- Redis.
- PostgreSQL.
- MySQL.
- MongoDB.
- Memcached where supported by the selected workload.

Not every database needs to implement identical commands.

Use workload-specific interfaces when the data models or operations differ.

### Component D — Metrics Collector

Collect:

- Start time.
- End time.
- Latency.
- Success.
- Failure.
- Operation type.
- Resource metrics.
- Database metadata.

### Component E — Analytics Engine

Calculate:

- Average.
- Median.
- p50.
- p95.
- p99.
- Minimum.
- Maximum.
- Standard deviation.
- Throughput.
- Error rate.

### Component F — Comparison Engine

Compare:

- Baseline.
- Candidate architecture.
- Workload.
- Environment.
- Resource usage.
- Cost.

### Component G — Report Generator

Generate:

- JSON.
- CSV.
- Markdown.
- Charts.
- Summary reports.

---

# 🧱 12. IMPLEMENTATION DESIGN

## 12.1 Recommended Python Project Structure

```text
db-performance-intelligence/
│
├── README.md
│
├── src/
│   └── dbperf/
│       │
│       ├── core/
│       │   ├── config.py
│       │   ├── models.py
│       │   ├── interfaces.py
│       │   └── exceptions.py
│       │
│       ├── adapters/
│       │   ├── redis_adapter.py
│       │   ├── postgres_adapter.py
│       │   ├── mysql_adapter.py
│       │   ├── mongodb_adapter.py
│       │   └── memcached_adapter.py
│       │
│       ├── workloads/
│       │   ├── generator.py
│       │   ├── read_heavy.py
│       │   ├── write_heavy.py
│       │   ├── mixed.py
│       │   ├── burst.py
│       │   └── hot_key.py
│       │
│       ├── benchmark/
│       │   ├── executor.py
│       │   ├── runner.py
│       │   ├── warmup.py
│       │   ├── repetition.py
│       │   └── validation.py
│       │
│       ├── metrics/
│       │   ├── latency.py
│       │   ├── throughput.py
│       │   ├── errors.py
│       │   ├── resources.py
│       │   └── collector.py
│       │
│       ├── analytics/
│       │   ├── statistics.py
│       │   ├── percentiles.py
│       │   ├── comparison.py
│       │   ├── regression.py
│       │   └── cost.py
│       │
│       ├── reports/
│       │   ├── json_report.py
│       │   ├── csv_report.py
│       │   ├── markdown_report.py
│       │   └── charts.py
│       │
│       └── cli/
│           └── main.py
│
├── workloads/
│
├── datasets/
│
├── results/
│
├── reports/
│
├── dashboards/
│
├── experiments/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── performance/
│
├── docker/
│
├── scripts/
│
├── docs/
│
├── pyproject.toml
├── requirements.txt
├── .env.example
└── .gitignore
```

---

# 🧪 13. COMMAND-LINE INTERFACE DESIGN

Your platform should eventually support commands like:

```bash
dbperf init
```

Initialise project configuration.

```bash
dbperf database list
```

List available database adapters.

```bash
dbperf workload list
```

List workload definitions.

```bash
dbperf workload create
```

Create a new workload.

```bash
dbperf benchmark run --database redis --workload read-heavy
```

Run a benchmark.

```bash
dbperf benchmark compare --baseline run-001 --candidate run-002
```

Compare two experiments.

```bash
dbperf report generate --run run-001
```

Generate a report.

```bash
dbperf analytics latency --run run-001
```

Analyse latency.

```bash
dbperf analytics regression
```

Detect performance regressions against a configured baseline.

These are proposed interface commands. Implement their behaviour rather than treating the command names as completed functionality.

---

# 📊 14. BENCHMARK REPORT DESIGN

Every benchmark should generate a structured report.

Example:

```markdown
# Database Benchmark Report

## Experiment

Name: Redis GET Benchmark

## Environment

Operating System:
CPU:
RAM:
Redis Version:
Client Version:

## Workload

Operation: GET
Clients: 50
Key Count: 100000
Payload Size: 1024 bytes
Duration: 60 seconds

## Results

Total Requests:
Successful Requests:
Failed Requests:

Throughput:
Average Latency:
p50:
p95:
p99:

CPU:
Memory:
Network:

## Observations

Describe observed behaviour.

## Limitations

Describe measurement limitations.

## Conclusion

Explain what the experiment demonstrates.
```

Never insert fictional benchmark numbers into a real report.

If the experiment has not been executed, mark the result as **Not measured**.

---

# 🔬 15. PRACTICAL LABORATORY — 30+ EXPERIMENTS

Minimum target: **30 practical labs.**

## Benchmarking Foundations

### Lab 01 — First Redis Benchmark

Run a basic Redis benchmark.

### Lab 02 — GET Benchmark

Measure read operations.

### Lab 03 — SET Benchmark

Measure write operations.

### Lab 04 — Client Concurrency

Test multiple client counts.

### Lab 05 — Pipeline Benchmark

Compare different pipeline sizes.

## Workload Engineering

### Lab 06 — Read-Heavy Workload

Generate a read-heavy workload.

### Lab 07 — Write-Heavy Workload

Generate a write-heavy workload.

### Lab 08 — Mixed Workload

Generate balanced traffic.

### Lab 09 — Hot-Key Workload

Generate concentrated access.

### Lab 10 — Payload Size Experiment

Compare different payload sizes.

### Lab 11 — Dataset Size Experiment

Observe performance as the dataset grows.

### Lab 12 — Open-Loop vs Closed-Loop

Compare request generation models.

## Latency and Statistics

### Lab 13 — Average Latency

Calculate average response time.

### Lab 14 — Percentile Analysis

Calculate p50, p95 and p99.

### Lab 15 — Repeated Runs

Execute repeated experiments.

### Lab 16 — Latency Histogram

Generate a histogram.

### Lab 17 — Latency CDF

Generate a cumulative distribution chart.

### Lab 18 — Variability Analysis

Calculate standard deviation and investigate variation.

## Profiling

### Lab 19 — CPU Profiling

Inspect CPU consumption.

### Lab 20 — Memory Profiling

Inspect Redis memory usage.

### Lab 21 — Network Profiling

Inspect network utilisation.

### Lab 22 — Disk I/O Profiling

Investigate persistence-related I/O.

### Lab 23 — Redis Slow Log

Analyse slow commands.

### Lab 24 — Application Profiling

Profile Python application code.

## Cross-Database Benchmarking

### Lab 25 — Redis vs PostgreSQL

Compare an equivalent application workload.

### Lab 26 — Redis vs MySQL

Compare selected data operations.

### Lab 27 — Redis vs MongoDB

Compare suitable document-access workloads.

### Lab 28 — Redis vs Memcached

Compare simple caching workloads.

### Lab 29 — Redis Streams vs Kafka

Compare event-processing responsibilities.

## Performance Intelligence

### Lab 30 — Automated Benchmark Report

Generate a complete report.

### Lab 31 — Performance Regression Detection

Compare a candidate run against a baseline.

### Lab 32 — Cost-Performance Analysis

Calculate cost per useful unit of work.

### Lab 33 — Final Architecture Decision

Recommend an architecture using experimental evidence.

---

# 🛠️ 16. TESTING AND VALIDATION STRATEGY

A benchmark platform itself must be tested.

Otherwise, your performance measurements may be wrong.

## 16.1 Unit Tests

Test:

- Latency calculations.
- Percentile calculations.
- Throughput calculations.
- Error-rate calculations.
- Configuration parsing.
- Result validation.
- Report generation.

## 16.2 Integration Tests

Test:

- Redis adapter.
- PostgreSQL adapter.
- MySQL adapter.
- MongoDB adapter.
- Connection lifecycle.
- Database cleanup.

## 16.3 Benchmark Correctness Tests

Verify:

- Expected number of requests.
- Correct success count.
- Correct failure count.
- Correct dataset creation.
- Correct result collection.
- No accidental cross-run contamination.

## 16.4 Performance Tests

Test the benchmark platform itself.

For example:

- Does the workload generator become the bottleneck?
- Does metrics collection distort latency?
- Does report generation consume excessive memory?
- Can the system handle large result datasets?

A benchmark generator must not become the hidden bottleneck in the experiment.

---

# 🧠 17. INDUSTRY-LEVEL PERFORMANCE CHALLENGES

Solve these without immediately increasing server resources.

## Challenge 01 — High Throughput, High Latency

A database processes many operations per second, but p99 latency is extremely high.

Investigate:

- Queueing.
- Concurrency.
- Tail latency.
- Slow operations.
- Resource saturation.

## Challenge 02 — Fast Database, Slow API

Redis command execution is fast, but the application API is slow.

Investigate:

- Network round trips.
- Serialisation.
- Connection pool.
- Application processing.
- External services.

## Challenge 03 — Benchmark Results Change Between Runs

Investigate:

- CPU scheduling.
- Background tasks.
- Cache state.
- Dataset state.
- Thermal conditions.
- Network variability.

## Challenge 04 — More Clients Reduce Performance

Investigate:

- Saturation.
- Context switching.
- Queueing.
- Connection pressure.
- CPU contention.

## Challenge 05 — Pipeline Improves Throughput but Worsens Latency

Explain:

- Batch size.
- Queueing.
- Response buffering.
- Request completion time.

## Challenge 06 — Redis Outperforms PostgreSQL in a Microbenchmark

Does that prove Redis should replace PostgreSQL?

Explain why the benchmark may not represent equivalent application responsibilities.

## Challenge 07 — Optimisation Produces No Improvement

Investigate whether the modified component was actually the bottleneck.

## Challenge 08 — Cost Increases Faster Than Throughput

Investigate:

- Inefficient scaling.
- Overprovisioning.
- Coordination overhead.
- Network costs.
- Replication overhead.

## Challenge 09 — p50 Improves but p99 Gets Worse

Explain how average and tail behaviour can move in different directions.

## Challenge 10 — Benchmark Tool Reports High OPS but Application Is Still Slow

Investigate:

- Workload mismatch.
- Application processing.
- Network path.
- Data modelling.
- Connection behaviour.

---

# 🏗️ 18. COMPLETE CAPSTONE — DATABASE ARCHITECTURE EVALUATION & PERFORMANCE INTELLIGENCE PLATFORM

This is the final project of Redis Level 04.

## Mission

Build a platform that evaluates database technologies and architectures using reproducible experiments.

It must combine the knowledge from all three Level 04 modules.

### Module 01 Contribution

Database technology comparison:

- Redis.
- PostgreSQL.
- MySQL.
- MongoDB.
- Memcached.
- Cassandra.
- SQLite.
- Kafka.

### Module 02 Contribution

Workload and architecture engineering:

- Workload analysis.
- Capacity planning.
- Hot-key detection.
- TTL.
- Cache architecture.
- Failure scenarios.
- Sharding.

### Module 03 Contribution

Performance decision science:

- Benchmark execution.
- Latency analysis.
- Throughput measurement.
- Statistical evaluation.
- Profiling.
- Bottleneck detection.
- Cost-performance analysis.

## Capstone Functional Requirements

### Feature 01 — Database Registry

Register supported database technologies and connection configurations.

### Feature 02 — Workload Registry

Create and store reusable workload definitions.

### Feature 03 — Benchmark Execution

Execute workloads against selected databases.

### Feature 04 — Metrics Collection

Collect performance and resource measurements.

### Feature 05 — Statistical Analysis

Calculate latency distributions and statistical summaries.

### Feature 06 — Comparison Engine

Compare architectures using documented workloads.

### Feature 07 — Regression Detection

Detect meaningful changes against baseline runs.

### Feature 08 — Cost Analysis

Evaluate cost-performance.

### Feature 09 — Report Generation

Generate technical reports.

### Feature 10 — Dashboard

Visualise:

- Latency.
- Throughput.
- Resource usage.
- Error rate.
- Performance trends.
- Architecture comparisons.

## Final Capstone Architecture

```text
                 USER / ENGINEER
                        |
                        v
                WEB DASHBOARD / CLI
                        |
                        v
                 PLATFORM API
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
   DATABASE          WORKLOAD         BENCHMARK
   REGISTRY          MANAGER          EXECUTOR
       |                |                |
       +----------------+----------------+
                        |
                        v
                DATABASE ADAPTERS
                        |
        +---------------+---------------+
        |               |               |
        v               v               v
      REDIS          POSTGRESQL       MONGODB
        |               |               |
        +---------------+---------------+
                        |
                        v
                 METRICS COLLECTOR
                        |
                        v
                 RESULTS STORAGE
                        |
                        v
                 ANALYTICS ENGINE
                        |
        +---------------+---------------+
        |               |               |
        v               v               v
      LATENCY        THROUGHPUT       RESOURCE
      ANALYSIS        ANALYSIS        ANALYSIS
        |               |               |
        +---------------+---------------+
                        |
                        v
                DECISION ENGINE
                        |
                        v
                 REPORT GENERATOR
                        |
                        v
                 PERFORMANCE UI
```

## Capstone Deliverables

### Deliverable A — Source Code

Complete working implementation.

### Deliverable B — Database Adapters

Functional adapters for selected database technologies.

### Deliverable C — Workload Library

Reusable workloads.

### Deliverable D — Benchmark Reports

Actual experimental results.

### Deliverable E — Statistical Analysis

Latency and throughput distributions.

### Deliverable F — Profiling Reports

CPU, RAM, network and storage observations.

### Deliverable G — Architecture Comparisons

Documented comparisons.

### Deliverable H — Performance Regression Tests

Baseline and candidate comparisons.

### Deliverable I — Cost-Performance Report

Infrastructure cost and performance evaluation.

### Deliverable J — Final Engineering Recommendation

Explain the selected architecture and why it satisfies the application requirements.

---

# 📁 19. FINAL REPOSITORY STRUCTURE

```text
redis-level-04-evaluate/
│
├── README.md
│
├── module-01-database-comparison/
│   ├── README.md
│   ├── fundamentals/
│   ├── comparisons/
│   ├── implementations/
│   ├── experiments/
│   └── reports/
│
├── module-02-workload-engineering/
│   ├── README.md
│   ├── workload-profiler/
│   ├── capacity-planning/
│   ├── hot-key-engineering/
│   ├── ttl-engineering/
│   ├── caching-strategies/
│   ├── failure-simulations/
│   ├── sharding/
│   └── reports/
│
├── module-03-performance-decision-science/
│   ├── README.md
│   │
│   ├── benchmarking/
│   │   ├── redis/
│   │   ├── postgres/
│   │   ├── mysql/
│   │   ├── mongodb/
│   │   ├── memcached/
│   │   └── kafka/
│   │
│   ├── workloads/
│   │
│   ├── benchmark-engine/
│   │
│   ├── metrics/
│   │
│   ├── statistical-analysis/
│   │
│   ├── profiling/
│   │
│   ├── optimisation/
│   │
│   ├── cost-performance/
│   │
│   ├── reports/
│   │
│   ├── dashboards/
│   │
│   ├── experiments/
│   │
│   └── tests/
│
├── capstone/
│   ├── backend/
│   ├── frontend/
│   ├── database-adapters/
│   ├── benchmark-engine/
│   ├── analytics/
│   ├── dashboard/
│   ├── reports/
│   └── tests/
│
├── docs/
│   ├── architecture/
│   ├── adr/
│   ├── experiments/
│   └── technical-reports/
│
├── docker/
├── scripts/
├── .env.example
└── README.md
```

---

# 📈 20. IMPLEMENTATION REQUIREMENTS

## Minimum Meaningful LOC Target: 3,500+

| Component | LOC Target |
|---|---:|
| Benchmark engine | 500+ |
| Database adapters | 450+ |
| Workload generators | 400+ |
| Metrics collection | 350+ |
| Statistical analysis | 350+ |
| Profiling utilities | 300+ |
| Comparison engine | 300+ |
| Report generation | 300+ |
| CLI and dashboard integration | 350+ |
| Automated tests | 500+ |
| **Total** | **3,800+** |

The allocation above is a planning target.

The minimum requirement is 3,500+ meaningful implementation LOC.

Only real, functional and maintainable source code counts.

Do not inflate LOC through:

- Repeated boilerplate.
- Artificial padding.
- Duplicate code.
- Empty functions.
- Comments pretending to be implementation.

## Minimum Practical Work

- 30+ practical labs.
- Multiple database adapters.
- Reproducible benchmark workloads.
- Repeated experiments.
- Statistical reports.
- Profiling reports.
- Performance comparisons.
- Final capstone.
- Automated tests.

---

# 🎓 21. INTERVIEW AND KNOWLEDGE VALIDATION

## Benchmarking

1. What is database benchmarking?
2. What is a benchmark workload?
3. Benchmarking vs testing?
4. Benchmarking vs profiling?
5. What is a microbenchmark?
6. What is a stress test?
7. What is a soak test?
8. What is a spike test?
9. Why is benchmark reproducibility important?
10. Why should benchmarks include warm-up?

## Metrics

11. What is latency?
12. What is throughput?
13. What is RPS?
14. What is OPS?
15. What is concurrency?
16. What is p50?
17. What is p95?
18. What is p99?
19. Why can average latency be misleading?
20. What is saturation?

## Workload Engineering

21. What is an open-loop workload?
22. What is a closed-loop workload?
23. What is coordinated omission?
24. Why does payload size matter?
25. Why does key distribution matter?
26. What is workload skew?
27. Why are repeated runs important?

## Statistics

28. What is a median?
29. What is variance?
30. What is standard deviation?
31. What is a confidence interval?
32. What is statistical significance?
33. Why must percentile calculation methods be documented?

## Profiling

34. What is a performance bottleneck?
35. What is CPU profiling?
36. What is memory profiling?
37. What is network profiling?
38. What does Redis SLOWLOG measure?
39. What is a flame graph?
40. Why can a fast database produce a slow API?

## Architecture Decisions

41. How do you compare Redis and PostgreSQL fairly?
42. Why is a microbenchmark insufficient for architecture selection?
43. What is cost-performance?
44. What is performance regression?
45. How do you validate an optimisation?
46. Why can throughput improve while latency worsens?
47. How do you choose a database architecture using experimental evidence?

---

# ✅ 22. MODULE COMPLETION CHECKLIST

## Benchmarking Fundamentals

- [ ] Understand database benchmarking.
- [ ] Understand microbenchmarks.
- [ ] Understand component benchmarks.
- [ ] Understand application benchmarks.
- [ ] Understand stress testing.
- [ ] Understand soak testing.
- [ ] Understand spike testing.
- [ ] Design reproducible experiments.

## Performance Metrics

- [ ] Understand latency.
- [ ] Calculate average latency.
- [ ] Calculate p50.
- [ ] Calculate p95.
- [ ] Calculate p99.
- [ ] Calculate throughput.
- [ ] Understand concurrency.
- [ ] Calculate error rate.
- [ ] Measure resource utilisation.
- [ ] Understand saturation.

## Workload Engineering

- [ ] Build workload generators.
- [ ] Implement read-heavy workloads.
- [ ] Implement write-heavy workloads.
- [ ] Implement mixed workloads.
- [ ] Implement hot-key workloads.
- [ ] Understand open-loop generation.
- [ ] Understand closed-loop generation.
- [ ] Understand coordinated omission.
- [ ] Implement warm-up and repetition.

## Benchmark Tools

- [ ] Use redis-benchmark.
- [ ] Explore memtier_benchmark.
- [ ] Explore YCSB.
- [ ] Build custom benchmark workloads.
- [ ] Benchmark Redis commands.
- [ ] Test pipelining.
- [ ] Test concurrency.
- [ ] Test payload sizes.

## Statistical Analysis

- [ ] Calculate median.
- [ ] Calculate variance.
- [ ] Calculate standard deviation.
- [ ] Analyse percentiles.
- [ ] Generate histograms.
- [ ] Generate CDF charts.
- [ ] Compare repeated runs.
- [ ] Interpret confidence intervals.
- [ ] Investigate measurement variability.

## Profiling and Optimisation

- [ ] Inspect CPU.
- [ ] Inspect memory.
- [ ] Inspect network.
- [ ] Inspect disk I/O.
- [ ] Inspect Redis slow logs.
- [ ] Inspect command statistics.
- [ ] Profile application code.
- [ ] Identify bottlenecks.
- [ ] Validate optimisations.

## Architecture Evaluation

- [ ] Compare Redis and PostgreSQL.
- [ ] Compare Redis and MySQL.
- [ ] Compare Redis and MongoDB.
- [ ] Compare Redis and Memcached.
- [ ] Compare Redis and Kafka messaging.
- [ ] Calculate cost-performance.
- [ ] Evaluate architecture trade-offs.
- [ ] Generate technical reports.

## Final Completion

- [ ] Complete 30+ practical labs.
- [ ] Complete 3,500+ meaningful LOC.
- [ ] Pass automated tests.
- [ ] Produce reproducible benchmark reports.
- [ ] Complete profiling experiments.
- [ ] Complete statistical analysis.
- [ ] Complete final capstone.
- [ ] Produce final architecture recommendation.

---

# 🌟 23. LEVEL 04 — COMPLETE MISSION REVIEW

Congratulations! Module 03 is the final module of Redis Level 04.

Let's look at the complete journey.

```text
              REDIS LEVEL 04 — EVALUATE
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
       MODULE 01      MODULE 02      MODULE 03
          |              |              |
          v              v              v
      TECHNOLOGY      WORKLOAD       PERFORMANCE
      COMPARISON      ENGINEERING     BENCHMARKING
          |              |              |
          v              v              v
       Understand      Design         Measure
       alternatives    architecture   performance
          |              |              |
          +--------------+--------------+
                         |
                         v
                 FINAL CAPSTONE
                         |
                         v
             DATABASE ARCHITECTURE
             EVALUATION & PERFORMANCE
                INTELLIGENCE PLATFORM
```

## What You Should Now Be Capable Of

Given a real application requirement, you should be able to:

1. Identify the data model.
2. Compare suitable database technologies.
3. Analyse the application workload.
4. Estimate infrastructure capacity.
5. Design a caching architecture.
6. Identify hot keys and bottlenecks.
7. Build representative benchmark workloads.
8. Measure latency and throughput.
9. Analyse statistical variability.
10. Profile resource consumption.
11. Compare candidate architectures.
12. Evaluate operational and infrastructure costs.
13. Validate optimisation decisions.
14. Document the final architecture recommendation.

---

# 🏆 24. FINAL ENGINEERING PRINCIPLES

Remember these principles throughout your engineering career.

### Principle 01

A benchmark without a defined workload is not a reliable comparison.

### Principle 02

Average latency does not describe the complete latency distribution.

### Principle 03

High throughput does not automatically mean good user experience.

### Principle 04

A database benchmark is not an application benchmark.

### Principle 05

The benchmark generator itself can become a bottleneck.

### Principle 06

Different database technologies must be compared using equivalent responsibilities.

### Principle 07

Persistence and durability settings affect performance and must be documented.

### Principle 08

One benchmark run is not enough to establish a reliable conclusion.

### Principle 09

An optimisation must be measured before and after implementation.

### Principle 10

The best architecture is not necessarily the fastest architecture. It is the architecture that satisfies the actual requirements with acceptable cost and complexity.

---

# 🚀 FINAL MISSION — BECOME AN EVIDENCE-DRIVEN DATABASE ENGINEER

Imagine someone asks you:

**"Should we use Redis, PostgreSQL, MongoDB or Kafka for our new application?"**

You should no longer answer based on popularity or internet opinions.

You should ask:

- What data are we storing?
- What workload are we generating?
- What are the consistency requirements?
- What are the durability requirements?
- What latency targets matter?
- How much traffic do we expect?
- What are the failure scenarios?
- What does the benchmark evidence show?
- What does the infrastructure cost?
- What operational complexity can the team manage?

Then you design, implement, measure and justify.

```text
            KNOWLEDGE
                |
                v
            EXPERIMENT
                |
                v
             EVIDENCE
                |
                v
             ANALYSIS
                |
                v
             DECISION
                |
                v
           ENGINEERING
```

**Module 01 taught you to compare technologies.**

**Module 02 taught you to design around workloads.**

**Module 03 taught you to prove your decisions with measurements.**

And that completes the core mission of:

# 🧠 REDIS LEVEL 04 — EVALUATE

Don't just say your architecture is fast.

Measure it.

Don't just say your database is suitable.

Prove it.

Don't just optimise randomly.

Find the bottleneck.

**Build. Benchmark. Analyse. Validate. Engineer.** 🚀
