# 🚀 APACHE CASSANDRA — LEVEL 05
# Production Operations, Infrastructure and Reliability Engineering

> 🧠 **Mission:** Learn to deploy, operate, monitor, secure, protect and troubleshoot Apache Cassandra clusters in production-like environments.

Welcome to Level 05! 🎉

Ab tak humne Cassandra ko samjha, use kiya, uski internal architecture explore ki aur performance evaluate karna seekha.

Lekin production engineering ki duniya mein ek bahut important difference hota hai:

```text
Learning Cassandra
       |
       ▼
Using Cassandra
       |
       ▼
Engineering Cassandra
       |
       ▼
Evaluating Cassandra
       |
       ▼
OPERATING CASSANDRA  ◀ YOU ARE HERE
```

Imagine karo tum ek company ke database engineering team mein kaam karte ho.

Company ka application thousands of users serve kar raha hai.

Suddenly:

- Ek Cassandra node unavailable ho jaata hai.
- Disk space dangerously low ho jaati hai.
- Read latency increase hone lagti hai.
- Compaction backlog build ho raha hai.
- Monitoring system alerts generate kar raha hai.
- Database credentials leak hone ka suspicion hai.
- Company ko disaster recovery test karna hai.

Ab tum sirf developer nahi ho.

Tumhe infrastructure, observability, reliability, security aur incident management samajhna padega.

**Yahi Level 05 ka purpose hai.** 🔥

---

# 🗺️ LEVEL 05 ROADMAP

## Level 05 — Operate

```text
                  LEVEL 05
                    OPERATE
                      |
       ┌──────────────┼──────────────┐
       |              |              |
       ▼              ▼              ▼
  DEPLOYMENT      OBSERVABILITY   DATA PROTECTION
       |              |              |
       └──────────────┼──────────────┘
                      |
              ┌───────┴────────┐
              |                |
              ▼                ▼
           SECURITY         RELIABILITY
              |                |
              └───────┬────────┘
                      |
                      ▼
              PRODUCTION MASTERy
```

## Five Modules

| Module | Name | Primary Focus |
|---|---|---|
| 01 | Cassandra Cluster Deployment and Infrastructure | Deploy and manage clusters |
| 02 | Monitoring, Observability and Performance Operations | Observe and diagnose systems |
| 03 | Backup, Restore and Disaster Recovery | Protect and recover data |
| 04 | Security and Production Hardening | Protect infrastructure and data |
| 05 | Production Reliability and Incident Engineering | Handle failures and maintain reliability |

## Level 05 Capstone

### 🏆 Production Cassandra Operations and Reliability Platform

Build a production-like Cassandra operations environment that includes:

- Cluster deployment.
- Infrastructure automation.
- Monitoring.
- Alerting.
- Backup and restoration.
- Security controls.
- Failure simulation.
- Incident response.
- Operational documentation.
- Reliability reporting.

---

# 🎯 LEVEL 05 LEARNING OBJECTIVES

After completing this level, you should be able to:

### Infrastructure Engineering
- Understand production infrastructure.
- Deploy multi-node Cassandra clusters.
- Configure nodes, racks and datacenters.
- Understand hardware and storage requirements.
- Automate deployment.
- Perform controlled cluster expansion.
- Understand rolling upgrades.

### Observability Engineering
- Monitor cluster health.
- Collect Cassandra metrics.
- Understand JMX.
- Configure Prometheus.
- Build Grafana dashboards.
- Configure alerting.
- Investigate performance degradation.

### Data Protection
- Understand backup strategies.
- Create snapshots.
- Understand incremental backups.
- Restore data.
- Design disaster recovery plans.
- Understand RPO and RTO.
- Validate recovery procedures.

### Security Engineering
- Understand authentication.
- Configure authorisation.
- Manage roles and permissions.
- Understand TLS.
- Secure client and node communication.
- Protect credentials.
- Harden production infrastructure.

### Reliability Engineering
- Understand SRE fundamentals.
- Define SLI, SLO and SLA.
- Manage incidents.
- Perform root cause analysis.
- Build runbooks.
- Conduct failure exercises.
- Improve reliability through postmortems.

---

# 🧩 MODULE 01 — CASSANDRA CLUSTER DEPLOYMENT AND INFRASTRUCTURE

> 🎯 Mission: Learn how to build and manage a Cassandra cluster that can operate reliably outside your laptop.

## Chapter 01 — Understanding Production Infrastructure

### 1.1 What Is Infrastructure?

Infrastructure is the collection of hardware, software, networking and services required to run an application.

Imagine a school.

A school needs:

- Building.
- Electricity.
- Water.
- Classrooms.
- Teachers.
- Security.
- Communication.

Similarly, a production database needs:

- Servers.
- CPU.
- RAM.
- Storage.
- Networking.
- Operating system.
- Database software.
- Security.
- Monitoring.
- Backup systems.

```text
             PRODUCTION INFRASTRUCTURE
                       |
          ┌────────────┼────────────┐
          |            |            |
       COMPUTE       STORAGE      NETWORK
          |            |            |
         CPU          SSD         Bandwidth
         RAM          HDD         Latency
          |            |            |
          └────────────┼────────────┘
                       |
                       ▼
                 OPERATING SYSTEM
                       |
                       ▼
                APACHE CASSANDRA
                       |
                       ▼
                  APPLICATIONS
```

### 1.2 Development vs Staging vs Production

| Environment | Purpose |
|---|---|
| Development | Build and experiment |
| Testing | Verify functionality |
| Staging | Validate production-like behaviour |
| Production | Serve real users and workloads |

Example:

```text
Developer Laptop
      |
      ▼
Development
      |
      ▼
Testing
      |
      ▼
Staging
      |
      ▼
Production
```

Never assume that a configuration that works on a laptop is production-ready.

### 1.3 Why Production Environments Are Different

Production systems have:

- Real traffic.
- Real data.
- Multiple users.
- Availability requirements.
- Security requirements.
- Operational constraints.
- Recovery requirements.

A production cluster must be designed for failure, not just successful startup.

---

## Chapter 02 — Cassandra Cluster Architecture in Production

### 2.1 What Is a Cluster?

A Cassandra cluster is a group of Cassandra nodes working together to store and serve distributed data.

```text
                 APPLICATION
                      |
                      ▼
              CASSANDRA CLUSTER
                      |
       ┌──────────────┼──────────────┐
       |              |              |
       ▼              ▼              ▼
     NODE 1         NODE 2         NODE 3
       |              |              |
     Data           Data           Data
       |              |              |
       └──────────────┼──────────────┘
                      |
                Distributed Data
```

Each node participates in the distributed architecture.

Cassandra uses a peer-to-peer architecture rather than relying on one permanent master node.

### 2.2 Node

A node is an individual Cassandra instance.

Each node:

- Stores data.
- Participates in replication.
- Handles requests.
- Communicates with other nodes.
- Performs background operations.

### 2.3 Datacenter

A datacenter represents a logical grouping of nodes.

It may correspond to a physical datacenter, cloud region or another deployment boundary.

```text
                 CLUSTER
                    |
          ┌─────────┴─────────┐
          |                   |
          ▼                   ▼
         DC1                 DC2
          |                   |
      ┌───┼───┐           ┌───┼───┐
      |   |   |           |   |   |
     N1  N2  N3          N4  N5  N6
```

### 2.4 Rack

A rack is a topology grouping used by Cassandra's replication placement logic.

Rack awareness helps distribute replicas across failure domains.

```text
                   DC1
                    |
          ┌─────────┴─────────┐
          |                   |
        RACK A              RACK B
          |                   |
        N1, N2               N3, N4
```

Actual rack placement depends on topology configuration and snitch behaviour.

### 2.5 Replication Strategy

Production deployments commonly use NetworkTopologyStrategy.

Example:

```sql
CREATE KEYSPACE production_app
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

This configures three replicas in each listed datacenter.

The DC names must match the actual Cassandra topology.

**Important:** Replication is not a backup strategy.

It helps distribute data and availability, but accidental deletion or logical corruption can also propagate.

---

## Chapter 03 — Hardware Planning and Capacity Requirements

A production Cassandra node needs appropriate resources.

### 3.1 CPU

CPU supports:

- Request processing.
- Compression.
- Compaction.
- Encryption.
- Garbage collection.
- Background maintenance.

### 3.2 Memory

Memory supports:

- JVM heap.
- Memtables.
- Bloom filters.
- Index summaries.
- Operating-system page cache.
- Other off-heap structures.

Do not calculate memory requirements using JVM heap alone.

### 3.3 Storage

Storage must account for:

- SSTables.
- Commit logs.
- Snapshots.
- Compaction temporary space.
- Indexes.
- Logs.
- Operational headroom.

### 3.4 Network

Cassandra requires network communication for:

- Client requests.
- Replica coordination.
- Gossip.
- Replication.
- Repair.
- Streaming.
- Administrative operations.

### Infrastructure Planning Table

| Resource | Questions |
|---|---|
| CPU | Is processing capacity sufficient? |
| RAM | Is there enough memory for the workload and OS? |
| Disk | Is capacity sufficient with headroom? |
| IOPS | Can storage handle the access pattern? |
| Network | Is bandwidth sufficient? |
| Availability | Are failure domains separated? |
| Growth | Can the cluster scale? |

### Capacity Planning Formula

A basic storage estimate:

```text
Raw Logical Data
        |
        ▼
