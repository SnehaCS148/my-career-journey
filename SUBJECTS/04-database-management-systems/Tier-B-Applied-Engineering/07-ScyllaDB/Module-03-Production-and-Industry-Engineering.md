# 🏭 ScyllaDB — Module 03: Production & Industry Engineering

> **From building a database-backed application to operating a database system that an actual business depends on.** ⚡

Welcome to Module 03! 😎

So far, we've learned how to model data, design queries, integrate ScyllaDB with applications, and build advanced database features.

But imagine something…

You've built a messaging application. Everything works beautifully on your laptop. You deploy it, and suddenly:

- 💥 One database server crashes.
- 📈 Traffic increases by 10 times.
- 🌍 Users from another geographical region experience high latency.
- 💾 A disk becomes full.
- 🔐 Someone tries accessing data without permission.
- 🐢 Queries that were fast during development become slow.
- 😭 A deployment introduces a database compatibility problem.
- 🧯 Your team needs to recover data after accidental deletion.

Congratulations! You've reached the part of engineering where the database is no longer just a piece of software.

It is infrastructure that people depend on.

And that is exactly what we're going to learn.

---

# 🧭 0. Module Overview

## 🎯 What is this module about?

**Production engineering** means preparing, deploying, operating, monitoring, securing, maintaining, and recovering software systems under real-world conditions.

For ScyllaDB, this means learning how to operate a distributed database cluster reliably.

A distributed database cluster is a group of database servers (called nodes) that communicate and cooperate to store and process data.

Instead of depending on one computer, a cluster distributes responsibility across multiple computers.

### 🧠 Development environment vs production environment

| Development | Production |
|---|---|
| Usually one node | Multiple nodes |
| Small amount of data | Potentially billions of records |
| Few users | Real concurrent users |
| Manual restarts are acceptable | Availability matters |
| Data can often be recreated | Data loss may be expensive |
| Simple configuration | Carefully planned configuration |
| Debugging manually | Monitoring, logs, alerts, tracing |
| No formal recovery plan | Tested backup and disaster recovery |

### 🏢 A production architecture at a glance

```text
                     🌍 USERS
                        |
                        v
                ┌────────────────┐
                │ Load Balancer  │
                └────────────────┘
                        |
                        v
              ┌────────────────────┐
              │ Application Layer  │
              │                    │
              │ FastAPI / Services │
              └────────────────────┘
                        |
                        v
                ┌────────────────┐
                │ ScyllaDB       │
                │ Driver         │
                └────────────────┘
                        |
           ┌────────────┼────────────┐
           |            |            |
           v            v            v
       ┌────────┐   ┌────────┐   ┌────────┐
       │ Node 1 │   │ Node 2 │   │ Node 3 │
       │        │   │        │   │        │
       │ Replica│   │ Replica│   │ Replica│
       └────────┘   └────────┘   └────────┘
           |            |            |
           └────────────┼────────────┘
                        |
                        v
                ┌────────────────┐
                │ Monitoring     │
                │ Prometheus     │
                │ Grafana        │
                └────────────────┘
```

This is a simplified architecture. Real deployments also need networking, storage management, security, backup systems, repair processes, and operational automation.

## 🗺️ Complete module roadmap

| No. | Topic | What you'll learn |
|---|---|---|
| 01 | Production architecture | How a production cluster is structured |
| 02 | Cluster infrastructure | Nodes, shards, disks, CPUs, memory, and networking |
| 03 | Datacenters and racks | Geographic distribution and fault isolation |
| 04 | Replication engineering | Replication factor and replica placement |
| 05 | Consistency engineering | Consistency levels and quorum mathematics |
| 06 | Failure management | Node failures, hinted handoff, and recovery |
| 07 | Anti-entropy and repair | How replicas become synchronized |
| 08 | Cluster topology operations | Bootstrap, decommission, replacement, and scaling |
| 09 | Kubernetes deployment | Operating ScyllaDB through Kubernetes |
| 10 | Capacity planning | Estimating infrastructure requirements |
| 11 | Monitoring | Prometheus, Grafana, metrics, and dashboards |
| 12 | Observability | Logs, traces, alerts, and diagnosis |
| 13 | Workload isolation | Service levels and workload prioritization |
| 14 | Backup engineering | Snapshots and remote backups |
| 15 | Restore engineering | Recovering databases from backups |
| 16 | Disaster recovery | RPO, RTO, and regional failure |
| 17 | Database security | Authentication, authorization, and RBAC |
| 18 | Encryption | TLS and encryption at rest |
| 19 | Upgrades | Safe version upgrades and compatibility |
| 20 | Schema migrations | Production-safe database changes |
| 21 | CI/CD and infrastructure automation | GitOps, deployment pipelines, and IaC |
| 22 | Reliability engineering | SLIs, SLOs, SLAs, and error budgets |
| 23 | Incident management | Production failures and runbooks |
| 24 | Performance operations | Latency, throughput, and bottleneck diagnosis |
| 25 | Cost optimization | Infrastructure and storage efficiency |
| 26 | Production capstone | Operate a realistic distributed system |
| 27 | Engineering challenges | Practical tasks |
| 28 | Interview preparation | Production engineering questions |

---

# 🧱 1. Production Architecture

Before deploying anything, let's understand what we're actually deploying.

## 1.1 What is a ScyllaDB node?

A **node** is one running ScyllaDB database instance.

Think of a node as one worker in a large warehouse.

Each worker:

- Stores some portion of the warehouse inventory.
- Receives incoming requests.
- Processes assigned work.
- Communicates with other workers.
- Participates in keeping the inventory synchronized.

In ScyllaDB, a node can run on a physical server or a virtual machine. It can also run as a container managed by an orchestration platform.

Example:

```text
ScyllaDB Cluster
│
├── Node 1
│   ├── CPU
│   ├── Memory
│   ├── Disk
│   └── ScyllaDB process
│
├── Node 2
│   ├── CPU
│   ├── Memory
│   ├── Disk
│   └── ScyllaDB process
│
└── Node 3
    ├── CPU
    ├── Memory
    ├── Disk
    └── ScyllaDB process
```

A collection of cooperating nodes forms a cluster.

## 1.2 What is a cluster?

A **cluster** is a group of nodes that collectively manage a distributed dataset.

Why use a cluster?

Imagine one server has:

- 32 GB RAM
- 1 TB storage
- Limited network bandwidth
- Limited processing capacity

Eventually, your application may exceed its available resources.

Instead of continuously making one server bigger, you can distribute work across several servers.

This is called **horizontal scaling**.

### Vertical scaling vs horizontal scaling

**Vertical scaling** means increasing the resources of an existing machine.

```text
Before:
Server
├── 4 CPU cores
└── 8 GB RAM

After:
Server
├── 32 CPU cores
└── 128 GB RAM
```

**Horizontal scaling** means adding more machines.

```text
Before:
Node 1

After:
Node 1 + Node 2 + Node 3 + Node 4
```

Horizontal scaling distributes storage and workload across machines.

However, adding nodes is not magic. Data must be distributed, replicated, and maintained correctly.

## 1.3 What is a shard?

A **shard** is an independently managed portion of database processing and data responsibility.

ScyllaDB uses a shard-per-core architecture.

That means it divides its work into multiple shards, typically associated with CPU cores.

For example:

```text
One ScyllaDB Node
│
├── CPU Core 0 → Shard 0
├── CPU Core 1 → Shard 1
├── CPU Core 2 → Shard 2
└── CPU Core 3 → Shard 3
```

Why does this matter?

Imagine four people working at four independent desks instead of four people constantly fighting over one shared desk.

Each shard can process its own workload with reduced contention.

**Contention** means multiple operations competing for the same shared resource.

### Important terminology

| Term | Meaning |
|---|---|
| CPU core | Hardware processing unit |
| Shard | ScyllaDB's unit of processing and data ownership |
| Node | One ScyllaDB server instance |
| Cluster | Group of cooperating nodes |
| Replica | Copy of data stored on a node |
| Coordinator | Node handling a client's request and coordinating replica work |

A coordinator does not necessarily store all data involved in a query. It coordinates the operation with the nodes responsible for the relevant data.

## 1.4 What is a coordinator node?

When an application sends a query, one node acts as the coordinator for that request.

Example:

```text
Application
    |
    | SELECT * FROM messages ...
    v
Coordinator Node 1
    |
    ├── Requests data from Node 2
    |
    ├── Requests data from Node 3
    |
    └── Collects responses
             |
             v
       Application
```

The coordinator:

1. Receives the query.
2. Determines which replicas own the requested data.
3. Sends requests to appropriate replicas.
4. Collects the required responses.
5. Returns the result or an error.

A coordinator is a request role, not necessarily a permanently dedicated server.

### Why should you care?

If your application connects to only one node and that node fails, the application may lose connectivity even when the rest of the cluster is healthy.

Production applications should use a properly configured driver and contact points that allow the driver to discover and use the cluster.

---

# 🖥️ 2. Infrastructure Engineering

A database is software, but its performance depends heavily on hardware and infrastructure.

Let's understand the four major resources.

## 2.1 CPU

CPU stands for **Central Processing Unit**.

It executes instructions and performs computational work.

ScyllaDB is designed to use CPU resources efficiently.

CPU-intensive work may include:

- Processing database requests.
- Sorting and merging data.
- Compression and decompression.
- Compaction.
- Network request processing.
- Background maintenance.

### CPU saturation

CPU saturation happens when the CPU is continuously busy and has insufficient spare capacity for incoming work.

Example:

```text
Available CPU capacity: 100%

Current utilization: 98%

Incoming workload: More requests
```

The system may experience increased latency because operations must wait for processing capacity.

A database that is CPU-bound needs investigation before you simply add more application workers.

## 2.2 Memory

RAM is temporary working memory.

ScyllaDB uses memory for several purposes:

- Caching frequently accessed data.
- Managing in-memory structures.
- Buffering operations.
- Allocating memory for internal processing.

### What is a cache?

A cache stores frequently used information so the system can retrieve it faster.

Imagine a student repeatedly using the same textbook.

Instead of visiting the library every time, the student keeps the textbook on the desk.

That desk is the cache. 😭

A cache hit means the requested data was found in the cache.

