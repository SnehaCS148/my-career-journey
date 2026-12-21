# 🚀 APACHE CASSANDRA
# LEVEL 05 — MODULE 02 OF 03
# Monitoring, Observability and Performance Operations

> 🧠 Mission: Learn to monitor, understand, investigate, diagnose and optimise a running Cassandra cluster using production-grade observability and performance engineering practices.

---

# 🎬 WELCOME TO THE CONTROL ROOM!

Hey engineer! 😎

Pichhle module mein humne Cassandra infrastructure build karna seekha.

Humne:

- Servers prepare kiye.
- Nodes deploy kiye.
- Datacenters aur racks configure kiye.
- Cluster topology samjhi.
- Infrastructure automation explore ki.
- Node lifecycle aur maintenance procedures seekhe.

Ab imagine karo tumhara cluster successfully deploy ho gaya.

Application bhi chal rahi hai.

Users bhi requests bhej rahe hain.

Lekin suddenly...

```text
       🚨 PRODUCTION ALERT 🚨

       API RESPONSE TIME: HIGH

       DATABASE LATENCY: INCREASING

       CPU USAGE: 94%

       DISK SPACE: 89%

       PENDING COMPACTIONS: RISING

       USERS: "BRO, APP SLOW HAI!" 😭
```

Ab tum kya karoge?

- Server restart?
- Cassandra restart?
- More RAM?
- More nodes?
- Application ko blame? 😂

Ek professional engineer bina evidence ke random changes nahi karta.

Woh pehle system ko observe karta hai.

Metrics collect karta hai.

Logs inspect karta hai.

Request flow trace karta hai.

Bottleneck identify karta hai.

Aur phir evidence-based solution implement karta hai.

**Yahi hai Observability and Performance Operations.**

---

# 🗺️ LEVEL 05 — THREE-MODULE MASTER STRUCTURE

```text
                  LEVEL 05
                   OPERATE
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
       MODULE 01  MODULE 02  MODULE 03
          |          |          |
       DEPLOY     OBSERVE    PROTECT
          |          |          |
          ▼          ▼          ▼
     Infrastructure Observability Reliability
     Engineering    Engineering Engineering
          |          |          |
          └──────────┼──────────┘
                     |
                     ▼
             PRODUCTION ENGINEER
```

## Module 01 — Cluster Deployment and Infrastructure Engineering

Completed topics:

- Production infrastructure.
- Linux server preparation.
- Hardware and capacity planning.
- Cassandra cluster architecture.
- Network engineering.
- Cluster deployment.
- Datacenter and rack configuration.
- Infrastructure as Code.
- Terraform and Ansible.
- Docker and Kubernetes fundamentals.
- Node lifecycle.
- Scaling and maintenance.
- Upgrade planning.

## Module 02 — Monitoring, Observability and Performance Operations

This module covers:

1. Monitoring fundamentals.
2. Observability engineering.
3. Metrics, logs and traces.
4. Cassandra monitoring architecture.
5. JMX and management interfaces.
6. Prometheus.
7. Grafana.
8. Cassandra metrics.
9. JVM and garbage collection monitoring.
10. Linux infrastructure monitoring.
11. Logging engineering.
12. Distributed tracing.
13. Alert engineering.
14. Performance troubleshooting.
15. Query performance investigation.
16. Compaction and storage monitoring.
17. Capacity and growth monitoring.
18. Operational dashboards.
19. SLI, SLO and operational reporting.
20. Production performance laboratories.

## Module 03 — Production Reliability, Security and Disaster Recovery

The final module will combine the remaining previous roadmap subjects.

Topics:

- Backup and restoration.
- Incremental backups.
- Disaster recovery.
- RPO and RTO.
- Multi-datacenter recovery.
- Authentication.
- Authorisation.
- RBAC.
- TLS.
- Encryption.
- Secrets management.
- Network security.
- Production hardening.
- SRE.
- Reliability engineering.
- Incident management.
- Root cause analysis.
- Chaos engineering.
- Runbooks.
- Postmortems.
- Production readiness.

**Module 03 will absorb the complete previous security module. No separate fourth or fifth module will be created.**

---

# 🎯 MODULE 02 — LEARNING OUTCOMES

By completing this module, you should be able to:

- Explain monitoring and observability.
- Understand the difference between metrics, logs and traces.
- Explain Cassandra's monitoring architecture.
- Understand JMX.
- Collect Cassandra metrics.
- Configure Prometheus-based monitoring.
- Build Grafana dashboards.
- Monitor node health.
- Monitor JVM behaviour.
- Monitor garbage collection.
- Monitor CPU, RAM, disk and network.
- Investigate read and write latency.
- Identify compaction problems.
- Understand pending tasks and thread-pool saturation.
- Monitor replication and repair operations.
- Build useful alerts.
- Investigate slow application requests.
- Understand performance bottlenecks.
- Perform basic capacity analysis.
- Create production operational reports.
- Build a complete Cassandra observability platform.

---

# 🧩 CHAPTER 01 — UNDERSTANDING MONITORING

## 1.1 What Is Monitoring?

Let's start with a simple example.

Imagine tumhare ghar mein electricity connection hai.

Tumhe kaise pata chalega ki electricity supply available hai?

- Bulb check karoge.
- Fan check karoge.
- Meter check karoge.

Ye sab observation hai.

Ab imagine karo ek hospital.

Hospital ko continuously monitor karna padta hai:

- Patient temperature.
- Heart rate.
- Blood pressure.
- Oxygen level.

Kyun?

Because problems ko identify karna important hai.

Exactly the same principle software infrastructure mein apply hota hai.

**Monitoring is the continuous collection and examination of system information to understand its health and behaviour.**

### Visual Analogy

```text
          HUMAN BODY
               |
       ┌───────┼────────┐
       |       |        |
       ▼       ▼        ▼
     Pulse  Temperature BP
       |       |        |
       └───────┼────────┘
               |
         Health Status
```

Now database:

```text
        CASSANDRA CLUSTER
               |
       ┌───────┼────────┐
       |       |        |
       ▼       ▼        ▼
     CPU     Latency   Storage
       |       |        |
       ▼       ▼        ▼
     Memory  Throughput Network
       |       |        |
       └───────┼────────┘
               |
         CLUSTER HEALTH
```

Monitoring helps us answer:

- Is the cluster running?
- Are nodes available?
- Is CPU overloaded?
- Is disk filling up?
- Are requests becoming slower?
- Are background operations falling behind?
- Is the application experiencing errors?

## 1.2 Why Is Monitoring Important?

Without monitoring, a database can experience problems without the engineering team noticing immediately.

Consider:

```text
DAY 01
Disk usage = 50%

DAY 02
Disk usage = 60%

DAY 03
Disk usage = 72%

DAY 04
Disk usage = 85%

DAY 05
Disk usage = 97%

DAY 06
DISK FULL 🚨
```

Monitoring helps identify the growth trend before storage becomes exhausted.

### Five Important Purposes

1. Health detection.
2. Performance analysis.
3. Capacity planning.
4. Failure detection.
5. Operational decision-making.

## 1.3 Monitoring vs Troubleshooting

Monitoring and troubleshooting are related but different.

| Monitoring | Troubleshooting |
|---|---|
| Continuously observes the system | Investigates a specific problem |
| Collects system information | Analyses evidence |
| Detects abnormal behaviour | Identifies possible root causes |
| Produces alerts | Produces corrective actions |

Example:

Monitoring tells you:

> P99 write latency has increased.

Troubleshooting investigates:

> Is the increase caused by disk saturation, network delay, overloaded coordinators, compaction activity or application behaviour?

## 1.4 Reactive vs Proactive Monitoring

### Reactive

You respond after a problem occurs.

```text
Problem
   |
   ▼
Alert
   |
   ▼
Engineer Investigates
```

### Proactive

You identify warning signs before the system reaches a critical condition.

```text
Early Warning
      |
      ▼
Trend Analysis
      |
      ▼
Preventive Action
      |
      ▼
Potential Incident Avoided
```

Neither approach eliminates all failures.

Good production operations combine both.

---

# 🧩 CHAPTER 02 — MONITORING VS OBSERVABILITY

This is one of the most important concepts in production engineering.

People frequently use monitoring and observability as if they mean exactly the same thing.

They are related, but not identical.

## 2.1 What Is Observability?

Observability is the ability to understand a system's internal state using information produced by that system.

Simple language:

**Monitoring tells us that something is wrong. Observability helps us investigate why it might be wrong.**

Imagine a car dashboard.

```text
              CAR DASHBOARD
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        Speed     Fuel      Engine
          |         |         |
          ▼         ▼         ▼
        80 km/h   20%       Warning
```

Dashboard monitoring tells you that the engine warning light is active.

But you need diagnostic information to understand the actual issue.

A modern vehicle diagnostic system provides more detailed information.

Database observability works similarly.

## 2.2 The Three Pillars

Traditional observability discussions commonly identify three major signal categories:

1. Metrics.
2. Logs.
3. Traces.

```text
                OBSERVABILITY
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
        METRICS      LOGS       TRACES
          |           |           |
          ▼           ▼           ▼
       Numbers      Events     Request Flow
          |           |           |
          └───────────┼───────────┘
                      |
                      ▼
               SYSTEM UNDERSTANDING
```

These signals complement one another.

## 2.3 Metrics

Metrics are numerical measurements collected over time.

Examples:

```text
CPU Usage = 75%

Disk Usage = 82%

Read Latency = 12 ms

Write Latency = 8 ms

Pending Compactions = 14
```

Metrics help identify:

- Trends.
- Spikes.
- Saturation.
- Traffic changes.
- Performance degradation.

## 2.4 Logs

Logs are records of events produced by an application or system.

Example:

```text
2026-12-21 10:30:15 ERROR
Connection timeout while contacting node.
```

Logs help investigate:

- Errors.
- Warnings.
- Startup problems.
- Configuration issues.
- Exceptions.
- Operational events.

## 2.5 Traces

A distributed trace represents the journey of a request through different services.

Imagine:

```text
             USER REQUEST
                  |
                  ▼
              API SERVER
                  |
                  ▼
             AUTH SERVICE
                  |
                  ▼
             APPLICATION
                  |
                  ▼
             CASSANDRA
                  |
                  ▼
              RESPONSE
```

If the complete request takes 500 ms, tracing helps identify which service or operation contributed to that duration.

A trace contains spans.

A span represents an operation or time interval within a trace.

Example:

```text
Trace: Request-123

API Span          500 ms
 ├── Auth Span     30 ms
 ├── App Span      70 ms
 └── DB Span      350 ms
```

These are illustrative values.

The database operation appears to contribute significantly to the total duration, so it deserves investigation.

## 2.6 Metrics vs Logs vs Traces

| Property | Metrics | Logs | Traces |
|---|---|---|---|
| Primary purpose | Measure behaviour | Record events | Follow request execution |
| Data type | Numerical/time-series | Event records | Spans and relationships |
| Best for | Trends and alerts | Detailed investigation | Distributed request analysis |
| Example | P99 latency | Timeout exception | API-to-database request flow |

## 2.7 How They Work Together

Imagine your application becomes slow.

### Step 1 — Metrics

You observe:

```text
P99 latency: 700 ms
```

### Step 2 — Traces

You discover:

```text
API time: 100 ms
Database time: 500 ms
Other work: 100 ms
```

### Step 3 — Logs

You discover repeated timeout warnings around the same period.

### Step 4 — Investigation

You correlate the evidence and investigate the database, network and application configuration.

**Observability is about combining evidence, not blindly trusting one graph.**

---

# 🧩 CHAPTER 03 — UNDERSTANDING METRICS

Before using Prometheus or Grafana, understand the mathematics behind monitoring.

## 3.1 What Is a Metric?

A metric is a measurement associated with a particular property of a system.

Example:

```text
cassandra_client_request_count = 10000
```

This might represent a request counter, depending on the exact metric definition.

Metrics generally have:

- Name.
- Value.
- Type.
- Labels or dimensions.
- Timestamp.

Example conceptual representation:

```text
http_requests_total{
    service="learning-api",
    method="GET",
    status="200"
} 1500
```

## 3.2 Counter

A counter is a monotonically increasing measurement.

It generally increases over time and resets when the instrumented process restarts.

Example:

```text
Total Requests

100
150
200
250
```

A counter is useful for:

- Total requests.
- Total errors.
- Total completed operations.
- Total bytes transferred.

Important:

A counter normally should not decrease during the lifetime of the process.

For a rate, calculate how quickly it increases.

## 3.3 Gauge

A gauge represents a value that can increase or decrease.

Example:

```text
CPU Usage

30%
60%
45%
90%
```

Gauges are useful for:

- Current CPU usage.
- Current memory usage.
- Queue size.
- Current connections.
- Disk utilisation.

## 3.4 Histogram

A histogram groups observations into buckets.

