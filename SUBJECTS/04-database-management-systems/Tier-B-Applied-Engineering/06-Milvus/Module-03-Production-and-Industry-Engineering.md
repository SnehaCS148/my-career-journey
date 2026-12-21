# 🦅 MILVUS — MODULE 03
# Production & Industry Engineering

> **The mission:** Learn how to deploy, secure, scale, monitor, maintain, and recover a production-grade Milvus system.
>
> **Level:** Advanced → Industry Engineering  
> **Database:** Milvus 3.x concepts  
> **Primary language:** Python  
> **Infrastructure:** Linux, Docker, Kubernetes  
> **Deployment:** Milvus Standalone and Distributed  
> **Monitoring:** Prometheus and Grafana  
> **Prerequisites:** Milvus Module 01 and Module 02

---

# 🪷 0. Welcome to Production Engineering

My friend, imagine this situation.

You have successfully built an intelligent knowledge retrieval application.

It can:

- Store millions of embeddings.
- Search technical documents.
- Perform dense vector search.
- Perform BM25 full-text search.
- Combine retrieval results.
- Filter documents using metadata.
- Support multiple tenants.
- Generate useful results through an API.

Everything works beautifully on your laptop.

You proudly show your project to your friends.

Then somebody asks:

> What happens if your database server crashes?

You reply:

> I'll restart it. 😎

They ask:

> What if the server's SSD fails?

You:

> ...

They ask:

> What if 10,000 users search simultaneously?

You:

> ...

They ask:

> What if an attacker accesses another customer's private documents?

You:

> ...

They ask:

> What if an upgrade corrupts the database?

You:

> Bhai, chai peete hain. ☕😭

This is exactly why production engineering exists.

A working application is not automatically a production-ready application.

A production system must satisfy several requirements.

| Requirement | What it means |
|---|---|
| Availability | The service should remain accessible. |
| Reliability | Operations should behave consistently. |
| Durability | Committed data should survive failures within the system's guarantees. |
| Scalability | The system should handle increasing workloads. |
| Performance | Requests should complete within acceptable time limits. |
| Security | Unauthorised users must not access protected resources. |
| Observability | Engineers should understand what the system is doing. |
| Recoverability | The system should be restorable after serious failures. |
| Maintainability | Engineers should be able to operate and modify it safely. |
| Cost efficiency | Resources should not be wasted. |

Our goal is to understand every one of these requirements.

---

# 🧭 COMPLETE MODULE ROADMAP

We will study production Milvus engineering through these sections:

| Part | Topic |
|---|---|
| 1 | Production architecture and deployment decisions |
| 2 | Infrastructure fundamentals |
| 3 | Docker and production containers |
| 4 | Kubernetes fundamentals |
| 5 | Deploying Milvus on Kubernetes |
| 6 | Production networking and traffic management |
| 7 | High availability and fault tolerance |
| 8 | Horizontal and vertical scaling |
| 9 | Capacity planning and resource estimation |
| 10 | Storage architecture and durability |
| 11 | Monitoring with Prometheus |
| 12 | Visualisation with Grafana |
| 13 | Logging, tracing and alerting |
| 14 | Production security |
| 15 | Backup and disaster recovery |
| 16 | Version upgrades and migrations |
| 17 | CI/CD and infrastructure automation |
| 18 | Reliability engineering and SRE |
| 19 | Performance and cost optimisation |
| 20 | Incident response and operational runbooks |
| 21 | Production deployment project |
| 22 | Industry engineering scenarios |
| 23 | Interview preparation |
| 24 | Final production-readiness checklist |

Let's begin. 🦚

---

# 🏛️ PART 1 — PRODUCTION ARCHITECTURE

# 1. What Is a Production Environment?

A production environment is the actual environment in which real users depend on your application.

Let's compare three environments.

## 1.1 Development environment

This is where developers build and experiment.

Example:

```text
Developer Laptop
      |
      v
Python Application
      |
      v
Milvus Lite
```

Characteristics:

- Small datasets.
- Experimental configurations.
- Frequent code changes.
- Debugging enabled.
- Limited users.
- Data may be disposable.

## 1.2 Staging environment

Staging is a pre-production environment.

It should resemble production closely enough to test deployment and operational behaviour.

Example:

```text
Staging Application
       |
       v
Staging API
       |
       v
Staging Milvus
       |
       v
Staging Object Storage
```

Why do we need it?

Suppose you change the collection schema.

You should test the migration before applying it to real customer data.

Staging helps identify problems before they affect users.

## 1.3 Production environment

This is where real users and business workloads operate.

```text
                  USERS
                    |
                    v
               LOAD BALANCER
                    |
                    v
              APPLICATION API
                    |
                    v
              MILVUS SERVICE
                    |
          +---------+---------+
          |         |         |
          v         v         v
       QUERY     STREAMING   DATA
       NODES       NODES     NODES
          |         |         |
          +---------+---------+
                    |
                    v
              STORAGE LAYER
          +---------+---------+
          |         |         |
          v         v         v
        OBJECT   METADATA    WAL
        STORAGE   STORE    STORAGE
```

A production environment needs carefully configured infrastructure, access controls, monitoring, backups, and operational procedures.

### Important distinction

A staging environment does not need the same capacity as production.

But it should reproduce the important behaviours that need testing.

For example:

- Authentication.
- TLS.
- Deployment process.
- Schema migration.
- Backup and restoration.
- Network policies.
- Monitoring.
- Application connectivity.

---

# 2. Production Architecture of Milvus

Let's revisit Milvus architecture from an operations perspective.

Milvus uses a storage-compute-separated architecture.

That means processing components and persistent storage have different responsibilities.

## 2.1 What is storage-compute separation?

Imagine a computer.

It has:

- A CPU that performs computation.
- RAM used for working data.
- Storage that retains information.

Now imagine a distributed database where multiple processing machines use shared durable storage.

The processing machines can be replaced or scaled independently of the persistent data layer.

This is the central idea behind storage-compute separation.

```text
             COMPUTE LAYER
     +---------------------------+
     |                           |
     |  Proxy                    |
     |  Streaming Nodes          |
     |  Query Nodes              |
     |  Data Nodes               |
     |  Coordinators             |
     |                           |
     +-------------+-------------+
                   |
                   v
             STORAGE LAYER
     +---------------------------+
     |                           |
     |  Object Storage           |
     |  Metadata Store           |
     |  WAL Storage              |
     |                           |
     +---------------------------+
```

### Why is this useful?

Suppose your Query Nodes fail.

The durable data does not necessarily disappear with them.

A replacement Query Node can recover the required serving data from persistent storage and the system's recovery mechanisms.

This makes compute replacement and horizontal scaling easier.

However, this does not mean every failure is automatically harmless.

Metadata availability, WAL durability, storage availability, and correct recovery procedures remain essential.

## 2.2 The four architectural layers

Current Milvus architecture documentation describes four major layers.

### Layer 1 — Access Layer

The access layer receives client requests.

Its important component is the Proxy.

The Proxy handles tasks such as:

- Receiving requests.
- Validating requests.
- Routing requests.
- Coordinating distributed search execution.
- Combining intermediate results.

A Proxy is generally stateless.

### What does stateless mean?

A stateless component does not depend on its own local persistent application state to serve every request.

For example:

If Proxy A disappears, another available Proxy can serve incoming requests, assuming the routing and supporting services remain healthy.

This is useful because stateless components are easier to replace and scale.

### Layer 2 — Coordinator

The Coordinator manages cluster-level responsibilities.

Think of it as a manager.

It coordinates:

- Cluster topology.
- Resource scheduling.
- Collection operations.
- Timestamp management.
- Query-serving topology.
- Background tasks.

Do not confuse coordination with actual vector computation.

The Coordinator manages the work; worker components perform the relevant processing.

### Layer 3 — Worker Nodes

Current architecture includes important worker roles.

| Component | Responsibility |
|---|---|
| Streaming Node | Handles write-stream processing, growing data and shard-level coordination. |
| Query Node | Serves historical or sealed data search. |
| Data Node | Handles historical-data processing, including compaction and index-building workflows. |

The exact internal responsibilities can evolve between releases.

For production operations, use documentation matching the exact Milvus version being deployed.

### Layer 4 — Storage

Storage contains durable information and recovery-related state.

Important categories:

**Metadata storage**

Stores information such as schemas, collection metadata, and checkpoints.

**Object storage**

Stores durable data and index files.

Examples:

- MinIO.
- Amazon S3.
- Azure Blob Storage.
- Other supported object-storage systems.

**WAL storage**

WAL stands for Write-Ahead Log.

It records operations before the system treats them as committed according to the relevant durability semantics.

Current Milvus 3.x deployments use Woodpecker by default in documented configurations, but storage arrangements are version- and deployment-dependent.

## 2.3 The production architecture diagram

```text
                    CLIENTS
                       |
                       v
               APPLICATION BACKEND
                       |
                       v
                LOAD BALANCER
                       |
                       v
                 PROXY LAYER
                       |
                       v
                COORDINATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
      STREAMING      QUERY        DATA
        NODES        NODES        NODES
          |            |            |
          |            |            |
          +------------+------------+
                       |
                       v
                 STORAGE SERVICES
          +------------+------------+
          |            |            |
          v            v            v
       OBJECT       METADATA       WAL
       STORAGE       STORE       STORAGE
```

### Production engineering lesson

You must understand which component is responsible for the failure you are investigating.

For example:

- Slow search may involve Query Nodes.
- Slow indexing may involve Data Nodes.
- High request-routing load may involve Proxies.
- Metadata failures may involve the metadata store.
- Write durability problems may involve WAL infrastructure.
- Cold-data latency may involve object storage.

Don't restart every component just because one operation is slow. 😭

---

# 3. Choosing a Deployment Mode

Milvus provides different deployment options.

The major choices are:

1. Milvus Lite.
2. Milvus Standalone.
3. Milvus Distributed.

## 3.1 Milvus Lite

Milvus Lite is a lightweight local deployment option.

It is useful for:

- Prototyping.
- Learning.
- Notebooks.
- Local development.
- Edge applications.

Example:

```python
from pymilvus import MilvusClient

client = MilvusClient("./milvus_lite_data")
```

The supplied path is used by the Lite implementation according to its current storage behaviour.

### Limitations

Lite is not a replacement for every distributed production capability.

Do not assume it has the same deployment architecture, operational controls, or scaling characteristics as Distributed Milvus.

## 3.2 Milvus Standalone

Standalone runs Milvus as a single-machine server deployment.

It is suitable when:

- One sufficiently capable machine meets the workload.
- Operational simplicity matters.
- Kubernetes is not required.
- The availability requirements can be met by the chosen infrastructure.

Architecture:

```text
          APPLICATION
               |
               v
          MILVUS SERVER
               |
       +-------+-------+
       |       |       |
       v       v       v
     QUERY   DATA    STREAMING
       |       |       |
       +-------+-------+
               |
               v
            STORAGE
```

The components are bundled into a single-machine deployment.

### Is Standalone suitable for production?

It can be suitable for small-scale production if its capacity and availability characteristics meet the actual business requirements.

But one machine remains a significant failure domain.

A machine outage can make the service unavailable.

## 3.3 Milvus Distributed

Distributed Milvus runs components independently and supports horizontal scaling.

It is suitable for:

- Large datasets.
- High query throughput.
- High ingestion throughput.
- Independent resource allocation.
- Greater availability requirements.
- Large production deployments.

Architecture:

```text
                 LOAD BALANCER
                       |
              +--------+--------+
              |                 |
              v                 v
           PROXY A           PROXY B
              |                 |
              +--------+--------+
                       |
                 COORDINATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
       QUERY         DATA       STREAMING
       NODES         NODES        NODES
          |            |            |
          +------------+------------+
                       |
                       v
                  SHARED STORAGE
```

## 3.4 Deployment decision table

| Requirement | Suitable starting point |
|---|---|
| Learning and experimentation | Lite |
| Local development | Lite |
| Small shared server | Standalone |
| Small-scale production on one machine | Standalone, if availability requirements permit |
| Independent compute scaling | Distributed |
| Large-scale enterprise workload | Distributed |
| Local private retrieval on an edge device | Lite |

### A critical warning

Do not assume you can always convert an existing Standalone deployment into a Distributed deployment through a simple online switch.

Migration procedures and supported paths depend on the exact version and deployment method.

Plan migrations explicitly.

---

# 🖥️ PART 2 — INFRASTRUCTURE FUNDAMENTALS

# 4. What Is Infrastructure?

Infrastructure is the collection of computing resources and services required to run an application.

It includes:

- Machines.
- CPUs.
- RAM.
- Disks.
- Networks.
- Operating systems.
- Containers.
- Storage services.
- Orchestration systems.

Let's understand the important components.

## 4.1 CPU

CPU means Central Processing Unit.

It executes instructions.

Milvus uses CPU resources for tasks such as:

- Vector calculations.
- Index construction.
- Search processing.
- Data transformation.
- Request handling.
- Background operations.

### What happens when CPU is overloaded?

The system may experience:

- Increased latency.
- Reduced throughput.
- Delayed indexing.
- Slower background processing.
- Increased request queues.

### What is a CPU core?

A core is an execution unit inside a processor.

More cores can provide more parallel processing capacity, but actual performance also depends on CPU architecture, memory bandwidth, vector instruction support, and workload characteristics.

## 4.2 RAM

RAM means Random Access Memory.

It is fast working memory.

Milvus may need memory for:

- Loaded vectors.
- Index structures.
- Segment metadata.
- Query execution.
- Caches.
- Temporary buffers.

### Why is memory important?

Suppose your collection contains millions of vectors.

Loading an index may require substantially more memory than the raw vector values alone.

A machine with insufficient memory may experience:

- Memory pressure.
- Out-of-memory errors.
- Slow operations.
- Failed collection loading.
- Process termination.

### What is OOM?

OOM means Out Of Memory.

It occurs when a process or container exceeds its available memory limit or the operating system cannot satisfy memory demand.

## 4.3 Storage

Storage preserves data.

Common storage types include:

**HDD**

Hard Disk Drive.

It uses rotating magnetic disks.

**SSD**

Solid State Drive.

It uses flash memory.

**NVMe SSD**

An SSD using the NVMe interface and protocol, generally designed for high-performance storage access.

**Object Storage**

A service that stores objects, usually addressed using keys within buckets or containers.

Examples include S3-compatible storage.

### Why does storage matter?

Milvus may need storage for:

- Persistent data.
- Index files.
- WAL-related data.
- Metadata persistence.
- Backups.

Do not assume all storage systems have the same latency, throughput, durability, or consistency behaviour.

## 4.4 Network

The network connects system components.

A distributed Milvus deployment depends on network communication between:

- Application services.
- Proxies.
- Worker nodes.
- Metadata services.
- WAL infrastructure.
- Object storage.

Network problems may cause:

- Connection timeouts.
- Slow search.
- Failed writes.
- Service discovery problems.
- Intermittent errors.

### Network latency

Network latency is the time taken for information to travel between two endpoints.

### Bandwidth

Bandwidth describes how much data can be transferred over a communication link per unit of time.

A system may have high bandwidth but still suffer from high latency.

These are different measurements.

---

# 5. Linux Server Preparation

Production Milvus servers commonly run on Linux.

Before installing a database, understand the operating environment.

Useful commands:

### CPU information

```bash
lscpu
```

Shows:

- CPU architecture.
- CPU model.
- Number of cores.
- Threads.
- CPU flags.

### Memory information

```bash
free -h
```

Shows RAM and swap usage.

### Disk information

```bash
lsblk
```

Lists block devices and storage layout.

### Disk usage

```bash
df -h
```

Shows mounted filesystem capacity.

### Network interfaces

```bash
ip addr
```

Shows network interfaces and assigned addresses.

### Listening ports

```bash
ss -tulpn
```

Shows listening network sockets and associated processes where permissions allow.

### Process information

```bash
ps aux
```

Shows running processes.

### System resource monitoring

```bash
top
```

Provides a live overview of process and resource usage.

If installed:

```bash
htop
```

Provides a more interactive resource view.

## 5.1 Why inspect the server first?

Imagine installing Milvus without checking available RAM.

The installation succeeds.

Then you create a large collection.

The collection cannot load because memory is insufficient.

You now have a configuration problem that could have been identified before deployment.

Always inspect infrastructure before choosing the deployment architecture.

---

# 🐳 PART 3 — DOCKER AND CONTAINER OPERATIONS

# 6. What Is Docker?

Docker is a platform for packaging and running applications inside containers.

A container is an isolated execution environment containing an application and its required runtime dependencies.

Imagine this:

You build an application on your laptop.

It works.

You send the source code to another machine.

It fails because:

- Python version differs.
- Libraries differ.
- System packages differ.
- Configuration differs.

Docker helps make the runtime environment more consistent.

## 6.1 Image vs Container

These two words are not interchangeable.

### Docker Image

An image is a packaged template containing the application filesystem and metadata required to create containers.

### Docker Container

A container is a running or stopped instance created from an image.

Analogy:

```text
Docker Image = Recipe
Docker Container = Prepared Dish
```

One image can create multiple containers.

## 6.2 Why containers are useful for Milvus

They provide:

- Consistent packaging.
- Easier deployment.
- Dependency isolation.
- Repeatable startup.
- Easier replacement.
- Version-controlled images.

## 6.3 Inspect Docker

```bash
docker version
```

Check Docker installation.

```bash
docker ps
```

List running containers.

```bash
docker ps -a
```

List all containers.

```bash
docker images
```

List local images.

```bash
docker logs <container>
```

Inspect container logs.

```bash
docker inspect <container>
```

Inspect container configuration.

## 6.4 Persistent Volumes

Here is a dangerous mistake.

You start Milvus inside a container.

You insert valuable data.

Then you delete the container.

If the data was stored only in the container's writable layer, it may be lost when the container is removed.

This is why persistent storage matters.

A persistent volume maps storage outside the container's temporary writable layer.

Conceptually:

```text
          MILVUS CONTAINER
                 |
                 v
           /var/lib/milvus
                 |
                 v
           PERSISTENT VOLUME
                 |
                 v
           HOST / STORAGE
```

### Example Docker volume

```bash
docker volume create milvus_data
```

Inspect:

```bash
docker volume inspect milvus_data
```

### Important

A Docker volume is not automatically a backup.

It provides persistent storage beyond a container's lifecycle.

You still need backups, restoration tests, and an appropriate failure-recovery design.

---

# 7. Docker Compose

Docker Compose allows you to define and operate multiple related containers through a YAML configuration.

YAML is a human-readable configuration format.

Example:

```yaml
services:
  application:
    image: python:3.12
    container_name: knowledge-api
    working_dir: /app
    volumes:
      - ./app:/app
    command: python main.py
```

This is a simple application service, not a complete Milvus production deployment.

### Why use Compose?

Imagine your system requires:

- Milvus.
- Your backend.
- A monitoring service.
- A development dependency.

Compose lets you define related services together.

Commands:

```bash
docker compose up -d
```

Start services in the background.

```bash
docker compose ps
```

Check service status.

```bash
docker compose logs -f
```

Follow logs.

```bash
docker compose down
```

Stop and remove Compose-managed containers and networks.

### Important distinction

`docker compose down` does not mean the same thing as deleting all persistent data.

Volume behaviour depends on the command and configuration.

Never use destructive volume-removal options against production data unless the deletion is intentional and verified.

## 7.1 Production Docker checklist

- [ ] Pin image versions.
- [ ] Avoid untrusted images.
- [ ] Configure persistent volumes.
- [ ] Set CPU and memory limits appropriately.
- [ ] Configure health checks.
- [ ] Keep credentials outside source code.
- [ ] Restrict network exposure.
- [ ] Collect container logs.
- [ ] Monitor disk usage.
- [ ] Test container replacement.
- [ ] Test data restoration.

---

# ☸️ PART 4 — KUBERNETES FUNDAMENTALS

# 8. Why Do We Need Kubernetes?

Suppose your application grows.

You now have:

```text
3 API containers
2 Proxy instances
4 Query Nodes
2 Data Nodes
3 Streaming Nodes
Monitoring services
Storage services
```

Managing everything manually becomes difficult.

You need to:

- Start failed containers.
- Replace unhealthy instances.
- Distribute traffic.
- Scale components.
- Manage configuration.
- Coordinate deployments.
- Connect services.
- Manage persistent storage.

Kubernetes helps automate these operations.

Kubernetes is a container orchestration platform.

### What is orchestration?

Orchestration means automatically coordinating multiple services and resources to achieve a desired system state.

For example:

> Keep three application instances running.

If one crashes, Kubernetes can create another instance.

This is orchestration.

---

# 9. Kubernetes Cluster

A Kubernetes cluster is a group of machines managed by Kubernetes.

It consists of:

1. Control plane.
2. Worker nodes.

## 9.1 Control Plane

The control plane manages the cluster.

Important components include:

### API Server

The main entry point for Kubernetes API requests.

For example:

```bash
kubectl get pods
```

The command communicates with the Kubernetes API Server.

### Scheduler

The scheduler decides which worker node should run a newly scheduled Pod.

### Controller Manager

It runs controllers that continuously reconcile actual cluster state with desired state.

### etcd

etcd is a distributed key-value store used by Kubernetes to persist cluster state.

Important distinction:

Kubernetes etcd and Milvus metadata storage are separate logical systems, even if both use etcd technology.

Do not accidentally treat them as one database.

## 9.2 Worker Nodes

Worker nodes run application workloads.

They contain components such as:

- Kubelet.
- Container runtime.
- Networking components.

### Kubelet

The Kubelet is the node agent.

It communicates with the control plane and ensures assigned Pods are running.

### Container Runtime

The runtime executes containers.

Examples include containerd and CRI-O.

### Node

A node is a machine participating in the Kubernetes cluster.

It may be a physical server or virtual machine.

---

# 10. Pod

A Pod is the smallest deployable unit in Kubernetes.

It contains one or more closely related containers.

Example:

```text
KUBERNETES NODE
      |
      v
    POD
      |
      +--------+
      |        |
      v        v
 Container A  Container B
```

Containers inside a Pod share certain resources, including the Pod's network namespace.

For most application workloads, a Pod contains one primary application container.

### Why not run everything inside one Pod?

Because different services have different scaling and lifecycle requirements.

For example:

- Query Nodes may need more memory.
- Proxies may need more replicas.
- Data Nodes may need additional CPU.

Separate components can be managed independently.

---

# 11. Deployment

A Deployment manages a group of interchangeable Pods for stateless workloads.

Example:

```yaml
apiVersion: apps/v1
kind: Deployment

metadata:
  name: knowledge-api

spec:
  replicas: 3

  selector:
    matchLabels:
      app: knowledge-api

  template:
    metadata:
      labels:
        app: knowledge-api

    spec:
      containers:
        - name: api
          image: example/knowledge-api:1.0.0

          ports:
            - containerPort: 8000
```

Let's understand it.

`replicas: 3`

Kubernetes should maintain three replicas.

`selector`

Identifies the Pods managed by the Deployment.

`template`

Defines how new Pods should be created.

`image`

Specifies the container image.

### What happens if a Pod crashes?

The Deployment controller attempts to maintain the desired replica count.

If only two Pods remain, Kubernetes can create another.

### Important

A Deployment does not automatically guarantee that your application is correct or available.

If all replicas have a broken configuration, Kubernetes may faithfully keep restarting broken applications.

It maintains the desired state, not your application's business correctness.

---

# 12. Service

Pods can be replaced.

Their IP addresses may change.

So how does another application reliably connect to them?

Kubernetes Services provide a stable network abstraction.

Example:

```yaml
apiVersion: v1
kind: Service

metadata:
  name: knowledge-api

spec:
  selector:
    app: knowledge-api

  ports:
    - port: 80
      targetPort: 8000

  type: ClusterIP
```

### ClusterIP

Provides an internal cluster address.

Other cluster workloads can connect to it.

### NodePort

Exposes a service through a port on cluster nodes.

### LoadBalancer

Requests an external load-balancing implementation from the environment, where supported.

### Why use a Service?

Instead of connecting to an individual Pod:

```text
Pod IP: 10.0.0.17
```

Your application connects to:

```text
knowledge-api
```

The Service routes traffic to eligible backend Pods.

---

# 13. ConfigMap and Secret

Applications require configuration.

Example:

```text
MILVUS_URI
MILVUS_COLLECTION
LOG_LEVEL
```

A ConfigMap stores non-sensitive configuration.

A Secret stores sensitive values such as credentials or tokens.

### ConfigMap example

```yaml
apiVersion: v1
kind: ConfigMap

metadata:
  name: knowledge-config

data:
  MILVUS_URI: "http://milvus:19530"
  MILVUS_COLLECTION: "knowledge"
```

### Secret example

```yaml
apiVersion: v1
kind: Secret

metadata:
  name: milvus-credentials

type: Opaque

stringData:
  MILVUS_TOKEN: "replace-with-a-secure-token"
```

This is a demonstration value.

Never commit actual production credentials into Git.

Also remember:

A Kubernetes Secret is not automatically protected against every form of exposure.

Configure encryption at rest, RBAC, access restrictions, and a suitable secrets-management process.

---

# 14. PersistentVolume and PersistentVolumeClaim

Let's understand storage in Kubernetes.

A Pod may need storage that survives Pod replacement.

Kubernetes provides persistent storage abstractions.

### PersistentVolume — PV

A PersistentVolume represents a storage resource available to the cluster.

### PersistentVolumeClaim — PVC

A PersistentVolumeClaim is a request for storage.

Analogy:

```text
PV = Available Storage Room
PVC = Request to Reserve a Room
```

### StorageClass

A StorageClass defines how persistent storage can be provisioned.

For example, a StorageClass may request a particular storage type or provisioner.

### Why is this important for Milvus?

Some dependencies require persistent storage.

Examples may include:

- Metadata services.
- Object storage.
- Other deployment-specific components.

Losing a Pod should not automatically mean losing the persistent data it uses.

---

# 15. StatefulSet

A StatefulSet manages stateful applications.

Unlike ordinary interchangeable Deployment Pods, StatefulSet Pods can have stable identities and associated persistent storage.

This is useful for workloads requiring stable identities or ordered lifecycle management.

However:

**Do not assume every Milvus component should be deployed as a StatefulSet.**

Milvus components and dependencies have different operational requirements.

Use the official Milvus deployment mechanism and its supported Kubernetes resources.

---

# 16. Health Probes

Kubernetes can check whether an application is healthy.

Three important probe types:

## 16.1 Startup Probe

Checks whether the application has completed startup.

Useful when an application needs a long initialisation period.

## 16.2 Liveness Probe

Checks whether the application should be restarted.

Example:

If a process is stuck and cannot recover, a failed liveness probe may trigger a restart.

## 16.3 Readiness Probe

Checks whether the application is ready to receive traffic.

A Pod can be running but not ready.

Example:

```text
Container running: YES
Database connection ready: NO
Pod ready: NO
```

Kubernetes should avoid sending normal Service traffic to an unready Pod.

### Important distinction

A running process is not necessarily a healthy service.

A process can exist while being unable to handle requests.

---

# 17. Requests and Limits

Kubernetes allows resource requests and limits.

### Request

The amount of CPU or memory a container asks Kubernetes to reserve or account for during scheduling.

### Limit

The maximum permitted resource usage under the configured resource-control mechanism.

Example:

```yaml
resources:
  requests:
    cpu: "2"
    memory: "4Gi"

  limits:
    cpu: "4"
    memory: "8Gi"
```

### Why does this matter?

Without resource controls, one workload can consume resources needed by others.

### CPU throttling

When a container reaches its CPU quota, it may be throttled.

This can increase latency.

### Memory limit

If a container exceeds its memory limit, it may be terminated by the system.

This can cause restarts and availability problems.

### Production rule

Do not copy arbitrary CPU and memory values from a tutorial.

Measure the actual workload and size resources accordingly.

---

# 18. Kubernetes Commands You Must Know

Get cluster information:

```bash
kubectl cluster-info
```

List nodes:

```bash
kubectl get nodes
```

List Pods:

```bash
kubectl get pods -A
```

List Services:

```bash
kubectl get services -A
```

List Deployments:

```bash
kubectl get deployments -A
```

Inspect a Pod:

```bash
kubectl describe pod <pod-name>
```

View logs:

```bash
kubectl logs <pod-name>
```

Follow logs:

```bash
kubectl logs -f <pod-name>
```

View previous container logs after a restart:

```bash
kubectl logs <pod-name> --previous
```

Open an interactive shell:

```bash
kubectl exec -it <pod-name> -- /bin/sh
```

View events:

```bash
kubectl get events --sort-by=.metadata.creationTimestamp
```

Check resource usage, when Metrics Server is available:

```bash
kubectl top nodes
```

```bash
kubectl top pods -A
```

### Engineering lesson

Before restarting a failing Pod, inspect:

1. Its events.
2. Its logs.
3. Its resource consumption.
4. Its readiness.
5. Its dependencies.

Otherwise, you may remove the evidence needed to diagnose the failure.

---

# 🚀 PART 5 — DEPLOYING MILVUS ON KUBERNETES

# 19. What Is Milvus Operator?

The Milvus Operator is a Kubernetes operator used to deploy and manage Milvus services.

Let's understand what an Operator means.

An Operator is a Kubernetes extension that encodes application-specific operational knowledge.

Instead of manually creating every component and resource, you define the desired Milvus deployment.

The Operator manages supported deployment operations.

### What is a Custom Resource?

A Custom Resource is a Kubernetes API object introduced through a Custom Resource Definition.

Milvus Operator provides Milvus-specific resources.

For example, a Milvus resource can describe the desired deployment configuration.

Conceptually:

```text
          USER
            |
            v
       MILVUS YAML
            |
            v
     KUBERNETES API
            |
            v
      MILVUS OPERATOR
            |
            v
    REQUIRED KUBERNETES
         RESOURCES
            |
            v
       MILVUS CLUSTER
```

### Why use an Operator?

It helps manage:

- Deployment.
- Component configuration.
- Dependency integration.
- Scaling operations.
- Supported lifecycle operations.

The exact supported operations depend on the Operator release.

---

# 20. Preparing a Kubernetes Environment

Before deployment, you need:

- A Kubernetes cluster.
- `kubectl`.
- A supported Milvus Operator version.
- A compatible Milvus release.
- StorageClass configuration.
- Sufficient compute resources.
- Network connectivity.
- Access to required container images.

Check the cluster:

```bash
kubectl get nodes
```

Check storage classes:

```bash
kubectl get storageclass
```

Check the current context:

```bash
kubectl config current-context
```

Why check the current context?

Because `kubectl` may be connected to a different cluster than you intended.

Imagine applying a production configuration while your terminal points to another environment.

That is not a fun afternoon. 😭

---

# 21. Installing Milvus Operator

A typical Helm-based installation workflow is:

```bash
helm repo add zilliztech-milvus-operator \
  https://zilliztech.github.io/milvus-operator/

helm repo update
```

Then install the Operator using the release instructions matching the chosen Operator version.

The exact chart and namespace configuration should be taken from the official installation guide for that release.

### What is Helm?

Helm is a package manager for Kubernetes applications.

A Helm Chart is a collection of templates and configuration values used to generate Kubernetes resources.

Think of it as a reusable deployment package.

### What is a Helm release?

A release is an installed instance of a chart.

Useful commands:

```bash
helm list -A
```

```bash
helm status <release-name> -n <namespace>
```

```bash
helm get values <release-name> -n <namespace>
```

---

# 22. Defining a Milvus Deployment

A simplified Milvus Custom Resource may resemble:

```yaml
apiVersion: milvus.io/v1beta1
kind: Milvus

metadata:
  name: knowledge-milvus

spec:
  mode: cluster

  components:
    image: milvusdb/milvus:<validated-version>

    proxy:
      replicas: 2

    queryNode:
      replicas: 2

    dataNode:
      replicas: 2
```

This is an illustrative starting shape, not a guaranteed complete deployment manifest.

Actual fields, supported component names, defaults, dependency settings, and resource configuration depend on the Milvus Operator release.

Always validate the manifest against the installed Custom Resource Definition.

### What does `mode: cluster` mean?

It indicates a distributed deployment mode in the relevant Operator configuration.

### What does `replicas` mean?

It describes the desired number of instances for a supported component.

### Why are the image versions important?

Different Milvus versions may have different:

- Configuration structures.
- Architecture components.
- Dependency requirements.
- Supported upgrade paths.
- SDK compatibility.

Never use an unpinned `latest` image for a controlled production deployment.

---

# 23. Verifying the Deployment

After applying the supported manifest:

```bash
kubectl apply -f milvus.yaml
```

Check the Milvus resource:

```bash
kubectl get milvus
```

Check Pods:

```bash
kubectl get pods -n milvus
```

Check Services:

```bash
kubectl get services -n milvus
```

Inspect a problematic Pod:

```bash
kubectl describe pod <pod-name> -n milvus
```

Read logs:

```bash
kubectl logs <pod-name> -n milvus
```

### Deployment verification checklist

- [ ] Milvus resource is accepted.
- [ ] Operator is healthy.
- [ ] Required Pods are scheduled.
- [ ] Containers are ready.
- [ ] Persistent volumes are bound.
- [ ] Dependencies are healthy.
- [ ] Services are created.
- [ ] Network connectivity works.
- [ ] Authentication works.
- [ ] A test collection can be created.
- [ ] Test insertion succeeds.
- [ ] Test search succeeds.

A collection of running Pods does not automatically prove that the database is ready for production traffic.

Perform functional tests.

---

# 🌐 PART 6 — PRODUCTION NETWORKING

# 24. Why Networking Matters

A distributed database is a networked system.

Different components communicate across network boundaries.

A production deployment must control:

- Which services are reachable.
- Which ports are exposed.
- How traffic is routed.
- How encryption is applied.
- How connection failures are handled.

---

# 25. Service Discovery

Service discovery is the process of finding the network address of a service.

Imagine your backend needs to connect to Milvus.

It should not depend on a temporary Pod IP.

Instead, it uses a stable service endpoint.

Example:

```text
milvus-proxy.milvus.svc.cluster.local
```

This is a Kubernetes DNS-style service name.

The actual service name and namespace depend on the deployment.

### Why is service discovery useful?

Pods can be replaced.

IP addresses can change.

Service discovery gives clients a stable way to locate services.

---

# 26. Load Balancing

Load balancing distributes requests across multiple available service instances.

Example:

```text
               CLIENTS
                  |
                  v
             LOAD BALANCER
                  |
         +--------+--------+
         |        |        |
         v        v        v
       API A    API B    API C
```

### Why do we need it?

Without load balancing, one application instance may receive too many requests while others remain underutilised.

A load balancer helps distribute traffic.

### What is a health check?

A health check determines whether an instance should receive traffic.

A load balancer should avoid routing normal traffic to instances that are unhealthy or not ready.

---

# 27. Ingress and Gateway

An Ingress is a Kubernetes API abstraction for HTTP and HTTPS routing.

A Gateway API is a more expressive Kubernetes networking API for managing traffic.

An Ingress controller or Gateway implementation performs the actual routing.

Example:

```text
Internet
   |
   v
Ingress / Gateway
   |
   v
Application Service
   |
   v
API Pods
```

### Should you expose Milvus directly to the public internet?

Generally, avoid exposing database interfaces publicly without a strong reason and a secure access design.

Prefer:

```text
Internet
   |
   v
Authenticated Backend
   |
   v
Private Milvus Network
   |
   v
Milvus
```

Your backend should enforce authentication, authorisation, and application-level access rules.

---

# 28. Connection Pooling

A connection is a communication channel between a client and a server.

Creating a new connection for every request may add unnecessary overhead.

Connection pooling reuses established connections.

Example:

```text
Application Requests
       |
       v
 Connection Pool
       |
  +----+----+
  |    |    |
  v    v    v
 Conn Conn Conn
  A    B    C
       |
       v
     Milvus
```

### Benefits

- Reduced connection-creation overhead.
- More controlled resource usage.
- Better connection reuse.

### Risks

An excessively large connection pool can create too many concurrent requests and increase server pressure.

Configure connection management based on the client SDK, server limits, and measured workload.

---

# 29. Timeouts and Retries

A timeout defines how long a client waits for an operation.

Example:

```text
Search timeout = 5 seconds
```

If the operation does not complete within the configured period, the client stops waiting and reports a timeout.

### Why are timeouts necessary?

Without timeouts, requests can wait indefinitely or occupy resources for too long.

### What is a retry?

A retry is another attempt after an operation fails.

Example:

```text
Request 1 -> Timeout
Request 2 -> Success
```

### Why are retries dangerous?

Imagine 1,000 clients all experience a temporary failure.

All of them immediately retry.

The server receives another burst of requests while already struggling.

This is called a retry storm.

### Exponential backoff

Exponential backoff increases the waiting time between retries.

Example:

```text
Attempt 1: Wait 1 second
Attempt 2: Wait 2 seconds
Attempt 3: Wait 4 seconds
Attempt 4: Wait 8 seconds
```

Add random jitter so many clients do not retry at exactly the same time.

### Important

Retry only operations whose semantics make retrying safe.

Use idempotency and stable identifiers for ingestion workflows.

Do not assume a timed-out write definitely failed.

The server may have processed it even though the client did not receive the response.

---

# 🛡️ PART 7 — HIGH AVAILABILITY AND FAULT TOLERANCE

# 30. What Is High Availability?

High Availability, or HA, means designing a system to remain accessible despite certain failures.

Imagine:

```text
Server A -> Failed
Server B -> Healthy
Server C -> Healthy
```

A highly available design may continue operating using the healthy resources.

But HA is not magic.

It depends on:

- Redundant components.
- Failure detection.
- Traffic routing.
- Persistent storage.
- Recovery procedures.
- Dependency availability.
- Capacity headroom.

---

# 31. Single Point of Failure

A Single Point of Failure, or SPOF, is a component whose failure can make an entire service unavailable.

Example:

```text
Users
  |
  v
One API Server
  |
  v
Milvus
```

If the only API server fails, the application becomes unavailable even if Milvus is healthy.

Another example:

```text
Milvus
  |
  v
One Object Storage Endpoint
```

If that storage dependency becomes unavailable and no suitable redundancy exists, Milvus operations may be affected.

### How to identify SPOFs

Ask:

1. What happens if this machine fails?
2. What happens if this service becomes unavailable?
3. Is there another healthy instance?
4. Can traffic be redirected?
5. Is the underlying data durable?
6. How long does recovery take?

---

# 32. Redundancy

Redundancy means providing additional resources so the system is not dependent on a single instance.

Example:

```text
               LOAD BALANCER
                     |
          +----------+----------+
          |          |          |
          v          v          v
       SERVER A   SERVER B   SERVER C
```

If Server A fails, the others can continue serving requests.

### Important

Redundancy is useful only if the remaining resources can handle the workload.

Three servers with insufficient combined capacity are not a reliable design.

---

# 33. Fault Tolerance

Fault tolerance is the ability to continue operating correctly despite defined failures.

Examples:

- A worker Pod crashes.
- A machine becomes unavailable.
- A network connection breaks.
- An application process restarts.
- A storage endpoint becomes temporarily unavailable.

A fault-tolerant design considers:

1. Failure detection.
2. Isolation.
3. Recovery.
4. Reassignment.
5. Data integrity.
6. Client behaviour.

### Example

A Query Node fails.

A suitable distributed deployment may reassign its serving work to other healthy Query Nodes.

But recovery depends on:

- Available replicas.
- Resource capacity.
- Metadata and storage health.
- The exact failure mode.
- Milvus deployment configuration.

---

# 34. Failure Domains

A failure domain is a group of resources that may fail together.

Examples:

- One process.
- One Pod.
- One machine.
- One availability zone.
- One region.
- One storage provider.

### Why does this matter?

Imagine three replicas.

If all three run on the same physical machine, one machine failure can eliminate all three.

A better design distributes critical replicas across independent failure domains when the platform and deployment support it.

### Kubernetes placement concepts

**Node affinity**

Rules influencing which nodes Pods should run on.

**Pod anti-affinity**

Rules discouraging related Pods from being scheduled together.

**Topology spread constraints**

Rules distributing Pods across topology domains such as nodes or zones.

These features can help reduce correlated failures.

---

# 35. Replication

Replication means maintaining multiple copies or serving instances of relevant data or services.

In production systems, replication may improve availability or query-serving capacity.

However, understand the distinction:

- Query replicas are serving resources.
- Storage replication is a durability or availability mechanism of the underlying storage system.
- Metadata-store clustering protects metadata-service availability.
- WAL durability depends on the configured WAL system.

These are different mechanisms.

Increasing a Milvus Query Node replica count does not automatically create a complete backup of all database data.

---

# 36. Graceful Shutdown

A graceful shutdown allows a process to stop without abruptly abandoning important work.

Imagine shutting down a server.

A poorly designed shutdown might:

- Terminate active requests.
- Interrupt ingestion.
- Leave clients with uncertain outcomes.
- Trigger unnecessary retries.

A graceful shutdown should:

1. Stop accepting new work where appropriate.
2. Allow in-flight requests to finish within a bounded period.
3. Release resources.
4. Flush or preserve state according to component semantics.
5. Exit cleanly.

Kubernetes termination grace periods and application signal handling are important here.

---

# 37. Disaster Scenarios

Let's examine common failures.

| Failure | Possible impact | Engineering response |
|---|---|---|
| API Pod failure | Application request errors | Replace Pod and route traffic to healthy replicas |
| Query Node failure | Reduced search-serving capacity | Reassign serving work and restore capacity |
| Data Node failure | Delayed background processing | Recover worker and inspect task backlog |
| Streaming Node failure | Write-stream disruption | Follow WAL-based recovery and shard reassignment mechanisms |
| Metadata-store outage | Cluster metadata operations affected | Recover metadata service using its supported HA procedure |
| Object-storage outage | Historical data or index access affected | Restore storage connectivity and verify integrity |
| Network partition | Components cannot communicate reliably | Isolate failure domain and restore connectivity |
| Entire region outage | Service unavailable in that region | Activate tested cross-region recovery plan |

### Production lesson

Never write an incident procedure that simply says:

```text
Restart everything.
```

That is not an operational runbook.

You need a diagnosis, recovery sequence, and verification procedure.

---

# 📈 PART 8 — SCALING MILVUS

# 38. What Is Scalability?

Scalability is the ability of a system to handle increased workload by adding or reallocating resources.

Two important approaches:

1. Vertical scaling.
2. Horizontal scaling.

## 38.1 Vertical Scaling

Vertical scaling means increasing resources on an existing machine.

Example:

```text
Before:
8 CPU cores
32 GB RAM

After:
32 CPU cores
128 GB RAM
```

### Advantages

- Simpler architecture.
- Fewer machines to manage.
- May reduce distributed coordination overhead.

### Disadvantages

- Hardware limits.
- Potentially expensive upgrades.
- Large failure domain.
- Downtime may be required depending on the operation.

## 38.2 Horizontal Scaling

Horizontal scaling means adding more machines or instances.

Example:

```text
Before:
Query Node A

After:
Query Node A
Query Node B
Query Node C
```

### Advantages

- More parallel capacity.
- Independent resource allocation.
- Better distribution of workloads.
- Potentially improved resilience.

### Disadvantages

- More operational complexity.
- Network overhead.
- Scheduling complexity.
- Resource coordination.
- More infrastructure to monitor.

---

# 39. Scaling Different Milvus Components

A very important production skill is knowing which component to scale.

Do not scale the entire cluster blindly.

| Problem | Component to investigate |
|---|---|
| High connection or request-routing load | Proxy |
| High search QPS | Query Nodes |
| High ingestion workload | Streaming Nodes and relevant write-path resources |
| Index-building backlog | Data Nodes and index-processing capacity |
| Compaction backlog | Data Nodes and storage capacity |
| Slow object retrieval | Object-storage infrastructure and caching |
| Metadata-service pressure | Metadata-store infrastructure |

This is an investigation map, not an automatic scaling command.

Always confirm the bottleneck first.

## 39.1 Scaling Query Nodes

Imagine search traffic increases.

You can investigate adding Query Node capacity.

Conceptually:

```text
Before:

Query Node A

After:

Query Node A
Query Node B
Query Node C
```

Potential benefits:

- More query-serving resources.
- More parallel execution capacity.
- Better distribution of loaded data, depending on deployment configuration.

### Important

Additional nodes consume resources and may require data loading or redistribution.

Scaling is not instantaneous.

Monitor loading time and memory requirements.

## 39.2 Scaling Data Nodes

Data Nodes handle historical-data processing tasks.

If index building or compaction becomes a bottleneck, additional processing capacity may help.

But more Data Nodes will not automatically fix a slow Query Node.

## 39.3 Scaling Proxy

If incoming requests, connections, or routing work overload the access layer, investigate Proxy capacity.

The application-facing service should also be monitored.

Sometimes the bottleneck is actually the API backend rather than Milvus.

---

# 40. Autoscaling

Autoscaling automatically adjusts resources according to defined conditions.

Kubernetes supports Horizontal Pod Autoscaling.

HPA means Horizontal Pod Autoscaler.

It can change the desired replica count of supported workloads based on metrics.

Example conceptual configuration:

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler

metadata:
  name: knowledge-api-hpa

spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: knowledge-api

  minReplicas: 2
  maxReplicas: 10

  metrics:
    - type: Resource

      resource:
        name: cpu

        target:
          type: Utilization
          averageUtilization: 70