A cache miss means the system had to retrieve it from another storage layer.

**Important:** A cache is an optimization, not the authoritative source of your database data.

Do not assume that every query should be served from cache.

## 2.3 Disk and storage

ScyllaDB uses persistent storage to keep data safe across restarts.

Its storage architecture uses SSTables.

An **SSTable** is an immutable on-disk data structure containing sorted database data.

Immutable means that an existing SSTable is not modified in place. New data is written through the database's write path and eventually persisted into new SSTables.

### Simplified write path

```text
Application
    |
    v
ScyllaDB
    |
    v
Commit Log + MemTable
    |
    | Flush
    v
SSTable on Disk
    |
    v
Compaction
    |
    v
New SSTables
```

**Commit log:** A sequential record of mutations used to recover recent writes after an unexpected restart.

**MemTable:** An in-memory structure containing recently written data before it is flushed to disk.

**Flush:** The process of writing MemTable contents into an SSTable.

**Compaction:** The process of merging SSTables, removing obsolete data where safe, and reorganizing stored data.

### Why disk performance matters

A database may have sufficient CPU and memory but still perform poorly because storage cannot keep up.

Important disk properties:

- Capacity: how much data it can store.
- Throughput: how much data it can transfer per second.
- IOPS: input/output operations per second.
- Latency: time required for an operation to complete.

A production database needs storage selected for its actual workload.

Do not select storage based only on advertised capacity.

## 2.4 Networking

Nodes communicate through a network.

They exchange:

- Queries and responses.
- Replication traffic.
- Membership information.
- Repair information.
- Data during topology changes.

### Network latency

Network latency is the time required for data to travel between endpoints.

Suppose:

```text
Application → Database

Network latency: 5 ms
Database processing: 3 ms
Response transfer: 2 ms
```

The approximate request time is:

```text
5 + 3 + 2 = 10 ms
```

This is a simplified model; real requests may involve multiple network operations and concurrent replica responses.

### Network bandwidth

Bandwidth describes how much data can be transferred over a network during a period.

A network can have:

- Low latency but insufficient bandwidth.
- High bandwidth but high latency.
- Both high latency and insufficient bandwidth.

These are different problems and need different solutions.

---

# 🌍 3. Datacenters, Racks, and Fault Domains

Now let's make the cluster more realistic.

A company may run database nodes across multiple racks, availability zones, or datacenters.

## 3.1 What is a datacenter?

A datacenter is a physical facility containing computing infrastructure.

It includes:

- Servers.
- Storage systems.
- Networking equipment.
- Power systems.
- Cooling systems.
- Physical security.

In distributed database terminology, a datacenter can also represent a logical deployment location or failure domain configured in the cluster topology.

## 3.2 What is a rack?

A rack is a physical cabinet or a logical placement group containing servers.

Why does ScyllaDB care about racks?

Imagine placing all three copies of your important data inside one physical rack.

If that rack loses power, all three copies may become unavailable together.

That defeats the purpose of replication.

Instead:

```text
Datacenter A
│
├── Rack 1
│   └── Node 1
│
├── Rack 2
│   └── Node 2
│
└── Rack 3
    └── Node 3
```

Replicas can be distributed across failure domains.

A **failure domain** is a group of infrastructure components that may fail together because they share a common dependency.

Examples:

- One physical server.
- One rack.
- One availability zone.
- One datacenter.
- One cloud region.

## 3.3 What is a region?

A cloud region is a geographical area containing one or more availability zones.

For example, a cloud provider may offer:

```text
Region: Asia

├── Availability Zone A
├── Availability Zone B
└── Availability Zone C
```

Availability zones are designed to provide some infrastructure isolation.

However, the exact degree of isolation depends on the cloud provider.

### Production lesson

Replicas should not all depend on one physical failure domain.

A good placement strategy reduces the probability that one infrastructure failure destroys access to all replicas.

---

# 🔁 4. Replication Engineering

Replication is the process of storing copies of data on multiple nodes.

Why?

Because servers fail.

Disks fail.

Networks fail.

Even well-maintained infrastructure experiences failures.

Replication helps a database continue operating despite individual failures.

## 4.1 Replication Factor (RF)

The **Replication Factor** specifies how many replicas of a particular piece of data should exist.

Example:

```sql
CREATE KEYSPACE university
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3
};
```

This requests a replication factor of three in datacenter `dc1`.

Meaning:

```text
One logical piece of data

      |
      ├── Replica 1
      ├── Replica 2
      └── Replica 3
```

There are three copies, not three independent logical records.

### Why NetworkTopologyStrategy?

ScyllaDB supports different replication strategies.

**SimpleStrategy** is a basic strategy primarily suited to simple local or test deployments.

**NetworkTopologyStrategy** allows replication to be configured independently for each datacenter.

For production deployments, NetworkTopologyStrategy is generally the appropriate choice.

Example:

```sql
CREATE KEYSPACE production_app
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc_east': 3,
    'dc_west': 3
};
```

This configures three replicas in each specified datacenter.

It does not automatically create the datacenters or configure their infrastructure. The cluster topology must be configured correctly.

## 4.2 What happens when a replica fails?

Suppose:

```text
RF = 3

Node 1 → Available
Node 2 → Failed
Node 3 → Available
```

The data still has two accessible replicas.

Whether a request succeeds depends on the consistency level and the availability of the required replicas.

This brings us to consistency engineering.

---

# ⚖️ 5. Consistency Engineering

Distributed systems need rules for deciding when an operation can be considered successful.

That is where consistency levels come in.

## 5.1 What is a consistency level?

A **consistency level (CL)** determines how many replicas must respond successfully for a read or write operation to be considered successful.

The client selects a consistency level for an operation.

Examples include:

- ONE
- TWO
- THREE
- QUORUM
- ALL
- LOCAL_ONE
- LOCAL_QUORUM
- EACH_QUORUM

Exact availability and semantics depend on the operation, topology, and configured replication.

## 5.2 Understanding QUORUM

A quorum is a majority.

The simplified formula for a quorum is:

```text
QUORUM = floor(RF / 2) + 1
```

For RF = 3:

```text
QUORUM = floor(3 / 2) + 1

        = 1 + 1

        = 2
```

Two replicas must respond.

For RF = 5:

```text
QUORUM = floor(5 / 2) + 1

        = 3
```

Three replicas must respond.

### Example: RF = 3

```text
Replica 1   Replica 2   Replica 3
    |           |           |
    v           v           v
   YES         YES          NO

       Two acknowledgements
               |
               v
        QUORUM achieved
```

## 5.3 Read and write consistency

Consistency levels can be selected independently for reads and writes.

For example:

```text
Write consistency: QUORUM
Read consistency:  QUORUM
```

A commonly used quorum intersection principle is:

```text
Read quorum + Write quorum > RF
```

For RF = 3:

```text
Write quorum = 2
Read quorum  = 2

2 + 2 = 4

4 > 3
```

This ensures the read and write replica sets intersect, assuming the relevant replicas, data, and consistency conditions are as expected.

However, do not misunderstand this as a guarantee that every possible read automatically returns the newest value under every failure and concurrency scenario.

ScyllaDB uses timestamp-based conflict resolution and distributed consistency mechanisms. Correct consistency design must consider those semantics.

## 5.4 Understanding common consistency levels

| Level | Meaning |
|---|---|
| ONE | One replica must respond |
| TWO | Two replicas must respond |
| THREE | Three replicas must respond |
| QUORUM | A majority of replicas must respond |
| ALL | All required replicas must respond |
| LOCAL_ONE | One replica in the local datacenter |
| LOCAL_QUORUM | A quorum in the local datacenter |
| EACH_QUORUM | A quorum in every configured datacenter |

Not every consistency level is suitable for every application.

### Example: social media feed

A social media feed may prioritize availability and low latency.

It may tolerate some temporary replica disagreement.

### Example: account balance

Financial applications require stronger application-level correctness.

A simple ScyllaDB QUORUM write does not automatically provide a complete financial transaction system.

You must design transaction semantics, idempotency, conditional updates where appropriate, and reconciliation.

## 5.5 Consistency level in CQLSH

```sql
CONSISTENCY QUORUM;
```

This changes the consistency level used by the CQL shell.

For application code, configure the consistency level through the driver rather than assuming the shell setting applies to your application.

### Engineering challenge

For RF = 5:

1. Calculate QUORUM.
2. How many replicas may be unavailable while a quorum remains possible?
3. What happens if you use ALL and one replica is unavailable?
4. Why might LOCAL_QUORUM be useful in a multi-datacenter application?

**Answers:**

1. Three.
2. Two, assuming the remaining replicas are reachable.
3. The operation cannot satisfy ALL.
4. It can reduce dependence on remote datacenter responses for local operations.

---

# 🚨 6. Failure Management

Production databases must expect failures.

The correct engineering question is not:

> Will a node fail?

It is:

> What happens when a node fails, and how does the system recover?

## 6.1 Types of failures

| Failure | Explanation |
|---|---|
| Process failure | ScyllaDB process stops |
| Node failure | Entire database server becomes unavailable |
| Disk failure | Storage becomes inaccessible or damaged |
| Network failure | Nodes cannot communicate correctly |
| Rack failure | Multiple servers become unavailable |
| Datacenter failure | A whole datacenter becomes unavailable |
| Resource exhaustion | CPU, memory, disk, or network resources become insufficient |

A production system must identify which failures it can tolerate.

## 6.2 What is a network partition?

A network partition occurs when a network problem prevents some parts of a distributed system from communicating with other parts.

Example:

```text
Cluster

Node 1 ←→ Node 2

  X Network partition X

Node 3 ←→ Node 4
```

Both groups may still have functioning computers, but they cannot communicate across the partition.

This is particularly important in distributed databases because replicas may not receive the same updates at the same time.

## 6.3 What is hinted handoff?

Hinted handoff is a mechanism for temporarily recording writes intended for an unavailable replica.

A **hint** contains information identifying the intended replica and the mutation that needs to be delivered.

Example:

```text
Application
    |
    v
Coordinator
    |
    ├── Node 1: Available
    |
    ├── Node 2: Unavailable
    |
    └── Node 3: Available
             |
             v
      Store a hint for Node 2
             |
             v
      Node 2 recovers
             |
             v
      Deliver pending hint
```

