# 🚀 APACHE CASSANDRA
# LEVEL 05 — MODULE 01
# Cluster Deployment and Infrastructure Engineering

> 🧠 Mission: Learn how to design, provision, deploy, configure, scale and maintain Apache Cassandra clusters in production-like infrastructure.

---

# 🎬 WELCOME TO PRODUCTION ENGINEERING!

Hey engineer! 😎

Ab tak tum Cassandra ke andar kaafi kuch explore kar chuke ho.

Tum jaante ho:

- Database kya hota hai.
- Cassandra data kaise store karta hai.
- Nodes kaise communicate karte hain.
- Replication kaise work karti hai.
- Partitions aur SSTables kya hote hain.
- Queries aur workloads kaise design hote hain.
- Performance kaise measure hoti hai.

Lekin ab ek naya question:

**Agar kal tumhe ek company ke liye Cassandra cluster deploy karna pade, toh kya tum sirf `cassandra` command run karke production engineer ban jaoge?** 😂

Bilkul nahi!

Production environment mein tumhe decide karna padega:

- Kitne servers chahiye?
- Har server mein kitni RAM honi chahiye?
- Storage kaise configure hoga?
- Nodes kis datacenter mein honge?
- Racks kaise distribute honge?
- Network kaise design hoga?
- Cluster ka naam aur topology kaise configure hogi?
- New node add kaise hoga?
- Failed node replace kaise hoga?
- Upgrade kaise hoga?
- Deployment repeatable kaise banega?

Ye sab **Infrastructure Engineering** ke questions hain.

Aur isi module mein hum inka answer seekhenge. 🚀

---

# 🗺️ LEVEL 05 — UPDATED THREE-MODULE ROADMAP

```text
             LEVEL 05 — OPERATE
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
       MODULE 01  MODULE 02  MODULE 03
          |          |          |
       DEPLOY      OBSERVE    PROTECT &
       & BUILD     & MONITOR  MAINTAIN
          |          |          |
          ▼          ▼          ▼
       Infrastructure  Observability  Reliability
       Architecture    Engineering    Engineering
          |          |          |
          └──────────┼──────────┘
                     |
                     ▼
          PRODUCTION ENGINEER
```

## Module 01 — Cluster Deployment and Infrastructure Engineering

Topics:

1. Production infrastructure fundamentals.
2. Development, testing, staging and production.
3. Cassandra cluster deployment architecture.
4. Hardware and capacity planning.
5. Linux server preparation.
6. Cassandra installation.
7. Network configuration.
8. Cluster topology.
9. Infrastructure as Code.
10. Deployment automation.
11. Node lifecycle management.
12. Cluster scaling.
13. Rolling restarts.
14. Version upgrades.
15. Production deployment validation.

## Module 02 — Monitoring, Observability and Performance Operations

Topics:

1. Monitoring fundamentals.
2. Metrics engineering.
3. JMX.
4. Prometheus.
5. Grafana.
6. Logging.
7. Distributed tracing.
8. Alert engineering.
9. Cassandra operational metrics.
10. Performance investigation.
11. Capacity monitoring.
12. Operational reporting.

## Module 03 — Production Reliability, Security and Disaster Recovery

Topics:

1. Backup and restoration.
2. Incremental backups and recovery.
3. RPO and RTO.
4. Disaster recovery architecture.
5. Authentication and authorisation.
6. Role-based access control.
7. TLS and encryption.
8. Secrets management.
9. Network security.
10. Production hardening.
11. SRE and reliability engineering.
12. SLI, SLO, SLA and error budgets.
13. Incident management.
14. Root cause analysis.
15. Runbooks and postmortems.
16. Chaos engineering.
17. Production readiness.

**Important:** Level 05 mein total 3 modules honge. Previous five-module roadmap ko supersede karke ye updated structure use karna hai.

---

# 🎯 MODULE 01 — LEARNING OUTCOMES

By completing this module, you should be able to:

- Understand production infrastructure.
- Explain how production database deployments work.
- Design Cassandra cluster topology.
- Select suitable CPU, RAM, storage and networking.
- Prepare Linux servers.
- Install and configure Cassandra.
- Configure datacenters and racks.
- Understand seed nodes.
- Configure replication topology.
- Automate infrastructure provisioning.
- Automate Cassandra configuration.
- Add nodes to an existing cluster.
- Remove nodes safely.
- Understand data streaming during topology changes.
- Plan rolling restarts.
- Understand upgrade compatibility.
- Validate cluster health.
- Document deployment procedures.

---

# 🧩 CHAPTER 01 — PRODUCTION INFRASTRUCTURE FUNDAMENTALS

## 1.1 What Is Infrastructure?

Let's start from zero.

Imagine tum ek school build kar rahe ho.

School chalane ke liye kya-kya chahiye?

- Building.
- Electricity.
- Water.
- Classrooms.
- Teachers.
- Security.
- Internet.
- Maintenance.

Ab imagine karo tum ek software application build kar rahe ho.

Application ko bhi resources chahiye:

- Computer servers.
- CPU.
- RAM.
- Storage.
- Network.
- Operating system.
- Database.
- Security.
- Monitoring.

In sab resources ka combination **Infrastructure** kehlata hai.

### Visual Understanding

```text
             SCHOOL
               |
      ┌────────┼────────┐
      |        |        |
   Building  Teachers  Electricity
      |        |        |
      └────────┼────────┘
               |
            Education
```

Similarly:

```text
         SOFTWARE APPLICATION
                  |
       ┌──────────┼──────────┐
       |          |          |
     SERVER     STORAGE    NETWORK
       |          |          |
      CPU        SSD       Internet
      RAM        HDD       Routing
       |          |          |
       └──────────┼──────────┘
                  |
              APPLICATION
```

Infrastructure provides the environment in which software operates.

### 1.2 What Is a Server?

A server is a computer that provides services or resources to other computers.

For example:

```text
Your Laptop
     |
     | Request
     ▼
Web Server
     |
     | Response
     ▼
Your Laptop
```

A Cassandra server runs a Cassandra process that participates in a database cluster.

### 1.3 What Is a Virtual Machine?

A Virtual Machine (VM) is a software-created computer that runs on physical hardware through a hypervisor.

Imagine one powerful physical machine divided into several virtual computers.

```text
          PHYSICAL SERVER
                |
          HYPERVISOR
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
      VM 1     VM 2     VM 3
       |        |        |
     Linux    Linux    Linux
       |        |        |
     App A    App B    Cassandra
```

Each VM has allocated virtual resources.

Examples:

- Virtual CPU.
- Virtual RAM.
- Virtual disk.
- Virtual network interface.

### 1.4 What Is a Container?

A container packages an application and its required runtime dependencies into an isolated execution environment.

Unlike a traditional VM, containers generally share the host operating-system kernel.

```text
              HOST OS
                 |
          Container Runtime
                 |
       ┌─────────┼─────────┐
       |         |         |
       ▼         ▼         ▼
    Container Container Container
       A         B         C
```

Docker is a widely used container platform.

### VM vs Container

| Feature | Virtual Machine | Container |
|---|---|---|
| Kernel | Usually has its own guest OS kernel | Shares host kernel |
| Isolation | Virtualisation-based | OS-level isolation |
| Startup | Usually heavier | Usually faster |
| Resource overhead | Generally higher | Generally lower |
| Typical use | Full machine environments | Application packaging |

**Important:** Containers are not automatically suitable for every Cassandra production deployment. Storage persistence, networking, resource isolation, topology and operational maturity must be considered.

---

## 1.5 What Is Cloud Infrastructure?

Cloud infrastructure provides computing resources through a cloud provider.

Instead of purchasing and maintaining physical servers yourself, you can provision resources through a cloud platform.

Examples:

- Amazon Web Services.
- Microsoft Azure.
- Google Cloud.

A cloud deployment may use:

- Virtual machines.
- Block storage.
- Private networks.
- Load balancers.
- Identity management.
- Monitoring services.

### On-Premises vs Cloud

| On-Premises | Cloud |
|---|---|
| Organisation manages physical infrastructure | Provider manages underlying cloud infrastructure |
| Hardware procurement required | Resources provisioned through cloud services |
| More direct hardware control | Provider-specific abstractions |
| Physical maintenance responsibility | Shared responsibility model |
| Capacity expansion may take time | Capacity can often be provisioned faster |

Neither is universally better.

The choice depends on cost, control, compliance, latency, operational capability and workload.

---

# 🧩 CHAPTER 02 — DEVELOPMENT, TESTING, STAGING AND PRODUCTION

A professional engineering team does not directly experiment on its production database.

Why?

Because production contains real users and valuable data.

Imagine testing a new feature and accidentally deleting important customer records.

Not a fun Monday morning. 💀

That's why we use different environments.

## 2.1 Development Environment

This is where developers build features.

Characteristics:

- Experimental.
- Frequently changing.
- Small datasets.
- Debugging enabled.
- Not intended for real customer workloads.

