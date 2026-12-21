# 🔴 REDIS LEVEL 03 — MODULE 03
# DISTRIBUTED REDIS ENGINEERING

### 🌐 From Single Redis Server to Distributed, Scalable & Fault-Tolerant Systems

> **Module Mission:** Learn how multiple Redis instances cooperate, replicate data, distribute workloads, detect failures, perform failovers and support reliable applications in distributed environments.

---

# 🌟 00. WELCOME TO THE FINAL REDIS MODULE!

Bhai, ek interesting situation imagine karo. 😂

Tumne ek application banayi:

**CampusFlow — A Smart College Management Platform**

Ismein:

- 50,000 students registered hain.
- 5,000 students simultaneously active hain.
- Login sessions Redis mein store hote hain.
- Notifications Redis se deliver hoti hain.
- Leaderboards Redis Sorted Sets use karte hain.
- Background jobs Redis Streams use karte hain.
- Rate limiting Redis se control hoti hai.

Initially tumhare paas sirf ek Redis server tha.

```text
              CAMPUSFLOW APP
                     |
                     ▼
                REDIS SERVER
                     |
                     ▼
                  DATA
```

Sab kuch mast chal raha tha. 😎

Lekin ek din...

💥 Redis server crash!

Ab kya?

- Login sessions unavailable.
- Application requests fail.
- Background jobs ruk gaye.
- Notifications delay ho gayi.
- Leaderboard unavailable.

Tum sochte ho:

"Ek Redis server par itni dependency rakhna shayad galat decision tha." 😭

Exactly!

Production systems mein ek single server failure poore application ko affect kar sakta hai.

Is problem ko solve karne ke liye hum distributed Redis architecture use karte hain.

## 00.1 — What is a Distributed System?

Simple language mein:

A distributed system is a collection of multiple independent computers or processes that communicate over a network and cooperate to perform a larger task.

Imagine ek school mein:

- Building A mein administration.
- Building B mein library.
- Building C mein computer laboratory.

Sab alag locations par hain, lekin ek common institution ke liye kaam karte hain.

Distributed computer system mein bhi multiple machines cooperate karti hain.

```text
                 DISTRIBUTED SYSTEM
                         |
             ┌───────────┼───────────┐
             |           |           |
             ▼           ▼           ▼
          SERVER A    SERVER B    SERVER C
             |           |           |
             └───────────┼───────────┘
                         |
                         ▼
                  NETWORK COMMUNICATION
```

### Redis distributed architecture

```text
                 APPLICATION
                       |
                       ▼
               REDIS CLIENT
                       |
            ┌──────────┼──────────┐
            |          |          |
            ▼          ▼          ▼
         NODE A     NODE B     NODE C
            |          |          |
            └──────────┼──────────┘
                       |
                       ▼
              DISTRIBUTED DATA SYSTEM
```

Multiple Redis nodes cooperate through replication, cluster coordination or application-level coordination.

---

# 🎯 01. MODULE LEARNING OBJECTIVES

By the end of this module, you should be able to:

## Distributed Systems Fundamentals

- Understand distributed systems.
- Understand single-node limitations.
- Understand horizontal and vertical scaling.
- Understand replication.
- Understand primary-replica architecture.
- Understand asynchronous replication.
- Understand consistency trade-offs.
- Understand network partitions.
- Understand failure detection.
- Understand split-brain scenarios.

## Redis High Availability

- Understand Redis Sentinel.
- Understand Sentinel architecture.
- Understand monitoring and failure detection.
- Understand subjective and objective down states.
- Understand leader election.
- Understand automatic failover.
- Understand replica promotion.
- Understand client reconnection.
- Understand failover testing.

## Redis Cluster

- Understand Redis Cluster architecture.
- Understand hash slots.
- Understand key hashing.
- Understand slot ownership.
- Understand sharding.
- Understand cluster topology.
- Understand cluster redirects.
- Understand `MOVED` and `ASK`.
- Understand resharding.
- Understand cluster failure handling.
- Understand multi-key limitations.

## Distributed Coordination

- Understand distributed locks.
- Understand lock ownership.
- Understand lock expiration.
- Understand safe lock release.
- Understand lease-based coordination.
- Understand fencing tokens.
- Understand idempotency.
- Understand race conditions.
- Understand Lua-based atomic operations.

## Distributed Messaging

- Understand Redis Pub/Sub.
- Understand Redis Streams.
- Understand consumer groups.
- Understand pending entries.
- Understand message acknowledgement.
- Understand consumer recovery.
- Understand delivery guarantees.
- Understand duplicate message handling.

## Production Engineering

- Design distributed Redis deployments.
- Configure Sentinel.
- Configure Redis Cluster.
- Design resilient Redis clients.
- Monitor distributed nodes.
- Test failover.
- Diagnose network failures.
- Design recovery procedures.
- Build production-oriented distributed projects.

## Mandatory implementation target

| Requirement | Target |
|---|---:|
| Major topics | 9 |
| Engineering projects | 8 |
| Practical labs | 20+ |
| Failure scenarios | 12+ |
| Automated tests | Comprehensive |
| Meaningful implementation LOC | 3,500+ |
| Architecture documentation | Complete |
| Final capstone | Distributed CampusFlow |

The 3,500+ LOC target is an implementation target, not a claim that code has already been written.

---

# 🗺️ 02. COMPLETE MODULE LEARNING MAP

```text
            REDIS LEVEL 03
                   |
                   ▼
                MODULE 03
          DISTRIBUTED REDIS
                   |
       ┌───────────┼───────────┐
       |           |           |
       ▼           ▼           ▼
  FUNDAMENTALS  REPLICATION  HIGH AVAILABILITY
       |           |           |
       |           ▼           ▼
       |        PRIMARY      SENTINEL
       |        REPLICA         |
       |           |            |
       └───────────┼────────────┘
                   |
                   ▼
              REDIS CLUSTER
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
        SLOTS   SHARDING  RESHARDING
          |        |        |
          └────────┼────────┘
                   |
                   ▼
          DISTRIBUTED COORDINATION
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
        LOCKS   IDEMPOTENCY LUA
          |        |        |
          └────────┼────────┘
                   |
                   ▼
          DISTRIBUTED MESSAGING
                   |
          ┌────────┴────────┐
          |                 |
          ▼                 ▼
        PUB/SUB           STREAMS
          |                 |
          └────────┬────────┘
                   |
                   ▼
          FAILURE ENGINEERING
                   |
                   ▼
          PRODUCTION ARCHITECTURE
                   |
                   ▼
             CAPSTONE PROJECT
```

## Topic breakdown

| Topic | Name | Difficulty |
|---|---|---|
| M03.01 | Distributed Systems Fundamentals & Redis Topologies | Beginner → Advanced |
| M03.02 | Redis Replication & Consistency Engineering | Intermediate → Advanced |
| M03.03 | Redis Sentinel & High Availability | Intermediate → Advanced |
| M03.04 | Redis Cluster, Hash Slots & Sharding | Intermediate → Advanced |
| M03.05 | Cluster Operations, Resharding & Client Routing | Advanced |
| M03.06 | Distributed Locks, Coordination & Idempotency | Advanced |
| M03.07 | Redis Pub/Sub, Streams & Distributed Messaging | Intermediate → Advanced |
| M03.08 | Failure Detection, Resilience & Distributed Reliability | Advanced |
| M03.09 | Production Deployment, Monitoring & Distributed Architecture | Advanced |

---

# 🧠 03. TOPIC 01 — DISTRIBUTED SYSTEMS FUNDAMENTALS & REDIS TOPOLOGIES

## 3.1 — Why do we need distributed Redis?

Suppose you have a Redis instance.

```text
             APPLICATION
                  |
                  ▼
             REDIS NODE
                  |
                  ▼
               DATA
```

Initially:

- 100 requests per second.
- Small dataset.
- Low memory usage.

After six months:

- 20,000 requests per second.
- Larger dataset.
- More concurrent users.
- Higher availability requirements.

One server may no longer satisfy all requirements.

You need a better architecture.

This leads us to two major scaling approaches.

## 3.2 — Vertical scaling

Vertical scaling means increasing the resources of an existing machine.

Example:

```text
BEFORE

Redis Server
CPU: 2 cores
RAM: 4 GB


AFTER

Redis Server
CPU: 16 cores
RAM: 64 GB
```

You improve the same machine.

### Advantages

- Simpler architecture.
- Fewer distributed coordination problems.
- Easier initial deployment.
- No application-level sharding requirement.

### Disadvantages

- Hardware has limits.
- Larger machines cost more.
- A single-node failure remains a concern.
- Scaling eventually becomes constrained.

## 3.3 — Horizontal scaling

Horizontal scaling means adding more machines or nodes.

```text
BEFORE

         REDIS
           |
           ▼
         NODE A


AFTER

       REDIS SYSTEM
             |
      ┌──────┼──────┐
      |      |      |
      ▼      ▼      ▼
    NODE A NODE B NODE C
```

### Advantages

- Workload can be distributed.
- Additional capacity can be introduced.
- Replication can improve availability.
- Suitable for larger distributed architectures.

### Challenges

- Network communication.
- Data partitioning.
- Consistency.
- Failover.
- Distributed coordination.
- Operational complexity.

**Horizontal scaling is not automatically better. It is useful when the workload and reliability requirements justify the complexity.**

---

## 3.4 — What is a Redis topology?

A topology describes how Redis nodes are arranged and communicate.

Think of it as a map of a railway network.

Stations represent nodes.

Tracks represent communication relationships.

Redis supports several deployment patterns.

### Topology A — Single instance

```text
       APPLICATION
            |
            ▼
         REDIS
```

One Redis server.

Simple, but a single point of failure.

### Topology B — Primary and replica

```text
             CLIENT
               |
               ▼
            PRIMARY
               |
          REPLICATION
               |
               ▼
            REPLICA
```

The primary handles writes and replicates data to replicas.

### Topology C — Sentinel-managed deployment

```text
             CLIENT
               |
               ▼
            PRIMARY
               |
         ┌─────┴─────┐
         |           |
         ▼           ▼
      REPLICA 1   REPLICA 2

       SENTINELS MONITOR
       REDIS TOPOLOGY
```

Sentinel monitors the deployment and can coordinate automatic failover.

### Topology D — Redis Cluster

```text
             APPLICATION
                   |
                   ▼
              CLUSTER CLIENT
                   |
       ┌───────────┼───────────┐
       |           |           |
       ▼           ▼           ▼
     NODE A      NODE B      NODE C
       |           |           |
     SLOTS       SLOTS       SLOTS
```

Data is partitioned across nodes using hash slots.

---

## 3.5 — Availability vs scalability

These are different concepts.

### Scalability

The ability of a system to handle increasing workloads by adding or improving resources.

### Availability

The ability of a system to remain accessible and provide service.

Example:

You have three Redis nodes.

If all three hold the same replicated dataset, they may improve redundancy.

But they do not automatically distribute writes across three independent partitions.

Conversely, a cluster may distribute data across nodes, but losing a node can make some slots unavailable if suitable replicas are not available.

### Remember

```text
REPLICATION ≠ SHARDING
HIGH AVAILABILITY ≠ UNLIMITED SCALABILITY
```

---

## 3.6 — What is a network partition?

Imagine three friends are connected through a phone network.

Suddenly, network connectivity breaks.

Some friends can communicate with each other, but not with everyone.

This is a network partition.

Distributed computers can experience the same problem.

```text
       BEFORE PARTITION

       NODE A ─── NODE B
          |          |
          └── NODE C ┘


       AFTER PARTITION

       NODE A      NODE B
          |          |
          X          X

                NODE C
```

A network partition does not necessarily mean a server has crashed.

The server may still be running but unreachable from another node.

This distinction is critical.

---

## 3.7 — CAP theorem foundations

The CAP theorem is a fundamental distributed-systems concept.

It describes a trade-off involving:

- Consistency.
- Availability.
- Partition tolerance.

### Consistency

All successful reads observe a value consistent with the system's defined consistency guarantees.

### Availability

Every request received by a non-failing node eventually receives a response, although the response may not reflect the latest write.

### Partition tolerance

The system continues operating despite communication failures between parts of the distributed system.

### The important insight

When a network partition occurs, a distributed system cannot simultaneously guarantee both strong consistency and availability for all operations in the simple CAP model.