It is useful for understanding distributions.

Imagine measuring 100 database request durations.

```text
0–10 ms      ███████████████
10–50 ms     ███████████████████████
50–100 ms    █████████
100–500 ms   ███
500+ ms      █
```

This tells us how requests are distributed across latency ranges.

Prometheus histograms expose bucket counters, a total observation count and a sum.

They can be used to estimate quantiles.

## 3.5 Summary

A summary records observations and may expose calculated quantiles, depending on the instrumentation.

Summaries and histograms have different aggregation properties.

For fleet-wide percentile analysis, histograms are often more suitable because bucket counts can be aggregated across instances before calculating an estimated quantile.

## 3.6 Metric Types Summary

| Type | Behaviour | Example |
|---|---|---|
| Counter | Increases monotonically | Total requests |
| Gauge | Increases or decreases | Current memory |
| Histogram | Distribution through buckets | Request duration |
| Summary | Observations and configured quantiles | Request duration |

## 3.7 Rate vs Total Count

Suppose a request counter changes:

```text
At 10:00 = 1,000
At 10:01 = 1,600
```

Requests during that interval:

```text
1,600 - 1,000 = 600
```

Approximate average request rate:

```text
600 / 60 seconds

= 10 requests per second
```

In Prometheus:

```promql
rate(http_requests_total[5m])
```

This calculates an average per-second increase over the selected five-minute range.

For counters, `rate()` also handles counter resets.

## 3.8 Cardinality

Cardinality refers to the number of distinct time series created by metric label combinations.

Example:

```text
http_requests_total{
    method="GET",
    status="200"
}
```

If you add a unique user ID label for millions of users, the number of time series can become enormous.

This can create:

- High memory usage.
- Expensive queries.
- Increased storage requirements.
- Monitoring instability.

Avoid high-cardinality labels such as:

- Unique request IDs.
- User IDs.
- Session IDs.
- Arbitrary query strings.

Use logs or traces for high-cardinality contextual information when appropriate.

---

# 🧩 CHAPTER 04 — LATENCY AND PERFORMANCE MEASUREMENTS

Latency is one of the most important database performance measurements.

## 4.1 What Is Latency?

Latency is the time taken for an operation to complete.

Example:

```text
Application sends request
        |
        ▼
Cassandra processes request
        |
        ▼
Response returns
```

If the operation takes 20 milliseconds:

```text
Latency = 20 ms
```

## 4.2 Average Latency

Average latency:

```text
Average = Total Request Duration / Number of Requests
```

Example:

Five requests:

```text
10 ms
12 ms
15 ms
18 ms
100 ms
```

Average:

```text
(10 + 12 + 15 + 18 + 100) / 5

= 31 ms
```

But notice something.

Four requests completed in 10–18 ms.

One request took 100 ms.

The average hides part of the story.

## 4.3 Percentiles

Percentiles help describe the distribution of observations.

### P50

50% of observations are at or below this value.

It is commonly called the median.

### P95

95% of observations are at or below this value.

### P99

99% of observations are at or below this value.

### P99.9

99.9% of observations are at or below this value.

Imagine:

```text
P50  = 10 ms
P95  = 40 ms
P99  = 150 ms
P99.9 = 500 ms
```

This indicates that a small fraction of requests take considerably longer than typical requests.

These are illustrative values.

### Visualisation

```text
FAST REQUESTS                          SLOW REQUESTS
     |                                       |
     ▼                                       ▼

[ P50 ]────────[ P95 ]────────[ P99 ]────────[ P99.9 ]
  10ms           40ms          150ms           500ms
```

## 4.4 Tail Latency

Tail latency refers to the slower end of a latency distribution.

Why does it matter?

Imagine 100,000 users accessing your platform.

Even if most requests are fast, a small percentage of slow requests may affect many users.

Therefore, production performance cannot be judged using averages alone.

## 4.5 Latency Budget

An application's total response time is composed of several parts.

Example:

```text
API Response Budget = 300 ms

Authentication     = 30 ms
Application Logic  = 50 ms
Database            = 150 ms
Network             = 40 ms
Other               = 30 ms
```

Total:

```text
30 + 50 + 150 + 40 + 30

= 300 ms
```

This is an illustrative latency budget.

It helps teams decide where performance improvements are needed.

## 4.6 Client-Side vs Server-Side Latency

These measurements are not necessarily identical.

Client-side latency may include:

- Connection establishment.
- DNS.
- Network delay.
- Driver queueing.
- Retry attempts.
- Application processing.
- Database response.

Server-side latency may measure a narrower part of request processing.

Always understand exactly what a metric measures before comparing it with another metric.

---

# 🧩 CHAPTER 05 — CASSANDRA MONITORING ARCHITECTURE

Now let's connect monitoring concepts to Cassandra.

## 5.1 Cassandra Produces Operational Information

Cassandra exposes operational information through several mechanisms.

Important sources include:

- JMX metrics and management interfaces.
- Logs.
- Nodetool commands.
- Operating-system metrics.
- Application driver metrics.
- External monitoring agents.

## 5.2 High-Level Monitoring Architecture

```text
                  CASSANDRA CLUSTER
                          |
            ┌─────────────┼─────────────┐
            |             |             |
            ▼             ▼             ▼
          NODE 1        NODE 2        NODE 3
            |             |             |
            ▼             ▼             ▼
           JMX           JMX           JMX
            |             |             |
            └─────────────┼─────────────┘
                          |
                          ▼
                  METRICS EXPORTER
                          |
                          ▼
                     PROMETHEUS
                          |
                          ▼
                      GRAFANA
                          |
                          ▼
                 DASHBOARDS & ALERTS
```

Additional signals:

```text
Cassandra Logs ───────────► Log Platform

Application Traces ───────► Trace Platform

Linux Metrics ────────────► Metrics Platform
```

## 5.3 Why Monitor Every Node?

Because Cassandra is distributed.

A cluster-wide average can hide problems affecting an individual node.

Example:

```text
NODE 1 CPU = 30%
NODE 2 CPU = 35%
NODE 3 CPU = 98%
```

Average CPU:

```text
(30 + 35 + 98) / 3

= 54.3%
```

If you look only at the average, you may miss the overloaded node.

Monitor:

- Cluster-level behaviour.
- Datacenter-level behaviour.
- Node-level behaviour.

## 5.4 Monitoring Scope

| Scope | Examples |
|---|---|
| Cluster | Overall availability and workload |
| Datacenter | Regional load and replication |
| Node | CPU, memory, disk and requests |
| Table | Reads, writes and storage |
| Application | API latency and errors |
| Infrastructure | Network and hardware |

---

# 🧩 CHAPTER 06 — JMX: JAVA MANAGEMENT EXTENSIONS

This is a core Cassandra monitoring concept.

## 6.1 What Is JMX?

JMX stands for Java Management Extensions.

It is a Java technology for monitoring and managing applications running on the JVM.

Cassandra runs on the JVM.

Therefore, JMX provides access to Cassandra management and operational information.

Think of JMX as a control and inspection interface.

```text
            CASSANDRA PROCESS
                    |
                    ▼
                   JVM
                    |
                    ▼
                   JMX
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        Metrics  Management  Operations
```

## 6.2 What Is an MBean?

MBean means Managed Bean.

It is a managed Java object exposed through JMX.

MBeans can expose attributes and operations.

For example:

```text
MBean
  |
  ├── Attribute: ActiveCount
  |
  ├── Attribute: CompletedTasks
  |
  └── Operation: Management Action
```

The actual attributes and operations depend on the MBean.

## 6.3 Cassandra JMX

Cassandra exposes many operational metrics and management interfaces through JMX.

Examples of monitored areas include:

- Client requests.
- Storage.
- Compaction.
- Cache behaviour.
- Thread pools.
- Dropped messages.
- JVM information.

The exact MBean names and attributes vary with Cassandra versions.

## 6.4 JMX and Nodetool

`nodetool` is a Cassandra administrative command-line tool.

It communicates with Cassandra's management interface.

Example:

```bash
nodetool info
```

```bash
nodetool status
```

```bash
nodetool tpstats
```

```bash
nodetool compactionstats
```

These commands help inspect operational state.

## 6.5 JMX Security

JMX is powerful.

An exposed management interface may create serious security risks.

Production considerations:

- Restrict network access.
- Avoid public exposure.
- Use supported authentication and authorisation controls.
- Use secure transport where applicable.
- Protect credentials.
- Follow Cassandra version-specific JMX configuration guidance.

Do not assume JMX is safe merely because it is used internally.

## 6.6 JMX Monitoring Lab

Tasks:

1. Identify Cassandra's JMX configuration.
2. Inspect available MBeans.
3. Identify relevant metrics.
4. Run Nodetool commands.
5. Compare the information.
6. Document the relationship.

Deliverable:

`docs/jmx-monitoring-study.md`

---

# 🧩 CHAPTER 07 — PROMETHEUS FUNDAMENTALS

Now we introduce a major monitoring technology.

## 7.1 What Is Prometheus?

Prometheus is an open-source monitoring and alerting system designed around time-series metrics.

It collects metrics from configured targets.

It stores measurements with timestamps.

It provides PromQL for querying metrics.

Official project:

https://prometheus.io/

## 7.2 What Is Time-Series Data?

Time-series data is data collected over time.

Example:

```text
10:00 → CPU 30%
10:01 → CPU 35%
10:02 → CPU 45%
10:03 → CPU 80%
10:04 → CPU 95%
```

This creates a timeline of system behaviour.

Prometheus stores time-series samples.

## 7.3 Prometheus Architecture

```text
             MONITORED SYSTEMS
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
       Cassandra   Linux    Application
       Exporter    Exporter   Metrics
          |         |         |
          └─────────┼─────────┘
                    |
                    ▼
                PROMETHEUS
                    |
          ┌─────────┼─────────┐
          |                   |
          ▼                   ▼
       PROMQL              ALERT RULES
          |                   |
          ▼                   ▼
       QUERIES            ALERTMANAGER
          |
          ▼
       GRAFANA
```

## 7.4 What Is an Exporter?

An exporter exposes metrics in a format Prometheus can scrape.

Examples:

- Node Exporter.
- JMX Exporter.
- Application-specific exporters.

### Node Exporter

Node Exporter exposes operating-system and hardware-related metrics.

Examples:

- CPU.
- Memory.
- Disk.
- Network.

Project:

https://github.com/prometheus/node_exporter

### JMX Exporter

JMX Exporter can expose metrics from Java applications through JMX.

It is commonly used to collect JVM and application metrics.

Project:

https://github.com/prometheus/jmx_exporter

**Important:** An exporter is not Cassandra itself. It is a component that exposes metrics for collection.

## 7.5 Pull-Based Monitoring

Prometheus commonly uses a pull model.

It periodically requests metrics from targets.

```text
             PROMETHEUS
                  |
                  | Scrape Request
                  ▼
               EXPORTER
                  |
                  | Metrics Response
                  ▼
             PROMETHEUS
```

## 7.6 Scrape Interval

The scrape interval determines how frequently Prometheus collects metrics from a target.

Example:

```yaml
scrape_interval: 15s
```

This is an illustrative configuration.

The right interval depends on:

- Monitoring requirements.
- Number of targets.
- Metric volume.
- Resource constraints.
- Required detection speed.

A very short interval is not automatically better.

## 7.7 Prometheus Configuration

Example configuration:

```yaml
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: "prometheus"
    static_configs:
      - targets:
          - "localhost:9090"

  - job_name: "node-exporter"
    static_configs:
      - targets:
          - "node1:9100"
          - "node2:9100"
          - "node3:9100"
```

This configuration demonstrates Prometheus and Node Exporter targets.

It does not configure Cassandra JMX monitoring yet.

## 7.8 Prometheus Data Model

Example:

```text
node_cpu_seconds_total{
    instance="node1:9100",
    mode="idle",
    cpu="0"
}
```

Components:

- Metric name.
- Instance label.
- Mode label.
- CPU label.
- Value.
- Timestamp.

## 7.9 PromQL

PromQL is Prometheus Query Language.

It allows us to query and analyse time-series metrics.

Example:

```promql
up
```

This shows whether configured targets are reachable.

Example:

```promql
rate(http_requests_total[5m])
```

This calculates the per-second increase over a five-minute window.

Example:

```promql
sum(rate(http_requests_total[5m]))
```

This aggregates the request rate across matching series.

## 7.10 CPU Monitoring Example

A common Linux CPU utilisation query using Node Exporter metrics:

```promql
100 * (
  1 -
  avg by (instance) (
    rate(node_cpu_seconds_total{
      mode="idle"
    }[5m])
  )
)
```

This estimates non-idle CPU percentage per instance.

The interpretation depends on the metric and collection environment.

## 7.11 Memory Monitoring Example

```promql
100 * (
  1 -
  node_memory_MemAvailable_bytes
  /
  node_memory_MemTotal_bytes
)
```

