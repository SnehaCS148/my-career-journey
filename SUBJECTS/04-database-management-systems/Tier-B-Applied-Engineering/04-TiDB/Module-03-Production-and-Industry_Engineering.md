# 🐯 TiDB — Module 03
## Production & Industry Engineering

> 🌸 **Our mission:** Learn how to operate TiDB as a real production database — where thousands of users may be working, data matters, failures happen, and saying "it works on my laptop" is not an acceptable engineering report. 😂

---

# 🗺️ 00. Complete Module Roadmap

In Module 01, we understood TiDB's architecture.

In Module 02, we learned to design schemas, write queries, optimize performance, and integrate applications.

Now we are entering production engineering.

| No. | Topic | What we will master |
|---|---|---|
| 01 | Production Architecture | Production environments, deployment models, cluster topology, infrastructure planning |
| 02 | Deployment Engineering | TiUP, configuration, topology files, deployment validation |
| 03 | High Availability | Failures, redundancy, quorum, failover, leader election, replica placement |
| 04 | Scaling and Capacity Planning | Scale-out, scale-in, compute and storage scaling, workload estimation |
| 05 | Cluster Maintenance | Rolling upgrades, patching, maintenance windows, component replacement |
| 06 | Backup Engineering | Full backups, incremental backups, snapshots, BR, storage destinations |
| 07 | Disaster Recovery | PITR, RPO, RTO, recovery architecture, disaster simulations |
| 08 | Monitoring and Observability | Prometheus, Grafana, metrics, logs, tracing, alerting |
| 09 | Production Troubleshooting | Slow queries, node failures, disk pressure, network problems, latency |
| 10 | Security Engineering | Authentication, authorization, RBAC, TLS, encryption at rest, secrets |
| 11 | Resource Management | Resource groups, RU, workload isolation, quotas, throttling |
| 12 | Data Placement and Topology | Availability zones, racks, placement rules, geographical distribution |
| 13 | Data Migration | TiDB Lightning, TiDB Data Migration, DM, migration validation |
| 14 | Production Reliability | SLO, SLA, error budgets, capacity, incident response |
| 15 | Cost and Operational Engineering | Resource efficiency, storage planning, workload optimization |
| 16 | Production Project | Design and operate a production-ready TiDB environment |

Let's start. ☕❤️

---

# 01. 🏢 Understanding Production Database Architecture

## 1.1 What is a production environment?

Imagine you build a shopping application.

You test it on your laptop.

You create a customer, add a product, place an order, and everything works.

Wonderful! 🎉

Now imagine 50,000 people start using it.

They are simultaneously:

- Logging in.
- Searching for products.
- Placing orders.
- Making payments.
- Updating their profiles.
- Checking delivery status.

Suddenly, your little application has become a serious system.

The environment where real users use a system for actual business operations is called the **production environment**.

Production systems must consider:

1. Availability — can users access the system?
2. Reliability — does it work correctly over time?
3. Durability — does committed data survive failures?
4. Security — is information protected?
5. Performance — does the system respond quickly enough?
6. Scalability — can it handle increasing demand?
7. Recoverability — can it recover after a disaster?

These are not optional decorations. They are engineering requirements.

## 1.2 Development, testing, staging, and production

Professional software environments are commonly separated into different stages.

### Development environment

This is where developers build features and experiment.

Example:

```text
Developer Laptop
      |
      v
Local TiDB
      |
      v
Test Application
```

Data may be artificial or disposable.

### Testing environment

This environment verifies whether the application behaves correctly.

Testing includes:

- Unit testing.
- Integration testing.
- Database compatibility testing.
- Transaction testing.
- Performance testing.

A unit test checks a small isolated piece of functionality.

An integration test checks whether multiple components work together.

### Staging environment

Staging resembles production as closely as practical.

It is used to test releases before they reach real users.

For example, you might deploy a new application version and verify that its SQL queries, migrations, and transaction behavior work correctly.

### Production environment

This is where actual business operations happen.

Production data must be protected.

A developer should never casually experiment with destructive SQL against a production database.

```text
Development
     |
     v
Testing
     |
     v
Staging
     |
     v
Production
```

This sequence reduces the chance of introducing an untested change into a live system.

## 1.3 What is a production topology?

A topology describes how components are arranged and connected.

In a TiDB deployment, a topology includes:

- TiDB Server instances.
- TiKV instances.
- PD instances.
- TiFlash instances, if required.
- TiProxy instances, if required.
- Monitoring components.
- Backup infrastructure.

A simple logical production topology might look like:

```text
                   Applications
                        |
                        v
                 Load Balancer
                        |
              +---------+---------+
              |                   |
              v                   v
           TiDB-1              TiDB-2
              |                   |
              +---------+---------+
                        |
                        v
                    PD Cluster
                        |
              +---------+---------+
              |                   |
              v                   v
            TiKV-1              TiKV-2
              |
              v
            TiKV-3

          Optional TiFlash Nodes

          Monitoring Infrastructure

          Backup Storage
```

This is a simplified logical diagram, not a deployment specification.

A real deployment must account for failure domains, network connectivity, storage performance, resource isolation, and replica placement.

## 1.4 What is a failure domain?

A failure domain is a group of infrastructure resources that can fail together because they share a common dependency.

Examples:

- One physical server.
- One rack.
- One availability zone.
- One data center.
- One geographical region.

Suppose three TiKV replicas are placed on three different machines.

That protects against a single machine failure.

But what if all three machines are inside the same rack?

A rack-level power failure could affect all three.

Therefore, production topology should distribute replicas across independent failure domains whenever the infrastructure allows it.

This is called **failure isolation**.

## 1.5 What is an availability zone?

An availability zone, or AZ, is an isolated infrastructure location within a cloud region.

Cloud providers use availability zones to reduce the risk that one local infrastructure failure affects every service.

Example:

```text
Cloud Region
   |
   +---- Availability Zone A
   |          |
   |          +---- TiKV-1
   |
   +---- Availability Zone B
   |          |
   |          +---- TiKV-2
   |
   +---- Availability Zone C
              |
              +---- TiKV-3
```

If the zones are genuinely independent, this arrangement provides better protection against a single-zone failure.

However, network latency and cross-zone costs must also be considered.

## 1.6 Production architecture is not just "more servers"

Adding machines does not automatically make a system highly available.

A production design must answer:

- Where are replicas located?
- What happens if a leader fails?
- What happens if a whole zone fails?
- Can the remaining replicas form a quorum?
- Is the application endpoint still available?
- Can the cluster recover without data loss?
- Are backups stored outside the primary failure domain?

That is production architecture.

---

# 02. 🚀 Deployment Engineering with TiUP

We now move from architecture diagrams to deployment operations.

## 2.1 What is TiUP?

TiUP is a package manager and cluster-management tool in the TiDB ecosystem.

It helps administrators manage TiDB components and clusters.

Depending on the deployment and component, TiUP can help with:

- Installing component versions.
- Deploying a cluster.
- Starting and stopping components.
- Inspecting cluster status.
- Scaling cluster capacity.
- Upgrading cluster versions.
- Running cluster-management operations.

Think of TiUP as a control toolbox for operating a self-managed TiDB cluster.

It does not replace understanding the infrastructure.

## 2.2 Self-managed vs managed deployment

There are two broad operational approaches.

### Self-managed TiDB

You operate TiDB on your own infrastructure.

You are responsible for:

- Servers.
- Operating systems.
- Network.
- Storage.
- Deployment.
- Upgrades.
- Monitoring.
- Backups.
- Security.
- Recovery.

This gives significant infrastructure control, but it also creates operational responsibility.

### Managed TiDB

A managed database service handles many infrastructure operations for you.

Depending on the service and plan, the provider may manage:

- Provisioning.
- Infrastructure maintenance.
- Monitoring.
- Backups.
- Scaling.
- Availability operations.

You still remain responsible for application-level decisions such as schema design, permissions, query performance, and data correctness.

**Important:** A managed service does not eliminate the need for database engineering. It changes which operational responsibilities belong to you.

## 2.3 What infrastructure does TiDB need?

A self-managed deployment needs suitable resources for its components.

### CPU

CPU performs computation.

Examples:

- SQL parsing.
- Query optimization.
- Query execution.
- Raft processing.
- Compression.
- Compaction.
- Background tasks.

### RAM

RAM is fast temporary working memory.

It is used for:

- Query execution.
- Caching.
- Sorting.
- Hash joins.
- Aggregations.
- Internal data structures.

Insufficient memory can cause performance degradation or process failures.

### Storage

Storage retains database files.

For TiKV, storage performance matters because database reads, writes, logs, and compaction depend on it.

Important storage characteristics include:

- Capacity.
- Read latency.
- Write latency.
- IOPS.
- Throughput.
- Endurance.
- Failure protection.

IOPS means input/output operations per second.

It measures how many storage operations a device can perform in a given period.

Throughput measures how much data can be transferred per unit of time.

### Network

TiDB is distributed, so network performance is critical.

Components communicate through network connections.

Poor network performance can increase:

- Query latency.
- Raft replication delay.
- Transaction commit latency.
- Scheduling delays.
- Recovery time.

Network bandwidth is the amount of data that can be transferred.

Network latency is the time taken for communication.

A high-bandwidth network can still have high latency. They are different properties.

## 2.4 What is a deployment topology file?

A topology file describes where cluster components should be deployed and how they should be configured.

For example, a simplified TiUP topology might describe:

```yaml
global:
  user: tidb
  ssh_port: 22
  deploy_dir: /tidb-deploy
  data_dir: /tidb-data

monitored:
  node_exporter_port: 9100
  blackbox_exporter_port: 9115

server_configs: {}

pd_servers:
  - host: 10.0.0.11

tidb_servers:
  - host: 10.0.0.21
  - host: 10.0.0.22

tikv_servers:
  - host: 10.0.0.31
  - host: 10.0.0.32
  - host: 10.0.0.33
```

This is an illustrative fragment, not a complete production-ready topology file.

