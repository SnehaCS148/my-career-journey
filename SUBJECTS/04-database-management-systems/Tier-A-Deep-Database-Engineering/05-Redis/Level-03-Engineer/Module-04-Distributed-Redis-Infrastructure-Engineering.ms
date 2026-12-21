# 🔴 REDIS LEVEL 03 — MODULE 04

# DISTRIBUTED REDIS INFRASTRUCTURE ENGINEERING

### 🚀 Build, Deploy, Test & Break Real Redis Distributed Systems

> **Module Mission:** Build working Redis distributed infrastructure from scratch. Deploy a six-node Redis Cluster and a separate three-node Sentinel environment, connect applications, test failures, measure recovery and document actual engineering results.

---

# ❤️ 00. WELCOME TO MODULE 04!

Bhai, ab tak humne Redis ke andar kaafi kuch seekh liya.

Let's quickly remember our journey.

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
       ARCHITECTURE  PERSISTENCE   SYSTEMS
       ENGINEERING   PERFORMANCE   ENGINEERING
```

But there is one problem.

Knowing how Redis Cluster works theoretically does not mean you know how to deploy one.

Knowing how Sentinel performs failover does not mean you can diagnose a failed Sentinel deployment.

Knowing what replication lag means does not mean you can measure it during an actual workload.

**Module 04 solves this gap.** 🧠

We will build real infrastructure, execute commands, observe outputs, introduce failures and investigate the results.

## 00.1 — Our final infrastructure laboratory

We will create two separate Redis environments.

### Environment A — Redis Cluster

Six Redis nodes:

- Three primary nodes.
- Three replica nodes.
- 16,384 hash slots.
- Distributed data storage.
- Automatic cluster failover.

```text
                 REDIS CLUSTER
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       PRIMARY A    PRIMARY B    PRIMARY C
          |            |            |
          ▼            ▼            ▼
       REPLICA A    REPLICA B    REPLICA C
```

### Environment B — Redis Sentinel

Three Redis data nodes:

- One primary.
- Two replicas.

Three independent Sentinel processes:

- Sentinel A.
- Sentinel B.
- Sentinel C.

```text
               SENTINEL ENVIRONMENT

                  SENTINEL A
                       |
                  SENTINEL B
                       |
                  SENTINEL C
                       |
              MONITORING SYSTEM
                       |
                 PRIMARY NODE
                       |
              ┌────────┴────────┐
              |                 |
              ▼                 ▼
           REPLICA A         REPLICA B
```

These are separate deployment environments.

Redis Sentinel manages primary-replica deployments. Redis Cluster provides sharding and its own failover mechanisms.

---

# 🎯 01. COMPLETE LEARNING OBJECTIVES

After completing this module, you should be able to:

## Infrastructure fundamentals

- Understand Redis deployment architecture.
- Understand Docker-based infrastructure.
- Understand container networking.
- Understand persistent volumes.
- Understand node isolation.
- Understand ports and communication paths.
- Understand failure domains.
- Understand infrastructure configuration management.

## Redis Cluster

- Deploy six Redis nodes.
- Configure cluster-enabled Redis instances.
- Understand cluster bus communication.
- Create a cluster.
- Assign hash slots.
- Inspect cluster topology.
- Test key distribution.
- Understand hash tags.
- Test multi-key operations.
- Observe MOVED and ASK redirects.
- Add cluster nodes.
- Remove cluster nodes.
- Perform resharding.
- Test primary failure.
- Test replica failure.
- Verify cluster recovery.

## Redis Sentinel

- Deploy one primary.
- Deploy two replicas.
- Deploy three Sentinel instances.
- Configure monitoring.
- Understand SDOWN and ODOWN.
- Understand quorum.
- Observe Sentinel elections.
- Perform automatic failover.
- Discover the new primary.
- Reconnect applications.
- Restore the old primary as a replica.

## Application engineering

- Build Sentinel-aware clients.
- Build Cluster-aware clients.
- Implement connection management.
- Implement bounded retries.
- Implement timeouts.
- Implement health checks.
- Implement structured logging.
- Handle temporary failures.

## Testing and observability

- Monitor node health.
- Monitor replication.
- Inspect topology.
- Measure recovery time.
- Test network interruption.
- Test failover.
- Record errors.
- Generate infrastructure reports.
- Automate repeated experiments.

---

# 🗺️ 02. MODULE 04 — COMPLETE ROADMAP

```text
               MODULE 04
                    |
                    ▼
        DISTRIBUTED INFRASTRUCTURE
                    |
      ┌─────────────┼─────────────┐
      |             |             |
      ▼             ▼             ▼
   CLUSTER       SENTINEL      FOUNDATION
      |             |             |
      ▼             ▼             ▼
   6 NODES       3 SENTINELS   DOCKER
      |             |          NETWORKS
      ▼             ▼          CONFIGS
   SHARDING      FAILOVER      VOLUMES
      |             |             |
      └─────────────┼─────────────┘
                    |
                    ▼
           APPLICATION CLIENTS
                    |
                    ▼
             FAILURE TESTING
                    |
                    ▼
              MONITORING
                    |
                    ▼
             FINAL PROJECT
```

## Module topic structure

| Topic | Title | Level |
|---|---|---|
| 01 | Infrastructure Foundations & Laboratory Setup | Beginner |
| 02 | Six-Node Redis Cluster Deployment | Intermediate |
| 03 | Redis Cluster Operations & Sharding | Intermediate → Advanced |
| 04 | Three-Node Redis Sentinel Deployment | Intermediate |
| 05 | Sentinel Failover & Recovery Engineering | Advanced |
| 06 | Distributed Redis Client Integration | Advanced |
| 07 | Failure Injection & Chaos Testing | Advanced |
| 08 | Monitoring, Metrics & Infrastructure Automation | Advanced |
| 09 | Final Distributed Infrastructure Capstone | Advanced |

---

# 🧱 03. TOPIC 01 — INFRASTRUCTURE FOUNDATIONS & LABORATORY SETUP

Before building Redis infrastructure, we need to understand where Redis will run.

## 3.1 — What is infrastructure?

Imagine you want to open a restaurant.

You need:

- A building.
- Electricity.
- Water.
- Kitchen equipment.
- Storage.
- Workers.
- Security.

Similarly, an application requires:

- Servers.
- CPU.
- RAM.
- Storage.
- Networking.
- Operating system.
- Runtime.
- Configuration.
- Monitoring.

Together, these form infrastructure.

```text
              APPLICATION
                   |
                   ▼
             RUNTIME LAYER
                   |
                   ▼
             REDIS SERVICES
                   |
                   ▼
             OPERATING SYSTEM
                   |
                   ▼
              HARDWARE
```

Redis does not magically run in empty space.

It needs an environment.

---

## 3.2 — Why use Docker?

Imagine you install Redis directly on your laptop.

Then you install another Redis version.

Then another.

Ports conflict.

Configurations conflict.

Dependencies become confusing.

Your laptop starts looking like a laboratory after a chemistry explosion. 😂

Docker helps isolate applications and their runtime environments.

### What is a container?

A container is an isolated environment that runs an application using the host operating system's kernel.

For our laboratory:

```text
                 YOUR COMPUTER
                       |
                       ▼
                  DOCKER ENGINE
                       |
          ┌────────────┼────────────┐
          |            |            |
          ▼            ▼            ▼
       CONTAINER A  CONTAINER B  CONTAINER C
          |            |            |
          ▼            ▼            ▼
        REDIS        REDIS        REDIS