```

This example scales an application Deployment.

It is not a complete Milvus autoscaling configuration.

### What does 70% mean?

The autoscaler uses the configured CPU utilisation target relative to resource requests.

It does not mean the server's total physical CPU must always remain below 70%.

### Why not autoscale everything?

Because not all components respond well to immediate replica changes.

For example:

- Loading large indexes takes time.
- Storage dependencies have their own limits.
- Too many replicas can increase memory consumption.
- Scaling can cause additional scheduling and redistribution work.

Autoscaling policies should reflect the actual behaviour of the workload.

---

# 🧮 PART 9 — CAPACITY PLANNING

# 41. What Is Capacity Planning?

Capacity planning estimates the infrastructure required to support an expected workload.

It answers questions like:

- How much RAM is needed?
- How much storage is required?
- How many Query Nodes?
- How much CPU?
- What network capacity?
- How much growth should be planned?
- How many concurrent requests must be supported?

Capacity planning should happen before production deployment.

---

# 42. Estimate Raw Vector Memory

Suppose:

```text
Number of vectors = 10,000,000
Dimension = 768
Data type = float32
```

A float32 value requires four bytes.

Therefore:

\[
Memory=N\times D\times B
\]

Where:

- \(N\) = number of vectors.
- \(D\) = vector dimension.
- \(B\) = bytes per value.

Substitute:

\[
Memory=10,000,000\times768\times4
\]

\[
Memory=30,720,000,000\ bytes
\]

Approximately:

\[
30.72\ GB
\]

This is raw vector storage in decimal gigabytes.

It is not the total production memory requirement.

## 42.1 Additional memory

Actual memory may also include:

- Index structures.
- Scalar fields.
- Metadata.
- Query buffers.
- Caches.
- Runtime overhead.
- Replicas.
- Temporary processing memory.

Therefore:

\[
TotalMemory \neq RawVectorMemory
\]

You must estimate or benchmark the complete configuration.

---

# 43. Estimate Storage Requirements

Suppose you store:

```text
10 million documents
Average metadata size = 2 KB
Vector size = 768 × 4 bytes
```

Vector storage:

\[
768\times4=3072\ bytes
\]

Approximate metadata storage:

\[
10,000,000\times2048
\]

\[
=20.48\ GB
\]

Approximate raw vector storage:

\[
30.72\ GB
\]

Combined simplified estimate:

\[
20.48+30.72=51.20\ GB
\]

But this excludes:

- Index files.
- WAL data.
- Segment overhead.
- Backup copies.
- Replication overhead.
- Object-storage metadata.
- Temporary data.
- Growth.

### Engineering lesson

Never order a 52 GB disk simply because your basic calculation says 51.2 GB.

Real systems need headroom.

---

# 44. Growth Forecasting

Suppose your system currently stores:

```text
10 million vectors
```

New ingestion adds:

```text
500,000 vectors per month
```

After 12 months:

\[
10,000,000+(500,000\times12)
\]

\[
=16,000,000
\]

You now have 16 million vectors, assuming no deletions or other changes.

### Why forecast?

Because production capacity must support future demand, not only today's data.

Plan for:

- Normal growth.
- Seasonal spikes.
- Large imports.
- Re-indexing.
- Backfills.
- Temporary migration overhead.

---

# 45. Concurrency Planning

Suppose:

```text
Average search requests = 500 per second
Peak requests = 2,000 per second
```

The system must be tested under the expected peak workload.

Average throughput is not enough.

Imagine an online shopping application.

Traffic may increase sharply during a sale.

A system that handles 500 requests per second normally may fail when 2,000 arrive together.

### Measure

- QPS.
- p50 latency.
- p95 latency.
- p99 latency.
- Error rate.
- CPU.
- Memory.
- Network.
- Queue depth where available.

---

# 46. Capacity Headroom

Headroom is unused capacity reserved for unexpected demand or normal workload variation.

Example:

```text
Maximum tested CPU utilisation = 90%
Normal target utilisation = 60%
```

The difference provides room for bursts.

Do not interpret a single utilisation percentage as a universal production rule.

The appropriate headroom depends on:

- Traffic variability.
- Failure requirements.
- Autoscaling delay.
- Workload type.
- Resource contention.
- Cost constraints.

---

# 47. Milvus Sizing Tool

Milvus provides an official sizing tool.

It can help estimate:

- Raw data size.
- Loading memory.
- CPU requirements.
- Storage requirements.
- Node configuration.
- Dependency requirements.

Its estimates are starting points, not guarantees.

Use your own dataset and workload for final validation.

---

# 💾 PART 10 — STORAGE AND DURABILITY

# 48. Why Storage Architecture Matters

A database is not reliable merely because its process is running.

Its persistent data must survive the failures covered by its durability design.

Milvus uses different storage categories for different responsibilities.

Let's understand them carefully.

---

# 49. Object Storage

Object storage stores objects identified by keys.

An object may represent:

- Data files.
- Index files.
- Other persistent database artifacts.

Examples:

- MinIO.
- Amazon S3.
- Azure Blob Storage.
- Other supported object stores.

### What is a bucket?

A bucket is a logical container used to organise objects.

Example:

```text
Bucket: milvus-data

Objects:
  collection-1/segment-1
  collection-1/index-1
  collection-2/segment-4
```

The exact object layout is an implementation detail and may vary.

### Why use object storage?

- Large capacity.
- Durable storage options.
- Separation from compute.
- Easier storage scaling.
- Integration with cloud infrastructure.

### What can go wrong?

- Network interruption.
- Permission errors.
- Expired credentials.
- Storage quota exhaustion.
- Request throttling.
- Regional outage.
- Incorrect lifecycle policies.

A production system must monitor these conditions.

---

# 50. Metadata Storage

Metadata describes the database's structure and operational state.

Examples include:

- Collection schemas.
- Collection metadata.
- Resource information.
- Checkpoints.
- Other coordination state.

Milvus uses etcd in documented deployments for metadata storage and related coordination tasks.

### Why is metadata important?

Imagine the actual vector files still exist in object storage.

But the database cannot access the metadata needed to identify and manage them.

The data may physically exist, yet the database may not be able to serve it correctly.

Therefore, metadata availability and backup planning are critical.

---

# 51. Write-Ahead Log

WAL means Write-Ahead Log.

The fundamental idea:

**Record an operation in the log before treating it as committed according to the system's durability protocol.**

Example:

```text
Client requests insert
        |
        v
Write operation to WAL
        |
        v
Acknowledge according to durability rules
        |
        v
Process data
        |
        v
Persist historical data
```

The exact ordering and acknowledgement semantics depend on the Milvus version and configured WAL implementation.

### Why is WAL useful?

Suppose a worker fails after a write has been recorded durably.

Recovery mechanisms can use the log to reconstruct or resume processing.

### What is Woodpecker?

Woodpecker is a cloud-native WAL implementation used in current Milvus deployment configurations.

Its design can use object storage and metadata services rather than requiring a traditional external message broker in every deployment.

### Important

Do not assume every Milvus version or deployment uses identical WAL infrastructure.

Check the deployed release and configuration.

---

# 52. Storage-Compute Separation and Recovery

Imagine a Query Node crashes.

What happens?

A simplified recovery process may look like:

```text
Query Node Failure
        |
        v
Failure Detected
        |
        v
Serving Resources Reassigned
        |
        v
New Query Node Starts
        |
        v
Required Data Loaded
        |
        v
Search Capacity Restored
```

The system relies on persistent storage and metadata to reconstruct serving state.

### Why does this matter?

Because compute nodes do not need to be treated as the only durable home of the database.

But:

- Object storage must remain available.
- Metadata must remain recoverable.
- WAL state must be protected.
- Recovery procedures must be tested.

---

# 53. Tiered Storage and Memory Mapping

Production deployments may use storage strategies that avoid loading every field or index fully into memory.

### What is tiered storage?

Tiered storage means data can be accessed from different storage tiers with different performance and cost characteristics.

Example:

```text
Hot Data
   |
   v
RAM / Local Cache

Warm Data
   |
   v
Local SSD

Cold Data
   |
   v
Object Storage
```

The actual Milvus implementation and loading strategy depend on version and configuration.

### What is mmap?

Memory mapping allows a process to access file contents through virtual memory mappings.

Instead of explicitly reading an entire file into an application buffer, the operating system manages access to mapped file pages.

### Does mmap make disk access free?

No.

A page that is not resident in RAM may need to be fetched from storage.

That can increase latency.

### Production consideration

Measure both:

- Warm-cache latency.
- Cold-data latency.

Do not evaluate a storage strategy only after repeatedly searching the same small dataset.

---

# 📊 PART 11 — MONITORING WITH PROMETHEUS

# 54. What Is Monitoring?

Monitoring means continuously collecting and inspecting information about system health and behaviour.

Imagine your database becomes slow.

Without monitoring, you know only:

> Search is slow.

With monitoring, you may discover:

```text
Query Node CPU: 98%
Memory usage: 92%
Search p95: 800 ms
Object storage latency: Normal
```

Now you have useful diagnostic information.

---

# 55. What Is Prometheus?

Prometheus is an open-source monitoring and metrics system.

It collects numerical measurements from applications and infrastructure.

These measurements are called metrics.

Example:

```text
milvus_search_requests_total 15000
```

This represents a counter-like metric indicating the total number of recorded search requests, assuming that metric is exposed by the deployed version.

### What is a metric?

A metric is a numerical measurement describing system behaviour.

Examples:

- CPU utilisation.
- Memory usage.
- Request count.
- Request duration.
- Error count.
- Queue length.

---

# 56. Prometheus Architecture

```text
            MILVUS COMPONENTS
                    |
                    v
             METRICS ENDPOINT
                    |
                    v
                PROMETHEUS
                    |
          +---------+---------+
          |                   |
          v                   v
       STORAGE              QUERIES
          |                   |
          +---------+---------+
                    |
                    v
                 GRAFANA
```

### What is scraping?

Scraping means periodically retrieving metrics from an endpoint.

Prometheus commonly uses a pull-based model.

It requests metrics from configured targets.

### What is a scrape target?

A scrape target is an endpoint Prometheus collects metrics from.

Milvus components expose metrics endpoints in documented deployments.

The documented component metrics endpoint commonly uses port 9091, but exact endpoint configuration should be checked for the deployed release.

---

# 57. Important Metric Categories

Exact metric names vary across versions.

Learn the categories first.

## 57.1 Request metrics

Monitor:

- Search requests.
- Query requests.
- Insert requests.
- Delete requests.
- Request failures.

## 57.2 Latency metrics

Monitor:

- Search latency.
- Query latency.
- Insert latency.
- Index-building duration.
- Compaction duration.

## 57.3 Resource metrics

Monitor:

- CPU.
- Memory.
- Disk.
- Network.

## 57.4 Data metrics

Monitor:

- Loaded segments.
- Collection state.
- Index progress.
- Insert volume.
- Delete volume.
- Compaction activity.

## 57.5 Availability metrics

Monitor:

- Component health.
- Pod restarts.
- Dependency availability.
- Connection failures.
- Service readiness.

---

# 58. Prometheus Query Language — PromQL

PromQL is the query language used by Prometheus.

It allows engineers to calculate and analyse metrics.

### Example 1 — Read a metric

```promql
up
```

This shows whether monitored targets are currently reachable according to Prometheus target health.

### Example 2 — Rate of a counter

```promql
rate(http_requests_total[5m])
```

This calculates the per-second average increase of the counter over the last five minutes.

### What does `[5m]` mean?

It selects a five-minute range of samples.

### Example 3 — Error ratio

Conceptually:

```promql
rate(errors_total[5m])
/
rate(requests_total[5m])
```

This calculates an error-to-request ratio if the two metrics have compatible labels and meanings.

In real systems, use the actual exported metric names and aggregate labels carefully.

### Example 4 — CPU utilisation

For a Kubernetes workload, CPU utilisation can be calculated using container CPU usage metrics and resource requests.

The exact query depends on your monitoring stack.

---

# 📈 PART 12 — GRAFANA VISUALISATION

# 59. What Is Grafana?

Grafana is a visualisation and observability platform.

It turns metrics into dashboards.

Prometheus stores and queries time-series metrics.

Grafana presents those measurements in charts and panels.

### What is a dashboard?

A dashboard is a collection of visual panels that show related measurements.

Example:

```text
+-------------------------------------+
|          MILVUS OVERVIEW            |
+------------------+------------------+
| Search QPS       | Error Rate       |
+------------------+------------------+
| p95 Latency      | CPU Usage        |
+------------------+------------------+
| Memory Usage     | Disk Usage       |
+------------------+------------------+
| Query Node Health| Data Node Health |
+------------------+------------------+
```

---

# 60. Designing a Production Dashboard

Create separate dashboard sections.

## Dashboard 1 — Service Health

Panels:

- Milvus component availability.
- API availability.
- Failed requests.
- Pod restarts.
- Dependency health.

## Dashboard 2 — Search Performance

Panels:

- Search QPS.
- Search p50.
- Search p95.
- Search p99.
- Search errors.
- Result counts.

## Dashboard 3 — Ingestion

Panels:

- Insert rate.
- Upsert rate.
- Delete rate.
- Ingestion errors.
- Index-building progress.
- Compaction backlog.

## Dashboard 4 — Infrastructure

Panels:

- CPU usage.
- Memory usage.
- Disk usage.
- Network traffic.
- Container restarts.
- Storage latency.

## Dashboard 5 — Capacity

Panels:

- Vector count.
- Collection count.
- Storage growth.
- Loaded data.
- Replica count.
- Resource headroom.

### Dashboard design principle

A dashboard should answer a question.

For example:

> Is search performance degrading?

If your dashboard contains 100 random charts but cannot answer that question quickly, it needs redesign.

---

# 🚨 PART 13 — LOGGING, TRACING AND ALERTING

# 61. Logging

Logs are records of events generated by applications and infrastructure.

Example:

```text
2026-12-21 10:00:00 INFO Search request received
2026-12-21 10:00:01 INFO Milvus search completed
2026-12-21 10:00:01 INFO Response returned
```

### What should production logs contain?

Useful fields include:

- Timestamp.
- Severity.
- Service name.
- Request ID.
- Trace ID.
- Operation.
- Duration.
- Error category.

### What should logs avoid?

- Passwords.
- Access tokens.
- Private documents.
- Sensitive customer information.
- Unnecessary personal data.

## 61.1 Log Levels

| Level | Meaning |
|---|---|
| DEBUG | Detailed diagnostic information |
| INFO | Normal application events |
| WARNING | Unexpected but recoverable condition |
| ERROR | An operation failed |
| CRITICAL | Severe condition requiring immediate attention |

Do not log every successful vector-search result at DEBUG in a high-volume production system without considering cost and privacy.

---

# 62. Structured Logging

Instead of writing:

```text
Search failed
```

Use structured information:

```json
{
  "timestamp": "2026-12-21T10:00:00Z",
  "level": "ERROR",
  "service": "knowledge-api",
  "operation": "vector_search",
  "request_id": "req-123",
  "error_type": "MilvusTimeout"
}
```

This makes logs easier to filter and analyse.

### What is a correlation ID?

A correlation ID identifies related events belonging to the same logical request or workflow.

For example:

```text
API Request
   |
   v
Embedding Service
   |
   v
Milvus
   |
   v
Response
```

The same request ID can help connect logs across components.

---

# 63. Distributed Tracing

A trace follows a request across multiple services.

Example:

```text
CLIENT
  |
  v
FASTAPI
  |
  v
EMBEDDING MODEL
  |
  v
MILVUS PROXY
  |
  v
QUERY NODE
  |
  v