It must make trade-offs.

### Example

Imagine:

```text
             USER ACCOUNT
                  |
                  ▼
             BALANCE = 500
```

A partition separates two nodes.

One side receives a withdrawal request.

The other side receives a deposit request.

If both sides accept conflicting operations without coordination, the system may produce inconsistent results.

If one side rejects or blocks operations, availability is reduced for that side.

### Redis connection

Redis replication is asynchronous by default.

Therefore, reads from replicas may be stale.

A successful primary write is not automatically guaranteed to have reached every replica.

Redis Sentinel and Redis Cluster provide availability and failover mechanisms, but neither should be treated as a universal guarantee of linearizable consistency under every failure scenario.

### Topic 01 completion checklist

- [ ] Understand distributed systems.
- [ ] Understand vertical scaling.
- [ ] Understand horizontal scaling.
- [ ] Understand Redis topologies.
- [ ] Understand availability.
- [ ] Understand scalability.
- [ ] Understand network partitions.
- [ ] Understand CAP theorem.
- [ ] Distinguish replication and sharding.
- [ ] Draw four Redis topologies.

---

# 🔄 04. TOPIC 02 — REDIS REPLICATION & CONSISTENCY ENGINEERING

Now we learn how Redis nodes share data.

## 4.1 — What is replication?

Replication means maintaining copies of data on multiple nodes.

Imagine a teacher gives the same notes to three students.

If one student's notebook is lost, the others may still have the notes.

Redis replication follows a similar idea.

```text
                PRIMARY
                   |
             DATA CHANGES
                   |
                   ▼
             REPLICATION
                   |
          ┌────────┴────────┐
          |                 |
          ▼                 ▼
       REPLICA 1         REPLICA 2
```

The primary is the source of replication updates.

Replicas maintain copies of the primary dataset.

## 4.2 — Primary-replica architecture

Redis uses primary-replica terminology.

You may also encounter the older terms master and slave in historical documentation or commands.

Example:

```text
                 CLIENT
                    |
                    ▼
                 PRIMARY
                    |
            ┌───────┴───────┐
            |               |
            ▼               ▼
         REPLICA A       REPLICA B
```

Typical responsibilities:

### Primary

- Accepts writes.
- Processes commands.
- Sends replication data.
- Maintains replication state.

### Replica

- Receives replication updates.
- Applies replicated data.
- Can serve reads when configured and appropriate.
- May be promoted during failover.

---

## 4.3 — Configure replication

For a test environment, start two Redis instances.

Example:

```text
Primary:
127.0.0.1:6379

Replica:
127.0.0.1:6380
```

On the replica:

```redis
REPLICAOF 127.0.0.1 6379
```

Inspect:

```redis
INFO REPLICATION
```

You should investigate fields such as:

- `role`
- `connected_slaves`
- `master_host`
- `master_port`
- `master_link_status`
- `master_replid`
- `master_repl_offset`

Exact fields depend on node role and Redis version.

On the primary, inspect:

```redis
INFO REPLICATION
```

Observe connected replicas.

### Test

On the primary:

```redis
SET course:name Redis
```

On the replica:

```redis
GET course:name
```

Observe replication.

### Important

Replication is not the same as a synchronous database transaction.

A write accepted by the primary may not yet have been applied by a replica.

---

## 4.4 — What is asynchronous replication?

Imagine you send a message to a friend.

You send it now.

Your friend receives it a little later.

This is asynchronous communication.

Redis replication is asynchronous by default.

```text
CLIENT
  |
  | SET balance 500
  ▼
PRIMARY
  |
  | Acknowledges write
  |
  └──────────────► REPLICA
                    |
                    ▼
                Applies update
```

The primary may acknowledge the write before a replica has processed it.

### Consequence

If the primary fails immediately after acknowledging a write, the promoted replica may not contain that latest write.

This is called a replication lag or data-loss window.

---

## 4.5 — What is replication lag?

Replication lag is the delay between a change being accepted on the primary and becoming available on a replica.

Example:

```text
Primary write:  10:00:00.000
Replica update: 10:00:00.050
```

Approximate lag:

```text
50 milliseconds
```

Real replication monitoring involves offsets and replication state, not just timestamps.

### Why does lag happen?

- Network latency.
- Slow replica processing.
- High write volume.
- CPU pressure.
- Large data transfer.
- Disk or operating-system pressure.
- Network interruption.

### Engineering consequence

A read from a replica may return an older value.

---

## 4.6 — Full synchronisation and partial synchronisation

Redis replication supports initial synchronisation and incremental update mechanisms.

### Full synchronisation

When a replica needs a complete dataset synchronisation, the primary can create an RDB snapshot and transfer it to the replica.

Conceptually:

```text
              PRIMARY
                 |
                 ▼
           CREATE SNAPSHOT
                 |
                 ▼
              RDB DATA
                 |
                 ▼
          TRANSFER TO REPLICA
                 |
                 ▼
           LOAD DATASET
                 |
                 ▼
          CONTINUE REPLICATION
```

### Partial synchronisation

When possible, a replica can request missing updates using replication history maintained by the primary.

This avoids transferring the entire dataset again.

Redis uses replication IDs and offsets to track replication progress.

### What is a replication offset?

Think of a long notebook.

You want to know how far a student has copied.

A replication offset identifies progress through the replication stream.

```text
Primary offset:  10000
Replica offset:   9500

Difference:        500
```

This simplified difference represents replication progress, not a direct measurement of time.

---

## 4.7 — Replication backlog

Redis maintains a replication backlog buffer that can support partial resynchronisation.

Imagine a train station storing recent announcements.

If a passenger misses a small number of announcements, they may be able to catch up without receiving the entire history.

Similarly, a replica may recover missed replication updates if they remain available in the backlog.

If the missing history is no longer available, full synchronisation may be required.

Inspect replication information:

```redis
INFO REPLICATION
```

Study:

- Replication backlog size.
- Replication backlog history length.
- Replication offsets.
- Replication IDs.

Field names vary by version.

---

## 4.8 — Read scaling

Replicas can be used for read workloads.

Example:

```text
                 APPLICATION
                      |
             ┌────────┴────────┐
             |                 |
             ▼                 ▼
          WRITES             READS
             |                 |
             ▼                 ▼
          PRIMARY           REPLICA
```

This can distribute read traffic.

But there is a critical issue:

**Replica reads may be stale.**

Example:

```text
Primary:
stock = 10

Application:
DECR stock

Primary:
stock = 9

Replica:
stock = 10
```

If the replica has not applied the update, a read can return 10.

### When are replica reads acceptable?

Potential examples:

- Public product descriptions.
- Analytics snapshots.
- Non-critical dashboards.
- Content where slight staleness is acceptable.

### When might they be inappropriate?

- Critical account balance checks.
- Inventory decisions requiring strict freshness.
- Security-sensitive state transitions.
- Operations requiring read-after-write consistency.

Application requirements must determine the routing strategy.

---

## 4.9 — WAIT command

Redis provides:

```redis
WAIT
```

It allows a client to wait for acknowledgements from a specified number of replicas for previous writes on the same connection.

Example:

```redis
SET order:101 paid
WAIT 1 1000
```

Conceptually:

- Wait for at least one replica acknowledgement.
- Timeout after the specified time in milliseconds.

Important:

`WAIT` improves practical replication acknowledgement behaviour but does not make Redis strongly consistent or guarantee that acknowledged data can never be lost during every failover scenario.

It is not a substitute for a transactional consensus protocol.

---

## 4.10 — Replication security

Production replication should use:

- Network isolation.
- Authentication.
- TLS where appropriate.
- Protected Redis endpoints.
- Restricted administrative access.
- Monitoring.
- Secure configuration management.

Never expose an unauthenticated Redis port directly to the public internet.

---

## 4.11 — Replication project experiment

Build a two-node replication environment.

### Steps

1. Start primary.
2. Start replica.
3. Configure `REPLICAOF`.
4. Inspect replication state.
5. Write test keys.
6. Read from replica.
7. Generate a larger write workload.
8. Observe replication offsets.
9. Disconnect the replica temporarily.
10. Reconnect it.
11. Observe partial or full resynchronisation behaviour.
12. Document results.

### Topic 02 completion checklist

- [ ] Understand replication.
- [ ] Configure primary-replica topology.
- [ ] Understand asynchronous replication.
- [ ] Understand replication lag.
- [ ] Understand full synchronisation.
- [ ] Understand partial synchronisation.
- [ ] Understand replication offsets.
- [ ] Understand replication backlog.
- [ ] Test replica reads.
- [ ] Understand WAIT.
- [ ] Investigate replica recovery.

---

# 🛡️ 05. TOPIC 03 — REDIS SENTINEL & HIGH AVAILABILITY

Now imagine the primary Redis server fails.

Who notices?

Who decides that the primary is unavailable?

Who promotes a replica?

Who informs the application?

This is where Redis Sentinel enters. 🚀

## 5.1 — What is Redis Sentinel?

Redis Sentinel is a distributed system for monitoring Redis primary-replica deployments and providing high-availability capabilities.

Its major responsibilities include:

1. Monitoring.
2. Failure detection.
3. Notifications.
4. Configuration discovery.
5. Automatic failover.

### School analogy

Imagine a school has a head teacher.

If the head teacher becomes unavailable, other teachers coordinate and appoint an acting head teacher.

Sentinel performs a related coordination role for Redis deployments.

```text
                 SENTINEL SYSTEM
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       SENTINEL A  SENTINEL B  SENTINEL C
          |            |            |
          └────────────┼────────────┘
                       |
                       ▼
               MONITOR REDIS
                       |
              ┌────────┴────────┐
              |                 |
              ▼                 ▼
           PRIMARY           REPLICA
```

Sentinel does not store your application dataset as a Redis replica.

It monitors and coordinates the Redis topology.

---

## 5.2 — Why multiple Sentinels?

Suppose only one Sentinel monitors Redis.

That Sentinel itself may fail.

Now who monitors the primary?

A distributed Sentinel deployment uses multiple Sentinel processes.

Example:

```text
         SENTINEL A
              |
         SENTINEL B
              |
         SENTINEL C
```

They exchange information and participate in failure detection and failover decisions.

A common production deployment uses at least three Sentinel instances distributed across independent failure domains.

Do not put every Sentinel on the same machine and assume you have meaningful redundancy.

---

## 5.3 — What is SDOWN?

SDOWN means Subjectively Down.

A Sentinel considers a monitored Redis instance unavailable from its own perspective after the configured failure-detection conditions are met.

Imagine:

Teacher A cannot contact the head teacher.

Teacher A suspects the head teacher is unavailable.

That is a subjective observation.

---

## 5.4 — What is ODOWN?

ODOWN means Objectively Down.

For a primary monitored by Sentinel, enough Sentinels agree that the primary is unavailable according to the configured quorum.

```text
Sentinel A: Primary unavailable
Sentinel B: Primary unavailable
Sentinel C: Primary unavailable

             |
             ▼
        QUORUM REACHED
             |
             ▼
            ODOWN
```

### SDOWN vs ODOWN

| Feature | SDOWN | ODOWN |
|---|---|---|
| Meaning | Subjective down | Objective down |
| Scope | Individual Sentinel's observation | Quorum-based agreement |
| Decision | Local suspicion | Shared failure determination |
| Purpose | Initial detection | Coordinate failover |

ODOWN does not mean the server is physically destroyed.

It means the Sentinel system has reached the relevant objective failure-detection condition.

---

## 5.5 — What is quorum?

Quorum is the number of Sentinel votes required for the relevant objective-down determination.

Example:

```text
Sentinel count: 3
Configured quorum: 2
```

At least two Sentinels must report the primary down for the objective-down condition.

However, quorum and the authorization needed to perform failover are not exactly the same concept.

Sentinel also uses an election process to authorise a Sentinel to perform failover.

Do not confuse the two.

---

## 5.6 — Sentinel failover process

Imagine the primary fails.

The process is conceptually:

```text
              PRIMARY FAILURE
                     |
                     ▼
             SENTINEL DETECTION
                     |
                     ▼
                SDOWN
                     |
                     ▼
                ODOWN
                     |
                     ▼
            FAILOVER ELECTION
                     |
                     ▼
           AUTHORISED SENTINEL
                     |
                     ▼
           SELECT REPLICA CANDIDATE
                     |
                     ▼
            PROMOTE REPLICA
                     |
                     ▼
          RECONFIGURE OTHER REPLICAS
                     |
                     ▼
          ANNOUNCE NEW PRIMARY
```