Example:

```text
Developer Laptop
      |
      ▼
Development Cassandra
      |
      ▼
Experiment and Build
```

## 2.2 Testing Environment

Used to validate software behaviour.

Examples:

- Integration testing.
- Schema testing.
- Driver compatibility.
- Automated tests.
- Regression testing.

## 2.3 Staging Environment

Staging attempts to represent production conditions.

It helps validate:

- Deployment procedures.
- Configuration.
- Performance.
- Upgrade procedures.
- Security.
- Operational workflows.

Staging should resemble production in the dimensions that matter to the test.

It does not necessarily need identical capacity.

## 2.4 Production Environment

Production is where the application serves real users and real workloads.

Requirements include:

- Controlled changes.
- Appropriate security.
- Monitoring.
- Backup.
- Recovery.
- Reliability.
- Capacity planning.
- Incident procedures.

### Complete Environment Pipeline

```text
       DEVELOPMENT
            |
            ▼
          TESTING
            |
            ▼
          STAGING
            |
            ▼
        PRODUCTION
```

### Environment Comparison

| Property | Development | Testing | Staging | Production |
|---|---|---|---|---|
| Real customer traffic | No | No | Usually no | Yes |
| Configuration | Flexible | Controlled | Production-like | Controlled |
| Data | Sample | Test | Representative | Real |
| Change frequency | High | High | Controlled | Strict |
| Monitoring | Basic | Test-focused | Production-like | Full operational |

### Engineering Exercise

Design four environments for an online learning platform.

Think about:

- How many Cassandra nodes?
- What data is allowed?
- Who can access each environment?
- How will configurations stay consistent?
- How will changes move between environments?

Deliverable:

`environment-strategy.md`

---

# 🧩 CHAPTER 03 — UNDERSTANDING CASSANDRA PRODUCTION ARCHITECTURE

## 3.1 What Is a Cassandra Cluster?

A cluster is a group of Cassandra nodes that work together to distribute and serve data.

Imagine a company with three office branches.

Each branch participates in the organisation's work.

Similarly, Cassandra nodes participate in distributed database operations.

```text
              APPLICATION
                   |
                   ▼
           CASSANDRA CLUSTER
                   |
       ┌───────────┼───────────┐
       |           |           |
       ▼           ▼           ▼
     NODE 1      NODE 2      NODE 3
       |           |           |
      Data        Data        Data
       |           |           |
       └───────────┼───────────┘
                   |
             DISTRIBUTED DATA
```

Each node has its own:

- CPU.
- Memory.
- Storage.
- Network interface.
- Cassandra process.

Cassandra follows a peer-to-peer architecture.

There is no permanent master node responsible for all database operations.

## 3.2 What Is a Datacenter?

A datacenter is a logical grouping of nodes.

It can represent a physical datacenter, cloud region or another logical deployment boundary.

Example:

```text
                  CLUSTER
                     |
          ┌──────────┴──────────┐
          |                     |
          ▼                     ▼
         DC1                   DC2
          |                     |
      ┌───┼───┐             ┌───┼───┐
      |   |   |             |   |   |
     N1  N2  N3            N4  N5  N6
```

### Why Multiple Datacenters?

Potential reasons:

- Geographic distribution.
- Failure-domain separation.
- Local application access.
- Disaster recovery architecture.
- Regional workload requirements.

Multi-datacenter deployments add networking, replication and operational complexity.

## 3.3 What Is a Rack?

A rack is a topology grouping that helps Cassandra understand failure domains.

Imagine servers placed in different physical racks.

If one rack loses power, several servers may become unavailable simultaneously.

Cassandra can use rack information when placing replicas.

```text
                 DC1
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
     RACK A     RACK B     RACK C
       |          |          |
      N1,N2      N3,N4      N5,N6
```

Rack awareness can help reduce correlated replica failures.

However, simply naming different racks does not create physical fault isolation. The underlying infrastructure must actually be separated.

## 3.4 What Is a Seed Node?

A seed node is used to help nodes discover other members of a Cassandra cluster during startup.

Think of a new student asking:

> "Where can I find the rest of the class?"

The seed node helps the new student discover the cluster.

```text
          NEW NODE
              |
              ▼
          SEED NODE
              |
              ▼
        CLUSTER DISCOVERY
              |
       ┌──────┼──────┐
       |      |      |
       ▼      ▼      ▼
      N1     N2     N3
```

**Seed nodes are not master nodes.**

They do not permanently coordinate every database request.

## 3.5 What Is a Snitch?

A snitch informs Cassandra about the network topology of nodes, including datacenter and rack information.

This information helps Cassandra make topology-aware replica placement decisions.

Learn these concepts:

- Endpoint.
- Datacenter.
- Rack.
- Snitch.
- Topology.
- Replica placement.

The snitch must correctly reflect the actual deployment topology.

---

# 🧩 CHAPTER 04 — DESIGNING A CLUSTER TOPOLOGY

Before installing Cassandra, design the cluster.

A production cluster should not be created randomly.

## 4.1 Example Three-Node Cluster

```text
                 CLUSTER
                    |
                    ▼
                   DC1
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        NODE 1    NODE 2    NODE 3
          |         |         |
        RACK A    RACK B    RACK C
```

This is a conceptual topology.

A three-node cluster is useful for learning and small controlled environments, but it is not automatically sufficient for every production workload.

## 4.2 Replication Factor

Replication Factor (RF) determines how many replicas Cassandra stores within a replication scope.

For example:

```text
RF = 3
```

This means three replicas within the configured replication scope.

For NetworkTopologyStrategy, RF is configured per datacenter.

Example:

```sql
CREATE KEYSPACE company_data
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

This defines three replicas in DC1 and three in DC2.

The datacenter names must match the cluster's actual topology.

## 4.3 Why NetworkTopologyStrategy?

NetworkTopologyStrategy supports topology-aware replica placement.

It is generally the appropriate strategy for production deployments that need datacenter and rack awareness.

SimpleStrategy does not provide rack-aware replica placement and is generally unsuitable for production multi-datacenter deployments.

## 4.4 Topology Design Questions

Before deployment, answer:

1. How many datacenters?
2. How many nodes per datacenter?
3. How many racks?
4. What is the replication factor?
5. What consistency levels will applications use?
6. Which nodes are seed nodes?
7. How will network connectivity work?
8. How will nodes be replaced?
9. How will the cluster scale?
10. What are the failure-domain boundaries?

### Lab 01 — Draw Your First Production Topology

Design a cluster for a hypothetical application.

Requirements:

- Two datacenters.
- Three nodes in each datacenter.
- Three racks in each datacenter.
- RF 3 in each datacenter.

Create:

`docs/cluster-topology.md`

Include:

- Topology diagram.
- Node inventory.
- Datacenter names.
- Rack names.
- Replication settings.
- Failure scenarios.

---

# 🧩 CHAPTER 05 — HARDWARE AND CAPACITY PLANNING

Now let's discuss the physical resources.

A database node is a computer.

And computers have limits.

If you give a database insufficient resources, performance may suffer.

If you provision excessive resources, you may waste money.

Infrastructure engineering is about finding an appropriate balance.

## 5.1 CPU — The Processing Brain

CPU executes instructions.

Cassandra uses CPU for:

- Request processing.
- Compaction.
- Compression.
- Encryption.
- Garbage collection.
- Background operations.

### CPU Planning Questions

- How many physical cores?
- How many logical processors?
- What is expected request volume?
- How much compaction activity is expected?
- Is CPU shared with other applications?
- Is the workload bursty?

Avoid selecting CPU capacity using only the number of users.

Use workload measurements.

## 5.2 RAM — Working Memory

RAM provides fast temporary memory.

Cassandra uses memory for multiple purposes:

```text
               SYSTEM MEMORY
                     |
       ┌─────────────┼─────────────┐
       |             |             |
       ▼             ▼             ▼
    JVM HEAP      OFF-HEAP      OS MEMORY
       |             |             |
    Runtime       Structures     Page Cache
       |
   GC Management
```

Important areas:

- JVM heap.
- Memtables.
- Bloom filters.
- Index summaries.
- Other off-heap structures.
- Operating-system page cache.

### Common Beginner Mistake

> "My Cassandra JVM heap is 8 GB, so my entire Cassandra process uses 8 GB."

Incorrect.

The total process and system memory consumption includes more than JVM heap.

## 5.3 Storage — The Data Home

Cassandra stores data in SSTables and related storage structures.

Important storage components include:

- Data directories.
- Commit-log directories.
- Saved caches, where configured.
- Snapshots.
- Temporary compaction output.
- Logs.

### Storage Planning Example

Suppose:

```text
Logical Dataset = 100 GB