```

Each Redis node can run in a separate container.

### Container vs virtual machine

| Feature | Container | Virtual Machine |
|---|---|---|
| Operating system | Shares host kernel | Has guest OS |
| Startup | Usually faster | Usually slower |
| Resource overhead | Usually lower | Usually higher |
| Isolation | Process-level/container isolation | Hardware virtualisation boundary |
| Usage | Application services | Full operating environments |

Containers are suitable for our local infrastructure laboratory.

They do not automatically provide the same isolation as independent physical servers.

---

## 3.3 — Install Docker

Use the official Docker documentation:

https://docs.docker.com/get-started/get-docker/

For a Windows development machine, Docker Desktop with the appropriate WSL 2 configuration is one possible route.

Verify:

```bash
docker --version
```

```bash
docker compose version
```

Check Docker:

```bash
docker info
```

Check running containers:

```bash
docker ps
```

### Expected outcome

Docker commands should execute successfully.

If Docker is unavailable, resolve that before starting Redis infrastructure.

---

## 3.4 — What is Docker Compose?

Imagine you want to start six Redis containers.

Without Compose, you may need to execute six separate long Docker commands.

Docker Compose lets you describe multiple services in one YAML file.

Example:

```yaml
services:
  redis-a:
    image: redis:7.4

  redis-b:
    image: redis:7.4

  redis-c:
    image: redis:7.4
```

Then:

```bash
docker compose up -d
```

Compose creates and starts the defined services.

### Important

The image tag above is an illustrative version pin for this laboratory template.

Before implementation, select and record a Redis release that is supported by your target environment. Keep all nodes in a deployment on a compatible, intentionally selected version.

Do not casually use `latest` for reproducible infrastructure experiments.

---

## 3.5 — What is container networking?

Suppose three Redis containers need to communicate.

They must be able to reach one another.

A Docker network provides a communication environment.

```text
              DOCKER NETWORK
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
        NODE A     NODE B     NODE C
```

Create a network:

```bash
docker network create redis-lab
```

Inspect:

```bash
docker network inspect redis-lab
```

List networks:

```bash
docker network ls
```

Remove network:

```bash
docker network rm redis-lab
```

Do not remove a network while containers still depend on it.

---

## 3.6 — What is a port?

A port is a communication endpoint associated with a network address.

Imagine a building with different office numbers.

The building address identifies the machine.

The office number identifies the service.

For Redis:

```text
127.0.0.1:6379
```

- `127.0.0.1` is the local address.
- `6379` is the Redis port.

For our cluster, we will use:

| Node | Redis port |
|---|---:|
| Cluster A | 7000 |
| Cluster B | 7001 |
| Cluster C | 7002 |
| Cluster D | 7003 |
| Cluster E | 7004 |
| Cluster F | 7005 |

Redis Cluster also uses a cluster bus port.

By default, the bus port is the Redis port plus 10,000.

Example:

```text
Redis port:       7000
Cluster bus port: 17000
```

The cluster bus is used for node-to-node cluster communication.

Do not expose only the normal Redis port and forget the cluster bus.

---

## 3.7 — What is persistent storage?

Containers can be removed and recreated.

Their writable container filesystem is not a reliable substitute for deliberately managed persistent storage.

Redis data should be stored using suitable persistent volumes when persistence is required.

```text
              REDIS CONTAINER
                     |
                     ▼
               DATA DIRECTORY
                     |
                     ▼
               DOCKER VOLUME
                     |
                     ▼
              PERSISTENT STORAGE
```

Inspect volumes:

```bash
docker volume ls
```

Inspect a volume:

```bash
docker volume inspect redis-lab-data
```

Persistent storage matters because we want to test:

- Restart behaviour.
- RDB persistence.
- AOF persistence.
- Recovery.
- Data retention.

### Topic 01 completion checklist

- [ ] Understand infrastructure.
- [ ] Understand containers.
- [ ] Install Docker.
- [ ] Verify Docker Compose.
- [ ] Understand container networking.
- [ ] Understand ports.
- [ ] Understand cluster bus.
- [ ] Understand persistent volumes.
- [ ] Create a test network.
- [ ] Document the laboratory environment.

---

# 🌐 04. TOPIC 02 — SIX-NODE REDIS CLUSTER DEPLOYMENT

Now the real construction begins.

We will build six independent Redis nodes.

## 4.1 — Our six-node architecture

```text
                   REDIS CLUSTER
                         |
        ┌────────────────┼────────────────┐
        |                |                |
        ▼                ▼                ▼
     PRIMARY A        PRIMARY B        PRIMARY C
       7000              7001             7002
        |                |                |
        ▼                ▼                ▼
     REPLICA A        REPLICA B        REPLICA C
       7003              7004             7005
```

The intended result:

| Node | Port | Role |
|---|---:|---|
| redis-7000 | 7000 | Primary |
| redis-7001 | 7001 | Primary |
| redis-7002 | 7002 | Primary |
| redis-7003 | 7003 | Replica |
| redis-7004 | 7004 | Replica |
| redis-7005 | 7005 | Replica |

The final primary-replica relationships will be determined during cluster creation.

---

## 4.2 — Create project structure

Create:

```text
redis-level-03-module-04/
│
├── README.md
│
├── cluster/
│   ├── compose.yaml
│   ├── configs/
│   ├── data/
│   ├── scripts/
│   └── reports/
│
├── sentinel/
│   ├── compose.yaml
│   ├── configs/
│   ├── data/
│   ├── scripts/
│   └── reports/
│
├── clients/
│
├── monitoring/
│
├── failure-tests/
│
├── tests/
│
└── docs/
```

Keep Cluster and Sentinel configurations separate.

This is important for repeatability.

---

## 4.3 — Redis Cluster configuration

Each Redis instance needs cluster mode enabled.

Example configuration:

```conf
port 7000

bind 0.0.0.0

protected-mode yes

cluster-enabled yes

cluster-config-file nodes-7000.conf

cluster-node-timeout 5000

appendonly yes

dir /data
```

### Explanation

| Configuration | Purpose |
|---|---|
| `port` | Redis listening port |
| `bind` | Network interfaces |
| `protected-mode` | Security protection |
| `cluster-enabled` | Enables cluster mode |
| `cluster-config-file` | Node-maintained cluster state file |
| `cluster-node-timeout` | Cluster failure-detection timeout |
| `appendonly` | Enables AOF persistence |
| `dir` | Data directory |

Every node must have an appropriate configuration.

The node-specific cluster configuration file is maintained by Redis. Do not manually edit it.

For Docker deployments, ensure each node has:

- Its own data directory.
- Its own cluster configuration file.
- Its own Redis port.
- Its own cluster bus endpoint.

---

## 4.4 — Create six Redis configurations

Create:

```text
cluster/configs/
├── redis-7000.conf
├── redis-7001.conf
├── redis-7002.conf
├── redis-7003.conf
├── redis-7004.conf
└── redis-7005.conf
```

Example for node 7001:

```conf
port 7001

bind 0.0.0.0

protected-mode yes

cluster-enabled yes

cluster-config-file nodes-7001.conf

cluster-node-timeout 5000

appendonly yes