This process is not instantaneous.

Failover timing depends on configuration, failure detection, election, replica selection and network conditions.

---

## 5.7 — Sentinel configuration

A simplified configuration example:

```conf
port 26379

sentinel monitor campus-primary 127.0.0.1 6379 2

sentinel down-after-milliseconds campus-primary 5000

sentinel failover-timeout campus-primary 60000

sentinel parallel-syncs campus-primary 1
```

Explanation:

| Setting | Meaning |
|---|---|
| `port` | Sentinel listening port |
| `sentinel monitor` | Defines the monitored primary |
| `down-after-milliseconds` | Failure suspicion threshold |
| `failover-timeout` | Failover timing parameter |
| `parallel-syncs` | Controls simultaneous replica reconfiguration/synchronisation |

These values are examples for a test environment, not universal production defaults.

Sentinel configuration also includes authentication, TLS, announcements and other deployment-specific settings.

---

## 5.8 — Sentinel commands

Discover the current primary:

```redis
SENTINEL GET-MASTER-ADDR-BY-NAME campus-primary
```

Inspect monitored masters:

```redis
SENTINEL MASTERS
```

Inspect replicas:

```redis
SENTINEL REPLICAS campus-primary
```

Inspect Sentinel peers:

```redis
SENTINEL SENTINELS campus-primary
```

Check Sentinel state:

```redis
INFO SENTINEL
```

Exact command behaviour should be checked against the Redis version being used.

---

## 5.9 — How should the application connect?

This is extremely important.

A common beginner mistake:

```python
client = redis.Redis(
    host="127.0.0.1",
    port=6379
)
```

Then the primary changes during failover.

The application continues trying the old primary address.

Requests fail.

A Sentinel-aware client should discover the current primary using Sentinel.

### Python example

```python
from redis.sentinel import Sentinel


sentinel = Sentinel(
    [
        ("127.0.0.1", 26379),
        ("127.0.0.1", 26380),
        ("127.0.0.1", 26381),
    ],
    socket_timeout=0.5,
    decode_responses=True,
)

primary = sentinel.master_for(
    "campus-primary",
    socket_timeout=1.0,
    decode_responses=True,
)

replica = sentinel.slave_for(
    "campus-primary",
    socket_timeout=1.0,
    decode_responses=True,
)

primary.set("course:name", "Redis")

print(primary.get("course:name"))
```

This is an illustrative redis-py Sentinel connection pattern.

Production applications must configure appropriate credentials, TLS, connection pools, timeouts and retry behaviour.

---

## 5.10 — Failover experiment

Create:

- One primary.
- Two replicas.
- Three Sentinel processes.

Test:

1. Write keys to primary.
2. Verify replication.
3. Stop the primary in a controlled environment.
4. Observe Sentinel failure detection.
5. Observe failover election.
6. Identify the promoted replica.
7. Discover the new primary.
8. Verify application reconnection.
9. Verify dataset state.
10. Restore the old primary as a replica when appropriate.

### Important lesson

Sentinel improves availability, but it cannot guarantee zero data loss.

Asynchronous replication means the promoted replica may not contain every recently acknowledged primary write.

### Topic 03 completion checklist

- [ ] Understand Sentinel.
- [ ] Understand SDOWN.
- [ ] Understand ODOWN.
- [ ] Understand quorum.
- [ ] Understand failover election.
- [ ] Configure multiple Sentinels.
- [ ] Discover primary address.
- [ ] Use Sentinel-aware client.
- [ ] Perform controlled failover.
- [ ] Test application reconnection.
- [ ] Document data-loss behaviour.

---

# 🌐 06. TOPIC 04 — REDIS CLUSTER, HASH SLOTS & SHARDING

Now we move to one of the most important Redis distributed architectures.

**Redis Cluster.**

## 6.1 — What is sharding?

Imagine a library has 30,000 books.

Instead of keeping everything in one room, the books are divided across three rooms.

```text
                 30,000 BOOKS
                       |
             ┌─────────┼─────────┐
             |         |         |
             ▼         ▼         ▼
          ROOM A     ROOM B    ROOM C
          10,000     10,000    10,000
```

This is the basic idea of sharding.

Sharding means partitioning a dataset into multiple parts and distributing those parts across different nodes.

Redis Cluster uses sharding.

---

## 6.2 — Why is sharding useful?

Suppose one Redis node has limited memory.

You need to store a dataset larger than that node can comfortably support.

With sharding:

```text
             APPLICATION DATA
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
        SHARD A    SHARD B    SHARD C
```

Each node owns a portion of the dataset.

This can increase aggregate storage capacity and distribute workload.

However, actual throughput scaling depends on the workload, network and node resources.

---

## 6.3 — What is Redis Cluster?

Redis Cluster is Redis's distributed deployment mode that partitions data across multiple Redis nodes using hash slots.

It provides:

- Data sharding.
- Node discovery.
- Cluster membership.
- Primary-replica relationships.
- Failover mechanisms.
- Client redirection.

### Architecture

```text
                   APPLICATION
                        |
                        ▼
                  CLUSTER CLIENT
                        |
          ┌─────────────┼─────────────┐
          |             |             |
          ▼             ▼             ▼
       PRIMARY A     PRIMARY B     PRIMARY C
          |             |             |
          ▼             ▼             ▼
       REPLICA A     REPLICA B     REPLICA C
```

Each primary owns a subset of hash slots.

Its replica provides a redundant copy of that primary's data.

---

## 6.4 — What are hash slots?

Redis Cluster divides the keyspace into exactly:

**16,384 hash slots.**

Every key maps to one of these slots.

```text
          REDIS CLUSTER HASH SLOTS

        0 ───────────────── 16383

        ┌────────┬────────┬────────┐
        │ Node A │ Node B │ Node C │
        └────────┴────────┴────────┘

        Slots distributed among primaries.
```

The exact slot ranges depend on cluster configuration.

### How is a slot calculated?

Conceptually:

```text
slot = CRC16(key) mod 16384
```

Redis Cluster uses CRC16-based hashing for slot assignment.

There is an important special case: hash tags.

---

## 6.5 — What are hash tags?

Suppose you have:

```text
user:101:profile
user:101:orders
user:101:settings
```

You want related keys to be stored in the same slot.

Redis Cluster supports hash tags.

Example:

```text
{user:101}:profile
{user:101}:orders
{user:101}:settings
```

The substring inside the first valid pair of braces is used for slot calculation.

Conceptually:

```text
{user:101}:profile
       |
       ▼
   HASH TAG
       |
       ▼
    user:101
       |
       ▼
    HASH SLOT
```

All three keys map to the same slot because they share the same hash tag.

### Why is this useful?

Redis Cluster generally requires multi-key operations to involve keys in the same slot.

Hash tags help keep related keys together.

---

## 6.6 — Multi-key operations

Consider:

```redis
MSET user:1 Aman user:2 Rahul
```

In Redis Cluster, the keys may map to different slots.

The operation can fail with a cross-slot error.

Use hash tags:

```redis
MSET {group:1}:user:1 Aman {group:1}:user:2 Rahul
```

Now both keys share the same hash tag.

They map to the same slot.

### Architecture trade-off

Hash tags improve multi-key locality.

But using one very popular hash tag for too many keys can create a hot slot.

That means one cluster node may receive disproportionately high traffic.

Design hash tags carefully.

---

## 6.7 — Key routing

How does a Redis Cluster client know which node should receive a command?

It calculates the key's hash slot.

Then it checks which primary owns that slot.

```text
              CLIENT
                 |
                 ▼
             REDIS KEY
                 |
                 ▼
            HASH FUNCTION
                 |
                 ▼
             HASH SLOT
                 |
                 ▼
          SLOT OWNER LOOKUP
                 |
                 ▼
            TARGET NODE
```

Redis Cluster clients should understand cluster topology and redirects.

A non-cluster-aware client may not correctly handle routing.

---

## 6.8 — MOVED redirect

Imagine the client believes a key belongs to Node A.

But the slot is actually owned by Node B.

Redis may return a `MOVED` redirect.

Conceptually:

```text
CLIENT
  |
  ▼
NODE A
  |
  ▼
MOVED
  |
  ▼
NODE B
```

`MOVED` indicates that the slot has a different owner.

The client should update its slot mapping and send the request to the correct node.

---

## 6.9 — ASK redirect

During slot migration, a slot may be in a transitional state.

Redis can return an `ASK` redirect.

The client temporarily sends the operation to another node.

The client uses:

```redis
ASKING
```

before the redirected command.

### MOVED vs ASK

| Feature | MOVED | ASK |
|---|---|---|
| Meaning | Slot ownership changed | Temporary migration redirect |
| Routing implication | Update slot mapping | Redirect current operation |
| Typical context | Stable ownership change | Slot migration |
| Client behaviour | Refresh slot map | Use ASKING and retry |

This distinction is important for cluster-aware client implementation.

---

## 6.10 — Cluster configuration

A simplified node configuration:

```conf
port 7000

cluster-enabled yes

cluster-config-file nodes-7000.conf

cluster-node-timeout 5000

appendonly yes
```

The cluster configuration file is maintained by Redis.

It is not a normal application configuration file to manually edit.

Each cluster node needs its own appropriate configuration and node-specific files.

### Cluster creation

Redis provides:

```bash
redis-cli --cluster create
```

An illustrative local command:

```bash
redis-cli --cluster create \
127.0.0.1:7000 \
127.0.0.1:7001 \
127.0.0.1:7002 \
127.0.0.1:7003 \
127.0.0.1:7004 \
127.0.0.1:7005 \
--cluster-replicas 1
```

This example assumes six Redis Cluster nodes are already running and configured correctly.

With one replica per primary, the tool can arrange three primary-replica pairs.

---

## 6.11 — Cluster inspection

Useful commands:

```redis
CLUSTER INFO
```

```redis
CLUSTER NODES
```

```redis
CLUSTER SLOTS
```

```redis
CLUSTER SHARDS
```

Command availability and output formats depend on Redis version.

Investigate:

- Cluster state.
- Known nodes.
- Primary nodes.
- Replica nodes.
- Slot ownership.
- Node connectivity.
- Cluster epoch.
- Failover state.

---

## 6.12 — Redis Cluster vs Sentinel

This is a very important comparison.

| Feature | Sentinel | Redis Cluster |
|---|---|---|
| Primary goal | High availability | Sharding and high availability |
| Data partitioning | No automatic sharding | Yes |
| Main data topology | Primary and replicas | Multiple shard primaries and replicas |
| Automatic failover | Yes | Yes |
| Hash slots | No | Yes |
| Multi-key restrictions | No cluster slot restrictions | Keys generally need same slot |
| Client | Sentinel-aware client | Cluster-aware client |

### Which one should you choose?

Use Sentinel when:

- One primary dataset fits on a node.
- You need failover.
- You do not need Redis Cluster sharding.

Use Redis Cluster when:

- You need horizontal data partitioning.
- Dataset size exceeds practical single-primary capacity.
- Workload can be partitioned.
- Your application can handle cluster routing and multi-key restrictions.

---

## 6.13 — Cluster lab

Create a local six-node cluster.

Requirements:

1. Start six Redis processes.
2. Enable cluster mode.
3. Create cluster.
4. Inspect node membership.
5. Inspect slot ranges.
6. Write test keys.
7. Determine key slots.
8. Observe node routing.
9. Test hash tags.
10. Perform controlled primary failure.
11. Observe replica promotion.
12. Verify cluster state.

### Topic 04 completion checklist

- [ ] Understand sharding.
- [ ] Understand Redis Cluster.
- [ ] Understand 16,384 slots.
- [ ] Understand CRC16 slot mapping.
- [ ] Understand hash tags.
- [ ] Understand multi-key constraints.
- [ ] Understand MOVED.
- [ ] Understand ASK.
- [ ] Create a Redis Cluster.
- [ ] Inspect cluster topology.
- [ ] Test cluster failover.

---

# 🔧 07. TOPIC 05 — CLUSTER OPERATIONS, RESHARDING & CLIENT ROUTING

Creating a Redis Cluster is only the beginning.

Real engineering includes changing the cluster while applications are running.

This is where cluster operations become important.