Replication Factor = 3
```

Simplified replicated storage:

```text
100 GB × 3 = 300 GB
```

But actual storage requirements must include:

- Compression.
- Index structures.
- Compaction temporary space.
- Snapshots.
- Growth.
- Operational headroom.
- Other files.

Do not allocate exactly 300 GB and assume everything is safe.

## 5.4 IOPS

IOPS means Input/Output Operations Per Second.

It describes how many storage operations can be performed per second.

A storage device may have high sequential throughput but still struggle with certain random I/O workloads.

Study:

- Random reads.
- Random writes.
- Sequential reads.
- Sequential writes.
- I/O latency.
- Queue depth.

## 5.5 Storage Throughput

Storage throughput measures the amount of data transferred per unit time.

Example:

```text
100 MB/s
```

This means approximately 100 megabytes of data can be transferred per second under the measured conditions.

## 5.6 Network Bandwidth

Bandwidth describes the capacity of a network connection to transfer data.

Cassandra uses networking for:

- Client requests.
- Replica communication.
- Gossip.
- Repair.
- Streaming.
- Cross-datacenter replication.

Network latency and packet loss also matter.

High bandwidth does not automatically mean low latency.

## 5.7 Capacity Planning Example

Imagine a hypothetical deployment:

```text
Nodes: 6

Datacenters: 2

Nodes per DC: 3

Logical Data: 100 GB

RF per DC: 3
```

Approximate replica data across both DCs:

```text
100 GB × 3 × 2

= 600 GB
```

This is a simplified estimate assuming the full logical dataset is replicated in both datacenters.

It is not a complete storage sizing result.

You must separately account for operational overhead, compression, growth and temporary disk requirements.

### Lab 02 — Hardware Capacity Planning

Create a spreadsheet with:

- Node count.
- CPU.
- RAM.
- Storage.
- Expected logical data.
- Replication factor.
- Datacenter count.
- Growth estimate.
- Storage headroom.
- Estimated total infrastructure cost.

Deliverable:

`capacity-planning.xlsx`

---

# 🧩 CHAPTER 06 — LINUX SERVER PREPARATION

Cassandra commonly runs on Linux-based infrastructure.

So we need basic Linux operational knowledge.

## 6.1 Why Linux?

Linux is widely used in server infrastructure because it provides:

- Process management.
- Networking.
- Filesystem management.
- Resource controls.
- Automation.
- Observability.
- Package management.

## 6.2 Inspect System Information

Check operating system:

```bash
cat /etc/os-release
```

Check CPU:

```bash
lscpu
```

Check memory:

```bash
free -h
```

Check storage:

```bash
lsblk
```

Check filesystem capacity:

```bash
df -h
```

Check kernel:

```bash
uname -a
```

These commands help you understand the machine before installing Cassandra.

## 6.3 Create a Dedicated Service User

Production services should generally run using appropriately restricted service identities.

Example:

```bash
sudo useradd --system \
  --create-home \
  --shell /usr/sbin/nologin cassandra
```

The exact command may vary by Linux distribution.

Why use a dedicated user?

Because Cassandra should not need unrestricted administrative privileges for normal operation.

## 6.4 File Permissions

Linux permissions determine who can read, write and execute files.

Example:

```bash
chmod 750 /some/protected/directory
```

This grants:

- Owner: read, write, execute.
- Group: read and execute.
- Others: no permissions.

Never blindly apply permissions to Cassandra directories.

Choose ownership and permissions based on the actual service layout.

## 6.5 Time Synchronisation

Distributed systems depend on consistent timekeeping.

Learn:

- NTP.
- Chrony.
- Clock synchronisation.
- Time drift.
- Timezone management.

Check time:

```bash
timedatectl
```

Check Chrony where installed:

```bash
chronyc tracking
```

Correct timekeeping helps operations, logs and distributed troubleshooting.

It does not eliminate all distributed timestamp or clock-related concerns.

## 6.6 File Descriptor Limits

Servers may need appropriate file descriptor limits.

A file descriptor represents an open resource, such as:

- File.
- Socket.
- Pipe.

Inspect current limits:

```bash
ulimit -n
```

The required limit depends on the Cassandra version, deployment and workload.

Do not copy arbitrary tuning values without understanding the operational context.

## 6.7 Swap and Memory Management

Linux uses swap as part of its memory-management system.

Heavy swapping can severely affect database latency.

Learn:

- Virtual memory.
- Swap.
- Page cache.
- Memory pressure.
- Swappiness.
- OOM killer.

Monitor memory behaviour rather than blindly disabling or modifying settings.

### Lab 03 — Linux Server Audit

Create a script that collects:

```text
Operating System
Kernel
CPU
Memory
Disk
Filesystem
Time Synchronisation
Open File Limits
Network Interfaces
```

Deliverable:

`scripts/server-audit.sh`

---

# 🧩 CHAPTER 07 — NETWORK ENGINEERING FOR CASSANDRA

A distributed database needs reliable network communication.

Imagine three friends trying to coordinate a project.

If they cannot communicate, the project becomes difficult.

Cassandra nodes also need communication.

## 7.1 IP Address

An IP address identifies a network interface within an IP network.

Example:

```text
192.168.10.11
192.168.10.12
192.168.10.13
```

These are private-network example addresses.

## 7.2 DNS

DNS translates human-readable names into IP addresses.

Example:

```text
node1.example.internal
          |
          ▼
    192.168.10.11
```

DNS helps infrastructure remain manageable.

## 7.3 Private and Public Networks

Public network interfaces are reachable through public routing arrangements.

Private networks are generally used for internal infrastructure communication.

Production Cassandra nodes should normally communicate through appropriately protected private networking.

Avoid exposing database services directly to the public internet.

## 7.4 Firewall

A firewall controls network traffic based on defined rules.

It can restrict:

- Source addresses.
- Destination addresses.
- Ports.
- Protocols.

Cassandra deployments commonly involve native client communication, internode communication and management interfaces.

Exact ports depend on configuration and version.

A network design should document every required communication path.

## 7.5 Network Latency

Latency is the time taken for communication.

Example:

```text
Application
    |
    | Request
    ▼
Cassandra Node
    |
    | Response
    ▼
Application
```

If the application and database are geographically far apart, network latency may become significant.

## 7.6 Network Design Checklist

- [ ] Node addresses are documented.
- [ ] DNS resolution works.
- [ ] Required node-to-node communication is allowed.
- [ ] Client communication is restricted appropriately.
- [ ] Management interfaces are protected.
- [ ] Network latency is understood.
- [ ] Firewall rules are documented.
- [ ] Datacenter connectivity is tested.

### Lab 04 — Network Connectivity Audit

Create a report documenting:

- Node addresses.
- Datacenter mapping.
- Network interfaces.
- Required communication paths.
- Firewall rules.
- Connectivity test results.

Deliverable:

`network-design.md`

---

# 🧩 CHAPTER 08 — INSTALLING APACHE CASSANDRA

Now we move from infrastructure preparation to actual database deployment.

## 8.1 Choose a Deployment Method

Common methods:

1. Apache Cassandra binary distribution.
2. Supported package-based installation.
3. Container-based local deployment.
4. Kubernetes-based deployment.
5. Managed Cassandra-compatible services.

For learning, a local installation or controlled multi-node environment is useful.

For production, use a supported deployment method with documented operational procedures.

## 8.2 Java Runtime

Apache Cassandra runs on the Java Virtual Machine.

Therefore, Java compatibility is important.

Before installation, verify the Cassandra version's supported JDK versions.

Do not assume that the newest JDK is automatically supported by every Cassandra release.

Check:

```bash
java -version
```

Also inspect:

```bash
echo "$JAVA_HOME"
```

## 8.3 Download and Verify Cassandra

Use the official Apache Cassandra download and release documentation.

Before installation:

1. Select the required release.
2. Check its supported Java version.
3. Download the distribution.
4. Verify the published checksum or signature.
5. Extract the archive.
6. Review the configuration.

Do not install an unverified archive on production infrastructure.

## 8.4 Extracting the Distribution

Example:

```bash
tar -xzf apache-cassandra-<version>-bin.tar.gz
```

Replace `<version>` with the exact downloaded release.

## 8.5 Starting Cassandra

A binary distribution commonly includes startup scripts in its `bin` directory.

For a controlled development environment, a foreground or documented service-based launch may be used.

The exact startup method depends on installation method and operating system.

## 8.6 Verify Installation

Check Cassandra version:

```bash
nodetool version
```

Check cluster status:

```bash
nodetool status
```

Check node information:

```bash
nodetool info
```

Connect using CQLSH:

```bash
cqlsh
```

### First Installation Validation

```text
[ ] Cassandra starts.
[ ] CQLSH connects.
[ ] Nodetool works.
[ ] Node appears in status.
[ ] Logs are accessible.
[ ] Storage directories are writable.
[ ] Correct Java runtime is being used.
```

---

# 🧩 CHAPTER 09 — UNDERSTANDING CASSANDRA CONFIGURATION

Configuration determines how Cassandra behaves.

The main configuration file is commonly named:

`cassandra.yaml`

Its location depends on installation method.

## 9.1 Cluster Name

Example:

```yaml
cluster_name: 'ProductionCluster'
```

This identifies the cluster.

Nodes intended to join the same cluster must use compatible cluster configuration.

## 9.2 Listen Address

The listen address controls the network address used for internode communication.

Example:

```yaml
listen_address: 192.168.10.11
```

Use an address appropriate for the node's actual network environment.

## 9.3 RPC Address

The RPC address is associated with client-facing communication configuration.

Example:

```yaml
rpc_address: 192.168.10.11
```

Do not copy this blindly.

The correct client interface depends on the network architecture and Cassandra version.

## 9.4 Seed Provider

Example:

```yaml
seed_provider:
  - class_name: org.apache.cassandra.locator.SimpleSeedProvider
    parameters:
      - seeds: "192.168.10.11,192.168.10.12"