dir /data
```

Repeat with unique ports and node-specific filenames.

For a production-like configuration, explicitly configure authentication, ACLs, TLS, resource limits and network restrictions.

Do not expose this laboratory's Redis ports publicly.

---

## 4.5 — Create Docker Compose

Create:

`cluster/compose.yaml`

Example:

```yaml
services:

  redis-7000:
    image: redis:7.4
    container_name: redis-7000
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-7000.conf:/usr/local/etc/redis/redis.conf:ro
      - redis-7000-data:/data
    ports:
      - "7000:7000"
      - "17000:17000"
    networks:
      - redis-cluster

  redis-7001:
    image: redis:7.4
    container_name: redis-7001
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-7001.conf:/usr/local/etc/redis/redis.conf:ro
      - redis-7001-data:/data
    ports:
      - "7001:7001"
      - "17001:17001"
    networks:
      - redis-cluster

  redis-7002:
    image: redis:7.4
    container_name: redis-7002
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-7002.conf:/usr/local/etc/redis/redis.conf:ro
      - redis-7002-data:/data
    ports:
      - "7002:7002"
      - "17002:17002"
    networks:
      - redis-cluster

  redis-7003:
    image: redis:7.4
    container_name: redis-7003
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-7003.conf:/usr/local/etc/redis/redis.conf:ro
      - redis-7003-data:/data
    ports:
      - "7003:7003"
      - "17003:17003"
    networks:
      - redis-cluster

  redis-7004:
    image: redis:7.4
    container_name: redis-7004
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-7004.conf:/usr/local/etc/redis/redis.conf:ro
      - redis-7004-data:/data
    ports:
      - "7004:7004"
      - "17004:17004"
    networks:
      - redis-cluster

  redis-7005:
    image: redis:7.4
    container_name: redis-7005
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-7005.conf:/usr/local/etc/redis/redis.conf:ro
      - redis-7005-data:/data
    ports:
      - "7005:7005"
      - "17005:17005"
    networks:
      - redis-cluster

networks:
  redis-cluster:
    driver: bridge

volumes:
  redis-7000-data:
  redis-7001-data:
  redis-7002-data:
  redis-7003-data:
  redis-7004-data:
  redis-7005-data:
```

### Important deployment note

This is a starting Compose template, not a complete production security configuration.

The example assumes that the cluster nodes can advertise reachable addresses and communicate through the appropriate cluster bus ports.

For Docker-based experiments, container DNS names can be used for internal connectivity. For clients running outside Docker, advertised addresses must be reachable from the client network.

In particular, do not assume that mapping ports alone guarantees correct cluster redirection. Redis Cluster clients must be able to reach the addresses advertised by the cluster nodes.

---

## 4.6 — Start the six nodes

Move into the cluster directory:

```bash
cd cluster
```

Start:

```bash
docker compose up -d
```

Inspect:

```bash
docker ps
```

Expected:

```text
redis-7000
redis-7001
redis-7002
redis-7003
redis-7004
redis-7005
```

Inspect logs:

```bash
docker compose logs
```

Inspect a specific node:

```bash
docker logs redis-7000
```

At this point, six Redis processes should be running.

But the cluster has not necessarily been created yet.

Six independent Redis nodes are not automatically one Redis Cluster.

---

## 4.7 — Test individual nodes

Execute:

```bash
docker exec -it redis-7000 redis-cli -p 7000 PING
```

Expected:

```text
PONG
```

Repeat for every node.

Check server information:

```bash
docker exec -it redis-7000 redis-cli -p 7000 INFO server
```

Check cluster mode:

```bash
docker exec -it redis-7000 redis-cli -p 7000 CONFIG GET cluster-enabled
```

Verify:

```text
cluster-enabled
yes
```

---

## 4.8 — Create the cluster

Once all six nodes are reachable, create the cluster.

Example:

```bash
docker exec -it redis-7000 redis-cli \
--cluster create \
redis-7000:7000 \
redis-7001:7001 \
redis-7002:7002 \
redis-7003:7003 \
redis-7004:7004 \
redis-7005:7005 \
--cluster-replicas 1
```

The command is illustrative of the intended node layout.

It assumes:

- The nodes share a network.
- Each node is reachable by its advertised address.
- The cluster bus is reachable.
- The nodes are empty and ready for initial cluster creation.
- Authentication and TLS requirements are appropriately handled.

Review the proposed slot and replica allocation before accepting the operation.

### What does `--cluster-replicas 1` mean?

It requests one replica for each primary.

With six nodes:

```text
6 NODES ÷ 2 = 3 PRIMARY-REPLICA PAIRS
```

Therefore, the intended topology contains:

- Three primaries.
- Three replicas.

---

## 4.9 — Verify cluster creation

Run:

```bash
docker exec -it redis-7000 redis-cli -p 7000 CLUSTER INFO
```

Inspect:

```bash
docker exec -it redis-7000 redis-cli -p 7000 CLUSTER NODES
```

Inspect slot ownership:

```bash
docker exec -it redis-7000 redis-cli -p 7000 CLUSTER SLOTS
```

Expected cluster status includes:

```text
cluster_state:ok
```

Inspect the topology.

You should identify:

- Three primary nodes.
- Three replica nodes.
- Slot assignments.
- Primary-replica relationships.
- Node IDs.
- Node connectivity.

### What if cluster_state is fail?

Do not immediately recreate everything.

Investigate:

1. Are all nodes running?
2. Are cluster bus ports reachable?
3. Are slot assignments complete?
4. Are node addresses correct?
5. Are replicas connected?
6. Are there conflicting node configurations?
7. Are cluster logs reporting communication failures?

This is real infrastructure debugging.

---

# 🧩 05. TOPIC 03 — REDIS CLUSTER OPERATIONS & SHARDING

Now that the cluster exists, we need to understand what it actually does.

## 5.1 — Hash slots

Redis Cluster has exactly 16,384 hash slots.

Every key belongs to one slot.

```text
                16,384 SLOTS
                      |
        ┌─────────────┼─────────────┐
        |             |             |
        ▼             ▼             ▼
     PRIMARY A     PRIMARY B     PRIMARY C
       SLOTS         SLOTS         SLOTS
```

Find the slot of a key:

```bash
redis-cli -c -p 7000 CLUSTER KEYSLOT course:name
```

The `-c` option enables cluster-aware redirection handling in redis-cli.

---

## 5.2 — Hash tags

Example keys:

```text
{student:101}:profile
{student:101}:courses
{student:101}:settings
```

All use the same hash tag:

```text
student:101
```

They therefore map to the same slot.

Test:

```bash
redis-cli -c -p 7000 \
CLUSTER KEYSLOT '{student:101}:profile'
```

Repeat:

```bash
redis-cli -c -p 7000 \
CLUSTER KEYSLOT '{student:101}:courses'
```

The slots should match.

### Why is this important?

Some multi-key operations require all involved keys to reside in the same slot.

Hash tags allow deliberate key co-location.

But careless hash-tag design can produce hot slots.

---

## 5.3 — Test data distribution

Write keys:

```bash
redis-cli -c -p 7000 SET course:1 Redis
```

```bash
redis-cli -c -p 7000 SET course:2 Python
```

```bash
redis-cli -c -p 7000 SET course:3 Java
```

The cluster-aware CLI handles redirects.

Now inspect the slot mapping:

```bash
redis-cli -c -p 7000 CLUSTER KEYSLOT course:1
```

Understand that the client routes a key to the primary owning its slot.

---

## 5.4 — MOVED redirect

A client sends a request to the wrong node.

Redis returns:

```text
MOVED
```

The client must update its routing information.

Test using a non-cluster-aware command path in a controlled lab and observe the redirect.

Then compare with:

```bash
redis-cli -c -p 7000
```

The `-c` option handles cluster redirections.

---

## 5.5 — ASK redirect

During slot migration, Redis may return:

```text
ASK
```

The client must temporarily redirect the operation.

The target node requires:

```redis
ASKING
```

before the redirected operation.

Observe this during a controlled resharding experiment.

Do not confuse ASK with stable slot ownership.

---

## 5.6 — Resharding

Resharding changes slot distribution.

Example:

```text
BEFORE