## 7.1 — What is resharding?

Imagine three warehouses.

```text
Warehouse A: 70% workload
Warehouse B: 20% workload
Warehouse C: 10% workload
```

Warehouse A is overloaded.

You move some inventory from A to B and C.

This is similar to resharding.

Resharding means changing the distribution of hash slots across cluster nodes.

```text
BEFORE

NODE A → 70% slots
NODE B → 20% slots
NODE C → 10% slots


AFTER

NODE A → 34% slots
NODE B → 33% slots
NODE C → 33% slots
```

These percentages are illustrative.

The goal is not always perfect equality. Actual slot assignment should account for capacity and workload.

---

## 7.2 — Why resharding is required

Possible reasons:

- New nodes added.
- Node removed.
- Capacity increased.
- Hotspot discovered.
- Uneven data distribution.
- Workload growth.
- Hardware replacement.

### Important

Equal slot distribution does not guarantee equal workload.

One slot may contain much more data or receive far more traffic than another.

---

## 7.3 — Add a cluster node

Redis Cluster supports adding nodes through cluster-management operations.

Example:

```bash
redis-cli --cluster add-node \
127.0.0.1:7006 \
127.0.0.1:7000
```

This is an illustrative command for a running cluster.

A newly added primary may initially own no slots.

It must be assigned slots to serve as a data-bearing shard.

---

## 7.4 — Remove a cluster node

Before removing a primary node, migrate its slots to other primaries.

Conceptually:

```text
NODE A
  |
  ▼
MIGRATE SLOTS
  |
  ▼
NODE B / NODE C
  |
  ▼
REMOVE EMPTY NODE
```

Do not simply terminate a primary while it owns slots and expect the cluster to remain healthy.

---

## 7.5 — Cluster resharding command

Redis provides:

```bash
redis-cli --cluster reshard
```

This interactive command can guide slot migration.

For example:

```bash
redis-cli --cluster reshard 127.0.0.1:7000
```

You will be prompted for:

- Number of slots to move.
- Destination node ID.
- Source node IDs.

Review the migration plan before confirming it.

---

## 7.6 — Slot migration

During resharding, slots can be marked as:

- Importing.
- Migrating.

Redis uses these states to coordinate key movement.

Conceptually:

```text
SOURCE NODE
     |
     | MIGRATING
     ▼
   SLOT DATA
     |
     | TRANSFER
     ▼
DESTINATION NODE
     |
     | IMPORTING
     ▼
 NEW SLOT OWNER
```

The client may encounter `ASK` redirects during migration.

After migration completes, stable slot ownership can be updated.

---

## 7.7 — Cluster-aware client

A cluster-aware client must:

1. Discover cluster topology.
2. Calculate hash slots.
3. Route commands.
4. Handle MOVED.
5. Handle ASK.
6. Refresh topology.
7. Reconnect after failures.
8. Apply safe retry policies.

### Python example

```python
from redis.cluster import RedisCluster


client = RedisCluster(
    host="127.0.0.1",
    port=7000,
    decode_responses=True,
)

client.set("course:name", "Redis")

print(client.get("course:name"))
```

This uses redis-py's cluster client.

Production deployments need appropriate authentication, TLS, timeouts and connection settings.

---

## 7.8 — Retry strategies

Imagine the application sends a command.

The node is temporarily unavailable.

Should the application retry?

Usually, it needs a controlled retry strategy.

### Basic retry strategy

```text
REQUEST
   |
   ▼
FAILURE
   |
   ▼
CHECK RETRY POLICY
   |
   ▼
WAIT
   |
   ▼
RETRY
   |
   ▼
SUCCESS OR FINAL FAILURE
```

Use exponential backoff:

```text
Attempt 1 → 100 ms
Attempt 2 → 200 ms
Attempt 3 → 400 ms
Attempt 4 → 800 ms
```

Add jitter to reduce the chance that many clients retry simultaneously.

### Dangerous retry behaviour

Imagine 10,000 clients retry every 100 milliseconds.

The cluster is already overloaded.

Those retries add even more load.

This is a retry storm.

Retry only when:

- The operation is safe to retry.
- The failure is plausibly temporary.
- The retry budget permits it.
- The deadline has not expired.

---

## 7.9 — Idempotent client operations

An operation is idempotent when repeating it produces the same intended final effect as performing it once.

Example:

```redis
SET profile:name Aman
```

Repeated execution leaves the same value.

But:

```redis
INCR account:balance
```

Repeated execution changes the value each time.

If the first request succeeded but the response was lost, blindly retrying `INCR` may apply the operation twice.

This is why retry safety matters.

We will explore idempotency in Topic 06.

---

## 7.10 — Cluster operations lab

1. Create a six-node cluster.
2. Inspect slot ownership.
3. Add a new primary.
4. Assign slots.
5. Generate a workload.
6. Measure slot distribution.
7. Migrate selected slots.
8. Observe ASK redirects.
9. Observe MOVED redirects after ownership changes.
10. Verify application routing.
11. Remove an empty node.
12. Document the topology before and after.

### Topic 05 completion checklist

- [ ] Understand resharding.
- [ ] Understand slot migration.
- [ ] Add a cluster node.
- [ ] Understand importing and migrating states.
- [ ] Migrate slots.
- [ ] Remove a node safely.
- [ ] Use cluster-aware client.
- [ ] Handle MOVED and ASK.
- [ ] Implement bounded retries.
- [ ] Test topology refresh.

---

# 🔐 08. TOPIC 06 — DISTRIBUTED LOCKS, COORDINATION & IDEMPOTENCY

Now we enter one of the most interesting distributed-systems concepts.

Imagine two users trying to reserve the last seat in a college event.

Only one seat is available.

Both users send requests simultaneously.

```text
USER A ─────┐
            |
            ▼
       LAST SEAT
            ▲
            |
USER B ─────┘
```

If both requests succeed, what happens?

Two people get one seat.

This is a race condition.

---

## 8.1 — What is a race condition?

A race condition occurs when the outcome depends on the timing or interleaving of concurrent operations.

Example:

```text
Current inventory = 1

Request A reads inventory = 1
Request B reads inventory = 1

Request A reserves item
Request B reserves item
```

Both may believe an item is available.

This is dangerous.

---

## 8.2 — What is a distributed lock?

A distributed lock is a coordination mechanism used by multiple processes or machines to control access to a shared resource.

Imagine one bathroom key in a hostel.

Only one student can hold the key at a time.

The key represents ownership.

```text
             SHARED RESOURCE
                    |
                    ▼
              LOCK SERVICE
                    |
          ┌─────────┴─────────┐
          |                   |
          ▼                   ▼
       CLIENT A            CLIENT B
          |                   |
          ▼                   ▼
       LOCKED              WAITING
```

Redis can be used to implement certain distributed locking patterns.

But distributed locks require careful design.

---

## 8.3 — Basic Redis lock

Redis supports atomic key creation with `SET` options.

Example:

```redis
SET lock:booking token-123 NX PX 10000
```

Explanation:

| Component | Meaning |
|---|---|
| `SET` | Store value |
| `lock:booking` | Lock key |
| `token-123` | Unique ownership token |
| `NX` | Set only if key does not exist |
| `PX 10000` | Expire after 10,000 milliseconds |

If the command succeeds, the client has acquired the lock according to this basic pattern.

If the key already exists, acquisition fails.

---

## 8.4 — Why use a unique token?

Imagine:

Client A acquires a lock.

Its lock expires.

Client B acquires a new lock.

Client A wakes up and tries to release the lock.

If Client A blindly deletes the key, it may delete Client B's lock.

That is a serious bug.

Use a unique token to identify ownership.

```text
CLIENT A → token-A
CLIENT B → token-B
```

A client must only release the lock if the stored token matches its own token.

---

## 8.5 — Safe lock release

Do not use this unsafe sequence:

```text
GET lock
COMPARE TOKEN
DEL lock
```

Another client could change the lock between comparison and deletion.

Use an atomic Lua script.

Example:

```lua
if redis.call("GET", KEYS[1]) == ARGV[1] then
    return redis.call("DEL", KEYS[1])
else
    return 0
end
```

This performs the comparison and deletion atomically within Redis command execution.

### Python example

```python
import secrets
import redis


client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)


release_script = client.register_script("""
if redis.call("GET", KEYS[1]) == ARGV[1] then
    return redis.call("DEL", KEYS[1])
else
    return 0
end
""")


def acquire_lock(name, ttl_ms=10000):

    token = secrets.token_hex(16)

    acquired = client.set(
        name,
        token,
        nx=True,
        px=ttl_ms,
    )

    if acquired:
        return token

    return None


def release_lock(name, token):

    return release_script(
        keys=[name],
        args=[token],
    )
```

This demonstrates ownership-checked release.

It is not a complete solution for every distributed locking problem.

---

## 8.6 — What is a lock lease?

A lease is a time-limited grant of ownership.

Redis lock keys often use expiration to prevent a lock from remaining forever after a client crashes.

Example:

```text
Lock acquired at 10:00:00
TTL = 10 seconds

Expected expiry:
10:00:10
```

But there is a problem.

What if the client pauses for 20 seconds?

The lock expires.

Another client acquires it.

The first client resumes and continues working.

Now both clients may believe they have authority.

This is why lock expiration alone does not solve every distributed coordination problem.

---

## 8.7 — What are fencing tokens?

Fencing tokens help prevent stale lock holders from performing operations after losing ownership.

Imagine each lock acquisition receives a monotonically increasing token.

```text
Client A receives token 41
Client B receives token 42
```

A downstream resource remembers the highest token it has accepted.

If Client A later tries an operation with token 41 after token 42 has been accepted, the downstream system rejects the stale request.

### Important

A fencing token must be enforced by the protected resource.

Simply generating an increasing Redis number does not automatically protect an external database or storage system.

A robust fencing design also needs a trustworthy token-generation and failure model.

---

## 8.8 — Redlock foundations

Redis documentation describes the Redlock algorithm for distributed lock acquisition across multiple independent Redis masters.

Its purpose is to improve locking behaviour under certain failure assumptions.

Study:

- Multiple independent Redis masters.
- Lock acquisition.
- Majority success.
- Time validity.
- Lock release.
- Clock and network assumptions.
- Failure scenarios.

### Critical engineering discussion

Distributed locking is a subtle subject.

Redlock has been debated in the distributed-systems community, especially around timing assumptions, process pauses, clock behaviour and stale lock holders.

Do not use it as a universal replacement for a consensus-backed coordination system.

For correctness-critical resource protection, consider whether the protected resource itself must enforce ownership or fencing.

---

## 8.9 — What is idempotency?

Imagine you click a payment button.

The request reaches the server.

The server processes the payment.

But the response gets lost.

You click again.

Will you be charged twice?

That is the problem idempotency addresses.

An idempotent request produces one intended effect even if the same logical request is delivered more than once.

### Idempotency key

Example:

```text
payment:request:order-101
```

The application generates a unique idempotency identifier.

```text
CLIENT
  |
  ▼
IDEMPOTENCY KEY
  |
  ▼
CHECK PREVIOUS RESULT
  |
  ├──── Exists → Return previous result
  |
  └──── Missing → Process request
```

### Example architecture

```text
              PAYMENT REQUEST
                     |
                     ▼
              IDEMPOTENCY KEY
                     |
                     ▼
              CHECK REDIS
                     |
             ┌───────┴───────┐
             |               |
             ▼               ▼
          EXISTS           MISSING
             |               |
             ▼               ▼
        RETURN RESULT    PROCESS PAYMENT
                             |
                             ▼
                        STORE RESULT
                             |
                             ▼
                         RESPOND
```

### Important

A Redis idempotency key alone cannot guarantee exactly-once execution across an external payment provider, database and Redis.

A production design must coordinate durable state transitions and external side effects.

---

## 8.10 — Atomic inventory reservation

Let's build a basic inventory operation.

Requirements:

- Inventory must never become negative.
- Multiple requests may arrive simultaneously.
- The decrement and availability check must be atomic.

Use Lua:

```lua
local stock = tonumber(
    redis.call("GET", KEYS[1]) or "0"
)

local requested = tonumber(ARGV[1])

if requested <= 0 then
    return redis.error_reply("Invalid quantity")
end

if stock < requested then
    return 0
end

redis.call(
    "DECRBY",
    KEYS[1],
    requested
)

return 1
```