This estimates memory utilisation using available memory.

## 7.12 Disk Space Monitoring Example

```promql
100 * (
  1 -
  node_filesystem_avail_bytes
  /
  node_filesystem_size_bytes
)
```

This query should be filtered to the relevant filesystem.

For Cassandra, monitor the actual data and commit-log mount points rather than blindly aggregating every filesystem.

---

# 🧩 CHAPTER 08 — INSTALLING AND CONFIGURING MONITORING COMPONENTS

Let's design a controlled monitoring laboratory.

## 8.1 Laboratory Architecture

```text
             CASSANDRA NODE 1
                    |
             ┌──────┴──────┐
             |             |
             ▼             ▼
          JMX MBeans    Node Exporter
             |
             ▼
         JMX Exporter
             |
             └──────────┐
                        |
                        ▼
                  PROMETHEUS
                        |
                        ▼
                     GRAFANA
```

Repeat the relevant node-level setup for each Cassandra node.

## 8.2 Components

| Component | Purpose |
|---|---|
| Cassandra | Database |
| JMX | Management and metrics interface |
| JMX Exporter | Exposes selected JMX metrics |
| Node Exporter | Exposes Linux metrics |
| Prometheus | Collects and stores metrics |
| Grafana | Visualises metrics |

## 8.3 Important Deployment Decisions

Before installation:

1. Which Cassandra version?
2. Which JDK?
3. Which JMX Exporter version?
4. Which Prometheus version?
5. Which Grafana version?
6. Where will metrics be stored?
7. How will access be restricted?
8. How will exporter endpoints be secured?
9. How will monitoring failures be detected?

Pin and document versions.

Do not automatically install the latest release into a production system without compatibility testing.

## 8.4 JMX Exporter Deployment

JMX Exporter can be deployed in different modes depending on the supported release and integration.

A Java agent configuration may look conceptually like:

```bash
java \
  -javaagent:/opt/jmx_exporter/jmx_prometheus_javaagent.jar=9404:/etc/jmx_exporter/config.yaml \
  -jar application.jar
```

This illustrates the Java agent pattern.

It is not a complete Cassandra startup command.

For Cassandra, integrate the exporter using the method documented for the selected Cassandra and JMX Exporter versions.

Do not blindly replace Cassandra's startup command.

## 8.5 Exporter Configuration

Example conceptual configuration:

```yaml
startDelaySeconds: 0

rules:
  - pattern: ".*"
```

This is intentionally broad and suitable only as a simple illustration.

For a serious deployment, create targeted rules that expose the metrics you actually need.

Avoid collecting huge numbers of unnecessary MBeans.

## 8.6 Prometheus Cassandra Target

A conceptual scrape configuration:

```yaml
scrape_configs:
  - job_name: "cassandra"
    static_configs:
      - targets:
          - "node1:9404"
          - "node2:9404"
          - "node3:9404"
```

The actual target port must match the exporter configuration.

## 8.7 Validation

Check:

```text
Prometheus Targets
        |
        ▼
Exporter Reachable?
        |
        ▼
Metrics Available?
        |
        ▼
Metric Names Correct?
        |
        ▼
Values Updating?
```

A target being `UP` does not prove every expected Cassandra metric is available.

Validate the actual metric families.

---

# 🧩 CHAPTER 09 — GRAFANA DASHBOARD ENGINEERING

Metrics without useful visualisation can be difficult to interpret.

This is where Grafana becomes valuable.

## 9.1 What Is Grafana?

Grafana is an observability and visualisation platform.

It can connect to data sources such as:

- Prometheus.
- Loki.
- Tempo.
- Elasticsearch.
- Other supported systems.

Official website:

https://grafana.com/

## 9.2 What Is a Dashboard?

A dashboard displays selected information in a visual format.

Example:

```text
┌──────────────────────────────────────────┐
│          CASSANDRA CLUSTER               │
├────────────┬────────────┬────────────────┤
│ CPU        │ MEMORY     │ DISK            │
│ 65%        │ 72%        │ 80%             │
├────────────┴────────────┴────────────────┤
│                                          │
│       REQUEST LATENCY OVER TIME          │
│                                          │
├──────────────────────────────────────────┤
│                                          │
│       READ / WRITE THROUGHPUT            │
│                                          │
├──────────────────────────────────────────┤
│                                          │
│       PENDING COMPACTIONS                │
│                                          │
└──────────────────────────────────────────┘
```

These values are illustrative.

## 9.3 Dashboard Panels

Common panel types:

- Time-series graphs.
- Stat panels.
- Gauges.
- Tables.
- Heatmaps.
- Histograms.
- Logs panels.
- Text panels.

## 9.4 Recommended Cassandra Dashboards

Create separate dashboards for:

### Dashboard 01 — Cluster Overview

Include:

- Node availability.
- Datacenter overview.
- Request throughput.
- Read latency.
- Write latency.
- Error rate.

### Dashboard 02 — Node Health

Include:

- CPU.
- Memory.
- Disk.
- Network.
- JVM heap.
- Garbage collection.

### Dashboard 03 — Cassandra Internals

Include:

- Compaction activity.
- Pending compactions.
- Flush activity.
- Dropped messages.
- Thread-pool statistics.
- Cache metrics.

### Dashboard 04 — Storage

Include:

- Data size.
- Disk utilisation.
- SSTable count.
- Compaction trends.
- Storage growth.

### Dashboard 05 — Application Experience

Include:

- API latency.
- Request rate.
- Error rate.
- Driver timeouts.
- Connection pool metrics.

## 9.5 Dashboard Design Principles

A good dashboard should:

- Answer a specific operational question.
- Show meaningful units.
- Use readable labels.
- Show time ranges.
- Support node-level filtering.
- Avoid excessive visual clutter.
- Link related signals.
- Make abnormal behaviour easy to identify.

Avoid displaying 100 graphs simply because you can.

A dashboard should support decisions, not become a colourful wallpaper. 😂

## 9.6 Dashboard Variables

Grafana variables can make dashboards reusable.

Example:

```text
$datacenter
$instance
$environment
```

A user can select a datacenter or node without creating a separate dashboard for each.

## 9.7 Dashboard as Code

Grafana dashboards can be provisioned and version-controlled.

Benefits:

- Reproducibility.
- Reviewability.
- Consistency.
- Easier deployment.
- Change history.

### Lab 01 — Cassandra Overview Dashboard

Create a dashboard with:

1. Cluster availability.
2. CPU utilisation.
3. Memory utilisation.
4. Disk utilisation.
5. Request rate.
6. Read latency.
7. Write latency.
8. Pending compactions.

Deliverable:

`grafana/dashboards/cassandra-overview.json`

Use actual collected metrics and document any unavailable panels.

---

# 🧩 CHAPTER 10 — CASSANDRA METRICS ENGINEERING

Now comes the most Cassandra-specific part.

You must know which operational signals matter.

A metric is useful only when you understand what it measures.

## 10.1 Client Request Metrics

Monitor:

- Read requests.
- Write requests.
- Request latency.
- Request failures.
- Timeouts.
- Unavailable exceptions.
- Dropped messages.

Questions:

- Are reads increasing?
- Are writes increasing?
- Is latency rising?
- Are failures correlated with traffic?
- Are nodes behaving differently?

## 10.2 Read Latency

Read latency measures time associated with read operations according to the specific metric's definition.

Monitor:

- Mean read latency.
- Read latency distribution, where available.
- Read throughput.
- Read timeouts.
- Node-level differences.

## 10.3 Write Latency

Write latency helps measure write-path behaviour.

Monitor:

- Mean write latency.
- Write throughput.
- Write failures.
- Write timeouts.
- Coordinator and replica behaviour.

Do not compare metrics from different layers as if they were identical.

## 10.4 Dropped Messages

Cassandra uses internode messaging.

If messages are dropped because the system cannot process them in time or under other relevant conditions, this may indicate a serious operational problem.

Monitor dropped-message metrics and their message categories.

Do not assume every timeout produces a dropped-message counter increment.

Investigate the metric definition for the installed release.

## 10.5 Thread Pools

Cassandra uses executors and thread pools to process work.

Monitor:

- Active tasks.
- Pending tasks.
- Completed tasks.
- Blocked tasks.
- Rejected tasks, where applicable.

### Visual Example

```text
          REQUESTS
              |
              ▼
         TASK QUEUE
              |
       ┌──────┼──────┐
       |      |      |
       ▼      ▼      ▼
     WORKER WORKER WORKER
       |      |      |
       └──────┼──────┘
              |
              ▼
          COMPLETED
```

Imagine:

```text
Incoming tasks = 1000

Processing capacity = 500

Pending tasks = 500
```

The queue is accumulating work.

This could be caused by:

- CPU saturation.
- Disk bottlenecks.
- Network delays.
- Excessive workload.
- Resource contention.

## 10.6 Compaction Metrics

Compaction combines SSTables and manages storage structures.

Monitor:

- Pending compactions.
- Active compactions.
- Compaction throughput.
- Compaction duration.
- Compaction errors.
- Disk space during compaction.

### Why Pending Compactions Matter

Imagine:

```text
New Compaction Tasks = 100

Completed Tasks = 20

Remaining Tasks = 80
```

If tasks continue arriving faster than they complete, the backlog may grow.

This can indicate that the cluster is struggling to keep up with background storage work.

A temporary increase is not automatically an incident.

Investigate duration, workload, disk behaviour and backlog trends.

## 10.7 Flush Metrics

Memtables are flushed to disk as SSTables.

Monitor:

- Flush activity.
- Flush duration.
- Flush failures.
- Pending flush operations.

High flush activity may be normal under heavy write workloads.

The important question is whether the system is keeping up.

## 10.8 Cache Metrics

Cassandra has cache-related metrics.

Examples include:

- Key cache.
- Row cache, when configured and applicable.
- Other cache-related behaviour.

Monitor:

- Cache hit rate.
- Cache size.
- Cache activity.

A low hit rate is not automatically a problem.

Cache value depends on the workload and whether the relevant cache is enabled.

## 10.9 Storage Metrics

Monitor:

- SSTable count.
- Data directory usage.
- Commit-log usage.
- Snapshot usage.
- Disk I/O.
- Disk latency.
- Filesystem free space.

## 10.10 Repair and Streaming Metrics

Monitor operational activities such as:

- Repair progress.
- Streaming activity.
- Failed streams.
- Pending operations.
- Network transfer.

These activities can consume substantial resources.

## 10.11 Cassandra Metric Inventory

Create an inventory:

| Category | Metric Area | Why Monitor |
|---|---|---|
| Requests | Reads and writes | Understand workload |
| Latency | Request duration | Detect slow operations |
| Errors | Failures and timeouts | Detect application impact |
| Messaging | Dropped messages | Detect processing pressure |
| Thread pools | Pending tasks | Detect backlog |
| Compaction | Pending tasks | Detect storage pressure |
| Flush | Flush operations | Understand write path |
| Cache | Hit/miss behaviour | Understand cache usefulness |
| Storage | Disk utilisation | Prevent capacity exhaustion |
| JVM | Heap and GC | Detect memory pressure |
| Repair | Repair activity | Understand maintenance |
| Streaming | Data transfer | Monitor topology changes |

### Lab 02 — Cassandra Metric Inventory

Create a metric catalogue.

For every metric, document:

- Metric name.
- Source.
- Meaning.
- Unit.
- Collection frequency.
- Node or cluster scope.
- Expected behaviour.
- Warning conditions.
- Limitations.

Deliverable:

`docs/cassandra-metric-catalogue.md`

---

# 🧩 CHAPTER 11 — JVM AND GARBAGE COLLECTION MONITORING

Cassandra runs on the Java Virtual Machine.

Therefore, JVM behaviour is extremely important.

## 11.1 What Is JVM?

JVM means Java Virtual Machine.

It executes Java bytecode.

Cassandra is a Java application, so it operates inside the JVM.

```text
       APACHE CASSANDRA
                |
                ▼
               JVM
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
      HEAP     GC      THREADS
       |        |        |
       └────────┼────────┘
                |
                ▼
           OS RESOURCES
```

## 11.2 What Is JVM Heap?

Heap is the memory area used for Java object allocation.

Example:

```text
            JVM HEAP
                |
        ┌───────┴───────┐
        |               |
     Objects         Objects
        |               |
        └───────┬───────┘
                |
             MEMORY
```

Cassandra uses heap for Java objects and runtime data structures.

But remember:

**JVM heap is not equal to total process memory.**

Off-heap memory, native memory, thread stacks, mapped files and operating-system memory also matter.

## 11.3 What Is Garbage Collection?

Garbage Collection (GC) is the JVM process of reclaiming heap memory occupied by objects that are no longer reachable.

Imagine your room.

You keep using objects.

Eventually, unnecessary objects accumulate.

You clean the room to reclaim space.