PRIMARY A → 60%
PRIMARY B → 25%
PRIMARY C → 15%


AFTER

PRIMARY A → 40%
PRIMARY B → 30%
PRIMARY C → 30%
```

These are illustrative percentages.

Run:

```bash
redis-cli --cluster reshard 127.0.0.1:7000
```

The tool asks for:

- Number of slots.
- Destination node.
- Source node.
- Confirmation.

Inspect the migration plan.

Perform the migration.

Then inspect:

```bash
redis-cli -c -p 7000 CLUSTER NODES
```

And:

```bash
redis-cli -c -p 7000 CLUSTER INFO
```

### Important

A balanced slot count does not guarantee balanced traffic.

A single hot key may still overload one node.

---

## 5.7 — Add a node

Add a new Redis node to the cluster:

```bash
redis-cli --cluster add-node \
127.0.0.1:7006 \
127.0.0.1:7000
```

This assumes a correctly configured and reachable node at port 7006.

The node initially may own no slots.

Assign slots through resharding.

---

## 5.8 — Remove a node

Before removing a primary:

1. Move its slots.
2. Verify slot migration.
3. Verify no slots remain assigned.
4. Confirm the node is safe to remove.
5. Remove the node from cluster membership.

Example:

```bash
redis-cli --cluster del-node \
127.0.0.1:7000 NODE_ID
```

Replace `NODE_ID` with the actual node ID.

Do not remove a primary while it still owns required slots.

### Topic 03 completion checklist

- [ ] Cluster topology inspected.
- [ ] Hash slots understood.
- [ ] Hash tags tested.
- [ ] Multi-key operations tested.
- [ ] MOVED observed.
- [ ] ASK observed.
- [ ] Resharding completed.
- [ ] New node added.
- [ ] Node removal tested.
- [ ] Slot distribution documented.

---

# 🛡️ 06. TOPIC 04 — THREE-NODE REDIS SENTINEL DEPLOYMENT

Now we build the second environment.

Remember:

This is a completely separate Redis deployment.

We are not reusing the Cluster nodes.

## 6.1 — Sentinel architecture

We need:

### Redis data nodes

| Node | Port | Role |
|---|---:|---|
| redis-primary | 6379 | Primary |
| redis-replica-1 | 6380 | Replica |
| redis-replica-2 | 6381 | Replica |

### Sentinel processes

| Sentinel | Port |
|---|---:|
| Sentinel A | 26379 |
| Sentinel B | 26380 |
| Sentinel C | 26381 |

Architecture:

```text
                SENTINEL CLUSTER

          ┌──────────┬──────────┐
          |          |          |
          ▼          ▼          ▼
      SENTINEL A SENTINEL B SENTINEL C
          |          |          |
          └──────────┼──────────┘
                     |
                     ▼
                PRIMARY 6379
                     |
              ┌──────┴──────┐
              |             |
              ▼             ▼
          REPLICA 6380  REPLICA 6381
```

---

## 6.2 — Primary configuration

Create:

`sentinel/configs/redis-primary.conf`

```conf
port 6379

bind 0.0.0.0

protected-mode yes

appendonly yes

dir /data
```

For the isolated lab, authentication can initially be omitted to simplify the first topology experiment.

Before any environment is exposed beyond the isolated test network, configure authentication, ACLs, TLS and network restrictions.

---

## 6.3 — Replica configuration

Create:

`sentinel/configs/redis-replica-1.conf`

```conf
port 6380

bind 0.0.0.0

protected-mode yes

replicaof redis-primary 6379

appendonly yes

dir /data
```

Second replica:

`sentinel/configs/redis-replica-2.conf`

```conf
port 6381

bind 0.0.0.0

protected-mode yes

replicaof redis-primary 6379

appendonly yes

dir /data
```

Both replicas connect to the primary.

---

## 6.4 — Sentinel configuration

Create:

`sentinel/configs/sentinel-26379.conf`

```conf
port 26379

bind 0.0.0.0

protected-mode yes

sentinel monitor campus-primary redis-primary 6379 2

sentinel down-after-milliseconds campus-primary 5000

sentinel failover-timeout campus-primary 60000

sentinel parallel-syncs campus-primary 1
```

Second Sentinel:

```conf
port 26380

bind 0.0.0.0

protected-mode yes

sentinel monitor campus-primary redis-primary 6379 2

sentinel down-after-milliseconds campus-primary 5000

sentinel failover-timeout campus-primary 60000

sentinel parallel-syncs campus-primary 1
```

Third Sentinel:

```conf
port 26381

bind 0.0.0.0

protected-mode yes

sentinel monitor campus-primary redis-primary 6379 2

sentinel down-after-milliseconds campus-primary 5000

sentinel failover-timeout campus-primary 60000

sentinel parallel-syncs campus-primary 1
```

### Understanding quorum

We configured:

```conf
sentinel monitor campus-primary redis-primary 6379 2
```

The final number is quorum.

Two Sentinels must report the monitored primary down for the objective-down determination.

Remember:

Quorum and failover authorisation are related but distinct. Sentinel also uses an election to authorise a Sentinel to perform failover.

### Configuration file permissions

Sentinel may need to rewrite its configuration to persist state.

Make sure the configuration file and containing directory are writable by the Sentinel process where required.

Do not mount Sentinel configuration read-only if the deployment expects Sentinel to update it.

---

## 6.5 — Docker Compose for Sentinel

Create:

`sentinel/compose.yaml`

A starting template:

```yaml
services:

  redis-primary:
    image: redis:7.4
    container_name: redis-primary
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-primary.conf:/usr/local/etc/redis/redis.conf:ro
      - primary-data:/data
    ports:
      - "6379:6379"
    networks:
      - sentinel-network

  redis-replica-1:
    image: redis:7.4
    container_name: redis-replica-1
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-replica-1.conf:/usr/local/etc/redis/redis.conf:ro
      - replica-1-data:/data
    ports:
      - "6380:6380"
    depends_on:
      - redis-primary
    networks:
      - sentinel-network

  redis-replica-2:
    image: redis:7.4
    container_name: redis-replica-2
    command: redis-server /usr/local/etc/redis/redis.conf
    volumes:
      - ./configs/redis-replica-2.conf:/usr/local/etc/redis/redis.conf:ro
      - replica-2-data:/data
    ports:
      - "6381:6381"
    depends_on:
      - redis-primary
    networks:
      - sentinel-network

  sentinel-1:
    image: redis:7.4
    container_name: sentinel-1
    command: redis-server /usr/local/etc/redis/sentinel.conf --sentinel
    volumes:
      - ./configs/sentinel-26379.conf:/usr/local/etc/redis/sentinel.conf
      - sentinel-1-data:/data
    ports:
      - "26379:26379"
    depends_on:
      - redis-primary
    networks:
      - sentinel-network

  sentinel-2:
    image: redis:7.4
    container_name: sentinel-2
    command: redis-server /usr/local/etc/redis/sentinel.conf --sentinel
    volumes:
      - ./configs/sentinel-26380.conf:/usr/local/etc/redis/sentinel.conf
      - sentinel-2-data:/data
    ports:
      - "26380:26380"
    depends_on:
      - redis-primary
    networks:
      - sentinel-network

  sentinel-3:
    image: redis:7.4
    container_name: sentinel-3
    command: redis-server /usr/local/etc/redis/sentinel.conf --sentinel
    volumes:
      - ./configs/sentinel-26381.conf:/usr/local/etc/redis/sentinel.conf
      - sentinel-3-data:/data
    ports:
      - "26381:26381"
    depends_on:
      - redis-primary
    networks:
      - sentinel-network