Python:

```python
import redis


client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)


reserve_script = client.register_script("""
local stock = tonumber(
    redis.call("GET", KEYS[1]) or "0"
)

local requested = tonumber(ARGV[1])

if requested <= 0 then
    return redis.error_reply("Invalid quantity")
end

if stock < requested then
    return 0
end

redis.call("DECRBY", KEYS[1], requested)

return 1
""")


def reserve_inventory(key, quantity):

    return reserve_script(
        keys=[key],
        args=[quantity],
    )
```

Test:

```redis
SET inventory:101 5
```

Run concurrent reservations.

Verify that stock never becomes negative.

### Topic 06 completion checklist

- [ ] Understand race conditions.
- [ ] Understand distributed locks.
- [ ] Acquire a lock with NX and expiry.
- [ ] Understand unique ownership tokens.
- [ ] Implement safe release.
- [ ] Understand leases.
- [ ] Understand fencing tokens.
- [ ] Understand Redlock trade-offs.
- [ ] Understand idempotency.
- [ ] Implement atomic inventory reservation.
- [ ] Test concurrent operations.

---

# 📬 09. TOPIC 07 — REDIS PUB/SUB, STREAMS & DISTRIBUTED MESSAGING

Imagine your college announces:

> Tomorrow is a holiday!

The administration sends one announcement.

Many students receive it.

This resembles publish-subscribe messaging.

Redis provides Pub/Sub.

But for more durable message processing, Redis Streams are useful.

---

## 9.1 — What is messaging?

Messaging allows different components of an application to communicate by sending information.

Example:

```text
ORDER SERVICE
     |
     ▼
 MESSAGE
     |
     ▼
NOTIFICATION SERVICE
```

The order service does not need to directly perform every notification operation.

It can publish an event.

Another service processes it.

---

## 9.2 — Redis Pub/Sub

Pub/Sub means:

- Publisher sends a message.
- Subscriber listens to a channel.
- Redis delivers the message to active subscribers.

```text
           PUBLISHER
               |
               ▼
          REDIS CHANNEL
               |
        ┌──────┼──────┐
        |      |      |
        ▼      ▼      ▼
      USER A USER B USER C
```

### Example

Subscribe:

```redis
SUBSCRIBE notifications
```

Publish:

```redis
PUBLISH notifications "College event tomorrow"
```

Active subscribers receive the message.

---

## 9.3 — Pub/Sub limitations

Traditional Redis Pub/Sub is not a durable message queue.

If a subscriber is disconnected when a message is published, it generally does not receive that missed message later.

There is no persistent message history in ordinary Pub/Sub.

### Use cases

- Live notifications.
- Temporary broadcasts.
- Presence updates.
- Non-critical real-time events.

### Avoid relying on Pub/Sub alone for

- Durable financial workflows.
- Jobs that must survive consumer disconnection.
- Auditable event history.
- Guaranteed processing.

---

## 9.4 — What are Redis Streams?

Redis Streams provide an append-only log-like data structure.

Imagine a diary.

Every new event becomes another entry.

```text
STREAM
  |
  ├── Event 1
  ├── Event 2
  ├── Event 3
  ├── Event 4
  └── Event 5
```

Redis Streams support:

- Message IDs.
- Appending entries.
- Reading entries.
- Consumer groups.
- Pending entries.
- Acknowledgements.
- Message recovery.

---

## 9.5 — Create a stream

Example:

```redis
XADD orders * order_id 101 status created
```

Redis generates an entry ID.

Another example:

```redis
XADD orders * order_id 102 status paid
```

Read entries:

```redis
XRANGE orders - +
```

Read new entries:

```redis
XREAD COUNT 10 STREAMS orders 0
```

This uses an initial stream position.

For new entries after the current point, consumers often use the special `$` position initially, or track their own last-seen ID.

---

## 9.6 — What is a consumer group?

Imagine a teacher gives 100 assignments to a team of five students.

Instead of every student doing all 100 assignments, work is shared.

A consumer group allows multiple consumers to process entries from a stream as a group.

```text
                REDIS STREAM
                      |
                      ▼
               CONSUMER GROUP
                      |
          ┌───────────┼───────────┐
          |           |           |
          ▼           ▼           ▼
      CONSUMER A  CONSUMER B  CONSUMER C
```

Messages delivered to consumers are tracked by the group.

---

## 9.7 — Create consumer group

Example:

```redis
XGROUP CREATE orders order-workers 0 MKSTREAM
```

This creates a consumer group called `order-workers`.

Read messages:

```redis
XREADGROUP GROUP order-workers worker-1 COUNT 10 STREAMS orders >
```

The `>` ID requests entries that have not yet been delivered to another consumer in that group.

---

## 9.8 — What is acknowledgement?

Imagine a worker receives an assignment.

After completing it, the worker tells the teacher:

"Task completed."

Redis Streams uses acknowledgements.

Command:

```redis
XACK orders order-workers 1710000000000-0
```

The ID must be replaced with an actual stream entry ID.

Acknowledgement removes the entry from the consumer group's pending-entry tracking.

It does not necessarily delete the stream entry itself.

---

## 9.9 — What are pending entries?

Suppose:

1. Consumer A receives a message.
2. Consumer A crashes.
3. Consumer A never acknowledges it.

The message may remain pending.

Redis tracks this state.

Inspect:

```redis
XPENDING orders order-workers
```

Pending entries help identify work that was delivered but not acknowledged.

---

## 9.10 — Recover abandoned messages

Redis Streams provides commands such as:

```redis
XCLAIM
```

and:

```redis
XAUTOCLAIM
```

These allow eligible pending entries to be claimed by another consumer according to the specified ownership and idle-time rules.

Example:

```redis
XAUTOCLAIM orders order-workers worker-2 60000 0-0 COUNT 10
```

This is an illustrative recovery command.

The actual response includes a cursor and claimed entries.

Your worker must process the returned entries and acknowledge successful work.

---

## 9.11 — Message delivery semantics

Important concepts:

### At-most-once

A message is delivered zero or one time.

A failure can cause loss.

### At-least-once

A message may be delivered more than once.

The consumer must handle duplicates.

### Exactly-once effect

The system ensures one intended business effect despite retries and duplicate delivery.

This usually requires idempotent processing and coordination with durable business state.

Do not assume Redis Streams automatically guarantees exactly-once business processing.

### Practical design

```text
MESSAGE RECEIVED
       |
       ▼
CHECK IDEMPOTENCY
       |
       ├──── Already processed
       |           |
       |           ▼
       |        ACKNOWLEDGE
       |
       ▼
PROCESS BUSINESS ACTION
       |
       ▼
SAVE RESULT
       |
       ▼
ACKNOWLEDGE MESSAGE
```

---

## 9.12 — Pub/Sub vs Streams

| Feature | Pub/Sub | Streams |
|---|---|---|
| Messaging model | Broadcast | Persistent log-like entries |
| Message history | No durable history | Yes, while retained |
| Consumer groups | No | Yes |
| Pending tracking | No | Yes |
| Acknowledgement | No | Yes |
| Offline consumer recovery | Not built in | Supported through stream/group mechanisms |
| Common use | Live broadcasts | Workflows and event processing |

---

## 9.13 — Build an order processing worker

Architecture:

```text
              ORDER API
                  |
                  ▼
            REDIS STREAM
                  |
                  ▼
            ORDER GROUP
                  |
          ┌───────┴───────┐
          |               |
          ▼               ▼
       WORKER A        WORKER B
          |               |
          ▼               ▼
       PROCESS         PROCESS
          |               |
          └───────┬───────┘
                  |
                  ▼
             ACK MESSAGE
```

Requirements:

- Create stream.
- Create group.
- Read entries.
- Process events.
- Handle failures.
- Acknowledge completed messages.
- Inspect pending entries.
- Recover abandoned entries.
- Handle duplicates.
- Record processing results.

### Topic 07 completion checklist

- [ ] Understand messaging.
- [ ] Understand Pub/Sub.
- [ ] Publish messages.
- [ ] Subscribe to channels.
- [ ] Understand Pub/Sub limitations.
- [ ] Understand Streams.
- [ ] Create streams.
- [ ] Create consumer groups.
- [ ] Read group messages.
- [ ] Acknowledge messages.
- [ ] Inspect pending entries.
- [ ] Recover abandoned messages.
- [ ] Implement idempotent consumers.

---

# 🚨 10. TOPIC 08 — FAILURE DETECTION, RESILIENCE & DISTRIBUTED RELIABILITY

Welcome to the topic that separates a simple demo from production engineering.

In a distributed system, failures are normal possibilities.

You must design for them.

---

## 10.1 — What can fail?

Imagine a system with:

```text
Application
    |
    ▼
Load Balancer
    |
    ▼
Redis Cluster
    |
    ▼
Network
```

Every component can experience problems.

Examples:

- Application process crash.
- Redis node crash.
- Network partition.
- DNS failure.
- Connection timeout.
- Disk failure.
- Replica lag.
- Sentinel failure.
- Cluster failover.
- Client connection exhaustion.
- Incorrect configuration.

A reliable system expects failures and handles them deliberately.

---

## 10.2 — Failure vs fault

A fault is a condition that can cause a system to behave incorrectly.

A failure is when the system does not deliver the expected service.

Example:

A network cable is damaged.

That is a fault.

The application cannot reach Redis.

That is a failure from the application's perspective.

---

## 10.3 — Failure detection is imperfect

Imagine you call your friend.

They do not answer.

Are they:

- Busy?
- Offline?
- In an area without signal?
- Their phone battery dead?
- Ignoring you? 😂

You cannot immediately know.

Distributed systems face the same problem.

A node not responding does not prove it has crashed.

It may simply be unreachable.

Therefore, failure detectors work with timeouts, suspicion and coordination.

---

## 10.4 — What is a timeout?

A timeout limits how long a request waits.

Example:

```python
import redis


client = redis.Redis(
    host="localhost",
    port=6379,
    socket_connect_timeout=1,
    socket_timeout=2,
)
```

This configures connection and socket timeouts in redis-py.

Timeouts protect applications from waiting indefinitely.

But a timeout does not prove that a command was not executed.

The server may have processed the command while the response was lost.

This is especially important for retries.

---

## 10.5 — What is a circuit breaker?

Imagine an elevator.

If it repeatedly malfunctions, the system temporarily stops accepting new rides until it is safe again.

A circuit breaker is a resilience pattern that temporarily stops requests to an unhealthy dependency.

Typical states:

```text
              CLOSED
                 |
          Failures increase
                 |
                 ▼
               OPEN
                 |
           Wait interval
                 |
                 ▼
             HALF-OPEN
                 |
        ┌────────┴────────┐
        |                 |
        ▼                 ▼
      SUCCESS           FAILURE
        |                 |
        ▼                 ▼
      CLOSED             OPEN
```

### CLOSED

Requests are allowed.

### OPEN

Requests are rejected or diverted immediately.

### HALF-OPEN

A limited number of test requests are allowed.

This pattern can protect application resources during Redis outages.

---

## 10.6 — Retry with exponential backoff

Bad retry:

```python
while True:
    try:
        operation()
        break
    except Exception:
        continue
```

Why is this dangerous?

It can produce an infinite retry loop.

Better:

```python
import random
import time


def retry_operation(
    operation,
    max_attempts=5,
    base_delay=0.1,
    max_delay=2.0,
):

    for attempt in range(max_attempts):

        try:
            return operation()

        except Exception:

            if attempt == max_attempts - 1:
                raise

            delay = min(
                base_delay * (2 ** attempt),
                max_delay,
            )

            delay += random.uniform(0, 0.1)

            time.sleep(delay)
```

This demonstrates bounded retries and jitter.

A production implementation should catch only expected transient exceptions, apply a total deadline and ensure the operation is safe to retry.

---

## 10.7 — What is graceful degradation?

Imagine your college application has:

- Login.
- Profile.
- Notifications.
- Leaderboard.
- Analytics.

Redis becomes unavailable.

Should the entire application stop?

Not necessarily.

Graceful degradation means reducing functionality while keeping critical functionality available where possible.

Example:

| Feature | Possible behaviour |
|---|---|
| Login | Use an appropriate authentication fallback |
| Profile | Read from primary database |
| Notifications | Queue or delay delivery |
| Leaderboard | Temporarily unavailable |
| Analytics | Use cached or delayed results |