```

These addresses are illustrative.

Seed lists should be designed for the actual cluster topology.

Seed nodes help cluster discovery; they are not permanent masters.

## 9.5 Endpoint Snitch

The snitch provides topology information.

Example:

```yaml
endpoint_snitch: GossipingPropertyFileSnitch
```

The selected snitch must be appropriate for the deployment.

## 9.6 Datacenter and Rack Configuration

With GossipingPropertyFileSnitch, topology can be configured using:

`cassandra-rackdc.properties`

Example:

```properties
dc=dc1
rack=rack1
```

Each node must receive the correct values for its actual location.

Do not configure every node with the same rack and datacenter values unless that genuinely represents the topology.

## 9.7 Data Directories

Cassandra needs storage directories for its data and operational files.

Important configuration areas include:

- Data file directories.
- Commit-log directory.
- Saved caches directory.

Use storage devices and filesystem layouts appropriate for the workload.

## 9.8 Configuration Consistency

Nodes in a cluster must have compatible settings.

However, some settings are intentionally node-specific.

Examples:

- Listen address.
- Rack.
- Datacenter.
- Storage paths.

Create a configuration inventory to distinguish cluster-wide settings from per-node settings.

### Lab 05 — Configuration Engineering

Create:

```text
cassandra-config/
│
├── common/
│   └── common-settings.yaml
│
├── dc1/
│   ├── node1/
│   ├── node2/
│   └── node3/
│
└── dc2/
    ├── node4/
    ├── node5/
    └── node6/
```

This is a conceptual repository structure, not a directory layout that Cassandra automatically reads.

Document:

- Common settings.
- Node-specific settings.
- Datacenter-specific settings.
- Rack assignments.
- Configuration validation.

---

# 🧩 CHAPTER 10 — DEPLOYING A MULTI-NODE CLUSTER

A single-node database is useful for learning.

But distributed engineering requires multiple nodes.

Let's understand a controlled multi-node deployment.

## 10.1 Deployment Plan

Example topology:

```text
                 CLUSTER
                    |
                    ▼
                   DC1
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        NODE 1    NODE 2    NODE 3
        RACK 1    RACK 2    RACK 3
```

Each node has:

- Its own address.
- Its own storage.
- Its own Cassandra process.
- Correct datacenter and rack configuration.

## 10.2 Deployment Sequence

```text
Prepare Servers
      |
      ▼
Install Supported Java
      |
      ▼
Install Cassandra
      |
      ▼
Configure Node Addresses
      |
      ▼
Configure Datacenter and Rack
      |
      ▼
Configure Seed Nodes
      |
      ▼
Validate Network
      |
      ▼
Start Initial Node
      |
      ▼
Start Additional Nodes
      |
      ▼
Verify Cluster
```

The exact sequence should follow the version-specific Cassandra deployment documentation.

## 10.3 Validate Cluster Membership

Run:

```bash
nodetool status
```

A healthy node commonly appears with status and state `UN`.

Here:

- `U` means Up.
- `N` means Normal.

Other states and status combinations can appear during lifecycle operations.

Understand the output rather than treating every non-UN state as the same failure.

## 10.4 Verify Topology

Use:

```bash
nodetool status
```

Inspect the reported:

- Datacenter.
- Address.
- Rack.
- Status.
- State.
- Load.
- Tokens.

### Lab 06 — Multi-Node Deployment

Deploy a controlled cluster with at least three nodes.

Verify:

- Cluster membership.
- Datacenter.
- Rack.
- Node communication.
- CQL connectivity.
- Replica placement.

Deliverable:

`multi-node-deployment-report.md`

---

# 🧩 CHAPTER 11 — NETWORK TOPOLOGY AND REPLICATION VALIDATION

Deploying nodes is not enough.

You must verify that the topology and replica placement are correct.

## 11.1 NetworkTopologyStrategy

Example:

```sql
CREATE KEYSPACE academy
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3
};
```

This requests three replicas in `dc1`.

If another datacenter is used:

```sql
CREATE KEYSPACE academy
WITH replication = {
    'class': 'NetworkTopologyStrategy',
    'dc1': 3,
    'dc2': 3
};
```

## 11.2 Inspect Keyspace Configuration

```sql
DESCRIBE KEYSPACE academy;
```

## 11.3 Understand Token Ownership

Cassandra partitions data across token ranges.

Nodes own token ranges.

This determines where replicas are placed according to the replication strategy and topology.

Useful command:

```bash
nodetool ring
```

Availability of ring-related output and command behaviour can vary by version and topology.

## 11.4 Understand Replica Placement

Suppose RF=3 in a datacenter.

Cassandra should place three replicas according to the configured replication strategy and topology.

But do not assume that three replicas necessarily mean three physically independent servers, racks or facilities.

The real infrastructure must support the intended fault separation.

### Lab 07 — Replica Placement Validation

1. Create a test keyspace.
2. Configure NetworkTopologyStrategy.
3. Create a table.
4. Insert sample records.
5. Inspect token and topology information.
6. Verify replica placement using supported Cassandra tooling.
7. Document the findings.

Deliverable:

`replica-placement-validation.md`

---

# 🧩 CHAPTER 12 — INFRASTRUCTURE AS CODE

Now we enter professional infrastructure automation.

Imagine you manually configure ten servers.

Tomorrow you need twenty servers.

Will you repeat every command manually?

That becomes difficult and error-prone.

Infrastructure as Code (IaC) allows infrastructure configuration to be described using version-controlled files.

## 12.1 What Is IaC?

IaC means defining infrastructure using code or declarative configuration.

Instead of manually creating resources through a graphical interface, you describe the desired infrastructure.

```text
MANUAL INFRASTRUCTURE
        |
        ▼
Repeated Manual Work
        |
        ▼
Configuration Differences
        |
        ▼
Configuration Drift
```

With IaC:

```text
VERSION-CONTROLLED CODE
          |
          ▼
INFRASTRUCTURE PLAN
          |
          ▼
AUTOMATED PROVISIONING
          |
          ▼
REPEATABLE ENVIRONMENT
```

## 12.2 Why Use IaC?

- Reproducibility.
- Version control.
- Reviewable changes.
- Automation.
- Consistency.
- Reduced manual errors.
- Easier environment creation.

## 12.3 Terraform

Terraform is an infrastructure provisioning tool.

It describes infrastructure resources declaratively.

Typical workflow:

```text
Write Configuration
        |
        ▼
terraform init
        |
        ▼
terraform plan
        |
        ▼
Review Changes
        |
        ▼
terraform apply
        |
        ▼
Provision Infrastructure
```

Example:

```hcl
terraform {
  required_version = ">= 1.0"
}

resource "local_file" "deployment_note" {
  filename = "${path.module}/deployment-note.txt"
  content  = "Cassandra infrastructure lab"
}
```

This is a harmless learning example using a local file resource.

It does not provision a Cassandra server.

For actual infrastructure, use an appropriate cloud or infrastructure provider and follow its resource documentation.

## 12.4 Terraform State

Terraform maintains state describing managed infrastructure resources.

State is important because Terraform uses it to understand the relationship between configuration and actual infrastructure.

Protect state files.

They may contain sensitive information.

For collaborative deployments, use an appropriately secured remote state backend with locking support where available.

## 12.5 Ansible

Ansible is an automation and configuration-management tool.

It can automate:

- Package installation.
- File configuration.
- Service management.
- User creation.
- Directory permissions.
- Deployment validation.

### Terraform vs Ansible

| Terraform | Ansible |
|---|---|
| Infrastructure provisioning | Configuration management and automation |
| Describes infrastructure resources | Automates tasks on systems |
| Manages infrastructure state | Executes playbooks and tasks |
| Commonly provisions servers and networks | Commonly configures operating systems and applications |

They can complement each other.

## 12.6 Example Ansible Inventory

```ini
[cassandra]
node1 ansible_host=192.168.10.11
node2 ansible_host=192.168.10.12
node3 ansible_host=192.168.10.13
```

These are example private addresses.

## 12.7 Example Ansible Playbook

```yaml
---
- name: Inspect Cassandra hosts
  hosts: cassandra
  become: true

  tasks:
    - name: Check operating system
      ansible.builtin.command: cat /etc/os-release
      register: os_info
      changed_when: false

    - name: Display operating system
      ansible.builtin.debug:
        var: os_info.stdout