OBJECT STORAGE
```

A trace contains spans.

A span represents an individual operation or time interval within a trace.

Example:

| Span | Duration |
|---|---:|
| API processing | 5 ms |
| Embedding generation | 35 ms |
| Milvus search | 40 ms |
| Response formatting | 3 ms |

Total:

83 ms, ignoring any overlapping spans or additional tracing overhead.

Now you know where time is being spent.

### OpenTelemetry

OpenTelemetry is a framework for generating, collecting, and exporting telemetry.

Telemetry includes:

- Metrics.
- Logs.
- Traces.

It helps standardise observability across services.

---

# 64. Alerting

An alert is a notification triggered when a defined condition occurs.

Examples:

```text
Search p95 latency exceeds target.
```

```text
Milvus Proxy unavailable.
```

```text
Object storage requests failing.
```

```text
Persistent disk nearly full.
```

### What is alert fatigue?

Alert fatigue occurs when engineers receive too many low-value or noisy alerts.

Eventually, important alerts may be ignored.

A good alert should be:

- Actionable.
- Relevant.
- Clearly described.
- Assigned to an owner.
- Linked to a runbook where possible.

---

# 65. Designing Useful Alerts

| Alert | Example condition |
|---|---|
| Service unavailable | Critical endpoint fails health checks |
| High search latency | p95 exceeds the agreed SLO |
| High error rate | Failure ratio exceeds threshold |
| Memory pressure | Sustained memory pressure or OOM events |
| Disk pressure | Storage approaches safe capacity limit |
| Index backlog | Background processing falls behind expected demand |
| Object storage failure | Repeated storage requests fail |
| Pod crash loop | Repeated container restarts |

The thresholds must be derived from your service objectives.

Do not use arbitrary numbers without understanding normal system behaviour.

---

# 🔐 PART 14 — PRODUCTION SECURITY

# 66. Security Is Not Just a Password

A production vector database may store:

- Internal documentation.
- Customer conversations.
- Personal records.
- Proprietary source code.
- Business documents.
- AI agent memory.

A security failure can expose information through retrieval.

Therefore, security must be designed at multiple layers.

---

# 67. Authentication

Authentication answers:

> Who is making this request?

Milvus supports user authentication.

Example client connection:

```python
from pymilvus import MilvusClient
import os

client = MilvusClient(
    uri=os.environ["MILVUS_URI"],
    token=os.environ["MILVUS_TOKEN"]
)
```

The environment variables should contain secure production configuration.

### Why authenticate?

Without authentication, an exposed database endpoint may allow unauthorised clients to perform operations.

---

# 68. Authorisation

Authorisation answers:

> What operations is this identity allowed to perform?

Example:

```text
Reader
  |
  +-- Search
  +-- Query

Writer
  |
  +-- Search
  +-- Query
  +-- Insert
  +-- Upsert

Administrator
  |
  +-- Manage collections
  +-- Manage users
  +-- Manage permissions
```

Milvus supports role-based permission management.

Use least privilege.

### What is least privilege?

Give each user or service only the permissions required for its work.

For example, a read-only search API should not need permission to drop collections.

---

# 69. TLS

TLS stands for Transport Layer Security.

It encrypts network communication.

Without encryption, transmitted information may be exposed to interception under certain network conditions.

Milvus supports TLS configurations for supported client communication paths.

### One-way TLS

The client verifies the server's certificate.

```text
Client
  |
  | Verifies Server Certificate
  v
Server
```

### Mutual TLS

Both client and server authenticate using certificates.

```text
Client Certificate
        |
        v
    TLS Handshake
        ^
        |
Server Certificate
```

### Why use mutual TLS?

It can provide stronger identity verification for trusted service-to-service communication.

### Important

TLS and user authentication are different.

TLS protects the communication channel.

User authentication verifies the application identity.

A secure deployment may require both.

---

# 70. Network Isolation

Do not expose every internal component publicly.

A sensible architecture is:

```text
                INTERNET
                    |
                    v
             PUBLIC GATEWAY
                    |
                    v
             APPLICATION API
                    |
                    v
              PRIVATE NETWORK
                    |
                    v
                  MILVUS
                    |
                    v
              STORAGE SERVICES
```

### Why?

Internal components do not need to be reachable by every internet user.

Restrict access to:

- Database endpoints.
- Metadata services.
- Object storage.
- WAL infrastructure.
- Monitoring endpoints.
- Administrative interfaces.

Use network policies, firewall rules, and private networking where appropriate.

---

# 71. Secrets Management

A secret is sensitive information such as:

- Password.
- API token.
- Private key.
- Certificate.
- Storage access key.

Never commit secrets to Git.

Example of a bad practice:

```python
MILVUS_TOKEN = "root:super-secret-password"
```

Better:

```python
import os

MILVUS_TOKEN = os.environ["MILVUS_TOKEN"]
```

For production, consider a dedicated secrets manager.

Examples of secrets-management systems include:

- HashiCorp Vault.
- Cloud-provider secrets managers.
- Kubernetes-integrated external secret solutions.

The correct choice depends on your infrastructure.

---

# 72. Encryption at Rest

Encryption at rest protects stored information.

Examples:

- Encrypted disks.
- Object-storage encryption.
- Encrypted backups.
- Managed storage encryption.

### What is a KMS?

KMS means Key Management Service.

It manages cryptographic keys used for encryption and decryption.

### Why does key management matter?

Encryption is only useful if key access is controlled.

A system with encrypted storage but widely exposed decryption keys is not properly protected.

### Production considerations

- Key rotation.
- Key access permissions.
- Backup encryption.
- Recovery key availability.
- Audit logs.
- Separation of duties.

---

# 73. Multi-Tenant Security

This is particularly important for retrieval applications.

Suppose:

```text
Tenant A -> Private Documents A
Tenant B -> Private Documents B
```

A user from Tenant A must never retrieve Tenant B's documents.

### Incorrect design

The browser sends:

```json
{
  "tenant_id": "A",
  "query": "private document"
}
```

The backend blindly trusts the submitted tenant ID.

An attacker changes it to B.

### Correct design

```text
Authenticated Request
        |
        v
Validate Identity
        |
        v
Resolve Tenant from Trusted Context
        |
        v
Build Mandatory Filter
        |
        v
Milvus Search
        |
        v
Validate Result Access
        |
        v
Return Response
```

### Security rule

Never rely solely on a user-supplied Milvus filter for tenant isolation.

The backend must enforce access restrictions.

For sensitive workloads, evaluate whether a shared collection is appropriate or whether stronger isolation is required.

---

# 74. Security Audit Checklist

- [ ] Authentication enabled.
- [ ] RBAC configured.
- [ ] Least privilege applied.
- [ ] TLS configured.
- [ ] Sensitive services are private.
- [ ] Network access restricted.
- [ ] Secrets are not stored in source code.
- [ ] Storage encryption configured.
- [ ] Backup access restricted.
- [ ] Tenant isolation enforced server-side.
- [ ] Logs avoid sensitive data.
- [ ] Administrative operations audited.
- [ ] Certificates and keys have rotation procedures.
- [ ] Dependencies are patched.
- [ ] Security incidents have a response procedure.

---

# 🔄 PART 15 — BACKUP AND DISASTER RECOVERY

# 75. What Is a Backup?

A backup is a recoverable copy of data or system state.

It helps restore a system after:

- Accidental deletion.
- Corruption.
- Infrastructure failure.
- Deployment mistakes.
- Certain security incidents.

### Is a running replica a backup?

No.

A replica is part of the serving or availability architecture.

If an accidental deletion is replicated, the deletion may affect the other copy too.

A backup provides a separate recovery point.

---

# 76. What Should Be Backed Up?

A Milvus recovery plan may need to account for:

- Collection data.
- Index-related information.
- Metadata.
- Object-storage contents.
- WAL-related recovery requirements.
- Configuration.
- Application-side document identity.
- Credentials and encryption-key recovery arrangements.

The exact backup scope depends on the deployment and supported backup mechanism.

Do not assume that copying one container directory is sufficient.

---

# 77. What Is RPO?

RPO stands for Recovery Point Objective.

It defines the maximum acceptable amount of data loss measured in time.

Example:

```text
RPO = 15 minutes
```

This means the business accepts losing no more than approximately 15 minutes of changes under the defined recovery scenario.

It is a business recovery requirement, not automatically a guarantee of the database.

### Example

A system last backed up at:

```text
10:00
```

It fails at:

```text
10:10
```

The recovery point may be within the 15-minute objective, assuming the backup is valid and no other recovery requirements apply.

---

# 78. What Is RTO?

RTO stands for Recovery Time Objective.

It defines the maximum acceptable time to restore service after a disruption.

Example:

```text
RTO = 1 hour
```

The service should be restored within one hour under the defined recovery scenario.

### RPO vs RTO

| RPO | RTO |
|---|---|
| Acceptable data-loss window | Acceptable downtime |
| Focuses on recovery point | Focuses on recovery duration |
| Measured in data recency | Measured in restoration time |

---

# 79. Milvus Backup Tool

Milvus provides a dedicated backup tool with CLI and API workflows.

The backup tool has its own version numbering.

Its compatibility with the Milvus server must be checked.

Current documentation describes Backup 0.6.x workflows, including snapshot backup support for Milvus 3.0.1 and later.

Do not mix configuration examples from different Backup release families.

### Basic conceptual workflow

```text
Source Milvus
      |
      v
Create Backup
      |
      v
Backup Storage
      |
      v
Restore Operation
      |
      v
Target Milvus
      |
      v
Verification
```

### What does the backup tool do?

It can back up and restore supported Milvus data and metadata using its documented workflow.

### Important

The exact procedure depends on:

- Milvus server version.
- Backup tool version.
- Storage configuration.
- Backup type.
- Source and target compatibility.

---

# 80. Example Backup Workflow

The following is a conceptual CLI example using the current Backup 0.6.x family.

Check the exact command syntax and configuration for the installed release before execution.

```bash
milvus-backup create \
  --name production-backup
```

A production configuration must define the source Milvus instance and backup storage.

After creation, inspect the backup destination.

Do not assume that a successful command proves the backup is restorable.

---

# 81. Restore Workflow

A restoration procedure should include:

1. Select a valid backup.
2. Verify the source and target version compatibility.
3. Prepare the target environment.
4. Configure storage access.
5. Execute restoration.
6. Verify collection existence.
7. Verify record counts.
8. Verify representative metadata.
9. Verify search results.
10. Reconnect the application.
11. Perform functional tests.

### Why is verification necessary?

Imagine the restore command completes successfully.

But one collection is missing or a subset of records is not available.

The command's exit status alone is not enough.

You need application-level verification.

---

# 82. Backup Testing

A backup that has never been restored is an unproven recovery mechanism.

Schedule restoration drills.

Example:

```text
Monthly Recovery Drill
       |
       v
Restore Backup
       |
       v
Validate Collections
       |
       v
Validate Record Counts
       |
       v
Run Search Tests
       |
       v
Measure Recovery Time
       |
       v
Document Result
```

Record:

- Backup date.
- Backup size.
- Restore duration.
- Restored collections.
- Validation results.
- Data discrepancies.
- Recovery time.

---

# 83. Disaster Recovery

Disaster Recovery, or DR, is the strategy for restoring services after a major failure.

Examples:

- Entire server failure.
- Storage-region outage.
- Accidental destructive operation.
- Data corruption.
- Ransomware incident.
- Regional infrastructure outage.

### DR architecture

```text
              PRIMARY REGION
                    |
                    v
                MILVUS
                    |
                    v
              BACKUP STORAGE
                    |
                    v
             CROSS-REGION COPY
                    |
                    v
             SECONDARY REGION
                    |
                    v
             RESTORE ENVIRONMENT
                    |
                    v
             APPLICATION RECOVERY
```

### Important

A backup stored only in the same failed region may be unavailable during a regional disaster.

Cross-region recovery must be designed and tested.

---

# 84. Backup vs Replication vs Snapshot

| Concept | Purpose |
|---|---|
| Backup | Recover historical data or state |
| Replication | Maintain additional serving or data copies |
| Snapshot | Capture a point-in-time state according to the supported mechanism |
| Disaster Recovery | Restore service after a major disruption |

These are related but not interchangeable.

---

# 🔧 PART 16 — VERSION UPGRADES AND MIGRATIONS

# 85. Why Do Databases Need Upgrades?

Software evolves.

New releases may include:

- Security fixes.
- Performance improvements.
- Bug fixes.
- New capabilities.
- Architecture changes.
- Dependency updates.

But upgrading a production database is a sensitive operation.

A failed upgrade may interrupt service or require data recovery.

---

# 86. Semantic Versioning

A version may look like:

```text
3.0.7
```

A common versioning pattern is:

```text
MAJOR.MINOR.PATCH
```

Where:

- Major: significant compatibility or architectural changes.
- Minor: feature and compatibility changes.
- Patch: fixes and smaller improvements.

Actual project release policies determine the meaning of version increments.

Do not assume every project follows semantic versioning perfectly.

---

# 87. Upgrade Planning

Before upgrading Milvus:

1. Identify the source version.
2. Identify the target version.
3. Check the supported upgrade path.
4. Check Operator compatibility.
5. Check SDK compatibility.
6. Check storage dependencies.
7. Check WAL compatibility.
8. Back up the system.
9. Test in staging.
10. Test restoration.
11. Define a maintenance window if required.
12. Define rollback or recovery procedures.

### Why check WAL compatibility?

Different versions may support different WAL configurations and migration constraints.

Changing the WAL implementation during an upgrade may not be supported.

---

# 88. Rolling Upgrade

A rolling upgrade replaces components gradually rather than stopping the entire service at once.

Conceptually:

```text
Initial:
Pod A v1
Pod B v1
Pod C v1

Upgrade:

Pod A v2
Pod B v1
Pod C v1

Then:

Pod A v2
Pod B v2
Pod C v1

Finally:

Pod A v2
Pod B v2
Pod C v2
```

### Why use rolling upgrades?

They may reduce downtime when the application and upgrade procedure support mixed-version operation.

### Important

Do not assume every Milvus version transition supports a rolling upgrade.

Some upgrade paths have specific prerequisites.

---

# 89. Blue-Green Deployment

Blue-green deployment uses two environments.

- Blue: Current production.
- Green: New version.

Example:

```text
                 USERS
                   |
                   v
               ROUTER
                /   \
               /     \
              v       v
           BLUE      GREEN
         CURRENT     NEW