This helps reduce replica inconsistency after temporary failures.

But hinted handoff is not a replacement for repair.

It is not a permanent, unlimited queue of every missed operation.

Long outages, resource problems, or lost hints may require repair and other recovery procedures.

## 6.4 What is read repair?

Read repair is a mechanism that helps reconcile inconsistent replica data during reads.

Imagine:

```text
Replica 1 → Value = 100
Replica 2 → Value = 100
Replica 3 → Value = 90
```

A read operation may discover that one replica has an older value.

Depending on the read path and configuration, ScyllaDB can reconcile data and repair stale replica information.

Read repair is not a substitute for a planned repair schedule.

## 6.5 What is failure detection?

A distributed cluster needs to determine which nodes are reachable and which are suspected to be unavailable.

Failure detection uses communication and monitoring mechanisms to evaluate node health.

An important concept is **gossip**.

Gossip is a communication mechanism through which nodes exchange information about cluster membership and state.

Think of it as a group chat among database nodes.

```text
Node 1 tells Node 2:
"Node 3 seems unavailable."

Node 2 shares its observations with Node 4.

Nodes gradually exchange cluster information.
```

A node being suspected of failure does not necessarily mean it has permanently failed.

Temporary network congestion can cause misleading observations.

### Important distinction

- Failure detection identifies suspected availability problems.
- Hinted handoff helps deliver missed writes.
- Read repair can reconcile replica data during reads.
- Repair is a maintenance process for synchronizing replicas.

These mechanisms solve related but different problems.

---

# 🧹 7. Anti-Entropy and Repair

Now we reach one of the most important production maintenance topics.

## 7.1 What is entropy?

In distributed database terminology, entropy refers to divergence between replicas.

Imagine three replicas:

```text
Replica A: User age = 20
Replica B: User age = 20
Replica C: User age = 18
```

The replicas do not contain equivalent information.

That difference is a consistency problem.

## 7.2 What is anti-entropy?

Anti-entropy refers to mechanisms that detect and reduce replica divergence.

ScyllaDB uses multiple mechanisms to help maintain replica consistency, including:

- Hinted handoff.
- Read repair.
- Repair.
- Repair-based node operations in supported configurations.

## 7.3 What is repair?

Repair is a process that compares data across replicas and synchronizes missing or outdated information.

It is necessary because temporary failures can prevent replicas from receiving every mutation.

### Simplified repair process

```text
Replica A
    |
    | Compare data
    v
Replica B
    |
    | Detect differences
    v
Synchronize required data
    |
    v
Replicas become consistent
```

ScyllaDB repair uses mechanisms such as hash comparisons and range-based data reconciliation.

You should not assume that repair simply copies every table from one node to another.

## 7.4 What is a Merkle tree?

A Merkle tree is a tree structure built from hashes of data.

A **hash** is a fixed-size value calculated from input data.

If the input changes, the resulting hash is expected to change.

Example:

```text
             Root Hash
             /       \
         Hash A     Hash B
         /   \       /   \
       H1    H2    H3    H4
```

Two replicas can compare hashes of data ranges.

If their hashes match, that range is likely equivalent.

If they differ, the system can investigate the corresponding ranges rather than blindly transferring everything.

This makes data comparison more efficient.

## 7.5 Why repair scheduling matters

Repair consumes resources:

- CPU.
- Disk I/O.
- Network bandwidth.
- Background processing capacity.

Running too much repair work simultaneously can interfere with application traffic.

Running too little repair work can allow inconsistencies to persist.

Production engineering must balance maintenance work and foreground application workload.

## 7.6 ScyllaDB Manager

ScyllaDB Manager is a companion service used to coordinate operational tasks such as:

- Repairs.
- Backups.
- Restore workflows.
- Task scheduling and tracking.

It can help automate maintenance across a cluster.

Do not confuse ScyllaDB Manager with the database server itself.

It manages operational workflows; it is not a replacement for the ScyllaDB cluster.

### Example operational workflow

```text
ScyllaDB Manager
    |
    ├── Schedule repair
    |
    ├── Track repair progress
    |
    ├── Schedule backup
    |
    └── Track backup status
```

### Practical rule

A successful database deployment is not complete until repair and backup procedures have been designed, configured, and tested.

---

# 🔧 8. Cluster Topology Operations

Clusters change over time.

You may need to:

- Add nodes.
- Remove nodes.
- Replace failed machines.
- Increase capacity.
- Rebuild a datacenter.
- Change infrastructure.

These are topology operations.

**Topology** means the arrangement of nodes, datacenters, racks, and their responsibilities within the cluster.

## 8.1 What is bootstrap?

Bootstrap is the process of introducing a new node into an existing cluster.

The cluster assigns the new node its share of data responsibility.

Example:

```text
Before:

Node 1 ───── Node 2 ───── Node 3


After adding Node 4:

Node 1 ───── Node 2
   \           /
    \         /
      Node 4
         |
      Node 3
```

The new node receives relevant data through the cluster's data redistribution process.

The cluster must ensure the new node is properly initialized and joined before it is considered a healthy member.

## 8.2 What is streaming?

Streaming is the transfer of database data between nodes.

It may occur during:

- Bootstrap.
- Rebuild.
- Replacement.
- Other topology operations.

For example, when a new node becomes responsible for a data range, existing nodes may transfer the relevant data.

Streaming consumes network, disk, and CPU resources.

A topology change during peak application traffic therefore needs careful planning.

## 8.3 What is decommission?

Decommission is the controlled process of removing a healthy node from the cluster.

The cluster redistributes the node's responsibilities to remaining nodes.

It is different from simply turning off the machine.

Never treat shutting down a node as equivalent to a safe decommission operation.

## 8.4 What is node replacement?

Sometimes a machine is damaged and must be replaced.

There are different replacement procedures depending on the failure and the state of the original node.

A replacement operation allows a new machine to take over the role of an existing node.

Do not improvise node identity, topology, or replacement configuration.

Follow the procedure matching the ScyllaDB version and actual failure scenario.

## 8.5 What is rebuild?

Rebuild is an operation that obtains the required data for a node from other replicas or datacenter sources.

It is useful in certain recovery and infrastructure-replacement situations.

The correct rebuild procedure depends on the topology and deployment.

## 8.6 What is cleanup?

Cleanup removes data that a node no longer owns after certain topology changes.

Why is this necessary?

Imagine a node originally stored data for ranges A, B, and C.

After the cluster is resized, it may own only A and B.

Data belonging exclusively to C may no longer be needed on that node.

Cleanup helps remove data that is no longer owned.

### Important warning

Node operations are not ordinary application commands.

They can move large amounts of data and affect cluster availability.

Before performing them:

1. Verify cluster health.
2. Confirm sufficient remaining capacity.
3. Confirm the relevant replicas are available.
4. Check ongoing repair and backup tasks.
5. Follow the version-specific operational procedure.
6. Monitor streaming, repair, and disk usage.
7. Verify the final topology.

ScyllaDB's newer documentation also describes Repair-Based Node Operations (RBNO), which can make supported topology operations more resumable and robust. Its availability and configuration depend on the release.

---

# ☸️ 9. Kubernetes Deployment

Let's move from individual servers to container orchestration.

## 9.1 What is Kubernetes?

Kubernetes is a platform for managing containerized applications across a group of machines.

A container packages an application and its required runtime dependencies.

Kubernetes helps manage:

- Deployment.
- Scheduling.
- Scaling.
- Restarting failed containers.
- Networking.
- Storage attachment.
- Configuration.

But Kubernetes does not automatically make every application production-ready.

A database has special requirements, particularly around persistent storage, networking, and node lifecycle.

## 9.2 Why run ScyllaDB on Kubernetes?

Kubernetes can automate much of the infrastructure lifecycle.

For example:

```text
Kubernetes Cluster
│
├── Worker Node 1
│   └── ScyllaDB Pod 1
│
├── Worker Node 2
│   └── ScyllaDB Pod 2
│
└── Worker Node 3
    └── ScyllaDB Pod 3
```

A **Pod** is the basic deployable unit in Kubernetes. It contains one or more containers sharing certain resources.

A ScyllaDB pod normally runs on a suitable Kubernetes worker node.

## 9.3 What is a StatefulSet?

A StatefulSet is a Kubernetes workload resource designed for applications that need stable identity and persistent storage.

Unlike ordinary interchangeable application replicas, database instances often need stable identities and storage relationships.

A StatefulSet can provide:

- Stable pod names.
- Stable network identities.
- Persistent volume claims.
- Ordered lifecycle operations.

A **PersistentVolume (PV)** represents storage made available to Kubernetes.

A **PersistentVolumeClaim (PVC)** is a request for storage by a workload.

Example:

```text
ScyllaDB Pod
    |
    v
PersistentVolumeClaim
    |
    v
PersistentVolume
    |
    v
Persistent Disk
```

A database pod restarting should not mean its persistent data disappears.

## 9.4 What is a Kubernetes Operator?

A Kubernetes Operator is a controller that automates the lifecycle of a particular application.

It combines Kubernetes APIs with application-specific operational knowledge.

ScyllaDB Operator helps manage tasks such as:

- Cluster deployment.
- Configuration.
- Scaling.
- Upgrades.
- Monitoring integration.
- Backup and repair integration.

You describe the desired state, and the Operator works to make the actual state match it.

### Desired state example

```text
I want:

3 ScyllaDB members
Persistent storage
Defined resources
Specified ScyllaDB version
Monitoring enabled
```

The Operator manages the corresponding Kubernetes resources and database operations according to its supported capabilities.

## 9.5 What is a Custom Resource Definition?

A **Custom Resource Definition (CRD)** extends the Kubernetes API with a new resource type.

For example, the ScyllaDB Operator provides a `ScyllaCluster` resource.

Instead of manually creating every Kubernetes object, you can define a ScyllaDB cluster through a custom resource.

Illustrative YAML:

```yaml
apiVersion: scylla.scylladb.com/v1
kind: ScyllaCluster
metadata:
  name: university-db
  namespace: database
spec:
  repository: scylladb/scylla
  version: "YOUR_SUPPORTED_VERSION"

  datacenter:
    name: dc1

    racks:
      - name: rack1
        members: 3
```