```

This playbook only inspects the operating system.

It does not install Cassandra.

### Lab 08 — Infrastructure Automation

Create:

```text
cassandra-iac/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── ansible/
│   ├── inventory/
│   ├── playbooks/
│   └── roles/
│
└── docs/
```

Tasks:

1. Define infrastructure resources.
2. Create a test inventory.
3. Write an Ansible playbook.
4. Validate server connectivity.
5. Document deployment steps.
6. Store changes in Git.

Deliverable:

`cassandra-infrastructure-automation/`

---

# 🧩 CHAPTER 13 — CONTAINERISED CASSANDRA DEPLOYMENT

Containers help developers create repeatable environments.

They are particularly useful for local learning and controlled testing.

## 13.1 Docker Fundamentals

Docker packages applications into containers.

A Cassandra container can provide a convenient environment for experimentation.

### Conceptual Architecture

```text
              HOST MACHINE
                   |
              DOCKER ENGINE
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
       Cassandra Cassandra Cassandra
       Node 1     Node 2     Node 3
```

## 13.2 Persistent Volumes

Containers may be recreated.

If important database files exist only in a temporary container filesystem, recreating the container can result in data loss.

Persistent storage is therefore important.

```text
Cassandra Container
        |
        ▼
Persistent Volume
        |
        ▼
Host or External Storage
```

## 13.3 Docker Networking

Containers must be able to communicate.

Learn:

- Container networks.
- Service names.
- Port mappings.
- Internal addresses.
- Persistent volumes.

## 13.4 Docker Compose

Docker Compose can describe multi-container applications.

A learning environment may include:

- Multiple Cassandra nodes.
- A test application.
- Monitoring services.

However, a multi-node Cassandra Compose setup needs careful configuration for cluster discovery, networking, persistent data and topology.

A simple three-container file does not automatically create a correct production-like cluster.

### Lab 09 — Container Lab

Build a local Cassandra environment.

Tasks:

- Start Cassandra.
- Verify connectivity.
- Persist data.
- Restart containers.
- Validate data persistence.
- Document network behaviour.

Deliverable:

`docker-cassandra-lab/`

---

# 🧩 CHAPTER 14 — KUBERNETES AND CASSANDRA

Kubernetes is a container orchestration platform.

It helps manage containerised applications across a cluster of machines.

## 14.1 What Does Kubernetes Do?

Kubernetes can help with:

- Scheduling.
- Service discovery.
- Container lifecycle.
- Configuration.
- Secrets integration.
- Health checks.
- Resource management.

## 14.2 Basic Kubernetes Architecture

```text
             KUBERNETES CLUSTER
                     |
          ┌──────────┴──────────┐
          |                     |
          ▼                     ▼
      CONTROL PLANE          WORKER NODES
                                  |
                       ┌──────────┼──────────┐
                       |          |          |
                       ▼          ▼          ▼
                     POD 1      POD 2      POD 3
                       |          |          |
                    Cassandra Cassandra Cassandra
```

## 14.3 Stateful Applications

A database is stateful.

It stores data that must survive container restarts.

Kubernetes provides StatefulSets for managing stateful workloads with stable identities and storage associations.

## 14.4 StatefulSet Concepts

Learn:

- Stable pod identity.
- Persistent Volume Claims.
- Persistent Volumes.
- Headless Services.
- Ordered deployment behaviour.
- Pod replacement.
- Storage lifecycle.

## 14.5 Why Cassandra Needs Careful Orchestration

Cassandra has its own distributed membership, replica placement, streaming and recovery mechanisms.

Kubernetes scheduling must not be confused with Cassandra's distributed database operations.

For example:

Restarting a pod is not the same as safely decommissioning a Cassandra node.

Likewise, deleting a pod does not automatically mean the underlying data and node identity can be discarded safely.

## 14.6 Kubernetes Operators

An operator encodes application-specific operational knowledge into automation.

For Cassandra, an appropriate operator can help automate cluster lifecycle tasks.

But operators vary in maturity, support and compatibility.

Evaluate:

- Cassandra version support.
- Upgrade capabilities.
- Backup integration.
- Failure recovery.
- Topology management.
- Storage handling.
- Community and maintenance status.

### Lab 10 — Kubernetes Research Lab

Research and document:

1. StatefulSets.
2. Persistent volumes.
3. Cassandra node identity.
4. Cassandra-aware operators.
5. Upgrade procedures.
6. Failure handling.

Deliverable:

`kubernetes-cassandra-architecture.md`

---

# 🧩 CHAPTER 15 — NODE LIFECYCLE MANAGEMENT

A production Cassandra cluster changes over time.

Nodes may be:

- Added.
- Removed.
- Replaced.
- Restarted.
- Upgraded.

These operations must be controlled.

## 15.1 Adding a Node

Suppose the cluster currently has three nodes.

```text
BEFORE:

N1 ───── N2 ───── N3
```

Now we need more capacity.

```text
AFTER:

N1 ───── N2 ───── N3 ───── N4
```

A new Cassandra node joining a cluster commonly needs to bootstrap and stream its assigned data.

### Bootstrap

Bootstrap is the process by which a new node joins an existing cluster and obtains the data required for its token ranges.

Conceptual process:

```text
Prepare New Server
        |
        ▼
Install Cassandra
        |
        ▼
Configure Topology
        |
        ▼
Join Existing Cluster
        |
        ▼
Bootstrap
        |
        ▼
Stream Data
        |
        ▼
Validate Node
```

## 15.2 Streaming

Streaming transfers data between Cassandra nodes.

Imagine moving books from one library to another.

```text
SOURCE NODE
    |
    | Data Transfer
    ▼
NEW NODE
    |
    ▼
Assigned Data
```

Streaming consumes resources:

- Network bandwidth.
- Disk I/O.
- CPU.
- Memory.

A large streaming operation may affect foreground workloads.

Plan capacity and monitor progress.

## 15.3 Decommissioning a Node

Decommissioning is the controlled process of removing a live node from a cluster.

A node should not simply be switched off when its data still needs to be redistributed.

Cassandra provides:

```bash
nodetool decommission
```

Use it only after reviewing the topology and operational prerequisites for the installed version.

## 15.4 Removing an Unavailable Node

An unavailable node may require a different procedure from a healthy node that can decommission itself.

Cassandra provides operations such as:

```bash
nodetool removenode
```

This is not interchangeable with decommission.

Understand the node's actual state and the command's version-specific prerequisites.

## 15.5 Cleanup

After topology changes, nodes may retain data that they no longer own.

Cassandra provides:

```bash
nodetool cleanup
```

Cleanup removes data that is no longer owned by the node.

It can consume significant resources.

Plan it carefully.

## 15.6 Node Lifecycle Command Summary

| Command | Purpose |
|---|---|
| `nodetool status` | Inspect cluster membership |
| `nodetool decommission` | Remove a live node through a controlled operation |
| `nodetool removenode` | Remove an unavailable node through the appropriate procedure |
| `nodetool cleanup` | Remove data no longer owned by a node |
| `nodetool netstats` | Inspect streaming and network activity |
| `nodetool statusbinary` | Inspect native transport status where supported |

Never execute lifecycle commands based solely on their names.

Read the documentation and confirm prerequisites.

### Lab 11 — Node Expansion

In a disposable multi-node cluster:

1. Record baseline topology.
2. Prepare a new node.
3. Configure correct DC and rack.
4. Join the cluster.
5. Observe bootstrap.
6. Monitor streaming.
7. Validate node status.
8. Record results.

Deliverable:

`node-expansion-report.md`

---

# 🧩 CHAPTER 16 — ROLLING RESTARTS AND MAINTENANCE

Production databases need maintenance.

But restarting every node simultaneously may make the service unavailable.

A rolling restart performs maintenance in a controlled sequence.

## 16.1 What Is a Rolling Restart?

Instead of restarting every node together:

```text
BAD IDEA:

N1 → STOP
N2 → STOP
N3 → STOP
```

Restart nodes individually:

```text
N1 → Restart → Validate
       |
       ▼
N2 → Restart → Validate
       |
       ▼