A real topology must include the required number of PD instances, correct data directories, ports, monitoring configuration, storage labels, and other version-specific settings.

## 2.5 Pre-deployment validation

Before deployment, check:

1. Operating system compatibility.
2. CPU and memory capacity.
3. Disk space.
4. Disk performance.
5. Network connectivity.
6. Hostname resolution.
7. SSH access.
8. Required ports.
9. Time synchronization.
10. Firewall rules.
11. File permissions.
12. Software dependencies.

### Why time synchronization matters

Distributed systems rely on time-related mechanisms.

TiDB's transaction timestamps are allocated through its timestamp service, and distributed components also use system clocks for operational purposes.

Poor clock synchronization can complicate monitoring, logs, certificates, and troubleshooting.

Use a reliable time synchronization service such as NTP or an appropriate cloud time service.

Do not confuse wall-clock time with TiDB's logical transaction timestamp mechanism.

## 2.6 Typical TiUP deployment workflow

A high-level workflow looks like:

```text
Prepare Infrastructure
        |
        v
Install TiUP
        |
        v
Create Topology File
        |
        v
Validate Hosts
        |
        v
Deploy Components
        |
        v
Start Cluster
        |
        v
Verify Cluster Health
        |
        v
Configure Monitoring
        |
        v
Configure Backup
```

Some common TiUP cluster commands are:

```bash
tiup cluster list
```

Lists managed clusters.

```bash
tiup cluster display <cluster-name>
```

Displays cluster status and component information.

```bash
tiup cluster check <topology.yaml>
```

Checks deployment requirements described by the topology.

```bash
tiup cluster deploy <cluster-name> <version> <topology.yaml>
```

Deploys a cluster using a topology definition.

```bash
tiup cluster start <cluster-name>
```

Starts the cluster.

These commands are operational examples. Always check the installed TiUP version and official documentation before running commands against real infrastructure.

## 2.7 Deployment verification

A successful deployment command does not prove that the system is production-ready.

Verify:

- Every expected component is running.
- PD members can communicate.
- TiKV stores are healthy.
- Regions have the expected replica availability.
- TiDB SQL connections work.
- SQL queries execute correctly.
- Monitoring receives metrics.
- Backup storage is accessible.
- TLS and authentication are configured.

A healthy deployment is one that passes operational verification, not merely one that starts successfully.

---

# 03. 🛡️ High Availability Engineering

This is one of the most important production topics.

## 3.1 What is availability?

Availability describes whether a service is accessible and able to perform its intended function.

Suppose your application needs a database.

If the database is unavailable, users may be unable to:

- Log in.
- Place orders.
- Retrieve account information.
- Make payments.

Availability is therefore a business requirement.

## 3.2 What is high availability?

High availability, commonly abbreviated HA, is the ability of a system to continue providing service despite certain failures.

The key word is **certain**.

No system can guarantee that every imaginable failure will have no impact.

High availability is achieved through:

- Redundancy.
- Replication.
- Failure detection.
- Failover.
- Recovery mechanisms.
- Appropriate topology.

## 3.3 Redundancy

Redundancy means having additional components that can take over or maintain service when another component fails.

Example:

```text
Without Redundancy:

Application
    |
    v
  TiDB-1
    |
    v
If TiDB-1 fails -> Service interruption


With Redundancy:

Application
    |
    v
Load Balancer
    |
    +---- TiDB-1
    |
    +---- TiDB-2
    |
    +---- TiDB-3
```

If one TiDB SQL server fails, another healthy instance may continue serving application traffic.

Remember: TiDB servers are stateless SQL-layer instances, but the cluster's overall availability also depends on PD, TiKV, network, and other required services.

## 3.4 Replication

Replication means maintaining copies of data on multiple nodes.

TiKV uses Raft replication for Region data.

Suppose a Region has three replicas:

```text
Region R1
   |
   +---- Replica A
   |
   +---- Replica B
   |
   +---- Replica C
```

These replicas belong to a Raft group.

One replica is the leader.

The others are followers.

The leader coordinates writes and replication.

## 3.5 What is quorum?

Quorum is the minimum number of participating replicas required to reach a majority decision.

For a Raft group with N voting members:

```text
Quorum = floor(N / 2) + 1
```

Let's calculate.

| Voting replicas | Required quorum |
|---:|---:|
| 1 | 1 |
| 3 | 2 |
| 5 | 3 |
| 7 | 4 |

For three voting replicas:

```text
Replica A
Replica B
Replica C

Required majority = 2
```

If one replica fails, two remain.

The group can still maintain a majority.

If two replicas fail, only one remains.

The group cannot form a majority.

This is why three replicas can tolerate one voting-replica failure, while five can tolerate two, assuming the remaining members can communicate and the rest of the cluster is healthy.

## 3.6 What is Raft leader election?

A Raft group elects a leader to coordinate replication.

A leader may become unavailable because of:

- Server failure.
- Network interruption.
- Process crash.
- Severe resource exhaustion.

The remaining voting members can elect another leader if they can communicate and form a quorum.

Conceptually:

```text
Before Failure:

A = Leader
B = Follower
C = Follower

       A
      / \
     B   C


After A Fails:

B = New Leader
C = Follower

     B
     |
     C
```

Leader election is a protocol operation, not an application-level manual selection.

## 3.7 What is failover?

Failover is the process of moving service responsibility from a failed component to a healthy alternative.

Examples:

- A failed TiDB endpoint is removed from load balancing.
- A Raft group elects a new leader.
- A failed PD member is replaced by another healthy PD member.
- An application reconnects to a healthy TiDB server.

Different components have different failover mechanisms.

Do not treat failover as one single operation.

## 3.8 What happens if a TiDB server fails?

TiDB servers are stateless SQL compute nodes.

If one TiDB instance fails:

1. Its existing client connections may break.
2. The load balancer or service-discovery mechanism should stop routing new connections to it.
3. Applications should reconnect to a healthy TiDB instance.
4. Other TiDB instances can continue serving queries if the required cluster services remain available.

Applications must handle connection loss and retry appropriate operations safely.

## 3.9 What happens if a TiKV node fails?

Suppose a Region has three replicas distributed across three TiKV stores.

One store fails.

The remaining two replicas may still have a quorum.

The Region can continue operating, subject to the overall health of the cluster and successful leader availability.

PD monitors cluster state and schedules replica recovery when possible.

If a store is permanently unavailable, PD can schedule replacement replicas on other suitable stores.

## 3.10 What happens if PD fails?

PD is responsible for cluster metadata, scheduling, and timestamp services.

A production deployment normally uses multiple PD members in a highly available configuration.

A minority PD failure can be tolerated if the remaining PD members retain quorum.

If PD loses quorum, critical cluster-management and timestamp-related operations can be affected.

Therefore, PD is not a component that should be deployed casually on one isolated machine in a production environment.

## 3.11 High availability does not replace backups

This is extremely important.

Imagine a user accidentally runs:

```sql
DELETE FROM orders;
```

The deletion may be replicated to all healthy replicas.

Replication faithfully copies the change.

It does not understand that the user made a mistake.

So:

- Replication protects against certain hardware and node failures.
- Backups protect against data loss and accidental changes.
- PITR helps recover to an earlier logical point in time.

A reliable system needs both availability and recoverability.

---

# 04. 📈 Scaling and Capacity Planning

A database that works with 10,000 rows may behave very differently with 10 billion rows.

Production engineers must think about future demand.

## 4.1 What is scalability?

Scalability is the ability of a system to handle increasing workloads by adding or improving resources.

Two major forms exist.

### Vertical scaling

Vertical scaling means increasing the resources of an existing machine.

For example:

```text
Before:
4 CPU cores
16 GB RAM

After:
16 CPU cores
64 GB RAM
```

This gives the existing node more capacity.

### Horizontal scaling

Horizontal scaling means adding more machines.

For example:

```text
Before:
TiDB-1
TiKV-1

After:
TiDB-1
TiDB-2
TiDB-3

TiKV-1
TiKV-2
TiKV-3
TiKV-4
```

TiDB's architecture separates compute and storage, which allows different components to be scaled independently.

## 4.2 Scale out vs scale in

### Scale out

Add capacity.

Examples:

- Add another TiDB server.
- Add TiKV stores.
- Add TiFlash nodes.

### Scale in

Remove capacity.

Examples:

- Remove an unnecessary TiDB instance.
- Reduce excess TiKV capacity.
- Remove an unused TiFlash instance.

Scale-in requires more care because removing storage capacity can require data movement and replica rebalancing.

Never remove a storage node simply because it looks idle.

First verify replica placement, available space, and cluster health.

## 4.3 Scaling TiDB compute

TiDB servers process SQL requests.

If SQL computation is the bottleneck, adding TiDB instances may help.

Signs of possible compute pressure:

- High CPU usage on TiDB nodes.
- Increased query latency.
- Excessive concurrency.
- SQL execution bottlenecks.

However, adding TiDB servers will not solve every problem.

If the real bottleneck is TiKV disk latency, adding SQL nodes may accomplish very little.

## 4.4 Scaling TiKV storage

TiKV stores distributed data.

Adding TiKV capacity can help when storage resources are insufficient.

Benefits may include:

- More storage capacity.
- More storage processing capacity.
- Better distribution of Regions.
- Additional resources for read and write workloads.

But adding TiKV nodes also creates data movement.

PD schedules Regions to balance the cluster.

During this process, network and disk resources are consumed.

Therefore, scaling is not always instantaneous.

## 4.5 Scaling TiFlash

TiFlash serves analytical workloads.

If analytical queries are consuming excessive resources or the columnar storage capacity is insufficient, additional TiFlash capacity may be appropriate.

The objective may be to improve:

- Analytical throughput.
- Query concurrency.
- Storage capacity.
- Workload isolation.

## 4.6 What is capacity planning?

Capacity planning estimates the infrastructure required to support future workloads.

It considers:

- Current data size.
- Data growth rate.
- Read QPS.
- Write QPS.
- Transaction rate.
- Query complexity.
- Peak concurrency.
- Backup requirements.
- Replication overhead.
- Storage headroom.

QPS means queries per second.

TPS means transactions per second.

Concurrency is the number of operations executing or waiting at overlapping times.

### Example: estimating storage

Suppose your logical dataset is 2 TB.

You use three TiKV replicas.

A rough first estimate of raw replicated data capacity is:

```text
2 TB × 3 = 6 TB
```

But this is not the final disk requirement.

You must also consider:

- Index storage.
- RocksDB overhead.
- Compaction.
- Temporary space.
- Logs.
- Operational headroom.
- Growth.
- Backup storage.

Do not size a production cluster to exactly 6 TB.

It needs safe operational margin.

## 4.7 Storage headroom

Headroom is spare capacity available for growth and temporary operations.

Suppose a disk has 1 TB capacity.

If it is already 990 GB full, it has very little headroom.

This is dangerous because database operations may require additional space for:

- Compaction.
- Snapshot processing.
- Temporary files.
- Recovery.
- Data movement.

A production system should have defined disk-usage alerts and capacity thresholds.

The correct thresholds depend on workload, storage type, and operational policy.

## 4.8 Benchmarking before scaling

A benchmark measures system behavior under a defined workload.

It can measure:

- Throughput.
- Latency.
- CPU utilization.
- Disk utilization.
- Network traffic.
- Error rate.

For example, if query latency increases at 2,000 requests per second, you need to determine why.

Possible causes:

- SQL CPU saturation.
- Storage I/O saturation.
- Lock contention.
- Network bottlenecks.
- Inefficient query plans.
- Resource-group throttling.

A benchmark should resemble real application traffic as closely as practical.

An artificial benchmark can produce misleading results.

---

# 05. 🔧 Cluster Maintenance and Rolling Upgrades

Production systems need maintenance.

Software needs patches.

Hardware fails.

Configuration changes are necessary.

The challenge is performing these operations without unnecessary service interruption.

## 5.1 What is maintenance?

Maintenance is planned work performed to keep a system secure, reliable, and healthy.

Examples:

- Operating-system updates.
- Database patches.
- Software upgrades.
- Certificate rotation.
- Storage replacement.
- Configuration changes.
- Hardware replacement.

## 5.2 What is a rolling upgrade?

A rolling upgrade updates cluster components gradually instead of stopping the entire cluster at once.

Conceptually:

```text
Initial State:

Node A -> Old Version
Node B -> Old Version
Node C -> Old Version

        |
        v

Upgrade Node A

Node A -> New Version
Node B -> Old Version
Node C -> Old Version

        |
        v

Upgrade Node B

Node A -> New Version
Node B -> New Version
Node C -> Old Version

        |
        v

Upgrade Node C

Node A -> New Version
Node B -> New Version
Node C -> New Version
```

This can maintain service availability when the upgrade procedure, component compatibility, and cluster health permit it.

A rolling upgrade is not a guarantee of zero disruption.

Existing connections may be interrupted, leaders may move, and applications may need to reconnect.

## 5.3 Why upgrade compatibility matters

Imagine upgrading TiDB but leaving an incompatible component version running.

Different components communicate through defined protocols and internal interfaces.

An unsupported version combination may cause failures.

Before upgrading:

1. Read the release notes.
2. Check supported upgrade paths.
3. Check compatibility requirements.
4. Verify component versions.
5. Confirm cluster health.
6. Confirm backup availability.
7. Prepare a rollback or recovery plan.

## 5.4 Typical upgrade workflow

```text
Read Release Notes
       |
       v
Check Compatibility
       |
       v
Check Cluster Health
       |
       v
Take/Verify Backup
       |
       v
Plan Maintenance
       |
       v
Upgrade Components
       |
       v
Verify Component Health
       |
       v
Run Application Tests
       |
       v
Observe Metrics
```

Do not improvise upgrade sequences in production.

Follow the official upgrade procedure for the exact TiDB version and deployment method.

## 5.5 Maintenance windows

A maintenance window is a planned period for operational work.

For example:

```text
Sunday
02:00–04:00
```

Organizations may choose periods when traffic is lower.

But not all maintenance requires downtime.

A rolling operation may preserve service availability while still causing performance changes.

Inform application owners and operations teams before potentially disruptive work.

## 5.6 Configuration management

Configuration management means maintaining system configuration in a controlled, documented, repeatable way.

Examples:

- Version-controlled configuration files.
- Infrastructure-as-code.
- Configuration reviews.
- Change history.
- Automated validation.

Avoid manually changing random settings on individual nodes without recording the changes.

Configuration drift occurs when machines that should have identical configurations slowly become different.

That makes troubleshooting difficult.

---

# 06. 💾 Backup Engineering

Now we reach one of the most important responsibilities of a database engineer.

**Protecting data.**

## 6.1 What is a backup?

A backup is a recoverable copy of data stored separately from the primary working data.

Imagine your laptop contains your semester project.

You also save a copy to an external drive.

If your laptop fails, you still have another copy.

A database backup follows the same principle.

But database backups must account for transactional consistency and distributed storage.

## 6.2 Why replication is not a backup

Let's revisit our earlier example.

A user executes:

```sql
DELETE FROM customers;
```

The database replicates the change.

Now every replica may contain the deleted state.

Replication has done its job.

But the original data is gone.

A backup can provide a historical copy from which the data may be restored.

This is why:

```text
Replication != Backup
```

Both solve different problems.

## 6.3 Types of backups

### Full backup

A full backup contains the complete selected dataset at a particular point in time.

Example:

```text
Sunday 00:00
Full Backup
```

Advantages:

- A complete baseline.
- Easier recovery foundation.

Disadvantages:

- Can consume substantial storage.
- May take significant time.
- Repeated full backups can be expensive.

### Incremental backup

An incremental backup contains changes since an earlier backup point or according to the backup system's incremental mechanism.

It can reduce the amount of data that must be copied repeatedly.

### Snapshot backup

A snapshot backup captures data at a consistent point in time.

TiDB Backup & Restore uses cluster snapshots for full backup workflows.

### Log backup

TiDB log backup continuously or periodically captures incremental data changes in batches for later recovery.

These backup mechanisms are important for point-in-time recovery.

## 6.4 What is TiDB BR?

BR stands for Backup & Restore.

TiDB BR is a tool used to back up and restore TiDB cluster data.

It supports operations such as:

- Full cluster backup.
- Snapshot backup.
- Log backup.
- Full restore.
- Selected database or table restore.
- Point-in-time recovery.

The exact available options depend on the TiDB version and deployment environment.

## 6.5 Backup destinations

A backup should not live only on the same storage infrastructure as the primary database.

Otherwise, one infrastructure failure could destroy both.

Common destinations include:

- Amazon S3.
- Google Cloud Storage.
- Azure Blob Storage.
- Other supported object-storage services.
- Appropriate shared storage destinations.

Object storage is a service that stores data as objects in a scalable storage system.

A backup destination should have:

- Access controls.
- Encryption.
- Retention policies.
- Sufficient capacity.
- Monitoring.
- Appropriate geographic separation.

## 6.6 What is retention?

Retention is the amount of time backup data is kept.

For example:

```text
Daily backups: 30 days
Monthly backups: 12 months
```

These are example policies, not universal recommendations.

A retention policy should reflect:

- Business requirements.
- Legal requirements.
- Recovery needs.
- Storage cost.
- Data sensitivity.

## 6.7 Backup consistency

A backup must represent a valid database state.

Imagine a transaction transfers money:

```text
Account A: -500
Account B: +500
```

If a backup captures only the first change, the restored data may be logically inconsistent.

A transactionally consistent snapshot ensures the backup represents an appropriate committed state.

TiDB's backup mechanisms are designed around its distributed storage and transactional architecture.

## 6.8 Performing a backup with BR

A simplified full-backup command for a self-managed cluster may look like:

```bash
tiup br backup full \
  --pd "127.0.0.1:2379" \
  --storage "s3://example-bucket/tidb-backup"
```

This is an illustrative command.

Actual deployment requires:

- A compatible BR version.
- Correct PD address.
- Valid storage configuration.
- Appropriate permissions.
- Authentication and credentials.
- Sufficient network and storage capacity.

Never paste production secrets directly into shell history or public scripts.

## 6.9 Restoring a backup

A backup is useful only if you can restore it.

A simplified restore command may look like:

```bash
tiup br restore full \
  --pd "127.0.0.1:2379" \
  --storage "s3://example-bucket/tidb-backup"
```

The target cluster and restore conditions must satisfy BR's requirements.

A restore operation is not something to experiment with against a production cluster.

Use an isolated recovery environment first.

## 6.10 Backup verification

A successful backup job does not prove that recovery will work.

Verification should include:

1. Confirm the backup completed.
2. Confirm the backup files exist.
3. Confirm the storage is accessible.
4. Confirm backup metadata is valid.
5. Restore into a separate environment.
6. Verify table and row counts.
7. Test important application queries.
8. Measure recovery time.
9. Document the result.

The real test of a backup is a successful restore.

---

# 07. ⏰ Disaster Recovery and PITR

Backup is the copy.

Disaster recovery is the complete plan for returning the system to a usable state after a serious incident.

## 7.1 What is disaster recovery?

Disaster recovery, or DR, is the process and architecture used to restore services and data after a major failure.

Possible disasters:

- Entire data center failure.
- Cloud-region outage.
- Accidental deletion.
- Database corruption.
- Security incident.
- Storage failure.
- Application bug modifying large amounts of data.

A DR plan answers:

- Where will recovery happen?
- Which backups will be used?
- How much data might be lost?
- How long will recovery take?
- Who performs the recovery?
- How will correctness be verified?

## 7.2 What is RPO?

RPO means Recovery Point Objective.

It describes the maximum acceptable amount of data loss measured in time.

Example:

```text
RPO = 15 minutes
```

This means the business can tolerate losing at most approximately 15 minutes of recent changes under the defined disaster scenario.