Replication Factor
        |
        ▼
Replica Storage Requirement
        |
        ▼
Operational Overhead
        |
        ▼
Required Capacity + Headroom
```

For a simplified example:

```text
Logical dataset = 100 GB
Replication Factor = 3

Approximate replica data = 300 GB
```

This is only a simplified baseline.

Real storage requirements must include compaction overhead, snapshots, indexes, compression, growth and other operational factors.

---

## Chapter 04 — Installing Cassandra in a Production-Like Environment

### 4.1 Installation Approaches

Common deployment approaches include:

- Apache Cassandra binary distribution.
- Package-based installation.
- Container-based development deployments.
- Kubernetes-based deployments.
- Managed Cassandra-compatible services.

The correct approach depends on operational requirements and the supported Cassandra version.

### 4.2 Version Management

Maintain a record of:

```text
Cassandra version
Java version
Operating system
Configuration revision
Deployment revision
Schema version
Monitoring agent version
```

Why?

Because production debugging becomes extremely difficult if you do not know exactly what is running.

### 4.3 Configuration Management

Important configuration areas include:

- Cluster name.
- Listen address.
- RPC address.
- Seed configuration.
- Datacenter and rack information.
- Snitch.
- Commit-log settings.
- Data directories.
- Authentication.
- Authorisation.
- TLS.
- JVM settings.

Configuration values must be selected according to the real deployment topology.

### 4.4 Seed Nodes

Seed nodes help nodes discover the cluster during startup.

They are not master nodes.

They do not permanently coordinate all database operations.

Use an appropriate seed configuration for the cluster topology.

---

## Chapter 05 — Deployment Automation

Manual installation becomes difficult when a cluster contains many nodes.

Automation helps maintain consistent configuration.

### Tools to Learn

| Tool | Purpose |
|---|---|
| Ansible | Configuration management |
| Terraform | Infrastructure provisioning |
| Docker | Containerisation |
| Kubernetes | Container orchestration |
| Helm | Kubernetes package management |
| Git | Configuration version control |
| CI/CD | Automated validation and deployment workflows |

### Infrastructure as Code

Instead of manually creating servers:

```text
Manual Process
     |
     ▼
Click and Configure
     |
     ▼
Different Settings
     |
     ▼
Configuration Drift
```

Use infrastructure as code:

```text
Version-controlled Configuration
             |
             ▼
      Infrastructure Plan
             |
             ▼
       Automated Apply
             |
             ▼
      Reproducible Setup
```

### Example Repository Structure

```text
cassandra-infrastructure/
│
├── terraform/
│   ├── modules/
│   ├── environments/
│   └── main.tf
│
├── ansible/
│   ├── inventory/
│   ├── roles/
│   └── playbooks/
│
├── docker/
│
├── kubernetes/
│
├── monitoring/
│
├── scripts/
│
└── docs/
```

### Learning Tasks

- Provision test infrastructure.
- Configure Cassandra nodes.
- Apply consistent settings.
- Validate node connectivity.
- Record deployment changes.
- Test repeatable deployment.

---

## Chapter 06 — Cluster Expansion and Node Lifecycle

Production clusters evolve.

New nodes may be required because:

- Data grows.
- Traffic increases.
- Capacity becomes insufficient.
- Failure-domain requirements change.

### Adding Nodes

Conceptual lifecycle:

```text
Prepare Infrastructure
        |
        ▼
Install Cassandra
        |
        ▼
Configure Topology
        |
        ▼
Join Cluster
        |
        ▼
Stream Required Data
        |
        ▼
Validate Cluster
```

### Removing Nodes

A node should not simply be shut down and forgotten.

Cassandra provides lifecycle operations for controlled topology changes.

Learn:

- `nodetool status`
- `nodetool decommission`
- `nodetool removenode`
- `nodetool bootstrap`
- `nodetool cleanup`

These commands have different purposes and operational prerequisites.

Always consult the documentation for the installed Cassandra version and follow a reviewed runbook.

### Important Concept — Streaming

When nodes join or topology changes occur, Cassandra may stream data between nodes.

This consumes:

- Network bandwidth.
- Disk I/O.
- CPU.
- Memory.

Topology changes should be planned so they do not overload the production workload.

---

## Chapter 07 — Rolling Restarts and Upgrades

Production systems need maintenance without unnecessary downtime.

### Rolling Restart

A rolling restart restarts nodes individually rather than stopping the entire cluster simultaneously.

Conceptually:

```text
Node 1 → Restart → Validate
                    |
Node 2 → Restart → Validate
                    |
Node 3 → Restart → Validate
```

The exact order and safety checks depend on topology and workload.

### Upgrade Engineering

A database upgrade may involve:

1. Reviewing compatibility.
2. Checking release notes.
3. Verifying supported upgrade paths.
4. Taking and validating backups.
5. Checking schema and driver compatibility.
6. Testing in staging.
7. Planning maintenance.
8. Upgrading according to documented procedures.
9. Validating cluster health.
10. Monitoring after the upgrade.

Never assume that jumping directly from any older Cassandra version to the latest version is supported.

### Module 01 Practical Labs

| Lab | Task | Deliverable |
|---|---|---|
| 01 | Audit deployment environment | `environment-audit.md` |
| 02 | Build local multi-node cluster | `cluster-lab/` |
| 03 | Configure datacenters and racks | `topology-design.md` |
| 04 | Plan hardware requirements | `capacity-plan.xlsx` |
| 05 | Automate installation | `deployment-automation/` |
| 06 | Add a node in a test cluster | `node-expansion-report.md` |
| 07 | Perform controlled node removal | `node-lifecycle-report.md` |
| 08 | Plan a rolling restart | `rolling-restart-runbook.md` |
| 09 | Study upgrade compatibility | `upgrade-plan.md` |
| 10 | Validate deployment consistency | `deployment-validation.md` |

### Module 01 Completion Outcome

You should be able to design, deploy and maintain a production-like Cassandra cluster.

---

# 🧩 MODULE 02 — MONITORING, OBSERVABILITY AND PERFORMANCE OPERATIONS

> 🎯 Mission: Learn to understand what is happening inside a running Cassandra cluster before users start complaining.

## Chapter 01 — Monitoring vs Observability

Imagine a car.

A dashboard tells you:

- Speed.
- Fuel.
- Engine temperature.
- Warning indicators.

That is monitoring.

But when the engine starts behaving strangely, you need diagnostic information to understand why.

That is the broader idea of observability.

### Monitoring

Monitoring tells us whether predefined conditions are healthy.

Examples:

- CPU is high.
- Disk space is low.
- Node is unavailable.
- Request errors increased.

### Observability

Observability helps investigate why the system behaves in a particular way.

It commonly combines:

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
       Numbers     Events      Request flow
          |           |           |
          └───────────┼───────────┘
                      |
                      ▼
              SYSTEM UNDERSTANDING
```

---

## Chapter 02 — Metrics Engineering

A metric is a numerical measurement collected over time.

Examples:

- CPU usage.
- Read operations per second.
- Write operations per second.
- Memory consumption.
- Disk latency.
- Request failures.

### 2.1 CPU Metrics

Monitor:

- Total CPU utilisation.
- User CPU.
- System CPU.
- I/O wait.
- Per-process CPU.

### 2.2 Memory Metrics

Monitor:

- JVM heap usage.
- Heap occupancy.
- Off-heap usage.
- System memory.
- Swap activity.
- Garbage collection.

### 2.3 Disk Metrics

Monitor:

- Available storage.
- Disk utilisation.
- Read/write throughput.
- IOPS.
- Disk latency.
- Queue depth.

### 2.4 Cassandra-Specific Metrics

Study:

- Read latency.
- Write latency.
- Read throughput.
- Write throughput.
- Pending tasks.
- Dropped messages.
- Compaction activity.
- Tombstone-related behaviour.
- SSTable counts.
- Client connections.
- Request failures.

Exact metric names and availability depend on Cassandra version and metric provider.

---

## Chapter 03 — JMX and Cassandra Metrics

JMX stands for Java Management Extensions.

Cassandra exposes many operational metrics and management interfaces through JMX.

Think of JMX as a management window into the running JVM and Cassandra process.

```text
             CASSANDRA PROCESS
                    |
                    ▼
                   JMX
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        Metrics  Management  Runtime
          |         |         |
          └─────────┼─────────┘
                    |
                    ▼
             Monitoring Tools
```

### What to Learn

- JMX basics.
- MBeans.
- Cassandra metrics.
- JMX connectivity.
- Secure JMX configuration.
- Exporting metrics.

### Security Warning

Do not expose management interfaces publicly without appropriate protection.

Use network restrictions, authentication where supported and secure access practices.

---

## Chapter 04 — Prometheus

Prometheus is a monitoring and time-series metrics collection system.

It collects numerical metrics and stores them as time-series data.