GC performs a related memory-management role.

## 11.4 Why GC Matters

GC activity can affect application responsiveness.

Monitor:

- GC frequency.
- GC duration.
- Pause time.
- Heap occupancy.
- Allocation pressure.

## 11.5 GC Pause

A GC pause is a period during which application execution is stopped or restricted by a garbage-collection phase, depending on the collector.

Long pauses can contribute to request latency.

## 11.6 GC Monitoring Example

Imagine:

```text
GC Event 01 = 10 ms

GC Event 02 = 15 ms

GC Event 03 = 20 ms

GC Event 04 = 800 ms
```

That last event deserves investigation.

But do not diagnose memory pressure using one event alone.

Examine:

- GC type.
- Heap occupancy.
- Allocation rate.
- Frequency.
- Pause distribution.
- Application latency.

## 11.7 JVM Monitoring Metrics

| Metric | Purpose |
|---|---|
| Heap used | Current heap consumption |
| Heap maximum | Configured maximum heap |
| GC count | Number of GC events |
| GC time | Time spent in GC |
| Thread count | Active JVM threads |
| Direct memory | Relevant off-heap allocation |
| Process RSS | Resident process memory |

## 11.8 Useful Linux Commands

Process memory:

```bash
ps -o pid,rss,vsz,comm -p <PID>
```

Process details:

```bash
top -p <PID>
```

System memory:

```bash
free -h
```

Cassandra logs may contain JVM and GC-related information depending on configuration.

## 11.9 Important Warning

Do not increase Cassandra heap simply because heap utilisation looks high.

First investigate:

- GC behaviour.
- Object allocation.
- Cassandra version.
- JVM compatibility.
- Native memory.
- Off-heap usage.
- Operating-system memory.
- Workload.

Memory tuning must be evidence-based.

### Lab 03 — JVM Monitoring

Build a dashboard showing:

1. Heap usage.
2. Maximum heap.
3. GC count.
4. GC time.
5. Thread count.
6. Process memory.

Deliverable:

`grafana/dashboards/cassandra-jvm.json`

---

# 🧩 CHAPTER 12 — LINUX INFRASTRUCTURE MONITORING

Cassandra can be healthy at the application level while the underlying operating system experiences problems.

Therefore, monitor the host.

## 12.1 CPU Monitoring

CPU saturation can affect:

- Request processing.
- Compaction.
- Garbage collection.
- Encryption.
- Streaming.

Useful command:

```bash
top
```

Another useful command:

```bash
mpstat -P ALL 1
```

The `mpstat` command is provided by the sysstat package on common Linux distributions.

## 12.2 Load Average

Load average represents the average number of tasks in runnable or uninterruptible states over different time windows on Linux.

Check:

```bash
uptime
```

Example:

```text
load average: 2.10, 3.20, 4.00
```

Load average is not CPU utilisation.

Interpret it alongside CPU count and system metrics.

## 12.3 Memory Monitoring

Use:

```bash
free -h
```

Observe:

- Total memory.
- Used memory.
- Available memory.
- Swap.

Do not interpret Linux's cached memory as automatically wasted memory.

## 12.4 Disk Monitoring

Use:

```bash
df -h
```

This shows filesystem capacity.

Use:

```bash
iostat -xz 1
```

This can help inspect disk activity and latency.

Important fields include:

- Read/write throughput.
- IOPS.
- Average request size.
- Average wait time.
- Utilisation indicators.

Exact interpretation depends on the storage device and kernel.

## 12.5 Network Monitoring

Use:

```bash
ip -s link
```

This shows network interface statistics.

Additional tools:

```bash
ss -s
```

```bash
sar -n DEV 1
```

Look for:

- Throughput.
- Packet errors.
- Drops.
- Retransmissions.
- Interface saturation.

## 12.6 OOM Killer

Linux may terminate processes under severe memory pressure.

The Out-Of-Memory killer is part of Linux memory management.

Check kernel messages:

```bash
dmesg -T | grep -i -E 'oom|killed process'
```

This can help identify memory-related process termination.

## 12.7 Infrastructure Metrics Table

| Resource | Important Measurements |
|---|---|
| CPU | Utilisation, saturation, load |
| RAM | Available memory, RSS, swap |
| Disk | Free space, latency, throughput |
| Network | Throughput, drops, retransmissions |
| Process | CPU, memory, file descriptors |
| Filesystem | Capacity and mount status |

### Lab 04 — Linux Monitoring Dashboard

Build a Node Exporter-based dashboard containing:

- CPU.
- RAM.
- Swap.
- Disk.
- Network.
- Filesystem capacity.

Deliverable:

`grafana/dashboards/linux-node-health.json`

---

# 🧩 CHAPTER 13 — LOGGING ENGINEERING

Metrics tell us what is happening numerically.

Logs provide event-level details.

Let's understand logging properly.

## 13.1 What Is a Log?

A log is a record of an event.

Example:

```text
2026-12-21 12:15:30 INFO
Cassandra service started.
```

Another example:

```text
2026-12-21 12:18:10 WARN
A timeout occurred while processing a request.
```

## 13.2 Log Levels

Common logging levels:

| Level | Meaning |
|---|---|
| TRACE | Very detailed diagnostic information |
| DEBUG | Debugging information |
| INFO | Normal operational events |
| WARN | Potentially problematic conditions |
| ERROR | An error occurred |
| FATAL | Severe failure, where supported |

Actual logging levels and configuration depend on the logging framework and Cassandra release.

## 13.3 Why Log Levels Matter

Imagine enabling extremely verbose logging in production.

You may create:

- Huge log files.
- Additional disk I/O.
- More storage consumption.
- Difficult investigation.
- Increased operational overhead.

Choose log levels based on the operational requirement.

## 13.4 Cassandra Logs

Cassandra deployments commonly produce system and application logs.

Typical locations depend on installation method and configuration.

Inspect the configured log directory.

Example:

```bash
tail -f /path/to/cassandra/system.log
```

Search for errors:

```bash
grep -i "ERROR" /path/to/cassandra/system.log
```

Search for warnings:

```bash
grep -i "WARN" /path/to/cassandra/system.log
```

These are generic Linux examples.

## 13.5 Structured Logging

Structured logs store information in predictable fields.

Example:

```json
{
  "timestamp": "2026-12-21T12:15:30Z",
  "level": "ERROR",
  "service": "learning-api",
  "operation": "student-profile-read",
  "error": "database_timeout"
}
```

Advantages:

- Easier searching.
- Easier filtering.
- Better correlation.
- Easier automation.

Do not assume every Cassandra log is JSON.

An application-side logging pipeline may use structured logging even when Cassandra logs use another format.

## 13.6 Log Rotation

Logs can grow continuously.

Log rotation helps manage old log files.

Common techniques:

- Rotate by size.
- Rotate by time.
- Compress old logs.
- Retain a defined number of files.
- Delete files after a retention period.

Example conceptual policy:

```text
Current Log
    |
    ▼
Rotate Daily
    |
    ▼
Compress Old Log
    |
    ▼
Retain 14 Days
    |
    ▼
Delete Expired Logs
```

Retention should follow operational and compliance requirements.

## 13.7 Centralised Logging

Imagine ten Cassandra nodes.

You do not want to SSH into every node to investigate the same incident.

Centralised logging collects logs from multiple systems.

```text
NODE 1 LOGS ───┐
NODE 2 LOGS ───┤
NODE 3 LOGS ───┼────► LOG COLLECTION
API LOGS ──────┤
SYSTEM LOGS ───┘
                       |
                       ▼
                CENTRAL LOG STORE
                       |
                       ▼
                 SEARCH & ANALYSIS
```

Tools and platforms may include:

- Grafana Loki.
- OpenSearch.
- Elasticsearch-based platforms.
- Fluent Bit.
- Other supported collectors.

## 13.8 Sensitive Information

Never casually log:

- Passwords.
- Access tokens.
- Private keys.
- Personal information.
- Sensitive application payloads.

Logging systems are part of the security boundary.

Detailed security controls will be covered in Module 03.

### Lab 05 — Centralised Logging Design

Create a logging architecture for:

- Cassandra nodes.
- Linux hosts.
- Application services.

Document:

- Collection.
- Transport.
- Storage.
- Retention.
- Search.
- Access control.

Deliverable:

`docs/centralised-logging-architecture.md`

---

# 🧩 CHAPTER 14 — DISTRIBUTED TRACING

Now imagine a user opens a course page.

The request travels through multiple services.

```text
USER
 |
 ▼
FRONTEND
 |
 ▼
API GATEWAY
 |
 ▼
AUTH SERVICE
 |
 ▼
COURSE SERVICE
 |
 ▼
CASSANDRA
 |
 ▼
RESPONSE
```

If the request takes two seconds, where is the delay?

Without tracing, you may need to investigate many independent logs.

Distributed tracing helps connect the request journey.

## 14.1 What Is a Trace?

A trace represents the execution path of a request across services.

## 14.2 What Is a Span?

A span represents one operation or segment of work.

A trace usually contains multiple related spans.

```text
TRACE: COURSE-REQUEST-001

API REQUEST
│
├── Authentication
│     └── 40 ms
│
├── Course Service
│     └── 100 ms
│
└── Cassandra Query
      └── 300 ms
```

Illustrative timings.

## 14.3 Trace Context

Trace context allows services to propagate identifiers across request boundaries.

This allows spans from different services to belong to the same trace.

Common concepts:

- Trace ID.
- Span ID.
- Parent Span ID.
- Trace flags.
- Baggage.

## 14.4 OpenTelemetry

OpenTelemetry is an observability framework for generating and exporting telemetry.

It supports:

- Metrics.
- Logs.
- Traces.

Official project:

https://opentelemetry.io/

## 14.5 Trace Collection Architecture

```text
APPLICATION SERVICES
        |
        ▼
OPENTELEMETRY SDK
        |
        ▼
OPENTELEMETRY COLLECTOR
        |
        ▼
TRACE BACKEND
        |
        ▼
TRACE VISUALISATION
```

## 14.6 Cassandra and Tracing

Application tracing can help measure:

- Driver request duration.
- Database interaction time.
- Retry behaviour.
- Application-to-database communication.
- End-to-end latency.

Cassandra also has its own tracing facilities for investigating selected database operations.

CQL tracing can expose detailed execution information, but it should be used carefully because tracing introduces overhead and can produce substantial data.

Do not enable expensive tracing indiscriminately for every production request.

## 14.7 Sampling

Tracing every request can be expensive.

Sampling selects which traces are recorded.

Examples:

- Fixed-rate sampling.
- Probabilistic sampling.
- Tail-based sampling.

Tail-based sampling can retain traces based on characteristics observed after trace data becomes available, such as errors or high latency.

### Lab 06 — Distributed Tracing

Create a small application with:

```text
API
 |
 ▼
SERVICE
 |
 ▼
CASSANDRA DRIVER
```

Instrument the application with OpenTelemetry.

Measure:

- API duration.
- Service duration.
- Database operation duration.
- Error behaviour.

Deliverable:

`docs/distributed-tracing-report.md`

---

# 🧩 CHAPTER 15 — ALERT ENGINEERING

Collecting metrics is not enough.

Someone must be notified when an important condition occurs.

This is where alert engineering comes in.

## 15.1 What Is an Alert?

An alert notifies an operator about a condition that requires attention.

Example:

```text
🚨 ALERT: CASSANDRA NODE DOWN

Instance: node2

Environment: production

Status: DOWN
```

## 15.2 Warning vs Critical Alerts

### Warning

A condition may become serious if it continues.

Example:

```text
Disk usage = 80%
```

### Critical

A condition requires urgent intervention.

Example:

```text
Cassandra node unavailable.
```

Thresholds must be selected using actual system requirements.

There is no universal percentage that is correct for every deployment.

## 15.3 Alert Pipeline

```text
METRIC COLLECTION
       |
       ▼
PROMETHEUS
       |
       ▼
ALERT RULE
       |
       ▼
ALERTMANAGER
       |
       ├────────► EMAIL
       |
       ├────────► CHAT
       |
       └────────► INCIDENT PLATFORM
```

Prometheus Alertmanager handles alert grouping, routing, silencing and inhibition.

Official documentation:

https://prometheus.io/docs/alerting/latest/alertmanager/

## 15.4 Example Alert Rule

```yaml
groups:
  - name: infrastructure-alerts

    rules:
      - alert: CassandraNodeDown

        expr: up{job="cassandra"} == 0

        for: 2m

        labels:
          severity: critical

        annotations:
          summary: "Cassandra monitoring target is down"
          description: "The monitored Cassandra target is unavailable."
```

Important:

This rule detects a monitoring target that Prometheus cannot scrape.

It does not prove the Cassandra process itself is down in every situation.

Network failure, exporter failure and scrape configuration problems can also cause this condition.

## 15.5 Alert on Disk Capacity

Conceptual example:

```yaml
- alert: CassandraDiskUsageHigh

  expr: |
    100 * (
      1 -
      node_filesystem_avail_bytes{
        mountpoint="/var/lib/cassandra"
      }
      /
      node_filesystem_size_bytes{
        mountpoint="/var/lib/cassandra"
      }
    ) > 85

  for: 10m

  labels:
    severity: warning

  annotations:
    summary: "Cassandra data filesystem usage is high"
```

Adapt the mountpoint and labels to the actual deployment.

## 15.6 Alert on Pending Compactions

A conceptual alert may monitor sustained growth in pending compaction tasks.

The actual metric name and query must be verified against the exporter and Cassandra version.

Avoid copying a query without confirming that the metric exists and represents the intended quantity.

## 15.7 Alert Fatigue

Imagine your monitoring system sends 1,000 alerts every day.

Most are irrelevant.

Eventually engineers start ignoring alerts.

This is called alert fatigue.

Avoid it by:

- Removing noisy alerts.
- Grouping related alerts.
- Using meaningful thresholds.
- Defining actionable descriptions.
- Avoiding duplicate notifications.
- Using severity levels.
- Including runbook links.

## 15.8 Actionable Alert Design

A good alert should answer:

1. What happened?
2. Where did it happen?
3. How serious is it?
4. When did it start?
5. What is the likely impact?
6. What should the engineer investigate?

### Lab 07 — Alert Engineering

Create alerts for:

- Cassandra monitoring target unavailable.
- High CPU.
- High disk usage.
- Low available memory.
- Sustained high latency.
- Growing compaction backlog.

Deliverable:

`prometheus/alerts/cassandra-alerts.yml`

---

# 🧩 CHAPTER 16 — PERFORMANCE OPERATIONS

Now we move from monitoring to actual performance engineering.

Monitoring tells us what is happening.

Performance operations helps us understand and improve system behaviour.

## 16.1 What Is Performance?

Performance describes how effectively a system handles work.

Important dimensions:

- Latency.
- Throughput.
- Resource consumption.
- Concurrency.
- Reliability.
- Scalability.

## 16.2 Throughput

Throughput is the amount of work completed per unit of time.

Example:

```text
Database completes:

10,000 operations in 10 seconds.

Throughput = 1,000 operations/second
```

Always define what an operation means.

Requests per second, queries per second and transactions per second are not automatically interchangeable.

## 16.3 Concurrency

Concurrency describes work that is in progress during overlapping periods.

Imagine:

```text
User 1 ───── Request A ─────
User 2 ─── Request B ───
User 3 ─────── Request C ───────
```

Several requests can be active at the same time.

High concurrency may increase resource pressure.

## 16.4 Little's Law

Little's Law connects:

- Average number of items in a system.
- Arrival rate.
- Average time spent in the system.

Formula:

```text
L = λ × W
```

Where:

- `L` = average number of items in the system.
- `λ` = average arrival rate.
- `W` = average time in the system.

Example:

```text
Arrival rate = 100 requests/second

Average time = 0.2 seconds

L = 100 × 0.2

L = 20 requests
```

Under the assumptions of Little's Law, the average number of requests in the system is 20.

This is useful for understanding concurrency and queueing behaviour.

## 16.5 Saturation

Saturation happens when a resource approaches or exceeds the capacity available to handle demand.

Examples:

- CPU saturation.
- Disk saturation.
- Network saturation.
- Thread-pool saturation.
- Memory pressure.

A saturated resource can cause increased latency and growing queues.

## 16.6 The Performance Investigation Model

Use this sequence:

```text
       PERFORMANCE PROBLEM
                |
                ▼
        IDENTIFY SYMPTOM
                |
                ▼
        COLLECT EVIDENCE
                |
                ▼
        IDENTIFY BOTTLENECK
                |
                ▼
        FORM HYPOTHESIS
                |
                ▼
        TEST HYPOTHESIS
                |
                ▼
        IMPLEMENT CHANGE
                |
                ▼
        MEASURE AGAIN
```

Do not jump directly from symptom to configuration change.

---

# 🧩 CHAPTER 17 — CASSANDRA PERFORMANCE TROUBLESHOOTING

This chapter teaches how to investigate common production symptoms.

## 17.1 Problem: High Read Latency

Possible causes:

- Inefficient data modelling.
- Large partitions.
- Disk latency.
- Excessive SSTable reads.
- Cache behaviour.
- Network delays.
- Node overload.
- Read repair or other background activity.

Investigation:

```text
High Read Latency
       |
       ▼
Check Client Metrics
       |
       ▼
Check Node Distribution
       |
       ▼
Check Disk Latency
       |
       ▼
Check SSTable Activity
       |
       ▼
Inspect Query Pattern
       |
       ▼
Identify Root Cause
```

Useful tools may include:

```bash
nodetool tablestats
```

```bash
nodetool tablehistograms <keyspace> <table>
```

```bash
nodetool tpstats
```

Command availability and output vary by Cassandra version.

## 17.2 Problem: High Write Latency

Possible causes:

- Disk bottlenecks.
- Commit-log pressure.
- Network delay.
- Coordinator overload.
- Resource contention.
- Excessive background work.
- Unfavourable application workload.

Investigate:

- Write latency.
- Write throughput.
- Commit-log activity.
- CPU.
- Disk latency.
- Network.
- Thread pools.

## 17.3 Problem: Pending Compactions Increasing

Possible causes:

- Incoming write workload exceeds compaction capacity.
- Disk throughput is insufficient.
- Compaction configuration is unsuitable.
- Resource contention.
- Large backlog following workload or topology changes.

Investigate:

```bash
nodetool compactionstats
```

```bash
nodetool tablestats
```

Also inspect disk utilisation and I/O latency.

Do not immediately change compaction strategy.

First understand the workload and table configuration.

## 17.4 Problem: High CPU

Possible causes:

- Heavy workload.
- Compaction.
- Garbage collection.
- Encryption.
- Streaming.
- Expensive application queries.
- Resource contention.

Investigate:

```bash
top
```

```bash
pidstat -u -p <PID> 1
```

Compare CPU behaviour with Cassandra metrics and request traffic.

## 17.5 Problem: High Memory Usage

Possible causes:

- Heap pressure.
- Off-heap allocation.
- Operating-system page cache.
- Native memory.
- Memory-mapped files.
- Thread stacks.
- Other system processes.

Investigate total system memory, process RSS, JVM metrics and GC behaviour.

## 17.6 Problem: High Disk Usage

Possible causes:

- Data growth.
- Replication.
- SSTable accumulation.
- Snapshots.
- Commit logs.
- Compaction temporary files.
- Logs.

Investigate:

```bash
df -h
```

```bash
du -sh /path/to/cassandra/data
```

Use the actual configured Cassandra directories.

Never delete Cassandra data files manually to solve a storage problem.

## 17.7 Problem: Dropped Messages

Possible causes:

- Overloaded nodes.
- Thread-pool saturation.
- Network issues.
- Insufficient resources.
- Excessive workload.

Investigate:

- Dropped-message metrics.
- Thread-pool state.
- Node health.
- CPU.
- Network.
- Logs.

## 17.8 Problem: One Node Is Slower Than Others

This may indicate:

- Uneven workload.
- Hot partitions.
- Uneven token ownership.
- Hardware differences.
- Local storage problems.
- Network problems.
- Configuration differences.

Compare node-level metrics.

Do not rely only on cluster-wide averages.

### Lab 08 — Performance Troubleshooting Workbook

Create five incident scenarios.

For each scenario, document:

- Symptom.
- Evidence.
- Hypotheses.
- Commands.
- Relevant metrics.
- Tests.
- Findings.
- Corrective action.
- Validation.

Deliverable:

`docs/performance-troubleshooting-workbook.md`

---

# 🧩 CHAPTER 18 — COMPACTION AND STORAGE OBSERVABILITY

Cassandra uses an LSM-tree-based storage architecture.

That means storage operations are essential to performance.

You have already studied SSTables and compaction in Level 03.

Now we learn how to monitor them operationally.

## 18.1 Why Compaction Matters

Cassandra writes data into memtables and eventually flushes them into SSTables.

Compaction merges SSTables according to the selected strategy.

```text
       SSTABLE 1
       SSTABLE 2
       SSTABLE 3
           |
           ▼
       COMPACTION
           |
           ▼
       NEW SSTABLE
```

## 18.2 What Should Be Monitored?

- Pending tasks.
- Active tasks.
- Compaction throughput.
- Duration.
- Disk consumption.
- Compaction errors.
- SSTable count.
- Background resource consumption.

## 18.3 Compaction Backlog

Imagine:

```text
New Tasks Per Minute = 100

Completed Tasks Per Minute = 70
```

Backlog grows by:

```text
100 - 70 = 30 tasks/minute
```

If the difference continues, the backlog grows.

This is a simplified queue model.

Real compaction work is not necessarily equal-sized, so task counts alone do not describe the full amount of work.

## 18.4 Tombstones

Tombstones represent deletion-related information in Cassandra.

Excessive tombstones can contribute to read performance problems.

Monitor table statistics and relevant logs.

Do not assume every tombstone is a problem.

Tombstones are part of Cassandra's distributed deletion and reconciliation model.

## 18.5 TTL and Storage

TTL causes data to expire.

Expired data does not necessarily disappear from disk immediately.

It may require compaction and related storage processing.

Therefore:

```text
TTL Expired
     |
     ▼
Data Becomes Expired
     |
     ▼
Physical Removal Depends
on Storage Processing
```

Monitor disk usage and compaction behaviour.

### Lab 09 — Storage Operations Dashboard

Build a dashboard showing:

- Pending compactions.
- Active compactions.
- SSTable count.
- Disk usage.
- Data growth.
- Flush activity.

Deliverable:

`grafana/dashboards/cassandra-storage.json`

---

# 🧩 CHAPTER 19 — CAPACITY MONITORING AND FORECASTING

A production database grows.

The engineering team must understand whether infrastructure can support future demand.

## 19.1 What Is Capacity Monitoring?

Capacity monitoring measures available and consumed resources over time.

Examples:

- Storage.
- CPU.
- RAM.
- Network.
- Throughput.
- Connections.
- Workload volume.

## 19.2 Storage Growth Example

Suppose:

```text
Current Data Size = 500 GB

Daily Growth = 5 GB
```

After 30 days:

```text
500 + (5 × 30)

= 650 GB
```

This is a simple linear estimate.

Actual growth may be nonlinear.

## 19.3 Growth Rate

Formula:

```text
Growth Rate = (New Value - Old Value) / Time
```

Example:

```text
Day 1 = 100 GB

Day 11 = 150 GB
```

Growth:

```text
50 GB / 10 days

= 5 GB/day
```

## 19.4 Forecasting

A simple forecast:

```text
Future Size =
Current Size + (Daily Growth × Days)
```

But real capacity planning must account for:

- Replication.
- Compression.
- Indexes.
- SSTables.
- Compaction.
- Snapshots.
- Retention.
- Growth variation.
- Temporary storage requirements.

## 19.5 Headroom

Headroom means the remaining capacity available before a resource reaches its planned operating limit.

Example:

```text
Total Capacity = 1,000 GB

Used Capacity = 700 GB

Free Capacity = 300 GB
```

This does not mean all 300 GB should be considered safely available for ordinary growth.

Operational reserve must be maintained.

## 19.6 Capacity Forecasting Dashboard

Build panels for:

- Current storage.
- Storage growth per day.
- Projected storage.
- CPU trends.
- Memory trends.
- Throughput trends.
- Node count.
- Capacity headroom.

### Lab 10 — Capacity Forecasting Tool

Build a Python application that:

1. Accepts current storage.
2. Accepts historical measurements.
3. Calculates growth rate.
4. Estimates future storage.
5. Displays assumptions.
6. Produces a Markdown report.

Deliverable:

`tools/capacity-forecast/`

---

# 🧩 CHAPTER 20 — SLI, SLO AND SLA

Now let's learn an important concept used in Site Reliability Engineering.

## 20.1 SLI — Service Level Indicator

An SLI is a measurement of service behaviour.

Examples:

- Availability.
- Request latency.
- Error rate.
- Successful request percentage.

Example:

```text
Successful Requests / Total Requests
```

If 9,900 requests succeed out of 10,000:

```text
SLI = 99%
```

## 20.2 SLO — Service Level Objective

An SLO is a target for a service-level indicator.

Example:

```text
99.9% monthly availability
```

This is a hypothetical target.

## 20.3 SLA — Service Level Agreement

An SLA is a formal agreement defining service commitments and potentially consequences for failing to meet them.

### Comparison

| Term | Meaning |
|---|---|
| SLI | What we measure |
| SLO | What target we aim to meet |
| SLA | What we formally promise |

## 20.4 Availability Calculation

Simplified availability:

```text
Availability =
Successful Service Time / Total Service Time
```