**Important:** This is an illustrative configuration shape, not a complete production deployment manifest. The supported API fields, resource requirements, storage configuration, scheduling, and version compatibility must be checked against the installed Operator release.

## 9.6 Production Kubernetes requirements

A production deployment needs more than a YAML file.

You must consider:

1. Dedicated worker nodes.
2. Appropriate CPU and memory.
3. Suitable persistent storage.
4. Node and rack placement.
5. Storage performance.
6. Pod scheduling.
7. Network configuration.
8. Monitoring.
9. Backups.
10. Recovery procedures.

### Why dedicated nodes?

ScyllaDB is sensitive to resource contention.

If unrelated applications compete with it for CPU, memory, disk, and network resources, database performance may become unpredictable.

Dedicated node pools help isolate database workloads.

## 9.7 Kubernetes commands

Inspect pods:

```bash
kubectl get pods -n database
```

Inspect the cluster resource:

```bash
kubectl get scyllaclusters -n database
```

Describe a pod:

```bash
kubectl describe pod POD_NAME -n database
```

Read logs:

```bash
kubectl logs POD_NAME -n database
```

Inspect persistent volume claims:

```bash
kubectl get pvc -n database
```

These commands inspect resources. They do not replace the Operator's database-aware operational procedures.

### Kubernetes lab

Your task:

- Deploy a development cluster.
- Inspect the ScyllaDB pods.
- Inspect the persistent storage.
- Check node placement.
- Examine logs.
- Understand how the Operator represents the desired cluster state.

Do not use a minimal development cluster as a production deployment template.

---

# 📊 10. Capacity Planning

One of the most important jobs of a production engineer is estimating how much infrastructure a system needs.

This is called capacity planning.

## 10.1 What is capacity planning?

Capacity planning estimates the resources required to handle expected workloads.

It considers:

- Data size.
- Growth rate.
- Requests per second.
- Read/write ratio.
- Replication factor.
- CPU.
- Memory.
- Disk.
- Network bandwidth.
- Maintenance overhead.

## 10.2 Estimate storage requirements

Suppose an application stores:

```text
Average logical data size: 100 GB
Replication Factor: 3
```

A simplified estimate of replicated data is:

```text
100 GB × 3 = 300 GB
```

But this is not the total disk requirement.

You must also consider:

- SSTable overhead.
- Compaction space.
- Commit logs.
- Snapshots.
- Temporary files.
- Operational headroom.
- Growth.
- Backup storage.

Never provision exactly the estimated logical data size.

## 10.3 What is headroom?

Headroom is spare capacity reserved for normal growth and unexpected work.

Suppose a system has 1 TB of usable storage and currently uses 700 GB.

Its unused capacity is 300 GB.

That spare capacity is its storage headroom.

A system with almost no headroom is at risk when:

- Data grows.
- Compaction needs temporary space.
- Backups are created.
- A node fails and data must be redistributed.

## 10.4 Estimate write throughput

Suppose:

```text
Incoming writes: 10,000 writes/second
Average logical record size: 1 KB
```

Simplified incoming logical data rate:

```text
10,000 × 1 KB
= 10,000 KB/second
≈ 10 MB/second
```

With RF = 3, the replicated write workload involves multiple replicas.

However, do not assume the physical disk write rate is exactly 30 MB/s.

Actual resource consumption depends on:

- Replication.
- Commit log behavior.
- MemTable flushing.
- Compaction.
- Compression.
- Network traffic.
- Data distribution.
- Workload characteristics.

This calculation is an initial estimate, not a production benchmark.

## 10.5 What is a workload?

A workload is the pattern of operations an application sends to the database.

A workload includes:

- Reads per second.
- Writes per second.
- Query types.
- Data sizes.
- Concurrency.
- Access patterns.
- Traffic bursts.
- Data retention.

Two applications with identical data sizes may require very different infrastructure because their workloads differ.

## 10.6 Capacity planning worksheet

For a hypothetical messaging application:

| Metric | Example estimate |
|---|---:|
| Registered users | 1 million |
| Daily active users | 100,000 |
| Average messages per active user/day | 30 |
| Daily messages | 3 million |
| Average stored message size | 1 KB |
| Logical daily message data | ~3 GB |
| Replication factor | 3 |
| Simplified replicated daily data | ~9 GB |

This estimate excludes metadata, indexes, overhead, compaction, and other application data.

### Engineering exercise

Estimate storage for a telemetry platform receiving 50,000 events per second, with an average event size of 500 bytes.

Calculate:

1. Logical data per second.
2. Logical data per day.
3. Replicated data per day for RF = 3.
4. Approximate storage for 30 days.

Then identify at least five reasons why your actual disk requirement will be higher.

---

# 📡 11. Monitoring Engineering

A production system must tell you what is happening inside it.

That is the job of monitoring.

## 11.1 What is monitoring?

Monitoring is the continuous collection and examination of system measurements.

Examples:

- CPU usage.
- Memory usage.
- Disk usage.
- Query latency.
- Request throughput.
- Error rates.
- Node availability.
- Pending compactions.
- Repair progress.

Without monitoring, you may discover problems only after users report them.

## 11.2 What is a metric?

A metric is a numerical measurement collected over time.

Examples:

```text
CPU usage = 75%

Disk usage = 68%

Requests per second = 8,000

P99 latency = 35 ms
```

A metric is useful because it helps you identify trends and abnormal behavior.

## 11.3 What is Prometheus?

Prometheus is an open-source monitoring and time-series data collection system.

A time series is a sequence of measurements associated with a metric and its labels over time.

Prometheus commonly collects metrics by scraping HTTP endpoints.

A simplified architecture:

```text
ScyllaDB
    |
    | Exposes metrics
    v
Prometheus
    |
    | Stores time-series measurements
    v
Grafana
    |
    v
Dashboards
```

## 11.4 What is Grafana?

Grafana is a platform for visualizing metrics through dashboards.

A dashboard can display:

- CPU usage over time.
- Disk utilization.
- Read/write throughput.
- Latency percentiles.
- Node health.
- Network activity.

A dashboard is useful only when the displayed measurements answer meaningful operational questions.

A beautiful dashboard with no actionable signals is just expensive wallpaper. 😭

## 11.5 Important ScyllaDB metrics

### CPU utilization

Measures CPU usage.

High CPU usage can indicate:

- Increased traffic.
- Expensive queries.
- Compaction pressure.
- Resource contention.

### Disk utilization

Measures how much storage is occupied.

Monitor both total usage and growth rate.

### Read latency

Measures how long read requests take.

### Write latency

Measures how long write requests take.

### Throughput

Measures the amount of work completed per unit of time.

Examples:

- Reads per second.
- Writes per second.
- Bytes transferred per second.

### Pending compactions

Shows work waiting for compaction.

A growing backlog may indicate insufficient compaction capacity or increased write pressure.

### Dropped or timed-out requests

These indicate operations that did not complete successfully within their expected conditions.

They require investigation; do not assume every timeout is a database defect.

## 11.6 What is a percentile?

A percentile describes a position within a distribution of values.

Suppose 1,000 requests have different response times.

- P50: half the requests completed at or below this value.
- P95: 95% completed at or below this value.
- P99: 99% completed at or below this value.

Why is P99 important?

Because averages can hide slow requests.

Example:

```text
Most requests: 5 ms

A few requests: 800 ms

Average: May still appear acceptable
P99: Reveals the slow tail
```

Production systems must monitor tail latency, not only average latency.

## 11.7 Example monitoring questions

A useful dashboard should help answer:

1. Are all nodes healthy?
2. Is disk capacity approaching a limit?
3. Is latency increasing?
4. Is throughput unusually high or low?
5. Are compactions falling behind?
6. Are repairs running?
7. Are errors increasing?
8. Is one node behaving differently from the others?

### Practical lab

Set up ScyllaDB monitoring using a supported deployment method.

Explore:

- Node-level metrics.
- Cluster-level dashboards.
- Read/write latency.
- CPU and disk usage.
- Compaction activity.
- Repair activity.

Do not copy alert thresholds blindly. Establish thresholds from your workload, historical baseline, and service objectives.

---

# 🔍 12. Observability: Logs, Traces, and Alerts

Monitoring tells you that something is wrong.

Observability helps you understand why.

## 12.1 What is observability?

Observability is the ability to understand a system's internal behavior from the information it exposes.

Three common pillars are:

1. Metrics.
2. Logs.
3. Traces.

They answer different questions.

| Signal | Question |
|---|---|
| Metrics | What is happening? |
| Logs | What events occurred? |
| Traces | Where did a request spend its time? |

## 12.2 What are logs?

Logs are timestamped records of events.

Example:

```text
2026-12-21 10:15:00 INFO Node started

2026-12-21 10:16:20 WARN Slow query detected

2026-12-21 10:17:05 ERROR Connection timeout
```

Logs can help identify:

- Startup problems.
- Configuration mistakes.
- Network failures.
- Authentication failures.
- Database errors.
- Unexpected restarts.

Logs should be collected, retained, and protected appropriately.

Avoid logging credentials, tokens, private user information, or sensitive query values.

## 12.3 What is distributed tracing?

Distributed tracing follows a request across multiple services.

Suppose a user opens a message conversation.

```text
Frontend
   |
   v
API Gateway
   |
   v
Authentication Service
   |
   v
Conversation Service
   |
   v
ScyllaDB
```

A trace helps you understand how long each stage takes.

A **span** is one timed operation within a trace.

Example:

```text
Total request: 120 ms

Authentication: 10 ms
Conversation service: 15 ms
ScyllaDB query: 80 ms
Network/other: 15 ms
```

This indicates that the database query deserves investigation.

## 12.4 What is an alert?

An alert notifies an operator when a defined condition requires attention.

Examples:

- A node becomes unavailable.
- Disk usage crosses a critical threshold.
- P99 latency rises significantly.
- Backup fails.
- Repair has not completed within its expected window.

A useful alert must have:

- A clear condition.
- A severity.
- A responsible team.
- A diagnostic link.
- An expected action.

### Alert fatigue

Alert fatigue occurs when operators receive so many noisy or unhelpful alerts that they begin ignoring them.