### Architecture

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
         Time-Series DB
              |
              ▼
       Query and Analysis
```

### Important Concepts

- Metrics.
- Labels.
- Time series.
- Scrape intervals.
- Targets.
- PromQL.
- Alerting rules.

### Example PromQL

A conceptual query for CPU usage might look like:

```promql
100 * (1 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m])
))
```

This example assumes suitable node-exporter metrics are available.

### What to Practise

- Install Prometheus.
- Configure scrape targets.
- Verify target health.
- Explore metrics.
- Write PromQL queries.
- Create alert rules.

---

## Chapter 05 — Grafana

Grafana helps visualise metrics and build operational dashboards.

### Dashboard Design

A Cassandra dashboard should include:

```text
┌────────────────────────────────────┐
│          CLUSTER OVERVIEW          │
├────────────────────────────────────┤
│ Node Health     | CPU              │
├─────────────────┼──────────────────┤
│ Read Latency    | Write Latency    │
├─────────────────┼──────────────────┤
│ Disk I/O        | Network Traffic  │
├─────────────────┼──────────────────┤
│ Compaction      | JVM / GC         │
├─────────────────┼──────────────────┤
│ Pending Tasks   | Errors           │
└────────────────────────────────────┘
```

### Dashboard Design Principles

- Show important information first.
- Use consistent units.
- Include time ranges.
- Avoid unnecessary metrics.
- Separate node-level and cluster-level views.
- Provide context for alerts.
- Make abnormal behaviour easy to identify.

---

## Chapter 06 — Logging Engineering

Logs are records of events produced by applications and infrastructure.

Example:

```text
2026-12-21 10:30:00 INFO Node started
2026-12-21 10:31:00 WARN Request latency increased
2026-12-21 10:32:00 ERROR Connection timeout
```

These are illustrative examples.

### Log Levels

| Level | Meaning |
|---|---|
| TRACE | Very detailed diagnostic information |
| DEBUG | Debugging information |
| INFO | Normal operational events |
| WARN | Unexpected but potentially recoverable behaviour |
| ERROR | An operation or component encountered a failure |

Actual log levels and formatting depend on the configuration and version.

### What to Investigate

- Startup logs.
- Shutdown events.
- Authentication failures.
- Timeout messages.
- Connection failures.
- Disk errors.
- Compaction problems.
- JVM warnings.
- Node communication issues.

### Log Management

Learn:

- Log rotation.
- Retention.
- Centralised collection.
- Access control.
- Sensitive-data filtering.
- Search and correlation.

Do not log credentials or sensitive application data.

---

## Chapter 07 — Distributed Tracing

A user request may travel through multiple services.

```text
Client
  |
  ▼
API Gateway
  |
  ▼
Application
  |
  ▼
Database Driver
  |
  ▼
Cassandra
```

Tracing helps connect the stages of a request.

It can help identify whether delays occur in:

- API processing.
- Authentication.
- Driver connection.
- Database communication.
- External services.

### Learn

- Trace IDs.
- Span IDs.
- Parent-child spans.
- Distributed context propagation.
- Sampling.
- Trace visualisation.

Tools to explore include OpenTelemetry-compatible instrumentation and tracing backends.

Do not assume that Cassandra automatically provides complete end-to-end tracing for your application. Instrumentation must be designed.

---

## Chapter 08 — Alert Engineering

An alert should tell an operator that something needs attention.

Poor alert:

> CPU is 70%.

Better alert:

> CPU has remained above the defined threshold, while request latency and queueing have also increased.

The second alert provides more useful context.

### Alert Categories

| Category | Example |
|---|---|
| Availability | Node unavailable |
| Capacity | Disk nearing exhaustion |
| Performance | P99 latency rising |
| Reliability | Error rate increasing |
| Security | Repeated authentication failures |
| Operations | Compaction backlog |

### Alert Fatigue

Too many low-value alerts can cause operators to ignore important notifications.

Design alerts around actionable conditions.

### Alert Lifecycle

```text
Metric Collection
       |
       ▼
Condition Evaluation
       |
       ▼
Alert Triggered
       |
       ▼
Notification
       |
       ▼
Investigation
       |
       ▼
Resolution
```

---

## Chapter 09 — Operational Performance Analysis

Now connect observability with performance engineering.

Suppose:

```text
CPU: Increasing
P99: Increasing
Throughput: Flat
Pending tasks: Increasing
```

This combination suggests possible saturation or queueing.

But you need additional evidence.

Investigate:

- Which node is affected?
- Is CPU spent on compaction?
- Are requests unevenly distributed?
- Is the client generating retries?
- Is disk latency increasing?
- Are pending tasks accumulating?

### Performance Investigation Workflow

```text
OBSERVE
   |
   ▼
IDENTIFY ANOMALY
   |
   ▼
COLLECT CONTEXT
   |
   ▼
FORM HYPOTHESIS
   |
   ▼
CHECK METRICS + LOGS
   |
   ▼
REPRODUCE IF POSSIBLE
   |
   ▼
VALIDATE CAUSE
   |
   ▼
IMPLEMENT CORRECTION
```

### Module 02 Practical Labs

| Lab | Task | Deliverable |
|---|---|---|
| 01 | Inspect Cassandra metrics | `metrics-inventory.md` |
| 02 | Explore JMX | `jmx-lab/` |
| 03 | Configure Prometheus | `prometheus-config/` |
| 04 | Build Grafana dashboard | `cassandra-dashboard.json` |
| 05 | Analyse Cassandra logs | `log-analysis.md` |
| 06 | Create operational alerts | `alert-rules/` |
| 07 | Explore distributed tracing | `tracing-lab/` |
| 08 | Investigate latency increase | `latency-investigation.md` |
| 09 | Detect compaction backlog | `compaction-observation.md` |
| 10 | Build operational health report | `cluster-health-report.md` |

### Module 02 Completion Outcome

You should be able to monitor a Cassandra cluster, identify abnormal behaviour and investigate operational problems using evidence.

---

# 🧩 MODULE 03 — BACKUP, RESTORE AND DISASTER RECOVERY

> 🎯 Mission: Learn how to protect data and recover when things go wrong.

This module is extremely important.

Imagine a company has ten million customer records.

One day:

- Someone accidentally deletes important data.
- A storage device fails.
- An application writes corrupted information.
- A datacenter becomes unavailable.
- A ransomware incident affects infrastructure.

What happens now?

A production engineer should already have a recovery strategy.

**Hope is not a backup strategy.** 😭

---

## Chapter 01 — Understanding Backup

A backup is a separate recoverable copy of data.

```text
             LIVE DATABASE
                   |
                   ▼
                BACKUP
                   |
                   ▼
          SEPARATE STORAGE
                   |
                   ▼
            RECOVERY COPY
```

Why separate storage?

Because if the primary database and its backup are both lost, the backup is useless.

### Backup vs Replication

| Replication | Backup |
|---|---|
| Distributes data across replicas | Preserves recoverable copies |
| Helps availability | Helps recovery |
| Can propagate logical deletion | Can preserve earlier data |
| Supports distributed operation | Supports restoration |

Replication is not a substitute for backup.

---

## Chapter 02 — Cassandra Backup Architecture

Cassandra stores data using components such as:

- SSTables.
- Commit logs.
- Schema metadata.
- Configuration.
- Related operational information.

Backup design must account for the data required to restore a consistent and usable system.

### Snapshot

A snapshot is a point-in-time set of SSTable files created using Cassandra's snapshot functionality.

Example:

```bash
nodetool snapshot
```

A named snapshot can be created:

```bash
nodetool snapshot -t daily_backup
```

The exact command options and behaviour should be checked against the installed Cassandra version.

### Where Are Snapshots Stored?

Cassandra stores snapshot data under the relevant table data directories.

Their location depends on the configured data directories and directory layout.

### Snapshot Lifecycle

```text
Database Data
     |
     ▼
Create Snapshot
     |
     ▼
Snapshot Files
     |
     ▼
Copy to Separate Storage
     |
     ▼
Verify Backup
     |
     ▼
Retention Management
```

A snapshot stored only on the same disk as the database does not protect against that disk's loss.

---

## Chapter 03 — Incremental Backups

Incremental backups preserve SSTables created since the previous snapshot or backup boundary, depending on the backup workflow.

They can reduce the amount of data that must be copied repeatedly.

### Full vs Incremental Backup

| Full Backup | Incremental Backup |
|---|---|
| Captures a full recovery baseline | Captures subsequent changes/files |
| Larger backup workload | Can reduce repeated transfer |
| Easier conceptual recovery baseline | Requires correct chain management |

A recovery plan may combine:

- Full snapshot.
- Incremental backups.
- Commit-log archival, where configured and supported.
- Schema and configuration backups.

The exact combination depends on the recovery objective and operational tooling.

---

## Chapter 04 — Commit Log Archiving and Point-in-Time Recovery

Cassandra commit logs record mutations before they are flushed to SSTables.

With suitable configuration and archival procedures, commit-log segments can support recovery beyond the latest snapshot.

### Conceptual Recovery Timeline

```text
10:00  Snapshot
  |
  ▼