Another practical request-based approach:

```text
Availability =
Successful Eligible Requests / Total Eligible Requests
```

The measurement definition matters.

## 20.5 Error Budget

An error budget represents the amount of unreliability allowed under an SLO.

Suppose the SLO is:

```text
99.9% availability
```

Allowed unavailability:

```text
100% - 99.9%

= 0.1%
```

For a 30-day period:

```text
30 × 24 × 60 = 43,200 minutes
```

Allowed downtime:

```text
43,200 × 0.001

= 43.2 minutes
```

This is a simplified calculation assuming a 30-day month and time-based availability measurement.

## 20.6 Cassandra SLO Examples

A hypothetical Cassandra-backed service might define:

- 99.9% successful request rate.
- P99 API latency below a defined target.
- A defined maximum error rate.
- Recovery within a specified objective.

Do not confuse database-node availability with complete application availability.

The application may depend on several other services.

### Lab 11 — Define Service Objectives

Create an SLI/SLO document for a hypothetical learning platform.

Include:

- Availability.
- Latency.
- Error rate.
- Measurement method.
- Reporting interval.
- Alert thresholds.
- Error budget.

Deliverable:

`docs/service-level-objectives.md`

---

# 🧩 CHAPTER 21 — MONITORING DATA RETENTION AND COST

Monitoring systems also consume resources.

Metrics, logs and traces require storage and processing.

## 21.1 Why Retention Matters

Imagine collecting metrics every 15 seconds.

For one metric:

```text
4 samples/minute
```

Over 24 hours:

```text
4 × 60 × 24

= 5,760 samples
```

Over 30 days:

```text
5,760 × 30

= 172,800 samples
```

This is for one continuously collected time series under the stated sampling interval.

Now imagine thousands of time series.

Monitoring infrastructure can become expensive.

## 21.2 Retention Strategy

Example:

| Data | Illustrative Retention |
|---|---|
| High-resolution metrics | 7 days |
| Aggregated metrics | 90 days |
| Application logs | 30 days |
| Security logs | Policy-defined |
| Traces | Sampling-based retention |

These are examples, not universal recommendations.

Retention should follow business, legal, compliance and operational requirements.

## 21.3 Monitoring Cost Drivers

- Number of time series.
- Scrape frequency.
- Log volume.
- Trace volume.
- Retention period.
- Storage replication.
- Query complexity.
- Data transfer.

## 21.4 Cardinality Control

Avoid uncontrolled label combinations.

For example:

```text
metric{
  user_id="unique-user-123"
}
```

Millions of unique user IDs may create millions of time series.

Prefer bounded labels.

### Lab 12 — Monitoring Cost Model

Estimate:

- Number of targets.
- Number of metrics per target.
- Scrape interval.
- Retention.
- Expected series count.
- Approximate storage requirements.

Deliverable:

`docs/monitoring-capacity-model.md`

---

# 🧩 CHAPTER 22 — PRODUCTION INCIDENT INVESTIGATION

A production engineer must respond calmly when something breaks.

No random restarts.

No blind configuration changes.

No deleting files because a random internet post said so. 😂

## 22.1 What Is an Incident?

An incident is an event that disrupts or threatens the expected operation of a service.

Examples:

- Database unavailable.
- High request latency.
- Disk exhaustion.
- Severe error increase.
- Failed deployment.
- Data access problems.

Detailed incident management, disaster recovery and postmortem engineering will be covered in Module 03.

Here we focus on the observability side of investigation.

## 22.2 Investigation Workflow

```text
              INCIDENT
                 |
                 ▼
          DETECT THE ISSUE
                 |
                 ▼
          IDENTIFY IMPACT
                 |
                 ▼
          COLLECT METRICS
                 |
                 ▼
           INSPECT LOGS
                 |
                 ▼
           FOLLOW TRACES
                 |
                 ▼
         COMPARE NODE HEALTH
                 |
                 ▼
        IDENTIFY HYPOTHESES
                 |
                 ▼
         TEST WITH EVIDENCE
                 |
                 ▼
        VERIFY IMPROVEMENT
```

## 22.3 Example Incident

A learning platform reports slow course loading.

### Evidence 01 — Application

```text
API P99 Latency = 900 ms
```

### Evidence 02 — Cassandra

```text
Read Latency Increasing
```

### Evidence 03 — Infrastructure

```text
Disk Latency Increasing
```

### Evidence 04 — Logs

```text
Repeated storage-related warnings
```

These observations suggest storage deserves investigation.

They do not prove storage is the root cause.

The engineer must correlate timestamps, affected nodes, workload and additional evidence.

## 22.4 Incident Timeline

Create a timeline:

| Time | Observation |
|---|---|
| 10:00 | Normal latency |
| 10:05 | Request volume increases |
| 10:08 | Disk latency rises |
| 10:10 | Database latency rises |
| 10:12 | API errors increase |
| 10:15 | Incident declared |

These are illustrative events.

A timeline helps correlate system behaviour.

## 22.5 Evidence-Based Diagnosis

A hypothesis should be testable.

Example:

Hypothesis:

> Node 2 is experiencing disk saturation.

Evidence to collect:

- Node 2 disk latency.
- Node 2 disk utilisation.
- I/O queue behaviour.
- Cassandra request latency.
- Compaction activity.
- Other node comparisons.

Then test whether the evidence supports or rejects the hypothesis.

### Lab 13 — Incident Investigation Simulation

Create a simulated incident dataset containing:

- CPU metrics.
- Disk metrics.
- Cassandra latency.
- Error counts.
- Logs.

Write an investigation report.

Deliverable:

`incidents/INC-001-investigation.md`

---

# 🧩 CHAPTER 23 — PERFORMANCE OPTIMISATION WORKFLOW

Performance tuning should be systematic.

## 23.1 The Optimisation Loop

```text
BASELINE
   |
   ▼
MEASURE
   |
   ▼
IDENTIFY BOTTLENECK
   |
   ▼
FORM HYPOTHESIS
   |
   ▼
CHANGE ONE IMPORTANT VARIABLE
   |
   ▼
TEST
   |
   ▼
COMPARE RESULTS
   |
   ▼
KEEP OR REVERT CHANGE
```

## 23.2 Why Baselines Matter

Imagine you make a configuration change.

Before the change:

```text
P99 Latency = 100 ms
```

After the change:

```text
P99 Latency = 150 ms
```

Performance became worse.

Without a baseline, you cannot confidently evaluate the impact.

## 23.3 Change One Variable at a Time

Suppose you simultaneously change:

- Heap size.
- Compaction strategy.
- Concurrency.
- Network settings.

Then performance improves.

Which change helped?

You may not know.

Controlled experiments improve causal understanding.

## 23.4 Benchmark Controls

For meaningful comparisons, document:

- Cassandra version.
- JDK version.
- Hardware.
- Storage.
- Dataset.
- Replication factor.
- Consistency level.
- Query mix.
- Concurrency.
- Cache state.
- Warm-up period.
- Test duration.
- Background operations.
- Network conditions.

This avoids misleading conclusions.

## 23.5 Performance Regression

A performance regression occurs when a system becomes worse after a change or over time.

Examples:

- Higher latency.
- Lower throughput.
- Increased CPU.
- More timeouts.
- Higher disk utilisation.

Monitor performance across releases and configuration changes.

### Lab 14 — Performance Baseline

Run a controlled workload in a disposable test environment.

Measure:

- Throughput.
- P50.
- P95.
- P99.
- CPU.
- Memory.
- Disk.
- Network.

Repeat under the same conditions after a controlled change.

Deliverable:

`benchmarks/performance-baseline-report.md`

---

# 🧩 CHAPTER 24 — OPERATIONAL AUTOMATION

Monitoring systems should reduce repetitive manual work.

## 24.1 What Is Operational Automation?

Operational automation uses scripts and tools to perform repetitive or predictable operational tasks.

Examples:

- Health checks.
- Metric collection.
- Alert notifications.
- Report generation.
- Configuration validation.
- Dashboard provisioning.

## 24.2 Python Health Check Tool

Create a small tool that collects system information.

Example:

```python
import subprocess
import json
from datetime import datetime, timezone


def run_command(command):
    result = subprocess.run(
        command,
        capture_output=True,
        text=True,
        check=False
    )

    return {
        "return_code": result.returncode,
        "stdout": result.stdout.strip(),
        "stderr": result.stderr.strip()
    }


def main():
    report = {
        "timestamp": datetime.now(
            timezone.utc
        ).isoformat(),

        "disk": run_command(["df", "-h"]),

        "memory": run_command(["free", "-h"]),

        "cassandra_status": run_command(
            ["nodetool", "status"]
        )
    }

    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
```

This is a basic learning example.

Production tooling should also handle:

- Command timeouts.
- Missing binaries.
- Authentication.
- Permissions.
- Structured error handling.
- Sensitive information.
- Different output formats.

## 24.3 Automated Report Generation

A useful report might contain:

```text
CASSANDRA OPERATIONS REPORT

Environment: Staging

Cluster:
Node Count: 6

Infrastructure:
CPU: Healthy
Memory: Healthy
Storage: Warning

Database:
Read Latency: Normal
Write Latency: Normal
Compactions: Increasing

Alerts:
1 Warning

Generated:
Timestamp
```

These are example report fields, not real measurements.

## 24.4 Scheduled Health Checks

Linux scheduling tools can execute recurring checks.

Examples:

- Cron.
- systemd timers.
- Monitoring platform scheduled queries.

Use monitoring platforms for continuous metric collection rather than relying only on periodic scripts.

### Lab 15 — Cassandra Health Report Generator

Build a Python project that:

1. Collects system information.
2. Collects Nodetool output.
3. Parses results.
4. Generates Markdown.
5. Identifies missing information.
6. Produces a timestamped report.

Deliverable:

`tools/cassandra-health-reporter/`

---

# 🧩 CHAPTER 25 — PRODUCTION MONITORING ARCHITECTURE

Now let's combine everything.

## 25.1 Complete Observability Architecture

```text
                    APPLICATION
                         |
                         ▼
                  APPLICATION METRICS
                         |
                         ▼
                    API SERVICES
                         |
               ┌─────────┼─────────┐
               |         |         |
               ▼         ▼         ▼
             METRICS    LOGS      TRACES
               |         |         |
               ▼         ▼         ▼
          PROMETHEUS    LOKI      TEMPO
               |         |         |
               └─────────┼─────────┘
                         |
                         ▼
                      GRAFANA
                         |
              ┌──────────┼──────────┐
              |          |          |
              ▼          ▼          ▼
           DASHBOARD   ANALYSIS   ALERTS
```

This is one possible architecture using Grafana ecosystem components.

Other observability platforms can provide similar capabilities.

## 25.2 Cassandra Monitoring Architecture

```text
                CASSANDRA CLUSTER
                        |
         ┌──────────────┼──────────────┐
         |              |              |
         ▼              ▼              ▼
       NODE 1         NODE 2         NODE 3
         |              |              |
    ┌────┴────┐    ┌────┴────┐    ┌────┴────┐
    |         |    |         |    |         |
   JMX      NODE  JMX      NODE  JMX      NODE
 EXPORTER EXPORTER EXPORTER EXPORTER EXPORTER EXPORTER
    |         |    |         |    |         |
    └─────────┴────┴─────────┴────┴─────────┘
                        |
                        ▼
                   PROMETHEUS
                        |
             ┌──────────┼──────────┐
             |                     |
             ▼                     ▼
          PROMQL               ALERT RULES
             |                     |
             ▼                     ▼
          GRAFANA              ALERTMANAGER
```

## 25.3 Deployment Considerations

A production observability platform should itself be reliable.

Consider:

- Monitoring server availability.
- Storage capacity.
- Data retention.
- Access control.
- Network isolation.
- Backup.
- Upgrade strategy.
- Alert delivery.
- Monitoring failures.

Remember:

**A monitoring system that silently stops monitoring is itself an operational risk.**

---

# 🧪 PART 26 — PRACTICAL LABORATORY TRACK

Complete these labs in order.

| Lab | Topic | Deliverable |
|---|---|---|
| 01 | Cassandra overview dashboard | `cassandra-overview.json` |
| 02 | Metric inventory | `cassandra-metric-catalogue.md` |
| 03 | JVM monitoring | `cassandra-jvm.json` |
| 04 | Linux monitoring | `linux-node-health.json` |
| 05 | Centralised logging | `centralised-logging-architecture.md` |
| 06 | Distributed tracing | `distributed-tracing-report.md` |
| 07 | Alert engineering | `cassandra-alerts.yml` |
| 08 | Troubleshooting workbook | `performance-troubleshooting-workbook.md` |
| 09 | Storage dashboard | `cassandra-storage.json` |
| 10 | Capacity forecasting | `capacity-forecast/` |
| 11 | SLI/SLO engineering | `service-level-objectives.md` |
| 12 | Monitoring cost model | `monitoring-capacity-model.md` |
| 13 | Incident investigation | `INC-001-investigation.md` |
| 14 | Performance baseline | `performance-baseline-report.md` |
| 15 | Health report automation | `cassandra-health-reporter/` |