N3 → Restart → Validate
```

The diagram is conceptual.

The safe sequence depends on the topology, availability requirements, maintenance operation and Cassandra documentation.

## 16.2 Before Restarting

Check:

- Cluster health.
- Replica availability.
- Pending operations.
- Repair and compaction state.
- Application workload.
- Available capacity.
- Maintenance window.
- Rollback plan.

## 16.3 After Restarting

Validate:

```bash
nodetool status
```

```bash
nodetool info
```

```bash
nodetool tpstats
```

Also inspect logs and application behaviour.

## 16.4 Maintenance Runbook

Create a document containing:

1. Purpose.
2. Scope.
3. Preconditions.
4. Affected nodes.
5. Safety checks.
6. Execution sequence.
7. Validation.
8. Rollback or recovery.
9. Communication plan.
10. Completion approval.

### Lab 12 — Rolling Restart Planning

Create a safe restart plan for a test cluster.

Do not restart all nodes simultaneously.

Deliverable:

`rolling-restart-runbook.md`

---

# 🧩 CHAPTER 17 — CASSANDRA VERSION AND UPGRADE ENGINEERING

Databases evolve.

New versions may introduce:

- Features.
- Bug fixes.
- Security fixes.
- Performance improvements.
- Behaviour changes.
- Deprecations.

Production engineers must understand upgrades.

## 17.1 Why Upgrade?

Possible reasons:

- Security fixes.
- Compatibility.
- Feature requirements.
- Bug fixes.
- Performance.
- Support lifecycle.

## 17.2 Version Compatibility

Never assume every Cassandra version supports direct upgrades from every older version.

Before upgrading, investigate:

- Current release.
- Target release.
- Supported upgrade path.
- Java compatibility.
- Driver compatibility.
- Schema compatibility.
- Configuration changes.
- SSTable format compatibility.
- Required intermediate releases.

## 17.3 Upgrade Planning

```text
CURRENT VERSION
       |
       ▼
CHECK RELEASE NOTES
       |
       ▼
CHECK UPGRADE PATH
       |
       ▼
VALIDATE JAVA SUPPORT
       |
       ▼
TEST IN STAGING
       |
       ▼
BACKUP AND VERIFY
       |
       ▼
PLAN MAINTENANCE
       |
       ▼
EXECUTE UPGRADE
       |
       ▼
VALIDATE CLUSTER
       |
       ▼
MONITOR
```

## 17.4 Rolling Upgrade

Some Cassandra upgrade paths support rolling upgrades.

However, exact node ordering, compatibility requirements and intermediate-version rules are version-specific.

Do not assume a rolling upgrade is safe merely because the cluster has multiple nodes.

Follow the official upgrade documentation.

## 17.5 Release Notes

Learn to read release notes.

Look for:

- Breaking changes.
- Deprecations.
- Security fixes.
- Known issues.
- Upgrade restrictions.
- Configuration changes.
- Runtime compatibility.

### Lab 13 — Upgrade Research

Select two Cassandra releases.

Prepare a compatibility study.

Document:

- Supported JDK versions.
- Upgrade path.
- Relevant release notes.
- Configuration changes.
- Risks.
- Validation steps.
- Rollback or recovery plan.

Deliverable:

`cassandra-upgrade-analysis.md`

---

# 🧩 CHAPTER 18 — INFRASTRUCTURE AUTOMATION AND CI/CD

Infrastructure automation should be validated like application code.

Why?

A wrong infrastructure change can affect every database node.

## 18.1 What Is CI/CD?

CI/CD stands for Continuous Integration and Continuous Delivery/Deployment.

It automates software and infrastructure workflows.

### Typical Pipeline

```text
Developer Changes
       |
       ▼
Git Commit
       |
       ▼
Automated Validation
       |
       ▼
Review
       |
       ▼
Staging Deployment
       |
       ▼
Integration Tests
       |
       ▼
Production Approval
       |
       ▼
Controlled Deployment
```

## 18.2 Infrastructure Validation

A pipeline may validate:

- Terraform syntax.
- Terraform formatting.
- Ansible syntax.
- YAML formatting.
- Configuration structure.
- Security checks.
- Documentation.
- Deployment scripts.

## 18.3 Example Terraform Validation

```bash
terraform fmt -check
terraform validate
```

`terraform plan` should be reviewed before applying changes.

## 18.4 Example Ansible Validation

```bash
ansible-playbook --syntax-check playbook.yml
```

Syntax validation does not prove that the playbook is safe.

Use staging and appropriate testing.

## 18.5 Git-Based Configuration Management

Store infrastructure configuration in Git.

Benefits:

- Change history.
- Code review.
- Traceability.
- Collaboration.
- Rollback planning.

Never commit real credentials or private keys.

### Lab 14 — Infrastructure CI Pipeline

Create a CI workflow that:

1. Checks Terraform formatting.
2. Validates Terraform.
3. Checks Ansible syntax.
4. Validates YAML.
5. Runs security checks.
6. Validates documentation links where appropriate.

Deliverable:

`.github/workflows/infrastructure-validation.yml`

---

# 🧩 CHAPTER 19 — PRODUCTION DEPLOYMENT VALIDATION

A successful installation does not automatically mean a successful deployment.

We must validate the entire environment.

## 19.1 Cluster Validation

Check:

- Expected node count.
- Node membership.
- Datacenter.
- Rack.
- Token ownership.
- Replication settings.
- Network connectivity.

## 19.2 Storage Validation

Check:

- Data directory.
- Commit-log directory.
- Filesystem capacity.
- Mount points.
- Permissions.
- Disk health.

## 19.3 Application Validation

Check:

- Driver connectivity.
- Authentication.
- Query execution.
- Read/write functionality.
- Connection configuration.
- Failure behaviour.

## 19.4 Operational Validation

Check:

- Startup.
- Shutdown.
- Service management.
- Log access.
- Configuration backups.
- Monitoring integration.

## 19.5 Production Readiness Checklist

```text
INFRASTRUCTURE
[ ] Hardware documented
[ ] Network designed
[ ] Topology validated
[ ] Storage planned

CASSANDRA
[ ] Version validated
[ ] Java compatibility checked
[ ] Configuration reviewed
[ ] Cluster membership healthy

OPERATIONS
[ ] Deployment documented
[ ] Node lifecycle documented
[ ] Upgrade path researched
[ ] Maintenance procedures reviewed

SECURITY
[ ] Network access restricted
[ ] Administrative access controlled
[ ] Secrets protected
[ ] Service permissions reviewed

VALIDATION
[ ] Client connectivity tested
[ ] Replication checked
[ ] Failure scenarios reviewed
[ ] Configuration version-controlled
```

Backup, disaster recovery, detailed security controls and ongoing monitoring will be developed in Modules 02 and 03.

---

# 🧪 PART 20 — PRACTICAL LABORATORY TRACK

This is where theoretical knowledge becomes engineering ability.

| Lab | Practical Task | Main Deliverable |
|---|---|---|
| 01 | Design Cassandra topology | `cluster-topology.md` |
| 02 | Calculate hardware requirements | `capacity-planning.xlsx` |
| 03 | Audit Linux server | `server-audit.sh` |
| 04 | Design Cassandra network | `network-design.md` |
| 05 | Configure Cassandra | `cassandra-config/` |
| 06 | Deploy multi-node cluster | `multi-node-deployment-report.md` |
| 07 | Validate replica placement | `replica-placement-validation.md` |
| 08 | Build infrastructure automation | `cassandra-infrastructure-automation/` |
| 09 | Deploy containerised Cassandra | `docker-cassandra-lab/` |
| 10 | Research Kubernetes deployment | `kubernetes-cassandra-architecture.md` |
| 11 | Add a node | `node-expansion-report.md` |
| 12 | Plan rolling restart | `rolling-restart-runbook.md` |
| 13 | Study version upgrade | `cassandra-upgrade-analysis.md` |
| 14 | Build CI validation | `infrastructure-validation.yml` |

---

# 🏗️ PART 21 — MODULE CAPSTONE PROJECT

# Cassandra Infrastructure Deployment Laboratory

## Project Objective

Build an automated, documented, production-like Cassandra infrastructure environment.

You are not just creating a cluster.

You are creating an environment that another engineer should be able to understand, reproduce and validate.

## 21.1 Project Architecture

```text
                INFRASTRUCTURE CODE
                        |
             ┌──────────┴──────────┐
             |                     |
             ▼                     ▼
          TERRAFORM              ANSIBLE
             |                     |
             ▼                     ▼
        PROVISIONING          CONFIGURATION
             |                     |
             └──────────┬──────────┘
                        |
                        ▼
                  LINUX SERVERS
                        |
                        ▼
                CASSANDRA CLUSTER
                        |
             ┌──────────┼──────────┐
             |          |          |
             ▼          ▼          ▼
           NODE 1     NODE 2     NODE 3
             |          |          |
             └──────────┼──────────┘
                        |
                        ▼
                DEPLOYMENT VALIDATION
                        |
                        ▼
                ENGINEERING REPORT