10:15  Mutation A
  |
  ▼
10:30  Mutation B
  |
  ▼
10:45  Mutation C
  |
  ▼
11:00  Accidental Deletion
```

A recovery design may restore the snapshot and replay appropriate archived commit logs to reach a desired point before the incident.

This is a simplified conceptual example.

Actual point-in-time recovery requires compatible tooling, archived commit logs, correct replay procedures and careful handling of mutations.

Do not assume that ordinary snapshots alone provide point-in-time recovery.

---

## Chapter 05 — Backup Retention and Storage Management

Keeping every backup forever is not practical.

A retention policy defines how long backups are preserved.

Example:

```text
Daily Backups:
Keep 14 days

Weekly Backups:
Keep 8 weeks

Monthly Backups:
Keep 12 months
```

These are illustrative policy values.

Actual retention should follow business, legal and recovery requirements.

### Backup Design Considerations

- Backup frequency.
- Backup duration.
- Data volume.
- Storage capacity.
- Encryption.
- Access control.
- Geographic separation.
- Retention.
- Verification.
- Recovery time.

---

## Chapter 06 — Restore Engineering

A backup is useful only if it can be restored.

This is a critical principle.

### Restore Workflow

```text
Select Recovery Point
        |
        ▼
Prepare Target Environment
        |
        ▼
Verify Backup Integrity
        |
        ▼
Restore Required Files
        |
        ▼
Validate Schema and Data
        |
        ▼
Run Application Tests
        |
        ▼
Approve Recovery
```

### Learn

- Snapshot restoration.
- SSTable restoration.
- Schema recovery.
- Node recovery.
- Cluster recovery.
- Incremental backup restoration.
- Commit-log replay where applicable.

Restore procedures must match the backup method, Cassandra version and topology.

---

## Chapter 07 — RPO and RTO

Two important disaster recovery concepts.

### RPO — Recovery Point Objective

RPO tells us how much data loss, measured in time, is acceptable.

Example:

```text
RPO = 15 minutes
```

The recovery strategy should aim to avoid losing more than the permitted amount of data.

### RTO — Recovery Time Objective

RTO tells us how quickly the service should be restored.

Example:

```text
RTO = 60 minutes
```

The recovery strategy should aim to restore service within the defined period.

### Visual Comparison

```text
RPO:
How far back can recovery go?

RTO:
How long can recovery take?
```

These are separate requirements.

A company may have a strict RPO but a more flexible RTO, or vice versa.

---

## Chapter 08 — Disaster Recovery Architecture

A disaster recovery design defines how the service and its data can be recovered after a major failure.

### Common Strategies

1. Backup-based recovery.
2. Cross-datacenter replication.
3. Standby infrastructure.
4. Warm standby.
5. Active-active architecture.
6. Infrastructure recreation from code.

These approaches have different costs and operational complexity.

### Primary and Recovery Environment

```text
        PRIMARY ENVIRONMENT
                |
                ▼
          Production Data
                |
                ▼
       Replication / Backup
                |
                ▼
        RECOVERY ENVIRONMENT
                |
                ▼
           Restoration
                |
                ▼
        Service Recovery
```

Replication and backup solve different problems.

A cross-datacenter replica may help with availability, while an independent backup protects against certain logical and historical data-loss scenarios.

---

## Chapter 09 — Disaster Recovery Testing

Never assume a recovery plan works merely because documentation exists.

Perform recovery drills.

### Recovery Drill

1. Select a test recovery point.
2. Prepare an isolated environment.
3. Restore data.
4. Validate schema.
5. Validate representative records.
6. Test application access.
7. Measure recovery duration.
8. Compare actual RPO/RTO with objectives.
9. Record problems.
10. Update the runbook.

### Recovery Validation Checklist

- [ ] Backup exists.
- [ ] Backup is readable.
- [ ] Required schema is available.
- [ ] Restoration completes.
- [ ] Data is validated.
- [ ] Application works.
- [ ] Recovery time is recorded.
- [ ] Recovery point is verified.
- [ ] Access controls are restored.
- [ ] Documentation is updated.

---

## Chapter 10 — Backup Security

Backups contain valuable data.

They must be protected.

Learn:

- Encryption at rest.
- Encryption in transit.
- Access restrictions.
- Separate backup identities.
- Credential rotation.
- Immutable storage options.
- Geographic separation.
- Retention enforcement.
- Recovery access auditing.

A backup system should be protected from the same threats that may affect the primary environment.

### Module 03 Practical Labs

| Lab | Task | Deliverable |
|---|---|---|
| 01 | Create Cassandra snapshot | `snapshot-lab/` |
| 02 | Verify snapshot files | `backup-verification.md` |
| 03 | Design incremental backup | `incremental-backup-plan.md` |
| 04 | Study commit-log archival | `commitlog-recovery-study.md` |
| 05 | Restore data in an isolated cluster | `restore-lab/` |
| 06 | Define backup retention | `retention-policy.md` |
| 07 | Design RPO/RTO requirements | `recovery-objectives.md` |
| 08 | Create disaster recovery architecture | `dr-architecture.md` |
| 09 | Conduct a recovery drill | `recovery-drill-report.md` |
| 10 | Secure backup storage | `backup-security.md` |

### Module 03 Completion Outcome

You should be able to design, verify and execute a Cassandra backup and recovery strategy.

---

# 🧩 MODULE 04 — SECURITY AND PRODUCTION HARDENING

> 🎯 Mission: Learn how to protect Cassandra infrastructure, communication, identities and data.

A database may be fast, distributed and highly available.

But if unauthorised people can access it, the system is not production-ready.

Security is not a decoration.

It is a fundamental engineering requirement. 🔐

---

## Chapter 01 — Understanding Database Security

Database security protects:

- Data confidentiality.
- Data integrity.
- Data availability.
- Identity.
- Access.
- Communication.
- Infrastructure.

### Three Security Objectives

```text
             CIA TRIAD
                |
      ┌─────────┼─────────┐
      |         |         |
      ▼         ▼         ▼
 CONFIDENTIALITY INTEGRITY AVAILABILITY
      |         |         |
  Prevent     Prevent    Maintain
  exposure    improper   authorised
              changes    access
```

### Confidentiality

Only authorised entities should access protected information.

### Integrity

Data should not be changed by unauthorised entities.

### Availability

Authorised users should be able to access services when required.

---

## Chapter 02 — Authentication

Authentication answers:

> Who are you?

Examples:

- Username and password.
- Service identity.
- Certificate-based identity.
- Other supported authentication mechanisms.

Cassandra supports authentication configuration through its security settings.

Example configuration concepts include:

```yaml
authenticator: PasswordAuthenticator
```

The exact configuration and supported options depend on Cassandra version.

### Why Authentication Matters

Without authentication, access controls cannot reliably distinguish users and services.

Never leave production authentication disabled without an explicitly justified and protected architecture.

---

## Chapter 03 — Authorisation and Roles

Authentication identifies an identity.

Authorisation decides what that identity is allowed to do.

Example:

```text
User A:
Can read student records.

User B:
Can insert student records.

User C:
Can manage schema.
```

### Role-Based Access Control

RBAC means Role-Based Access Control.

Instead of granting every user arbitrary permissions, assign permissions to roles.

```text
              DATABASE
                  |
                  ▼
                ROLES
                  |
          ┌───────┼────────┐
          |       |        |
          ▼       ▼        ▼
         READ   WRITER   ADMIN
          |       |        |
        SELECT  MODIFY   MANAGE
```

### Example CQL

Create a role:

```sql
CREATE ROLE application_reader
WITH LOGIN = true
AND PASSWORD = 'replace-with-secure-secret';
```

Grant permissions according to the actual schema and required access.

For example:

```sql
GRANT SELECT ON KEYSPACE production_app
TO application_reader;
```

Do not use sample passwords in production.

### Learn

- Roles.
- Permissions.
- Superuser privileges.
- Role inheritance where supported.
- Login controls.
- Least privilege.
- Permission auditing.

---

## Chapter 04 — Least Privilege Principle

The least privilege principle means:

Give an identity only the permissions required for its responsibilities.

Imagine an employee who only needs to view reports.

Should they receive permission to delete the entire database?

Obviously not. 😭

### Bad Design

```text
Every Application User
        |
        ▼
   Full Database Access
```

### Better Design

```text
Application Reader
        |
        ▼
    SELECT Only

Application Writer
        |
        ▼
    Required Writes

Database Administrator
        |
        ▼
    Controlled Admin Access
```

This reduces the potential damage caused by compromised credentials or application bugs.

---

## Chapter 05 — TLS and Encryption in Transit

TLS stands for Transport Layer Security.

It protects communication between systems.

### Without Encryption

```text
Client ───────── Database
       Unprotected
       Communication
```

### With TLS

```text
Client ═════════ Database
       Encrypted
       Communication