It does not mean recovery itself must take 15 minutes.

### Example

A disaster occurs at 12:00.

The last recoverable point is 11:50.

Potential data loss:

```text
10 minutes
```

That would satisfy a 15-minute RPO.

## 7.3 What is RTO?

RTO means Recovery Time Objective.

It describes the maximum acceptable time to restore the service.

Example:

```text
RTO = 1 hour
```

If the system fails at 12:00, the goal is to restore service by 13:00.

RTO is about downtime, not the amount of lost data.

## 7.4 RPO vs RTO

| Concept | Question it answers |
|---|---|
| RPO | How much recent data can we afford to lose? |
| RTO | How long can the service remain unavailable? |

Remember:

**RPO = data-loss tolerance.**

**RTO = downtime tolerance.**

## 7.5 What is PITR?

PITR means Point-in-Time Recovery.

It allows a database to be restored to a selected time within the supported backup and log-retention window.

Imagine:

```text
10:00  Database healthy
10:30  New orders inserted
10:45  Accidental deletion
11:00  Problem discovered
```

A normal full backup from 10:00 cannot contain the changes made between 10:00 and 11:00.

Log backup provides the incremental changes needed to move the restored database toward a chosen recovery timestamp.

You may choose a recovery point before the accidental deletion.

## 7.6 How TiDB PITR works conceptually

A common recovery strategy combines:

1. A full snapshot backup.
2. Incremental log backups.
3. A selected restore timestamp.

Conceptually:

```text
Full Snapshot
      |
      v
Incremental Log Changes
      |
      v
Incremental Log Changes
      |
      v
Incremental Log Changes
      |
      v
Restore to Chosen Timestamp
```

BR uses the appropriate snapshot and log backup data to reconstruct the requested state.

The exact backup schedule and retention window determine which recovery points are available.

## 7.7 What is a recovery site?

A recovery site is an alternative infrastructure location where services can be restored.

It may be:

- Another availability zone.
- Another data center.
- Another cloud region.

A recovery site reduces dependence on the primary location.

But it must have:

- Compute resources.
- Storage capacity.
- Network connectivity.
- Required permissions.
- Backup access.
- Operational procedures.

## 7.8 DR testing

A disaster recovery plan that has never been tested is an assumption.

Test:

- Backup accessibility.
- Restore procedures.
- Network configuration.
- Credentials.
- Application reconnection.
- DNS or endpoint switching.
- Data validation.
- Actual recovery time.

A DR exercise is a planned simulation of a failure.

Example:

```text
Exercise:
Simulate loss of primary database environment.

Goal:
Restore service in the recovery environment.

Measure:
Actual RPO and RTO.

Result:
Compare actual performance with business targets.
```

## 7.9 Important recovery warning

A restore may overwrite or conflict with existing data depending on the operation and target.

Use an isolated target cluster and follow the exact BR restore requirements.

Never discover how a destructive restore works by trying it against production.

---

# 08. 📊 Monitoring and Observability

You cannot operate a production database effectively if you cannot see what it is doing.

## 8.1 What is monitoring?

Monitoring means continuously observing the system's health and performance.

For example:

- CPU usage.
- Memory usage.
- Disk usage.
- Query latency.
- Transaction throughput.
- Region health.
- Replication status.

Monitoring helps identify problems before they become major incidents.

## 8.2 What is observability?

Observability is the ability to understand a system's internal state from the information it exposes.

Three commonly discussed observability signals are:

1. Metrics.
2. Logs.
3. Traces.

### Metrics

Metrics are numerical measurements collected over time.

Examples:

```text
CPU Usage = 75%
Memory Usage = 60%
Query Latency = 20 ms
```

A metric is useful for identifying trends and thresholds.

### Logs

Logs are timestamped records of events.

Example:

```text
2026-12-21 10:30:00
Connection timeout detected
```

Logs help explain what happened.

### Traces

A trace records the path of a request through multiple services.

Imagine an application request:

```text
Frontend
   |
   v
Backend API
   |
   v
TiDB
   |
   v
TiKV
```

A distributed trace can help identify which component consumed the most time.

A trace is particularly useful when a slow request crosses multiple systems.

## 8.3 What is Prometheus?

Prometheus is a monitoring and metrics collection system.

It collects numerical metrics from configured targets.

A target is a component or endpoint from which Prometheus gathers metrics.

Prometheus can store time-series data.

A time series is a sequence of values associated with a metric and its labels over time.

Example:

```text
tidb_cpu_usage{instance="tidb-1"}
```

The value changes as CPU utilization changes.

## 8.4 What is Grafana?

Grafana is a visualization and dashboard platform.

It can display metrics collected by Prometheus and other data sources.

Example dashboard panels:

- Cluster QPS.
- Transaction throughput.
- TiDB CPU usage.
- TiKV disk utilization.
- Region health.
- Query latency.
- Connection counts.

A dashboard gives engineers a visual overview of system health.

## 8.5 TiDB monitoring architecture

A typical self-managed monitoring setup can look like:

```text
TiDB Components
       |
       v
Exported Metrics
       |
       v
Prometheus
       |
       v
Grafana
       |
       v
Dashboards and Alerts
```

TiUP deployments can deploy monitoring components as part of the cluster deployment workflow.

Exact monitoring configuration depends on the deployment method.

## 8.6 Important metrics to monitor

### A. QPS

Queries per second.

It measures query throughput.

If QPS suddenly falls, possible causes include:

- Application traffic reduction.
- Connection failures.
- Database unavailability.
- Resource saturation.

A drop is not automatically an error; compare it with expected application traffic.

### B. TPS

Transactions per second.

It measures transaction throughput.

Monitor it alongside latency and error rates.

### C. Query latency

Latency is the time required to complete an operation.

A query taking 10 ms is faster than one taking 2 seconds, assuming comparable work.

However, averages can hide slow requests.

### D. P50, P95, and P99 latency

Percentiles describe the distribution of response times.

- P50: half of observations are at or below this latency.
- P95: 95% of observations are at or below this latency.
- P99: 99% of observations are at or below this latency.

Suppose:

```text
P50 = 10 ms
P95 = 100 ms
P99 = 800 ms
```

Most queries are fast, but a small proportion are much slower.

This matters because users often notice tail latency.

### E. CPU utilization

Measures how much CPU capacity is being used.

High CPU can indicate:

- Expensive SQL.
- Excessive concurrency.
- Background tasks.
- Compaction.
- Poor execution plans.

### F. Memory utilization

Measures memory usage.

Insufficient memory can cause:

- Memory pressure.
- Increased garbage collection.
- Query failures.
- Process termination.

### G. Disk utilization

Monitor:

- Used capacity.
- Free capacity.
- Read latency.
- Write latency.
- IOPS.
- Throughput.

Disk space and disk performance are different problems.

A disk can have plenty of free space but very poor write latency.

### H. Region health

Regions are TiKV's distributed storage units.

Monitor:

- Under-replicated Regions.
- Unavailable Regions.
- Leader distribution.
- Region balance.
- Pending peer operations.

A Region may become unavailable if it cannot maintain the required replica and quorum conditions.

### I. Replication and scheduling activity

Monitor Raft-related health and PD scheduling behavior.

Excessive or prolonged scheduling can indicate:

- Store failures.
- Capacity imbalance.
- Network problems.
- Replica placement problems.

## 8.7 What is a slow query log?

A slow query log records queries that exceed configured slow-query thresholds.

It can include information such as:

- SQL text.
- Query duration.
- Execution details.
- Scan information.
- Execution plan information.

It is useful for identifying queries that consume too much time or scan too much data.

## 8.8 Statement Summary

TiDB provides statement-summary functionality for aggregating information about SQL statement execution.

It helps investigate:

- Frequently executed statements.
- Execution latency.
- Resource consumption.
- Statement patterns.
- High-impact SQL workloads.

A single slow query is not the only problem.

A query that takes 10 ms but runs 100,000 times may deserve more attention than a query that takes 1 second and runs once per day.

## 8.9 Alerting

An alert notifies operators when a condition needs attention.

Examples:

```text
Disk usage above critical threshold
        |
        v
Send Alert
        |
        v
Operations Team
```

Good alerts should be:

- Actionable.
- Relevant.
- Clearly described.
- Connected to a runbook.
- Designed to avoid excessive false alarms.

A false positive is an alert that reports a problem when no meaningful problem exists.

Too many false alerts cause alert fatigue.

Alert fatigue happens when operators receive so many unhelpful notifications that they begin ignoring them.

## 8.10 Build a monitoring dashboard

A useful production dashboard should include:

| Dashboard area | Metrics |
|---|---|
| Cluster overview | Health, QPS, TPS, latency |
| TiDB | CPU, memory, connections, query latency |
| TiKV | CPU, disk, Raft activity, storage |
| PD | Leader status, scheduling, metadata health |
| TiFlash | Replica status, analytical workload |
| Network | Throughput, latency, errors |
| Backup | Last successful backup, backup lag |
| Application | Error rate, request latency, connection failures |

---

# 09. 🚨 Production Troubleshooting and Incident Response

A production incident is a situation where system behavior violates an expected operational or business requirement.

For example:

- Database unavailable.
- Orders cannot be placed.
- Queries become extremely slow.
- Disk capacity reaches a dangerous level.
- Replication stops progressing.
- Backups fail.

A good engineer does not panic and randomly restart everything.

A good engineer investigates systematically.

## 9.1 What is an incident?

An incident is an event that disrupts or threatens normal service.

Incidents may be classified by severity.

For example:

| Severity | Example |
|---|---|
| Critical | Entire production database unavailable |
| High | Payment operations failing |
| Medium | Significant query latency increase |
| Low | Non-critical dashboard unavailable |

Each organization defines its own severity policy.

## 9.2 Incident response lifecycle

A common lifecycle:

```text
Detection
   |
   v
Acknowledgement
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
Verification
   |
   v
Post-Incident Review
```

### Detection

Identify that something is wrong.

Detection can come from:

- Alerts.
- Monitoring dashboards.
- Application errors.
- Customer reports.

### Acknowledgement

An operator accepts responsibility for investigating the issue.

### Investigation

Collect evidence and identify the affected components.

### Mitigation

Reduce the impact.

Mitigation is not always the same as a permanent fix.

For example, temporarily reducing an expensive analytical workload may protect transactional traffic.

### Recovery

Restore normal service.

### Verification

Confirm that the service is actually working again.

### Post-incident review

Analyze the cause and identify improvements.

This is sometimes called a postmortem.

A blameless postmortem focuses on system weaknesses and corrective actions rather than simply blaming an individual.

## 9.3 Troubleshooting: High query latency

Symptoms:

- P95 latency increases.
- Application requests become slow.
- SQL duration increases.

Investigate:

1. Which SQL statements are slow?
2. Did the execution plan change?
3. Are statistics accurate?
4. Are TiDB nodes CPU-saturated?
5. Are TiKV requests delayed?
6. Is network latency increasing?
7. Is disk latency high?
8. Is there transaction contention?

Use:

```sql
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 101;
```

Inspect slow-query information and Grafana dashboards.

Do not immediately add indexes without understanding the query plan.

## 9.4 Troubleshooting: High CPU usage

Possible causes:

- Expensive SQL.
- Excessive concurrency.
- Large aggregations.
- Inefficient joins.
- Background compaction.
- Too many application requests.

Approach:

1. Identify the affected component.
2. Check CPU usage over time.
3. Identify the workload running during the increase.
4. Inspect expensive SQL.
5. Determine whether traffic is expected.
6. Optimize or control the responsible workload.

## 9.5 Troubleshooting: Disk pressure

Symptoms:

- Disk usage increases.
- Write operations become slow.
- Compaction falls behind.
- Storage-related alerts fire.

Investigate:

- Data growth.
- RocksDB files.
- Logs.
- Temporary files.
- Compaction activity.
- Backup-related storage.
- Available capacity.

Do not randomly delete database files to free space.

Database storage contains structured data and recovery information. Manual deletion can cause severe corruption or data loss.

## 9.6 Troubleshooting: Region unavailable

A Region may become unavailable when it cannot satisfy its required replication and leadership conditions.

Investigate:

- TiKV store health.
- Network connectivity.
- Raft quorum availability.
- PD scheduling state.
- Disk failures.
- Pending replica operations.

Do not assume that restarting every node will solve the issue.

First determine which stores and Regions are affected.

## 9.7 Troubleshooting: Connection failures

Possible causes:

- TiDB process failure.
- Load balancer health-check errors.
- Incorrect connection settings.
- Network interruptions.
- TLS certificate problems.
- Authentication failures.
- Connection limits.
- Application connection-pool exhaustion.

Check the complete connection path:

```text
Application
    |
    v
Connection Pool
    |
    v
Load Balancer
    |
    v
TiDB Server
    |
    v
PD / TiKV
```

The failure may be outside the database itself.

## 9.8 Troubleshooting: Backup failure

Investigate:

- Storage credentials.
- Network access.
- Backup destination permissions.
- Available capacity.
- BR version compatibility.
- TiKV health.
- Backup task logs.

After fixing the issue, verify that the backup actually completed.

A green application dashboard does not prove backup recovery is possible.

## 9.9 Build a runbook

A runbook is a documented sequence of actions for handling a known operational problem.

Example:

```text
Incident: High TiDB Query Latency

1. Confirm the alert.
2. Identify affected TiDB instances.
3. Check P95 and P99 latency.
4. Inspect slow queries.
5. Check execution plans.
6. Check TiKV latency.
7. Check CPU and disk.
8. Identify the bottleneck.
9. Apply the approved mitigation.
10. Verify recovery.
11. Record findings.
```

Runbooks reduce confusion during stressful incidents.

---

# 10. 🔐 Security Engineering

A production database may contain:

- Customer details.
- Financial information.
- Business records.
- Credentials.
- Personal information.

Protecting this data is a major engineering responsibility.

## 10.1 Authentication vs Authorization

These terms are often confused.

### Authentication

Authentication answers:

**Who are you?**

For example, a database user provides a username and password.

The database verifies the identity.

### Authorization

Authorization answers:

**What are you allowed to do?**

For example:

- Read customer records.
- Insert orders.
- Update products.
- Create tables.
- Manage users.

A user may successfully authenticate but still lack permission to perform a particular operation.

## 10.2 Database users

A database user represents an identity that can connect to the database.

Example:

```sql
CREATE USER 'app_user'@'%'
IDENTIFIED BY 'use-a-strong-secret';
```

The host portion identifies where the account is allowed to connect from, according to the database's account-matching rules.

The wildcard `%` is broad. In production, use appropriately restricted host rules where practical.

Do not use a shared root account for normal application operations.

## 10.3 What is RBAC?

RBAC stands for Role-Based Access Control.

It means permissions are organized around roles.

A role represents a set of permissions associated with a job or responsibility.

Examples:

- Read-only analyst.
- Application writer.
- Database administrator.
- Backup operator.

Instead of assigning dozens of privileges individually to every person, you can assign permissions to roles and then assign roles to users.

## 10.4 GRANT and REVOKE

`GRANT` gives permissions.

`REVOKE` removes permissions.

Example:

```sql
GRANT SELECT
ON ecommerce.products
TO 'app_user'@'%';
```

This grants read access to the products table.

Example:

```sql
GRANT SELECT, INSERT, UPDATE
ON ecommerce.orders
TO 'app_user'@'%';
```

This gives the application selected operations on orders.

Remove permission:

```sql
REVOKE UPDATE
ON ecommerce.orders
FROM 'app_user'@'%';
```

The exact privilege and role behavior should be verified against the deployed TiDB version.

## 10.5 Principle of Least Privilege

This is one of the most important security principles.

A user or service should receive only the permissions required to perform its task.

Example:

An analytics service needs to read sales data.

Does it need permission to drop production tables?

No.

Give it only the necessary read permissions.

This reduces the impact of compromised credentials or application bugs.

## 10.6 Separate application accounts

Use different database accounts for different responsibilities.

For example:

```text
app_reader
app_writer
analytics_user
migration_user
backup_user
admin_user
```

The separation makes it easier to:

- Audit access.
- Restrict permissions.
- Rotate credentials.
- Investigate suspicious activity.

## 10.7 What is TLS?

TLS stands for Transport Layer Security.

It protects data while it travels over a network.

Without encryption, network traffic may be exposed to unauthorized observers.

TLS helps provide:

- Confidentiality.
- Integrity.
- Server authentication.
- Optional client authentication through mutual TLS configurations.

TiDB supports TLS-secured client connections and secure communication between components according to the supported deployment configuration.

## 10.8 What is a certificate?

A digital certificate binds an identity to a public key.

It is used in TLS to help establish trust between communicating systems.

Certificates have:

- Subject identity.
- Public key.
- Issuer.
- Validity period.
- Digital signature.

A certificate must be valid and trusted by the connecting party.

## 10.9 What is a CA?

CA stands for Certificate Authority.

A CA is an entity that issues or signs digital certificates.

Clients can trust a certificate when its chain connects to an appropriate trusted CA.

## 10.10 What is mutual TLS?

Mutual TLS, or mTLS, authenticates both sides of a connection.

Ordinary server-authenticated TLS commonly verifies the server to the client.

With mTLS, the server also verifies the client's certificate.

This is useful for secure service-to-service communication.

## 10.11 Encryption in transit vs encryption at rest

### Encryption in transit

Protects data while it moves between systems.

Example:

```text
Application
    |
    | Encrypted TLS connection
    |
    v
TiDB
```

### Encryption at rest

Protects data while it is stored on storage media.

Example:

```text
TiKV
   |
   v
Encrypted Storage
```

These solve different problems.

TLS does not automatically encrypt every stored database file.

Encryption at rest does not automatically protect network communication.

A secure production environment should consider both.

## 10.12 What is TDE?

TDE stands for Transparent Data Encryption.

It is an encryption approach where database storage is encrypted without requiring applications to manually encrypt every field.

TiDB provides encryption-at-rest capabilities for supported components and deployment configurations.

Understand the exact component coverage and key-management requirements for your version.

## 10.13 Key management

Encryption requires keys.

A key is cryptographic material used to encrypt or decrypt information.

Key management includes:

- Key generation.
- Secure storage.
- Access control.
- Rotation.
- Revocation.
- Recovery.
- Auditing.

A key should not be stored casually next to the encrypted data it protects.

Organizations may use a Key Management Service, or KMS.

A KMS manages cryptographic keys and related access policies.

## 10.14 Secrets management

A secret is sensitive information such as:

- Database passwords.
- API tokens.
- TLS private keys.
- Cloud credentials.

Never commit production secrets to GitHub.

Bad:

```python
DB_PASSWORD = "my-production-password"
```

Better:

```python
import os

DB_PASSWORD = os.environ["DB_PASSWORD"]
```

For production, use a secure secret-management mechanism rather than relying on an unprotected local environment file.

## 10.15 Security checklist

- [ ] Use separate application accounts.
- [ ] Apply least privilege.
- [ ] Avoid unrestricted root access.
- [ ] Use TLS for untrusted networks.
- [ ] Protect component communication.
- [ ] Enable appropriate encryption at rest.
- [ ] Secure encryption keys.
- [ ] Rotate credentials.
- [ ] Protect backup destinations.
- [ ] Restrict network access.
- [ ] Audit privileged operations.
- [ ] Never commit secrets to source control.

---

# 11. ⚖️ Resource Management and Workload Isolation

Production systems often serve multiple applications and teams.

One workload should not be allowed to consume every available resource without control.

## 11.1 What is workload isolation?

Workload isolation means separating or controlling different categories of work so that one workload does not unnecessarily disrupt another.

Imagine:

```text
Application A: Payment Processing
Application B: Analytics
Application C: Reporting
```

Payment processing is business-critical.

A large analytical query should not consume so many resources that payment operations become unusable.