---

# 🏗️ PART 27 — MODULE CAPSTONE PROJECT

# Cassandra Production Observability and Performance Intelligence Platform

## 27.1 Project Mission

Build an observability platform that collects, stores, visualises and analyses Cassandra operational information.

The platform should help engineers answer:

- Is the cluster healthy?
- Which node is overloaded?
- Is latency increasing?
- Is disk space running out?
- Are compactions falling behind?
- Is JVM memory under pressure?
- Are applications experiencing timeouts?
- Is the system approaching capacity limits?

## 27.2 Architecture

```text
                 CASSANDRA CLUSTER
                         |
           ┌─────────────┼─────────────┐
           |             |             |
           ▼             ▼             ▼
         NODE 1        NODE 2        NODE 3
           |             |             |
        JMX + OS      JMX + OS      JMX + OS
        METRICS       METRICS       METRICS
           |             |             |
           └─────────────┼─────────────┘
                         |
                         ▼
                    PROMETHEUS
                         |
             ┌───────────┼───────────┐
             |           |           |
             ▼           ▼           ▼
          GRAFANA     ALERTMANAGER  REPORTS
             |
             ▼
       OPERATIONS DASHBOARD
```

Additional components:

```text
APPLICATION LOGS ───► LOG PLATFORM

APPLICATION TRACES ─► TRACE PLATFORM

LINUX METRICS ──────► PROMETHEUS
```

## 27.3 Technology Stack

| Layer | Technology |
|---|---|
| Database | Apache Cassandra |
| Metrics | Prometheus |
| Visualisation | Grafana |
| JVM Metrics | JMX Exporter |
| Host Metrics | Node Exporter |
| Alerting | Alertmanager |
| Logs | Loki or another supported log platform |
| Traces | OpenTelemetry and a compatible backend |
| Automation | Python |
| Infrastructure | Linux |
| Version Control | Git |
| CI | GitHub Actions |

## 27.4 Recommended Folder Structure

```text
cassandra-observability-platform/
│
├── prometheus/
│   ├── prometheus.yml
│   ├── rules/
│   │   ├── cassandra-alerts.yml
│   │   └── infrastructure-alerts.yml
│   │
│   └── targets/
│
├── exporters/
│   ├── jmx/
│   └── node/
│
├── grafana/
│   ├── dashboards/
│   │   ├── cluster-overview.json
│   │   ├── node-health.json
│   │   ├── cassandra-storage.json
│   │   ├── cassandra-jvm.json
│   │   └── application-performance.json
│   │
│   └── provisioning/
│
├── logging/
│   ├── collectors/
│   ├── configuration/
│   └── retention/
│
├── tracing/
│   ├── collector/
│   └── instrumentation/
│
├── automation/
│   ├── health_check.py
│   ├── report_generator.py
│   └── capacity_forecast.py
│
├── incidents/
│   ├── templates/
│   └── investigations/
│
├── docs/
│   ├── architecture.md
│   ├── metric-catalogue.md
│   ├── alert-policy.md
│   ├── dashboard-guide.md
│   ├── incident-guide.md
│   ├── capacity-model.md
│   └── operations-runbook.md
│
├── tests/
│
├── .github/
│   └── workflows/
│
└── README.md
```

## 27.5 Core Features

### Feature 01 — Cluster Health Monitoring

Display:

- Node status.
- Datacenter.
- Rack.
- Node availability.
- Cluster-level health indicators.

### Feature 02 — Resource Monitoring

Display:

- CPU.
- Memory.
- Disk.
- Network.
- Process resource consumption.

### Feature 03 — Cassandra Metrics

Display:

- Read throughput.
- Write throughput.
- Read latency.
- Write latency.
- Dropped messages.
- Compaction activity.
- Thread-pool metrics.

### Feature 04 — JVM Monitoring

Display:

- Heap.
- Garbage collection.
- Thread count.
- Process memory.

### Feature 05 — Alert Management

Generate alerts for meaningful operational conditions.

### Feature 06 — Centralised Logs

Support searching and correlating logs from infrastructure and application services.

### Feature 07 — Distributed Tracing

Connect API operations with downstream database interactions.

### Feature 08 — Capacity Forecasting

Estimate future storage and resource requirements.

### Feature 09 — Automated Health Reports

Generate periodic operational reports.

### Feature 10 — Incident Investigation

Provide a consistent structure for collecting evidence.

## 27.6 Capstone Acceptance Criteria

- [ ] Cassandra metrics collected.
- [ ] Linux metrics collected.
- [ ] JVM metrics collected.
- [ ] Prometheus targets validated.
- [ ] Grafana dashboards created.
- [ ] Alerts configured.
- [ ] Logs centralised.
- [ ] Distributed tracing demonstrated.
- [ ] Capacity model implemented.
- [ ] Health report generated.
- [ ] Incident simulation completed.
- [ ] Documentation complete.

---

# 🧠 PART 28 — INDUSTRY ENGINEERING SCENARIOS

## Scenario 01 — E-Commerce Sale Event

An online shopping platform experiences a sudden traffic spike.

Symptoms:

- Increased write throughput.
- Higher P99 latency.
- CPU utilisation rising.
- Pending compactions increasing.

Your task:

1. Identify affected nodes.
2. Compare workload and resource metrics.
3. Inspect compaction behaviour.
4. Investigate request latency.
5. Identify whether the bottleneck is CPU, storage, network or workload-related.
6. Prepare an evidence-based report.

## Scenario 02 — IoT Data Platform

Millions of device events arrive continuously.

Symptoms:

- Sustained writes.
- Growing storage.
- Increasing background work.

Your task:

- Monitor write throughput.
- Track storage growth.
- Monitor compaction.
- Forecast capacity.
- Design meaningful alerts.

## Scenario 03 — Online Learning Platform

Students report slow loading of their dashboards.

Symptoms:

- API P99 latency rises.
- Some database requests time out.
- Most other services remain healthy.

Your task:

- Follow request traces.
- Identify database latency contribution.
- Inspect Cassandra node metrics.
- Correlate application logs.
- Prepare a troubleshooting report.

## Scenario 04 — Multi-Datacenter Platform

Users in one region report higher latency.

Your task:

- Compare datacenter metrics.
- Inspect regional network behaviour.
- Compare node-level latency.
- Investigate replication and workload patterns.
- Document possible causes.

## Scenario 05 — Storage Capacity Warning

Cassandra data directories approach their operational limit.

Your task:

- Investigate storage growth.
- Identify large tables.
- Inspect snapshots and logs.
- Review compaction.
- Forecast future capacity.
- Prepare a safe capacity action plan.

---

# 🎤 PART 29 — INTERVIEW PREPARATION

## Beginner Questions

**Q1. What is monitoring?**

Monitoring is the collection and examination of system information to understand its health and behaviour.

**Q2. What is observability?**

Observability is the ability to understand a system's internal state using information it produces.

**Q3. What are the three traditional pillars of observability?**

Metrics, logs and traces.

**Q4. What is a metric?**

A numerical measurement associated with a system property.

**Q5. What is a log?**

A record of a system or application event.

**Q6. What is a trace?**

A representation of a request's execution path through services.

**Q7. What is Prometheus?**

An open-source monitoring and alerting system based on time-series metrics.

**Q8. What is Grafana?**

A platform for visualising and exploring metrics and other observability data.

**Q9. What is JMX?**

Java Management Extensions, a technology for monitoring and managing Java applications.

**Q10. What is an exporter?**

A component that exposes metrics in a format that a monitoring system can collect.

## Intermediate Questions

**Q11. What is a counter?**

A metric that generally increases monotonically during a process lifetime.

**Q12. What is a gauge?**

A metric that can increase or decrease.

**Q13. What is a histogram?**

A metric structure that groups observations into buckets.

**Q14. What is cardinality?**

The number of distinct time series created by metric label combinations.

**Q15. Why is high cardinality dangerous?**

It can increase memory, storage and query costs.

**Q16. What is P99 latency?**

A latency value at or below which 99% of measured observations fall.

**Q17. What is tail latency?**

Latency at the slower end of a distribution.

**Q18. What is GC?**

Garbage Collection, the JVM mechanism for reclaiming memory occupied by unreachable objects.

**Q19. What is an alert?**

A notification generated when a defined operational condition occurs.

**Q20. What is alert fatigue?**

A situation in which excessive or irrelevant alerts reduce the effectiveness of alert notifications.

## Advanced Questions

**Q21. Why should Cassandra nodes be monitored individually?**

Because cluster averages can hide local resource or workload problems.

**Q22. Why is JMX important in Cassandra monitoring?**

It exposes management and operational information from the Java-based Cassandra process.

**Q23. Why should JMX be protected?**

Because management interfaces can expose sensitive operational capabilities and information.

**Q24. What is the difference between client-side and server-side latency?**

Client-side latency may include network, driver and application overhead, while server-side latency measures a narrower portion of processing.

**Q25. Why are histograms useful for latency monitoring?**

They preserve distribution information and can be aggregated across instances to estimate quantiles.

**Q26. Why is a high CPU percentage not enough to diagnose performance problems?**

CPU utilisation must be correlated with workload, queues, latency, disk and network behaviour.

**Q27. What does a growing compaction backlog suggest?**

Background compaction work may be arriving faster than it is being completed.

**Q28. Why is a monitoring target being UP not proof of complete Cassandra health?**

It only indicates successful scraping at that time, not that every database function or metric is healthy.

**Q29. What is distributed tracing?**

A technique for following a request across multiple services using related spans.

**Q30. Why is a baseline important for performance tuning?**

It provides a reference for evaluating whether a change improved or degraded performance.

**Q31. What is an SLI?**

A measured indicator of service behaviour.

**Q32. What is an SLO?**

A target defined for a service-level indicator.

**Q33. What is an SLA?**

A formal service-level agreement.

**Q34. What is an error budget?**

The amount of unreliability permitted under an SLO.

**Q35. Why should monitoring systems themselves be monitored?**

Because failure of the monitoring platform can create blind spots and prevent incident detection.

---

# 💻 PART 30 — PROGRAMMING AND ENGINEERING CHALLENGES

## Challenge 01 — Metric Parser

Create a Python application that reads Prometheus text-format metrics and extracts:

- Metric name.
- Labels.
- Value.

Handle comments and malformed input.

## Challenge 02 — Latency Percentile Calculator

Input:

```python
latencies = [
    10, 12, 15, 18, 20,
    25, 30, 35, 40, 100
]
```

Calculate:

- Mean.
- Median.
- P95.
- P99.

Document the percentile interpolation method because different tools may use different conventions.

## Challenge 03 — Disk Capacity Alert

Create a script that:

1. Reads disk usage.
2. Compares usage with a configurable threshold.
3. Produces a warning.
4. Generates a JSON report.

## Challenge 04 — Cassandra Health Parser

Parse saved Nodetool outputs and produce a structured node inventory.

## Challenge 05 — Monitoring Report Generator

Convert metric samples into a Markdown report.

## Challenge 06 — Alert Rule Validator

Build a tool that checks alert configuration structure and required fields.

## Challenge 07 — Capacity Forecasting

Estimate future storage from historical measurements.

## Challenge 08 — Incident Timeline Generator

Convert timestamped events into a chronological incident timeline.

## Challenge 09 — Dashboard Documentation Generator

Generate dashboard documentation from a structured dashboard inventory.

## Challenge 10 — Observability Correlation Tool

Build a prototype that correlates:

- Application errors.
- Cassandra latency.
- Node CPU.
- Disk latency.

Use timestamps and documented assumptions.

---

# 📝 PART 31 — KNOWLEDGE ASSESSMENT

## MCQ 01

Which of the following is a traditional observability signal?

A. Metrics.  
B. Keyboard.  
C. Compiler.  
D. Source code only.

**Answer: A**

## MCQ 02

Which technology is used for Java application management?

A. JMX.  
B. HTML.  
C. CSS.  
D. DNS.

**Answer: A**

## MCQ 03

Prometheus primarily collects:

A. Time-series metrics.  
B. Images.  
C. Source code.  
D. Database backups.

**Answer: A**

## MCQ 04

Which metric type is designed for a value that can increase and decrease?

A. Counter.  
B. Gauge.  
C. Constant.  
D. Trace.

**Answer: B**

## MCQ 05

What does P99 represent?

A. Minimum latency.  
B. Maximum latency.  
C. A latency value at or below which 99% of observations fall.  
D. Average CPU.

**Answer: C**

## MCQ 06

What is the purpose of Grafana?

A. Visualisation and observability.  
B. Cassandra replication.  
C. Linux kernel compilation.  
D. Database partitioning.