```

Study:

- TLS basics.
- Certificates.
- Certificate authorities.
- Certificate validation.
- Client-to-node encryption.
- Internode encryption.
- Certificate renewal.
- Truststores.
- Keystores.

Cassandra supports encryption configuration for client and internode communication.

The exact configuration must be validated for your Cassandra version.

---

## Chapter 06 — Encryption at Rest

Encryption at rest protects stored data.

It can be implemented using:

- Storage-layer encryption.
- Filesystem encryption.
- Cloud disk encryption.
- Backup encryption.
- Supported application or database-level mechanisms.

### Important Distinction

Encryption in transit protects communication.

Encryption at rest protects stored data.

Both are important.

### Security Design

```text
Client
  |
  ▼
TLS Encryption
  |
  ▼
Cassandra
  |
  ▼
Encrypted Storage
```

Key management is as important as encryption itself.

If encryption keys are lost, recovery may become impossible.

---

## Chapter 07 — Secret Management

Secrets include:

- Passwords.
- API keys.
- Certificates.
- Private keys.
- Database credentials.
- Encryption keys.

Never place real secrets in:

- Public GitHub repositories.
- Source code.
- Logs.
- Documentation.
- Screenshots.
- Unprotected configuration files.

### Better Approach

Use an appropriate secrets management system.

Examples to study:

- HashiCorp Vault.
- Cloud provider secret managers.
- Kubernetes Secrets with suitable encryption and access controls.
- Protected CI/CD secret stores.

### Secret Lifecycle

```text
CREATE
  |
  ▼
STORE SECURELY
  |
  ▼
ACCESS WITH PERMISSION
  |
  ▼
ROTATE
  |
  ▼
REVOKE WHEN REQUIRED
```

---

## Chapter 08 — Network Security

Cassandra nodes communicate using network interfaces and ports.

Security requires:

- Firewall rules.
- Private networking.
- Restricted management access.
- Secure client connectivity.
- Controlled administrative access.
- Network segmentation.

### Network Security Model

```text
              INTERNET
                  |
                  ▼
             APPLICATION
                  |
                  ▼
          PRIVATE NETWORK
                  |
                  ▼
           CASSANDRA NODES
                  |
                  ▼
           RESTRICTED ACCESS
```

Avoid exposing database ports directly to the public internet.

Exact port requirements depend on the deployment and configuration.

---

## Chapter 09 — Production Hardening

Hardening means reducing unnecessary risk and attack surface.

### Operating System Hardening

Study:

- Secure SSH.
- User permissions.
- Patch management.
- Firewall configuration.
- File permissions.
- Process isolation.
- Audit logging.
- Resource limits.

### Cassandra Hardening

Study:

- Authentication.
- Authorisation.
- TLS.
- Secure JMX.
- Protected configuration files.
- Restricted administrative access.
- Safe logging.
- Version updates.
- Backup protection.

### Application Hardening

Study:

- Secure driver configuration.
- Credential management.
- Connection restrictions.
- Input validation.
- Error handling.
- Access auditing.

---

## Chapter 10 — Security Auditing and Incident Preparation

A security audit asks:

- Who can access the cluster?
- Which permissions exist?
- Are unnecessary roles present?
- Are credentials protected?
- Is TLS configured?
- Are backups encrypted?
- Are administrative interfaces restricted?
- Are security events recorded?

### Security Audit Report

```text
System:
Apache Cassandra

Authentication:
Configured / Not Configured

Authorisation:
Configured / Not Configured

Client TLS:
Enabled / Disabled

Internode TLS:
Enabled / Disabled

JMX Security:
Reviewed / Not Reviewed

Backup Encryption:
Reviewed / Not Reviewed

Access Review:
Completed / Pending
```

This is an audit template, not a statement about any actual deployment.

### Module 04 Practical Labs

| Lab | Task | Deliverable |
|---|---|---|
| 01 | Configure authentication | `authentication-lab/` |
| 02 | Create database roles | `roles-and-permissions.md` |
| 03 | Apply least privilege | `least-privilege-audit.md` |
| 04 | Study TLS configuration | `tls-lab/` |
| 05 | Review encryption at rest | `encryption-study.md` |
| 06 | Design secret management | `secret-management-plan.md` |
| 07 | Configure network restrictions | `network-security-lab/` |
| 08 | Harden a test environment | `hardening-checklist.md` |
| 09 | Conduct an access audit | `security-audit-report.md` |
| 10 | Prepare a security incident runbook | `security-incident-runbook.md` |

### Module 04 Completion Outcome

You should understand how to secure Cassandra identities, permissions, communications, infrastructure and backups.

---

# 🧩 MODULE 05 — PRODUCTION RELIABILITY AND INCIDENT ENGINEERING

> 🎯 Mission: Learn how to keep production systems reliable and respond effectively when incidents occur.

This module combines everything.

Deployment.

Monitoring.

Backup.

Security.

Distributed systems.

Performance.

Now imagine all of them working together during a real production incident.

---

## Chapter 01 — What Is Reliability Engineering?

Reliability engineering focuses on ensuring that systems continue to perform their required functions under defined conditions.

A reliable system should:

- Work correctly.
- Remain available.
- Handle failures.
- Recover predictably.
- Protect data.
- Meet performance objectives.

### Reliability Is Not the Same as Availability

Availability measures whether a service is usable.

Reliability is broader and includes the ability to perform correctly over time and under expected conditions.

---

## Chapter 02 — Site Reliability Engineering

SRE stands for Site Reliability Engineering.

It applies engineering principles to operations and reliability.

SRE focuses on:

- Service objectives.
- Automation.
- Monitoring.
- Incident response.
- Capacity.
- Error budgets.
- Reliability improvements.

### Traditional Operations vs SRE

| Traditional Operations | SRE Approach |
|---|---|
| Manual repetitive work | Automation |
| Reactive troubleshooting | Proactive reliability |
| Informal targets | Defined SLOs |
| Isolated operations | Engineering-driven operations |
| Fix symptoms | Investigate systemic causes |

---

## Chapter 03 — SLI, SLO and SLA

These concepts connect application requirements with operational engineering.

### SLI

Service Level Indicator.

A measurement of service behaviour.

Examples:

- Availability.
- Latency.
- Error rate.
- Successful request ratio.

### SLO

Service Level Objective.

A target for an SLI.

Example:

```text
99.9% of eligible requests
should succeed within the
defined measurement window.
```

This is an illustrative objective.

### SLA

Service Level Agreement.

A formal service commitment.

### Visual Relationship

```text
         MEASUREMENT
              |
              ▼
             SLI
              |
              ▼
          TARGET
              |
              ▼
             SLO
              |
              ▼
       FORMAL AGREEMENT
              |
              ▼
             SLA
```

---

## Chapter 04 — Availability Mathematics

Availability can be expressed as:

```text
Availability =
Uptime / Total Observed Time
```

Or:

```text
Availability =
(Uptime / (Uptime + Downtime)) × 100
```

### Example

Suppose a service operates for 999 hours and is unavailable for 1 hour.

```text
Availability = 999 / 1000 × 100

             = 99.9%
```

### Downtime Budget

For a 30-day period:

```text
Total time = 30 × 24 × 60

           = 43,200 minutes
```

At 99.9% availability:

```text
Downtime allowance =
43,200 × 0.001

= 43.2 minutes
```

This is the approximate downtime budget for that period under the stated availability definition.

### Important

Availability targets must define:

- Measurement window.
- Eligible requests.
- Excluded conditions.
- Service boundary.
- Measurement methodology.

---

## Chapter 05 — Error Budgets

An error budget represents the amount of unreliability allowed by an SLO.

Example:

```text
SLO = 99.9%

Error Budget = 0.1%
```

If the service consumes its error budget too quickly, engineering teams may need to prioritise reliability improvements over risky changes.

### Why Error Budgets Matter

They help balance:

- Product delivery.
- Deployment speed.
- Stability.
- Reliability.
- Risk.

---

## Chapter 06 — Failure Domains and Resilience

A failure domain is a group of resources that may fail together due to a shared dependency.

Examples:

- One server.
- One rack.
- One availability zone.
- One datacenter.
- One network segment.

### Visualise Failure Domains

```text
                CLUSTER
                   |
       ┌───────────┼───────────┐
       |           |           |
       ▼           ▼           ▼
     RACK A      RACK B      RACK C
       |           |           |
      N1,N2       N3,N4       N5,N6
```

If all replicas are concentrated in one failure domain, a single failure may affect all of them.

Topology-aware replica placement helps reduce correlated failure risk.

### Learn

- Failure domains.
- Replica placement.
- Network partitions.
- Node outages.
- Datacenter outages.
- Recovery.
- Degraded operation.

---

## Chapter 07 — Failure Detection and Recovery Operations

A node may become unavailable due to:

- Hardware failure.
- Process crash.
- Network interruption.
- Resource exhaustion.
- Operating system problems.

Cassandra uses distributed failure detection and gossip-based membership information.

### Operational Investigation

```text
Node Appears Unavailable
          |
          ▼
Check Network
          |
          ▼
Check Process
          |
          ▼
Check System Resources
          |
          ▼
Inspect Logs
          |
          ▼
Determine Failure Cause
          |
          ▼