networks:
  sentinel-network:
    driver: bridge

volumes:
  primary-data:
  replica-1-data:
  replica-2-data:
  sentinel-1-data:
  sentinel-2-data:
  sentinel-3-data:
```

### Critical Docker networking note

This template is a starting point, not a fully validated failover deployment.

Sentinel advertises discovered Redis addresses to clients.

When Redis nodes run inside Docker, a promoted replica must advertise an address reachable by the client.

A host client cannot necessarily connect to a container's internal IP.

For this reason, our lab will first validate connectivity from inside the Docker network. Then we will implement and test an externally reachable address strategy.

Also, `depends_on` controls startup ordering, not full application readiness. We must implement readiness checks and retry logic.

---

## 6.6 — Start Sentinel environment

Run:

```bash
cd sentinel
```

Start:

```bash
docker compose up -d
```

Inspect:

```bash
docker ps
```

Expected six processes:

```text
redis-primary
redis-replica-1
redis-replica-2
sentinel-1
sentinel-2
sentinel-3
```

---

## 6.7 — Verify replication

Inspect primary:

```bash
docker exec -it redis-primary redis-cli \
-p 6379 INFO replication
```

Inspect replica:

```bash
docker exec -it redis-replica-1 redis-cli \
-p 6380 INFO replication
```

Inspect second replica:

```bash
docker exec -it redis-replica-2 redis-cli \
-p 6381 INFO replication
```

Expected conceptual state:

```text
PRIMARY:
role:master
connected replicas: 2

REPLICA 1:
role:slave
master_link_status:up

REPLICA 2:
role:slave
master_link_status:up
```

Redis may use historical `slave` terminology in some INFO output fields even though current documentation uses primary and replica terminology.

---

## 6.8 — Verify Sentinel

Inspect:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL MASTERS
```

Discover primary:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL GET-MASTER-ADDR-BY-NAME campus-primary
```

Inspect replicas:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL REPLICAS campus-primary
```

Inspect Sentinel peers:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL SENTINELS campus-primary
```

### Topic 04 completion checklist

- [ ] Primary deployed.
- [ ] Replica A deployed.
- [ ] Replica B deployed.
- [ ] Sentinel A deployed.
- [ ] Sentinel B deployed.
- [ ] Sentinel C deployed.
- [ ] Replication verified.
- [ ] Sentinel monitoring verified.
- [ ] Quorum understood.
- [ ] Primary discovery tested.
- [ ] Docker networking documented.

---

# 🚨 07. TOPIC 05 — SENTINEL FAILOVER & RECOVERY ENGINEERING

Now comes the interesting part.

We are going to deliberately stop a Redis primary.

Not because we hate it. 😂

Because production systems must be tested under failure.

## 7.1 — What is failover?

Failover means transferring the primary role to another suitable node after a failure.

Before:

```text
PRIMARY
   |
   ├── REPLICA A
   |
   └── REPLICA B
```

After:

```text
REPLICA A → NEW PRIMARY

REPLICA B → REPLICA

OLD PRIMARY → UNAVAILABLE
```

Sentinel coordinates the process.

---

## 7.2 — Prepare a test dataset

Write:

```bash
docker exec -it redis-primary redis-cli \
-p 6379 SET test:failover "hello"
```

Verify:

```bash
docker exec -it redis-replica-1 redis-cli \
-p 6380 GET test:failover
```

Repeat for the second replica.

---

## 7.3 — Observe Sentinel before failure

Capture:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL MASTER campus-primary
```

Save the output in:

```text
sentinel/reports/before-failover.txt
```

Record:

- Primary address.
- Replica addresses.
- Sentinel count.
- Quorum.
- Current role.
- Link status.

---

## 7.4 — Trigger controlled failure

Stop the primary:

```bash
docker stop redis-primary
```

Observe Sentinel logs:

```bash
docker logs -f sentinel-1
```

Also inspect:

```bash
docker logs -f sentinel-2
```

And:

```bash
docker logs -f sentinel-3
```

Look for failure detection and failover events.

### What happens?

Conceptually:

```text
PRIMARY STOPPED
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
FAILOVER AUTHORISATION
      |
      ▼
REPLICA SELECTION
      |
      ▼
PROMOTION
      |
      ▼
NEW PRIMARY
```

The actual timing and election outcome must be observed.

Do not assume it always happens within exactly five seconds.

---

## 7.5 — Discover the new primary

Run:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL GET-MASTER-ADDR-BY-NAME campus-primary
```

Record the returned address.

Inspect Sentinel state:

```bash
docker exec -it sentinel-1 redis-cli \
-p 26379 SENTINEL MASTER campus-primary
```

Inspect the promoted node's role.

The new primary should be reported as a primary.

---

## 7.6 — Verify data

Read:

```bash
redis-cli GET test:failover
```

Use the new primary's reachable address.

Record:

- Was the key available?
- Was the key missing?
- Was the value correct?
- How long did recovery take?

Remember that asynchronous replication means some recent writes may not have reached the promoted replica.

Do not claim zero data loss without testing and establishing the relevant guarantees.

---

## 7.7 — Restore the old primary

When the previous primary comes back, it should not simply be assumed to remain authoritative.

Inspect its state.

It may need to be reconfigured as a replica of the current primary.

The exact procedure depends on the Sentinel-managed topology and the state of the recovered node.

Verify:

- Current primary.
- Replica membership.
- Replication link.
- Data synchronisation.
- Sentinel configuration.

### Topic 05 completion checklist

- [ ] Capture baseline topology.
- [ ] Stop primary.
- [ ] Observe SDOWN.
- [ ] Observe ODOWN.
- [ ] Observe election.
- [ ] Identify new primary.
- [ ] Verify application connectivity.
- [ ] Verify data.
- [ ] Measure recovery time.
- [ ] Restore old primary safely.
- [ ] Confirm replica health.

---

# 🔌 08. TOPIC 06 — DISTRIBUTED REDIS CLIENT INTEGRATION

Infrastructure without application integration is incomplete.

We now connect Python applications to both environments.

## 8.1 — Install Python dependencies

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install:

```bash
pip install redis pytest
```

Record dependency versions in:

```text
requirements.txt
```

---

## 8.2 — Sentinel-aware client

Create:

```text
clients/sentinel_client.py
```

Example:

```python
from redis.sentinel import Sentinel