```

Initially, users connect to Blue.

You deploy and validate Green.

Once Green is ready, you switch traffic.

### Advantages

- Easier validation before traffic switching.
- Potentially faster rollback.
- Clear separation between versions.

### Challenges

- Infrastructure cost.
- Data synchronisation.
- Schema compatibility.
- Write consistency.
- Migration coordination.

For a database, switching traffic is not enough if the new environment does not contain the correct current data.

---

# 90. Canary Deployment

Canary deployment exposes a new version to a small portion of traffic first.

Example:

```text
95% traffic -> Existing version
5% traffic  -> New version
```

You monitor:

- Error rate.
- Latency.
- Correctness.
- Resource usage.

If the new version behaves correctly, increase traffic gradually.

### Why is canary useful?

It reduces the blast radius of a bad deployment.

### What is blast radius?

Blast radius describes how much of the system or user base is affected by a failure.

---

# 91. Database Rollback Is Not Just Image Downgrade

This is extremely important.

Suppose you upgrade a database.

The new version modifies internal state.

Then you discover a problem.

Can you simply change the container image back?

Not necessarily.

The older version may not understand the modified state.

### Correct recovery mindset

A database rollback may require restoring the pre-upgrade backup and associated metadata and persistent state.

Never assume changing a container image is a safe database downgrade.

The exact procedure must follow the documented upgrade path.

---

# ⚙️ PART 17 — CI/CD AND INFRASTRUCTURE AUTOMATION

# 92. What Is CI/CD?

CI/CD means Continuous Integration and Continuous Delivery or Deployment.

It automates software validation and release processes.

### Continuous Integration

Developers frequently integrate code changes.

Automated checks run to catch problems.

Examples:

- Tests.
- Linting.
- Static analysis.
- Security scanning.
- Build verification.

### Continuous Delivery

Changes are kept in a deployable state.

A release can be deployed through a controlled process.

### Continuous Deployment

Validated changes are automatically deployed according to the pipeline's rules.

---

# 93. CI/CD Pipeline

For our retrieval platform:

```text
Developer Push
      |
      v
GitHub Repository
      |
      v
Automated Tests
      |
      v
Code Quality Checks
      |
      v
Security Scanning
      |
      v
Build Docker Image
      |
      v
Publish Image
      |
      v
Deploy to Staging
      |
      v
Integration Tests
      |
      v
Production Approval
      |
      v
Deploy to Production
      |
      v
Health Verification
```

### Why is this useful?

It makes releases repeatable.

It reduces manual mistakes.

It creates a record of what was deployed.

---

# 94. Example GitHub Actions Pipeline

A simplified application CI workflow:

```yaml
name: Knowledge Platform CI

on:
  push:
    branches:
      - main

  pull_request:

jobs:
  test:

    runs-on: ubuntu-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install Dependencies
        run: |
          pip install -r requirements.txt

      - name: Run Tests
        run: |
          pytest

      - name: Build Docker Image
        run: |
          docker build -t knowledge-api:test .
```

This is an illustrative application pipeline.

A production pipeline should also pin and review third-party actions, manage secrets, scan dependencies and images, and separate build and deployment permissions.

---

# 95. Infrastructure as Code

Infrastructure as Code, or IaC, means defining infrastructure through version-controlled configuration.

Examples:

- Terraform.
- Kubernetes YAML.
- Helm values.
- Cloud infrastructure templates.

### Why use IaC?

Imagine creating 20 production resources manually.

You later need another environment.

Repeating all the steps manually is error-prone.

With IaC, you can define the intended infrastructure and reproduce it.

### Example structure

```text
infrastructure/
│
├── kubernetes/
│   ├── namespace.yaml
│   ├── application.yaml
│   └── network-policy.yaml
│
├── helm/
│   └── milvus-values.yaml
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
└── environments/
    ├── staging/
    └── production/
```

### Important

Do not store production credentials in plain Terraform variables committed to Git.

Use an appropriate secrets-management mechanism.

---

# 96. GitOps

GitOps is an operational approach in which Git repositories hold the desired configuration for infrastructure and applications.

A controller continuously reconciles the deployed environment with the declared configuration.

Conceptually:

```text
          GIT REPOSITORY
                 |
                 v
          DECLARED STATE
                 |
                 v
          GITOPS CONTROLLER
                 |
                 v
           KUBERNETES
                 |
                 v
          ACTUAL DEPLOYMENT
```

If the actual state differs from the declared state, the controller can attempt reconciliation.

### Benefits

- Auditable configuration.
- Reproducible deployments.
- Change history.
- Controlled rollout.
- Easier environment comparison.

---

# 📐 PART 18 — RELIABILITY ENGINEERING AND SRE

# 97. What Is SRE?

SRE stands for Site Reliability Engineering.

It applies software engineering principles to infrastructure operations and service reliability.

An SRE team tries to make systems:

- Reliable.
- Observable.
- Scalable.
- Maintainable.
- Efficient.

Instead of only reacting to incidents, SRE uses measurements and engineering practices to prevent recurring problems.

---

# 98. SLA, SLO and SLI

These three terms are important.

## 98.1 SLI — Service Level Indicator

An SLI is a measurement of service behaviour.

Examples:

- Successful request ratio.
- Search latency.
- Availability.
- Error rate.

## 98.2 SLO — Service Level Objective

An SLO is the target value for an SLI.

Example:

```text
99.9% of valid search requests
should complete successfully
within the defined measurement window.
```

This is an illustrative objective.

## 98.3 SLA — Service Level Agreement

An SLA is a formal agreement about service performance and consequences if the agreement is not met.

It may include availability commitments and service credits.

### Comparison

| Term | Meaning |
|---|---|
| SLI | What you measure |
| SLO | What you aim to achieve |
| SLA | What you formally promise |

---

# 99. Error Budget

An error budget is the amount of unreliability permitted by an SLO.

Suppose the availability target is:

```text
99.9%
```

The permitted unavailability is:

\[
100\%-99.9\%=0.1\%
\]

For a 30-day month:

\[
30\times24\times60=43,200\ minutes
\]

Error budget:

\[
43,200\times0.001=43.2\ minutes
\]

Approximately 43.2 minutes of unavailability.

### Why is this useful?

It helps balance reliability work with release velocity.

If the error budget is being consumed rapidly, the team may need to prioritise reliability improvements.

---

# 100. Incident Management

An incident is an event that significantly affects service availability, performance, security, or correctness.

Examples:

- Search service unavailable.
- Major ingestion failure.
- Data corruption.
- Security breach.
- Severe latency increase.

A good incident process includes:

1. Detection.
2. Triage.
3. Ownership.
4. Mitigation.
5. Recovery.
6. Verification.
7. Communication.
8. Post-incident review.

### What is triage?

Triage means quickly assessing an incident to determine its severity, scope, and immediate priorities.

### What is mitigation?

Mitigation reduces the impact of an incident.

For example, routing traffic away from an unhealthy application instance.

Mitigation does not necessarily solve the root cause.

---

# 101. Post-Incident Review

After an incident, investigate what happened.

A good review asks:

- What happened?
- When did it start?
- Who was affected?
- How was it detected?
- What was the root cause?
- What actions reduced the impact?
- What delayed recovery?
- How can recurrence be prevented?

### What is a blameless postmortem?

A blameless postmortem focuses on system conditions and process improvements rather than simply blaming an individual.

The objective is learning.

---

# 💰 PART 19 — PERFORMANCE AND COST OPTIMISATION

# 102. Why Cost Optimisation Matters

A technically excellent system can still be economically unsustainable.

Suppose your platform uses:

- Large GPU instances.
- High-memory Query Nodes.
- Multiple replicas.
- Large object-storage capacity.
- Expensive network transfer.

If the workload does not require all of these resources, the architecture wastes money.

Production engineering must balance:

\[
Performance + Reliability + Cost
\]

---

# 103. Compute Cost

Compute cost depends on:

- CPU instances.
- Memory.
- GPU usage.
- Number of nodes.
- Operating duration.
- Provider pricing.

### Optimisation techniques

- Right-size CPU and RAM.
- Scale components independently.
- Avoid unnecessary replicas.
- Remove unused environments.
- Review idle workloads.
- Benchmark index configurations.

---

# 104. Storage Cost

Storage cost depends on:

- Data volume.
- Index size.
- Replication.
- Backup retention.
- Storage class.
- Data-transfer charges.

### Optimisation techniques

- Evaluate quantization.
- Review retention policies.
- Remove obsolete data through supported workflows.
- Avoid unnecessary duplicate datasets.
- Choose suitable storage tiers.
- Monitor backup growth.

Never sacrifice required durability merely to reduce storage costs.

---

# 105. Network Cost

Distributed systems transfer information between components.

Network cost may include:

- Inter-zone traffic.
- Inter-region traffic.
- Object-storage requests.
- Data transfer to clients.
- Cross-cloud transfer.

### Optimisation

- Place related services close to one another.
- Avoid unnecessary cross-region communication.
- Return only required metadata.
- Use appropriate batching.
- Reduce redundant data movement.

---

# 106. Resource Groups and Workload Isolation

Different workloads may compete for resources.

Example:

```text
Workload A:
Interactive user search

Workload B:
Large document ingestion

Workload C:
Index building

Workload D:
Background maintenance
```

If all workloads compete without planning, a large ingestion operation may affect interactive search latency.

Workload isolation separates resource usage or scheduling responsibilities.

Milvus supports resource-management mechanisms whose exact availability and configuration depend on the release and deployment.

### Why is isolation useful?

It helps protect latency-sensitive work from resource-intensive background operations.

---

# 107. Cost Optimisation Exercise

Suppose your production system has:

```text
Query Nodes: 8
Data Nodes: 8
Proxies: 6
```

But monitoring shows:

```text
Query CPU: 35%
Data CPU: 20%
Proxy CPU: 15%
```

This may suggest over-provisioning.

However, do not immediately remove nodes.

Check:

- Peak usage.
- Failure capacity.
- Memory utilisation.
- Search latency.
- Ingestion bursts.
- Index backlog.
- Recovery requirements.

Then perform a controlled scaling test.

---

# 🛠️ PART 20 — INCIDENT RESPONSE AND RUNBOOKS

# 108. What Is a Runbook?

A runbook is a documented procedure for diagnosing or responding to a known operational condition.

It tells engineers:

- What to inspect.
- What commands to run.
- What conditions matter.
- What actions are safe.
- When to escalate.
- How to verify recovery.

A runbook should be specific enough that another engineer can follow it.

---

# 109. Runbook: Milvus Search Is Slow

## Symptoms

- Search requests take longer than normal.
- p95 latency increases.
- Users report slow results.

## Step 1 — Confirm the issue

Inspect:

- Search latency.
- Error rate.
- QPS.
- API latency.

Determine whether the issue is global or limited to certain collections or query types.

## Step 2 — Inspect the application

Check:

- Embedding generation latency.
- Request queue.
- Connection pool.
- Client timeouts.
- Retry rate.

Do not assume Milvus is responsible for every slow search.

## Step 3 — Inspect Query Nodes

Check:

- CPU.
- Memory.
- Loaded data.
- Node health.
- Resource pressure.

## Step 4 — Inspect storage

Check:

- Object-storage latency.
- Storage errors.
- Cold-cache behaviour.
- Network connectivity.

## Step 5 — Inspect query configuration

Check:

- Index type.
- Search parameters.
- Top-K.
- Filter selectivity.
- Output fields.

## Step 6 — Mitigate

Possible actions:

- Reduce unnecessary request load.
- Add suitable query capacity.
- Correct an inefficient search configuration.
- Restore unhealthy dependencies.
- Route traffic away from unhealthy application instances.

## Step 7 — Verify

Confirm that:

- p95 latency returns to the agreed target.
- Error rate decreases.
- Search quality remains acceptable.
- Resources are stable.

---

# 110. Runbook: Milvus Pod Is Restarting

## Symptoms

```text
CrashLoopBackOff
```

### What is CrashLoopBackOff?

It is a Kubernetes state indicating that a container repeatedly fails and Kubernetes is delaying subsequent restart attempts.

### Step 1 — Inspect Pod

```bash
kubectl describe pod <pod-name> -n milvus
```

### Step 2 — Inspect current logs

```bash
kubectl logs <pod-name> -n milvus
```

### Step 3 — Inspect previous logs

```bash
kubectl logs <pod-name> --previous -n milvus
```

### Step 4 — Inspect resource usage

```bash
kubectl top pod <pod-name> -n milvus
```

### Step 5 — Inspect events

```bash
kubectl get events -n milvus \
  --sort-by=.metadata.creationTimestamp