Execute Recovery Runbook
```

Useful commands include:

```bash
nodetool status
```

```bash
nodetool netstats
```

```bash
nodetool tpstats
```

```bash
nodetool info
```

Command output should be interpreted in the context of the Cassandra version and cluster topology.

---

## Chapter 08 — Incident Management

An incident is an event that disrupts or threatens a service's normal operation.

Examples:

- Database unavailable.
- Severe latency increase.
- Data corruption.
- Security breach.
- Storage exhaustion.
- Replication problems.

### Incident Lifecycle

```text
              INCIDENT
                  |
                  ▼
              DETECTION
                  |
                  ▼
             DECLARATION
                  |
                  ▼
             INVESTIGATION
                  |
                  ▼
             MITIGATION
                  |
                  ▼
              RECOVERY
                  |
                  ▼
              VALIDATION
                  |
                  ▼
              POSTMORTEM
```

### Incident Severity

Severity classifications should be defined by the organisation.

Example:

| Severity | Example |
|---|---|
| SEV-1 | Critical service outage |
| SEV-2 | Major service degradation |
| SEV-3 | Limited impact |
| SEV-4 | Minor issue |

These are illustrative classifications.

### Incident Roles

For larger incidents, teams may assign:

- Incident Commander.
- Technical Lead.
- Communications Lead.
- Operations Engineers.
- Subject Matter Experts.

Clear responsibility reduces confusion.

---

## Chapter 09 — Root Cause Analysis

Root Cause Analysis, or RCA, investigates why an incident happened.

The goal is not simply to identify the last visible error.

The goal is to understand the conditions that allowed the failure to occur.

### Example

Incident:

```text
Cassandra request latency increased.
```

Possible investigation:

```text
Latency Increase
       |
       ▼
Disk I/O Increased
       |
       ▼
Compaction Activity Increased
       |
       ▼
Background Workload Competing
       |
       ▼
Insufficient Capacity Headroom
```

This is a hypothetical causal chain.

A real RCA must verify each relationship with evidence.

### Five Whys

Example:

**Why did latency increase?**

Because disk I/O became saturated.

**Why did disk I/O become saturated?**

Because background compaction competed with foreground requests.

**Why did competition become severe?**

Because workload growth increased compaction demand.

**Why was capacity insufficient?**

Because growth assumptions were outdated.

**Why were assumptions outdated?**

Because capacity reviews were not performed regularly.

This suggests both technical and process improvements.

### Blameless Postmortem

A good postmortem focuses on system conditions and improvements rather than personal blame.

---

## Chapter 10 — Runbooks and Operational Documentation

A runbook is a documented procedure for handling a specific operational task or incident.

Examples:

- Node unavailable.
- Disk space low.
- High read latency.
- High write latency.
- Compaction backlog.
- Backup failure.
- Restore procedure.
- Certificate expiry.
- Cluster upgrade.

### Example Runbook Structure

```text
Incident:
Cassandra Node Unavailable

1. Symptoms
2. Severity
3. Initial Checks
4. Diagnostic Commands
5. Safety Warnings
6. Recovery Procedure
7. Validation
8. Escalation
9. Rollback
10. Post-Incident Actions
```

A good runbook should be:

- Clear.
- Version-aware.
- Tested.
- Safe.
- Reproducible.
- Updated after incidents.

---

## Chapter 11 — Change Management

Production changes can introduce risk.

Examples:

- Configuration changes.
- Cassandra upgrades.
- Node additions.
- Schema changes.
- Security changes.
- Infrastructure changes.

### Change Lifecycle

```text
PROPOSE
   |
   ▼
REVIEW
   |
   ▼
TEST
   |
   ▼
APPROVE
   |
   ▼
DEPLOY
   |
   ▼
MONITOR
   |
   ▼
VALIDATE
   |
   ▼
CLOSE
```

### Change Documentation

Record:

- Reason.
- Scope.
- Risk.
- Dependencies.
- Validation.
- Rollback.
- Approval.
- Deployment time.
- Final outcome.

---

## Chapter 12 — Capacity and Reliability Planning

Production capacity is not static.

It changes with:

- Data growth.
- Traffic growth.
- User behaviour.
- Query patterns.
- Replication.
- Retention.
- Infrastructure changes.

### Capacity Monitoring

Track:

- Storage growth.
- CPU trends.
- Memory trends.
- Network trends.
- Throughput.
- Latency.
- Compaction.
- Node utilisation.

### Capacity Review Cycle

```text
COLLECT METRICS
       |
       ▼
ANALYSE GROWTH
       |
       ▼
FORECAST DEMAND
       |
       ▼
IDENTIFY LIMITS
       |
       ▼
PLAN CAPACITY
       |
       ▼
VALIDATE
       |
       ▼
REVIEW AGAIN
```

---

## Chapter 13 — Chaos Engineering

Chaos Engineering is the disciplined practice of experimenting with failures to understand system resilience.

It does not mean randomly destroying production systems.

It requires:

- Defined hypothesis.
- Controlled experiment.
- Safety limits.
- Observability.
- Rollback plan.
- Clear success criteria.

### Example Hypothesis

> If one Cassandra node becomes unavailable, the application should continue serving the defined workload within its availability and latency objectives.

### Experiment

```text
Define Hypothesis
       |
       ▼
Prepare Test Environment
       |
       ▼
Measure Baseline
       |
       ▼
Introduce Controlled Failure
       |
       ▼
Observe Behaviour
       |
       ▼
Validate Hypothesis
       |
       ▼
Document Findings
```

### Possible Experiments

- Node outage.
- Network interruption.
- High disk latency.
- Restart during workload.
- Temporary replica unavailability.
- Datacenter connectivity disruption.

Only conduct experiments within an explicitly approved and controlled environment.

---

## Chapter 14 — Production Readiness Review

Before releasing a Cassandra deployment, conduct a production readiness review.

### Infrastructure

- [ ] Deployment is documented.
- [ ] Hardware is appropriate.
- [ ] Topology is validated.
- [ ] Capacity has headroom.
- [ ] Configuration is version-controlled.

### Monitoring

- [ ] Metrics are collected.
- [ ] Dashboards exist.
- [ ] Alerts are actionable.
- [ ] Logs are accessible.
- [ ] Monitoring failures are considered.

### Data Protection

- [ ] Backup strategy exists.
- [ ] Backups are protected.
- [ ] Restore has been tested.
- [ ] RPO is documented.
- [ ] RTO is documented.

### Security

- [ ] Authentication enabled.
- [ ] Authorisation reviewed.
- [ ] Least privilege applied.
- [ ] TLS configured appropriately.
- [ ] Secrets protected.
- [ ] Administrative access restricted.

### Reliability

- [ ] SLOs defined.
- [ ] Failure scenarios reviewed.
- [ ] Runbooks available.
- [ ] Incident roles defined.
- [ ] Recovery tested.
- [ ] Capacity plan reviewed.

---

## Chapter 15 — Operational Excellence

Production engineering is not a one-time activity.

It is a continuous process.

```text
        OPERATE
           |
           ▼
        OBSERVE
           |
           ▼
        LEARN
           |
           ▼
        IMPROVE
           |
           ▼
        AUTOMATE
           |
           ▼
        VALIDATE
           |
           └──────────────► OPERATE AGAIN
```

The objective is to make the system more predictable, secure, efficient and reliable over time.

### Module 05 Practical Labs

| Lab | Task | Deliverable |
|---|---|---|
| 01 | Define availability objectives | `availability-objectives.md` |
| 02 | Design Cassandra SLOs | `slo-design.md` |
| 03 | Calculate error budgets | `error-budget-analysis.md` |
| 04 | Create failure-domain model | `failure-domain-design.md` |
| 05 | Simulate a controlled node failure | `node-failure-report.md` |
| 06 | Write an incident runbook | `incident-runbook.md` |
| 07 | Perform root cause analysis | `rca-report.md` |
| 08 | Conduct a postmortem exercise | `postmortem.md` |
| 09 | Design a chaos experiment | `chaos-experiment.md` |
| 10 | Conduct production readiness review | `production-readiness-review.md` |

### Module 05 Completion Outcome

You should be able to operate Cassandra with a reliability mindset, handle incidents systematically and continuously improve production operations.

---

# 🏆 LEVEL 05 CAPSTONE PROJECT

# Production Cassandra Operations and Reliability Platform

## 1. Project Vision

Build a complete production-like Cassandra operations environment.

The project should demonstrate that you can:

- Deploy infrastructure.
- Manage Cassandra clusters.
- Monitor health.
- Detect problems.
- Secure the environment.
- Protect data.
- Restore from failures.
- Handle incidents.
- Document operational decisions.

This is not just a dashboard project.

It is an integrated operations engineering platform.

---

## 2. High-Level Architecture

```text
                    APPLICATION
                         |
                         ▼
                 CASSANDRA CLUSTER
                         |
          ┌──────────────┼──────────────┐
          |              |              |
          ▼              ▼              ▼
        NODE 1         NODE 2         NODE 3
          |              |              |
          └──────────────┼──────────────┘
                         |
          ┌──────────────┼──────────────┐
          |              |              |
          ▼              ▼              ▼
      METRICS          LOGS          BACKUPS
          |              |              |
          ▼              ▼              ▼
      PROMETHEUS    LOG PLATFORM    BACKUP STORAGE
          |              |              |
          ▼              ▼              |
       GRAFANA          ANALYSIS       |
          |              |              |
          └──────────────┼──────────────┘
                         |
                         ▼
                OPERATIONS PLATFORM
                         |
          ┌──────────────┼──────────────┐
          |              |              |
          ▼              ▼              ▼
       ALERTS         INCIDENTS       REPORTS