sentinel = Sentinel(
    [
        ("localhost", 26379),
        ("localhost", 26380),
        ("localhost", 26381),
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


def write_value(key, value):
    return primary.set(key, value)


def read_value(key):
    return primary.get(key)


def read_replica(key):
    return replica.get(key)
```

This example assumes the advertised Redis addresses are reachable from the Python process.

For the Docker lab, that must be verified before treating the client as operational.

### Test

```python
write_value("student:101:name", "Aman")

print(read_value("student:101:name"))
```

---

## 8.3 — Cluster-aware client

Create:

```text
clients/cluster_client.py
```

Example:

```python
from redis.cluster import RedisCluster


client = RedisCluster(
    host="localhost",
    port=7000,
    decode_responses=True,
)


def set_value(key, value):
    return client.set(key, value)


def get_value(key):
    return client.get(key)


if __name__ == "__main__":

    set_value("course:name", "Redis")

    print(get_value("course:name"))
```

A production configuration must account for:

- Cluster topology discovery.
- Reachable advertised addresses.
- Authentication.
- TLS.
- Connection pools.
- Timeouts.
- Retry behaviour.

---

## 8.4 — Timeouts

Why are timeouts important?

Imagine Redis becomes unavailable.

Your application waits forever.

Other application requests start accumulating.

Soon the entire application becomes unresponsive.

Timeouts limit how long a request can wait.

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

A timeout does not prove that a command was never executed.

The command may have succeeded while the response was lost.

This is why retries require idempotency analysis.

---

## 8.5 — Retry with exponential backoff

Create:

```text
clients/retry.py
```

Example:

```python
import random
import time


def execute_with_retry(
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

This is an educational starting point.

A production retry layer should:

- Catch specific transient exceptions.
- Use a total request deadline.
- Apply a retry budget.
- Avoid retrying unsafe operations blindly.
- Record retry metrics.
- Stop retrying when the operation cannot succeed.

---

## 8.6 — Health checks

Build separate health checks for:

### Cluster

- Can the client connect?
- Is cluster state healthy?
- Are all required slots covered?
- Are nodes reachable?

### Sentinel

- Are Sentinels reachable?
- Is the monitored primary discoverable?
- Are replicas connected?
- Is failover currently occurring?

A successful `PING` does not prove that the entire topology is healthy.

### Topic 06 completion checklist

- [ ] Python environment created.
- [ ] redis-py installed.
- [ ] Sentinel-aware client implemented.
- [ ] Cluster-aware client implemented.
- [ ] Connection tests passed.
- [ ] Timeouts configured.
- [ ] Retry policy implemented.
- [ ] Health checks implemented.
- [ ] Client reconnection tested.

---

# 💥 09. TOPIC 07 — FAILURE INJECTION & CHAOS TESTING

Now we intentionally introduce controlled failures.

This is where infrastructure engineering becomes interesting.

## 9.1 — What is failure injection?

Failure injection means deliberately introducing a failure to observe how the system responds.

Imagine testing a fire alarm.

You do not wait for a real fire.

You simulate the condition in a controlled way.

Similarly, we simulate Redis failures.

---

## 9.2 — Redis Cluster failure experiments

### Experiment A — Stop one replica

```bash
docker stop redis-7003
```

Observe:

```bash
redis-cli -p 7000 CLUSTER NODES
```

Investigate whether the primary remains available.

Restore:

```bash
docker start redis-7003
```

Verify resynchronisation.

### Experiment B — Stop a primary

```bash
docker stop redis-7000
```

Observe:

```bash
redis-cli -p 7001 CLUSTER INFO
```

Investigate:

- Failure detection.
- Replica promotion.
- Slot availability.
- Cluster state.
- Client behaviour.

Restore:

```bash
docker start redis-7000
```

Verify its new role and replication state.

### Experiment C — Stop multiple nodes

Only perform this experiment after documenting the current topology.

Stop a primary and its replica.

Observe the impact on the slots owned by that primary.

This experiment teaches an important lesson:

If a primary fails and no suitable replica is available, its slots may become unavailable.

Do not assume the cluster can serve every request under arbitrary node failures.

---

## 9.3 — Sentinel failure experiments

Test:

- Stop one Sentinel.
- Stop two Sentinels.
- Stop the primary.
- Stop one replica.
- Restore the primary.
- Restart a Sentinel.

Observe:

- Monitoring.
- Quorum.
- Failover eligibility.
- New-primary discovery.
- Replica recovery.

Remember that three Sentinel instances on one physical machine do not protect against that machine failing.

---

## 9.4 — Network interruption

Network failures can be simulated using appropriate isolated network tools.

The objective is to create a temporary communication failure without accidentally affecting the host system or unrelated services.

Possible methods:

- Disconnect a container from its lab network.
- Pause a container.
- Stop a container.
- Apply controlled traffic restrictions using a test-only network namespace.

Record the method used.

Do not run destructive network commands against your main development environment.

---

## 9.5 — Failure experiment report

Every experiment must have a report.

Template:

```text
# FAILURE EXPERIMENT REPORT

Experiment ID:
Topology:
Date:
Redis Version:

## Objective

What are we trying to verify?

## Initial State

Describe the healthy topology.

## Failure Injected

What component was affected?

## Expected Behaviour

What should happen?

## Actual Behaviour

What happened?

## Recovery

How did the system recover?

## Measurements

Detection Time:
Recovery Time:
Error Count:
Data Verification:

## Root Cause

What explains the result?

## Engineering Conclusion

What did this experiment teach us?
```

### Topic 07 completion checklist

- [ ] Replica failure tested.
- [ ] Primary failure tested.
- [ ] Multiple-node failure tested.
- [ ] Sentinel failure tested.
- [ ] Network interruption tested.
- [ ] Client timeout tested.
- [ ] Recovery verified.
- [ ] Every experiment documented.

---

# 📊 10. TOPIC 08 — MONITORING, METRICS & INFRASTRUCTURE AUTOMATION

A system without monitoring is like driving at night with your headlights turned off.

Maybe you will reach your destination.

Maybe you will discover a tree. 😂

Monitoring tells us what is happening.

## 10.1 — What should we monitor?

### Redis Cluster metrics

- Node count.
- Primary count.
- Replica count.
- Slot coverage.
- Cluster state.
- Memory.
- CPU.
- Connections.
- Commands processed.
- Latency.
- Failover events.

### Sentinel metrics

- Sentinel availability.
- Primary status.
- Replica connectivity.
- SDOWN events.
- ODOWN events.
- Failover events.
- Primary changes.

### Application metrics

- Request failures.
- Redis timeouts.
- Connection errors.
- Retry count.
- Request latency.
- Circuit breaker state.

---

## 10.2 — Create a topology inspection tool

Create:

```text
monitoring/cluster_inspector.py
```

Example:

```python
import redis


def inspect_cluster(host="localhost", port=7000):

    client = redis.Redis(
        host=host,
        port=port,
        decode_responses=True,
    )

    info = client.execute_command("CLUSTER", "INFO")

    nodes = client.execute_command("CLUSTER", "NODES")

    return {
        "cluster_info": info,
        "nodes": nodes,
    }


if __name__ == "__main__":

    result = inspect_cluster()

    print("CLUSTER INFORMATION")
    print(result["cluster_info"])

    print("CLUSTER NODES")
    print(result["nodes"])
```

Expand this tool to parse node information and produce structured JSON.

---

## 10.3 — Create a Sentinel monitor

Create:

```text
monitoring/sentinel_inspector.py
```

Example:

```python
import redis


def inspect_sentinel(host="localhost", port=26379):

    client = redis.Redis(
        host=host,
        port=port,
        decode_responses=True,
    )

    master = client.execute_command(
        "SENTINEL",
        "MASTER",
        "campus-primary",
    )

    replicas = client.execute_command(
        "SENTINEL",
        "REPLICAS",
        "campus-primary",
    )

    return {
        "master": master,
        "replicas": replicas,
    }


if __name__ == "__main__":

    result = inspect_sentinel()

    print(result)
```

Add:

- Sentinel peer inspection.
- Failure-event tracking.
- Current-primary discovery.
- Structured output.
- Error handling.

---

## 10.4 — Recovery time measurement

Recovery time is an important operational metric.

Example:

```text
Failure detected:  10:00:05
New primary ready: 10:00:09

Recovery duration: 4 seconds
```

These numbers are illustrative.

Measure actual results in your environment.

Record at least:

- Failure injection timestamp.
- Failure detection timestamp.
- Promotion timestamp.
- Application reconnection timestamp.
- First successful post-failover operation.

This provides a more useful recovery analysis than simply checking whether the new primary exists.

---

## 10.5 — Infrastructure automation

Create scripts for:

```text
scripts/
├── start_cluster.sh
├── stop_cluster.sh
├── inspect_cluster.sh
├── reset_cluster.sh
├── start_sentinel.sh
├── stop_sentinel.sh
├── inspect_sentinel.sh
├── test_failover.sh
└── generate_report.py
```

Automation should be:

- Repeatable.
- Safe.
- Documented.
- Observable.
- Idempotent where possible.

A reset script must clearly distinguish between stopping containers and deleting persistent data.

Never silently delete data volumes.

### Topic 08 completion checklist

- [ ] Cluster inspector implemented.
- [ ] Sentinel inspector implemented.
- [ ] Health checks implemented.
- [ ] Recovery timing measured.
- [ ] Structured reports generated.
- [ ] Infrastructure scripts implemented.
- [ ] Logs collected.
- [ ] Alerts designed.

---

# 🏆 11. TOPIC 09 — FINAL DISTRIBUTED INFRASTRUCTURE CAPSTONE

Now we combine everything.

## Project: Distributed Redis Infrastructure Laboratory

### Mission

Build a reusable infrastructure engineering repository that can deploy, inspect, test and diagnose Redis distributed systems.

## 11.1 — Project components

```text
             DISTRIBUTED INFRASTRUCTURE LAB
                          |
           ┌──────────────┴──────────────┐
           |                             |
           ▼                             ▼
       CLUSTER LAB                  SENTINEL LAB
           |                             |
           ▼                             ▼
       6 REDIS NODES                3 REDIS NODES
           |                             |
           ▼                             ▼
       CLUSTER TOOLS                SENTINEL TOOLS
           |                             |
           └──────────────┬──────────────┘
                          |
                          ▼
                    CLIENT SDK
                          |
                          ▼
                 FAILURE TESTING
                          |
                          ▼
                    MONITORING
                          |
                          ▼
                    REPORT ENGINE
```

## 11.2 — Required features

### Infrastructure deployment

- Start Redis Cluster.
- Stop Redis Cluster.
- Start Sentinel.
- Stop Sentinel.
- Inspect container status.
- Verify readiness.

### Topology inspection

- Identify primary nodes.
- Identify replicas.
- Identify slots.
- Discover current Sentinel primary.
- Inspect Sentinel peers.

### Application clients

- Connect to Cluster.
- Connect through Sentinel.
- Handle topology changes.
- Handle connection failures.
- Apply safe retries.

### Failure testing

- Trigger node failure.
- Observe failover.
- Measure recovery.
- Verify data.
- Generate reports.

### Documentation

- Architecture diagrams.
- Configuration explanations.
- Deployment guide.
- Recovery guide.
- Failure reports.
- Troubleshooting documentation.

---

# 📁 12. FINAL REPOSITORY STRUCTURE

```text
redis-level-03-module-04/
│
├── README.md
│
├── cluster/
│   ├── compose.yaml
│   │
│   ├── configs/
│   │   ├── redis-7000.conf
│   │   ├── redis-7001.conf
│   │   ├── redis-7002.conf
│   │   ├── redis-7003.conf
│   │   ├── redis-7004.conf
│   │   └── redis-7005.conf
│   │
│   ├── scripts/
│   ├── reports/
│   └── README.md
│
├── sentinel/
│   ├── compose.yaml
│   │
│   ├── configs/
│   │   ├── redis-primary.conf
│   │   ├── redis-replica-1.conf
│   │   ├── redis-replica-2.conf
│   │   ├── sentinel-26379.conf
│   │   ├── sentinel-26380.conf
│   │   └── sentinel-26381.conf
│   │
│   ├── scripts/
│   ├── reports/
│   └── README.md
│
├── clients/
│   ├── cluster_client.py
│   ├── sentinel_client.py
│   ├── retry.py
│   └── health.py
│
├── monitoring/
│   ├── cluster_inspector.py
│   ├── sentinel_inspector.py
│   ├── replication_monitor.py
│   └── report_generator.py
│
├── failure-tests/
│   ├── cluster/
│   ├── sentinel/
│   ├── network/
│   └── recovery/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── concurrency/
│   └── failure/
│
├── scripts/
│
├── docs/
│   ├── architecture/
│   ├── deployment/
│   ├── troubleshooting/
│   └── failure-reports/
│
├── requirements.txt
│
└── .github/
    └── workflows/
```

---

# 📏 13. MANDATORY IMPLEMENTATION TARGET — 3,500+ LOC

This module requires at least 3,500 meaningful implementation lines.

The following is the suggested allocation.

| Component | Target LOC |
|---|---:|
| Cluster deployment and automation | 450 |
| Sentinel deployment and automation | 450 |
| Cluster inspection utilities | 400 |
| Sentinel monitoring utilities | 400 |
| Distributed client SDK | 500 |
| Failure-testing framework | 500 |
| Recovery and report engine | 350 |
| Unit and integration tests | 450 |
| **Total** | **3,500+** |

### What counts?

Meaningful implementation includes:

- Working deployment automation.
- Configuration validation.
- Infrastructure inspection.
- Topology parsing.
- Client integration.
- Retry and recovery logic.
- Failure injection.
- Monitoring.
- Report generation.
- Automated tests.

Do not inflate LOC with:

- Blank lines.
- Duplicate functions.
- Artificial padding.
- Generated dependencies.
- Repeated boilerplate.
- Comments pretending to be implementation.

### Verification

Install `cloc` or an equivalent source-code counting utility.

Run:

```bash
cloc .
```

Record:

```text
Application source:
Infrastructure scripts:
Tests:
Configuration:
Documentation:
Generated files:
```

Keep implementation and documentation counts separate.

---

# 🧪 14. MANDATORY PRACTICAL LABS

| Lab | Task | Expected learning |
|---|---|---|
| LAB-01 | Verify Docker installation | Environment |
| LAB-02 | Create Docker network | Networking |
| LAB-03 | Start six Redis nodes | Cluster deployment |
| LAB-04 | Create Redis Cluster | Cluster formation |
| LAB-05 | Inspect hash slots | Sharding |
| LAB-06 | Test hash tags | Key locality |
| LAB-07 | Test cluster-aware client | Routing |
| LAB-08 | Observe MOVED | Redirection |
| LAB-09 | Perform resharding | Slot migration |
| LAB-10 | Add a cluster node | Scaling |
| LAB-11 | Remove a cluster node | Topology management |
| LAB-12 | Stop a cluster replica | Replica failure |
| LAB-13 | Stop a cluster primary | Cluster failover |
| LAB-14 | Start three Sentinel instances | Sentinel deployment |
| LAB-15 | Verify two replicas | Replication |
| LAB-16 | Observe SDOWN | Failure detection |
| LAB-17 | Observe ODOWN | Quorum |
| LAB-18 | Stop Sentinel primary | Automatic failover |
| LAB-19 | Restore old primary | Recovery |
| LAB-20 | Test Sentinel-aware client | Application integration |
| LAB-21 | Test network interruption | Network resilience |
| LAB-22 | Measure recovery time | Reliability metrics |
| LAB-23 | Automate topology inspection | Operations |
| LAB-24 | Generate failure report | Documentation |
| LAB-25 | Run complete capstone | Integrated engineering |

Every lab must have recorded evidence.

A command being present in a README does not mean the experiment has been completed.

---

# 🧠 15. TROUBLESHOOTING HANDBOOK

## Problem 01 — Redis container exits immediately

Investigate:

```bash
docker logs redis-7000
```

Possible causes:

- Invalid configuration.
- Incorrect mount path.
- Port conflict.
- Permission problem.
- Invalid startup command.

---

## Problem 02 — Redis Cluster cannot form

Investigate:

- All six nodes running?
- Cluster mode enabled?
- Correct cluster bus ports?
- Correct node addresses?
- Shared Docker network?
- Node configuration conflicts?

Useful command:

```bash
redis-cli -p 7000 CLUSTER NODES
```

---

## Problem 03 — Cluster reports CROSSSLOT

Cause:

The keys belong to different hash slots.

Solution:

Use appropriate hash tags when the operation requires same-slot keys.

---

## Problem 04 — Redis Cluster client cannot connect

Investigate:

- Is the seed node reachable?
- Are advertised node addresses reachable?
- Are mapped ports correct?
- Are cluster bus ports reachable between nodes?
- Is the client cluster-aware?

---

## Problem 05 — Sentinel cannot discover the primary

Investigate:

- Is the primary reachable?
- Are Sentinel configurations correct?
- Are Sentinel processes running in Sentinel mode?
- Can Sentinels communicate?
- Are the advertised addresses valid?

---

## Problem 06 — Sentinel fails to promote a replica

Investigate:

- Quorum.
- Sentinel availability.
- Replica connectivity.
- Replica eligibility.
- Failover authorisation.
- Sentinel logs.

---

## Problem 07 — Application still uses old primary

Investigate:

- Is the client Sentinel-aware?
- Does it rediscover the primary?
- Is it using stale connection information?
- Can it reach the promoted replica?
- Is the connection pool refreshing correctly?

---

## Problem 08 — Replica contains old data

Investigate:

- Replication link.
- Replication offsets.
- Replication lag.
- Network conditions.
- Whether the write reached the replica before failover.

Do not assume replication is synchronous.

---

# 📚 16. OFFICIAL DOCUMENTATION

Use these as the primary references during implementation.

### Redis

- Redis documentation: https://redis.io/docs/latest/
- Redis Cluster: https://redis.io/docs/latest/operate/oss_and_stack/management/scaling/
- Redis Cluster specification: https://redis.io/docs/latest/operate/oss_and_stack/reference/cluster-spec/
- Redis Sentinel: https://redis.io/docs/latest/operate/oss_and_stack/management/sentinel/
- Redis replication: https://redis.io/docs/latest/operate/oss_and_stack/management/replication/
- Redis configuration: https://redis.io/docs/latest/operate/oss_and_stack/management/config/

### Docker

- Docker documentation: https://docs.docker.com/
- Docker Compose: https://docs.docker.com/compose/
- Docker networking: https://docs.docker.com/engine/network/
- Docker volumes: https://docs.docker.com/engine/storage/volumes/

### Python

- Python documentation: https://docs.python.org/3/
- redis-py: https://redis.readthedocs.io/
- pytest: https://docs.pytest.org/

---

# 📝 17. MODULE ASSESSMENT

| Assessment area | Weight |
|---|---:|
| Infrastructure foundations | 10% |
| Redis Cluster deployment | 20% |
| Cluster operations | 15% |
| Sentinel deployment | 15% |
| Failover and recovery | 15% |
| Client integration | 10% |
| Monitoring and automation | 5% |
| Capstone and testing | 10% |
| **Total** | **100%** |

### Recommended completion standard

- Minimum recommended score: 80%.
- All nine topics completed.
- Both environments successfully deployed.
- All 25 labs executed.
- Failover tested in both environments.
- Clients successfully connected.
- Monitoring tools implemented.
- Recovery reports documented.
- 3,500+ meaningful LOC achieved and verified.

---

# 🏁 18. FINAL MODULE COMPLETION CHECKLIST

## Infrastructure foundations

- [ ] Docker installed.
- [ ] Docker Compose verified.
- [ ] Networking understood.
- [ ] Persistent storage understood.
- [ ] Infrastructure structure created.

## Redis Cluster

- [ ] Six nodes deployed.
- [ ] Three primaries identified.
- [ ] Three replicas identified.
- [ ] Cluster created successfully.
- [ ] Cluster state verified.
- [ ] Hash slots inspected.
- [ ] Hash tags tested.
- [ ] MOVED observed.
- [ ] ASK observed.
- [ ] Resharding performed.
- [ ] Node addition tested.
- [ ] Node removal tested.
- [ ] Failover tested.

## Redis Sentinel

- [ ] Primary deployed.
- [ ] Two replicas deployed.
- [ ] Three Sentinels deployed.
- [ ] Quorum configured.
- [ ] SDOWN observed.
- [ ] ODOWN observed.
- [ ] Failover tested.
- [ ] New primary discovered.
- [ ] Application reconnection verified.
- [ ] Old primary restored safely.

## Application integration

- [ ] Sentinel client implemented.
- [ ] Cluster client implemented.
- [ ] Timeouts configured.
- [ ] Retry logic implemented.
- [ ] Health checks implemented.
- [ ] Error handling tested.

## Reliability

- [ ] Node failure tested.
- [ ] Network interruption tested.
- [ ] Recovery time measured.
- [ ] Data verification completed.
- [ ] Failure reports written.

## Final engineering

- [ ] Monitoring tools implemented.
- [ ] Automation scripts implemented.
- [ ] Integration tests passed.
- [ ] Failure tests documented.
- [ ] Capstone completed.
- [ ] 3,500+ meaningful LOC verified.

---

# ❤️ 19. FINAL MISSION — FROM LEARNER TO INFRASTRUCTURE ENGINEER

Let's understand what we are actually building.

At the beginning:

```text
              ONE REDIS SERVER
                      |
                      ▼
                BASIC COMMANDS
```

After Level 03 Module 03:

```text
            DISTRIBUTED SYSTEMS
                      |
                      ▼
           UNDERSTAND THE ARCHITECTURE
```

After Module 04:

```text
              REAL INFRASTRUCTURE
                      |
          ┌───────────┴───────────┐
          |                       |
          ▼                       ▼
      REDIS CLUSTER           SENTINEL
        6 NODES               3 NODES
          |                       |
          ▼                       ▼
      SHARDING                FAILOVER
          |                       |
          └───────────┬───────────┘
                      |
                      ▼
               CLIENT INTEGRATION
                      |
                      ▼
                FAILURE TESTING
                      |
                      ▼
                  MONITORING
                      |
                      ▼
                ENGINEERING
```

## Three principles to remember

### 1. Infrastructure must be reproducible.

If your deployment only works once on your laptop, it is not yet a reliable deployment process.

### 2. Failure must be tested, not assumed.

A system is not proven fault-tolerant just because its configuration contains replicas.

### 3. Evidence matters.

A successful experiment needs observable results, logs, metrics and documented conclusions.

---

# 🏆 REDIS LEVEL 03 — MODULE 04

## DISTRIBUTED INFRASTRUCTURE ENGINEERING

**Final achievement target:**

```text
╔════════════════════════════════════╗
║                                    ║
║       REDIS MODULE 04              ║
║                                    ║
║     INFRASTRUCTURE ENGINEER        ║
║                                    ║
║  ✓ SIX-NODE REDIS CLUSTER          ║
║  ✓ THREE-NODE SENTINEL             ║
║  ✓ CLUSTER SHARDING                ║
║  ✓ AUTOMATIC FAILOVER              ║
║  ✓ APPLICATION INTEGRATION         ║
║  ✓ FAILURE INJECTION               ║
║  ✓ RECOVERY ENGINEERING            ║
║  ✓ MONITORING & AUTOMATION         ║
║                                    ║
║      TARGET: 3,500+ LOC            ║
║                                    ║
║       BUILD. TEST. VERIFY.         ║
║                                    ║
╚════════════════════════════════════╝
```

**And remember:** Six containers running is not a Redis Cluster. Three Sentinel processes running is not proof of high availability. We only mark these environments complete after topology validation, controlled failure tests, client reconnection and recovery verification. 😎🔥