```

### Step 6 — Identify the cause

Possible causes:

- OOM.
- Configuration error.
- Dependency unavailable.
- Invalid credentials.
- Persistent-volume problem.
- Startup failure.
- Version incompatibility.

### Step 7 — Correct the cause

Do not repeatedly delete Pods without understanding why they crash.

---

# 111. Runbook: Object Storage Is Unavailable

## Symptoms

- Search errors involving stored data.
- Data-processing errors.
- Storage connection failures.

### Investigation

1. Check object-storage service health.
2. Check network connectivity.
3. Check credentials.
4. Check bucket permissions.
5. Check storage capacity.
6. Inspect storage logs.
7. Verify whether the problem is regional or local.

### Recovery

Restore storage availability or correct access configuration.

Then verify:

- Milvus component health.
- Data accessibility.
- Search correctness.
- Background task recovery.

Do not delete and recreate storage buckets as a troubleshooting shortcut.

That can cause permanent data loss.

---

# 112. Runbook: Disk Is Almost Full

## Step 1 — Inspect usage

```bash
df -h
```

## Step 2 — Identify large directories

```bash
du -sh /path/to/directory/*
```

## Step 3 — Inspect logs

Check whether log files are growing unexpectedly.

## Step 4 — Inspect persistent volumes

```bash
kubectl get pvc -A
```

## Step 5 — Identify the storage consumer

Possible causes:

- Database data.
- WAL-related files.
- Container logs.
- Backups.
- Temporary files.
- Unused artifacts.

## Step 6 — Take safe action

- Expand storage where supported.
- Apply approved retention policies.
- Archive eligible logs.
- Clean only verified temporary data.
- Follow supported database maintenance procedures.

Never manually delete unknown database files.

---

# 113. Runbook: Search Results Are Incorrect

A system may be available and fast but still return incorrect results.

This is a correctness incident.

### Investigate

1. Confirm the correct collection.
2. Confirm the correct embedding model.
3. Check query/document preprocessing.
4. Verify vector dimensions.
5. Check metric compatibility.
6. Check index state.
7. Compare with exact search.
8. Inspect metadata filters.
9. Check tenant restrictions.
10. Validate source documents.

### Important

Performance and correctness are separate dimensions.

A fast wrong answer is not a successful retrieval system.

---

# 114. Operational Change Management

A production change is any modification that can affect a running service.

Examples:

- Increasing replicas.
- Changing an index.
- Changing a schema.
- Upgrading Milvus.
- Modifying TLS.
- Changing storage configuration.
- Rotating credentials.

Before a significant change, record:

1. Purpose.
2. Expected benefit.
3. Risk.
4. Dependencies.
5. Backup status.
6. Validation procedure.
7. Rollback or recovery procedure.
8. Owner.
9. Execution window.

This makes production changes controlled and auditable.

---

# 🏗️ PART 21 — COMPLETE PRODUCTION CAPSTONE

# 115. Project: Production-Grade Intelligent Knowledge Retrieval Platform

Now let's put everything together.

We will design a production-oriented system using:

- FastAPI.
- Milvus Distributed.
- PyMilvus.
- Kubernetes.
- Milvus Operator.
- Object storage.
- Metadata storage.
- WAL infrastructure.
- Prometheus.
- Grafana.
- GitHub Actions.

The purpose is to understand how the entire system fits together.

---

# 116. Business Scenario

Imagine a company that stores technical knowledge for thousands of employees.

Employees search:

- Internal documentation.
- Engineering manuals.
- Programming tutorials.
- Product documentation.
- Operational runbooks.
- Troubleshooting guides.

The platform must:

- Support multiple departments.
- Protect confidential documents.
- Handle millions of vectors.
- Support semantic and keyword retrieval.
- Maintain reasonable search latency.
- Recover after failures.
- Support controlled upgrades.

---

# 117. Architecture

```text
                         USERS
                           |
                           v
                     WEB APPLICATION
                           |
                           v
                    API GATEWAY
                           |
                           v
                     FASTAPI BACKEND
                           |
               +-----------+-----------+
               |           |           |
               v           v           v
           AUTHENTICATION INGESTION  SEARCH
               |           |           |
               |           v           v
               |      DOCUMENT       EMBEDDING
               |      PROCESSOR       MODEL
               |           |           |
               +-----------+-----------+
                           |
                           v
                    MILVUS SERVICE
                           |
             +-------------+-------------+
             |             |             |
             v             v             v
          PROXY        QUERY NODES    STREAMING
             |             |             |
             +-------------+-------------+
                           |
                           v
                       DATA NODES
                           |
                           v
                     STORAGE LAYER
             +-------------+-------------+
             |             |             |
             v             v             v
          OBJECT        METADATA        WAL
          STORAGE        STORE        STORAGE
                           
                           
                  OBSERVABILITY LAYER
             +-------------+-------------+
             |             |             |
             v             v             v
          PROMETHEUS    GRAFANA       LOGS
```

This is a logical architecture diagram.

Actual component placement and communication paths depend on the Milvus release and deployment configuration.

---

# 118. Recommended Repository Structure

```text
milvus-production-platform/
│
├── backend/
│   │
│   ├── app/
│   │   ├── main.py
│   │   ├── config.py
│   │   │
│   │   ├── api/
│   │   │   ├── documents.py
│   │   │   ├── search.py
│   │   │   └── health.py
│   │   │
│   │   ├── services/
│   │   │   ├── embedding.py
│   │   │   ├── ingestion.py
│   │   │   ├── retrieval.py
│   │   │   └── ranking.py
│   │   │
│   │   ├── repositories/
│   │   │   └── milvus_repository.py
│   │   │
│   │   ├── security/
│   │   │   ├── authentication.py
│   │   │   └── tenancy.py
│   │   │
│   │   └── observability/
│   │       ├── logging.py
│   │       └── tracing.py
│   │
│   ├── tests/
│   │   ├── test_search.py
│   │   ├── test_ingestion.py
│   │   ├── test_security.py
│   │   └── test_tenant_isolation.py
│   │
│   ├── requirements.txt
│   └── Dockerfile
│
├── infrastructure/
│   │
│   ├── kubernetes/
│   │   ├── namespace.yaml
│   │   ├── application.yaml
│   │   ├── service.yaml
│   │   ├── ingress.yaml
│   │   └── network-policy.yaml
│   │
│   ├── milvus/
│   │   ├── milvus.yaml
│   │   └── values.yaml
│   │
│   ├── monitoring/
│   │   ├── prometheus.yaml
│   │   ├── grafana.yaml
│   │   └── alerts.yaml
│   │
│   └── storage/
│       └── storage-class.yaml
│
├── docs/
│   ├── architecture.md
│   ├── deployment.md
│   ├── security.md
│   ├── backup-recovery.md
│   ├── monitoring.md
│   └── runbooks/
│       ├── search-latency.md
│       ├── pod-failure.md
│       └── storage-failure.md
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
└── README.md
```

---

# 119. Application Health Endpoints

A production application should expose health-related endpoints.

Three useful concepts:

### Liveness

Is the application process alive?

### Readiness

Can the application currently serve requests?

### Dependency health

Can the application communicate with required dependencies?

Example FastAPI structure:

```python
from fastapi import FastAPI

app = FastAPI()


@app.get("/health/live")
def liveness():
    return {
        "status": "alive"
    }


@app.get("/health/ready")
def readiness():
    # Check application initialisation
    # and required local readiness conditions.

    return {
        "status": "ready"
    }


@app.get("/health/dependencies")
def dependency_health():
    # Perform bounded checks against dependencies.
    # Avoid exposing credentials or internal details.

    return {
        "status": "check_required"
    }
```

This is a structural example.

A real readiness check must perform meaningful validation.

Do not make a slow, expensive vector search part of every liveness probe.

Otherwise, temporary database pressure could cause the application to restart repeatedly.

---

# 120. Production Deployment Sequence

Use this order:

## Phase 1 — Infrastructure

- Prepare Kubernetes.
- Configure storage.
- Configure networking.
- Install required operators.
- Configure access permissions.

## Phase 2 — Database

- Deploy Milvus.
- Configure storage dependencies.
- Configure authentication.
- Configure TLS.
- Verify component health.

## Phase 3 — Application

- Build the backend image.
- Configure environment variables.
- Deploy application Pods.
- Configure Services.
- Configure Gateway or Ingress.

## Phase 4 — Observability

- Deploy Prometheus.
- Configure metric collection.
- Deploy Grafana.
- Configure dashboards.
- Configure alerting.

## Phase 5 — Validation

- Test authentication.
- Test insertion.
- Test search.
- Test filtering.
- Test tenant isolation.
- Test failure handling.
- Test backup and restoration.
- Test performance.

## Phase 6 — Release

- Review security.
- Review capacity.
- Verify backup.
- Confirm recovery procedures.
- Approve deployment.
- Monitor after release.

---

# 121. Production Load Testing

Before launching, test the expected workload.

Suppose:

```text
Dataset: 1 million vectors
Dimension: 768
Concurrent clients: 100
Top-K: 10
Target p95: 100 ms
```

These are example values, not universal requirements.

Test:

- Normal traffic.
- Peak traffic.
- Burst traffic.
- Concurrent ingestion.
- Mixed read/write workloads.
- Cold-cache search.
- Failure conditions.

### What is a stress test?

A stress test pushes a system beyond its expected operating conditions to identify failure behaviour and capacity limits.

### What is a soak test?

A soak test runs a workload for an extended period to reveal issues such as:

- Memory leaks.
- Resource accumulation.
- Gradual performance degradation.
- Storage growth.
- Long-term instability.

### What is a spike test?

A spike test suddenly increases workload to see how the system responds to a burst.

---

# 122. Production Acceptance Tests

The system should pass the following tests before release.

### Functional

- [ ] Create collection.
- [ ] Insert documents.
- [ ] Search vectors.
- [ ] Query metadata.
- [ ] Perform filtered retrieval.
- [ ] Perform hybrid retrieval.
- [ ] Update documents.
- [ ] Delete documents.

### Security

- [ ] Authentication works.
- [ ] Unauthorised access is rejected.
- [ ] Tenant isolation works.
- [ ] TLS is verified.
- [ ] Secrets are protected.

### Reliability

- [ ] Application Pod replacement works.
- [ ] Worker failure is handled according to the design.
- [ ] Dependency recovery is tested.
- [ ] Backup restoration works.
- [ ] Upgrade recovery is documented.

### Performance

- [ ] p50 measured.
- [ ] p95 measured.
- [ ] p99 measured.
- [ ] QPS measured.
- [ ] Recall measured.
- [ ] Peak workload tested.

### Operations

- [ ] Dashboards exist.
- [ ] Alerts are configured.
- [ ] Logs are accessible.
- [ ] Runbooks are documented.
- [ ] Owners are assigned.

---

# 🏭 PART 22 — REAL INDUSTRY ENGINEERING SCENARIOS

# 123. Scenario 1 — E-Commerce Product Retrieval

A shopping platform stores millions of products.

Users search:

> Affordable lightweight laptop for programming.

### Challenges

- Large product catalogue.
- Dense semantic search.
- Exact specifications.
- Image retrieval.
- Price filtering.
- High traffic during sales.

### Architecture

```text
User Query
    |
    v
Embedding Model
    |
    v
Milvus Hybrid Retrieval
    |
    v
Metadata Filtering
    |
    v
Ranking
    |
    v
Product Results
```

### Production concerns

- Query capacity.
- Index selection.
- Cache behaviour.
- Price-filter correctness.
- Product update synchronisation.
- Availability during peak traffic.

---

# 124. Scenario 2 — Enterprise Document Search

A company stores confidential documents.

Different departments have different access permissions.

### Challenges

- Multi-tenancy.
- Fine-grained authorisation.
- Large ingestion volume.
- Document versioning.
- Hybrid retrieval.
- Auditability.

### Critical engineering decision

Do not treat semantic relevance as authorisation.

A document being relevant does not mean the user is allowed to read it.

Enforce access restrictions before returning results.

---

# 125. Scenario 3 — AI Agent Memory

An AI agent stores:

- User preferences.
- Conversation summaries.
- Task history.
- Knowledge records.
- Semantic memories.

Milvus retrieves relevant memories.

### Architecture

```text
User Interaction
       |
       v
Memory Processor
       |
       v
Embedding Model
       |
       v
Milvus
       |
       v
Relevant Memories
       |
       v
Agent Context Builder
       |
       v
LLM
```

### Production concerns

- Memory isolation.
- Deletion semantics.
- Privacy.
- Retention.
- Retrieval quality.
- Embedding model migration.
- Query latency.

Remember:

Milvus retrieves stored information.

It is not itself the language model or the complete memory-management policy.

---

# 126. Scenario 4 — Code Search Platform

Imagine a platform that indexes millions of code snippets.

A developer searches:

> Find functions that parse JSON configuration files.

### Challenges

- Programming language metadata.
- Exact symbol names.
- Semantic code retrieval.
- Repository permissions.
- Frequent updates.
- Large-scale indexing.

### Retrieval design

Combine:

- Dense code embeddings.
- Exact symbol matching.
- Repository filters.
- Language filters.
- Branch and version metadata.

### Production lesson

A technically relevant code snippet must still be checked against the user's repository access permissions.

---

# 127. Scenario 5 — Multimodal Media Search

A media platform stores images and video metadata.

Users search:

> Find videos containing a red car near a bridge.

### Challenges

- Text embeddings.
- Image embeddings.
- Video-frame embeddings.
- Timestamp metadata.
- Large ingestion volume.
- Expensive embedding generation.

### Architecture

```text
Video Upload
     |
     v
Frame Extraction
     |
     v
Embedding Model
     |
     v
Milvus
     |
     v
Multimodal Retrieval
     |
     v
Result Ranking
```

### Production concerns

- GPU cost.
- Ingestion backlog.
- Vector storage.
- Frame-level metadata.
- Search latency.
- Media storage availability.

---

# 128. Scenario 6 — University Knowledge Platform

Imagine a university has millions of educational records.

Students search:

- Data Structures.
- Operating Systems.
- Computer Networks.
- Mathematics.
- Programming tutorials.

### Data structure

```text
document_id
department_id
course_id
semester
title
content
embedding
```

### Retrieval requirements

A CSE student searching for Semester 3 notes should not automatically retrieve unrelated private department records.

Use metadata filtering and backend-enforced authorisation.

### Production challenge

Peak traffic may occur near examinations.

Capacity planning must account for traffic spikes.

---

# 🧠 PART 23 — ADVANCED ENGINEERING EXERCISES

# 129. Exercise 1 — Design for Failure

Your deployment has:

```text
2 Proxy instances
3 Query Nodes
2 Data Nodes
2 Streaming Nodes
```

Questions:

1. What happens if one Proxy fails?
2. What happens if all Query Nodes fail?
3. What happens if object storage is unavailable?
4. What happens if metadata storage fails?
5. What happens if a whole Kubernetes node disappears?
6. Which failure can be handled automatically?
7. Which failure requires manual recovery?

Write a failure matrix.

---

# 130. Exercise 2 — Capacity Estimation

Given:

```text
Vectors = 20 million
Dimension = 768
Data type = float32
Average metadata = 1 KB
```

Calculate:

1. Raw vector memory.
2. Approximate metadata size.
3. Combined raw data estimate.
4. Additional index overhead.
5. Backup capacity.
6. Expected growth over one year.

Do not assume index overhead is a universal percentage.

Measure it for your chosen index and workload.

---

# 131. Exercise 3 — Production Security

Design a system with:

```text
Tenant A
Tenant B
Tenant C
```

Each tenant has private documents.

Requirements:

- Authentication.
- Role-based access.
- Mandatory tenant filtering.
- TLS.
- Secure secret storage.
- Audit logging.

Write a threat model describing how one tenant might attempt to access another tenant's data.

Then explain how your architecture prevents it.

---

# 132. Exercise 4 — Monitoring Dashboard

Design a Grafana dashboard that answers:

1. Is Milvus available?
2. Is search latency increasing?
3. Are queries failing?
4. Is ingestion falling behind?
5. Are Query Nodes overloaded?
6. Is storage healthy?
7. Are collections growing faster than expected?

For each question, identify the metric category required.

---

# 133. Exercise 5 — Disaster Recovery

Your primary region is unavailable.

You have:

- A recent backup.
- A secondary region.
- Application configuration.
- Recovery credentials.

Design the recovery procedure.

Include:

1. Incident declaration.
2. Secondary environment preparation.
3. Storage configuration.
4. Metadata recovery.
5. Data restoration.
6. Milvus startup.
7. Search validation.
8. Application reconnection.
9. Traffic switching.
10. Recovery reporting.

Calculate whether the recovery meets the business RPO and RTO.

---

# 134. Exercise 6 — Production Incident Simulation

Situation:

```text
10:00 — Search latency normal.
10:05 — Search p95 increases.
10:07 — CPU reaches 95%.
10:09 — Users report timeouts.
10:12 — Query Node restarts.
10:15 — Error rate increases.
```

Write an incident response plan.

Include:

- Immediate mitigation.
- Root-cause investigation.
- User communication.
- Recovery verification.
- Prevention actions.

---

# 🎤 PART 24 — ADVANCED INTERVIEW QUESTIONS

## Architecture

**Q1. What is storage-compute separation?**

It is an architecture in which processing components and persistent storage have separate responsibilities and can be scaled or recovered independently.

**Q2. Why is Milvus designed around separate component roles?**

To isolate different workloads, support independent resource allocation, and improve scalability.

**Q3. What is the role of Proxy?**

It receives, validates, routes, and coordinates client-facing operations.

**Q4. What is the role of Query Nodes?**

They serve search and query workloads over the relevant loaded data.

**Q5. What is the role of Data Nodes?**

They handle historical-data processing such as index building and compaction workflows.

**Q6. Why is object storage important?**

It provides persistent storage for large data and index artifacts.

**Q7. Why is metadata storage important?**

It stores structural and operational metadata needed to manage the database.

**Q8. What is WAL?**

Write-Ahead Log, which records operations before they are treated as committed according to the system's durability protocol.

## Infrastructure

**Q9. What is Docker?**

A platform for packaging and running applications in containers.

**Q10. What is the difference between an image and a container?**

An image is the packaged template; a container is an instance created from it.

**Q11. What is Kubernetes?**

A container orchestration platform.

**Q12. What is a Pod?**

The smallest deployable unit in Kubernetes.

**Q13. What is a Deployment?**

A Kubernetes resource that manages interchangeable application Pods.

**Q14. What is a Service?**

A stable network abstraction that routes traffic to selected Pods.

**Q15. What is a PersistentVolumeClaim?**

A request for persistent storage.

**Q16. What is a StatefulSet?**

A Kubernetes workload resource for applications that require stable identities and persistent storage associations.

**Q17. What is a Kubernetes Operator?**

A controller that encodes application-specific operational knowledge and manages custom resources.

## Reliability

**Q18. What is high availability?**

Designing a system to remain accessible despite defined failures.

**Q19. What is a single point of failure?**

A component whose failure can make the service unavailable.

**Q20. What is fault tolerance?**

The ability to continue operating correctly despite specified failures.

**Q21. What is a failure domain?**

A set of resources that may fail together.

**Q22. What is graceful shutdown?**

Stopping a service in a controlled way that allows in-flight operations and resources to be handled safely.

**Q23. Why are backups different from replicas?**

Replicas support serving availability or data redundancy; backups provide separate recovery points.

## Scaling

**Q24. What is vertical scaling?**

Increasing resources on an existing machine.

**Q25. What is horizontal scaling?**

Adding more machines or instances.

**Q26. Why scale Query Nodes?**

To increase suitable search-serving capacity.

**Q27. Why scale Data Nodes?**

To increase appropriate background data-processing capacity.

**Q28. What is autoscaling?**

Automatically changing resources based on configured measurements and policies.

**Q29. Why can excessive scaling be harmful?**

It increases resource costs and may create unnecessary memory, scheduling, and coordination overhead.

## Monitoring

**Q30. What is Prometheus?**

A monitoring system that collects and queries metrics.

**Q31. What is Grafana?**

A visualisation and observability platform used to build dashboards and alerts.

**Q32. What is PromQL?**

The query language used by Prometheus.

**Q33. What is structured logging?**

Recording log events using consistent fields and machine-readable formats.

**Q34. What is distributed tracing?**

Following a request across multiple services using traces and spans.

**Q35. What is OpenTelemetry?**

A framework for generating, collecting, and exporting telemetry.

## Security

**Q36. What is authentication?**

Verifying identity.

**Q37. What is authorisation?**

Determining which actions an identity may perform.

**Q38. What is RBAC?**

Role-Based Access Control.

**Q39. What is TLS?**

Transport Layer Security, which protects network communication.

**Q40. What is encryption at rest?**

Protecting stored data through encryption.

**Q41. Why is tenant filtering not sufficient by itself?**

Because the backend must enforce tenant identity using trusted authentication context.

## Recovery and operations

**Q42. What is RPO?**

Recovery Point Objective: the acceptable data-loss window.

**Q43. What is RTO?**

Recovery Time Objective: the acceptable restoration time.

**Q44. What is disaster recovery?**

The strategy for restoring services after a major disruption.

**Q45. Why must backup restoration be tested?**

Because successful backup creation does not prove that restoration will work.

**Q46. What is a rolling upgrade?**

Gradually replacing system components with a new version.

**Q47. What is a canary deployment?**

Exposing a new release to a small portion of traffic before broader rollout.

**Q48. Why is database rollback difficult?**

Because a newer version may modify persistent state in ways that older versions cannot safely read.

**Q49. What is GitOps?**

An operational approach that uses version-controlled configuration as the declared desired state of infrastructure and applications.

**Q50. What is an operational runbook?**

A documented procedure for diagnosing and resolving a known operational condition.

---

# 📖 PART 25 — COMPLETE PRODUCTION GLOSSARY

| Term | Meaning |
|---|---|
| Production | Environment serving real users |
| Development | Environment used to build and test software |
| Staging | Pre-production validation environment |
| Infrastructure | Computing resources and services |
| CPU | Central Processing Unit |
| RAM | Random Access Memory |
| SSD | Solid State Drive |
| NVMe | Non-Volatile Memory Express |
| Object Storage | Storage system organised around objects |
| Container | Isolated application execution environment |
| Docker Image | Packaged container template |
| Docker Volume | Persistent storage abstraction for containers |
| Docker Compose | Multi-container application definition and management |
| Kubernetes | Container orchestration platform |
| Cluster | Managed group of machines |
| Control Plane | Kubernetes management layer |
| Worker Node | Machine running Kubernetes workloads |
| Pod | Smallest deployable Kubernetes unit |
| Deployment | Kubernetes resource managing interchangeable Pods |
| Service | Stable network abstraction for Pods |
| ConfigMap | Kubernetes non-sensitive configuration resource |
| Secret | Kubernetes resource for sensitive values |
| PV | PersistentVolume |
| PVC | PersistentVolumeClaim |
| StorageClass | Kubernetes storage provisioning definition |
| StatefulSet | Kubernetes stateful workload resource |
| Liveness Probe | Checks whether a process should be restarted |
| Readiness Probe | Checks whether a Pod should receive traffic |
| Startup Probe | Checks application startup |
| HPA | Horizontal Pod Autoscaler |
| Operator | Application-specific Kubernetes controller |
| Helm | Kubernetes package manager |
| Custom Resource | Extended Kubernetes API object |
| Ingress | Kubernetes HTTP/HTTPS routing abstraction |
| Gateway API | Kubernetes traffic-management API |
| Service Discovery | Finding a service's network endpoint |
| Load Balancer | Distributes requests across instances |
| Connection Pool | Reusable collection of connections |
| Timeout | Maximum wait duration for an operation |
| Retry | Another attempt after failure |
| Exponential Backoff | Increasing delay between retry attempts |
| Jitter | Randomised delay to avoid synchronised retries |
| HA | High Availability |
| SPOF | Single Point of Failure |
| Fault Tolerance | Continued correct operation despite defined failures |
| Redundancy | Additional resources for availability |
| Failure Domain | Resources that may fail together |
| Replication | Maintaining additional copies or serving instances |
| Graceful Shutdown | Controlled process termination |
| Vertical Scaling | Increasing resources on one machine |
| Horizontal Scaling | Adding more machines or instances |
| Autoscaling | Automatic resource adjustment |
| Capacity Planning | Estimating future resource requirements |
| Headroom | Reserved unused capacity |
| OOM | Out Of Memory |
| Prometheus | Metrics collection and query system |
| Grafana | Metrics visualisation and dashboards |
| PromQL | Prometheus Query Language |
| Scraping | Periodically collecting metrics |
| Dashboard | Collection of monitoring panels |
| Logging | Recording system events |
| Structured Logging | Machine-readable logs |
| Correlation ID | Identifier connecting related events |
| Distributed Tracing | Following requests across services |
| Span | Individual operation within a trace |
| OpenTelemetry | Telemetry instrumentation framework |
| Alert | Notification triggered by a condition |
| Alert Fatigue | Reduced attention due to excessive alerts |
| Authentication | Identity verification |
| Authorisation | Permission evaluation |
| RBAC | Role-Based Access Control |
| TLS | Transport Layer Security |
| mTLS | Mutual TLS |
| Encryption at Rest | Protection of stored data |
| KMS | Key Management Service |
| RPO | Recovery Point Objective |
| RTO | Recovery Time Objective |
| Backup | Recoverable copy of data or state |
| Snapshot | Point-in-time state capture |
| Disaster Recovery | Service restoration after major failure |
| Runbook | Operational troubleshooting procedure |
| Incident | Event affecting service or data |
| Triage | Initial incident assessment |
| Mitigation | Action reducing incident impact |
| Postmortem | Structured incident review |
| SRE | Site Reliability Engineering |
| SLI | Service Level Indicator |
| SLO | Service Level Objective |
| SLA | Service Level Agreement |
| Error Budget | Permitted unreliability under an SLO |
| CI | Continuous Integration |
| CD | Continuous Delivery or Deployment |
| IaC | Infrastructure as Code |
| GitOps | Git-driven infrastructure reconciliation |
| Rolling Upgrade | Gradual component replacement |
| Blue-Green Deployment | Switching between two deployment environments |
| Canary Deployment | Gradual exposure of a new version |
| Blast Radius | Scope of impact caused by a failure |
| Load Test | Performance test under expected workload |
| Stress Test | Test beyond expected workload |
| Spike Test | Test with sudden traffic increase |
| Soak Test | Long-duration workload test |

---

# 🏆 PART 26 — FINAL MODULE COMPLETION CHECKLIST

This is the complete Module 03 checklist.

Do not mark a topic complete simply because you read its heading.

Mark it complete when you can explain it, apply it, and diagnose a practical problem involving it.

## Production architecture

- [ ] Explain production vs development vs staging.
- [ ] Explain storage-compute separation.
- [ ] Explain the four architectural layers.
- [ ] Explain Proxy responsibilities.
- [ ] Explain Coordinator responsibilities.
- [ ] Explain Streaming Node responsibilities.
- [ ] Explain Query Node responsibilities.
- [ ] Explain Data Node responsibilities.
- [ ] Explain metadata, object and WAL storage.
- [ ] Compare Lite, Standalone and Distributed.

## Infrastructure

- [ ] Understand CPU and RAM requirements.
- [ ] Understand persistent storage.
- [ ] Understand network latency and bandwidth.
- [ ] Inspect Linux server resources.
- [ ] Understand Docker images and containers.
- [ ] Configure persistent volumes.
- [ ] Understand Docker Compose.
- [ ] Inspect container logs.

## Kubernetes

- [ ] Understand cluster architecture.
- [ ] Understand control plane and worker nodes.
- [ ] Understand Pods.
- [ ] Understand Deployments.
- [ ] Understand Services.
- [ ] Understand ConfigMaps and Secrets.
- [ ] Understand PV and PVC.
- [ ] Understand StatefulSets.
- [ ] Understand health probes.
- [ ] Understand resource requests and limits.
- [ ] Use `kubectl` for troubleshooting.
- [ ] Understand Helm.
- [ ] Understand Milvus Operator.

## Deployment and networking

- [ ] Deploy Milvus through a supported mechanism.
- [ ] Verify component health.
- [ ] Understand service discovery.
- [ ] Understand load balancing.
- [ ] Understand Ingress and Gateway.
- [ ] Understand private networking.
- [ ] Understand connection pooling.
- [ ] Configure timeouts.
- [ ] Implement safe retries.

## Reliability and scaling

- [ ] Understand high availability.
- [ ] Identify single points of failure.
- [ ] Understand redundancy.
- [ ] Understand fault tolerance.
- [ ] Understand failure domains.
- [ ] Understand replication.
- [ ] Understand graceful shutdown.
- [ ] Understand vertical scaling.
- [ ] Understand horizontal scaling.
- [ ] Scale appropriate Milvus components.
- [ ] Understand autoscaling.
- [ ] Understand resource headroom.

## Capacity and storage

- [ ] Calculate raw vector memory.
- [ ] Estimate metadata storage.
- [ ] Understand index overhead.
- [ ] Forecast data growth.
- [ ] Plan concurrency capacity.
- [ ] Understand object storage.
- [ ] Understand metadata storage.
- [ ] Understand WAL and Woodpecker.
- [ ] Understand tiered storage.
- [ ] Understand memory mapping.

## Observability

- [ ] Understand Prometheus.
- [ ] Understand metrics.
- [ ] Understand scraping.
- [ ] Understand PromQL.
- [ ] Build a Grafana dashboard.
- [ ] Understand structured logging.
- [ ] Understand correlation IDs.
- [ ] Understand distributed tracing.
- [ ] Understand OpenTelemetry.
- [ ] Configure meaningful alerts.

## Security

- [ ] Configure authentication.
- [ ] Configure RBAC.
- [ ] Understand TLS.
- [ ] Understand mutual TLS.
- [ ] Protect secrets.
- [ ] Understand encryption at rest.
- [ ] Configure network isolation.
- [ ] Enforce tenant isolation.
- [ ] Audit privileged operations.

## Backup and maintenance

- [ ] Understand backup scope.
- [ ] Understand Milvus Backup.
- [ ] Understand RPO.
- [ ] Understand RTO.
- [ ] Restore a backup.
- [ ] Verify restored data.
- [ ] Understand disaster recovery.
- [ ] Understand version compatibility.
- [ ] Plan a database upgrade.
- [ ] Understand rolling upgrades.
- [ ] Understand blue-green deployment.
- [ ] Understand canary deployment.
- [ ] Document recovery procedures.

## SRE and production operations

- [ ] Understand SLA, SLO and SLI.
- [ ] Calculate an error budget.
- [ ] Understand incident triage.
- [ ] Write operational runbooks.
- [ ] Perform incident analysis.
- [ ] Understand postmortems.
- [ ] Implement CI/CD.
- [ ] Understand Infrastructure as Code.
- [ ] Understand GitOps.
- [ ] Perform cost optimisation.
- [ ] Perform production load testing.

## Capstone

- [ ] Design the complete production architecture.
- [ ] Deploy the application.
- [ ] Deploy Milvus using a supported production method.
- [ ] Configure secure connectivity.
- [ ] Implement tenant isolation.
- [ ] Configure monitoring.
- [ ] Configure alerts.
- [ ] Benchmark performance.
- [ ] Test component failure.
- [ ] Create backups.
- [ ] Restore backups.
- [ ] Document disaster recovery.
- [ ] Write operational runbooks.

---

# 🦚 FINAL LESSON — THINK LIKE A PRODUCTION ENGINEER

My friend, remember these differences.

### A beginner says:

"My database is running."

### A production engineer asks:

- Is the database healthy?
- Is it available to the application?
- Are dependencies healthy?
- Are writes durable?
- Is search latency within the SLO?
- Is the system approaching capacity limits?

---

### A beginner says:

"I have three replicas."

### A production engineer asks:

- Are they distributed across failure domains?
- Can the remaining replicas handle the load?
- Is the underlying data durable?
- Can traffic fail over correctly?

---

### A beginner says:

"I created a backup."

### A production engineer asks:

- Can I restore it?
- How long does restoration take?
- How much data can I lose?
- Does it meet the RPO and RTO?
- Have I tested the recovery process?

---

### A beginner says:

"I upgraded the database."

### A production engineer asks:

- Was the upgrade path supported?
- Was the backup verified?
- Were dependencies compatible?
- Was the application tested?
- Was recovery tested?
- Did data correctness remain intact?

---

### A beginner says:

"My vector search is fast."

### A production engineer asks:

- What is p95 latency?
- What is p99 latency?
- What is recall?
- How does the system behave under peak concurrency?
- What happens when a Query Node fails?
- What is the cost per unit of workload?

---

## 🌱 The final principle

Production engineering is not about making a system complicated.

It is about making the system predictable when things go wrong.

Servers will fail.

Networks will have problems.

Storage will become unavailable.

Deployments will introduce bugs.

Traffic will grow.

Users will make unexpected requests.

Your job is not to pretend these things will never happen.

Your job is to design a system that can detect, withstand, recover from, and learn from them.

**That is the difference between someone who can run a database and someone who can engineer a dependable database service.** 🪷

---

# 🎓 COMPLETE MILVUS LEARNING PATH

| Module | Name | Focus |
|---|---|---|
| Module 01 | Foundations & Architecture | Understand the technology and its internal design |
| Module 02 | Applied & Advanced Engineering | Build and optimise retrieval systems |
| Module 03 | Production & Industry Engineering | Deploy, secure, scale, monitor and recover systems |

## Final Milvus achievement

By completing all three modules and their practical projects, you should be able to:

1. Explain Milvus architecture.
2. Design vector collections.
3. Select and tune vector indexes.
4. Build dense and hybrid retrieval systems.
5. Integrate Milvus with Python applications.
6. Design tenant-aware data access.
7. Deploy Milvus in supported environments.
8. Operate a Kubernetes-based deployment.
9. Monitor system health and performance.
10. Plan capacity and infrastructure.
11. Secure database communication and access.
12. Back up and restore data.
13. Plan upgrades and migrations.
14. Troubleshoot production incidents.
15. Design a production-oriented retrieval architecture.

**Milvus learning path: COMPLETE.** 🦅🪷

But remember: reading the documentation builds understanding; running the labs builds engineering ability; operating the capstone builds confidence.