The correct fallback depends on security and business requirements.

Do not silently bypass critical security checks just to keep a feature working.

---

## 10.8 — Fail-open vs fail-closed

Consider rate limiting.

Redis becomes unavailable.

What should happen?

### Fail-open

Allow the request when the limiter is unavailable.

Advantage:

- Higher availability.

Risk:

- Rate limiting protection is temporarily lost.

### Fail-closed

Reject the request when the limiter is unavailable.

Advantage:

- Preserves strict enforcement.

Risk:

- Legitimate users may be blocked.

### Comparison

| Strategy | Behaviour | Main trade-off |
|---|---|---|
| Fail-open | Allow request | Availability over strict enforcement |
| Fail-closed | Reject request | Enforcement over availability |

Choose based on the operation.

A non-critical analytics limiter and a security-sensitive authentication control may need different policies.

---

## 10.9 — What is split brain?

Imagine two people both believe they are the team leader.

Both start issuing instructions.

The team receives conflicting decisions.

That resembles split brain.

In a distributed system, two nodes or partitions may temporarily believe they are authoritative.

This can cause:

- Conflicting writes.
- Divergent state.
- Incorrect ownership assumptions.
- Duplicate processing.

Sentinel and Redis Cluster include mechanisms to manage primary ownership and failover, but distributed applications must still account for failure windows and consistency limitations.

---

## 10.10 — Failure injection testing

Do not wait for production failures to discover how your system behaves.

Simulate them in a test environment.

Experiments:

1. Stop a Redis primary.
2. Disconnect a replica.
3. Stop one Sentinel.
4. Introduce network latency.
5. Interrupt network connectivity.
6. Restart a cluster node.
7. Trigger failover.
8. Exhaust client connections.
9. Simulate slow consumers.
10. Fill a test instance to its memory limit.
11. Make a backup unavailable.
12. Simulate an application timeout.

For each experiment, record:

```text
FAILURE:
EXPECTED BEHAVIOUR:
OBSERVED BEHAVIOUR:
RECOVERY TIME:
DATA LOSS:
ERROR RATE:
APPLICATION IMPACT:
ROOT CAUSE:
REMEDIATION:
```

---

## 10.11 — What is chaos engineering?

Chaos engineering is the controlled introduction of failures to understand system behaviour and improve resilience.

It is not randomly destroying production servers. 😂

It requires:

- Defined hypotheses.
- Controlled experiments.
- Safety boundaries.
- Monitoring.
- Rollback procedures.
- Documented results.

### Example hypothesis

"If one Redis replica becomes unavailable, the primary should continue serving writes and the application should remain operational."

Test this in an isolated environment.

Measure:

- Request success rate.
- Latency.
- Replication status.
- Recovery time.

### Topic 08 completion checklist

- [ ] Understand faults and failures.
- [ ] Understand failure detection.
- [ ] Configure timeouts.
- [ ] Understand circuit breakers.
- [ ] Implement bounded retries.
- [ ] Understand retry storms.
- [ ] Understand graceful degradation.
- [ ] Compare fail-open and fail-closed.
- [ ] Understand split brain.
- [ ] Perform failure injection.
- [ ] Document recovery behaviour.

---

# 🏭 11. TOPIC 09 — PRODUCTION DEPLOYMENT, MONITORING & DISTRIBUTED ARCHITECTURE

Now we connect all previous topics into real deployment engineering.

---

## 11.1 — Development vs production topology

Development:

```text
LAPTOP
  |
  ▼
REDIS
```

Production:

```text
                  APPLICATIONS
                       |
                       ▼
                REDIS CLIENT LAYER
                       |
              ┌────────┴────────┐
              |                 |
              ▼                 ▼
         REDIS CLUSTER      SENTINEL SETUP
              |                 |
              ▼                 ▼
          SHARD NODES       PRIMARY/REPLICAS
              |                 |
              ▼                 ▼
          MONITORING         MONITORING
```

Do not deploy both Sentinel and Cluster automatically.

They serve different Redis deployment models.

A production architecture should select the appropriate topology.

---

## 11.2 — Deployment planning

Before deployment, define:

### Capacity

- Dataset size.
- Expected growth.
- Memory headroom.
- Network throughput.
- CPU capacity.
- Replica capacity.

### Availability

- Number of nodes.
- Failure domains.
- Replication strategy.
- Failover requirements.
- Recovery objectives.

### Security

- Authentication.
- ACLs.
- TLS.
- Network isolation.
- Secret management.
- Administrative access.

### Operations

- Monitoring.
- Backups.
- Restore drills.
- Alerts.
- Runbooks.
- Upgrade procedures.

---

## 11.3 — Failure domains

A failure domain is a group of resources that may fail together because they share a common dependency.

Example:

Three Redis nodes on one physical machine are not truly independent against host failure.

```text
                ONE MACHINE
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
        NODE A     NODE B     NODE C
```

If the host fails, all three nodes may fail together.

Better architecture distributes nodes across independent hosts and, where appropriate, availability zones.

```text
        ZONE A       ZONE B       ZONE C
          |            |            |
          ▼            ▼            ▼
        NODE A       NODE B       NODE C
```

Actual topology should follow the infrastructure provider's failure-domain model.

---

## 11.4 — Monitoring distributed Redis

Monitor each node and the overall topology.

### Node metrics

- CPU.
- Memory.
- RSS.
- Connected clients.
- Commands processed.
- Network throughput.
- Persistence state.
- Replication role.
- Replication lag.
- Error counts.

### Sentinel metrics

- Sentinel availability.
- Monitored primary status.
- Replica count.
- SDOWN/ODOWN events.
- Failover events.
- Failover duration.

### Cluster metrics

- Cluster state.
- Slot coverage.
- Node availability.
- Primary-replica relationships.
- Slot migration.
- Failover events.
- Redirection errors.

### Application metrics

- Request success rate.
- Redis connection errors.
- Redis latency.
- Retry count.
- Circuit breaker state.
- Message backlog.
- Consumer processing latency.

---

## 11.5 — Health checks

A health check should answer a specific operational question.

Examples:

### Process health

Is the Redis process running?

### Connectivity health

Can the application connect?

### Role health

Is the node currently a primary or replica?

### Replication health

Is the replica connected and progressing?

### Cluster health

Does the cluster report a healthy state?

### Application health

Can the application perform the operations it needs?

One `PING` is not enough to prove that the entire distributed architecture is healthy.

---

## 11.6 — Alerting strategy

Create alerts for:

| Alert | Possible meaning |
|---|---|
| Primary unavailable | Potential failover |
| Replica disconnected | Redundancy reduced |
| High replication lag | Replica may be stale |
| Cluster state unhealthy | Some slots may be unavailable |
| High memory usage | Capacity pressure |
| High latency | Performance degradation |
| Excessive retries | Dependency instability |
| Consumer pending entries growing | Worker processing problem |
| Repeated failovers | Topology instability |
| Backup failure | Recovery risk |

Avoid alerting on every tiny metric fluctuation.

Use thresholds, duration windows and severity levels.

---

## 11.7 — Security in distributed Redis

A distributed Redis deployment increases the number of network communication paths.

Secure:

- Client-to-Redis communication.
- Primary-to-replica communication.
- Sentinel-to-Redis communication.
- Cluster-node communication.
- Administrative access.

Use:

- ACL users.
- Strong credentials.
- TLS where appropriate.
- Firewall restrictions.
- Private networks.
- Secure secret storage.
- Least-privilege permissions.

Never publish internal Redis credentials in GitHub repositories.

---

## 11.8 — Upgrade planning

Distributed Redis upgrades need careful coordination.

Study:

- Version compatibility.
- Replica upgrade sequencing.
- Cluster node upgrade procedures.
- Client compatibility.
- Persistence compatibility.
- Rollback planning.
- Maintenance windows.
- Post-upgrade verification.

Never assume that a successful binary upgrade means the entire cluster is healthy.

---

## 11.9 — Operational runbooks

A runbook is a documented procedure for handling a known operational situation.

Example:

### Runbook: Redis replica unavailable

```text
1. Confirm replica connectivity.
2. Inspect primary replication status.
3. Check network connectivity.
4. Check replica process health.
5. Inspect server logs.
6. Identify the cause.
7. Restore the replica.
8. Verify replication progress.
9. Confirm redundancy is restored.
10. Document the incident.
```

### Runbook: Redis primary failover

```text
1. Confirm the primary is unavailable.
2. Inspect Sentinel or Cluster state.
3. Identify the current primary.
4. Confirm application connectivity.
5. Inspect replication state.
6. Verify critical application operations.
7. Monitor error rates.
8. Investigate data-loss exposure.
9. Document recovery.
```

### Topic 09 completion checklist

- [ ] Design deployment topology.
- [ ] Understand failure domains.
- [ ] Plan node capacity.
- [ ] Configure monitoring.
- [ ] Design alerts.
- [ ] Implement health checks.
- [ ] Secure inter-node communication.
- [ ] Understand upgrade planning.
- [ ] Write operational runbooks.
- [ ] Perform deployment verification.

---

# 🏗️ 12. COMPLETE ENGINEERING PROJECTS

Now comes the implementation phase.

We are not building eight toy examples.

We are building tools that demonstrate distributed Redis engineering.

## PROJECT 01 — REDIS REPLICATION MONITOR

### Objective

Build a tool that monitors primary-replica replication.

### Features

- Detect Redis node role.
- Discover replica information.
- Collect replication offsets.
- Track replica connectivity.
- Detect disconnected replicas.
- Record replication status.
- Export JSON reports.
- Maintain historical metrics.

### Example output

```text
=====================================
       REDIS REPLICATION MONITOR
=====================================

Primary:
127.0.0.1:6379

Replica Count:
2

Replica A:
Status: Connected

Replica B:
Status: Connected

Replication:
Healthy

=====================================
```

Values are illustrative.

### Advanced extensions

- Replication lag estimation.
- Alerts.
- Multiple deployment support.
- Historical reports.

---

## PROJECT 02 — SENTINEL TOPOLOGY MANAGER

### Objective

Build a Sentinel inspection and management utility.

### Features

- Discover Sentinel instances.
- Inspect monitored primaries.
- Inspect replicas.
- Inspect Sentinel peers.
- Detect SDOWN.
- Detect ODOWN.
- Track failover events.
- Discover current primary.
- Generate topology reports.

### Architecture

```text
          SENTINEL INSTANCES
                   |
                   ▼
           DISCOVERY ENGINE
                   |
                   ▼
            STATUS COLLECTOR
                   |
                   ▼
           FAILOVER ANALYSER
                   |
                   ▼
              REPORT ENGINE
```

### Advanced extensions

- Failover history.
- Health dashboard.
- Alert integration.
- Automated test orchestration.

---

## PROJECT 03 — REDIS CLUSTER TOPOLOGY EXPLORER

### Objective

Build a tool that visualises Redis Cluster topology.

### Features

- Discover cluster nodes.
- Display primaries.
- Display replicas.
- Display slot ranges.
- Inspect cluster state.
- Detect unavailable nodes.
- Calculate slot distribution.
- Export topology data.

### Example

```text
             REDIS CLUSTER

          ┌──────────────┐
          │   PRIMARY A  │
          │ Slots: 0-5000│
          └──────┬───────┘
                 |
              REPLICA A

          ┌──────────────┐
          │   PRIMARY B  │
          │ Slots:       │
          │ 5001-11000   │
          └──────┬───────┘
                 |
              REPLICA B

          ┌──────────────┐
          │   PRIMARY C  │
          │ Slots:       │
          │ 11001-16383  │
          └──────┬───────┘
                 |
              REPLICA C
```

Ranges are illustrative.

### Advanced extensions

- Interactive topology.
- Slot migration tracking.
- Node failure alerts.
- Historical topology comparison.

---

## PROJECT 04 — DISTRIBUTED LOCK MANAGER

### Objective

Build a reusable distributed lock library.

### Features

- Unique ownership token.
- Lock acquisition.
- Expiration.
- Safe release.
- Lock timeout.
- Retry with backoff.
- Ownership verification.
- Concurrency testing.
- Lock event logging.

### Advanced extensions

- Lease renewal.
- Fencing token integration.
- Failure injection.
- Multi-node lock experiments.

Clearly document the assumptions and limitations of the locking model.

---