```

---

## 3. Suggested Technology Stack

| Component | Technology |
|---|---|
| Database | Apache Cassandra |
| Backend | Python + FastAPI |
| Frontend | React + TypeScript |
| Metrics | Prometheus |
| Dashboards | Grafana |
| Logs | Loki or another suitable log platform |
| Infrastructure | Docker / Linux VMs |
| Automation | Ansible |
| Provisioning | Terraform |
| CI/CD | GitHub Actions |
| Testing | Pytest |
| Documentation | Markdown |

Technology selection should consider compatibility and the project's operational scope.

---

## 4. Project Repository Structure

```text
production-cassandra-operations/
│
├── infrastructure/
│   ├── terraform/
│   ├── ansible/
│   ├── docker/
│   └── kubernetes/
│
├── cassandra/
│   ├── config/
│   ├── schemas/
│   ├── scripts/
│   └── operations/
│
├── monitoring/
│   ├── prometheus/
│   ├── grafana/
│   └── alerts/
│
├── logging/
│
├── backup/
│   ├── scripts/
│   ├── policies/
│   └── recovery/
│
├── security/
│   ├── roles/
│   ├── tls/
│   ├── audits/
│   └── policies/
│
├── incident-management/
│   ├── runbooks/
│   ├── postmortems/
│   └── templates/
│
├── backend/
│   ├── app/
│   └── tests/
│
├── frontend/
│   └── src/
│
├── docs/
│
└── README.md
```

---

## 5. Core Capstone Features

### Feature 01 — Cluster Health Monitoring

Display:

- Node status.
- Datacenter topology.
- Rack information.
- Cluster health.
- Resource metrics.

### Feature 02 — Performance Monitoring

Display:

- Read throughput.
- Write throughput.
- Latency percentiles.
- CPU.
- Memory.
- Disk.
- Network.

### Feature 03 — Alert Management

Detect:

- Node unavailable.
- High latency.
- Disk capacity risk.
- Error increase.
- Resource saturation.

### Feature 04 — Backup Management

Support:

- Backup schedules.
- Backup metadata.
- Retention policies.
- Verification records.
- Recovery records.

Do not claim a backup succeeded merely because a script started. Verify the backup artefacts.

### Feature 05 — Recovery Management

Record:

- Recovery point.
- Recovery duration.
- Restore status.
- Data validation.
- RPO achievement.
- RTO achievement.

### Feature 06 — Security Audit

Track:

- Roles.
- Permissions.
- Authentication settings.
- TLS status.
- Credential rotation records.
- Access review.

Do not store plaintext secrets in the platform.

### Feature 07 — Incident Management

Support:

- Incident creation.
- Severity.
- Timeline.
- Assigned roles.
- Investigation notes.
- Resolution.
- Postmortem.

### Feature 08 — Production Readiness

Provide an assessment based on documented checks.

---

## 6. Capstone Engineering Challenges

### Challenge A — Node Failure

Simulate a node outage in a disposable cluster.

Observe application behaviour and cluster state.

### Challenge B — Disk Pressure

Create a controlled storage-capacity test.

Observe alerting and operational response.

### Challenge C — Latency Degradation

Generate a workload that increases latency.

Investigate using metrics and logs.

### Challenge D — Backup Recovery

Restore from a verified backup in an isolated environment.

### Challenge E — Security Review

Audit roles, permissions, TLS and administrative access.

### Challenge F — Incident Simulation

Run a complete incident response exercise.

### Challenge G — Disaster Recovery

Validate recovery objectives through a documented drill.

---

## 7. Capstone Completion Criteria

The capstone is complete when:

- [ ] Cassandra deployment is reproducible.
- [ ] Cluster topology is documented.
- [ ] Monitoring is operational.
- [ ] Dashboards display useful metrics.
- [ ] Alerts are tested.
- [ ] Logs are accessible.
- [ ] Backups are created and verified.
- [ ] Restoration is demonstrated.
- [ ] RPO and RTO are measured.
- [ ] Authentication is configured.
- [ ] Authorisation is reviewed.
- [ ] TLS is appropriately configured.
- [ ] Operational runbooks exist.
- [ ] Incident exercises are completed.
- [ ] RCA reports are documented.
- [ ] Production readiness is assessed.

---

# 🧠 LEVEL 05 — ADVANCED ENGINEERING CHALLENGES

These challenges test whether you can apply knowledge rather than simply repeat definitions.

## Challenge 01 — Infrastructure Design

Design a three-node Cassandra cluster with an explicit topology.

Explain:

- Why you selected the hardware.
- How replicas are distributed.
- What happens when one node fails.
- How the cluster will grow.

## Challenge 02 — Monitoring Architecture

Design a complete observability system.

Explain:

- Metrics collection.
- Logging.
- Dashboards.
- Alerts.
- Retention.
- Access control.

## Challenge 03 — Backup Strategy

Design a backup strategy for an application with strict recovery requirements.

Explain:

- Backup frequency.
- Retention.
- Storage location.
- Encryption.
- Recovery process.
- Validation.

## Challenge 04 — Security Architecture

Design a secure Cassandra environment.

Explain:

- Authentication.
- Authorisation.
- Least privilege.
- TLS.
- Network restrictions.
- Secret management.

## Challenge 05 — Incident Response

Scenario:

A production application is experiencing severe Cassandra latency.

Develop:

- Detection strategy.
- Initial investigation.
- Diagnostic commands.
- Mitigation.
- Recovery.
- RCA.
- Long-term improvements.

## Challenge 06 — Disaster Recovery

Scenario:

The primary datacenter is unavailable.

Design the recovery process and explain its limitations.

## Challenge 07 — Production Readiness

Create a formal checklist for a new Cassandra deployment.

## Challenge 08 — Reliability Improvement

Use incident history and metrics to propose improvements to system reliability.

---

# 🎤 LEVEL 05 — INTERVIEW PREPARATION

## Infrastructure Questions

1. What is a Cassandra cluster?
2. What is the role of a seed node?
3. What is the difference between a node, rack and datacenter?
4. Why is topology awareness important?
5. What is NetworkTopologyStrategy?
6. What is a rolling restart?
7. What happens when a Cassandra node joins a cluster?
8. What is streaming?
9. What is the purpose of decommissioning?
10. Why is configuration management important?

## Observability Questions

11. What is the difference between monitoring and observability?
12. What are metrics, logs and traces?
13. What is JMX?
14. What is Prometheus?
15. What is Grafana?
16. What is a time-series metric?
17. What is an alert?
18. What is alert fatigue?
19. Why should node-level metrics be monitored?
20. How would you investigate increasing P99 latency?

## Backup and Recovery Questions

21. What is a Cassandra snapshot?
22. What is incremental backup?
23. Why is replication not a backup?
24. What is point-in-time recovery?
25. What is RPO?
26. What is RTO?
27. Why should backups be stored separately?
28. Why must restoration be tested?
29. What is disaster recovery?
30. How would you validate restored data?

## Security Questions

31. What is authentication?
32. What is authorisation?
33. What is RBAC?
34. What is least privilege?
35. What is TLS?
36. What is encryption at rest?
37. What is encryption in transit?
38. Why is secret management important?
39. Why should JMX access be restricted?
40. What is production hardening?

## Reliability Questions

41. What is reliability engineering?
42. What is SRE?
43. What is an SLI?
44. What is an SLO?
45. What is an SLA?
46. What is an error budget?
47. What is a failure domain?
48. What is incident management?
49. What is root cause analysis?
50. What is a blameless postmortem?

## Advanced Scenario Questions

51. How would you respond to a node outage?
52. How would you investigate disk exhaustion?
53. How would you plan a Cassandra upgrade?
54. How would you recover after accidental deletion?
55. How would you handle a suspected credential compromise?
56. How would you validate disaster recovery?
57. How would you design a monitoring strategy?
58. How would you investigate a compaction backlog?
59. How would you prepare a production readiness review?
60. How would you improve reliability after repeated incidents?

---

# 📝 LEVEL 05 — KNOWLEDGE ASSESSMENT

## MCQ 01

What is the purpose of a Cassandra seed node?

A. It acts as a permanent master.  
B. It helps nodes discover the cluster.  
C. It stores all cluster data.  
D. It replaces replication.

**Answer: B**

## MCQ 02

Which tool is commonly used for time-series metrics collection?

A. Prometheus  
B. Photoshop  
C. Git  
D. Word

**Answer: A**

## MCQ 03

What does RPO represent?

A. Maximum CPU usage.  
B. Acceptable recovery data-loss window.  
C. Database throughput.  
D. Number of replicas.

**Answer: B**

## MCQ 04

Which principle means granting only necessary permissions?

A. Replication  
B. Least privilege  
C. Compaction  
D. Partitioning

**Answer: B**

## MCQ 05

What is a runbook?

A. A database index.  
B. A documented operational procedure.  
C. A backup file.  
D. A network protocol.

**Answer: B**

## MCQ 06

Why should backup restoration be tested?

A. To increase CPU usage.  
B. To verify that recovery actually works.  
C. To delete old data.  
D. To disable replication.

**Answer: B**

## MCQ 07

What does an SLO define?

A. A service performance or reliability target.  
B. A database password.  
C. A hardware serial number.  
D. A query language.

**Answer: A**

## MCQ 08

Which is an example of an observability signal?

A. Logs  
B. Keyboard colour  
C. File extension  
D. Screen brightness

**Answer: A**

## MCQ 09

What is a blameless postmortem intended to do?

A. Find someone to punish.  
B. Understand system failures and improve processes.  
C. Hide incidents.  
D. Remove monitoring.

**Answer: B**

## MCQ 10

What is chaos engineering?

A. Randomly destroying production.  
B. Controlled experiments to understand system resilience.  
C. Disabling all backups.  
D. Ignoring incidents.

**Answer: B**

---

# 📚 LEVEL 05 — GLOSSARY

| Term | Meaning |
|---|---|
| Infrastructure | Resources required to operate a system |
| Cluster | Group of distributed Cassandra nodes |
| Node | Individual Cassandra instance |
| Datacenter | Logical topology grouping |
| Rack | Topology and failure-domain grouping |
| Seed node | Node used for cluster discovery |
| Streaming | Transfer of data between nodes |
| Bootstrap | Process of joining a new node |
| Decommission | Controlled removal of a node |
| Monitoring | Tracking system health |
| Observability | Understanding system behaviour |
| Metrics | Numerical measurements |
| Logs | Records of system events |
| Traces | Request execution paths |
| JMX | Java management interface |
| Prometheus | Metrics collection and storage system |
| Grafana | Metrics visualisation platform |
| Alert | Notification about a condition |
| Snapshot | Point-in-time SSTable backup artefacts |
| Incremental backup | Backup of subsequent SSTable changes |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| Disaster Recovery | Recovery after major disruption |
| Authentication | Identity verification |
| Authorisation | Permission enforcement |
| RBAC | Role-Based Access Control |
| TLS | Transport Layer Security |
| Encryption at rest | Protection of stored data |
| Least privilege | Minimum required permissions |
| Hardening | Reducing security weaknesses |
| Reliability | Ability to perform required functions consistently |
| SRE | Site Reliability Engineering |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| Error budget | Permitted unreliability under an SLO |
| Runbook | Operational procedure |
| Incident | Service disruption or threat |
| RCA | Root Cause Analysis |
| Postmortem | Structured incident review |
| Chaos engineering | Controlled resilience experimentation |

---

# 📖 OFFICIAL LEARNING RESOURCES

Use official documentation as the primary reference.

### Apache Cassandra

- Documentation: https://cassandra.apache.org/doc/latest/
- Source repository: https://github.com/apache/cassandra
- Cassandra configuration: https://cassandra.apache.org/doc/latest/cassandra/managing/configuration/index.html

### Monitoring

- Prometheus: https://prometheus.io/docs/
- Grafana: https://grafana.com/docs/
- OpenTelemetry: https://opentelemetry.io/docs/

### Infrastructure Automation

- Terraform: https://developer.hashicorp.com/terraform/docs
- Ansible: https://docs.ansible.com/
- Docker: https://docs.docker.com/
- Kubernetes: https://kubernetes.io/docs/

### Security

- OWASP: https://owasp.org/
- TLS standards: https://www.rfc-editor.org/
- HashiCorp Vault: https://developer.hashicorp.com/vault/docs

### Reliability Engineering

- Google SRE Book: https://sre.google/sre-book/table-of-contents/
- Google SRE Workbook: https://sre.google/workbook/table-of-contents/

Always validate procedures against the exact Cassandra version and infrastructure environment you operate.

---

# 🏁 LEVEL 05 — FINAL COMPLETION CHECKLIST

## Module 01 — Deployment and Infrastructure

- [ ] Understand production infrastructure.
- [ ] Understand Cassandra cluster topology.
- [ ] Understand node, rack and datacenter.
- [ ] Plan hardware capacity.
- [ ] Understand production configuration.
- [ ] Deploy a multi-node cluster.
- [ ] Understand infrastructure automation.
- [ ] Understand node lifecycle.
- [ ] Plan rolling restarts.
- [ ] Understand upgrade procedures.

## Module 02 — Monitoring and Observability

- [ ] Understand monitoring and observability.
- [ ] Understand Cassandra metrics.
- [ ] Understand JMX.
- [ ] Configure Prometheus.
- [ ] Create Grafana dashboards.
- [ ] Understand logging.
- [ ] Understand tracing.
- [ ] Configure meaningful alerts.
- [ ] Investigate performance problems.
- [ ] Produce operational reports.

## Module 03 — Backup and Disaster Recovery

- [ ] Understand snapshots.
- [ ] Understand incremental backups.
- [ ] Understand commit-log archival.
- [ ] Design backup retention.
- [ ] Restore Cassandra data.
- [ ] Understand RPO.
- [ ] Understand RTO.
- [ ] Design disaster recovery.
- [ ] Test restoration.
- [ ] Secure backup storage.

## Module 04 — Security and Hardening

- [ ] Understand the CIA triad.
- [ ] Configure authentication.
- [ ] Configure authorisation.
- [ ] Understand RBAC.
- [ ] Apply least privilege.
- [ ] Understand TLS.
- [ ] Understand encryption at rest.
- [ ] Protect secrets.
- [ ] Secure network access.
- [ ] Conduct a security audit.

## Module 05 — Reliability and Incidents

- [ ] Understand reliability engineering.
- [ ] Understand SRE.
- [ ] Define SLIs and SLOs.
- [ ] Understand error budgets.
- [ ] Understand failure domains.
- [ ] Investigate node failures.
- [ ] Understand incident management.
- [ ] Perform root cause analysis.
- [ ] Create runbooks.
- [ ] Perform recovery exercises.
- [ ] Understand chaos engineering.
- [ ] Conduct production readiness review.

## Capstone

- [ ] Deploy a Cassandra cluster.
- [ ] Automate infrastructure.
- [ ] Configure monitoring.
- [ ] Create dashboards.
- [ ] Configure alerts.
- [ ] Create and verify backups.
- [ ] Demonstrate restoration.
- [ ] Implement security controls.
- [ ] Create operational runbooks.
- [ ] Simulate an incident.
- [ ] Perform RCA.
- [ ] Validate production readiness.

---

# 🎓 WHAT HAVE WE ACHIEVED?

Let's connect the entire Cassandra learning journey.

```text
LEVEL 01 — UNDERSTAND
       |
       ▼