```

## 21.2 Recommended Technology Stack

| Layer | Technology |
|---|---|
| Database | Apache Cassandra |
| Operating System | Linux |
| Provisioning | Terraform |
| Configuration | Ansible |
| Containers | Docker |
| Orchestration Research | Kubernetes |
| Version Control | Git |
| CI Validation | GitHub Actions |
| Documentation | Markdown |

## 21.3 Project Folder Structure

```text
cassandra-infrastructure-lab/
│
├── terraform/
│   ├── modules/
│   ├── environments/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── ansible/
│   ├── inventory/
│   ├── roles/
│   │   ├── common/
│   │   ├── java/
│   │   └── cassandra/
│   └── playbooks/
│
├── cassandra/
│   ├── config/
│   ├── schema/
│   └── scripts/
│
├── docker/
│
├── kubernetes/
│
├── ci/
│
├── docs/
│   ├── architecture.md
│   ├── topology.md
│   ├── capacity-plan.md
│   ├── network-design.md
│   ├── deployment-guide.md
│   ├── node-lifecycle.md
│   └── upgrade-plan.md
│
├── tests/
│
└── README.md
```

## 21.4 Core Features

### Feature 01 — Infrastructure Inventory

Record:

- Servers.
- IP addresses.
- CPU.
- RAM.
- Storage.
- Datacenters.
- Racks.

### Feature 02 — Automated Provisioning

Create infrastructure using version-controlled configurations.

### Feature 03 — Automated Configuration

Configure Cassandra consistently across nodes.

### Feature 04 — Cluster Deployment

Deploy and validate the cluster.

### Feature 05 — Topology Validation

Verify node membership and topology.

### Feature 06 — Node Lifecycle

Document safe node addition and removal.

### Feature 07 — Upgrade Planning

Create version-specific upgrade documentation.

### Feature 08 — Deployment Report

Generate a report showing:

- Environment.
- Topology.
- Configuration.
- Validation.
- Known limitations.
- Deployment status.

## 21.5 Capstone Completion Criteria

- [ ] Infrastructure architecture documented.
- [ ] Hardware capacity estimated.
- [ ] Network design documented.
- [ ] Cassandra installed.
- [ ] Multi-node cluster operational.
- [ ] Datacenter and rack configuration validated.
- [ ] Replication settings validated.
- [ ] Infrastructure automation implemented.
- [ ] Node lifecycle documented.
- [ ] Upgrade compatibility researched.
- [ ] Deployment validation automated.
- [ ] Repository documentation complete.

---

# 🧠 PART 22 — INDUSTRY ENGINEERING SCENARIOS

## Scenario 01 — E-Commerce Infrastructure

A shopping application expects traffic growth during a major sale.

Questions:

1. How many nodes are required?
2. How will storage growth be estimated?
3. How will nodes be distributed?
4. How will capacity be expanded?
5. How will infrastructure changes be reviewed?

Engineering objective:

Design an expandable Cassandra cluster.

## Scenario 02 — IoT Platform

Thousands of devices continuously generate data.

Questions:

1. What is the expected write volume?
2. What storage throughput is required?
3. How should datacenters be selected?
4. How will nodes be added?
5. How will streaming affect production traffic?

Engineering objective:

Design infrastructure for sustained write workloads.

## Scenario 03 — Multi-Region Application

Users access the application from different geographic locations.

Questions:

1. How many datacenters are needed?
2. How will replica placement work?
3. What is the inter-region latency?
4. What happens when one region becomes unavailable?
5. How will network costs be managed?

Engineering objective:

Design a multi-datacenter topology.

## Scenario 04 — Infrastructure Migration

A company wants to move Cassandra from one infrastructure platform to another.

Questions:

1. What is the source topology?
2. What is the destination topology?
3. How will data be migrated?
4. How will consistency be validated?
5. What is the rollback strategy?
6. How will downtime be controlled?

Engineering objective:

Create a safe infrastructure migration plan.

---

# 🎤 PART 23 — INTERVIEW PREPARATION

## Beginner Questions

**Q1. What is infrastructure?**

Infrastructure is the hardware, software, network and services required to run an application.

**Q2. What is a server?**

A computer that provides services or resources to other systems.

**Q3. What is a Cassandra cluster?**

A group of Cassandra nodes working together as a distributed database.

**Q4. What is a node?**

An individual Cassandra instance participating in the cluster.

**Q5. What is a datacenter?**

A logical grouping of Cassandra nodes.

**Q6. What is a rack?**

A topology grouping used to represent a failure domain.

**Q7. What is a seed node?**

A node used to help cluster members discover the cluster.

**Q8. Is a seed node a master node?**

No. Cassandra uses a peer-to-peer architecture.

**Q9. What is a snitch?**

A component that provides topology information such as datacenter and rack.

**Q10. What is NetworkTopologyStrategy?**

A replication strategy that supports per-datacenter replication configuration and topology-aware placement.

## Intermediate Questions

**Q11. Why is rack awareness important?**

It helps distribute replicas across configured failure domains.

**Q12. Why is hardware planning important?**

Insufficient resources can cause performance and reliability problems, while excessive resources increase cost.

**Q13. Why is disk capacity planning more than calculating logical data size?**

Because replication, compression, indexes, snapshots, compaction and operational headroom affect actual storage requirements.

**Q14. What is Infrastructure as Code?**

Defining infrastructure through version-controlled configuration.

**Q15. What is Terraform?**

A tool for provisioning and managing infrastructure resources.

**Q16. What is Ansible?**

A tool for configuration management and automation.

**Q17. What is a rolling restart?**

Restarting cluster nodes in a controlled sequence rather than simultaneously.

**Q18. What is bootstrap?**

The process through which a new Cassandra node joins the cluster and obtains its assigned data.

**Q19. What is streaming?**

The transfer of data between Cassandra nodes.

**Q20. What is decommissioning?**

The controlled removal of a live Cassandra node.

## Advanced Questions

**Q21. Why should seed nodes not be treated as master nodes?**

Because Cassandra uses peer-to-peer coordination and seed nodes primarily assist cluster discovery.

**Q22. What should be checked before adding a Cassandra node?**

Topology, capacity, configuration, network connectivity, compatibility and cluster health.

**Q23. Why can node bootstrap affect performance?**

Because streaming consumes network, CPU and disk resources.

**Q24. Why is a rolling restart not automatically safe?**

Because safety depends on replica availability, topology, consistency requirements and the operation being performed.

**Q25. Why should Cassandra upgrade paths be checked?**

Because supported upgrade paths and compatibility constraints vary by release.

**Q26. Why should Cassandra configuration be version-controlled?**

To improve consistency, traceability, review and reproducibility.

**Q27. Why is Kubernetes StatefulSet relevant to Cassandra?**

It provides stable identities and persistent storage associations for stateful workloads.

**Q28. Why is restarting a Kubernetes pod not equivalent to decommissioning a Cassandra node?**

Because container lifecycle and Cassandra topology lifecycle are different systems with different responsibilities.

**Q29. What is configuration drift?**

A difference between intended configuration and actual infrastructure configuration.

**Q30. What is a production deployment validation?**

A structured verification that infrastructure, cluster topology, configuration and application connectivity meet deployment requirements.

---

# 💻 PART 24 — PROGRAMMING AND AUTOMATION CHALLENGES

## Challenge 01 — Server Inventory Collector

Write a Bash script that collects:

- OS.
- Kernel.
- CPU.
- RAM.
- Storage.
- Network interfaces.

Save the results to a timestamped file.

## Challenge 02 — Cluster Health Parser

Build a Python application that accepts a saved `nodetool status` output and extracts:

- Node address.
- Datacenter.
- Rack.
- Status.
- State.
- Load.

Do not assume every possible `nodetool status` output has identical formatting.

## Challenge 03 — Infrastructure Configuration Validator

Create a Python script that checks:

- Required configuration keys.
- Duplicate node addresses.
- Missing rack names.
- Missing datacenter names.
- Invalid seed addresses.

## Challenge 04 — Capacity Calculator

Build a calculator that estimates:

- Logical dataset size.
- Replication overhead.
- Growth.
- Storage headroom.
- Approximate required capacity.

Clearly label estimates and assumptions.

## Challenge 05 — Deployment Report Generator

Build a Python application that converts infrastructure inventory into a Markdown report.

## Challenge 06 — Upgrade Compatibility Tracker

Create a small version-tracking tool that records:

- Current Cassandra version.
- Target Cassandra version.
- JDK version.
- Upgrade documentation.
- Compatibility findings.
- Approval status.

---

# 📝 PART 25 — KNOWLEDGE ASSESSMENT

## MCQ 01

What is a Cassandra node?

A. A single database table.  
B. An individual Cassandra instance.  
C. A CQL query.  
D. A storage format.

**Answer: B**

## MCQ 02

What is the primary purpose of a seed node?

A. Permanent master coordination.  
B. Cluster discovery assistance.  
C. Backup storage.  
D. Query caching.

**Answer: B**

## MCQ 03

Which strategy supports per-datacenter replication configuration?

A. SimpleStrategy.  
B. NetworkTopologyStrategy.  
C. RoundRobinStrategy.  
D. RandomStrategy.

**Answer: B**

## MCQ 04

What does bootstrap do?

A. Deletes all data.  
B. Helps a new node join and obtain assigned data.  
C. Disables replication.  
D. Removes the cluster.

**Answer: B**

## MCQ 05

Which command displays Cassandra cluster status?

A. `nodetool status`  
B. `git status`  
C. `docker status`  
D. `java status`

**Answer: A**

## MCQ 06

What does Terraform primarily help with?

A. Infrastructure provisioning.  
B. Query execution.  
C. SSTable compaction.  
D. CQL parsing.

**Answer: A**

## MCQ 07

What is Ansible commonly used for?

A. Configuration management and automation.  
B. Database replication.  
C. Query indexing.  
D. Token generation.

**Answer: A**

## MCQ 08

What does `nodetool decommission` do?

A. Removes a live node through a controlled operation.  
B. Creates a snapshot.  
C. Restarts all nodes.  
D. Changes the database password.

**Answer: A**

## MCQ 09

What is the main purpose of persistent storage in a database container?

A. Change container colours.  
B. Preserve data beyond container lifecycle events.  
C. Increase network bandwidth.  
D. Replace replication.

**Answer: B**

## MCQ 10

Why should Cassandra upgrade compatibility be checked?

A. Every version supports every upgrade path.  
B. Upgrade requirements differ across releases.  
C. Java is unnecessary.  
D. Node topology is irrelevant.

**Answer: B**

---

# 📚 PART 26 — GLOSSARY

| Term | Meaning |
|---|---|
| Infrastructure | Resources required to operate software |
| Server | Computer providing services |
| Virtual Machine | Software-defined computer |
| Container | Isolated application execution environment |
| Cloud | Provider-managed computing infrastructure |
| Cluster | Group of Cassandra nodes |
| Node | Cassandra instance |
| Datacenter | Logical node grouping |
| Rack | Topology and failure-domain grouping |
| Seed Node | Cluster discovery helper |
| Snitch | Topology information provider |
| Replication Factor | Number of replicas within a replication scope |
| NetworkTopologyStrategy | Topology-aware replication strategy |
| Bootstrap | New-node joining process |
| Streaming | Inter-node data transfer |
| Decommission | Controlled removal of a live node |
| Cleanup | Removal of data no longer owned by a node |
| Infrastructure as Code | Infrastructure defined using code/configuration |
| Terraform | Infrastructure provisioning tool |
| Ansible | Configuration management tool |
| Docker | Container platform |
| Kubernetes | Container orchestration platform |
| StatefulSet | Kubernetes controller for stateful workloads |
| Persistent Volume | Persistent storage resource |
| Rolling Restart | Controlled sequential restart |
| Upgrade | Transition to a newer software release |
| Configuration Drift | Difference between intended and actual configuration |
| Capacity Planning | Estimation of resource requirements |
| IOPS | Storage operations per second |
| Bandwidth | Data transfer capacity |
| Latency | Time taken for communication or processing |

---

# 📖 PART 27 — OFFICIAL DOCUMENTATION AND LEARNING RESOURCES

Always prefer official documentation for production procedures.

### Apache Cassandra

- Documentation: https://cassandra.apache.org/doc/latest/
- Source repository: https://github.com/apache/cassandra
- Configuration: https://cassandra.apache.org/doc/latest/cassandra/managing/configuration/index.html
- Operations: https://cassandra.apache.org/doc/latest/cassandra/managing/

### Infrastructure

- Terraform: https://developer.hashicorp.com/terraform/docs
- Ansible: https://docs.ansible.com/
- Docker: https://docs.docker.com/
- Kubernetes: https://kubernetes.io/docs/

### Linux

- Linux kernel documentation: https://docs.kernel.org/
- systemd documentation: https://www.freedesktop.org/software/systemd/man/

### Version Compatibility

For every Cassandra deployment:

1. Check the exact Cassandra release.
2. Check supported Java versions.
3. Read release notes.
4. Verify upgrade restrictions.
5. Check driver compatibility.
6. Test configuration in staging.

---

# 🏁 PART 28 — MODULE COMPLETION CHECKLIST

## Infrastructure Fundamentals

- [ ] Understand infrastructure.
- [ ] Understand servers.
- [ ] Understand VMs.
- [ ] Understand containers.
- [ ] Understand cloud infrastructure.
- [ ] Understand deployment environments.

## Cassandra Architecture

- [ ] Understand cluster architecture.
- [ ] Understand nodes.
- [ ] Understand datacenters.
- [ ] Understand racks.
- [ ] Understand seed nodes.
- [ ] Understand snitches.
- [ ] Understand replication topology.

## Capacity Planning

- [ ] Understand CPU requirements.
- [ ] Understand RAM requirements.
- [ ] Understand storage planning.
- [ ] Understand IOPS.
- [ ] Understand network bandwidth.
- [ ] Estimate replication overhead.
- [ ] Estimate storage growth.

## Linux Engineering

- [ ] Inspect system information.
- [ ] Understand service users.
- [ ] Understand permissions.
- [ ] Understand time synchronisation.
- [ ] Understand memory management.
- [ ] Understand file descriptor limits.

## Network Engineering

- [ ] Understand IP addresses.
- [ ] Understand DNS.
- [ ] Understand private networking.
- [ ] Understand firewalls.
- [ ] Understand network latency.
- [ ] Document required communication paths.

## Deployment

- [ ] Install compatible Java.
- [ ] Install Cassandra.
- [ ] Configure cluster identity.
- [ ] Configure node addresses.
- [ ] Configure seeds.
- [ ] Configure datacenter and rack.
- [ ] Deploy multiple nodes.
- [ ] Validate cluster health.

## Infrastructure Automation

- [ ] Understand Terraform.
- [ ] Understand Ansible.
- [ ] Understand infrastructure state.
- [ ] Understand configuration management.
- [ ] Understand Git-based infrastructure.
- [ ] Build validation pipelines.

## Advanced Operations

- [ ] Understand Docker deployment.
- [ ] Understand Kubernetes StatefulSets.
- [ ] Understand node bootstrap.
- [ ] Understand streaming.
- [ ] Understand decommissioning.
- [ ] Understand cleanup.
- [ ] Plan rolling restarts.
- [ ] Research Cassandra upgrade paths.

## Capstone

- [ ] Deploy infrastructure.
- [ ] Automate configuration.
- [ ] Validate topology.
- [ ] Document deployment.
- [ ] Demonstrate node expansion.
- [ ] Prepare maintenance runbooks.
- [ ] Validate infrastructure configuration.
- [ ] Complete project documentation.

---

# 🎯 FINAL ENGINEERING CHALLENGE

Imagine a company approaches you.

They say:

> We want to deploy an Apache Cassandra cluster for our online learning platform. The platform must support growing traffic, distributed data and future infrastructure expansion.

Your task:

Design the complete infrastructure.

### Requirements

```text
APPLICATION:
Online Learning Platform