Do not alert on every tiny fluctuation.

Alert on conditions that matter.

---

# 🚦 13. Workload Isolation and Prioritization

A production database may serve multiple types of traffic.

For example:

```text
Application traffic:
- User messages
- Login sessions
- Notifications

Background traffic:
- Analytics
- Reports
- Data processing
```

These workloads have different latency requirements.

## 13.1 What is OLTP?

OLTP stands for **Online Transaction Processing**.

It refers to workloads that handle many small operational requests.

Examples:

- Login requests.
- Message retrieval.
- User profile updates.
- Session lookups.

OLTP applications usually care about predictable low latency.

## 13.2 What is OLAP?

OLAP stands for **Online Analytical Processing**.

It refers to analytical workloads that process larger amounts of data to generate reports or insights.

Examples:

- Historical usage analysis.
- Aggregated statistics.
- Business reports.

Analytical queries may take longer than ordinary user-facing requests.

## 13.3 What is workload prioritization?

Workload prioritization allows different classes of database work to receive different service priorities.

ScyllaDB provides workload prioritization capabilities through service levels and related configuration.

The purpose is to prevent less latency-sensitive work from unnecessarily interfering with important application traffic.

Conceptual example:

```text
Database
│
├── Critical OLTP workload
│   └── Higher priority
│
├── Standard application workload
│   └── Normal priority
│
└── Background workload
    └── Lower priority
```

The actual configuration and supported service-level options depend on the ScyllaDB release.

## 13.4 What is noisy-neighbor interference?

A noisy neighbor is a workload that consumes shared resources and negatively affects another workload.

Example:

A background analytics job suddenly consumes significant database resources.

Your messaging application's latency increases.

Workload isolation and prioritization can help manage this problem.

However, prioritization cannot create additional hardware capacity.

If the entire cluster is overloaded, capacity and query optimization are still required.

---

# 💾 14. Backup Engineering

Now let's protect our data.

A database that has no reliable backup strategy is not production-ready.

## 14.1 What is a backup?

A backup is a recoverable copy of data stored separately from the primary database environment.

Backups protect against:

- Accidental deletion.
- Data corruption.
- Infrastructure loss.
- Operational mistakes.
- Certain security incidents.
- Disaster scenarios.

Replication is not a backup.

Why?

If an application accidentally deletes important data, the deletion may propagate to replicas.

Replication protects against certain infrastructure failures. Backups protect against a different class of failures.

## 14.2 What is a snapshot?

A snapshot is a point-in-time representation of database SSTable files.

ScyllaDB supports snapshot operations through its administration tools.

A simplified example:

```bash
nodetool snapshot
```

A snapshot is not automatically an off-site backup.

It may reside on the same machine or storage system as the database.

If that infrastructure is destroyed, the snapshot may be lost too.

## 14.3 What is an off-site backup?

An off-site backup is stored in a separate infrastructure location.

Examples:

- S3-compatible object storage.
- Google Cloud Storage.
- Another independent storage environment.

The objective is to protect data even when the primary database infrastructure becomes unavailable.

## 14.4 Full vs incremental backup

**Full backup:** A complete backup of the selected data.

**Incremental backup:** A backup containing changes since an earlier backup, according to the backup mechanism.

Incremental backups can reduce repeated transfer and storage, but they introduce dependency and recovery complexity.

Check the exact support and current recommendations for your ScyllaDB release. Older incremental backup workflows may be deprecated in favor of newer native backup approaches.

## 14.5 ScyllaDB Manager and backup

ScyllaDB Manager can coordinate backup tasks across a cluster.

A simplified workflow:

```text
ScyllaDB Cluster
       |
       v
Create snapshots
       |
       v
Collect SSTable files
       |
       v
Transfer to object storage
       |
       v
Verify backup task
```

A backup task reporting success is useful, but it does not prove that the organization can successfully restore the data.

That is why restore testing is essential.

## 14.6 Backup retention

Retention means how long backups are kept.

Example policy:

```text
Hourly backups: Keep 24 hours
Daily backups: Keep 30 days
Monthly backups: Keep 12 months
```

This is only an example policy, not a universal recommendation.

Retention depends on:

- Legal requirements.
- Business requirements.
- Storage cost.
- Recovery objectives.
- Data sensitivity.

### Backup checklist

- [ ] Backups cover all required keyspaces and tables.
- [ ] Backups are stored outside the primary failure domain.
- [ ] Backup encryption is configured where required.
- [ ] Access to backup storage is restricted.
- [ ] Retention policies are defined.
- [ ] Backup completion is monitored.
- [ ] Restore procedures are documented.
- [ ] Restore tests are performed regularly.

---

# ♻️ 15. Restore Engineering

A backup that cannot be restored is just a collection of files.

Let's learn recovery.

## 15.1 What is restore?

Restore is the process of recovering database data from a backup.

Example:

```text
Backup Storage
      |
      v
Retrieve backup files
      |
      v
Prepare restore environment
      |
      v
Restore schema and data
      |
      v
Validate recovered data
      |
      v
Application reconnects
```

## 15.2 Why schema matters

A database schema defines structures such as:

- Keyspaces.
- Tables.
- Columns.
- Primary keys.
- Data types.
- Indexes.

A restore process may require schema restoration before table data can be restored.

You must understand the backup format and restore procedure for your specific backup type.

## 15.3 What is recovery validation?

After restoring, do not immediately declare victory.

Validate:

1. The expected keyspaces exist.
2. The expected tables exist.
3. Required records are present.
4. Important queries work.
5. Application permissions are correct.
6. Data integrity checks pass.
7. Replicas and cluster health are acceptable.

### Restore drill

A restore drill is a planned exercise in which you recover data in a controlled environment.

Why perform one?

Because recovery procedures that have never been tested are assumptions.

A restore drill turns assumptions into evidence.

### Important version consideration

ScyllaDB restore compatibility depends on the backup type and source/destination versions.

Do not assume every backup can be restored into every ScyllaDB version or topology. Check the current restore compatibility documentation before starting.

---

# 🌪️ 16. Disaster Recovery

Backup is one part of disaster recovery.

Disaster recovery is the broader strategy for restoring service after a serious failure.

## 16.1 What is a disaster?

A disaster is an event that causes major disruption or loss of a system.

Examples:

- Entire datacenter outage.
- Cloud region failure.
- Destructive security incident.
- Large-scale infrastructure damage.
- Severe data corruption.

## 16.2 What is RPO?

RPO stands for **Recovery Point Objective**.

It describes the maximum acceptable amount of data loss measured in time.

Example:

```text
RPO = 15 minutes
```

This means the organization aims to recover to a point no more than 15 minutes before the incident.

It does not automatically mean every system can meet this target.

The backup frequency, replication design, and recovery mechanism must support it.

## 16.3 What is RTO?

RTO stands for **Recovery Time Objective**.

It describes the maximum acceptable time to restore a service after disruption.

Example:

```text
RTO = 60 minutes
```

The organization aims to restore the service within one hour.

## 16.4 RPO vs RTO

| Term | Main question |
|---|---|
| RPO | How much data loss can we tolerate? |
| RTO | How long can the service remain unavailable? |

### Visual example

```text
             INCIDENT
                |
                v
Timeline:

10:00 -------- 10:15 -------- 10:30 -------- 11:00
  |               |              |              |
Last backup    Incident      Recovery work    Service up
```

If the last recoverable point is 10:00 and the incident occurs at 10:15, the potential data-loss window is 15 minutes.

If the service becomes available at 11:00, recovery took 45 minutes.

This example assumes the backup and recovery points are actually usable.

## 16.5 Multi-datacenter recovery

A multi-datacenter deployment can improve resilience against certain regional or infrastructure failures.

Example:

```text
             Application
                  |
          ┌───────┴───────┐
          |               |
          v               v
     Datacenter A    Datacenter B
          |               |
      ScyllaDB         ScyllaDB
       Cluster          Cluster
```

But a second datacenter introduces additional engineering challenges:

- Replication configuration.
- Network latency.
- Data-center failure handling.
- Consistency-level selection.
- Capacity planning.
- Backup independence.
- Application routing.

Do not assume that two datacenters automatically provide a complete disaster recovery solution.

A failover strategy must be designed and tested.

---

# 🔐 17. Database Security

A production database may contain user information, application records, messages, and other sensitive data.

Security is not optional.

## 17.1 What is authentication?

Authentication answers:

> Who are you?

Examples:

- Username and password.
- Certificate-based identity.
- Other supported identity mechanisms.

A database should not allow arbitrary anonymous access to sensitive production data.

## 17.2 What is authorization?

Authorization answers:

> What are you allowed to do?

For example:

```text
Application User:
- Read messages
- Insert messages
- Cannot modify database roles

Database Administrator:
- Manage schema
- Manage users
- Perform administrative operations
```

Authentication identifies the user.

Authorization determines their permissions.

## 17.3 What is RBAC?

RBAC stands for **Role-Based Access Control**.

It assigns permissions to roles, then assigns users to those roles.

Example:

```text
Role: application_reader
    |
    ├── SELECT permission
    └── Assigned to service account

Role: application_writer
    |
    ├── SELECT permission
    ├── INSERT permission
    └── UPDATE permission

Role: database_admin
    |
    └── Administrative permissions
```

This is safer than giving every application account unrestricted administrator access.

## 17.4 Principle of least privilege

The principle of least privilege means giving each account only the permissions required to perform its job.

Example:

A notification service may only need to read notification records and update delivery status.

It does not need permission to create keyspaces or manage cluster users.

## 17.5 Database service accounts

A service account is an identity used by an application or automated process.

Production systems should use separate accounts for different services where practical.

Example:

```text
messaging-api
notification-worker
analytics-worker
backup-service
database-admin
```

This makes access control and auditing more precise.

## 17.6 Secret management

A secret is sensitive information such as:

- Database passwords.
- API tokens.
- Private keys.
- Certificates.

Do not store secrets directly in:

- Public GitHub repositories.
- Frontend source code.
- Docker images.
- Plain-text configuration committed to version control.

Use an appropriate secret-management solution.

For local development, environment variables may be sufficient.

For production, use managed secret storage and restricted access.

---

# 🔒 18. Encryption Engineering

Authentication controls who can connect.