Workload management helps protect important services.

## 11.2 What is resource control?

Resource control allows TiDB to manage resource consumption through resource groups.

A resource group represents a workload category with configured resource-control behavior.

Examples:

```text
critical_transactions
analytics
background_jobs
```

Different workloads can be assigned to different resource groups.

## 11.3 What is RU?

RU stands for Request Unit.

It is a unified resource-consumption unit used by TiDB resource control.

RU accounting abstracts aspects of resource consumption, including CPU and storage I/O.

A request that reads or writes more data may consume more RUs than a small point lookup.

The exact RU accounting rules depend on the TiDB version and deployment type.

## 11.4 Resource group example

A conceptual resource group definition may look like:

```sql
CREATE RESOURCE GROUP analytics
RU_PER_SEC = 1000;
```

The configured RU rate controls the resource consumption rate associated with that group.

A user can be assigned to a resource group:

```sql
ALTER USER 'analytics_user'@'%'
RESOURCE GROUP analytics;
```

New sessions for that user can then be governed by the assigned group according to the resource-control behavior.

Existing sessions may need to reconnect for a changed user-to-resource-group assignment to take effect.

Check the current SQL syntax and resource-control limitations for your TiDB version before using these statements.

## 11.5 What is throttling?

Throttling means deliberately slowing or limiting resource consumption.

For example, if an analytics workload exceeds its permitted resource rate, requests may be delayed rather than consuming unlimited shared capacity.

Throttling protects other workloads.

## 11.6 What is burstable resource control?

Burstable resource groups can use additional available capacity when the cluster has spare resources.

This is useful for workloads that have occasional spikes.

A non-burstable or strictly limited workload may be more predictable but less flexible.

The correct mode depends on business priority and workload characteristics.

## 11.7 Resource isolation example

```text
                    TiDB Cluster
                         |
              +----------+----------+
              |          |          |
              v          v          v
          Payments    Analytics   Reports
              |          |          |
              v          v          v
          Critical      Limited    Background
          Resource      Resource   Resource
          Group         Group      Group
```

The objective is to protect important application operations.

## 11.8 When to use resource groups

- Multi-tenant applications.
- Analytics and OLTP coexistence.
- Background data processing.
- Shared database platforms.
- Business-critical workload protection.

Do not use resource groups as a substitute for fixing inefficient SQL or inadequate infrastructure.

---

# 12. 🌍 Data Placement and Topology Engineering

We already learned about failure domains.

Now let's understand how TiDB controls where data replicas live.

## 12.1 Why does placement matter?

Suppose a Region has three replicas.

If all replicas are on the same physical machine, a machine failure may destroy all three copies.

That defeats the purpose of replication.

The replicas should be distributed across independent failure domains where possible.

## 12.2 Topology labels

Topology labels describe the physical or logical location of a server.

Examples:

```text
zone = zone-a
rack = rack-1
host = tikv-1
```

These labels help the cluster understand the infrastructure layout.

PD uses topology information to make scheduling decisions.

## 12.3 Placement rules

Placement rules describe where replicas should be located and what roles they should have.

They can control attributes such as:

- Replica count.
- Location constraints.
- Raft role.
- Leader placement.
- Key-range coverage.

For example, a placement strategy might aim to keep replicas in separate availability zones.

The exact rule configuration should be designed according to the real infrastructure.

## 12.4 SQL placement policies

TiDB supports placement policies that can be associated with database objects, tables, and partitions.

A placement policy can express requirements for replica placement.

Conceptually:

```sql
CREATE PLACEMENT POLICY policy_zone_a
...
```

A table can then be associated with a policy using supported SQL syntax.

The exact options and syntax vary with TiDB version and deployment configuration. Use the current placement-policy documentation before creating production rules.

## 12.5 Geographical distribution

Some businesses need data across multiple locations.

For example:

```text
Region 1: Asia
Region 2: Europe
Region 3: North America
```

Geographical distribution can improve disaster tolerance and support data-locality requirements.

But it introduces trade-offs:

- Network latency.
- Cross-region replication traffic.
- Higher infrastructure cost.
- Data residency requirements.
- More complicated recovery planning.

Data residency means rules about where particular categories of data may be stored.

A geographically distributed cluster should be designed around business and legal requirements, not merely because more locations look impressive.

---

# 13. 📦 Data Migration Engineering

Eventually, an organization may need to move from an existing database to TiDB.

This is called database migration.

## 13.1 What is database migration?

Database migration is the process of moving data and application functionality from one database system to another.

For example:

```text
Existing MySQL
      |
      v
Migration Process
      |
      v
      TiDB
```

Migration is not simply copying rows.

It also involves:

- Schema compatibility.
- Data types.
- Indexes.
- Constraints.
- SQL behavior.
- Application drivers.
- Transactions.
- Performance testing.
- Cutover planning.

## 13.2 What is ETL?

ETL means:

- Extract
- Transform
- Load

### Extract

Read data from the source system.

### Transform

Convert or modify data into the required format.

Examples:

- Rename columns.
- Convert data types.
- Normalize values.
- Remove invalid records.

### Load

Write the transformed data into the destination database.

ETL is widely used for data migration and analytics pipelines.

## 13.3 What is TiDB Lightning?

TiDB Lightning is a tool for importing large amounts of data into TiDB.

It is especially useful for initial bulk data import.

A bulk import means loading a large dataset rather than inserting records one by one through an ordinary application.

Typical scenarios:

- Initial migration.
- Historical data import.
- Large dataset loading.
- Offline data preparation.

## 13.4 Why not insert billions of rows one by one?

Imagine importing 1 billion rows.

If you use an application loop that sends individual inserts:

```text
Insert row 1
Insert row 2
Insert row 3
...
Insert row 1,000,000,000
```

The process can be inefficient because of repeated network requests and transaction overhead.

Bulk-import tools use specialized workflows to load large datasets more efficiently.

## 13.5 What is DM?

DM stands for TiDB Data Migration.

It is a tool for full and incremental data migration from supported MySQL-compatible upstream databases to TiDB.

It can support:

- Initial full migration.
- Incremental replication.
- DML replication.
- DDL replication.
- Shard migration and merging in supported scenarios.

## 13.6 What is binlog?

Binlog means binary log.

MySQL-compatible systems use binary logs to record database changes.

DM can read supported upstream binlog events to replicate ongoing changes.

Conceptually:

```text
MySQL Database
      |
      v
Full Data Migration
      |
      v
TiDB

MySQL Binlog
      |
      v
DM
      |
      v
Incremental Changes
      |
      v
TiDB
```

This allows the destination to catch up with changes made after the initial data copy.

## 13.7 Full migration vs incremental migration

### Full migration

Copies the existing dataset.

Example:

```text
Source:
100 million records

Destination:
100 million records
```

### Incremental migration

Continuously applies changes that occur after the initial copy.

Example:

```text
Source changes:
New customer
Updated order
Deleted product

DM:
Replicates supported changes to TiDB
```

Both are often used together.

## 13.8 What is migration cutover?

Cutover is the controlled transition from the old database to the new database.

A simplified process:

```text
Prepare TiDB
    |
    v
Perform Initial Migration
    |
    v
Replicate Incremental Changes
    |
    v
Validate Data
    |
    v
Reduce/Stop Source Writes
    |
    v
Wait for Replication Catch-up
    |
    v
Switch Application Endpoint
    |
    v
Verify Application
```

The exact procedure depends on the migration tool, application architecture, and consistency requirements.

## 13.9 Migration validation

Never assume that a successful migration task means the application is ready.

Validate:

- Table counts.
- Row counts.
- Important aggregate values.
- Primary-key coverage.
- Index availability.
- Data types.
- NULL values.
- Time zones.
- Collations.
- SQL compatibility.
- Application behavior.
- Query performance.

For critical data, perform checksums or carefully designed consistency comparisons where appropriate.

## 13.10 What is a rollback plan?

A rollback plan describes how to return to the previous system if the migration fails.

It should define:

- Whether the old database remains writable.
- How new writes are handled.
- How data divergence is prevented.
- How the application endpoint is switched back.
- What consistency checks are required.

Do not assume switching the database hostname back automatically restores data consistency.

Once the new database accepts writes, the old database may no longer contain the latest application state.

---

# 14. 📜 Production Reliability: SLO, SLA, and Error Budgets

Now let's learn the language used by reliability engineering teams.

## 14.1 What is reliability?

Reliability describes how consistently a system performs its intended function over time.

A reliable database should:

- Process valid transactions correctly.
- Remain available under expected conditions.
- Preserve committed data.
- Recover from supported failures.
- Maintain acceptable performance.

## 14.2 What is an SLA?

SLA means Service Level Agreement.

It is a formal agreement defining expected service levels and possibly consequences if they are not met.

For example:

```text
Monthly availability target: 99.9%
```

An SLA may include service credits or contractual obligations.

## 14.3 What is an SLI?

SLI means Service Level Indicator.

It is the actual measurement used to assess service quality.

Examples:

- Successful request percentage.
- Database query latency.
- Connection success rate.
- Transaction error rate.

An SLI is a measurable signal.

## 14.4 What is an SLO?

SLO means Service Level Objective.

It is the target value for an SLI.

Example:

```text
SLI:
Successful database requests

SLO:
99.95% successful requests
```

An SLO is an internal reliability target or operational objective.

## 14.5 SLI vs SLO vs SLA

| Term | Meaning |
|---|---|
| SLI | What we measure |
| SLO | What target we aim to achieve |
| SLA | What service commitment we make |

## 14.6 What is an error budget?

An error budget is the amount of unreliability permitted by an SLO.

Suppose the availability SLO is 99.9%.

That means 0.1% of the relevant measurement period may fall outside the availability target.

For a 30-day month:

```text
30 days × 24 hours × 60 minutes
= 43,200 minutes

0.1% of 43,200
= 43.2 minutes
```

This is an illustrative availability calculation.

The actual error budget depends on the SLO's measurement definition and exclusions.