## PROJECT 05 — REDIS STREAM PROCESSING ENGINE

### Objective

Build a distributed event-processing system.

### Features

- Stream creation.
- Consumer groups.
- Multiple workers.
- Message acknowledgement.
- Pending-entry inspection.
- Abandoned message recovery.
- Idempotent processing.
- Retry handling.
- Dead-letter workflow.

### Architecture

```text
             EVENT PRODUCER
                    |
                    ▼
              REDIS STREAM
                    |
                    ▼
              CONSUMER GROUP
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
        WORKER A  WORKER B  WORKER C
          |         |         |
          └─────────┼─────────┘
                    |
                    ▼
             PROCESSING STORE
```

### Advanced extensions

- Worker autoscaling.
- Processing latency dashboard.
- Failure recovery.
- Consumer group monitoring.

---

## PROJECT 06 — REDIS FAILOVER TESTING FRAMEWORK

### Objective

Create a framework for testing Sentinel and Cluster failover.

### Features

- Start test topology.
- Capture initial state.
- Trigger controlled failures.
- Monitor node status.
- Record failover events.
- Measure recovery time.
- Verify data state.
- Verify client reconnection.
- Generate test reports.

### Example report

```text
FAILOVER TEST REPORT

Topology: Sentinel

Initial Primary:
127.0.0.1:6379

Failure Injected:
Primary stopped

New Primary:
127.0.0.1:6380

Recovery Duration:
Measured value

Data Verification:
Passed / Failed

Client Reconnection:
Passed / Failed
```

---

## PROJECT 07 — DISTRIBUTED REDIS CLIENT SDK

### Objective

Build a reusable client abstraction supporting resilient Redis access.

### Features

- Sentinel-aware connection.
- Cluster-aware connection.
- Connection pooling.
- Timeout configuration.
- Bounded retry.
- Exponential backoff.
- Error classification.
- Circuit breaker.
- Health checks.
- Structured logging.

### Architecture

```text
               APPLICATION
                    |
                    ▼
            DISTRIBUTED CLIENT
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
       SENTINEL   CLUSTER   STANDALONE
       ADAPTER    ADAPTER   ADAPTER
          |         |         |
          └─────────┼─────────┘
                    |
                    ▼
               CONNECTION
```

### Important

Do not hide topology-specific behaviour behind a misleading universal abstraction.

The SDK should clearly expose differences between standalone, Sentinel and Cluster deployments.

---

## PROJECT 08 — DISTRIBUTED CAMPUSFLOW PLATFORM

### Objective

Build a production-oriented distributed Redis application.

This is the final capstone.

### Application features

- Student authentication.
- Session management.
- Course management.
- Notifications.
- Event processing.
- Leaderboards.
- Rate limiting.
- Inventory reservation.
- Background jobs.
- Distributed coordination.
- Failure-aware service architecture.

### Architecture

```text
                    USERS
                      |
                      ▼
                FRONTEND APP
                      |
                      ▼
                BACKEND API
                      |
        ┌─────────────┼─────────────┐
        |             |             |
        ▼             ▼             ▼
    AUTH SERVICE  COURSE SERVICE  ORDER SERVICE
        |             |             |
        └─────────────┼─────────────┘
                      |
                      ▼
              REDIS DISTRIBUTED LAYER
                      |
        ┌─────────────┼─────────────┐
        |             |             |
        ▼             ▼             ▼
    CACHE/SESSION   STREAMS     COORDINATION
        |             |             |
        ▼             ▼             ▼
    REDIS TOPOLOGY + MONITORING
                      |
                      ▼
              FAILURE RECOVERY
```

### Acceptance criteria

- Application uses an appropriate Redis topology.
- Primary/replica behaviour is verified.
- Sentinel failover or Cluster failover is tested.
- Cluster routing works where Cluster is used.
- Stream consumers recover pending messages.
- Lock ownership is verified.
- Idempotency prevents duplicate business effects.
- Application handles temporary Redis outages.
- Monitoring and logs are available.
- Failure tests are documented.

---

# 🧪 13. MANDATORY PRACTICAL LABS

These labs must be executed in an isolated test environment.

| Lab | Experiment | Learning |
|---|---|---|
| LAB-01 | Create primary-replica setup | Replication |
| LAB-02 | Inspect replication offsets | Replication progress |
| LAB-03 | Disconnect a replica | Failure recovery |
| LAB-04 | Observe replication lag | Consistency |
| LAB-05 | Test WAIT | Replica acknowledgement |
| LAB-06 | Deploy three Sentinels | High availability |
| LAB-07 | Trigger controlled primary failure | Failover |
| LAB-08 | Observe SDOWN and ODOWN | Failure detection |
| LAB-09 | Test client rediscovery | Application resilience |
| LAB-10 | Create Redis Cluster | Distributed topology |
| LAB-11 | Inspect hash slots | Sharding |
| LAB-12 | Test hash tags | Key locality |
| LAB-13 | Observe MOVED redirects | Client routing |
| LAB-14 | Observe ASK redirects | Slot migration |
| LAB-15 | Reshard cluster | Capacity management |
| LAB-16 | Implement distributed lock | Coordination |
| LAB-17 | Test concurrent inventory reservations | Atomicity |
| LAB-18 | Build Streams consumer group | Messaging |
| LAB-19 | Recover pending messages | Reliability |
| LAB-20 | Simulate network and node failures | Failure engineering |

For every lab, record:

- Objective.
- Architecture.
- Environment.
- Commands.
- Expected result.
- Actual result.
- Logs.
- Metrics.
- Failure behaviour.
- Engineering conclusion.

---

# 🧠 14. INDUSTRY SCENARIOS & ENGINEERING DECISIONS

Let's apply the knowledge to real engineering problems.

## Scenario 01 — Primary Redis server crashes

### Situation

Application requests suddenly fail.

### Investigation

- Is the primary process running?
- Are replicas reachable?
- Is Sentinel deployed?
- Has a failover started?
- Is a new primary available?
- Are clients discovering the new primary?

### Response

1. Inspect topology.
2. Identify the current primary.
3. Verify replication.
4. Verify client reconnection.
5. Check error rates.
6. Check data-loss exposure.
7. Document the incident.

---

## Scenario 02 — Replica has stale data

### Situation

Primary says:

```text
balance = 900
```

Replica says:

```text
balance = 1000
```

### Possible reason

Replication has not caught up.

### Investigation

- Replication offsets.
- Replica connectivity.
- Network delay.
- Primary write load.
- Replica processing capacity.

### Engineering decision

Route freshness-sensitive reads to the appropriate authoritative node.

Do not assume a replica read is always current.

---

## Scenario 03 — Redis Cluster reports CROSSSLOT

### Situation

Application executes a multi-key command.

Redis returns a cross-slot error.

### Cause

The keys belong to different hash slots.

### Solution

Use suitable hash tags when the keys must participate in the same multi-key operation.

Example:

```redis
MSET {order:101}:status paid {order:101}:amount 500
```

Ensure that the grouping design does not create a hotspot.

---

## Scenario 04 — Cluster has uneven traffic

### Situation

Node A receives most of the requests.

Other nodes are relatively idle.

### Possible causes

- Hot keys.
- Hot slots.
- Uneven data distribution.
- Poor hash-tag design.
- Workload skew.

### Investigation

Measure:

- Commands per node.
- CPU per node.
- Memory per node.
- Key distribution.
- Slot distribution.
- Per-key request concentration.

### Important

Moving slots may not solve a single hot-key problem.

One hot key belongs to one slot.

A separate application-level strategy may be needed.

---

## Scenario 05 — Two workers process the same message

### Situation

A worker crashes after performing an operation but before acknowledging the message.

Another worker receives the pending message.

### Risk

The operation may be performed twice.

### Solution

Use:

- Idempotency keys.
- Durable processing records.
- Safe acknowledgement ordering.
- Duplicate detection.
- Recovery procedures.

---

## Scenario 06 — Distributed lock expires during processing

### Situation

Client A acquires a lock.

It pauses.

The lock expires.

Client B acquires the lock.

Client A resumes.

### Risk

Both clients may act on the protected resource.

### Solution

Evaluate:

- Lease validity.
- Ownership verification.
- Fencing tokens.
- Downstream enforcement.
- Whether a stronger coordination mechanism is required.

---

## Scenario 07 — Sentinel repeatedly triggers failover

### Situation

Primary nodes are repeatedly being marked unavailable.

### Possible causes

- Network instability.
- CPU saturation.
- Long pauses.
- Incorrect timeout settings.
- Infrastructure problems.

### Investigation

Inspect:

- Sentinel logs.
- Redis logs.
- Network metrics.
- CPU.
- Memory.
- Failover history.
- Node reachability.

Do not simply increase every timeout without identifying the cause.

---

## Scenario 08 — Retry storm after Redis outage

### Situation

Redis becomes temporarily unavailable.

Thousands of clients retry simultaneously.

### Result

The recovering service receives excessive connection and request load.

### Solution

- Exponential backoff.
- Jitter.
- Retry budgets.
- Circuit breaker.
- Connection pooling.
- Request deadlines.
- Controlled recovery.

---

## Scenario 09 — Redis Cluster node loses connectivity

### Situation

One primary becomes unreachable.

### Investigation

- Cluster state.
- Slot availability.
- Replica state.
- Node timeout.
- Network connectivity.
- Failover status.

### Response

Verify whether replicas are available and whether the affected slots can be served.

---

## Scenario 10 — Application requires stronger consistency

### Situation

A financial operation cannot tolerate duplicate or stale state transitions.

### Important decision

Do not assume Redis replication or distributed locking alone provides the required transaction guarantees.

Evaluate:

- Authoritative transactional datastore.
- Atomic business-state transitions.
- Idempotency.
- Durable transaction records.
- Fencing.
- Recovery after uncertain outcomes.

Use Redis where its consistency and durability properties match the requirement.

---

# 📊 15. IMPLEMENTATION REQUIREMENTS — 3,500+ LOC

This is a mandatory implementation target.

## Suggested LOC allocation

| Component | Target LOC |
|---|---:|
| Replication monitor | 400 |
| Sentinel topology manager | 450 |
| Cluster topology explorer | 500 |
| Distributed lock manager | 450 |
| Stream processing engine | 500 |
| Failover testing framework | 450 |
| Distributed client SDK | 500 |
| Integration tests and utilities | 450 |
| **Total** | **3,700+** |

### What counts as meaningful LOC?

Count:

- Actual application logic.
- Client libraries.
- Topology discovery.
- Replication monitoring.
- Failure handling.
- Distributed locking.
- Message processing.
- Recovery mechanisms.
- Integration tests.
- Concurrency tests.
- Failure injection.
- Documentation tooling where it implements useful functionality.

Do not count:

- Blank lines.
- Duplicate code.
- Generated dependencies.
- Repeated boilerplate.
- Artificial padding.
- Comments used to inflate totals.

### Verification

Use:

```bash
cloc .
```

Track separately:

```text
Application source:
Tests:
Scripts:
Infrastructure:
Documentation:
Generated files:
```

The target must be achieved through actual working implementations.

---

# 📁 16. RECOMMENDED REPOSITORY STRUCTURE

```text
redis-level-03-module-03/
│
├── README.md
│
├── docs/
│   ├── distributed-systems/
│   ├── replication/
│   ├── sentinel/
│   ├── redis-cluster/
│   ├── resharding/
│   ├── distributed-locks/
│   ├── messaging/
│   ├── reliability/
│   └── production/
│
├── projects/
│   │
│   ├── replication-monitor/
│   │
│   ├── sentinel-manager/
│   │
│   ├── cluster-explorer/
│   │
│   ├── distributed-lock-manager/
│   │
│   ├── stream-processing-engine/
│   │
│   ├── failover-testing-framework/
│   │
│   ├── distributed-client-sdk/
│   │
│   └── distributed-campusflow/
│
├── infrastructure/
│   ├── standalone/
│   ├── replication/
│   ├── sentinel/
│   ├── cluster/
│   └── failure-labs/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── replication/
│   ├── sentinel/
│   ├── cluster/
│   ├── concurrency/
│   ├── messaging/
│   └── failure/
│
├── benchmarks/
│
├── reports/
│
├── scripts/
│   ├── setup/
│   ├── topology/
│   ├── failover/
│   ├── monitoring/
│   └── cleanup/
│
└── .github/
    └── workflows/
```

