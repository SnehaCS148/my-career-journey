# 🪳 CockroachDB — Module 03
## Production & Industry Engineering 🚀
### From Building Database Applications to Operating Systems That Businesses Can Trust

> 🧑‍🏫 **A little conversation before we begin**
>
> Imagine you have built an online shopping application. Everything works beautifully on your laptop. Customers can register, browse products, place orders, and make payments.
>
> Then one day:
>
> - One database machine suddenly crashes. 💥
> - Thousands of customers place orders simultaneously. 🛒
> - A developer accidentally deletes important records. 😭
> - A network connection between two regions becomes unavailable. 🌍
> - A database upgrade starts while customers are shopping. 🔧
> - Your application starts responding slowly during a festival sale. 🐢
>
> Now the question is not whether you know SQL.
>
> The question is:
>
> **Can your database system survive real-world chaos without losing correctness or becoming unavailable?**
>
> That is what production engineering is about.
>
> Remember: a database that works only when everything is perfect is a classroom demonstration. A production database must be prepared for imperfect conditions. ❤️

---

# 📚 Table of Contents

1. [Module Mission and Learning Outcomes](#-1-module-mission)
2. [What Production Engineering Actually Means](#-2-what-production-engineering-actually-means)
3. [Production Architecture and Deployment Topologies](#-3-production-architecture-and-deployment-topologies)
4. [Infrastructure Engineering](#-4-infrastructure-engineering)
5. [Cluster Lifecycle Management](#-5-cluster-lifecycle-management)
6. [High Availability and Fault Tolerance](#-6-high-availability-and-fault-tolerance)
7. [Disaster Recovery Engineering](#-7-disaster-recovery-engineering)
8. [Backup, Restore, and Point-in-Time Recovery](#-8-backup-restore-and-point-in-time-recovery)
9. [Production Security Engineering](#-9-production-security-engineering)
10. [Monitoring, Metrics, and Alerting](#-10-monitoring-metrics-and-alerting)
11. [Production Performance Engineering](#-11-production-performance-engineering)
12. [Incident Response and Troubleshooting](#-12-incident-response-and-troubleshooting)
13. [Production Upgrades and Maintenance](#-13-production-upgrades-and-maintenance)
14. [Capacity Planning and Scaling](#-14-capacity-planning-and-scaling)
15. [CDC and Enterprise Data Integration](#-15-cdc-and-enterprise-data-integration)
16. [Kubernetes and Cloud-Native Operations](#-16-kubernetes-and-cloud-native-operations)
17. [Cost Engineering](#-17-cost-engineering)
18. [Production Testing and Reliability Validation](#-18-production-testing-and-reliability-validation)
19. [Industry Case Study: An E-Commerce Platform](#-19-industry-case-study-an-e-commerce-platform)
20. [Capstone Project](#-20-capstone-project)
21. [Interview Preparation](#-21-interview-preparation)
22. [Final Engineering Checklist](#-22-final-engineering-checklist)
23. [Glossary](#-23-production-engineering-glossary)

---

# 🎯 1. Module Mission

## 1.1 What are we learning?

In Module 01, the focus was understanding CockroachDB's foundations and architecture.

In Module 02, the focus was applying database concepts to application development and advanced engineering.

Now, in Module 03, we move into the responsibilities of a production database engineer.

A production database engineer must understand:

| Area | What you should be able to do |
|---|---|
| Deployment | Design and deploy a reliable cluster |
| Infrastructure | Choose appropriate machines, disks, and networks |
| Availability | Handle node and infrastructure failures |
| Recovery | Recover data and services after disasters |
| Security | Protect database access and sensitive information |
| Monitoring | Detect problems before customers complain |
| Performance | Investigate and resolve production slowdowns |
| Maintenance | Upgrade and maintain clusters safely |
| Scaling | Estimate and manage infrastructure capacity |
| Integration | Connect databases to enterprise data systems |
| Reliability | Test whether the system behaves correctly under failure |

## 1.2 The final learning outcome

By the end, you should be able to explain and design a production-oriented CockroachDB deployment.

You should be comfortable discussing questions such as:

- How many nodes should a cluster have?
- What happens when a node fails?
- What is the difference between replication and backup?
- How do we recover from accidental data deletion?
- How should database credentials be protected?
- Which metrics indicate a database performance problem?
- How do we safely upgrade a running cluster?
- How can we identify a storage or network bottleneck?
- How do we plan capacity for future traffic?
- How do we test database reliability?

Let's begin. 🧑‍💻

---

# 🏭 2. What Production Engineering Actually Means

## 2.1 Development environment vs production environment

First, understand two important environments.

### Development environment

A development environment is where developers build and experiment with software.

For example:

```text
Your Laptop
    |
    v
React Application
    |
    v
Backend API
    |
    v
CockroachDB (single local node)
```

If your database crashes, you can restart it.

If you accidentally delete a table, you can recreate it.

If your application becomes slow, you can investigate without thousands of customers waiting.

### Production environment

Production is the actual environment serving real users and business operations.

```text
                 INTERNET
                    |
                    v
              Load Balancer
                    |
          ---------------------
          |         |         |
          v         v         v
       API 1      API 2      API 3
          |         |         |
          ---------------------
                    |
                    v
          CockroachDB Cluster
           /       |       \
          /        |        \
         v         v         v
      Node 1     Node 2     Node 3
          \        |        /
           \       |       /
             Replication
```

If a production database becomes unavailable:

- Customers may not be able to place orders.
- Payment processing may fail.
- Businesses may lose revenue.
- Other connected services may stop working.
- Engineers may need to respond immediately.

Production engineering is the discipline of preparing for these situations.

## 2.2 Important production characteristics

### A. Availability

Availability describes whether a system is accessible when users need it.

Suppose a shopping application is available for 23 hours and unavailable for 1 hour in a day.

Its availability is:

```text
Availability =
    Uptime / Total Time × 100
```

For one day:

```text
Uptime = 23 hours
Total Time = 24 hours

Availability = 23 / 24 × 100
             = 95.83%
```

A more reliable system aims for higher availability.

### B. Reliability

Reliability means the system continues behaving correctly over time.

A database might respond to every request but still return incorrect information.

That system is available, but it is not reliable.

Example:

```text
Customer Account Balance = ₹5,000

Customer transfers ₹1,000.

Expected balance = ₹4,000

Database accidentally records ₹3,000.
```

The database was available, but the operation was incorrect.

### C. Durability

Durability means committed data should survive failures according to the database's durability guarantees.

Imagine a user successfully places an order.

The application confirms:

```text
Order placed successfully!
```

But after a machine failure, the order disappears.

That is a serious durability problem.

CockroachDB uses replicated storage and consensus mechanisms to protect committed data against supported failures.

### D. Scalability

Scalability means the system can handle increasing workloads by adding or improving resources.

For example:

```text
Day 1:  1,000 customers
Day 30: 10,000 customers
Day 90: 100,000 customers
```

Your infrastructure must be able to grow with demand.

### E. Maintainability

Maintainability means engineers can update, repair, inspect, and improve the system without unnecessarily disrupting users.

A system that requires a complete shutdown for every minor maintenance operation is difficult to operate.

## 2.3 SLA, SLO, and SLI

These three terms appear frequently in professional engineering.

### SLI — Service Level Indicator

An SLI is a measurement of service quality.

Examples:

- Percentage of successful database requests.
- Average query latency.
- Percentage of transactions completed successfully.
- Database availability.

### SLO — Service Level Objective

An SLO is the target value for an SLI.

Example:

```text
SLI: Successful database requests

SLO: 99.95% of requests should succeed
     during the monthly measurement period.
```

The SLO tells the engineering team what level of reliability it is trying to achieve.

### SLA — Service Level Agreement

An SLA is a formal agreement with customers about service quality.

It may define:

- Availability commitments.
- Support response times.
- Compensation for failing to meet commitments.
- Measurement periods and exclusions.

### Relationship

```text
SLI = What we measure

SLO = What we aim to achieve

SLA = What we formally promise
```

🧠 **Remember:** A dashboard showing 99.9% availability does not automatically mean your service has a 99.9% SLA. These are different concepts.

## 2.4 Error budgets

An error budget is the amount of unreliability allowed by an SLO.

Suppose your SLO is 99.9% availability.

```text
Allowed unavailability = 0.1%
```

For a 30-day month:

```text
30 × 24 × 60 = 43,200 minutes

Error budget = 43,200 × 0.001
             = 43.2 minutes
```

You have approximately 43.2 minutes of allowable unavailability during that period.

Why does this matter?

If the service has already consumed most of its error budget, the team may postpone risky changes and focus on reliability.

---

# 🏗️ 3. Production Architecture and Deployment Topologies

## 3.1 What is a deployment topology?

A deployment topology describes how database nodes are arranged across machines, availability zones, data centers, or geographical regions.

Let's understand the progression.

## 3.2 Single-node deployment

```text
       Application
            |
            v
      CockroachDB
         Node 1
            |
            v
       Local Disk
```

Everything runs on one machine.

Advantages:

- Simple to configure.
- Easy to understand.
- Useful for development.
- Requires fewer resources.

Disadvantages:

- The machine becomes a single point of failure.
- No independent node replica exists.
- Machine failure can make the database unavailable.

A single-node deployment is useful for learning, but it is not the standard topology for a resilient production cluster.

## 3.3 Multi-node deployment

```text
            Application
                 |
                 v
          CockroachDB Cluster
           /       |       \
          v        v        v
        Node 1   Node 2   Node 3
          |        |        |
        Disk     Disk     Disk
```

A multi-node cluster distributes data and work across several CockroachDB nodes.

A node is an individual running CockroachDB instance.

Nodes communicate and coordinate to maintain the distributed database.

For a basic production deployment in one region, CockroachDB documentation recommends at least three nodes.

But simply creating three nodes is not enough.

Where those nodes are located matters.

## 3.4 Availability Zones

An Availability Zone (AZ) is an isolated infrastructure location within a cloud region.

A cloud region may contain several availability zones.

Example:

```text
                REGION: INDIA
                     |
          -----------------------
          |          |          |
          v          v          v
        AZ-A       AZ-B       AZ-C
          |          |          |
        Node 1     Node 2     Node 3
```

If all three nodes are located in the same availability zone, a major failure affecting that zone may impact the entire cluster.

Distributing nodes across separate zones can protect against zone-level failures, subject to correct replication and placement configuration.

### Why separate zones?

Imagine three office buildings:

- Building A loses electricity.
- Building B remains operational.
- Building C remains operational.

If your database replicas are distributed appropriately, the cluster may continue operating.

This is the basic idea behind zone-level fault tolerance.

## 3.5 Regions

A region is a larger geographical cloud location.

For example:

```text
                 GLOBAL SYSTEM
                       |
          ---------------------------
          |                         |
          v                         v
      India Region             Europe Region
          |                         |
       DB Nodes                  DB Nodes
          |                         |
          ---------------------------
                       |
                 Application Users
```

A multi-region deployment distributes infrastructure across geographical regions.

This can improve:

- Geographic resilience.
- User proximity.
- Data placement control.
- Regional availability.

However, multi-region systems introduce additional network latency and operational complexity.

### Important distinction

```text
Node = Database instance

Availability Zone = Isolated infrastructure location

Region = Geographical cloud location

Cluster = Connected CockroachDB nodes
```

Do not treat these terms as interchangeable.

## 3.6 Gateway nodes and application traffic

A gateway node is the CockroachDB node that receives a SQL request from a client.

It parses and coordinates the request.

Other nodes may participate in executing the operation.

```text
Application
    |
    v
Gateway Node
    |
    |----> Node 2
    |
    |----> Node 3
    |
    v
Query Result
```

The application does not need to manually choose the node containing every piece of data.

CockroachDB handles distributed execution.

However, applications still need sensible connection routing and load distribution.

## 3.7 Load balancers

A load balancer distributes incoming connections across multiple available servers.

For example:

```text
             Application Servers
                     |
                     v
                Load Balancer
                /     |     \
               v      v      v
             Node 1 Node 2 Node 3
```

Benefits:

- Distributes incoming connections.
- Reduces dependence on one gateway node.
- Helps manage node maintenance.
- Provides a stable endpoint for clients.

A load balancer does not automatically solve every database performance problem.

For example, distributing SQL connections evenly does not guarantee that all ranges or transactions have evenly distributed workloads.

## 3.8 Choosing a topology

| Requirement | Possible topology |
|---|---|
| Local development | Single node |
| Basic resilient deployment | Three or more nodes |
| Availability-zone resilience | Nodes distributed across zones |
| Geographic resilience | Multi-region deployment |
| Strict regional data placement | Multi-region with appropriate table locality |
| Disaster recovery | Backup/restore or supported replication strategy |

### Engineering exercise

Design a database topology for:

1. A college project.
2. A small SaaS application.
3. A payment processing application.
4. A globally used e-commerce platform.

For each, explain:

- Number of nodes.
- Number of zones.
- Number of regions.
- Failure scenarios.
- Expected latency.
- Recovery strategy.

There is no universal best topology. The correct design depends on the workload and failure requirements.

---

# 🖥️ 4. Infrastructure Engineering

A distributed database is software, but it cannot escape the laws of hardware. 😄

Slow disks, insufficient memory, poor networking, and incorrectly configured machines can make a perfectly designed database perform badly.

## 4.1 CPU

CPU stands for Central Processing Unit.

It executes instructions and performs calculations.

CockroachDB uses CPU resources for:

- SQL parsing and execution.
- Query planning.
- Transaction processing.
- Raft and replication work.
- Background storage operations.
- Data compression and other internal work.

### What happens when CPU becomes saturated?

CPU saturation means the available processing capacity is heavily consumed.

Symptoms may include:

- Increasing query latency.
- Lower throughput.
- Longer transaction execution.
- Delayed background operations.

Example:

```text
CPU Usage

Node 1: 45%
Node 2: 52%
Node 3: 98%  <- Investigate
```

A single overloaded node can become a bottleneck even when other nodes have spare CPU.

Do not immediately add machines without investigating why the node is overloaded.

Possible causes include:

- Hot ranges.
- Uneven workload.
- Expensive SQL queries.
- Too many concurrent operations.
- Background jobs.
- Poorly distributed application traffic.

## 4.2 RAM

RAM stands for Random Access Memory.

It is fast temporary memory used by running applications.

CockroachDB uses memory for several purposes, including:

- SQL execution.
- Query operators.
- Caches.
- Transaction processing.
- Internal data structures.

### Memory pressure

Memory pressure occurs when a process is approaching or exceeding its available memory capacity.

Possible consequences:

- Increased garbage collection activity.
- Query memory limits being reached.
- Reduced performance.
- Process instability or out-of-memory termination.

### What is OOM?

OOM means Out Of Memory.

It happens when a process or operating system cannot provide the memory required by a workload.

Example:

```text
Application submits large query
             |
             v
Query requires substantial memory
             |
             v
Available memory is insufficient
             |
             v
Query may fail or system may experience OOM
```

Avoid assuming every memory issue is fixed by increasing RAM.

Investigate the query, concurrency, memory configuration, and workload first.

## 4.3 Storage

Storage is where persistent database data is kept.

CockroachDB stores its data on local persistent storage.

Important storage characteristics include:

### Capacity

How much data can the disk hold?

Example:

```text
Disk capacity = 1 TB

Used = 850 GB

Free = 150 GB
```

A nearly full disk is dangerous because the database still needs space for:

- New writes.
- Compaction.
- Replication.
- Temporary files.
- Background maintenance.

### IOPS

IOPS means Input/Output Operations Per Second.

It measures how many storage operations a device can perform per second.

A disk with high capacity is not necessarily a fast disk.

### Throughput

Throughput measures how much data can be read or written in a given time.

For example:

```text
Disk throughput = 500 MB/s
```

### Latency

Storage latency measures how long an individual storage operation takes.

High storage latency can increase database response times.

### SSD vs HDD

| Property | SSD | HDD |
|---|---|---|
| Access speed | Generally faster | Generally slower |
| Random reads/writes | Better | Weaker |
| Moving parts | No | Yes |
| Database suitability | Usually preferred | Workload-dependent |

For production database workloads, use storage that meets CockroachDB's documented performance requirements.

Do not select disks based only on their advertised capacity.

## 4.4 Network engineering

A distributed database constantly communicates between nodes.

Network quality directly affects distributed operations.

Important concepts:

**Bandwidth:** How much data can travel through a network per second.

**Latency:** How long it takes data to travel between endpoints.

**Packet loss:** When network packets fail to reach their destination.

**Jitter:** Variation in network delay.

**Network partition:** A situation where groups of nodes cannot communicate with each other.

Example:

```text
Node 1 <------> Node 2
   |
   X
   |
Node 3

Node 1 and Node 2 cannot communicate with Node 3.
```

A network partition is not the same as a node crashing.

The node may still be running, but communication is broken.

This distinction is important when diagnosing distributed-system failures.

## 4.5 Time synchronization

Distributed systems need reliable timekeeping.

CockroachDB uses hybrid logical clocks to reason about transaction ordering and timestamps.

A hybrid logical clock combines physical time information with logical ordering information.

It helps distributed nodes reason about events without assuming that every machine has a perfectly identical clock.

However, physical clock synchronization remains important.

Production machines should use reliable time synchronization, commonly through NTP or an appropriate cloud time service.

Why?

Incorrectly configured clocks can cause operational problems and may violate CockroachDB's clock-related requirements.

**Important:** Do not confuse clock synchronization with transaction consensus. They solve different problems.

## 4.6 Infrastructure checklist

Before deployment, validate:

- CPU capacity.
- Memory capacity.
- Persistent storage.
- Disk performance.
- Network latency.
- Network connectivity.
- Time synchronization.
- Operating-system compatibility.
- File descriptor limits.
- Firewall rules.
- Storage durability.
- Monitoring access.

---

# 🔄 5. Cluster Lifecycle Management

A database cluster is not something you install once and forget.

It has a lifecycle.

```text
Planning
   |
   v
Deployment
   |
   v
Configuration
   |
   v
Monitoring
   |
   v
Maintenance
   |
   v
Scaling
   |
   v
Upgrade / Migration
   |
   v
Decommissioning
```

Let's understand the operations.

## 5.1 Adding a node

Adding a node means introducing another CockroachDB instance into an existing cluster.

Why add nodes?

- Increase available CPU and memory.
- Increase storage capacity.
- Distribute workload.
- Improve resilience when the topology and replication configuration support it.

Conceptually:

```text
Before:

Node 1
Node 2
Node 3

After:

Node 1
Node 2
Node 3
Node 4
```

But there is an important detail.

**Adding a node does not mean all existing data instantly moves to it.**

CockroachDB manages data distribution and rebalancing.

Rebalancing is the process of moving replicas or workload to improve distribution.

The process may take time and consume resources.

## 5.2 Removing a node

Removing a node means taking it out of the cluster.

This must be handled carefully.

A node may contain replicas needed for availability.

Simply shutting it down permanently without a proper removal procedure can leave replicas under-replicated.

A safe operational approach includes:

1. Identify the node.
2. Check its workload and replicas.
3. Follow the supported decommission procedure.
4. Allow the cluster to move necessary replicas.
5. Confirm the node is decommissioned.
6. Remove its infrastructure only when safe.

### What does decommission mean?

Decommissioning is the controlled process of removing a node from the cluster.

It allows CockroachDB to prepare for the node's departure rather than treating it like an unexpected failure.

## 5.3 Node draining

Draining means preparing a node to stop serving certain work before shutdown.

It is useful during:

- Planned maintenance.
- Node replacement.
- Infrastructure changes.
- Upgrades.

A drained node should not be treated as an ordinary healthy traffic target.

## 5.4 Node failure vs planned removal

These are different situations.

| Planned removal | Unexpected failure |
|---|---|
| Engineers control the process | Failure happens without warning |
| Node can be prepared | Node may disappear immediately |
| Replicas can be moved in advance | Cluster must respond to missing replicas |
| Usually easier to coordinate | Requires failure investigation |

## 5.5 Cluster inspection

Useful SQL commands include:

```sql
-- Inspect cluster nodes.
SHOW NODES;

-- Inspect cluster ranges.
SHOW RANGES;

-- Inspect active jobs.
SHOW JOBS;
```

The exact information available depends on the command, CockroachDB version, and user privileges.

These commands help investigate cluster state.

Do not execute operational changes merely because a command appears in a tutorial. First understand its effect on the live cluster.

---

# 🛡️ 6. High Availability and Fault Tolerance

This is one of the most important production topics.

## 6.1 What is a failure?

A failure occurs when a component stops behaving as expected.

Examples:

- A database process crashes.
- A virtual machine becomes unavailable.
- A disk fails.
- A network connection breaks.
- An availability zone becomes unavailable.
- A region becomes unreachable.

A distributed database must be designed around the possibility of these failures.

## 6.2 Fault tolerance

Fault tolerance is the ability of a system to continue operating correctly despite certain component failures.

Imagine three replicas of a range:

```text
             Data Range
                 |
          ----------------
          |      |       |
          v      v       v
       Replica Replica Replica
          A      B       C
```

A replica is a copy of the relevant data maintained on a node.

CockroachDB uses the Raft consensus protocol to coordinate replicated data.

## 6.3 What is Raft?

Raft is a consensus algorithm.

Consensus means multiple distributed machines agree on an ordered sequence of changes.

Imagine three friends maintaining the same notebook.

One friend proposes:

```text
Add ₹500 to account A.
```

The group must agree on the operation before treating it as committed.

Raft provides a structured way for replicas to agree on changes.

### Leader and followers

In a Raft group:

- The leader coordinates log replication.
- Followers receive and replicate entries.
- A quorum must acknowledge an entry before it is committed.

The exact internal responsibilities are more detailed, but this is the core idea.

### What is a quorum?

A quorum is a majority of replicas.

For a group of three replicas:

```text
Total replicas = 3

Quorum = 2
```

For five replicas:

```text
Total replicas = 5

Quorum = 3
```

The formula for a majority is:

```text
Quorum = floor(N / 2) + 1
```

Where `N` is the number of replicas.

### Why majority?

A majority ensures that two conflicting majorities cannot independently commit different histories for the same Raft group.

For example:

```text
3 replicas

Replica A: Available
Replica B: Available
Replica C: Failed

Available replicas = 2

Quorum = 2

The group can continue committing operations.
```

If only one replica remains available:

```text
Available replicas = 1
Quorum = 2

The group cannot commit new writes.
```

This is a safety mechanism.

It is better to temporarily stop accepting certain writes than to allow conflicting histories.

## 6.4 Replication factor

Replication factor means how many replicas are maintained for a particular range.

For example:

```text
Replication factor = 3

Replica 1 -> Node A
Replica 2 -> Node B
Replica 3 -> Node C
```

Three replicas do not automatically guarantee survival of every possible disaster.

Their physical placement matters.

If all replicas are located in one failed zone, the system may lose access to the quorum.

## 6.5 High availability vs disaster recovery

These concepts are related but different.

**High availability (HA)** aims to keep a service operating during expected component failures.

**Disaster recovery (DR)** aims to restore service and data after a major incident.

Example:

| Situation | Primary concern |
|---|---|
| One node crashes | High availability |
| One disk fails | High availability and infrastructure repair |
| Entire zone fails | High availability, if designed for it |
| Entire region is destroyed | Disaster recovery |
| Developer deletes important data | Data recovery |
| Attacker corrupts records | Incident response and disaster recovery |

## 6.6 Failover

Failover is the process of moving service responsibilities from a failed component to a functioning one.

In a distributed database, replica and leaseholder responsibilities may change as the cluster responds to failures.

The application should not assume that a particular node will permanently own a piece of data.

## 6.7 Under-replicated ranges

A range is under-replicated when it has fewer replicas than its configured replication target.

Example:

```text
Target replicas = 3

Currently available replicas = 2
```

The cluster may still serve operations if the remaining replicas form a quorum, but resilience is reduced.

If another failure occurs, the range may become unavailable.

Under-replication is therefore an operational warning.

## 6.8 Hot ranges

A hot range is a range receiving disproportionately high traffic.

Example:

```text
Range A:  100 requests/sec
Range B:  120 requests/sec
Range C:  9000 requests/sec
```

Range C may become a bottleneck.

Symptoms can include:

- High CPU on the relevant nodes.
- Increased contention.
- Uneven load.
- Higher latency.

Possible causes:

- Highly concentrated keys.
- Sequential write patterns.
- A popular record.
- An application repeatedly accessing one logical entity.

Solutions depend on the workload.

Possible techniques include:

- Better key distribution.
- Avoiding unnecessary sequential-key hotspots.
- Redesigning write patterns.
- Using appropriate hash-sharded indexes where suitable.
- Reducing contention on popular rows.

Do not add nodes blindly. More nodes do not automatically remove a hotspot caused by one heavily contested key.

---

# 🌪️ 7. Disaster Recovery Engineering

Now imagine something much worse.

Your database region is destroyed.

Or a developer runs a destructive operation.

Or an attacker corrupts important business data.

What now?

This is where disaster recovery becomes essential.

## 7.1 What is disaster recovery?

Disaster recovery is the set of plans, technologies, and procedures used to restore data and services after a serious incident.

A DR plan answers:

1. What can fail?
2. How much data can we afford to lose?
3. How quickly must the service return?
4. Where are backups stored?
5. Who is responsible for recovery?
6. How will recovery be tested?

## 7.2 RPO — Recovery Point Objective

RPO describes the maximum acceptable amount of data loss, measured in time.

Example:

```text
Last recoverable backup: 10:00 AM

Disaster: 10:15 AM

Potential data loss: 15 minutes
```

If your RPO is 5 minutes, losing 15 minutes of data is unacceptable.

A smaller RPO means the recovery strategy must preserve more recent data.

## 7.3 RTO — Recovery Time Objective

RTO describes the maximum acceptable time required to restore normal service.

Example:

```text
Disaster occurs: 10:00 AM

Service restored: 11:00 AM

Recovery time: 1 hour
```

If the RTO is 30 minutes, this recovery was too slow.

### RPO vs RTO

```text
RPO = How much data can we lose?

RTO = How long can recovery take?
```

Do not mix them up.

## 7.4 Example DR requirements

Imagine a banking application.

```text
RPO = 1 minute
RTO = 10 minutes
```

This means:

- The business can tolerate at most one minute of data loss.
- The service should recover within ten minutes.

These are demanding requirements.

The architecture, replication strategy, backup frequency, operational procedures, and recovery infrastructure must all support them.

## 7.5 DR strategies

### Strategy A: Backup and restore

```text
Production Cluster
       |
       v
Regular Backups
       |
       v
External Storage
       |
       v
Disaster
       |
       v
Restore into Recovery Cluster
```

Advantages:

- Provides a recovery path after data corruption or major loss.
- Can restore historical data.
- Works as an important protection layer.

Disadvantages:

- Restore time depends on data size and infrastructure.
- Recent changes may be lost depending on backup strategy.
- Recovery requires tested procedures.

### Strategy B: Physical cluster replication

Physical Cluster Replication (PCR) is a supported CockroachDB capability for asynchronously replicating a primary cluster to a standby cluster.

Conceptually:

```text
Primary Cluster
      |
      | Asynchronous replication
      v
Standby Cluster
```

The standby cluster can be used as a recovery target in supported disaster scenarios.

PCR and backup/restore solve related but different problems.

PCR is designed for a faster recovery path in supported configurations.

Backups preserve recoverable historical data.

### Strategy C: Multi-region resilience

A multi-region cluster can be designed to tolerate certain regional failures.

But this depends on:

- Region count.
- Replica placement.
- Table locality.
- Survival goals.
- Network connectivity.
- Quorum requirements.

Do not assume that merely creating nodes in two regions guarantees survival of any region failure.

## 7.6 Disaster recovery runbook

A runbook is a written set of instructions for responding to an operational situation.

A basic DR runbook should include:

```text
1. Declare the incident.
2. Identify affected infrastructure.
3. Determine whether the primary cluster is recoverable.
4. Protect remaining data.
5. Identify the latest valid recovery point.
6. Choose the approved recovery strategy.
7. Restore or activate the recovery environment.
8. Validate database integrity.
9. Validate application behavior.
10. Redirect traffic.
11. Monitor service health.
12. Record the incident and lessons learned.
```

### Why document every step?

During a disaster, engineers are under pressure.

A documented runbook reduces guesswork and mistakes.

---

# 💾 8. Backup, Restore, and Point-in-Time Recovery

Now let's discuss one of the most misunderstood database topics.

## 8.1 What is a backup?

A backup is a recoverable copy of database data and schema stored separately from the primary database infrastructure.

A backup protects against situations such as:

- Accidental deletion.
- Data corruption.
- Major infrastructure loss.
- Certain security incidents.
- Recovery to an earlier state.

## 8.2 Replication is not backup

This is extremely important.

Suppose you have three replicas.

```text
Replica A
Replica B
Replica C
```

A developer executes:

```sql
DELETE FROM customers;
```

If that operation commits successfully, the deletion is replicated.

All replicas can correctly contain the same unwanted result.

Replication protects against certain infrastructure failures.

Backup protects against the need to recover historical data.

```text
Replication = Copies current database state.

Backup = Recoverable historical data.
```

Both are necessary for a serious data protection strategy.

## 8.3 Full backup

A full backup captures the relevant database data and schema at a point in time.

Example:

```text
Monday  = Full Backup
```

It is a baseline for recovery.

## 8.4 Incremental backup

An incremental backup captures changes since an earlier backup in the backup chain.

Example:

```text
Monday     -> Full Backup
Tuesday    -> Incremental Backup
Wednesday  -> Incremental Backup
Thursday   -> Incremental Backup
```

Incremental backups can reduce the amount of data transferred compared with repeatedly taking full backups.

But the complete backup chain must remain available and valid.

## 8.5 Backup frequency

Backup frequency depends on the required RPO.

Example:

| Backup interval | Potential recovery-point gap |
|---|---|
| Every 24 hours | Up to roughly a day |
| Every 6 hours | Up to roughly six hours |
| Every 1 hour | Up to roughly one hour |
| Every 5 minutes | Up to roughly five minutes |

These are simplified planning examples. Actual recoverability depends on successful backup completion, revision history, incremental chains, and the chosen recovery mechanism.

## 8.6 Backup destinations

Backups should generally be stored outside the primary failure domain.

Possible destinations include supported:

- Amazon S3.
- Google Cloud Storage.
- Network File System storage.
- Other supported external storage providers.

Why external storage?

If the primary database machines are destroyed, a backup stored only on those machines may be lost too.

## 8.7 Backup security

Backups can contain the entire business database.

They must be protected.

Important controls:

- Restrict access to backup storage.
- Encrypt data where appropriate.
- Protect credentials.
- Use immutable or object-locked storage where supported.
- Separate backup permissions from ordinary application permissions.
- Monitor backup jobs.
- Test restore procedures.

### What is immutable storage?

Immutable storage prevents stored objects from being modified or deleted during a defined protection period, according to the storage provider's configuration.

It can help protect backups from accidental deletion and certain malicious actions.

## 8.8 Point-in-time recovery (PITR)

Point-in-time recovery means restoring data to a specific historical timestamp, subject to the available backup and revision-history configuration.

Example:

```text
10:00 AM -> Correct data
10:10 AM -> Accidental deletion
10:20 AM -> Problem discovered
```

If the required historical data is available, the recovery process can target a point before the accidental deletion.

PITR is not magic.

It requires the correct backup configuration, supported revision history, and a valid recovery procedure.

## 8.9 Backup and restore workflow

Conceptually:

```text
Production Database
        |
        v
   Full Backup
        |
        v
Incremental Backups
        |
        v
 External Storage
        |
        v
   Disaster
        |
        v
Select Recovery Point
        |
        v
Restore Data
        |
        v
Validate Results
```

## 8.10 Inspect backup jobs

Useful commands:

```sql
SHOW JOBS;

SHOW SCHEDULES;
```

These help inspect jobs and scheduled operations.

Backup and restore commands and storage URI syntax are version-dependent. Use the documentation for your deployed release rather than copying an old command from a tutorial.

**Important version note:** CockroachDB v24.3 and later removed the older `BACKUP ... TO` and `RESTORE ... FROM {storage_uri}` syntax. Always check current syntax before using examples from older material.

## 8.11 Restore testing

A backup is not proven useful merely because a backup job says it succeeded.

You must test restoration.

A restore test should verify:

- The backup can be read.
- The expected databases exist.
- Tables and indexes are present.
- Important records are correct.
- Constraints behave correctly.
- Application queries work.
- The recovery duration meets the RTO.

### Golden rule

**Untested backups are unproven recovery plans.** ❤️

---

# 🔐 9. Production Security Engineering

Security is not an optional feature.

A database may contain:

- Customer names.
- Email addresses.
- Account balances.
- Orders.
- Payment references.
- Business secrets.
- Personal information.

Protecting this data is a major engineering responsibility.

## 9.1 Authentication

Authentication answers:

**Who are you?**

Examples:

- Username and password.
- Client certificates.
- Supported identity-provider integrations.

When an application connects to CockroachDB, it must establish an authenticated identity.

## 9.2 Authorization

Authorization answers:

**What are you allowed to do?**

For example:

```text
Application User:
    SELECT customers
    INSERT orders

Reporting User:
    SELECT orders
    SELECT products

Administrator:
    Controlled administrative permissions
```

Authentication and authorization are different.

A user can successfully log in but still lack permission to access a table.

## 9.3 Role-Based Access Control (RBAC)

RBAC means permissions are assigned to roles, and users receive permissions through those roles.

Example:

```text
Role: order_reader
    |
    +---- SELECT on orders

Role: order_writer
    |
    +---- INSERT on orders
    +---- UPDATE on orders
```

A service account can receive only the role it needs.

This follows the principle of least privilege.

## 9.4 Principle of least privilege

Give every user or service only the permissions necessary for its job.

Bad design:

```text
Every application service -> Admin privileges
```

Better design:

```text
Order Service -> Order permissions

Reporting Service -> Read permissions

Migration Service -> Controlled schema-change permissions
```

Why?

If one service is compromised, the attacker should not automatically gain unrestricted database access.

## 9.5 TLS encryption

TLS stands for Transport Layer Security.

It protects communication between systems.

Without transport encryption, network traffic may be exposed to interception.

A secure deployment should use supported secure connections for:

- Application-to-database traffic.
- Node-to-node communication.
- Administrative connections.

CockroachDB uses TLS for secure cluster communication.

Certificate configuration and supported authentication methods differ between self-hosted and managed deployments.

## 9.6 Certificates

A digital certificate is an electronic document used to establish identity and support secure communication.

A certificate commonly contains:

- Subject identity.
- Public key.
- Issuer information.
- Validity period.
- Digital signature.

A Certificate Authority (CA) is an entity that signs certificates and helps establish trust.

### Certificate expiration

Certificates expire.

If a certificate expires unexpectedly, connections may fail.

Therefore, production teams need:

- Certificate expiry monitoring.
- Rotation procedures.
- Secure private-key storage.
- Renewal testing.
- A documented emergency replacement process.

## 9.7 Encryption at rest

Encryption at rest protects stored data.

It protects data on disks and storage media if the storage is accessed outside its intended environment.

Depending on deployment type, encryption may be provided by:

- Cloud infrastructure.
- Storage encryption.
- CockroachDB-supported encryption features.
- Customer-managed encryption keys.

Encryption at rest does not replace access control.

An authorized application can still read data if its permissions allow it.

## 9.8 Secrets management

A secret is sensitive information used to authenticate or authorize access.

Examples:

- Database passwords.
- API tokens.
- Private keys.
- Cloud storage credentials.

Never hardcode production secrets into source code.

Bad:

```python
DATABASE_URL = "postgresql://admin:mysecretpassword@db:26257/app"
```

Better:

```python
import os

DATABASE_URL = os.environ["DATABASE_URL"]
```

In real production environments, use an appropriate secrets manager or protected deployment secret mechanism.

Also:

- Never commit `.env` files containing real credentials.
- Never print passwords in logs.
- Rotate compromised credentials.
- Restrict access to deployment secrets.
- Avoid placing secrets in screenshots or issue reports.

## 9.9 SQL injection prevention

SQL injection occurs when untrusted input is incorrectly combined with SQL code.

Dangerous example:

```python
query = (
    "SELECT * FROM users "
    "WHERE email = '" + user_input + "'"
)
```

An attacker may supply input that changes the meaning of the SQL statement.

Use parameterized queries:

```python
cursor.execute(
    "SELECT * FROM users WHERE email = %s",
    (user_input,)
)
```

The driver sends the value separately from the SQL structure.

This is safer than manually constructing SQL strings.

## 9.10 Audit logging

Audit logging records important database activities.

Examples:

- Who accessed a table?
- Who changed a schema?
- Which administrative operation occurred?
- When did a sensitive action happen?

Audit capabilities and availability vary by CockroachDB version and product offering.

Do not assume every audit feature is available in every deployment tier.

## 9.11 Security incident response

If credentials are compromised:

1. Identify the affected credential.
2. Revoke or rotate it.
3. Review suspicious activity.
4. Restrict affected accounts.
5. Investigate potential data exposure.
6. Rotate related secrets if necessary.
7. Validate application connectivity.
8. Document the incident.

Do not simply change a password and declare the incident solved.

You must investigate whether the compromised credential was used.

---

# 📊 10. Monitoring, Metrics, and Alerting

A production database needs continuous observation.

Imagine driving a car with:

- No speedometer.
- No fuel gauge.
- No warning lights.
- No temperature indicator.

Would you feel comfortable?

Probably not. 😭

Monitoring provides similar visibility into your database.

## 10.1 What is monitoring?

Monitoring is the continuous collection and observation of system information.

It helps engineers understand:

- Whether the database is healthy.
- How much infrastructure is being used.
- Whether queries are slowing down.
- Whether nodes are failing.
- Whether backups are succeeding.

## 10.2 Metrics

A metric is a numerical measurement of a system.

Examples:

```text
CPU utilization: 65%

Memory usage: 72%

Disk utilization: 80%

Query latency: 25 ms

Successful requests: 99.95%
```

Metrics help identify changes over time.

## 10.3 Four important monitoring signals

A useful starting model is the four golden signals.

### A. Latency

Latency is the time required to complete an operation.

Example:

```text
Query A = 5 ms
Query B = 15 ms
Query C = 900 ms
```

Query C deserves investigation if it is unexpected.

### B. Traffic

Traffic describes how much work the system receives.

Examples:

- SQL requests per second.
- Transactions per second.
- Read operations.
- Write operations.

### C. Errors

Errors measure unsuccessful operations.

Examples:

- Failed transactions.
- Connection failures.
- SQL errors.
- Timeouts.
- Retryable transaction errors.

### D. Saturation

Saturation indicates how close a resource is to its practical capacity.

Examples:

- CPU saturation.
- Memory pressure.
- Disk capacity.
- Network congestion.
- Connection-pool exhaustion.

## 10.4 DB Console

CockroachDB provides a DB Console for observing cluster health and activity.

Depending on the deployment and version, it can help inspect:

- Cluster overview.
- Node health.
- SQL statements.
- Query performance.
- Transaction activity.
- Database activity.
- Jobs.
- Replication-related information.

The console is an investigation tool, not a replacement for an alerting system.

## 10.5 Query monitoring

Suppose an application suddenly becomes slow.

You should investigate:

- Which SQL statements are slow?
- Did query latency increase recently?
- Are queries performing full scans?
- Did the execution plan change?
- Is contention increasing?
- Are transactions waiting?
- Is one node overloaded?

A slow query may be caused by SQL design, data distribution, hardware, or application behavior.

## 10.6 Percentiles

Average latency can hide serious problems.

Suppose ten queries have these response times:

```text
5, 6, 7, 8, 9, 10, 11, 12, 13, 2000 ms
```

The average is affected heavily by the 2000 ms request.

Percentiles provide another view of latency distribution.

### P50

50th percentile.

Half of measured requests complete at or below this latency.

### P95

95th percentile.

95% of measured requests complete at or below this latency.

### P99

99th percentile.

99% of measured requests complete at or below this latency.

Example:

```text
P50 = 12 ms
P95 = 80 ms
P99 = 400 ms
```

This suggests most requests are fast, but a small fraction experience much higher latency.

For user-facing systems, tail latency matters enormously.

## 10.7 Alerting

Monitoring tells you what is happening.

Alerting notifies the responsible people when something needs attention.

Examples:

```text
Alert: Node unavailable

Alert: Disk capacity critically low

Alert: Backup job failed

Alert: Query latency increased

Alert: Under-replicated ranges detected
```

A good alert should contain:

- What happened.
- Where it happened.
- How severe it is.
- When it started.
- What to investigate.

## 10.8 Avoid alert fatigue

Alert fatigue occurs when engineers receive too many unhelpful notifications.

If every small fluctuation creates an alert, engineers may start ignoring them.

A good alert should indicate a meaningful condition that needs investigation or action.

Use:

- Appropriate thresholds.
- Time windows.
- Severity levels.
- Clear ownership.
- Actionable descriptions.

## 10.9 Build a monitoring dashboard

A useful CockroachDB production dashboard should include:

| Category | Example measurement |
|---|---|
| Availability | Healthy nodes |
| CPU | CPU utilization per node |
| Memory | Memory usage and pressure |
| Storage | Disk capacity and I/O |
| SQL | Query latency |
| Transactions | Transaction rate and retries |
| Replication | Replica health and under-replication |
| Network | Network throughput and errors |
| Jobs | Failed or delayed jobs |
| Backup | Backup success and duration |

Exact metric names should be taken from the metrics documentation for your deployed release.

---

# ⚡ 11. Production Performance Engineering

A database can be healthy and still be too slow for its application.

Production performance engineering is about identifying and removing bottlenecks.

## 11.1 Throughput

Throughput measures how much work a system completes in a period of time.

Example:

```text
Database processes 5,000 transactions/second.
```

A higher throughput is not automatically better if correctness or latency becomes unacceptable.

## 11.2 Latency

Latency measures the time taken by an operation.

For example:

```text
User clicks Place Order
          |
          v
Application sends request
          |
          v
Database processes transaction
          |
          v
Application receives response
```

The user experiences the complete request latency, not just the time spent executing SQL.

Network communication, application processing, and external services also contribute.

## 11.3 Transaction contention

Contention occurs when concurrent operations compete for the same data or resources.

Example:

```text
Customer wallet balance = ₹1,000

Transaction A wants to subtract ₹800.
Transaction B wants to subtract ₹700.
```

Both transactions interact with the same wallet row.

The database must preserve correctness.

Depending on timing and transaction logic, one transaction may need to wait or retry.

### Reducing contention

- Keep transactions short.
- Avoid unnecessary updates to popular rows.
- Reduce overlapping transaction scopes.
- Avoid holding database transactions open during external network calls.
- Design keys and access patterns carefully.
- Use application-level coordination where appropriate.

## 11.4 Hotspot vs contention

These concepts are related but different.

**Hotspot:** A particular range or part of the database receives disproportionate workload.

**Contention:** Concurrent operations interfere because they compete for shared data or resources.

Example:

A popular wallet row can cause contention.

A concentrated key pattern can create a hot range.

A system can experience both.

## 11.5 Connection pooling

A connection is a communication channel between an application and the database.

Creating a new connection for every request is expensive.

Connection pooling maintains a reusable collection of database connections.

```text
             Application
             /    |    \
            v     v     v
       Connection Pool
            |
       -------------
       |     |     |
       v     v     v
      DB    DB    DB
```

Benefits:

- Reduces connection creation overhead.
- Controls concurrent database connections.
- Reuses established connections.
- Helps manage application load.

But a pool that is too large can overload the database.

A pool that is too small can cause requests to wait unnecessarily.

Pool size must be designed based on application concurrency, database capacity, and the total number of application instances.

## 11.6 N+1 query problem

Suppose your application fetches 100 orders.

Then it separately queries customer details for every order.

```text
1 query -> Fetch 100 orders

100 queries -> Fetch each customer's details

Total = 101 queries
```

This is called the N+1 query problem.

It creates unnecessary database round trips.

Possible solutions:

- Use joins.
- Fetch related data in batches.
- Use suitable application-side caching.
- Redesign the API query pattern.

## 11.7 Pagination

Pagination divides large result sets into smaller pieces.

### OFFSET pagination

```sql
SELECT *
FROM orders
ORDER BY created_at DESC
LIMIT 20 OFFSET 1000;
```

This asks the database to skip a number of rows before returning results.

Large offsets can become expensive.

### Keyset pagination

Keyset pagination uses the last-seen ordering key to retrieve the next page.

Example:

```sql
SELECT order_id, created_at
FROM orders
WHERE created_at < $1
ORDER BY created_at DESC, order_id DESC
LIMIT 20;
```

The application supplies the last-seen values as parameters.

This is often more efficient for deep pagination when supported by an appropriate index and stable ordering.

## 11.8 Query plans

A query plan describes how the database intends to execute a query.

Useful commands:

```sql
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 100;
```

For execution details:

```sql
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 100;
```

`EXPLAIN ANALYZE` executes the query while collecting execution information.

Use care when analyzing expensive queries on production data.

## 11.9 Performance investigation workflow

```text
Observe slow behavior
        |
        v
Identify affected queries
        |
        v
Inspect execution plans
        |
        v
Check indexes
        |
        v
Check contention
        |
        v
Check CPU / memory / disk / network
        |
        v
Check data distribution
        |
        v
Change one thing
        |
        v
Measure again
```

Do not change ten things simultaneously.

If performance improves, you should know why.

## 11.10 Benchmarking

Benchmarking measures performance under a controlled workload.

A useful benchmark should define:

- Dataset size.
- Read/write ratio.
- Concurrent clients.
- Transaction complexity.
- Duration.
- Latency percentiles.
- Throughput.
- Error rate.
- Hardware configuration.

A benchmark with 100 rows does not tell you how a system will behave with 100 million rows.

Also, never compare databases without considering the hardware, workload, indexes, transaction semantics, and consistency guarantees.

---

# 🧯 12. Incident Response and Troubleshooting

Production problems do not arrive with a friendly message saying:

> Hello engineer! I am the database problem. Please fix me. 😇

You must identify what is wrong.

## 12.1 What is an incident?

An incident is an event that disrupts or threatens normal service operation.

Examples:

- Database unavailable.
- High query latency.
- Failed backup.
- Unexpected data corruption.
- Security compromise.
- Rapidly increasing storage consumption.

## 12.2 Severity levels

A simple incident severity model:

| Severity | Meaning | Example |
|---|---|---|
| SEV-1 | Critical | Entire service unavailable |
| SEV-2 | High | Major business operation failing |
| SEV-3 | Medium | Limited functionality degraded |
| SEV-4 | Low | Minor issue without major impact |

Organizations may define different severity classifications.

## 12.3 First-response principles

When an incident occurs:

1. Protect users and data.
2. Confirm the scope.
3. Identify what changed.
4. Stabilize the system.
5. Investigate the root cause.
6. Restore normal operation.
7. Verify correctness.
8. Document what happened.

Do not immediately restart every node.

A restart can destroy useful diagnostic evidence or make an existing problem worse.

## 12.4 Troubleshooting: Node unavailable

Possible causes:

- Machine failure.
- Process crash.
- Network failure.
- Disk failure.
- Configuration problem.

Investigation:

```text
1. Check node status.
2. Check infrastructure health.
3. Check network connectivity.
4. Inspect logs.
5. Check whether quorum is maintained.
6. Check replica health.
7. Follow the approved recovery procedure.
```

## 12.5 Troubleshooting: Slow queries

Possible causes:

- Missing or unsuitable indexes.
- Large scans.
- Expensive joins.
- Contention.
- Hot ranges.
- Insufficient resources.
- Network latency.

Investigation:

```text
1. Identify the slow statement.
2. Inspect query execution details.
3. Check recent query changes.
4. Examine index usage.
5. Check contention and resource metrics.
6. Test a controlled improvement.
7. Compare before and after.
```

## 12.6 Troubleshooting: Transaction retry errors

CockroachDB uses SERIALIZABLE isolation by default.

Under concurrent activity, a transaction may need to retry to preserve correctness.

A common retryable SQLSTATE is:

```text
40001
```

A retry is not necessarily evidence of database failure.

It may be part of normal transaction processing.

Applications must handle retryable errors correctly.

The retry should rerun the complete transaction, not merely the final SQL statement.

## 12.7 Troubleshooting: Disk capacity

Symptoms:

- Disk utilization increases.
- Background storage work becomes difficult.
- New writes may be affected.
- Node stability may be threatened.

Investigation:

- Check disk usage.
- Check data growth.
- Check log and temporary-file growth.
- Review backup storage separately.
- Check whether the workload changed.
- Plan capacity before the disk becomes full.

Do not delete database storage files manually.

## 12.8 Troubleshooting: Backup failure

Investigate:

- Storage connectivity.
- Credentials and permissions.
- Available external storage capacity.
- Backup job state.
- Network errors.
- Version compatibility.
- Scheduled job configuration.

Useful inspection:

```sql
SHOW JOBS;
SHOW SCHEDULES;
```

A failed backup should create an actionable alert.

## 12.9 Root Cause Analysis (RCA)

RCA means Root Cause Analysis.

It is a structured investigation to understand why an incident happened.

Example:

```text
Incident:
Database latency increased.

Immediate observation:
One node had very high CPU usage.

Investigation:
A newly deployed application query accessed a
popular range repeatedly.

Root cause:
The application introduced a concentrated
read/write workload.

Resolution:
Query pattern and data access design were improved.
```

## 12.10 Blameless postmortem

A postmortem is a document describing an incident, its impact, cause, and prevention steps.

A blameless postmortem focuses on improving the system rather than blaming an individual.

Suggested structure:

```text
1. Incident summary
2. Start and end time
3. User impact
4. Detection method
5. Timeline
6. Technical root cause
7. Contributing factors
8. Resolution
9. What went well
10. What went badly
11. Preventive actions
12. Action owners and deadlines
```

The goal is to make the same failure less likely in the future.

---

# 🔧 13. Production Upgrades and Maintenance

Software evolves.

CockroachDB releases improvements, fixes, and security updates.

Production clusters must be maintained carefully.

## 13.1 What is a database upgrade?

An upgrade changes the CockroachDB software version running in a cluster.

For example:

```text
Old Version -> New Version
```

Upgrades may introduce:

- Bug fixes.
- Performance improvements.
- New features.
- Security changes.
- Compatibility changes.

## 13.2 Why upgrades are risky

An upgrade can affect:

- SQL compatibility.
- Application behavior.
- Cluster configuration.
- Background jobs.
- Client drivers.
- Operational procedures.

A database upgrade is not simply replacing one executable file.

## 13.3 Rolling upgrades

A rolling upgrade updates cluster nodes in a controlled sequence rather than stopping every node simultaneously.

Conceptually:

```text
Node 1: Old -> New

Node 2: Old

Node 3: Old

        |

        v

Node 1: New
Node 2: Old -> New
Node 3: Old

        |

        v

Node 1: New
Node 2: New
Node 3: Old -> New

        |

        v

All Nodes: New
```

This can reduce downtime, subject to the supported upgrade procedure and cluster configuration.

Do not independently upgrade nodes in an arbitrary order.

Follow the documented upgrade process for the exact source and target versions.

## 13.4 Pre-upgrade checklist

Before upgrading:

- Read release notes.
- Check supported upgrade paths.
- Review breaking changes.
- Verify cluster health.
- Check backup status.
- Verify available disk capacity.
- Confirm application driver compatibility.
- Check long-running jobs.
- Prepare a rollback or recovery strategy.
- Test in a non-production environment.

## 13.5 Schema migrations during application deployments

Suppose you want to add a new customer field.

A risky deployment might:

1. Change application code.
2. Immediately require the new database column.
3. Deploy everything at once.

If the database schema is not ready, the application may fail.

A safer pattern is **expand, migrate, contract**.

### Step 1: Expand

Add the new schema in a backward-compatible way.

```sql
ALTER TABLE customers
ADD COLUMN display_name STRING;
```

### Step 2: Migrate

Deploy application code that can handle both old and new representations.

Backfill existing data where necessary.

A backfill is a controlled operation that populates or transforms existing records.

### Step 3: Contract

After all old application versions stop depending on the old structure, remove obsolete columns or constraints if required.

This pattern makes rolling deployments safer.

## 13.6 Online schema changes

CockroachDB supports online schema-change workflows for many schema operations.

Online schema changes allow supported operations to run through background jobs while ordinary queries continue.

But online does not mean zero cost.

A schema change can still consume:

- CPU.
- Disk I/O.
- Network bandwidth.
- Memory.
- Background processing capacity.

Inspect jobs when investigating migrations:

```sql
SHOW JOBS;
```

## 13.7 Maintenance windows

A maintenance window is a planned period for performing operational work.

Examples:

- Upgrades.
- Infrastructure replacement.
- Certificate rotation.
- Network changes.
- Configuration changes.

Even when an operation is designed to be online, teams may schedule it during lower traffic to reduce risk.

---

# 📈 14. Capacity Planning and Scaling

A production system must prepare for future growth.

## 14.1 What is capacity planning?

Capacity planning estimates the infrastructure required to handle current and future workloads.

It considers:

- Data size.
- Growth rate.
- Request rate.
- Transaction complexity.
- CPU consumption.
- Memory usage.
- Storage performance.
- Network usage.
- Replication overhead.

## 14.2 Vertical scaling

Vertical scaling means increasing the resources of an existing machine.

Example:

```text
Before:
4 CPU cores
16 GB RAM

After:
8 CPU cores
32 GB RAM
```

Advantages:

- Can improve performance for resource-constrained workloads.
- May be operationally simpler in some environments.

Disadvantages:

- Hardware has limits.
- Larger machines may cost more.
- It does not automatically fix poor data distribution.

## 14.3 Horizontal scaling

Horizontal scaling means adding more machines or nodes.

Example:

```text
Before:

Node 1
Node 2
Node 3

After:

Node 1
Node 2
Node 3
Node 4
Node 5
```

CockroachDB is designed as a distributed SQL database that can scale horizontally.

However, adding nodes does not guarantee linear performance improvement.

Why?

Because workloads differ.

A system dominated by one highly contended record may not improve much when additional nodes are added.

## 14.4 Estimate data growth

Suppose an application creates 50,000 orders per day.

Average stored size per order:

```text
2 KB
```

Daily raw order data:

```text
50,000 × 2 KB
= 100,000 KB
≈ 100 MB
```

Annual raw data:

```text
100 MB × 365
≈ 36.5 GB
```

This is only an estimate of raw order data.

Real storage requirements must also account for:

- Indexes.
- Replication.
- Other tables.
- Row overhead.
- Operational headroom.
- Backups.
- Growth uncertainty.

## 14.5 Growth rate

Suppose data grows from 100 GB to 150 GB.

Growth:

```text
50 GB
```

Percentage growth:

```text
(50 / 100) × 100 = 50%
```

If the workload grows consistently, you can use historical trends to forecast future capacity.

## 14.6 Headroom

Headroom is spare capacity reserved for unexpected workload increases and operational requirements.

A cluster operating continuously near its limits has little room to absorb:

- Traffic spikes.
- Replica movement.
- Backfills.
- Maintenance.
- Recovery operations.

Capacity planning should include safety margins based on workload behavior and operational requirements.

## 14.7 Scaling is not just adding servers

Before scaling, ask:

- Is CPU the bottleneck?
- Is storage the bottleneck?
- Is the workload uneven?
- Is the query inefficient?
- Is there transaction contention?
- Are connections overwhelming the system?
- Is one range unusually hot?

Sometimes query optimization is more effective than purchasing more infrastructure.

---

# 🔄 15. CDC and Enterprise Data Integration

Production databases rarely operate alone.

Businesses often connect their transactional database to analytics platforms, search systems, event processors, and data warehouses.

One important technology is CDC.

## 15.1 What is Change Data Capture?

Change Data Capture (CDC) is a method of capturing changes made to database records and delivering those changes to another system.

Imagine a user places an order.

```text
Application
    |
    v
CockroachDB
    |
    | Order inserted
    v
Changefeed
    |
    v
Message / Storage Sink
    |
    +------> Search System
    |
    +------> Analytics
    |
    +------> Notification Service
```

CDC avoids requiring every downstream system to repeatedly query the primary database for changes.

## 15.2 What is a changefeed?

A changefeed is CockroachDB's mechanism for streaming row-level changes to supported external sinks.

A changefeed can be used to:

- Update a search index.
- Feed analytics pipelines.
- Synchronize downstream services.
- Build event-driven workflows.
- Maintain derived datasets.

## 15.3 Why not make the application update everything directly?

Imagine an order service needs to update:

1. CockroachDB.
2. Search index.
3. Analytics system.
4. Notification service.

If the application directly updates all four systems, failures can create inconsistent states.

Example:

```text
Database update: SUCCESS

Search update: SUCCESS

Analytics update: FAILED

Notification: SUCCESS
```

Now the systems disagree.

CDC can provide a more controlled way to propagate database changes.

However, consumers must still handle duplicates, retries, ordering requirements, and lag appropriately.

## 15.4 Eventual consistency

Eventual consistency means different systems may temporarily contain different states, but they are expected to converge when updates are successfully processed.

Example:

```text
10:00:00.000
Order saved in CockroachDB.

10:00:00.100
CDC event delivered.

10:00:00.300
Search index updated.
```

During the short interval, the search index may not yet show the order.

The primary database remains the source of truth for the transaction.

## 15.5 Changefeed lag

Changefeed lag is the delay between a database change and its processing by downstream consumers.

Example:

```text
Database change time: 10:00 AM

Consumer receives event: 10:03 AM

Lag: 3 minutes
```

Large lag may indicate:

- Slow consumers.
- Network issues.
- Sink failures.
- Insufficient downstream capacity.
- Excessive change volume.

## 15.6 Consumer idempotency

An idempotent operation can be repeated without producing an additional unintended effect.

Why does this matter?

A consumer may receive the same event more than once because of retries or delivery behavior.

Example:

```text
Event:
Order 1001 created.
```

If processing the event twice creates two search documents or two notifications, the consumer is not handling duplicates safely.

Use stable event identifiers and idempotent processing logic.

## 15.7 CDC use cases

| Industry | CDC use |
|---|---|
| E-commerce | Search index updates |
| Banking | Transaction analytics |
| SaaS | Reporting pipelines |
| Healthcare | Downstream data integration |
| Logistics | Operational dashboards |
| AI applications | Feature pipelines and derived data |

Remember: CDC does not replace database backups.

---

# ☸️ 16. Kubernetes and Cloud-Native Operations

Many organizations run distributed services using Kubernetes.

Let's understand the important terms first.

## 16.1 What is Kubernetes?

Kubernetes is a container orchestration platform.

It manages containerized applications across a group of machines.

A container packages an application and its dependencies into a portable execution environment.

Kubernetes helps manage:

- Deployment.
- Scheduling.
- Restarting failed containers.
- Service discovery.
- Configuration.
- Scaling.

## 16.2 Pod

A Pod is the smallest deployable unit in Kubernetes.

It contains one or more containers that share certain resources.

For a database deployment, CockroachDB instances may run in separate pods under an appropriate Kubernetes configuration.

## 16.3 Stateful application

A stateful application maintains persistent information.

Databases are stateful because their data must survive process and container restarts.

This is different from a stateless application server, which can often be replaced without preserving local application data.

## 16.4 Persistent Volume

A Persistent Volume (PV) represents persistent storage made available to a Kubernetes workload.

A Persistent Volume Claim (PVC) is a request for persistent storage.

Conceptually:

```text
CockroachDB Pod
      |
      v
Persistent Volume Claim
      |
      v
Persistent Volume
      |
      v
Persistent Disk
```

If a database pod is recreated, the correct persistent storage must remain attached according to the deployment design.

Never assume that a container's temporary filesystem is suitable for permanent database storage.

## 16.5 StatefulSet

A StatefulSet is a Kubernetes workload controller designed for applications that need stable identities and persistent storage.

It is commonly used for stateful workloads.

CockroachDB Kubernetes deployments may use StatefulSets or an operator-managed architecture.

## 16.6 Operator

A Kubernetes Operator is software that automates management of a particular application.

An operator typically uses:

- Custom resource definitions.
- Reconciliation logic.
- Kubernetes APIs.
- Application-specific operational knowledge.

A CockroachDB operator can automate parts of database deployment and lifecycle management.

It does not remove the need to understand:

- Replication.
- Storage.
- Backups.
- Security.
- Upgrades.
- Disaster recovery.

Automation is helpful, but it cannot replace engineering judgment.

## 16.7 Kubernetes production concerns

Important things to configure correctly:

- Persistent storage.
- Pod resource requests and limits.
- Node placement.
- Availability-zone distribution.
- Network policies.
- TLS certificates.
- Secrets.
- Monitoring.
- Backup storage.
- Upgrade strategy.
- Failure recovery.

### Very important warning

Do not casually delete database pods, persistent volumes, or storage claims.

A database workload is not like a disposable frontend container.

A careless storage operation can destroy data.

---

# 💰 17. Cost Engineering

Production engineering is not only about making the system powerful.

It is also about making it economically sustainable.

## 17.1 What is cost engineering?

Cost engineering means understanding and controlling the financial cost of infrastructure while meeting performance and reliability requirements.

Database costs can include:

- Compute.
- Memory.
- Storage.
- Network traffic.
- Backups.
- Monitoring.
- Managed database services.
- Support.
- Operational staffing.

## 17.2 Cost vs performance

Imagine two configurations:

| Configuration | Monthly cost | Performance |
|---|---:|---|
| Small cluster | Lower | Limited |
| Larger cluster | Higher | More capacity |

The expensive configuration is not automatically better.

The correct configuration is the one that meets workload requirements without unnecessary spending.

## 17.3 Cost of inefficient queries

An inefficient query can consume unnecessary CPU, memory, and I/O.

Across thousands or millions of requests, this becomes expensive.

Therefore, query optimization is also cost optimization.

## 17.4 Cost of over-replication

More replicas can increase fault tolerance, but they also increase storage and replication work.

Replication decisions should be based on reliability requirements rather than arbitrary numbers.

## 17.5 Cost of backups

Backup planning must consider:

- Data volume.
- Frequency.
- Retention.
- Storage pricing.
- Network transfer.
- Restore requirements.

A cheap backup plan that cannot meet the recovery objective is not a good plan.

## 17.6 Cost optimization workflow

```text
Measure infrastructure usage
          |
          v
Identify waste
          |
          v
Inspect workload
          |
          v
Optimize queries and indexes
          |
          v
Review resource allocation
          |
          v
Evaluate storage and backup policies
          |
          v
Measure cost again
```

Never optimize cost by removing essential resilience controls without evaluating the risk.

---

# 🧪 18. Production Testing and Reliability Validation

A system should be tested not only when everything works, but also when things fail.

## 18.1 Unit testing

Unit tests verify small pieces of application logic.

Example:

```python
def calculate_total(price, quantity):
    return price * quantity

assert calculate_total(100, 3) == 300
```

This tests application logic, not CockroachDB's distributed behavior.

## 18.2 Integration testing

Integration tests verify that multiple components work together.

Example:

```text
Python Application
       |
       v
CockroachDB
       |
       v
Insert Customer
       |
       v
Read Customer
       |
       v
Verify Result
```

These tests catch issues involving:

- SQL syntax.
- Drivers.
- Transactions.
- Data types.
- Constraints.
- Connection configuration.

## 18.3 Concurrency testing

Concurrency means multiple operations execute at overlapping times.

A concurrency test verifies that simultaneous operations preserve correctness.

Example:

```text
100 customers attempt to purchase
the final 5 units of a product.
```

The system must prevent inventory from becoming negative.

## 18.4 Failure testing

Failure testing checks how the system behaves when components stop working.

Possible scenarios:

- Database process stops.
- A node becomes unavailable.
- Network communication is interrupted.
- A storage dependency fails.
- A downstream CDC consumer stops processing.

Only perform destructive or disruptive failure tests in an isolated environment with a controlled recovery plan.

## 18.5 Load testing

Load testing measures how the system behaves under expected traffic.

Example:

```text
100 concurrent users
500 concurrent users
1,000 concurrent users
```

Measure:

- Throughput.
- P50 latency.
- P95 latency.
- P99 latency.
- Error rate.
- Resource consumption.

## 18.6 Stress testing

Stress testing pushes the system beyond its expected operating range to understand its limits and failure behavior.

Example:

```text
Expected traffic = 1,000 requests/sec

Stress test = 5,000 requests/sec
```

The goal is not necessarily to make every request succeed.

The goal is to understand how the system degrades and recovers.

## 18.7 Recovery testing

Recovery testing verifies that the recovery procedure actually works.

Examples:

- Restore a backup.
- Rebuild a failed node.
- Recover a test environment.
- Validate a standby cluster.
- Test application reconnection.

## 18.8 Migration testing

Before applying schema changes to production:

1. Test the migration on a representative dataset.
2. Verify the migration completes.
3. Check application compatibility.
4. Measure resource consumption.
5. Test rollback or forward-fix procedures.
6. Verify data correctness.

## 18.9 Chaos engineering

Chaos engineering is the disciplined practice of introducing controlled failures to test system resilience.

Example:

```text
Hypothesis:
The cluster should continue serving supported
operations after one node becomes unavailable.

Experiment:
Stop one node in a test cluster.

Observation:
Check SQL availability, latency, replica state,
and recovery behavior.
```

Chaos engineering is not randomly breaking production systems.

It requires:

- A clear hypothesis.
- A controlled environment.
- Safety limits.
- Monitoring.
- A recovery plan.
- Documented results.

---

# 🛍️ 19. Industry Case Study: An E-Commerce Platform

Now let's combine everything.

Imagine a company called **ShopSphere**.

It operates an online shopping platform.

Customers can:

- Register.
- Browse products.
- Add items to carts.
- Place orders.
- Track deliveries.
- View order history.

CockroachDB stores transactional information.

## 19.1 Architecture

```text
                 CUSTOMERS
                     |
                     v
                Load Balancer
                     |
          -------------------------
          |           |           |
          v           v           v
       API 1        API 2        API 3
          |           |           |
          -------------------------
                     |
                     v
             CockroachDB Cluster
              /       |       \
             v        v        v
          Node 1    Node 2    Node 3
                     |
                     v
                Changefeeds
                     |
          -------------------------
          |           |           |
          v           v           v
       Search      Analytics   Notifications
       System      Pipeline      Service
```

## 19.2 Database tables

A simplified schema:

```sql
CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email STRING UNIQUE NOT NULL,
    full_name STRING NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_name STRING NOT NULL,
    price DECIMAL(12, 2) NOT NULL CHECK (price >= 0),
    stock INT8 NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    order_status STRING NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
```

This is a teaching schema, not a complete production design.

A real system would also need order items, payment records, idempotency handling, currency rules, and more.

## 19.3 What if 1,000 customers order simultaneously?

The database must preserve inventory correctness.

Suppose:

```text
Product stock = 10
```

One thousand customers attempt to buy the product.

The application must not allow the stock to become negative.

A conditional update is one useful approach:

```sql
UPDATE products
SET stock = stock - 1
WHERE product_id = $1
  AND stock > 0
RETURNING stock;
```

If no row is returned, the product was unavailable or the requested product did not exist.

The order creation process must be designed so that inventory changes and order records remain consistent.

## 19.4 What if the application retries?

Suppose the application sends an order request.

The database commits the transaction.

But the network connection breaks before the application receives the response.

The application does not know whether the order succeeded.

If it blindly submits the request again, it might create a duplicate order.

This is why idempotency is important.

### Idempotency key

An idempotency key is a unique identifier supplied with a request so repeated attempts can be recognized as the same logical operation.

Example:

```text
Request ID:
order-request-7f83
```

The application stores the key and the result associated with it.

If the same request arrives again, the application returns the original result instead of creating a second order.

## 19.5 What if one node fails?

If the cluster is correctly configured to tolerate that failure, replicated ranges with a surviving quorum can continue operating.

Engineers should monitor:

- Node availability.
- Replica health.
- Range health.
- Query latency.
- Error rates.
- Recovery progress.

## 19.6 What if the region fails?

The response depends on the topology and disaster recovery design.

Possible approaches:

- Recover from a standby cluster.
- Restore from external backups.
- Use a multi-region architecture designed for the relevant failure.

The business must have a documented RPO and RTO.

## 19.7 What if the search index is unavailable?

The primary order transaction should not depend unnecessarily on the search index being available.

The database can remain the source of truth.

A CDC consumer can process changes when the downstream system becomes available again, subject to the configured retention and recovery capabilities.

## 19.8 What if a developer deletes orders?

The response may involve:

1. Stop or limit further destructive changes.
2. Identify the affected data and time.
3. Preserve evidence.
4. Determine whether revision history or backups can recover the records.
5. Restore into an appropriate recovery target.
6. Validate data.
7. Reconcile dependent systems.
8. Document the incident.

Do not assume replicas will restore the deleted rows.

---

# 🚀 20. Capstone Project

# Project: Production-Ready Distributed Commerce Database

Now it's your turn to act as a database engineer.

Build a production-oriented backend using CockroachDB.

## 20.1 Project objective

Create an e-commerce backend that demonstrates:

- Transaction correctness.
- Idempotent requests.
- Reliable database connections.
- Secure access.
- Query performance.
- Operational monitoring.
- Backup and recovery planning.
- CDC integration.
- Failure testing.

## 20.2 Suggested technology stack

| Component | Technology |
|---|---|
| Database | CockroachDB |
| Backend | Python + FastAPI |
| Database driver | A supported PostgreSQL-compatible Python driver |
| API testing | Postman or pytest |
| Monitoring | CockroachDB DB Console |
| Version control | Git + GitHub |
| Containerization | Docker |
| Optional deployment | Kubernetes |

Check driver and ORM compatibility with the exact CockroachDB release you deploy.

## 20.3 Required modules

### A. Customer service

Features:

- Register customers.
- Read customer profiles.
- Update customer details.
- Enforce unique email addresses.

### B. Product service

Features:

- Create products.
- Update prices.
- Track inventory.
- Prevent negative stock.

### C. Order service

Features:

- Create orders.
- Add order items.
- Update order status.
- Retrieve order history.

### D. Idempotency service

Features:

- Generate request keys.
- Store operation results.
- Recognize duplicate requests.
- Prevent duplicate order creation.

### E. Transaction service

Features:

- Perform atomic operations.
- Handle transaction retries.
- Maintain data consistency.
- Test concurrent requests.

### F. Operational service

Features:

- Inspect database health.
- Track query performance.
- Inspect jobs.
- Monitor storage.
- Record important application errors.

## 20.4 Required reliability exercises

Perform these in a test environment:

| Exercise | Expected learning |
|---|---|
| Submit duplicate order requests | Idempotency |
| Place concurrent orders | Transaction correctness |
| Introduce a retryable error | Transaction retry handling |
| Add an index | Query performance |
| Run a schema migration | Safe schema evolution |
| Stop a test database node | Failure behavior |
| Restore a backup | Recovery |
| Delay a CDC consumer | Changefeed lag |
| Run a load test | Capacity and performance |

## 20.5 Deliverables

Your GitHub repository should contain:

```text
cockroachdb-commerce/
│
├── README.md
│
├── backend/
│   ├── app/
│   ├── routes/
│   ├── services/
│   ├── database/
│   └── tests/
│
├── migrations/
│
├── sql/
│   ├── schema.sql
│   ├── indexes.sql
│   └── seed.sql
│
├── operations/
│   ├── deployment-plan.md
│   ├── backup-plan.md
│   ├── disaster-recovery.md
│   ├── security-checklist.md
│   ├── monitoring-plan.md
│   └── incident-runbook.md
│
├── benchmarks/
│
└── docs/
    ├── architecture.md
    ├── database-design.md
    └── failure-testing.md
```

## 20.6 Final evaluation criteria

| Area | Expected result |
|---|---|
| Schema | Correct relational design |
| Transactions | Atomic business operations |
| Idempotency | Duplicate requests handled safely |
| Retry logic | Retryable failures handled correctly |
| Security | No hardcoded production secrets |
| Performance | Appropriate indexes and query plans |
| Monitoring | Important health signals documented |
| Backup | Recovery strategy documented and tested |
| CDC | Downstream integration demonstrated |
| Testing | Concurrency and failure scenarios tested |
| Documentation | Clear architecture and operational guides |

### Final challenge

Explain this scenario without looking at your notes:

> Your application receives 500 order requests simultaneously. During the operation, one database node becomes unavailable. A few requests receive retryable transaction errors. The search service is also temporarily offline.
>
> How does your application preserve inventory correctness, avoid duplicate orders, continue supported database operations, and eventually synchronize the search service?

If you can explain the architecture and implement a working test for this scenario, you are developing real distributed-systems engineering skills. ❤️

---

# 🎤 21. Interview Preparation

These questions cover the concepts that matter in production engineering.

## 21.1 Fundamental questions

**Q1. What is production engineering?**

It is the discipline of designing, deploying, monitoring, maintaining, and improving systems that serve real users.

**Q2. What is high availability?**

The ability of a service to remain accessible during supported failures.

**Q3. What is fault tolerance?**

The ability to continue operating correctly despite certain component failures.

**Q4. What is the difference between reliability and availability?**

Availability describes whether a system is accessible. Reliability describes whether it continues operating correctly over time.

**Q5. What is a deployment topology?**

The arrangement of database nodes across machines, zones, and regions.

## 21.2 Distributed systems questions

**Q6. What is Raft?**

A consensus algorithm used to coordinate replicated state.

**Q7. What is quorum?**

A majority of replicas required for consensus decisions.

**Q8. Why is replication not a backup?**

Because destructive changes can also be replicated. Backups preserve recoverable historical data.

**Q9. What is a hot range?**

A range receiving a disproportionately high workload.

**Q10. What is a network partition?**

A condition where groups of nodes cannot communicate with each other.

## 21.3 Disaster recovery questions

**Q11. Define RPO.**

The maximum acceptable data loss measured in time.

**Q12. Define RTO.**

The maximum acceptable recovery duration.

**Q13. What is PITR?**

Point-in-time recovery restores data to a selected historical timestamp when the required recovery data is available.

**Q14. Why should backups be stored externally?**

To protect recovery data from failures affecting the primary database infrastructure.

**Q15. Why must backups be tested?**

Because successful backup creation does not prove that restoration will work.

## 21.4 Security questions

**Q16. Authentication vs authorization?**

Authentication verifies identity. Authorization determines permissions.

**Q17. What is RBAC?**

Role-Based Access Control assigns permissions through roles.

**Q18. What is TLS?**

Transport Layer Security protects communication between systems.

**Q19. What is least privilege?**

Giving each identity only the permissions required for its responsibilities.

**Q20. How do you prevent SQL injection?**

Use parameterized queries and avoid unsafe SQL string construction.

## 21.5 Operations questions

**Q21. What is monitoring?**

Continuous observation of system health and behavior.

**Q22. What are P95 and P99?**

Latency percentiles describing the response time below which 95% and 99% of measured requests complete.

**Q23. What is an incident runbook?**

A documented procedure for responding to a known operational problem.

**Q24. What is a rolling upgrade?**

A controlled upgrade process that updates cluster nodes in sequence rather than stopping all nodes simultaneously.

**Q25. What is capacity planning?**

Estimating infrastructure resources required for current and future workloads.

## 21.6 Advanced engineering questions

**Q26. Why can adding more nodes fail to solve a performance problem?**

Because the bottleneck may be a hot range, transaction contention, inefficient query, or another concentrated workload.

**Q27. What is CDC?**

Change Data Capture streams database changes to downstream systems.

**Q28. What is changefeed lag?**

The delay between a database change and its downstream processing.

**Q29. Why is idempotency important in distributed applications?**

Because requests and events may be retried or delivered more than once. Idempotency prevents duplicate logical operations.

**Q30. What is a blameless postmortem?**

An incident review that focuses on system improvements rather than personal blame.

---

# 🧠 22. Final Engineering Checklist

Before declaring yourself comfortable with CockroachDB production engineering, verify your understanding.

## Production architecture

- [ ] I understand single-node and multi-node deployments.
- [ ] I understand regions and availability zones.
- [ ] I can explain gateway nodes.
- [ ] I understand why node placement matters.
- [ ] I can select a topology based on requirements.

## Infrastructure

- [ ] I understand CPU and memory pressure.
- [ ] I understand disk capacity, IOPS, and throughput.
- [ ] I understand network latency and packet loss.
- [ ] I understand time synchronization.
- [ ] I can identify common infrastructure bottlenecks.

## Availability

- [ ] I understand Raft consensus.
- [ ] I can calculate quorum.
- [ ] I understand replication factor.
- [ ] I understand under-replicated ranges.
- [ ] I can distinguish high availability from disaster recovery.

## Recovery

- [ ] I understand full and incremental backups.
- [ ] I can explain why replication is not backup.
- [ ] I understand RPO and RTO.
- [ ] I understand PITR.
- [ ] I can describe a recovery runbook.
- [ ] I know why restore testing is essential.

## Security

- [ ] I understand authentication and authorization.
- [ ] I understand RBAC.
- [ ] I understand TLS.
- [ ] I understand encryption at rest.
- [ ] I can explain secrets management.
- [ ] I understand SQL injection prevention.

## Monitoring

- [ ] I understand latency, traffic, errors, and saturation.
- [ ] I understand P50, P95, and P99.
- [ ] I know what makes an alert actionable.
- [ ] I can describe a database monitoring dashboard.
- [ ] I can investigate slow SQL statements.

## Maintenance

- [ ] I understand node draining and decommissioning.
- [ ] I understand rolling upgrades.
- [ ] I understand safe schema migrations.
- [ ] I know how to inspect database jobs.
- [ ] I understand maintenance planning.

## Advanced operations

- [ ] I understand horizontal and vertical scaling.
- [ ] I understand capacity planning.
- [ ] I understand CDC and changefeeds.
- [ ] I understand Kubernetes stateful workloads.
- [ ] I understand connection-pool sizing.
- [ ] I understand incident response and RCA.
- [ ] I understand chaos engineering.

---

# 📖 23. Production Engineering Glossary

| Term | Meaning |
|---|---|
| Production | Environment serving real users |
| Availability | Whether a service is accessible |
| Reliability | Ability to operate correctly over time |
| Durability | Protection of committed data |
| Scalability | Ability to handle growing workloads |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| Error budget | Allowed unreliability under an SLO |
| Topology | Arrangement of infrastructure components |
| Node | Individual CockroachDB instance |
| Cluster | Connected CockroachDB nodes |
| Region | Geographical infrastructure location |
| Availability Zone | Isolated infrastructure location within a region |
| Gateway | Node receiving and coordinating a SQL request |
| Replica | Copy of replicated data |
| Raft | Consensus algorithm |
| Quorum | Majority required for consensus |
| Fault tolerance | Ability to survive specified failures |
| Failover | Transfer of service responsibility after failure |
| Rebalancing | Redistribution of data or workload |
| Hot range | Range receiving disproportionate workload |
| Contention | Competition between concurrent operations |
| RPO | Maximum acceptable data loss measured in time |
| RTO | Maximum acceptable recovery duration |
| Backup | Recoverable copy of database data |
| Incremental backup | Backup of changes since an earlier backup |
| PITR | Point-in-time recovery |
| DR | Disaster Recovery |
| HA | High Availability |
| Authentication | Verification of identity |
| Authorization | Verification of permissions |
| RBAC | Role-Based Access Control |
| TLS | Transport Layer Security |
| CA | Certificate Authority |
| Secrets manager | System for securely storing sensitive credentials |
| Monitoring | Continuous observation of system behavior |
| Metric | Numerical measurement |
| Alert | Notification of a significant condition |
| Latency | Time required to complete an operation |
| Throughput | Amount of work completed per unit of time |
| Saturation | How close a resource is to its practical capacity |
| P95 | 95th-percentile measurement |
| P99 | 99th-percentile measurement |
| Runbook | Documented operational procedure |
| Incident | Event disrupting or threatening normal service |
| RCA | Root Cause Analysis |
| Postmortem | Review of an incident |
| Rolling upgrade | Sequential upgrade of cluster nodes |
| Capacity planning | Estimation of required resources |
| Vertical scaling | Increasing resources on existing machines |
| Horizontal scaling | Adding machines or nodes |
| CDC | Change Data Capture |
| Changefeed | CockroachDB mechanism for streaming row-level changes |
| Changefeed lag | Delay in processing database changes downstream |
| Idempotency | Repeating an operation without unintended duplicate effects |
| Kubernetes | Container orchestration platform |
| Pod | Smallest deployable Kubernetes unit |
| Persistent Volume | Persistent storage resource |
| StatefulSet | Kubernetes controller for stateful workloads |
| Operator | Software automating application-specific Kubernetes operations |
| Chaos engineering | Controlled experimentation with failures |

---

# 🏁 Module 03 Completion Message

You have now covered the production and industry engineering side of CockroachDB.

But remember something important:

Knowing the definition of a concept is not the same as knowing how to use it.

For every major topic, try to complete three levels:

```text
LEVEL 1 — UNDERSTAND
Can I explain the concept in simple language?

LEVEL 2 — IMPLEMENT
Can I configure or demonstrate it in a test environment?

LEVEL 3 — TROUBLESHOOT
Can I recognize when it fails and explain how to recover?
```

A production engineer is not someone who memorizes 100 database commands.

A production engineer understands why a system behaves the way it does, anticipates failure, protects data, and makes sound decisions under pressure.

And one final thought:

> 🌱 Build with patience.  
> 🛡️ Protect what matters.  
> 🔍 Observe before changing.  
> ⚖️ Choose correctness over shortcuts.  
> 🚀 Improve one engineering decision at a time.

**The goal is not merely to make a database run. The goal is to build a system people can trust.** ❤️

---

## 📚 Official Documentation to Keep Beside You

For hands-on work, always use documentation matching the exact CockroachDB version you deploy.

- Production deployment checklist
- Deployment and operations skills
- Basic production topology
- Disaster recovery overview
- Disaster recovery planning
- Backup and restore
- Security overview
- Authentication
- Monitoring and alerting
- Kubernetes deployment documentation
- Cluster maintenance and upgrades
- Changefeeds and CDC
- CockroachDB release notes

**End of CockroachDB Module 03 — Production & Industry Engineering.**