Encryption protects data from being read by unauthorized parties in certain threat scenarios.

Two major categories are important.

## 18.1 Encryption in transit

Encryption in transit protects information while it travels across a network.

For example:

```text
Application
    |
    | Encrypted connection
    v
ScyllaDB
```

TLS (Transport Layer Security) is commonly used for this purpose.

TLS helps protect against:

- Network eavesdropping.
- Unauthorized modification in transit.
- Certain impersonation attacks when certificates are validated correctly.

## 18.2 Certificates

A digital certificate helps establish the identity of an endpoint.

Certificates are issued and signed through a trust system.

A typical TLS setup includes:

- Server certificate.
- Private key.
- Trusted certificate authority (CA).
- Client trust configuration.

A private key must remain secret.

Never commit it to GitHub.

## 18.3 Encryption at rest

Encryption at rest protects stored data on persistent storage.

Example:

```text
Database Data
      |
      v
Encrypted storage
      |
      v
Physical disk
```

The exact mechanism may be provided by ScyllaDB capabilities, the operating system, storage infrastructure, or cloud platform.

Encryption at rest does not eliminate the need for access control.

If an authorized application can read the data, it can still receive plaintext through its permitted access path.

## 18.4 Security checklist

- [ ] Authentication enabled.
- [ ] Role-based access configured.
- [ ] Application accounts have limited permissions.
- [ ] TLS configured where required.
- [ ] Certificates validated.
- [ ] Private keys protected.
- [ ] Backup storage protected.
- [ ] Secrets are not committed to Git.
- [ ] Administrative access restricted.
- [ ] Security events monitored.
- [ ] Access reviewed periodically.

---

# 🚀 19. Upgrade Engineering

Software versions evolve.

ScyllaDB releases may contain:

- Bug fixes.
- Performance improvements.
- Security fixes.
- New capabilities.
- Compatibility changes.
- Deprecated features.

A production cluster must be upgraded carefully.

## 19.1 What is a database upgrade?

An upgrade changes the ScyllaDB software version used by a deployment.

Example:

```text
Old version: Version A

New version: Version B
```

The goal is to introduce the new version without unnecessary downtime or data loss.

## 19.2 What is a rolling upgrade?

A rolling upgrade updates nodes one at a time or in a controlled sequence rather than restarting the entire cluster simultaneously.

Conceptual workflow:

```text
Node 1 → Upgrade → Verify

Node 2 → Upgrade → Verify

Node 3 → Upgrade → Verify
```

The cluster must remain within supported compatibility and availability conditions throughout the operation.

Never assume every version combination supports the same rolling-upgrade path.

## 19.3 Upgrade pre-checks

Before upgrading:

1. Read the release notes.
2. Check supported upgrade paths.
3. Check driver compatibility.
4. Check configuration changes.
5. Review deprecated features.
6. Verify cluster health.
7. Verify replication and consistency requirements.
8. Verify backup availability.
9. Test the upgrade in a non-production environment.
10. Prepare rollback or recovery procedures.

## 19.4 What is a canary deployment?

A canary deployment introduces a change to a small portion of the system first.

The team observes its behavior before expanding the rollout.

For database upgrades, the exact canary approach depends on what the supported upgrade procedure allows.

Do not invent an unsupported mixed-version topology just to imitate an application canary deployment.

## 19.5 What is rollback?

Rollback means returning to an earlier version or configuration after a change causes problems.

Database rollback is more complicated than application rollback.

A newer database version may have changed persisted data formats, metadata, or schema behavior.

Therefore:

- Check whether downgrade is supported.
- Do not assume an older binary can safely read newer data.
- Preserve a tested recovery path.
- Use backups when required by the upgrade plan.

---

# 🧬 20. Production Schema Migrations

Database schemas change as applications evolve.

For example, a messaging application initially stores:

```sql
CREATE TABLE messages (
    message_id uuid PRIMARY KEY,
    body text
);
```

Later, you want to store a message timestamp.

```sql
CREATE TABLE messages (
    message_id uuid PRIMARY KEY,
    body text,
    created_at timestamp
);
```

But changing a production schema requires more thought than changing a local development database.

## 20.1 What is a migration?

A migration is a controlled change to the database schema or data.

Examples:

- Adding a table.
- Adding a column.
- Changing a data model.
- Creating a new access-pattern table.
- Backfilling historical data.

## 20.2 What is backward compatibility?

Backward compatibility means a newer or older component can continue working with the system within a defined compatibility range.

Imagine:

```text
Old application → Existing schema

New application → Expanded schema
```

A safe migration should avoid breaking the old application while the new version is being deployed.

## 20.3 Expand-and-contract pattern

This is a useful approach for changing schemas safely.

### Phase 1: Expand

Add the new structure without removing the old one.

```text
Old column
New column
```

### Phase 2: Migrate

Update the application to write or read the new structure.

Backfill existing data if required.

### Phase 3: Verify

Confirm that the new structure contains correct data and all application instances use it correctly.

### Phase 4: Contract

Remove the old structure only when no running application depends on it and the removal is supported.

Diagram:

```text
Old schema
    |
    v
Add new schema
    |
    v
Application supports both
    |
    v
Backfill and verify
    |
    v
Application uses new schema
    |
    v
Remove old schema when safe
```

## 20.4 Why ScyllaDB migrations need special care

ScyllaDB data models are often designed around query patterns.

A new access pattern may require a new table rather than simply adding one column to an existing table.

For example:

A messaging application may need:

```text
messages_by_conversation
messages_by_user
messages_by_time
```

Each table serves a different query pattern.

Maintaining multiple representations requires application-level consistency planning.

A migration must account for writes, historical backfill, duplicate data, and retry behavior.

---

# 🤖 21. CI/CD and Infrastructure Automation

Let's connect database operations to modern software delivery.

## 21.1 What is CI?

CI stands for **Continuous Integration**.

It is the practice of automatically validating code changes through processes such as:

- Tests.
- Static analysis.
- Linting.
- Build verification.
- Compatibility checks.

Example:

```text
Developer pushes code
        |
        v
GitHub Actions
        |
        v
Run automated tests
        |
        v
Build application
        |
        v
Report result
```

## 21.2 What is CD?

CD can mean Continuous Delivery or Continuous Deployment.

**Continuous Delivery** keeps changes ready for controlled release.

**Continuous Deployment** automatically releases changes when the required checks pass.

For database-backed applications, deployment pipelines should consider schema compatibility.

A successful application build does not prove that a database migration is safe.

## 21.3 What is Infrastructure as Code?

Infrastructure as Code (IaC) means defining infrastructure using version-controlled configuration files.

Instead of manually creating every server, network, or deployment resource, you describe the desired infrastructure in code.

Examples of IaC tools include Terraform and other infrastructure provisioning systems.

Benefits:

- Reproducible infrastructure.
- Reviewable changes.
- Automated deployment.
- Reduced manual configuration errors.
- Easier environment recreation.

## 21.4 What is GitOps?

GitOps is an operational model in which Git repositories hold the desired configuration of a system.

A controller continuously compares the actual environment with the desired configuration and reconciles differences.

Example:

```text
Git Repository
     |
     v
Desired cluster configuration
     |
     v
GitOps Controller
     |
     v
Kubernetes API
     |
     v
Actual cluster state
```

GitOps is especially useful for managing Kubernetes-based deployments.

However, database topology operations still need database-aware procedures and safety checks.

## 21.5 Example CI pipeline

```text
Pull Request
    |
    v
Lint Python code
    |
    v
Run unit tests
    |
    v
Start test database
    |
    v
Run integration tests
    |
    v
Validate migrations
    |
    v
Build application
    |
    v
Deploy to staging
    |
    v
Manual production approval
```

### Important production principle

Do not automatically apply destructive database migrations to production merely because a CI pipeline passed.

Use controlled approvals, compatibility checks, backups where appropriate, and tested migration procedures.

---

# 🎯 22. Reliability Engineering: SLI, SLO, SLA

A production service needs measurable reliability objectives.

Let's understand three important terms.

## 22.1 What is an SLI?

SLI stands for **Service Level Indicator**.

It is a measurement of service performance or reliability.

Examples:

- Successful request percentage.
- P99 latency.
- Availability.
- Error rate.

Example:

```text
Successful requests: 999,000
Total requests: 1,000,000

Success rate = 99.9%
```

## 22.2 What is an SLO?

SLO stands for **Service Level Objective**.

It is a target set for an SLI.

Example:

```text
SLO:
99.9% of valid requests should succeed
over a defined measurement window.
```

The measurement window matters. An SLO must define exactly how it is calculated.

## 22.3 What is an SLA?

SLA stands for **Service Level Agreement**.

It is a formal agreement between a service provider and a customer.

It may define:

- Availability commitments.
- Measurement rules.
- Support commitments.
- Service credits.
- Exclusions.

An SLA may have legal or contractual consequences.

## 22.4 SLI vs SLO vs SLA

| Term | Meaning |
|---|---|
| SLI | What we measure |
| SLO | What target we aim for |
| SLA | What we formally promise |

## 22.5 What is an error budget?

An error budget is the amount of unreliability allowed by an SLO.

Suppose:

```text
Availability SLO = 99.9%
```

That allows 0.1% unavailability over the defined window.

The exact allowed downtime depends on the measurement period.

For a 30-day month:

```text
30 days × 24 hours × 60 minutes
= 43,200 minutes

0.1% × 43,200
= 43.2 minutes
```

The approximate monthly error budget is 43.2 minutes.

This helps teams balance reliability work and release velocity.

---

# 🧯 23. Incident Management

A production incident is an event that disrupts or threatens the expected operation of a service.

Examples:

- Database cluster becomes unavailable.
- Query latency increases significantly.
- Backups stop completing.
- Disk capacity approaches exhaustion.
- Authentication stops working.

## 23.1 What is an incident response?

Incident response is the organized process of detecting, investigating, containing, resolving, and learning from an incident.

A typical process:

```text
Detection
    |
    v
Triage
    |
    v
Investigation
    |
    v
Mitigation
    |
    v
Recovery
    |
    v
Post-incident review
```

## 23.2 What is triage?

Triage is the initial assessment of an incident.

It helps determine:

- How severe is the issue?
- Which services are affected?
- Is data at risk?
- Is the entire cluster affected?
- Is the issue limited to one node?
- What is the safest immediate action?

## 23.3 What is mitigation?

Mitigation reduces the impact of a problem.

For example:

If a background job is overwhelming the database, temporarily pausing that job may reduce pressure while the root cause is investigated.

Mitigation is not necessarily a permanent fix.

## 23.4 What is a root cause?

A root cause is the underlying reason an incident occurred.

Example:

```text
Observed symptom:
P99 latency increased.

Immediate cause:
Disk I/O contention.

Underlying cause:
A large maintenance workload overlapped with peak traffic.

Contributing issue:
No alert existed for the relevant backlog.
```

Good incident reviews investigate contributing factors rather than blaming an individual.

## 23.5 What is a runbook?

A runbook is a documented operational procedure for handling a specific situation.

Example:

**Runbook: Database node unavailable**

1. Check cluster health.
2. Confirm whether the node is unreachable.
3. Inspect infrastructure and network health.
4. Determine whether the required consistency levels remain satisfiable.
5. Check disk and process status.
6. Follow the documented recovery procedure.
7. Verify cluster health after recovery.
8. Confirm whether repair or other maintenance is required.

A runbook should contain version-specific commands, decision points, expected outputs, and escalation instructions.

Never blindly execute a command from a generic runbook against an unknown failure state.

---

# ⚡ 24. Production Performance Engineering

Let's investigate how engineers diagnose performance problems.

## 24.1 What is latency?

Latency is the time taken to complete an operation.

Example:

```text
Request starts: 10:00:00.000
Response arrives: 10:00:00.020

Latency = 20 ms
```

Low latency is important for interactive applications.

## 24.2 What is throughput?

Throughput is the amount of work completed per unit of time.

Examples:

- 5,000 reads per second.
- 2,000 writes per second.
- 100 MB transferred per second.

Latency and throughput are related but different.

A system can have high throughput while some requests experience high latency.

## 24.3 What is tail latency?

Tail latency describes the slower portion of the latency distribution.

P99 latency is one common way to measure it.

Example:

```text
P50 = 4 ms
P95 = 15 ms
P99 = 80 ms
```

Most requests are fast, but the slowest 1% take much longer.

This can seriously affect user experience.

## 24.4 What is backpressure?

Backpressure is a mechanism for preventing an overloaded component from receiving more work than it can process.

Imagine a kitchen receiving 1,000 orders while it can prepare only 100 at a time.

Without a queue or admission control, the kitchen becomes overwhelmed.

Backpressure helps control the incoming workload.

In database-backed applications, useful mechanisms include:

- Bounded queues.
- Request limits.
- Concurrency limits.
- Timeouts.
- Load shedding.
- Retry controls.

## 24.5 What is load shedding?

Load shedding means intentionally rejecting or dropping lower-priority work when a system is overloaded.

It sounds harsh, but controlled rejection may be better than allowing every request to become extremely slow.

Example:

A messaging service may preserve critical message operations while temporarily rejecting optional analytics requests.

## 24.6 What is retry amplification?

Retry amplification occurs when failing requests are repeatedly retried, increasing load on an already struggling system.

Example:

```text
1,000 requests
    |
    v
All time out
    |
    v
All retry immediately
    |
    v
2,000 requests
    |
    v
More overload
```

Retries can make an incident worse.

Use:

- Bounded retries.
- Exponential backoff.
- Random jitter.
- Request deadlines.
- Idempotency where applicable.

**Exponential backoff** increases the delay between successive retries.

**Jitter** adds randomness to retry timing so many clients do not retry simultaneously.

## 24.7 What is benchmarking?

Benchmarking measures system performance under a defined workload.

A useful benchmark must describe:

- Hardware.
- Software version.
- Data model.
- Dataset size.
- Replication factor.
- Consistency level.
- Read/write ratio.
- Concurrency.
- Request distribution.
- Warm-up period.
- Test duration.

A benchmark without workload details is difficult to interpret.

### Performance investigation workflow

```text
Observe problem
      |
      v
Check latency percentiles
      |
      v
Check CPU / memory / disk / network
      |
      v
Inspect query patterns
      |
      v
Check compaction and repair activity
      |
      v
Identify bottleneck
      |
      v
Change one variable
      |
      v
Benchmark again
```

Do not change ten settings simultaneously. You will not know which change caused the result.

---

# 💰 25. Cost Optimization

Production engineering is not only about making systems fast.

It is also about making them economically sustainable.

## 25.1 What is infrastructure cost?

Infrastructure cost includes:

- Compute instances.
- Storage.
- Network transfer.
- Backups.
- Monitoring.
- Managed services.
- Operational labor.

## 25.2 Cost per operation

A useful metric is cost per unit of useful work.

For example:

```text
Monthly infrastructure cost: ₹100,000

Successful requests: 100 million

Cost per million requests:
₹1,000
```

This simplified calculation excludes many business considerations, but it illustrates the concept.

## 25.3 Common optimization opportunities

- Improve data modeling.
- Avoid expensive filtering.
- Reduce unnecessary duplicated work.
- Use suitable compaction strategies.
- Remove obsolete data safely.
- Plan retention.
- Right-size infrastructure.
- Avoid excessive replication where it is not required.
- Optimize backup retention.
- Reduce unnecessary cross-region traffic.

## 25.4 Do not optimize blindly

A smaller cluster is not automatically cheaper if it creates:

- Higher latency.
- More failures.
- Longer recovery.
- Increased engineering effort.
- Lost customer activity.

The objective is to optimize total cost while meeting reliability and performance requirements.

---

# 🧪 26. Production Capstone Project

Now let's build an industry-style project.

# 🏫 Real-Time University Communication Platform

Imagine building a platform used by a university.

It supports:

- User accounts.
- Conversations.
- Messages.
- Notifications.
- User sessions.
- Activity tracking.
- Real-time message delivery.

The platform must handle growth and survive infrastructure failures.

## 26.1 High-level architecture

```text
                       🌍 USERS
                          |
                          v
                  ┌───────────────┐
                  │ Load Balancer │
                  └───────────────┘
                          |
                          v
                  ┌───────────────┐
                  │ FastAPI       │
                  │ Application  │
                  └───────────────┘
                          |
             ┌────────────┼────────────┐
             |            |            |
             v            v            v
       User Service  Message Service  Notification
             |            |            |
             └────────────┼────────────┘
                          |
                          v
                  ┌───────────────┐
                  │ ScyllaDB      │
                  │ Cluster       │
                  └───────────────┘
                    |     |     |
                    v     v     v
                  Node 1 Node 2 Node 3

                          |
                          v
                  ┌───────────────┐
                  │ Monitoring    │
                  │ Prometheus    │
                  │ Grafana       │
                  └───────────────┘

                          |
                          v
                  ┌───────────────┐
                  │ Backup        │
                  │ Object Store  │
                  └───────────────┘
```

## 26.2 Technology stack

| Component | Technology |
|---|---|
| Backend | FastAPI |
| Database | ScyllaDB |
| Database language | CQL |
| Driver | Python ScyllaDB-compatible driver |
| Deployment | Docker / Kubernetes |
| Monitoring | Prometheus |
| Dashboards | Grafana |
| Version control | Git |
| CI/CD | GitHub Actions |
| Backup storage | S3-compatible storage |

## 26.3 Functional requirements

The application must support:

1. User registration.
2. Login and session management.
3. Conversation creation.
4. Message sending.
5. Message history retrieval.
6. Notifications.
7. Message pagination.
8. User activity tracking.

## 26.4 Non-functional requirements

A non-functional requirement describes how well a system should operate rather than what feature it provides.

Examples:

- Availability.
- Performance.
- Security.
- Scalability.
- Recoverability.
- Maintainability.

For this project:

- Database credentials must be protected.
- Queries must follow designed access patterns.
- Data must be replicated.
- Monitoring must be enabled.
- Backups must be tested.
- Failure scenarios must be documented.
- Application requests must use bounded timeouts.

## 26.5 Suggested project structure

```text
university-platform/
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── core/
│   │   ├── models/
│   │   ├── repositories/
│   │   ├── services/
│   │   └── main.py
│   │
│   ├── tests/
│   └── requirements.txt
│
├── database/
│   ├── schema/
│   ├── migrations/
│   └── seed/
│
├── infrastructure/
│   ├── docker/
│   ├── kubernetes/
│   └── monitoring/
│
├── operations/
│   ├── runbooks/
│   ├── backup/
│   ├── recovery/
│   └── upgrade/
│
├── .github/
│   └── workflows/
│
└── README.md
```

## 26.6 Production engineering tasks

### Task A — Cluster setup

- Deploy a multi-node development cluster.
- Inspect node health.
- Understand node and shard distribution.
- Configure replication.

### Task B — Consistency

- Test different consistency levels.
- Simulate an unavailable node in a safe environment.
- Observe successful and unsuccessful operations.
- Document the behavior.

### Task C — Monitoring

- Configure Prometheus.
- Configure Grafana.
- Track CPU, disk, throughput, and latency.
- Create meaningful alerts.

### Task D — Backup

- Create a backup.
- Store it outside the primary cluster.
- Verify backup completion.
- Document retention.

### Task E — Restore

- Restore into a separate test environment.
- Validate schema and data.
- Measure recovery time.
- Record any recovery gaps.

### Task F — Security

- Configure application roles.
- Restrict database permissions.
- Configure TLS where required.
- Remove secrets from source code.

### Task G — Failure testing

- Simulate a node failure.
- Observe cluster health.
- Verify application behavior.
- Restore normal operation.
- Document recovery.

### Task H — Upgrade planning

- Select a supported upgrade path.
- Review release notes.
- Test in a staging environment.
- Document pre-checks and post-checks.

## 26.7 Final capstone acceptance criteria

Your project is complete only when:

- [ ] Database architecture is documented.
- [ ] Cluster topology is documented.
- [ ] Replication is configured.
- [ ] Consistency levels are justified.
- [ ] Application queries are tested.
- [ ] Monitoring dashboards exist.
- [ ] Alerts have clear actions.
- [ ] Backups are stored independently.
- [ ] A restore test has succeeded.
- [ ] Database accounts use least privilege.
- [ ] Network security is configured.
- [ ] Failure scenarios are documented.
- [ ] Upgrade procedures are documented.
- [ ] CI tests run automatically.
- [ ] A production runbook exists.