---

# 🧪 17. TESTING STRATEGY

Distributed systems require more than ordinary unit testing.

## 17.1 — Unit testing

Test:

- Hash-slot calculations.
- Retry calculations.
- Backoff behaviour.
- Lock-token comparison.
- Idempotency logic.
- Message processing.
- Failure classification.
- Topology parsing.

## 17.2 — Integration testing

Test against actual Redis deployments.

Verify:

- Primary-replica replication.
- Sentinel discovery.
- Sentinel failover.
- Cluster routing.
- Hash tags.
- MOVED and ASK handling.
- Stream consumer groups.

## 17.3 — Concurrency testing

Test:

- Multiple simultaneous lock requests.
- Concurrent inventory reservations.
- Duplicate message delivery.
- Concurrent stream consumers.
- High-volume client requests.

## 17.4 — Failure testing

Simulate:

- Primary crash.
- Replica crash.
- Sentinel crash.
- Cluster node failure.
- Network partition.
- Connection timeout.
- Slow consumer.
- Duplicate request.
- Client restart.

## 17.5 — Recovery testing

Verify:

- New primary discovery.
- Client reconnection.
- Replica resynchronisation.
- Pending message recovery.
- Lock expiry.
- Application recovery.

## 17.6 — Security testing

Test:

- Authentication.
- ACL restrictions.
- TLS configuration.
- Network access restrictions.
- Secret handling.
- Unauthorised administrative operations.

## 17.7 — Performance testing

Measure:

- Requests per second.
- p50 latency.
- p95 latency.
- p99 latency.
- Failover recovery time.
- Replication lag.
- Consumer throughput.
- Retry volume.
- Node resource utilisation.

---

# 📝 18. INTERVIEW & CONCEPTUAL QUESTIONS

## Beginner

1. What is a distributed system?
2. What is horizontal scaling?
3. What is vertical scaling?
4. What is Redis replication?
5. What is a primary node?
6. What is a replica?
7. What is sharding?
8. What is Redis Sentinel?
9. What is Redis Cluster?
10. What is a hash slot?

## Intermediate

11. Explain asynchronous replication.
12. What is replication lag?
13. Explain full synchronisation.
14. Explain partial synchronisation.
15. What is replication backlog?
16. Explain SDOWN and ODOWN.
17. What is quorum?
18. Explain Sentinel failover.
19. How does Redis Cluster distribute keys?
20. Explain hash tags.
21. What is a MOVED redirect?
22. What is an ASK redirect?
23. What is resharding?
24. What is a consumer group?
25. What is a pending message?

## Advanced

26. Explain CAP theorem.
27. Why can replica reads be stale?
28. Does WAIT provide strong consistency?
29. Why does Sentinel not provide sharding?
30. Why does Redis Cluster use 16,384 hash slots?
31. How does cluster-aware routing work?
32. Why can a hot key remain a bottleneck after resharding?
33. Explain distributed lock ownership.
34. Why is safe lock release important?
35. What are fencing tokens?
36. What is idempotency?
37. Why can stream messages be processed more than once?
38. What is split brain?
39. What is a circuit breaker?
40. What is graceful degradation?

## Engineering scenarios

41. A primary crashes immediately after accepting a write. What may happen?
42. A replica is connected but significantly behind. How would you investigate?
43. Sentinel repeatedly triggers failover. What would you inspect?
44. A cluster returns CROSSSLOT. How would you solve it?
45. A cluster has uneven CPU utilisation. How would you investigate?
46. A worker processes a message twice. How would you prevent duplicate effects?
47. A distributed lock expires during a long-running operation. What can go wrong?
48. Thousands of clients retry after a Redis outage. How would you prevent a retry storm?
49. Your application requires strong transactional consistency. Is Redis replication sufficient?
50. How would you design a fault-tolerant Redis architecture for a high-traffic application?

---

# 📊 19. MODULE ASSESSMENT

| Category | Weight |
|---|---:|
| Distributed systems fundamentals | 10% |
| Replication and consistency | 15% |
| Sentinel and high availability | 15% |
| Redis Cluster and sharding | 20% |
| Distributed coordination | 15% |
| Messaging and reliability | 10% |
| Projects, tests and documentation | 15% |
| **Total** | **100%** |

### Recommended passing requirements

- Minimum recommended score: 80%.
- All nine topics completed.
- All mandatory labs executed.
- All eight engineering projects implemented.
- Failover verified.
- Cluster routing verified.
- Distributed locking tested.
- Stream recovery tested.
- Failure scenarios documented.
- 3,500+ meaningful LOC achieved and verified.

---

# 📚 20. OFFICIAL LEARNING RESOURCES

Use official documentation as the primary technical reference.

## Redis

- Redis documentation: https://redis.io/docs/latest/
- Redis replication: https://redis.io/docs/latest/operate/oss_and_stack/management/replication/
- Redis Sentinel: https://redis.io/docs/latest/operate/oss_and_stack/management/sentinel/
- Redis Cluster: https://redis.io/docs/latest/operate/oss_and_stack/management/scaling/
- Redis Cluster specification: https://redis.io/docs/latest/operate/oss_and_stack/reference/cluster-spec/
- Redis Streams: https://redis.io/docs/latest/develop/data-types/streams/
- Redis Pub/Sub: https://redis.io/docs/latest/develop/pubsub/
- Redis distributed locks: https://redis.io/docs/latest/develop/clients/patterns/distributed-locks/
- Redis source code: https://github.com/redis/redis

## Python ecosystem

- redis-py documentation: https://redis.readthedocs.io/
- Python documentation: https://docs.python.org/3/
- pytest: https://docs.pytest.org/

## Distributed systems

- MIT Distributed Systems course: https://pdos.csail.mit.edu/6.824/
- Martin Kleppmann — Designing Data-Intensive Applications: https://dataintensive.net/

---

# 🏁 21. FINAL MODULE COMPLETION CHECKLIST

## Topic 01 — Distributed Fundamentals

- [ ] Distributed systems understood.
- [ ] Vertical scaling understood.
- [ ] Horizontal scaling understood.
- [ ] Redis topologies understood.
- [ ] CAP theorem understood.
- [ ] Network partitions understood.
- [ ] Replication and sharding distinguished.

## Topic 02 — Replication

- [ ] Primary-replica topology created.
- [ ] Replication offsets inspected.
- [ ] Replication lag measured.
- [ ] Full synchronisation understood.
- [ ] Partial synchronisation understood.
- [ ] Replication backlog understood.
- [ ] WAIT investigated.
- [ ] Replica recovery tested.

## Topic 03 — Sentinel

- [ ] Sentinel architecture understood.
- [ ] Three Sentinel instances deployed.
- [ ] SDOWN understood.
- [ ] ODOWN understood.
- [ ] Quorum understood.
- [ ] Failover election understood.
- [ ] New primary discovery implemented.
- [ ] Controlled failover completed.

## Topic 04 — Redis Cluster

- [ ] Cluster created.
- [ ] 16,384 slots understood.
- [ ] Hash tags understood.
- [ ] Multi-key constraints understood.
- [ ] MOVED understood.
- [ ] ASK understood.
- [ ] Cluster routing tested.
- [ ] Cluster failover tested.

## Topic 05 — Cluster Operations

- [ ] Resharding understood.
- [ ] Slot migration performed.
- [ ] New node added.
- [ ] Empty node removed.
- [ ] Cluster-aware client implemented.
- [ ] Retry handling implemented.
- [ ] Topology refresh tested.

## Topic 06 — Distributed Coordination

- [ ] Race conditions understood.
- [ ] Lock acquisition implemented.
- [ ] Unique tokens implemented.
- [ ] Safe release implemented.
- [ ] Lease limitations understood.
- [ ] Fencing tokens understood.
- [ ] Idempotency implemented.
- [ ] Concurrent reservation tested.

## Topic 07 — Messaging

- [ ] Pub/Sub implemented.
- [ ] Pub/Sub limitations understood.
- [ ] Streams implemented.
- [ ] Consumer groups implemented.
- [ ] Acknowledgement implemented.
- [ ] Pending entries inspected.
- [ ] Message recovery implemented.
- [ ] Duplicate handling implemented.

## Topic 08 — Reliability

- [ ] Timeouts implemented.
- [ ] Bounded retries implemented.
- [ ] Exponential backoff implemented.
- [ ] Circuit breaker understood.
- [ ] Graceful degradation understood.
- [ ] Fail-open and fail-closed understood.
- [ ] Split brain understood.
- [ ] Failure injection completed.

## Topic 09 — Production Engineering

- [ ] Deployment architecture designed.
- [ ] Failure domains understood.
- [ ] Monitoring configured.
- [ ] Alerts designed.
- [ ] Health checks implemented.
- [ ] Security configured.
- [ ] Operational runbooks written.
- [ ] Recovery procedures tested.

## Final engineering requirements

- [ ] Eight projects completed.
- [ ] Twenty practical labs completed.
- [ ] Integration tests passed.
- [ ] Concurrency tests passed.
- [ ] Failure tests documented.
- [ ] Architecture diagrams completed.
- [ ] 3,500+ meaningful LOC verified.
- [ ] Final capstone completed.
- [ ] Final assessment passed.

---

# ❤️ 22. REDIS LEVEL 03 — FINAL ENGINEERING MILESTONE

Bhai, ek baar peeche dekho.

Humne Redis ko teen stages mein study kiya:

```text
                 REDIS LEVEL 03
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       MODULE 01    MODULE 02    MODULE 03
          |            |            |
          ▼            ▼            ▼
       INTERNAL      MEMORY       DISTRIBUTED
       ARCHITECTURE  PERSISTENCE   ENGINEERING
       SOURCE        PERFORMANCE   HIGH AVAILABILITY
       ENGINEERING   ENGINEERING   SHARDING
                                  COORDINATION
                                  RELIABILITY
```

## What you should understand now

### 🧠 Internal Engineering

You understand how Redis processes commands and organises its internal structures.

### 💾 Memory & Persistence Engineering

You understand memory consumption, persistence, recovery and performance.

### 🌐 Distributed Engineering

You understand how multiple Redis nodes cooperate, distribute data, handle failures and support reliable applications.

---

# 🏆 FINAL REDIS LEVEL 03 ACHIEVEMENT

```text
╔══════════════════════════════════╗
║                                  ║
║       REDIS LEVEL 03             ║
║                                  ║
║    DISTRIBUTED SYSTEM ENGINEER   ║
║                                  ║
║  ✓ INTERNAL ARCHITECTURE        ║
║  ✓ MEMORY ENGINEERING           ║
║  ✓ PERSISTENCE ENGINEERING      ║
║  ✓ PERFORMANCE ENGINEERING      ║
║  ✓ REPLICATION                  ║
║  ✓ HIGH AVAILABILITY            ║
║  ✓ REDIS CLUSTER                ║
║  ✓ DISTRIBUTED COORDINATION     ║
║  ✓ FAILURE ENGINEERING          ║
║                                  ║
║       MISSION: COMPLETE          ║
║                                  ║
╚══════════════════════════════════╝
```

## Three final engineering principles ❤️

### Rule 01 — Never assume a replica is perfectly up to date.

Understand replication lag and the consistency requirements of your application.

### Rule 02 — Never assume a distributed lock guarantees correctness by itself.

Understand leases, ownership, fencing and downstream enforcement.

### Rule 03 — Never assume failover means zero downtime or zero data loss.

Measure recovery, test failure scenarios and understand the system's actual guarantees.

---

# 🚀 WHAT COMES AFTER REDIS LEVEL 03?

You have now completed the Redis learning curriculum's three engineering stages:

1. Understand the technology.
2. Implement the technology.
3. Engineer distributed systems using the technology.

The next step is not simply collecting more Redis commands.

It is applying these skills to broader database and distributed-systems engineering:

- Database internals.
- Distributed databases.
- Consensus algorithms.
- Replication protocols.
- Transaction processing.
- Storage engines.
- Caching architectures.
- Event-driven systems.
- Fault-tolerant backend engineering.

**Final thought:** Redis seekhna matlab commands yaad karna nahi hai. Redis ko engineer karna matlab samajhna ki data, memory, machines, networks aur failures ek saath kaise behave karte hain. 😎🔥

Aur ab tumhare paas us journey ka complete Level 03 blueprint hai.