DATABASE:
Apache Cassandra

TOPOLOGY:
Two Datacenters

NODES:
Three per Datacenter

REPLICATION:
RF 3 per Datacenter

INFRASTRUCTURE:
Linux Servers

AUTOMATION:
Terraform + Ansible

DEPLOYMENT:
Version-controlled and repeatable
```

### Your Engineering Deliverables

1. Architecture diagram.
2. Node inventory.
3. Hardware capacity estimate.
4. Network design.
5. Cassandra configuration strategy.
6. Replication design.
7. Deployment automation.
8. Cluster validation report.
9. Node lifecycle runbook.
10. Upgrade planning document.

### Evaluation Criteria

| Area | What Is Evaluated |
|---|---|
| Architecture | Correct topology |
| Infrastructure | Resource planning |
| Networking | Connectivity and isolation |
| Cassandra | Correct configuration |
| Automation | Reproducibility |
| Operations | Safe lifecycle procedures |
| Documentation | Clarity and completeness |

**Do not invent benchmark results or claim a deployment is production-ready without validating it.**

---

# 🚀 WHAT COMES NEXT?

## LEVEL 05 — MODULE 02
# Monitoring, Observability and Performance Operations

Next, we will move from building the infrastructure to understanding what is happening inside it.

We will investigate:

- Cassandra metrics.
- JMX.
- Prometheus.
- Grafana.
- Logging.
- Distributed tracing.
- Alert engineering.
- Cluster health.
- Performance investigation.
- Capacity monitoring.
- Operational dashboards.

The central question will become:

**"Our Cassandra cluster is running. But how do we know whether it is healthy, overloaded, slow or heading towards failure?"** 🧐

---

# 🏆 MODULE 01 — FINAL STATUS

**Level:** 05 — Operate

**Module:** 01 of 03

**Name:** Cluster Deployment and Infrastructure Engineering

**Primary Focus:** Infrastructure design, deployment, automation, cluster topology, node lifecycle and maintenance.

**Expected Outcome:** Ability to design, deploy, configure, validate and maintain a production-like Cassandra infrastructure environment.

> 💡 Remember, engineer:
>
> Installing a database makes it run.
>
> Designing its infrastructure makes it sustainable.
>
> Automating its deployment makes it repeatable.
>
> Understanding its lifecycle makes it operable.
>
> That's the difference between simply running Cassandra and engineering a Cassandra platform. 🚀❤️