Learn database foundations,
Cassandra architecture and CQL.
       |
       ▼
LEVEL 02 — IMPLEMENT
       |
       ▼
Build applications and integrate
Cassandra into real systems.
       |
       ▼
LEVEL 03 — ENGINEER
       |
       ▼
Understand partitioning, replication,
storage and distributed reliability.
       |
       ▼
LEVEL 04 — EVALUATE
       |
       ▼
Evaluate architectures, workloads,
performance and engineering trade-offs.
       |
       ▼
LEVEL 05 — OPERATE
       |
       ▼
Deploy, monitor, secure, recover
and maintain production systems.
       |
       ▼
LEVEL 06 — INNOVATE
       |
       ▼
Research internals, debug deeply,
contribute to open source and innovate.
```

# 🚀 NEXT DESTINATION

## LEVEL 06 — INNOVATE

### Advanced Research, Source Architecture and Independent Engineering

The final level will take us beyond ordinary database usage.

We will explore:

1. Cassandra source architecture and internal research.
2. Advanced debugging, performance research and open source.
3. Independent research and innovation capstone.
4. Advanced distributed systems research.
5. Final independent engineering and innovation thesis.

The objective is to move from operating an existing database to understanding, investigating and contributing to the technology itself.

---

# 🏆 LEVEL 05 FINAL MISSION

Imagine a company gives you this responsibility:

> "We need a reliable Cassandra deployment that can serve our application, protect our data, survive expected failures and provide enough operational visibility for engineers to manage it."

Your job is to produce:

1. Infrastructure architecture.
2. Deployment configuration.
3. Monitoring architecture.
4. Backup and recovery plan.
5. Security design.
6. Reliability objectives.
7. Incident runbooks.
8. Production readiness report.

If you can explain and demonstrate all eight, you are no longer merely someone who knows Cassandra commands.

You are developing the skills of a **Production Database Engineer**. 🧑‍💻🔥

---

## 💬 ONE LAST THING

Production engineering ka golden rule:

> A database is not production-ready just because it starts successfully. It becomes production-ready when its behaviour, security, recovery and operational responsibilities are understood, tested and documented.

**Deploy carefully. Monitor continuously. Protect data. Prepare for failure. Learn from incidents. Improve relentlessly.** 🚀