## 14.7 Why error budgets matter

Suppose a team has already consumed most of its error budget.

Should it immediately deploy a risky feature?

Perhaps not.

The team may prioritize reliability work until the service returns to an acceptable condition.

Error budgets help balance:

- Feature development.
- Operational stability.
- Release velocity.
- Risk management.

---

# 15. 💰 Cost and Operational Engineering

A production system must not only work — it must operate efficiently.

## 15.1 What is TCO?

TCO means Total Cost of Ownership.

It represents the overall cost of operating a system over time.

It can include:

- Compute.
- Storage.
- Network.
- Backups.
- Monitoring.
- Licensing or service fees where applicable.
- Engineering time.
- Maintenance.
- Incident recovery.

A cheap server can become expensive if it creates repeated operational incidents.

## 15.2 Compute cost

Compute cost comes from resources such as:

- CPU.
- RAM.
- Virtual machines.
- Containers.
- Cloud compute services.

The right strategy is to size resources according to measured workloads.

## 15.3 Storage cost

Storage cost depends on:

- Logical data size.
- Replica count.
- Index overhead.
- Backup retention.
- Snapshot storage.
- Log backup storage.
- Storage performance tier.

Three replicas require more physical storage than one logical copy.

## 15.4 Network cost

Distributed systems transfer data between nodes.

Network traffic may increase due to:

- Cross-zone replication.
- Cross-region communication.
- Query execution.
- Data migration.
- Backup transfers.
- CDC.

Poor data placement can increase both latency and network cost.

## 15.5 Cost optimization principles

1. Avoid unnecessary indexes.
2. Reduce wasteful scans.
3. Use suitable compute capacity.
4. Monitor storage growth.
5. Define backup retention.
6. Avoid unnecessary cross-region traffic.
7. Isolate expensive workloads.
8. Remove unused infrastructure safely.
9. Review resource usage regularly.

Never reduce replica count or backup retention simply to save money without evaluating the resulting data-loss and availability risks.

---

# 16. 🧪 Complete Production Engineering Project

Now we combine everything.

Imagine we are responsible for the database platform of an online shopping company.

Our job is to design a production-ready TiDB environment.

## 16.1 Business Requirements

The company needs:

- Customer registration.
- Product catalog.
- Order processing.
- Payment records.
- Analytics.
- High availability.
- Secure access.
- Disaster recovery.
- Monitoring.
- Controlled scaling.

## 16.2 Architecture Design

A simplified logical architecture:

```text
                    Users
                      |
                      v
               Load Balancer
                      |
            +---------+---------+
            |         |         |
            v         v         v
         TiDB-1    TiDB-2    TiDB-3
            |         |         |
            +---------+---------+
                      |
                      v
                  PD Cluster
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        TiKV-1      TiKV-2      TiKV-3
          |           |           |
          +-----------+-----------+
                      |
                      v
                   TiFlash
                      |
                      v
               Analytics Workload


        Prometheus + Grafana
                 |
                 v
          Monitoring and Alerts

                 BR
                 |
                 v
          External Backup Storage
```

This is a conceptual architecture.

The real design must place components across suitable machines and failure domains.

## 16.3 Availability Plan

Requirements:

- Multiple TiDB instances.
- A highly available PD deployment.
- Multiple TiKV replicas.
- Appropriate replica placement.
- Health checks.
- Application reconnection logic.

The exact replica count and placement should be selected according to the business availability target.

## 16.4 Backup Plan

Example policy:

```text
Full Snapshot:
Every 24 hours

Log Backup:
Continuously enabled

Retention:
Defined according to business policy

Restore Testing:
Monthly
```

This is an example schedule, not a universal recommendation.

## 16.5 Security Plan

- Separate application accounts.
- Least-privilege permissions.
- TLS connections.
- Protected component communication.
- Encrypted backup storage.
- Secure secret management.
- Credential rotation.
- Restricted administrative access.

## 16.6 Monitoring Plan

Monitor:

- QPS.
- TPS.
- P95 latency.
- P99 latency.
- TiDB CPU.
- TiKV CPU.
- Memory.
- Disk usage.
- Disk latency.
- Region health.
- PD health.
- Backup success.
- Replication progress.
- Application errors.

## 16.7 Disaster Recovery Plan

Define:

```text
RPO: 15 minutes
RTO: 1 hour
```

These are example business targets.

Then test whether the actual architecture can achieve them.

If the recovery process takes three hours, the design does not meet a one-hour RTO.

## 16.8 Operational Runbooks

Create runbooks for:

- TiDB node failure.
- TiKV node failure.
- PD failure.
- High query latency.
- Disk pressure.
- Backup failure.
- Failed upgrade.
- TLS certificate expiration.
- Recovery operation.
- Migration cutover.

## 16.9 Acceptance Criteria

The project is not complete until:

- The cluster is deployed.
- Application connections work.
- Required transactions succeed.
- Replication is healthy.
- Failure scenarios are tested.
- Backup completes.
- Restore succeeds.
- Monitoring works.
- Alerts are actionable.
- Permissions are verified.
- Recovery procedures are documented.
- Performance meets the defined workload requirements.

---

# 17. 🧠 Production Scenario Questions

Let's test engineering judgment.

### Scenario 1: One TiKV node fails.

What should you investigate?

- Which Regions lost a replica?
- Can the remaining voting replicas form a quorum?
- Are leaders available?
- Is PD scheduling replacement replicas?
- Is the failed store recoverable?

Do not assume every Region is unavailable just because one store fails.

### Scenario 2: An engineer accidentally deletes customer records.

What should you do?

1. Stop further destructive operations.
2. Determine the affected tables and time.
3. Preserve relevant logs and evidence.
4. Identify the last safe recovery point.
5. Use the appropriate recovery strategy.
6. Restore into an isolated target where required.
7. Validate recovered data.
8. Plan how to reconcile legitimate writes.
9. Restore service safely.

Do not immediately overwrite production with a backup without understanding the impact.

### Scenario 3: Query latency increases suddenly.

Investigate:

- Execution-plan changes.
- Statistics.
- CPU.
- Memory.
- TiKV latency.
- Disk.
- Network.
- Transaction conflicts.
- Workload changes.

### Scenario 4: Disk usage reaches 95%.

Investigate:

- Data growth.
- Replica count.
- Compaction.
- Temporary files.
- Log storage.
- Backup operations.
- Capacity headroom.

Do not delete RocksDB files manually.

### Scenario 5: A new version needs to be deployed.

Before upgrading:

- Read release notes.
- Verify supported upgrade path.
- Check cluster health.
- Verify backups.
- Plan maintenance.
- Follow rolling-upgrade guidance.
- Test applications after upgrading.

### Scenario 6: Analytics slows down payment operations.

Investigate:

- Resource consumption.
- TiFlash capacity.
- SQL CPU usage.
- Workload isolation.
- Resource-group configuration.
- Query efficiency.

Possible improvements include resource control and better workload separation.

### Scenario 7: Migration has completed but row counts differ.

Investigate:

- Source and destination filters.
- Replication lag.
- DDL compatibility.
- Failed replication events.
- Data type conversions.
- NULL handling.
- Time zones.
- Duplicate or missing keys.

Do not switch production traffic until the discrepancy is understood.

---

# 18. 🎤 Interview Preparation

## Architecture and Deployment

**Q1. What is a production environment?**

An environment serving actual users and business operations.

**Q2. What is a topology?**

The arrangement and connectivity of infrastructure components.

**Q3. What is a failure domain?**

A group of resources that can be affected by a common failure.

**Q4. What is TiUP?**

A package and cluster-management tool in the TiDB ecosystem.

## High Availability

**Q5. What is high availability?**

The ability to continue providing service despite supported failures.

**Q6. What is quorum?**

A majority of voting members required for a Raft group to make progress.

**Q7. How many replicas are needed to tolerate one voting-replica failure?**

Three voting replicas can tolerate one failure while retaining a majority.

**Q8. What is failover?**

Moving responsibility from a failed component to a healthy alternative.

**Q9. Does replication replace backups?**

No. Replication protects against certain failures; backups protect against data loss and provide recovery points.

## Scaling

**Q10. Vertical vs horizontal scaling?**

Vertical scaling increases resources on a machine. Horizontal scaling adds machines.

**Q11. What is capacity planning?**

Estimating future infrastructure needs based on workload, data growth, and resource consumption.

**Q12. Why does adding TiKV nodes take time?**

The cluster may need to redistribute Region replicas and data.

## Backup and Recovery

**Q13. What is BR?**

TiDB's Backup & Restore tool.

**Q14. What is PITR?**

Point-in-Time Recovery restores data to a selected supported timestamp.

**Q15. What is RPO?**

Maximum acceptable data loss measured in time.

**Q16. What is RTO?**

Maximum acceptable recovery time.

**Q17. Why must backups be tested?**

Because a backup that cannot be restored does not provide dependable recovery.

## Monitoring

**Q18. What is Prometheus?**

A monitoring system that collects and stores metrics.

**Q19. What is Grafana?**

A platform for visualizing monitoring data through dashboards.

**Q20. What is P99 latency?**

The latency below which 99% of measured observations fall.

**Q21. What is a slow query log?**

A log containing queries that exceed configured slow-query thresholds.

## Security

**Q22. Authentication vs authorization?**

Authentication verifies identity; authorization controls permitted actions.

**Q23. What is RBAC?**

Role-Based Access Control assigns permissions through roles.

**Q24. What is TLS?**

A protocol that protects network communication through encryption and authentication.

**Q25. Encryption at rest vs in transit?**

At-rest encryption protects stored data; in-transit encryption protects network communication.

## Migration and Reliability

**Q26. What is TiDB Lightning?**

A bulk data-import tool for TiDB.

**Q27. What is DM?**

TiDB Data Migration, which supports full and incremental migration from supported MySQL-compatible systems.

**Q28. What is an SLI?**

A measurement of service behavior.

**Q29. What is an SLO?**

A target for a service-level indicator.