**Answer: A**

## MCQ 07

What does a growing compaction backlog potentially indicate?

A. Compaction work may be falling behind.  
B. The database is automatically backed up.  
C. All nodes have stopped.  
D. Network encryption is disabled.

**Answer: A**

## MCQ 08

What is distributed tracing used for?

A. Following requests across services.  
B. Deleting SSTables.  
C. Creating Linux users.  
D. Changing replication factor.

**Answer: A**

## MCQ 09

What is alert fatigue?

A. High CPU usage.  
B. Excessive irrelevant alerts reducing attention.  
C. Low disk space.  
D. Failed compaction.

**Answer: B**

## MCQ 10

What does SLO represent?

A. Service Level Objective.  
B. Storage Level Operation.  
C. Server Log Output.  
D. System Latency Order.

**Answer: A**

---

# 📚 PART 32 — IMPORTANT TERMINOLOGY

| Term | Meaning |
|---|---|
| Monitoring | Continuous system observation |
| Observability | Understanding internal system state |
| Metric | Numerical system measurement |
| Counter | Monotonically increasing measurement |
| Gauge | Measurement that can increase or decrease |
| Histogram | Distribution of observations using buckets |
| Cardinality | Number of distinct metric series |
| Time Series | Measurements indexed by time |
| PromQL | Prometheus Query Language |
| Exporter | Component exposing metrics |
| Scraping | Collecting metrics from targets |
| JMX | Java Management Extensions |
| MBean | Managed Bean |
| JVM | Java Virtual Machine |
| Heap | JVM object memory area |
| GC | Garbage Collection |
| GC Pause | Application interruption associated with GC |
| Latency | Time taken by an operation |
| Throughput | Work completed per unit of time |
| Concurrency | Overlapping work |
| Saturation | Resource approaching or exceeding capacity |
| Tail Latency | Slow end of latency distribution |
| P50 | Median latency |
| P95 | 95th percentile |
| P99 | 99th percentile |
| Span | Individual operation in a trace |
| Trace | End-to-end request execution representation |
| Alert | Notification about an operational condition |
| Alert Fatigue | Reduced alert effectiveness from excessive notifications |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| Error Budget | Permitted unreliability under an SLO |
| Capacity Forecasting | Estimating future resource requirements |
| Configuration Drift | Difference between intended and actual configuration |
| Incident | Event disrupting or threatening service operation |

---

# 📖 PART 33 — OFFICIAL DOCUMENTATION AND LEARNING RESOURCES

Use official documentation as the primary reference for production implementation.

## Apache Cassandra

- Documentation: https://cassandra.apache.org/doc/latest/
- Source code: https://github.com/apache/cassandra
- Monitoring and metrics: https://cassandra.apache.org/doc/latest/cassandra/managing/operating/metrics.html
- Nodetool documentation: https://cassandra.apache.org/doc/latest/cassandra/managing/tools/nodetool/nodetool.html

Always select the documentation version matching your installed Cassandra release.

## Prometheus

- Official documentation: https://prometheus.io/docs/
- PromQL: https://prometheus.io/docs/prometheus/latest/querying/basics/
- Alerting: https://prometheus.io/docs/alerting/latest/overview/
- Exporters: https://prometheus.io/docs/instrumenting/exporters/

## Grafana

- Documentation: https://grafana.com/docs/
- Dashboards: https://grafana.com/docs/grafana/latest/dashboards/
- Alerting: https://grafana.com/docs/grafana/latest/alerting/

## JMX Exporter

- Repository: https://github.com/prometheus/jmx_exporter

## Node Exporter

- Repository: https://github.com/prometheus/node_exporter

## OpenTelemetry

- Documentation: https://opentelemetry.io/docs/
- Concepts: https://opentelemetry.io/docs/concepts/
- Collector: https://opentelemetry.io/docs/collector/

## Grafana Observability Stack

- Loki: https://grafana.com/oss/loki/
- Tempo: https://grafana.com/oss/tempo/

## Linux Monitoring

- sysstat: https://github.com/sysstat/sysstat
- Linux kernel documentation: https://docs.kernel.org/

---

# 🏁 PART 34 — MODULE COMPLETION CHECKLIST

## Monitoring Fundamentals

- [ ] Understand monitoring.
- [ ] Understand observability.
- [ ] Understand metrics.
- [ ] Understand logs.
- [ ] Understand traces.
- [ ] Understand time-series data.
- [ ] Understand metric types.
- [ ] Understand cardinality.

## Performance Measurements

- [ ] Understand latency.
- [ ] Understand throughput.
- [ ] Understand concurrency.
- [ ] Understand percentiles.
- [ ] Understand tail latency.
- [ ] Understand Little's Law.
- [ ] Understand saturation.

## Cassandra Monitoring

- [ ] Understand Cassandra monitoring architecture.
- [ ] Understand JMX.
- [ ] Understand MBeans.
- [ ] Understand Nodetool metrics.
- [ ] Monitor read and write behaviour.
- [ ] Monitor dropped messages.
- [ ] Monitor thread pools.
- [ ] Monitor compaction.
- [ ] Monitor storage.
- [ ] Monitor repair and streaming.

## Prometheus

- [ ] Understand Prometheus architecture.
- [ ] Understand exporters.
- [ ] Configure scrape targets.
- [ ] Understand PromQL.
- [ ] Query counters.
- [ ] Query gauges.
- [ ] Understand histograms.
- [ ] Understand cardinality.

## Grafana

- [ ] Configure data sources.
- [ ] Create dashboards.
- [ ] Create panels.
- [ ] Use variables.
- [ ] Create Cassandra overview dashboard.
- [ ] Create node-health dashboard.
- [ ] Create JVM dashboard.
- [ ] Create storage dashboard.

## JVM Monitoring

- [ ] Understand JVM heap.
- [ ] Understand garbage collection.
- [ ] Monitor heap.
- [ ] Monitor GC count.
- [ ] Monitor GC duration.
- [ ] Understand process memory.

## Infrastructure Monitoring

- [ ] Monitor CPU.
- [ ] Monitor RAM.
- [ ] Monitor disk.
- [ ] Monitor network.
- [ ] Understand load average.
- [ ] Understand OOM events.

## Logging and Tracing

- [ ] Understand log levels.
- [ ] Understand structured logging.
- [ ] Understand log rotation.
- [ ] Design centralised logging.
- [ ] Understand trace IDs.
- [ ] Understand spans.
- [ ] Understand OpenTelemetry.
- [ ] Understand sampling.

## Alert Engineering

- [ ] Understand alert rules.
- [ ] Configure Prometheus alerts.
- [ ] Understand Alertmanager.
- [ ] Create meaningful thresholds.
- [ ] Reduce alert noise.
- [ ] Document alert actions.

## Performance Operations

- [ ] Investigate high read latency.
- [ ] Investigate high write latency.
- [ ] Investigate compaction backlog.
- [ ] Investigate high CPU.
- [ ] Investigate memory pressure.
- [ ] Investigate disk saturation.
- [ ] Investigate dropped messages.
- [ ] Establish performance baselines.

## Capacity Engineering

- [ ] Monitor storage growth.
- [ ] Estimate growth rate.
- [ ] Forecast capacity.
- [ ] Understand headroom.
- [ ] Understand monitoring retention.
- [ ] Understand monitoring costs.

## Reliability Measurements

- [ ] Understand SLI.
- [ ] Understand SLO.
- [ ] Understand SLA.
- [ ] Calculate error budgets.

## Capstone

- [ ] Collect Cassandra metrics.
- [ ] Collect Linux metrics.
- [ ] Collect JVM metrics.
- [ ] Create Grafana dashboards.
- [ ] Configure alerts.
- [ ] Centralise logs.
- [ ] Demonstrate tracing.
- [ ] Create a capacity model.
- [ ] Generate health reports.
- [ ] Complete an incident simulation.
- [ ] Document the platform.

---

# 🎯 FINAL ENGINEERING CHALLENGE

Imagine that you are the database operations engineer for an online learning platform.

The platform serves thousands of students.

It has a Cassandra cluster distributed across two datacenters.

Your responsibility is to build its monitoring and performance operations platform.

## Environment

```text
APPLICATION:
Online Learning Platform

DATABASE:
Apache Cassandra

DATACENTERS:
2

NODES:
6

MONITORING:
Prometheus

VISUALISATION:
Grafana

JVM METRICS:
JMX Exporter

HOST METRICS:
Node Exporter

LOGGING:
Centralised Logging

TRACING:
OpenTelemetry

ALERTING:
Alertmanager
```

## Requirements

Your platform must:

1. Detect unavailable monitoring targets.
2. Monitor every Cassandra node.
3. Monitor CPU and memory.
4. Monitor storage capacity.
5. Track read and write performance.
6. Track compaction activity.
7. Monitor JVM behaviour.
8. Collect application logs.
9. Support distributed tracing.
10. Alert on important operational conditions.
11. Forecast storage growth.
12. Generate health reports.

## Final Deliverables

```text
01. Architecture Diagram

02. Prometheus Configuration

03. Exporter Configuration

04. Cassandra Metric Catalogue

05. Grafana Dashboards

06. Alert Rules

07. Centralised Logging Design

08. Distributed Tracing Demonstration

09. Capacity Forecasting Tool

10. Incident Investigation Report

11. Performance Baseline Report

12. Operations Documentation
```

## Evaluation Criteria

| Category | Evaluation |
|---|---|
| Monitoring | Correct metrics collected |
| Cassandra | Database-specific understanding |
| JVM | Runtime behaviour understood |
| Infrastructure | Host health monitored |
| Visualisation | Useful dashboards |
| Alerting | Actionable alerts |
| Logging | Searchable event information |
| Tracing | Request flow understood |
| Performance | Evidence-based investigation |
| Capacity | Reasonable forecasting |
| Documentation | Reproducibility and clarity |

**Important:** Do not claim that a monitoring platform is production-ready simply because dashboards display graphs. Validate metric correctness, alert delivery, retention, access control, failure behaviour and operational procedures.

---

# 🏆 MODULE 02 — FINAL ENGINEERING SUMMARY

**Level:** 05 — Operate

**Module:** 02 of 03

**Name:** Monitoring, Observability and Performance Operations

**Primary Focus:** Monitoring, metrics, logs, traces, Cassandra internals, JVM, infrastructure, alerting, troubleshooting, performance and capacity engineering.

**Main Technologies:**

- Apache Cassandra.
- JMX.
- Prometheus.
- Grafana.
- JMX Exporter.
- Node Exporter.
- Alertmanager.
- OpenTelemetry.
- Python.
- Linux.

**Expected Outcome:**

Ability to build an observability platform, monitor Cassandra infrastructure, investigate performance issues, interpret operational metrics and make evidence-based engineering decisions.

---

# 🚀 WHAT COMES NEXT?

# LEVEL 05 — MODULE 03 OF 03

# PRODUCTION RELIABILITY, SECURITY AND DISASTER RECOVERY

Now we reach the final module of Level 05.

This module will merge the complete remaining subjects from the previous five-module plan.

We will learn:

### 🔐 Security Engineering

- Authentication.
- Authorisation.
- Role-Based Access Control.
- Users and roles.
- TLS.
- Encryption.
- Secrets management.
- Network security.
- Secure deployment.
- Production hardening.

### 💾 Backup and Disaster Recovery

- Snapshots.
- Incremental backups.
- Backup validation.
- Restore procedures.
- Point-in-time recovery concepts.
- RPO.
- RTO.
- Disaster recovery architecture.
- Multi-datacenter recovery.

### 🛡️ Reliability Engineering

- SRE.
- Availability.
- Fault tolerance.
- Failure domains.
- Reliability targets.
- Error budgets.
- Resilience testing.

### 🚨 Incident Engineering

- Incident detection.
- Incident response.
- Triage.
- Root cause analysis.
- Postmortems.
- Runbooks.
- Operational communication.

### 🧪 Advanced Production Engineering

- Chaos engineering.
- Failure injection.
- Recovery validation.
- Security testing.
- Production readiness reviews.
- Reliability assessments.

**Remember: Module 03 will absorb the entire previous Security and Production Hardening module. We are keeping the three-module structure without dropping those subjects.**

---

# ❤️ FINAL WORD

Ek baat yaad rakhna, engineer.

```text
DEPLOYMENT
    |
    ▼
Your database is running.

MONITORING
    |
    ▼
You know what is happening.

OBSERVABILITY
    |
    ▼
You can investigate why.

PERFORMANCE ENGINEERING
    |
    ▼
You can improve how it behaves.

RELIABILITY ENGINEERING
    |
    ▼
You can keep it dependable.
```

A database engineer knows how to run a database.

A production engineer knows how to understand, measure, investigate and improve the system around it.

Aur ab hum usi direction mein ja rahe hain. 😎🚀

**MODULE 02 — COMPLETE.**