A project that only connects FastAPI to ScyllaDB is a database integration project.

A project that can monitor, recover, secure, and maintain its database is approaching production engineering.

That's the difference we're aiming for. ❤️

---

# 🧠 27. Engineering Challenges

Try solving these without immediately looking at the answers.

## Challenge 1 — Replica availability

Your cluster has RF = 3.

One node becomes unavailable.

- How many replicas remain?
- Can QUORUM still be satisfied?
- Can ALL be satisfied?

## Challenge 2 — Storage planning

Your application stores 200 GB of logical data.

RF = 3.

- Calculate simplified replicated data.
- Explain why the physical storage requirement will be higher.

## Challenge 3 — Incident investigation

P99 latency suddenly increases.

CPU is normal, but disk utilization is high.

List five things you would investigate.

## Challenge 4 — Disaster recovery

Your organization requires:

```text
RPO = 10 minutes
RTO = 45 minutes
```

Explain what backup, replication, monitoring, and recovery capabilities must exist to make these targets realistic.

## Challenge 5 — Security

Your application has three services:

- Messaging API.
- Notification worker.
- Analytics worker.

Explain why giving all three database administrator permissions is poor security design.

## Challenge 6 — Upgrade

A new ScyllaDB version is available.

Explain the steps you would take before upgrading a production cluster.

## Challenge 7 — Kubernetes

A ScyllaDB pod restarts.

What information would you inspect before deciding whether the issue is caused by:

- Kubernetes scheduling.
- Persistent storage.
- CPU or memory pressure.
- ScyllaDB itself.

## Challenge 8 — Backup validation

A backup task reports success.

Why is that insufficient proof that your disaster recovery strategy works?

---

# 🎤 28. Production Engineering Interview Questions

## Cluster Architecture

1. What is a ScyllaDB node?
2. What is a cluster?
3. What is a shard?
4. Explain shard-per-core architecture.
5. What is a coordinator?
6. What is horizontal scaling?
7. Why does infrastructure placement matter?

## Replication and Consistency

8. What is replication factor?
9. Explain NetworkTopologyStrategy.
10. What is a consistency level?
11. Explain QUORUM mathematically.
12. What is the difference between QUORUM and ALL?
13. What is LOCAL_QUORUM?
14. Why is replication not a backup?

## Failure Management

15. What is a network partition?
16. Explain hinted handoff.
17. What is read repair?
18. What is anti-entropy?
19. What is repair?
20. What is gossip?
21. What is a failure domain?

## Cluster Operations

22. What is bootstrap?
23. What is decommission?
24. What is node replacement?
25. What is rebuild?
26. What is streaming?
27. Why is cleanup required?

## Kubernetes

28. What is Kubernetes?
29. What is a Pod?
30. What is a StatefulSet?
31. What is a PersistentVolume?
32. What is a PVC?
33. What is a Kubernetes Operator?
34. What is a CRD?
35. Why is a development cluster different from a production deployment?

## Operations and Reliability

36. What is capacity planning?
37. What is monitoring?
38. What is Prometheus?
39. What is Grafana?
40. What is tail latency?
41. Explain P95 and P99.
42. What is distributed tracing?
43. What is an alert?
44. What is workload prioritization?
45. What is backpressure?

## Backup and Security

46. What is a snapshot?
47. What is an off-site backup?
48. What is a restore drill?
49. Explain RPO and RTO.
50. What is disaster recovery?
51. What is authentication?
52. What is authorization?
53. Explain RBAC.
54. What is TLS?
55. What is encryption at rest?

## Deployment and Reliability

56. What is a rolling upgrade?
57. What is a schema migration?
58. Explain expand-and-contract.
59. What is CI/CD?
60. What is Infrastructure as Code?
61. What is GitOps?
62. Explain SLI, SLO, and SLA.
63. What is an error budget?
64. What is incident triage?
65. What is a runbook?

---

# 📚 29. Production Engineering Glossary

| Term | Beginner-friendly meaning |
|---|---|
| Node | One database server instance |
| Cluster | Group of cooperating nodes |
| Shard | Unit of ScyllaDB processing and data ownership |
| Replica | Copy of data |
| Coordinator | Node coordinating a client operation |
| Replication Factor | Number of replicas configured for data |
| Consistency Level | Number or category of replica responses required |
| Quorum | Majority |
| Datacenter | Physical or logical deployment location |
| Rack | Physical or logical infrastructure placement group |
| Failure Domain | Components that may fail together |
| Network Partition | Communication failure separating parts of a distributed system |
| Gossip | Cluster information exchange mechanism |
| Hinted Handoff | Temporary record of a write intended for an unavailable replica |
| Read Repair | Replica reconciliation during reads |
| Repair | Process for synchronizing replicas |
| Anti-Entropy | Techniques for reducing replica divergence |
| Bootstrap | Adding a node to a cluster |
| Decommission | Controlled removal of a node |
| Rebuild | Recovering data responsibility on a node |
| Streaming | Transferring data between nodes |
| Compaction | Merging and reorganizing SSTables |
| SSTable | Immutable on-disk data structure |
| Kubernetes | Container orchestration platform |
| Pod | Kubernetes deployable workload unit |
| StatefulSet | Kubernetes workload resource for stable identity and storage |
| PVC | Request for persistent storage |
| Operator | Application-specific Kubernetes controller |
| CRD | Extension to the Kubernetes API |
| Capacity Planning | Estimating future infrastructure needs |
| Headroom | Spare capacity |
| Monitoring | Continuous measurement of system behavior |
| Metric | Numerical measurement |
| Prometheus | Metrics collection and monitoring system |
| Grafana | Dashboard and visualization platform |
| Log | Timestamped event record |
| Trace | Record of a request across components |
| Span | Timed operation within a trace |
| Percentile | Position within a distribution |
| Tail Latency | Latency of the slower portion of requests |
| OLTP | Operational transaction workload |
| OLAP | Analytical workload |
| Backpressure | Controlling incoming work when a system is overloaded |
| Load Shedding | Rejecting lower-priority work under overload |
| Snapshot | Point-in-time representation of database SSTables |
| Restore | Recovering data from backup |
| Retention | How long data or backups are kept |
| Disaster Recovery | Recovering service after major disruption |
| RPO | Maximum acceptable data-loss window |
| RTO | Maximum acceptable recovery duration |
| Authentication | Verifying identity |
| Authorization | Checking permissions |
| RBAC | Role-Based Access Control |
| TLS | Encryption protocol for network communication |
| Encryption at Rest | Protecting stored data through encryption |
| Migration | Controlled schema or data change |
| Backfill | Populating new structures with historical data |
| CI | Continuous Integration |
| CD | Continuous Delivery or Deployment |
| IaC | Infrastructure as Code |
| GitOps | Managing desired infrastructure state through Git |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| Error Budget | Allowed unreliability under an SLO |
| Incident | Event disrupting or threatening service |
| Triage | Initial assessment of an incident |
| Mitigation | Reducing the impact of a problem |
| Runbook | Documented operational procedure |
| Benchmark | Controlled performance measurement |

---

# 🏁 30. Module Completion Checklist

Before marking Module 03 complete, you should be able to explain and demonstrate:

## Architecture
- [ ] Node, cluster, shard, coordinator.
- [ ] Datacenters and racks.
- [ ] Failure domains.
- [ ] CPU, memory, disk, and networking requirements.

## Distributed Systems
- [ ] Replication factor.
- [ ] NetworkTopologyStrategy.
- [ ] Consistency levels.
- [ ] Quorum mathematics.
- [ ] Network partitions.
- [ ] Hinted handoff.
- [ ] Read repair.
- [ ] Repair and anti-entropy.

## Operations
- [ ] Bootstrap.
- [ ] Decommission.
- [ ] Replacement.
- [ ] Rebuild.
- [ ] Streaming.
- [ ] Cleanup.
- [ ] Repair scheduling.

## Deployment
- [ ] Kubernetes.
- [ ] StatefulSets.
- [ ] Persistent storage.
- [ ] ScyllaDB Operator.
- [ ] Production deployment requirements.

## Monitoring
- [ ] Prometheus.
- [ ] Grafana.
- [ ] Metrics.
- [ ] Logs.
- [ ] Traces.
- [ ] Alerts.
- [ ] Tail latency.

## Reliability
- [ ] Backup.
- [ ] Restore.
- [ ] RPO.
- [ ] RTO.
- [ ] Disaster recovery.
- [ ] Security.
- [ ] Encryption.
- [ ] Upgrade planning.
- [ ] Incident management.
- [ ] Runbooks.

## Industry Engineering
- [ ] CI/CD.
- [ ] Infrastructure as Code.
- [ ] GitOps.
- [ ] SLI.
- [ ] SLO.
- [ ] SLA.
- [ ] Error budgets.
- [ ] Cost optimization.

---

# 🌟 Final Lesson — A Database Engineer Thinks Beyond Queries

Let's end with something important.

When you're learning a database, it's tempting to believe that the job is simply:

```text
Write query
    |
    v
Get result
```

But production engineering looks different:

```text
Understand workload
       |
       v
Design data model
       |
       v
Deploy infrastructure
       |
       v
Configure replication
       |
       v
Define consistency
       |
       v
Secure access
       |
       v
Monitor behavior
       |
       v
Handle failures
       |
       v
Recover data
       |
       v
Optimize performance
       |
       v
Maintain reliability
```

A good engineer does not merely ask:

> "Does my database work?"

A good engineer also asks:

- What happens if one node disappears?
- What happens if an entire datacenter becomes unavailable?
- Can I prove that my backups work?
- Can I detect a performance problem before users complain?
- Can I upgrade safely?
- Can I recover without guessing?
- Can I explain why the architecture is designed this way?

And remember this little lesson:

**Do not build a system that works only when everything goes right. Build a system whose behavior you understand when things go wrong.** ❤️

That's the difference between writing database code and engineering a production database system.

**Module 03 complete. Keep building, keep testing, and never trust an untested recovery plan.** 🚀