**Q30. What is an SLA?**

A formal service-level agreement.

**Q31. What is an error budget?**

The permitted unreliability associated with an SLO.

---

# 19. 📚 Complete Production Engineering Glossary

| Term | Meaning |
|---|---|
| Production | Environment serving real users and business workloads |
| Staging | Pre-production environment used for final validation |
| Topology | Arrangement of system components |
| Failure Domain | Resources that may fail together |
| Availability Zone | Isolated infrastructure location within a cloud region |
| TiUP | TiDB package and cluster-management tool |
| Deployment | Installing and configuring software for operation |
| Infrastructure | Compute, storage, network, and related resources |
| CPU | Processor resource used for computation |
| RAM | Fast temporary working memory |
| IOPS | Input/output operations per second |
| Bandwidth | Amount of data transferable per unit of time |
| Latency | Time taken for an operation |
| Redundancy | Additional resources that provide protection against failures |
| High Availability | Ability to continue service despite supported failures |
| Replication | Maintaining copies of data |
| Quorum | Majority required for consensus decisions |
| Raft | Consensus protocol used for replicated state |
| Leader Election | Selecting a new Raft leader |
| Failover | Moving service responsibility to a healthy alternative |
| Availability | Degree to which a service is accessible |
| Vertical Scaling | Increasing resources on a machine |
| Horizontal Scaling | Adding machines |
| Scale-out | Adding capacity |
| Scale-in | Removing capacity |
| Capacity Planning | Estimating future resource requirements |
| Headroom | Spare capacity available for growth and operations |
| Benchmark | Controlled workload test |
| Rolling Upgrade | Upgrading components gradually |
| Maintenance Window | Planned period for operational changes |
| Configuration Drift | Unintended differences between system configurations |
| Backup | Recoverable copy of data |
| Full Backup | Complete selected dataset at a particular point |
| Incremental Backup | Backup of changes relative to an earlier backup point |
| Snapshot | Consistent data state captured at a point in time |
| Log Backup | Backup of incremental database changes |
| BR | TiDB Backup & Restore tool |
| Retention | Period for which backups or records are kept |
| Disaster Recovery | Process of restoring systems after major failures |
| DR Site | Alternative infrastructure location for recovery |
| RPO | Recovery Point Objective; acceptable data-loss window |
| RTO | Recovery Time Objective; acceptable recovery duration |
| PITR | Point-in-Time Recovery |
| NTP | Network Time Protocol |
| Monitoring | Continuous observation of system health |
| Observability | Ability to understand internal system behavior from its outputs |
| Metric | Numerical measurement over time |
| Log | Timestamped record of events |
| Trace | Record of a request's path through services |
| Prometheus | Metrics collection and monitoring system |
| Grafana | Monitoring visualization platform |
| QPS | Queries per second |
| TPS | Transactions per second |
| P50 | 50th-percentile latency |
| P95 | 95th-percentile latency |
| P99 | 99th-percentile latency |
| Slow Query Log | Records of queries exceeding configured thresholds |
| Alert | Notification of a condition requiring attention |
| Alert Fatigue | Reduced responsiveness caused by excessive alerts |
| Incident | Event disrupting or threatening normal service |
| Mitigation | Action reducing incident impact |
| Postmortem | Analysis after an incident |
| Runbook | Documented procedure for handling an operational situation |
| Authentication | Verifying identity |
| Authorization | Controlling permitted actions |
| RBAC | Role-Based Access Control |
| Least Privilege | Granting only necessary permissions |
| TLS | Transport Layer Security |
| Certificate | Digital document binding identity to a public key |
| CA | Certificate Authority |
| mTLS | Mutual TLS |
| Encryption at Rest | Protecting stored data |
| Encryption in Transit | Protecting data during network transfer |
| TDE | Transparent Data Encryption |
| KMS | Key Management Service |
| Secret | Sensitive credential or cryptographic material |
| Workload Isolation | Separating or controlling different workloads |
| Resource Group | Group of workloads subject to resource-control settings |
| RU | Request Unit |
| Throttling | Deliberately limiting resource consumption |
| Topology Label | Metadata describing infrastructure location |
| Placement Rule | Rule controlling replica placement and roles |
| Data Residency | Requirements governing where data may be stored |
| Migration | Moving data and workloads between database systems |
| ETL | Extract, Transform, Load |
| TiDB Lightning | Bulk data-import tool |
| DM | TiDB Data Migration |
| Binlog | Binary log recording database changes |
| Cutover | Transition from an old system to a new one |
| Rollback Plan | Procedure for returning to an earlier system state |
| TCO | Total Cost of Ownership |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| Error Budget | Permitted unreliability under an SLO |

---

# 20. ✅ Module 03 Completion Checklist

## Production Architecture
- [ ] Explain production environments.
- [ ] Distinguish development, testing, staging, and production.
- [ ] Design a logical TiDB topology.
- [ ] Understand failure domains.
- [ ] Understand availability zones.

## Deployment
- [ ] Explain TiUP.
- [ ] Understand self-managed and managed deployments.
- [ ] Understand infrastructure requirements.
- [ ] Read a topology file.
- [ ] Understand deployment validation.
- [ ] Verify cluster health.

## High Availability
- [ ] Explain redundancy.
- [ ] Explain replication.
- [ ] Calculate Raft quorum.
- [ ] Explain leader election.
- [ ] Understand failover.
- [ ] Explain the impact of TiDB, TiKV, and PD failures.
- [ ] Distinguish replication from backup.

## Scaling
- [ ] Explain vertical and horizontal scaling.
- [ ] Explain scale-out and scale-in.
- [ ] Understand independent component scaling.
- [ ] Perform capacity estimates.
- [ ] Understand storage headroom.
- [ ] Explain why benchmarking matters.

## Maintenance
- [ ] Explain rolling upgrades.
- [ ] Understand compatibility checks.
- [ ] Plan maintenance windows.
- [ ] Understand configuration drift.
- [ ] Document operational changes.

## Backup and Recovery
- [ ] Explain full backups.
- [ ] Explain incremental backups.
- [ ] Explain snapshot backups.
- [ ] Explain log backups.
- [ ] Understand BR.
- [ ] Configure a suitable backup destination.
- [ ] Understand retention.
- [ ] Restore a backup in a test environment.
- [ ] Explain PITR.
- [ ] Calculate RPO and RTO.
- [ ] Perform a DR exercise.

## Monitoring and Troubleshooting
- [ ] Explain monitoring and observability.
- [ ] Understand metrics, logs, and traces.
- [ ] Explain Prometheus and Grafana.
- [ ] Understand QPS and TPS.
- [ ] Understand P50, P95, and P99.
- [ ] Inspect slow queries.
- [ ] Investigate CPU and disk pressure.
- [ ] Understand Region health.
- [ ] Build operational alerts.
- [ ] Write incident runbooks.

## Security
- [ ] Explain authentication and authorization.
- [ ] Create database users.
- [ ] Apply least privilege.
- [ ] Understand RBAC.
- [ ] Understand TLS.
- [ ] Explain mTLS.
- [ ] Understand encryption at rest.
- [ ] Understand key management.
- [ ] Protect secrets.
- [ ] Secure backup destinations.

## Resource Management
- [ ] Explain workload isolation.
- [ ] Understand resource groups.
- [ ] Explain RU.
- [ ] Understand throttling.
- [ ] Design workload priorities.

## Placement
- [ ] Explain topology labels.
- [ ] Understand placement rules.
- [ ] Understand geographic distribution.
- [ ] Explain data residency.

## Migration
- [ ] Explain ETL.
- [ ] Understand TiDB Lightning.
- [ ] Understand DM.
- [ ] Explain full and incremental migration.
- [ ] Understand binlog replication.
- [ ] Plan migration cutover.
- [ ] Validate migrated data.
- [ ] Create a rollback plan.

## Reliability
- [ ] Explain SLI, SLO, and SLA.
- [ ] Calculate an error budget.
- [ ] Understand incident response.
- [ ] Explain postmortems.
- [ ] Understand TCO.

---

# 🌸 Final Chapter — The Mindset of a Production Database Engineer

My friend, now pause for a moment. ❤️

We have covered a lot.

But I want you to remember something more important than any individual command.

A production database engineer does not simply ask:

> Is TiDB running?

They ask:

- Is it running correctly?
- Can it survive a node failure?
- Can it survive a zone failure under our chosen topology?
- Are committed transactions safe?
- Can we recover accidental deletion?
- Are backups actually restorable?
- Are permissions restricted?
- Can we detect performance degradation?
- Can we scale before capacity becomes critical?
- Can we upgrade without unnecessary disruption?
- Can we explain what happened during an incident?

That is the mindset we are building.

## 🪷 The Three Principles

**1. Protect the data.**

A fast database is useful. A database that loses important committed information is a business disaster.

**2. Measure before changing.**

Do not guess your way through production incidents. Collect evidence, inspect metrics, understand execution plans, and make controlled changes.

**3. Prepare before failure.**

Backups, recovery exercises, monitoring, security, and runbooks are most valuable when they are already prepared — not when everyone is panicking.

> A wise engineer does not wait for the storm to learn how to build a shelter. 🌧️

And one last thing:

**Completing this README does not automatically make a cluster production-ready.** You must perform the deployment, security, backup, restore, failure, and monitoring exercises in a suitable environment. Real engineering is proven through tested behavior, not just written knowledge.

---

## 🏁 TiDB Learning Track — Completion

| Module | Focus | Status |
|---|---|---|
| Module 01 | Foundations & Architecture | 📘 Covered |
| Module 02 | Applied & Advanced Engineering | 📘 Covered |
| Module 03 | Production & Industry Engineering | 📘 Covered |

**TiDB learning track: all three modules covered.** 🎉

The next step is not another TiDB chapter. It is to implement the production engineering project, test the recovery procedures, and document the results in your GitHub learning repository.

You now have the complete conceptual path from understanding TiDB's internal architecture to designing and operating a production-oriented TiDB environment. ❤️
