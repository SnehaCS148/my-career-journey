# Module 46 — Advanced Cloud Infrastructure, Container Orchestration, Distributed Deployment & Infrastructure Automation ☁️🚀

> **Learn how to deploy, operate, scale, automate and maintain large-scale software systems across cloud infrastructure.** 🌍

| Attribute | Details |
|---|---|
| Stage | VII — Advanced Concepts |
| Module | 46 |
| Difficulty | Advanced |
| Primary Language | C++20 for systems concepts |
| Infrastructure Languages | YAML, Bash, Python |
| Platforms | Linux, Docker, Kubernetes, Cloud Platforms |
| Architecture | Cloud-Native and Distributed Systems |
| Prerequisites | Linux, Networking, Operating Systems, Distributed Systems and Reliability Engineering |
| Main Focus | Cloud Infrastructure, Containers, Orchestration, Deployment and Automation |

---

# 0. Welcome to the Cloud Engineering Laboratory ☁️

Imagine you've developed an application on your laptop. 💻

It works perfectly when you run it locally. 🥹

You show it to your friends, and they love it. ❤️

Then suddenly, 10,000 people start using it. 😭

Your laptop cannot handle all those requests, your application becomes slow and your database starts struggling. 🔥

Now you have a serious engineering problem. 🚧

**How do you move your application from one laptop to an infrastructure capable of serving thousands or millions of users?** 🌍

That is the central question of cloud engineering. 🧠

## 0.1 From One Laptop to Global Infrastructure 🌐

Let's visualise the evolution of an application. 🚀

```text
LEVEL 1 — LOCAL DEVELOPMENT
         
       YOUR LAPTOP
           |
           v
       APPLICATION


LEVEL 2 — SINGLE SERVER

         INTERNET
            |
            v
        SERVER A
            |
            v
       APPLICATION


LEVEL 3 — DISTRIBUTED DEPLOYMENT

          INTERNET
              |
              v
        LOAD BALANCER
              |
       +------+------+
       |             |
       v             v
    SERVER A      SERVER B
       |             |
       +------+------+
              |
              v
          DATABASE


LEVEL 4 — CLOUD-NATIVE INFRASTRUCTURE

             USERS
               |
               v
         GLOBAL ROUTING
               |
               v
          LOAD BALANCER
               |
               v
       CONTAINER ORCHESTRATOR
               |
       +-------+-------+
       |       |       |
       v       v       v
     NODE A  NODE B  NODE C
       |       |       |
       v       v       v
    CONTAINERS AND SERVICES
               |
               v
       DISTRIBUTED STORAGE
               |
               v
       MONITORING AND BACKUP
```

The application is no longer tied to one machine. 🌍

It operates using a collection of infrastructure components that cooperate to provide a service. 🤝

## 0.2 What You Will Learn 🎯

By completing this module, you should understand:

1. Cloud computing fundamentals. ☁️
2. Infrastructure as a Service, Platform as a Service and Software as a Service. 🧩
3. Virtualisation and virtual machines. 💻
4. Containers and container runtimes. 📦
5. Docker images, containers, volumes and networks. 🐳
6. Container networking and storage. 🌐
7. Container orchestration. 🎼
8. Kubernetes architecture. ☸️
9. Pods, Deployments, Services and ConfigMaps. ⚙️
10. Kubernetes scheduling and scaling. 📈
11. Service discovery and load balancing. 🔍
12. CI/CD pipelines. 🚀
13. Blue-green and canary deployments. 🔄
14. Infrastructure as Code. 🏗️
15. Terraform and declarative infrastructure. 📜
16. Configuration management. 🔧
17. Secrets and infrastructure security. 🔐
18. Cloud networking and storage. 🌐
19. Observability and monitoring. 📊
20. Production deployment and rollback strategies. 🛡️

---

# 1. Understanding Cloud Computing ☁️

## 1.1 What Is Cloud Computing?

Imagine you need a powerful computer for your project. 💻

You have two choices. 🤔

**Option A:** Purchase a powerful physical server, install everything and maintain it yourself. 🖥️

**Option B:** Rent computing resources from a cloud provider through the internet. 🌐

Cloud computing allows you to access computing resources such as servers, storage, networking and managed services over a network, commonly the internet. ☁️

Instead of purchasing every physical machine, you can provision resources when needed. 🚀

## 1.2 The Restaurant Analogy 🍕

Imagine opening a restaurant. 🍽️

You need:

- A building. 🏢
- Electricity. ⚡
- Water. 🚰
- Kitchen equipment. 🍳
- Chefs. 👨‍🍳
- A food delivery system. 🛵

You could own and maintain everything, or rent a ready-to-use facility with some services already managed. 🤝

Cloud computing follows a similar idea. 🧠

You obtain infrastructure and services without necessarily owning the underlying physical hardware. ☁️

## 1.3 What Can You Rent from the Cloud?

| Resource | Purpose |
|---|---|
| Virtual Machines | Run operating systems and applications |
| Object Storage | Store files and large objects |
| Block Storage | Provide virtual storage volumes |
| Databases | Store and retrieve structured information |
| Networking | Connect infrastructure components |
| Load Balancers | Distribute incoming requests |
| Managed Kubernetes | Operate container clusters |
| Monitoring | Observe infrastructure and applications |
| Serverless Functions | Execute code in managed environments |

## 1.4 Cloud Computing Characteristics

Important characteristics include:

- On-demand resource provisioning. ⚡
- Network-based access. 🌐
- Resource pooling. 🤝
- Elasticity. 📈
- Measured service and usage-based billing in many offerings. 💳

Cloud does not automatically mean unlimited computing power. ⚠️

Resources still have capacity limits, costs, quotas and failure conditions. 🧠

---

# 2. Cloud Service Models 🧩

Cloud services are commonly grouped into three major service models. 🧠

## 2.1 Infrastructure as a Service — IaaS

IaaS provides fundamental computing infrastructure such as virtual machines, storage and networking. 🖥️

Imagine renting an empty apartment. 🏠

You receive the building and basic facilities, but you are responsible for arranging much of the interior. 🛠️

With IaaS, you generally manage:

- Operating system configuration. 🐧
- Application installation. 📦
- Runtime environments. ⚙️
- Application data. 💾
- Many security and maintenance responsibilities. 🔐

The provider manages the underlying physical infrastructure and virtualisation layer according to the service agreement. ☁️

## 2.2 Platform as a Service — PaaS

PaaS provides a managed application platform so developers can focus more on application code. 🚀

Imagine renting a fully equipped kitchen rather than building one yourself. 🍳

You provide the recipe, while the platform manages much of the environment needed to prepare the food. 🧑‍🍳

Examples of managed platform features include:

- Application runtimes. ⚙️
- Deployment workflows. 🚀
- Managed databases. 💾
- Scaling mechanisms. 📈
- Application logs. 📜

The exact responsibilities vary by provider and product. 📌

## 2.3 Software as a Service — SaaS

SaaS provides complete applications through a network. 🌐

Examples include email platforms, online document editors and project-management applications. 📝

You generally use the application instead of managing its servers and operating system. 😎

## 2.4 Comparison

| Responsibility | IaaS | PaaS | SaaS |
|---|---|---|---|
| Physical infrastructure | Provider | Provider | Provider |
| Virtualisation | Provider | Provider | Provider |
| Operating system | Customer in typical VM model | Provider | Provider |
| Application runtime | Customer | Provider | Provider |
| Application code | Customer | Customer | Provider |
| Application usage | Customer | Customer | Customer |

This is a simplified responsibility model because actual service boundaries vary. 📌

## 2.5 Quick Memory Trick 🧠

```text
IaaS = RENT THE MACHINE
PaaS = RENT THE PLATFORM
SaaS = USE THE SOFTWARE
```

---

# 3. Cloud Deployment Models 🌍

Cloud infrastructure can also be classified according to how it is deployed and accessed. 🧠

## 3.1 Public Cloud

Infrastructure is provided by a cloud provider and made available to multiple customers through isolated accounts or environments. ☁️

Examples of major public cloud providers include:

- Amazon Web Services. 🌐
- Microsoft Azure. 🌐
- Google Cloud. 🌐

## 3.2 Private Cloud

A private cloud environment is dedicated to one organisation. 🏢

It may be operated internally or by an external provider. 🤝

## 3.3 Hybrid Cloud

A hybrid cloud combines distinct infrastructure environments, commonly private and public cloud environments, with mechanisms for integration and workload movement. 🔗

```text
          HYBRID CLOUD
                |
       +--------+--------+
       |                 |
       v                 v
   PRIVATE CLOUD     PUBLIC CLOUD
       |                 |
       +--------+--------+
                |
                v
        CONNECTED SERVICES
```

## 3.4 Multi-Cloud

A multi-cloud architecture uses services from multiple cloud providers. 🌍

For example, an organisation may use one provider for compute and another for analytics. 📊

Multi-cloud can provide flexibility, but it also increases operational complexity. ⚠️

---

# 4. Virtualisation — One Physical Machine, Multiple Virtual Machines 💻

Before containers, we need to understand virtualisation. 🧠

Imagine one large apartment building containing several independent apartments. 🏢

Each apartment has its own occupants and private space, even though everyone shares the same building. 🏠

Virtualisation creates multiple virtual computing environments on physical hardware. ⚙️

## 4.1 What Is a Virtual Machine?

A Virtual Machine (VM) is a software-defined computer that provides virtualised hardware resources to a guest operating system. 💻

A VM can have:

- Virtual CPU. 🧠
- Virtual RAM. 💾
- Virtual disk. 💽
- Virtual network interface. 🌐
- Guest operating system. 🐧

## 4.2 Virtualisation Architecture

```text
             APPLICATION A
                  |
             GUEST OS A
                  |
              VIRTUAL VM A


             APPLICATION B
                  |
             GUEST OS B
                  |
              VIRTUAL VM B

       +------------------------+
       |       HYPERVISOR       |
       +------------------------+
       |     PHYSICAL CPU       |
       |     PHYSICAL RAM       |
       |     PHYSICAL STORAGE   |
       |     PHYSICAL NETWORK   |
       +------------------------+
```

## 4.3 What Is a Hypervisor?

A hypervisor is software or firmware responsible for creating and managing virtual machines. ⚙️

### Type 1 Hypervisor

Runs directly on the physical hardware. 🖥️

It is commonly called a bare-metal hypervisor. 🛡️

### Type 2 Hypervisor

Runs as an application on top of a host operating system. 💻

## 4.4 Virtual Machine Advantages

- Strong separation between guest operating systems. 🔒
- Ability to run different operating systems on one physical host. 🐧
- Useful isolation boundaries. 🛡️
- Convenient infrastructure provisioning. 🚀

## 4.5 Virtual Machine Limitations

- Each VM typically needs its own guest OS. 📦
- Memory overhead can be significant. 💾
- Booting may take longer than starting a lightweight container. ⏳
- Managing many VMs can become operationally complex. 🚧

---

# 5. Containers — Lightweight Application Environments 📦

Now imagine you have multiple applications that need separate environments. 🧠

Instead of giving every application an entire apartment, you provide each one with an isolated room inside a shared building. 🏢

That is the basic intuition behind containers. 📦

## 5.1 What Is a Container?

A container is an isolated process or group of processes running using operating-system facilities such as namespaces and control groups. 🐧

Containers commonly share the host operating-system kernel. ⚙️

Unlike a traditional VM, a normal Linux container does not need to boot its own independent guest kernel. 🧠

## 5.2 Container Architecture

```text
       CONTAINER A       CONTAINER B
      +------------+    +------------+
      | App A      |    | App B      |
      | Libraries  |    | Libraries  |
      | Runtime    |    | Runtime    |
      +------------+    +------------+
             |                |
             +--------+-------+
                      |
                CONTAINER RUNTIME
                      |
                 HOST KERNEL
                      |
                PHYSICAL HARDWARE
```

## 5.3 Why Are Containers Useful?

- Consistent development environments. 🧩
- Faster application startup in many workloads. ⚡
- Resource isolation. 🔒
- Easier packaging and distribution. 📦
- Repeatable deployment. 🚀
- Efficient application scaling. 📈

## 5.4 Container vs Virtual Machine

| Feature | Virtual Machine | Container |
|---|---|---|
| Operating system | Guest OS per VM | Shares host kernel in ordinary containers |
| Isolation | Virtual hardware and OS boundary | OS-level isolation mechanisms |
| Startup | Usually heavier | Often lighter |
| Resource overhead | Generally higher | Generally lower |
| Kernel | Guest kernel | Host kernel |
| Typical use | Full OS environments | Application packaging and execution |

Containers are not automatically as strongly isolated as separate VMs. ⚠️

Their security depends on kernel configuration, runtime configuration, privileges and other controls. 🔐

---

# 6. Linux Namespaces — Separating What Processes Can See 🧩

Linux namespaces are kernel mechanisms that isolate certain system resources between groups of processes. 🐧

Imagine two people using the same building but seeing different room numbers and separate workspaces. 🏢

They share the building while experiencing different views of selected resources. 🧠

## 6.1 Important Namespace Types

| Namespace | What It Isolates |
|---|---|
| PID | Process ID view |
| NET | Network interfaces and networking stack |
| MNT | Mount points |
| UTS | Hostname and domain name |
| IPC | System V IPC and POSIX message queues |
| USER | User and group ID mappings |
| CGROUP | Cgroup namespace view |
| TIME | Certain system clock views |

## 6.2 PID Namespace

A PID namespace gives processes an isolated process-ID view. 🔢

A process may see itself as PID 1 inside a container while having a different process ID in the host namespace. 🧠

## 6.3 Network Namespace

A network namespace provides a separate networking environment. 🌐

It can have its own:

- Network interfaces. 🔌
- Routing tables. 🧭
- Firewall rules. 🔐
- Network sockets. 📡

## 6.4 Mount Namespace

A mount namespace provides an isolated view of mount points. 📁

This helps containers use separate filesystem views. 💾

## 6.5 Practical Linux Commands

```bash
lsns
```

Displays namespace information. 🔍

```bash
unshare --fork --pid --mount-proc bash
```

Creates a process in a new PID namespace, subject to permissions and system configuration. 🧪

Namespaces provide isolation, but they are not a complete security boundary by themselves. ⚠️

---

# 7. Control Groups — Managing Resource Consumption ⚙️

Imagine a school has a fixed electricity budget. ⚡

One classroom should not consume all available electricity and leave nothing for the others. 😭

Linux Control Groups, commonly called cgroups, organise processes into groups and allow resource accounting and control. 🧠

## 7.1 What Can Cgroups Control?

Depending on the controller and configuration:

- CPU usage. 🧠
- Memory usage. 💾
- I/O bandwidth and activity. 💽
- Process counts. 👥

## 7.2 Cgroups and Containers

Namespaces help control what processes can see. 👀

Cgroups help control and account for how much resources processes consume. 📊

Remember:

```text
NAMESPACES = RESOURCE VISIBILITY AND ISOLATION
CGROUPS    = RESOURCE ACCOUNTING AND CONTROL
```

## 7.3 Cgroup Versions

Linux supports cgroup v1 and the unified cgroup v2 hierarchy. 🐧

Modern systems commonly use cgroup v2, although actual deployment environments vary. 📌

---

# 8. Container Images and Container Runtimes 🐳

## 8.1 What Is a Container Image?

A container image is an immutable-style packaged filesystem and configuration description used to create containers. 📦

It normally includes:

- Application files. 📁
- Required libraries. 🧩
- Runtime dependencies. ⚙️
- Default startup configuration. 🚀

An image is not the same thing as a running container. 🧠

## 8.2 Image vs Container

Imagine a cake recipe and the actual cake. 🎂

The recipe describes how to prepare the cake, while the cake is the result of following the recipe. 😭

Similarly:

```text
IMAGE = PACKAGED APPLICATION BLUEPRINT
CONTAINER = RUNNING INSTANCE CREATED FROM IMAGE
```

## 8.3 Container Runtime

A container runtime is responsible for managing container execution. ⚙️

Examples of technologies in the container ecosystem include:

- containerd. 🐳
- CRI-O. 🧩
- runc. ⚙️

## 8.4 Runtime Architecture

```text
             KUBERNETES
                 |
                 v
           KUBELET / CRI
                 |
                 v
          CONTAINERD / CRI-O
                 |
                 v
               RUNC
                 |
                 v
           LINUX KERNEL
                 |
                 v
              PROCESS
```

This is a simplified representation of a common Linux container execution path. 📌

---

# 9. Docker Fundamentals 🐳

Docker is a widely used platform and ecosystem for building, distributing and running containers. 📦

## 9.1 Install and Verify Docker

On a supported Linux distribution, install Docker Engine using the official instructions for that distribution. 🐧

Verify installation:

```bash
docker --version
```

Check Docker information:

```bash
docker info
```

## 9.2 Download an Image

```bash
docker pull nginx
```

This downloads an NGINX image from the configured registry. 🌐

## 9.3 List Images

```bash
docker images
```

## 9.4 Run a Container

```bash
docker run -d -p 8080:80 --name web nginx
```

Let's understand the command. 🧠

| Part | Meaning |
|---|---|
| `docker run` | Create and start a container |
| `-d` | Run in detached mode |
| `-p 8080:80` | Map host port 8080 to container port 80 |
| `--name web` | Assign container name |
| `nginx` | Image to run |

Now visit the host's port 8080 in a browser to test the service. 🌐

## 9.5 List Running Containers

```bash
docker ps
```

List all containers, including stopped containers:

```bash
docker ps -a
```

## 9.6 Stop a Container

```bash
docker stop web
```

## 9.7 Start It Again

```bash
docker start web
```

## 9.8 Remove It

```bash
docker rm web
```

You may need to stop a running container before removing it. 🛑

## 9.9 Remove an Image

```bash
docker rmi nginx
```

An image cannot be removed while it is still required by existing containers unless the relevant constraints are resolved. ⚠️

---

# 10. Dockerfile — Packaging Your Own Application 📜

Imagine you want to distribute your C++ application to other developers. 🧑‍💻

You don't want everyone manually installing dependencies and configuring the environment. 😭

A Dockerfile describes how to build a container image. 📦

## 10.1 Example C++ Application

Create a file called `main.cpp`. 📝

```cpp
#include <iostream>

int main() {
    std::cout << "Hello from the container!\n";
    return 0;
}
```

## 10.2 Dockerfile

Create a file named `Dockerfile`. 🐳

```dockerfile
FROM gcc:14

WORKDIR /app

COPY main.cpp .

RUN g++ -std=c++20 -O2 main.cpp -o app

CMD ["./app"]
```

## 10.3 Understand Every Instruction

### FROM

```dockerfile
FROM gcc:14
```

Selects the base image. 🧱

### WORKDIR

```dockerfile
WORKDIR /app
```

Sets the working directory inside the image. 📁

### COPY

```dockerfile
COPY main.cpp .
```

Copies the source file into the image build context. 📦

### RUN

```dockerfile
RUN g++ -std=c++20 -O2 main.cpp -o app
```

Executes a command during image construction. ⚙️

### CMD

```dockerfile
CMD ["./app"]
```

Defines the default command executed when a container starts. 🚀

## 10.4 Build the Image

```bash
docker build -t cpp-demo:1.0 .
```

## 10.5 Run the Container

```bash
docker run --rm cpp-demo:1.0
```

Expected output:

```text
Hello from the container!
```

## 10.6 Important Dockerfile Instructions

| Instruction | Purpose |
|---|---|
| FROM | Select base image |
| WORKDIR | Set working directory |
| COPY | Copy files |
| ADD | Add files with additional capabilities |
| RUN | Execute build-time commands |
| ENV | Define environment variables |
| EXPOSE | Document intended container port |
| USER | Set runtime user |
| ENTRYPOINT | Configure primary executable |
| CMD | Set default command or arguments |
| HEALTHCHECK | Define container health-check behaviour |

`EXPOSE` documents a port but does not automatically publish it to the host. 🌐

---

# 11. Docker Image Layers and Build Cache 🧅

A container image is commonly built from a sequence of filesystem layers. 📦

Think of building a sandwich. 🥪

You add one layer, then another, then another. 🧠

## 11.1 Layer Example

```text
          FINAL IMAGE
        +-------------+
        | Application |
        +-------------+
        | Libraries   |
        +-------------+
        | Runtime     |
        +-------------+
        | Base Image  |
        +-------------+
```

## 11.2 Why Layers Matter

- Build caching. ⚡
- Image reuse. ♻️
- Efficient distribution. 📦
- Reduced duplicate storage in suitable environments. 💾

## 11.3 Build Cache

If an instruction and its relevant inputs have not changed, Docker may reuse the cached build result. ⚡

This can make repeated builds significantly faster. 🚀

## 11.4 Layer Ordering

Place frequently changing application files later in the Dockerfile when doing so allows stable dependency layers to be reused. 🧠

However, actual caching behaviour depends on the builder and build configuration. 📌

---

# 12. Multi-Stage Docker Builds 🏗️

Imagine building a car in a factory. 🚗

You need heavy manufacturing equipment, but customers don't need the entire factory delivered with the finished car. 😭

Similarly, a compiler is often needed to build an application but not to execute the final binary. ⚙️

Multi-stage builds allow build dependencies to be separated from the final runtime image. 🧩

## 12.1 Example

```dockerfile
FROM gcc:14 AS builder

WORKDIR /src

COPY main.cpp .

RUN g++ -std=c++20 -O2 main.cpp -o app


FROM debian:stable-slim

WORKDIR /app

COPY --from=builder /src/app ./app

CMD ["./app"]
```

## 12.2 Architecture

```text
          BUILD STAGE
        +-------------+
        | GCC Compiler|
        | Source Code |
        | Build Tools |
        +-------------+
               |
               v
          EXECUTABLE
               |
               v
          RUNTIME STAGE
        +-------------+
        | App Binary  |
        | Runtime     |
        +-------------+
```

The final stage excludes the compiler and source files unless explicitly copied. 📦

The selected runtime image must still provide every required runtime dependency. ⚠️

## 12.3 Why Multi-Stage Builds?

- Smaller final images. 📦
- Fewer unnecessary tools in production. 🔐
- Cleaner build environments. 🧹
- Reduced attack surface in suitable configurations. 🛡️

---

# 13. Docker Volumes and Persistent Storage 💾

A container's writable filesystem is not a reliable place for important persistent application data. ⚠️

Imagine writing your school notes on a temporary whiteboard that gets erased when the classroom closes. 😭

You need a separate storage location. 📚

Docker volumes provide persistent storage managed by Docker. 💾

## 13.1 Create a Volume

```bash
docker volume create app-data
```

## 13.2 Run a Container with a Volume

```bash
docker run -d \
  --name database \
  -v app-data:/var/lib/data \
  alpine sleep infinity
```

This mounts the named volume at `/var/lib/data` inside the container. 📦

## 13.3 Inspect Volumes

```bash
docker volume ls
```

Inspect a particular volume:

```bash
docker volume inspect app-data
```

## 13.4 Volume vs Bind Mount

| Named Volume | Bind Mount |
|---|---|
| Managed by Docker | Uses a specified host path |
| Useful for persistent application data | Useful for source code and host files |
| Docker manages storage location | Developer chooses host path |
| Often portable across host directory layouts | Depends on host filesystem structure |

## 13.5 Important Principle

Persistent data must be backed up independently of the container lifecycle. 🛡️

A Docker volume is storage, not automatically a backup. ⚠️

---

# 14. Docker Networking 🌐

Containers often need to communicate with one another. 🤝

For example:

```text
FRONTEND
   |
   v
BACKEND API
   |
   v
DATABASE
```

Docker provides networking mechanisms for container communication. 🌐

## 14.1 Common Network Drivers

| Driver | General Purpose |
|---|---|
| bridge | Container networking on a single Docker host |
| host | Uses the host networking namespace |
| none | Disables normal container networking |
| overlay | Connects containers across Docker hosts in supported configurations |
| macvlan | Gives containers network identities on a physical network |

## 14.2 Create a Bridge Network

```bash
docker network create app-network
```

## 14.3 Run Containers on the Network

```bash
docker run -d \
  --name backend \
  --network app-network \
  nginx
```

Another container attached to the same user-defined network can generally resolve the container by its name using Docker's embedded DNS. 🌐

## 14.4 Inspect Network

```bash
docker network inspect app-network
```

## 14.5 Container Communication

```text
       CONTAINER A
          |
          | app-network
          |
       CONTAINER B
          |
          | app-network
          |
       CONTAINER C
```

A production design should explicitly control network exposure and access. 🔐

---

# 15. Docker Compose — Multiple Containers Together 🎼

Imagine a music band. 🎸

A singer alone cannot perform the entire arrangement when the song needs several instruments. 😭

Similarly, a real application may need multiple services working together. 🤝

Docker Compose lets you define and manage multi-container applications using a declarative configuration file. 📜

## 15.1 Example Application

Suppose your application needs:

- Backend API. ⚙️
- Database. 💾
- Frontend. 🌐

## 15.2 Compose Configuration

Create `compose.yaml`. 📝

```yaml
services:
  backend:
    image: nginx:stable
    ports:
      - "8080:80"
    depends_on:
      - database

  database:
    image: postgres:17
    environment:
      POSTGRES_USER: appuser
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_DB: appdb
    volumes:
      - database-data:/var/lib/postgresql/data

volumes:
  database-data:
```

The example demonstrates service definition and storage configuration, not a complete production application. 📌

## 15.3 Start the Application

```bash
docker compose up -d
```

## 15.4 View Running Services

```bash
docker compose ps
```

## 15.5 View Logs

```bash
docker compose logs
```

## 15.6 Stop the Application

```bash
docker compose down
```

Named volumes are retained by default when using this command without the volume-removal option. 💾

## 15.7 Important Warning

The `depends_on` relationship does not automatically guarantee that a database is ready to accept connections. ⚠️

Applications should use appropriate readiness checks and connection-retry strategies. 🛡️

Never commit real database passwords into your repository. 🔐

---

# 16. Container Security 🔐

Containers are powerful, but insecure container configurations can create serious risks. 🚧

## 16.1 Run as a Non-Root User

Avoid running application processes as root unless there is a justified requirement. 🛡️

Example:

```dockerfile
FROM debian:stable-slim

RUN useradd --create-home appuser

WORKDIR /app

COPY app /app/app

USER appuser

CMD ["./app"]
```

## 16.2 Avoid Privileged Containers

A privileged container receives significantly expanded access to host resources. ⚠️

Avoid privileged mode unless a specific, reviewed requirement demands it. 🔒

## 16.3 Use Minimal Images

A smaller image can reduce unnecessary packages and attack surface. 📦

## 16.4 Scan Images

Image scanners can identify known vulnerabilities in installed packages and dependencies. 🔍

## 16.5 Protect Secrets

Do not store credentials directly inside:

- Dockerfiles. 🚫
- Public Git repositories. 🚫
- Container image layers. 🚫
- Unprotected environment files. 🚫

Use an appropriate secret-management system. 🔐

## 16.6 Container Security Checklist

- [ ] Run as non-root where possible. 🔒
- [ ] Avoid unnecessary Linux capabilities. 🛡️
- [ ] Use read-only filesystems where practical. 📁
- [ ] Scan images. 🔍
- [ ] Pin trusted image versions or digests. 📌
- [ ] Protect secrets. 🔐
- [ ] Apply security updates. 🔧
- [ ] Limit resource usage. ⚙️
- [ ] Restrict network exposure. 🌐

---

# 17. Container Orchestration — Managing Thousands of Containers 🎼

Imagine you have one container. 📦

You can manage it manually. 😎

Now imagine you have 500 containers across 20 servers. 😭

What happens when:

- A container crashes? 💥
- A server becomes unavailable? 🚧
- Traffic suddenly increases? 📈
- You need to deploy a new version? 🚀
- You need to distribute workloads? ⚖️

Manual management becomes difficult. 🧠

This is where container orchestration comes in. 🎼

## 17.1 What Is Container Orchestration?

Container orchestration automates the deployment, scheduling, scaling, networking and lifecycle management of containerised applications across infrastructure. ⚙️

## 17.2 Responsibilities

- Container scheduling. 📋
- Health monitoring. 🩺
- Automatic restart or replacement. 🔄
- Service discovery. 🔍
- Load balancing integration. ⚖️
- Horizontal scaling. 📈
- Configuration management. 📜
- Rolling updates. 🚀

## 17.3 Popular Orchestration Technologies

- Kubernetes. ☸️
- Docker Swarm. 🐳
- Nomad. 🧩

Kubernetes is the primary orchestration platform studied in this module. 🧠

---

# 18. Kubernetes Fundamentals ☸️

Kubernetes is an open-source platform for automating the deployment, scaling and management of containerised applications. 🚀

Think of Kubernetes as the manager of a large factory. 🏭

You tell it what result you want, and it continually works to move the actual infrastructure toward that desired state. 🧠

## 18.1 What Is a Kubernetes Cluster?

A Kubernetes cluster is a collection of machines that work together to run containerised workloads. 🌐

A cluster contains:

- Control plane components. 🧠
- Worker nodes. 🖥️
- Networking components. 🌐
- Storage integrations. 💾

## 18.2 Kubernetes Architecture

```text
                 KUBERNETES CLUSTER
                         |
             +-----------+-----------+
             |                       |
             v                       v
        CONTROL PLANE            WORKER NODES
             |                       |
      +------+-------+          +----+----+
      |      |       |          |         |
      v      v       v          v         v
    API    ETCD  SCHEDULER    KUBELET   KUBELET
   SERVER        CONTROLLER       |         |
      |          MANAGER          v         v
      |                      CONTAINERS CONTAINERS
      |
      +------ DESIRED STATE MANAGEMENT
```

This is a conceptual diagram; actual component placement depends on the cluster architecture. 📌

---

# 19. Kubernetes Control Plane Components 🧠

The control plane coordinates the cluster. 🎼

## 19.1 API Server

The Kubernetes API server is the primary interface through which clients and cluster components interact with the Kubernetes API. 🌐

Think of it as the reception desk of a large organisation. 🏢

Requests pass through this central interface. 🚪

## 19.2 etcd

etcd is a distributed key-value store used by Kubernetes to store cluster state and configuration information. 💾

Think of it as the cluster's important record book. 📚

It is a critical component and must be backed up appropriately. 🛡️

## 19.3 Scheduler

The scheduler selects suitable worker nodes for Pods that need placement. ⚖️

It considers resource requests, constraints, policies and other scheduling requirements. 🧠

## 19.4 Controller Manager

Controllers continuously observe the cluster and attempt to move actual state toward desired state. 🔄

For example, a Deployment controller helps maintain the requested number of application replicas. 📈

## 19.5 Cloud Controller Manager

In supported cloud integrations, this component connects Kubernetes with cloud-provider-specific infrastructure functions. ☁️

---

# 20. Kubernetes Worker Node Components 🖥️

Worker nodes run application workloads. ⚙️

## 20.1 Kubelet

Kubelet is the node agent that ensures Pods assigned to the node are running according to their specifications. 🧠

## 20.2 Container Runtime

The container runtime executes containers on the worker node. 📦

Examples include containerd and CRI-O. 🐳

## 20.3 Kube-Proxy

In common Kubernetes networking configurations, kube-proxy implements Service networking rules on nodes. 🌐

Some cluster networking implementations provide alternative mechanisms, so kube-proxy is not mandatory in every Kubernetes architecture. 📌

---

# 21. Pods — The Smallest Deployable Kubernetes Unit 📦

Imagine a classroom containing one or more students who share certain classroom resources. 🏫

A Kubernetes Pod is the smallest deployable unit in Kubernetes and can contain one or more closely related containers. 🧠

## 21.1 Pod Characteristics

Containers in the same Pod:

- Share the Pod network namespace. 🌐
- Can communicate through localhost. 🔌
- Can share configured storage volumes. 💾
- Are scheduled together. 📋

## 21.2 Pod Architecture

```text
             POD
       +-------------+
       |             |
       | CONTAINER A |
       |             |
       | CONTAINER B |
       |             |
       +-------------+
              |
         SHARED NETWORK
              |
         SHARED VOLUMES
```

A Pod is not simply another name for a container. ⚠️

## 21.3 Example Pod YAML

```yaml
apiVersion: v1
kind: Pod

metadata:
  name: nginx-pod

spec:
  containers:
    - name: nginx
      image: nginx:stable
      ports:
        - containerPort: 80
```

Save as:

```text
pod.yaml
```

Create the Pod:

```bash
kubectl apply -f pod.yaml
```

Check Pods:

```bash
kubectl get pods
```

Inspect the Pod:

```bash
kubectl describe pod nginx-pod
```

Delete it:

```bash
kubectl delete pod nginx-pod
```

---

# 22. ReplicaSets — Maintaining the Desired Number of Pods 🔄

Imagine a classroom requires 30 students. 🏫

If one student leaves, the classroom manager tries to restore the required count. 🧠

A ReplicaSet maintains a specified number of matching Pods. 📦

## 22.1 Example

```text
DESIRED REPLICAS = 3

       REPLICASET
            |
      +-----+-----+
      |     |     |
      v     v     v
    POD 1 POD 2 POD 3
```

If one Pod disappears, the ReplicaSet attempts to create a replacement. 🔄

## 22.2 Example YAML

```yaml
apiVersion: apps/v1
kind: ReplicaSet

metadata:
  name: web-replicas

spec:
  replicas: 3

  selector:
    matchLabels:
      app: web

  template:
    metadata:
      labels:
        app: web

    spec:
      containers:
        - name: nginx
          image: nginx:stable
          ports:
            - containerPort: 80
```

Apply:

```bash
kubectl apply -f replicaset.yaml
```

In most application deployments, a Deployment is preferred over creating a ReplicaSet directly. 🧠

---

# 23. Deployments — Managing Application Releases 🚀

A Deployment manages application updates and ReplicaSets declaratively. 🔄

Think of it as a release manager that maintains the desired application version and replica count. 🧠

## 23.1 Deployment Architecture

```text
             DEPLOYMENT
                  |
          +-------+-------+
          |               |
          v               v
      REPLICASET A    REPLICASET B
       OLD VERSION     NEW VERSION
          |               |
          v               v
        PODS            PODS
```

## 23.2 Deployment YAML

```yaml
apiVersion: apps/v1
kind: Deployment

metadata:
  name: web-app

spec:
  replicas: 3

  selector:
    matchLabels:
      app: web

  template:
    metadata:
      labels:
        app: web

    spec:
      containers:
        - name: nginx
          image: nginx:stable
          ports:
            - containerPort: 80
```

Apply:

```bash
kubectl apply -f deployment.yaml
```

Check deployment:

```bash
kubectl get deployments
```

Check rollout status:

```bash
kubectl rollout status deployment/web-app
```

## 23.3 Scale a Deployment

```bash
kubectl scale deployment web-app --replicas=5
```

Kubernetes attempts to maintain five replicas. 📈

## 23.4 Update an Image

```bash
kubectl set image deployment/web-app nginx=nginx:latest
```

For controlled production releases, prefer a tested, specific image version or digest instead of relying on a mutable tag such as `latest`. 🔐

## 23.5 Roll Back a Deployment

```bash
kubectl rollout undo deployment/web-app
```

Inspect rollout history:

```bash
kubectl rollout history deployment/web-app
```

Rollback support depends on the retained rollout history and the type of change. 📌

---

# 24. Kubernetes Services — Stable Network Access 🌐

Pods are temporary. 🔄

They can be replaced, recreated or moved between nodes. 🚧

Their IP addresses are therefore not a reliable permanent application endpoint. ⚠️

Kubernetes Services provide a stable way to access a logical group of Pods. 🌐

## 24.1 Why Do We Need Services?

Imagine a school where students frequently change classrooms. 🏫

Instead of memorising every student's changing location, you use the classroom's stable address. 😭

A Service gives clients a stable network endpoint for selected workloads. 🧠

## 24.2 ClusterIP

ClusterIP exposes a Service inside the cluster. 🔒

```yaml
apiVersion: v1
kind: Service

metadata:
  name: web-service

spec:
  type: ClusterIP

  selector:
    app: web

  ports:
    - port: 80
      targetPort: 80
```

## 24.3 NodePort

NodePort exposes a Service through a port on cluster nodes. 🌐

It is useful in some development and infrastructure setups, although production exposure often uses other mechanisms. 📌

## 24.4 LoadBalancer

LoadBalancer requests an external load-balancing integration where supported by the cluster environment. ⚖️

## 24.5 Service Types

| Type | Purpose |
|---|---|
| ClusterIP | Internal cluster access |
| NodePort | Exposes a port on nodes |
| LoadBalancer | Integrates an external load balancer where supported |
| ExternalName | Maps a Service name to an external DNS name |

---

# 25. Ingress and Gateway API 🚪

Imagine a building with multiple departments. 🏢

Instead of giving every department a separate public entrance, you can use a central reception desk that directs visitors to the correct department. 🚪

Ingress provides HTTP and HTTPS routing into a Kubernetes cluster through an Ingress controller. 🌐

## 25.1 Ingress Architecture

```text
             INTERNET
                 |
                 v
           INGRESS ENTRY
                 |
        +--------+--------+
        |                 |
        v                 v
     /api/*             /web/*
        |                 |
        v                 v
   API SERVICE       WEB SERVICE
        |                 |
        v                 v
      API PODS          WEB PODS
```

An Ingress resource does not work by itself without an appropriate controller. ⚠️

## 25.2 Gateway API

Kubernetes Gateway API provides a more expressive model for configuring traffic routing and gateway infrastructure. 🌐

It introduces resources such as:

- GatewayClass. 🧩
- Gateway. 🚪
- HTTPRoute. 🛣️

Ingress and Gateway API can both be used for cluster traffic management, depending on the environment and chosen architecture. 📌

---

# 26. ConfigMaps and Secrets 🔐

Applications often need configuration values. ⚙️

Examples:

- Database host. 🌐
- Application mode. 🧩
- Logging level. 📜
- API credentials. 🔑

Configuration and secret information should not be managed identically. ⚠️

## 26.1 ConfigMap

A ConfigMap stores non-confidential configuration data. 📜

Example:

```yaml
apiVersion: v1
kind: ConfigMap

metadata:
  name: app-config

data:
  APP_MODE: production
  LOG_LEVEL: info
```

## 26.2 Secret

A Kubernetes Secret stores sensitive configuration data, such as passwords and tokens. 🔐

Example:

```yaml
apiVersion: v1
kind: Secret

metadata:
  name: app-secret

type: Opaque

stringData:
  DB_PASSWORD: replace-with-secret
```

This is an illustrative manifest and should not contain real production credentials in a public repository. ⚠️

## 26.3 Important Security Detail

Kubernetes Secret data is base64-encoded in the API representation, and base64 is not encryption. 🔐

Protect Secrets using suitable access controls, encryption at rest, secure delivery and external secret-management integrations where appropriate. 🛡️

---

# 27. Kubernetes Storage — Persistent Volumes 💾

Containers and Pods may be recreated. 🔄

Important data must survive their lifecycle. 🛡️

Kubernetes provides storage abstractions for this purpose. 💾

## 27.1 Persistent Volume

A PersistentVolume (PV) represents storage provisioned for use by the cluster. 📦

## 27.2 Persistent Volume Claim

A PersistentVolumeClaim (PVC) is a request for storage by a workload or user. 📋

## 27.3 Storage Class

A StorageClass describes storage provisioning classes and parameters. ⚙️

## 27.4 Storage Relationship

```text
          APPLICATION POD
                 |
                 v
        PERSISTENT VOLUME
             CLAIM
                 |
                 v
         PERSISTENT VOLUME
                 |
                 v
          STORAGE SYSTEM
```

The actual provisioning path depends on the storage driver and cluster configuration. 📌

## 27.5 Example PVC

```yaml
apiVersion: v1
kind: PersistentVolumeClaim

metadata:
  name: app-storage

spec:
  accessModes:
    - ReadWriteOnce

  resources:
    requests:
      storage: 5Gi
```

The claim must be bound to suitable storage before the workload can use it. 💾

---

# 28. Kubernetes Scheduling and Resource Management ⚖️

Imagine a school distributing students across classrooms. 🏫

The manager must consider available seats, classroom size and special requirements. 🧠

The Kubernetes scheduler performs a similar job for Pods. 📋

## 28.1 Resource Requests

A resource request describes the amount of a resource the scheduler should account for when placing a Pod. 📏

## 28.2 Resource Limits

A resource limit constrains resource usage according to the relevant resource controller. 🚧

## 28.3 Example

```yaml
resources:
  requests:
    cpu: "250m"
    memory: "128Mi"

  limits:
    cpu: "500m"
    memory: "256Mi"
```

Here:

- `250m` CPU represents one quarter of a CPU unit. 🧮
- `500m` CPU represents half a CPU unit. 🧮
- `128Mi` is a memory quantity. 💾
- `256Mi` is a memory quantity. 💾

## 28.4 Why Are Requests Important?

Requests help the scheduler decide where Pods can fit. ⚖️

## 28.5 Why Are Limits Important?

Limits can prevent a workload from consuming resources without bound under the configured resource model. 🛡️

Memory-limit violations may lead to container termination due to an out-of-memory condition. ⚠️

CPU limits generally constrain CPU usage through throttling rather than terminating the container. 🧠

---

# 29. Horizontal and Vertical Scaling 📈

Imagine a restaurant becoming popular. 🍕

You have two options. 🤔

You can add more workers, or you can give existing workers better equipment. 🧠

These ideas correspond roughly to horizontal and vertical scaling. 🚀

## 29.1 Horizontal Scaling

Horizontal scaling increases or decreases the number of running instances. ➕

Example:

```text
BEFORE:

       SERVER A


AFTER:

    SERVER A
    SERVER B
    SERVER C
    SERVER D
```

## 29.2 Vertical Scaling

Vertical scaling increases or decreases the resources available to an instance. ⬆️

Example:

```text
BEFORE:
2 CPU CORES
4 GB RAM

AFTER:
8 CPU CORES
16 GB RAM
```

## 29.3 Comparison

| Horizontal Scaling | Vertical Scaling |
|---|---|
| Adds or removes instances | Changes instance size |
| Distributes workload | Increases per-instance capacity |
| Requires coordination | May require restart or replacement |
| Useful for distributed workloads | Useful when applications benefit from larger machines |

## 29.4 Horizontal Pod Autoscaler

The Kubernetes HorizontalPodAutoscaler adjusts the number of Pod replicas according to configured metrics and scaling policies. 📈

Example:

```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler

metadata:
  name: web-hpa

spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: web-app

  minReplicas: 2
  maxReplicas: 10

  metrics:
    - type: Resource
      resource:
        name: cpu
        target:
          type: Utilization
          averageUtilization: 60
```

This example assumes the cluster has the required metrics pipeline and the target Deployment has suitable resource requests. 📌

---

# 30. Kubernetes Probes — Is the Application Healthy? 🩺

A container can be running while its application is broken. ⚠️

For example, the process may exist but be unable to serve requests. 🚧

Kubernetes provides probes to assess application health and readiness. 🧠

## 30.1 Liveness Probe

Determines whether an application should be considered alive. 💓

A failed liveness probe can cause the container to be restarted according to the Pod's restart policy and probe behaviour. 🔄

## 30.2 Readiness Probe

Determines whether the application is ready to receive traffic. 🚦

An unready Pod is removed from the ready backend set for applicable Services. 🔒

## 30.3 Startup Probe

Allows slow-starting applications time to initialise before liveness and readiness checks take effect as configured. ⏳

## 30.4 Example

```yaml
containers:
  - name: app
    image: nginx:stable

    ports:
      - containerPort: 80

    startupProbe:
      httpGet:
        path: /
        port: 80
      failureThreshold: 30
      periodSeconds: 10

    readinessProbe:
      httpGet:
        path: /
        port: 80
      periodSeconds: 5

    livenessProbe:
      httpGet:
        path: /
        port: 80
      periodSeconds: 10
```

A real application should expose health endpoints that accurately represent its startup, readiness and liveness conditions. 🛡️

---

# 31. CI/CD — Automating Software Delivery 🚀

Imagine you finish writing code. 🧑‍💻

You must then:

1. Compile it. ⚙️
2. Run tests. 🧪
3. Build a container image. 📦
4. Scan the image. 🔍
5. Push it to a registry. 🌐
6. Deploy it. 🚀

Doing everything manually for every release becomes tiring and error-prone. 😭

CI/CD automates important parts of the software delivery process. 🧠

## 31.1 Continuous Integration — CI

Continuous Integration means frequently integrating code changes and automatically validating them using build and test processes. 🧪

## 31.2 Continuous Delivery — CD

Continuous Delivery keeps software in a deployable state and prepares releases through automated processes, typically with a controlled production-release decision. 🚀

## 31.3 Continuous Deployment

Continuous Deployment automatically releases qualifying changes to production when the defined pipeline conditions pass. ⚡

## 31.4 CI/CD Pipeline

```text
           DEVELOPER
               |
               v
           GIT PUSH
               |
               v
          BUILD CODE
               |
               v
          RUN TESTS
               |
               v
        SECURITY SCANNING
               |
               v
        BUILD CONTAINER
               |
               v
        PUSH IMAGE
               |
               v
         DEPLOY STAGING
               |
               v
        SMOKE TESTS
               |
               v
        PRODUCTION RELEASE
```

---

# 32. GitHub Actions — Your First CI Pipeline 🐙

GitHub Actions allows workflows to run automatically in response to repository events and configured schedules. ⚙️

## 32.1 Create Workflow Directory

Inside your repository:

```text
.github/workflows/
```

Create:

```text
ci.yml
```

## 32.2 Example C++ CI Workflow

```yaml
name: C++ CI

on:
  push:
    branches: [main]

  pull_request:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Install compiler
        run: |
          sudo apt-get update
          sudo apt-get install -y g++

      - name: Build
        run: |
          g++ -std=c++20 -Wall -Wextra -Wpedantic \
            main.cpp -o app

      - name: Run
        run: ./app
```

## 32.3 Workflow Explanation

| Component | Meaning |
|---|---|
| `name` | Workflow name |
| `on` | Events that trigger the workflow |
| `jobs` | Work to execute |
| `runs-on` | Runner environment |
| `steps` | Individual workflow actions |
| `uses` | Reusable action |
| `run` | Shell command |

For production repositories, review third-party actions and pin trusted actions to immutable commit SHAs when appropriate. 🔐

---

# 33. Container Registry and Image Distribution 📦

Imagine building your application image locally. 💻

How will another server obtain it? 🤔

A container registry stores and distributes container images. 🌐

## 33.1 What Is a Registry?

A registry is a service used to store and distribute container images. 📦

Examples include:

- Docker Hub. 🐳
- GitHub Container Registry. 🐙
- Amazon Elastic Container Registry. ☁️
- Google Artifact Registry. ☁️
- Azure Container Registry. ☁️

## 33.2 Image Tagging

```bash
docker tag cpp-demo:1.0 \
  my-registry.example/cpp-demo:1.0
```

## 33.3 Push an Image

```bash
docker push my-registry.example/cpp-demo:1.0
```

## 33.4 Pull an Image

```bash
docker pull my-registry.example/cpp-demo:1.0
```

## 33.5 Image Digest

An image digest identifies content using a cryptographic digest. 🔐

Using immutable image references can improve deployment reproducibility. 📌

---

# 34. Deployment Strategies 🔄

Updating an application in production can be risky. ⚠️

A new version might introduce bugs, performance problems or incompatible changes. 🐛

Deployment strategies help control the release process. 🛡️

## 34.1 Recreate Deployment

The old version is stopped and the new version is started. 🔄

```text
OLD VERSION
     |
     v
STOP OLD
     |
     v
START NEW
     |
     v
NEW VERSION
```

This can cause downtime. 🚧

## 34.2 Rolling Deployment

The new version gradually replaces old instances. 🔄

```text
OLD OLD OLD
    |
    v
NEW OLD OLD
    |
    v
NEW NEW OLD
    |
    v
NEW NEW NEW
```

Kubernetes Deployments commonly use rolling-update behaviour. 🚀

## 34.3 Blue-Green Deployment

Two environments are maintained:

- Blue = current production. 🔵
- Green = new release. 🟢

Traffic is switched after the new environment has been validated. 🔄

```text
           LOAD BALANCER
                 |
          +------+------+
          |             |
          v             v
       BLUE ENV      GREEN ENV
       CURRENT       NEW RELEASE
```

A rapid traffic switch is possible, but data compatibility and state management still need careful planning. ⚠️

## 34.4 Canary Deployment

A small percentage of traffic is sent to the new version first. 🐤

If the new version performs correctly, its traffic share can gradually increase. 📈

```text
         TOTAL TRAFFIC
               |
        +------+------+
        |             |
        v             v
     OLD: 95%      NEW: 5%
        |             |
        +------+------+
               |
           MONITOR
               |
          +----+----+
          |         |
        HEALTHY   UNHEALTHY
          |         |
          v         v
       INCREASE   ROLLBACK
       NEW TRAFFIC
```

## 34.5 Comparison

| Strategy | Main Idea | Main Risk |
|---|---|---|
| Recreate | Replace everything | Downtime |
| Rolling | Replace gradually | Mixed versions temporarily |
| Blue-Green | Switch between environments | Data and environment compatibility |
| Canary | Release to a small audience | Requires good traffic control and monitoring |

---

# 35. Infrastructure as Code — Infrastructure Written as Code 🏗️

Imagine setting up 20 servers manually. 😭

You would need to:

- Create machines. 🖥️
- Configure networking. 🌐
- Install software. 📦
- Configure access. 🔐
- Set storage. 💾

Now imagine repeating all those steps every time you rebuild the environment. 💀

Infrastructure as Code (IaC) describes and manages infrastructure using machine-readable configuration files. 📜

## 35.1 What Is IaC?

IaC is the practice of managing infrastructure through version-controlled definitions and automation instead of relying only on manual configuration. 🧠

## 35.2 Why IaC?

- Reproducibility. 🔁
- Version control. 🐙
- Automation. ⚙️
- Reviewable infrastructure changes. 🔍
- Consistent environments. 🧩
- Easier recovery. 🛡️

## 35.3 Declarative vs Imperative Infrastructure

### Imperative Approach

You describe the steps to perform. 📋

Example:

```text
1. Create a server.
2. Install a runtime.
3. Configure networking.
4. Start the application.
```

### Declarative Approach

You describe the desired result. 🎯

Example:

```text
I want:
- 3 application instances.
- A private network.
- A managed database.
- A load balancer.
```

The infrastructure tool determines the changes needed to reach the declared state. 🧠

---

# 36. Terraform Fundamentals 🌍

Terraform is an infrastructure-as-code tool that uses configuration files to describe infrastructure resources and manage their lifecycle through providers. 🏗️

## 36.1 What Is a Provider?

A provider is a plugin that allows Terraform to interact with an infrastructure platform or service. 🔌

Examples include providers for cloud platforms, Kubernetes and other systems. 🌐

## 36.2 Terraform Workflow

```text
       WRITE CONFIGURATION
               |
               v
          INIT PROJECT
               |
               v
           PLAN CHANGES
               |
               v
          REVIEW PLAN
               |
               v
          APPLY CHANGES
               |
               v
        MANAGED INFRASTRUCTURE
```

## 36.3 Terraform File

Create:

```text
main.tf
```

Example:

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "hello" {
  filename = "${path.module}/hello.txt"
  content  = "Infrastructure as Code"
}
```

This uses a local provider for learning purposes rather than provisioning a cloud server. 📌

## 36.4 Initialise

```bash
terraform init
```

## 36.5 Validate

```bash
terraform validate
```

## 36.6 Plan

```bash
terraform plan
```

## 36.7 Apply

```bash
terraform apply
```

Review the proposed changes before confirming the operation. 🔍

## 36.8 Destroy

```bash
terraform destroy
```

This removes managed resources according to the execution plan and should be used carefully. 🚨

## 36.9 Terraform State

Terraform state records information about resources managed by Terraform. 📚

It helps Terraform map configuration to real infrastructure. 🧠

State can contain sensitive information, so protect it with appropriate access controls and secure storage. 🔐

## 36.10 Remote State

Teams often use remote state storage with locking or coordination mechanisms where supported. 🌐

This helps multiple engineers work with shared infrastructure safely. 🤝

---

# 37. Configuration Management — Making Machines Consistent 🔧

Imagine you have 50 servers. 🖥️

All of them need the same application configuration. ⚙️

You do not want to manually edit every server. 😭

Configuration management automates the installation and configuration of software and systems. 🧠

## 37.1 Common Tools

- Ansible. 🔧
- Puppet. 🧩
- Chef. 👨‍🍳
- Salt. 🧂

## 37.2 Ansible Fundamentals

Ansible uses playbooks to describe automation tasks. 📜

Example:

```yaml
---
- name: Configure web server
  hosts: webservers
  become: true

  tasks:
    - name: Install nginx
      ansible.builtin.package:
        name: nginx
        state: present

    - name: Ensure nginx is running
      ansible.builtin.service:
        name: nginx
        state: started
        enabled: true
```

## 37.3 Important Concepts

| Concept | Meaning |
|---|---|
| Inventory | Defines managed hosts |
| Playbook | Defines automation workflow |
| Task | Individual operation |
| Module | Performs a particular action |
| Handler | Runs in response to notified changes |
| Role | Reusable organisation of automation content |

## 37.4 Idempotency

An operation is idempotent when repeating it produces the same intended final state rather than repeatedly introducing additional changes. 🔁

For example, ensuring that NGINX is installed should not install another separate copy every time the playbook runs. 🧠

Idempotency is a major principle in infrastructure automation. 🛡️

---

# 38. Cloud Networking 🌐

Cloud applications depend on networking. 🧠

Understanding cloud networking requires knowledge of IP addresses, routing, DNS, firewalls and network isolation. 📡

## 38.1 Virtual Private Cloud

A Virtual Private Cloud (VPC) is a logically isolated network environment provided by a cloud platform. ☁️

It commonly supports:

- IP address ranges. 🔢
- Subnets. 🧩
- Routing. 🧭
- Network security rules. 🔐
- Gateway integrations. 🚪

## 38.2 Subnets

A subnet divides an IP network into smaller network ranges. 🧮

For example:

```text
VPC: 10.0.0.0/16
       |
       +-- PUBLIC SUBNET
       |   10.0.1.0/24
       |
       +-- PRIVATE SUBNET
           10.0.2.0/24
```

## 38.3 Public Subnet

A public subnet is configured with a route that provides a path through an internet gateway or equivalent external connectivity mechanism. 🌐

## 38.4 Private Subnet

A private subnet does not provide direct public internet routing in the typical architecture. 🔒

It may still access external services through controlled egress mechanisms such as NAT. 🚪

## 38.5 Network Security Groups

Security groups or equivalent cloud firewall mechanisms control permitted traffic according to platform-specific rules. 🔐

## 38.6 Network Flow

```text
             INTERNET
                 |
                 v
          INTERNET GATEWAY
                 |
                 v
           PUBLIC SUBNET
                 |
           LOAD BALANCER
                 |
                 v
           PRIVATE SUBNET
                 |
                 v
            APPLICATION
                 |
                 v
             DATABASE
```

This is a simplified architecture; actual subnet and gateway designs vary by cloud provider. 📌

---

# 39. Cloud Storage Architecture 💾

Cloud environments commonly provide multiple storage models. ☁️

## 39.1 Object Storage

Object storage is suitable for data such as:

- Images. 🖼️
- Videos. 🎥
- Backups. 📦
- Logs. 📜
- Static website assets. 🌐

## 39.2 Block Storage

Block storage provides virtual block devices that can be attached to computing instances. 💽

## 39.3 Managed File Storage

Managed file storage provides shared filesystem access through supported network protocols. 📁

## 39.4 Storage Comparison

| Storage | Common Use |
|---|---|
| Object | Large objects, backups and media |
| Block | Virtual disks and database volumes |
| File | Shared filesystem workloads |

## 39.5 Storage Selection Questions

Before choosing storage, ask:

1. What is the expected data size? 📦
2. What are the latency requirements? ⏱️
3. How many clients need access? 👥
4. Is concurrent access required? 🤝
5. What durability guarantees are needed? 🛡️
6. What are the recovery requirements? 🚨
7. What is the cost model? 💳

---

# 40. Serverless Computing ⚡

Imagine running a function without managing a complete server yourself. 🧠

Serverless computing is a cloud execution model where the provider manages much of the underlying infrastructure and resource provisioning. ☁️

The servers still exist, but developers generally interact with a higher-level execution platform. ⚙️

## 40.1 Function as a Service

Function as a Service (FaaS) allows developers to deploy functions that execute in response to configured events. 🚀

## 40.2 Example

```text
          USER UPLOADS FILE
                  |
                  v
             STORAGE EVENT
                  |
                  v
            CLOUD FUNCTION
                  |
          +-------+-------+
          |               |
          v               v
       VALIDATE         PROCESS
          |               |
          +-------+-------+
                  |
                  v
             SAVE RESULT
```

## 40.3 Advantages

- Less infrastructure management. 🧹
- Event-driven execution. ⚡
- Automatic scaling in supported platforms. 📈
- Usage-based billing models in many services. 💳

## 40.4 Limitations

- Cold-start latency in some environments. ⏳
- Execution-time limits. 🚧
- Runtime and platform constraints. ⚙️
- Distributed debugging complexity. 🔍
- Vendor-specific integration. 🌐

Serverless does not automatically mean cheaper or faster. ⚠️

---

# 41. Observability — Understanding What Is Happening Inside a System 🔍

Imagine driving a car without a speedometer, fuel gauge or warning lights. 🚗

You would have difficulty knowing whether something is going wrong. 😭

Observability helps engineers understand system behaviour using information produced by the system. 🧠

## 41.1 Three Important Pillars

### Logs

Logs are records of events generated by an application or infrastructure component. 📜

Example:

```text
2026-12-19 INFO Application started
2026-12-19 WARN Database latency increased
2026-12-19 ERROR Request failed
```

### Metrics

Metrics are numerical measurements collected over time. 📊

Examples:

- CPU utilisation. 🧠
- Memory usage. 💾
- Request rate. 📈
- Error rate. 🚧
- Request latency. ⏱️

### Traces

Distributed traces represent the journey of a request across multiple services. 🛣️

Example:

```text
CLIENT REQUEST
      |
      v
API GATEWAY
      |
      v
AUTH SERVICE
      |
      v
ORDER SERVICE
      |
      v
DATABASE
```

A trace helps identify where a request spent time or failed. 🔍

## 41.2 Common Observability Technologies

- Prometheus. 📊
- Grafana. 📈
- OpenTelemetry. 🔍
- Jaeger. 🧭
- Loki. 📜

## 41.3 Monitoring vs Observability

Monitoring checks known conditions and alerts when thresholds or rules are violated. 🚨

Observability helps investigate system behaviour, including situations that were not fully anticipated. 🧠

---

# 42. Production Security and Cloud Identity 🔐

Cloud infrastructure is not secure merely because it is hosted by a cloud provider. ⚠️

The organisation operating the workloads must still configure and protect its environment. 🛡️

## 42.1 Identity and Access Management

Identity and Access Management (IAM) controls who or what can access particular resources. 🔐

It commonly includes:

- Users. 👤
- Roles. 🎭
- Policies. 📜
- Permissions. 🔑
- Service identities. 🤖

## 42.2 Least Privilege

Give each identity only the permissions needed to perform its required tasks. 🔒

A monitoring service should not automatically receive permission to delete production databases. 😭

## 42.3 Service Accounts

Service accounts provide identities for workloads and automated processes. 🤖

Use workload identity mechanisms where supported instead of embedding long-lived credentials inside applications. 🛡️

## 42.4 Secrets Management

Secrets include:

- Passwords. 🔑
- API tokens. 🎟️
- Private keys. 🗝️
- Database credentials. 💾
- Signing credentials. 🔐

Protect them through suitable secret stores, access policies, rotation and auditing. 🧠

## 42.5 Supply Chain Security

A software supply chain includes source code, dependencies, build processes, artifacts and deployment systems. 📦

Protect it through:

- Dependency scanning. 🔍
- Trusted build environments. 🏗️
- Image signing. ✍️
- Provenance records. 📜
- Access control. 🔐
- Vulnerability management. 🛡️

---

# 43. Infrastructure Monitoring and Capacity Planning 📊

A system can fail because its resources are exhausted. 🔥

Capacity planning estimates how much computing, storage and network capacity will be needed for a workload. 🧠

## 43.1 Important Metrics

| Metric | What It Tells You |
|---|---|
| CPU utilisation | Processor usage |
| Memory usage | RAM consumption |
| Disk utilisation | Storage consumption |
| IOPS | Storage operations per second |
| Network throughput | Data transferred per second |
| Request rate | Requests handled per second |
| Error rate | Fraction of unsuccessful operations |
| p95 latency | Latency threshold below which 95% of observations fall |
| p99 latency | Latency threshold below which 99% of observations fall |

## 43.2 Capacity Planning Example

Suppose an API currently handles 1,000 requests per second. 📈

Each application instance can safely handle approximately 250 requests per second under a tested workload. 🧪

A simple estimate is:

\[
Instances=\frac{1000}{250}
\]

\[
\boxed{4\ instances}
\]

But real deployment planning should include:

- Traffic spikes. 🌊
- Failure tolerance. 🛡️
- Resource headroom. 📦
- Request complexity. 🧠
- Network and database bottlenecks. 🌐
- Latency objectives. ⏱️

Four instances are only a theoretical capacity estimate under the stated assumptions. 📌

---

# 44. Cost Engineering — Cloud Resources Are Not Free 💳

Imagine renting 100 servers and forgetting to turn them off. 😭

Your monthly bill may become painful. 💀

Cloud cost engineering focuses on understanding and controlling infrastructure expenditure while maintaining required service quality. 📊

## 44.1 Common Cost Sources

- Compute instances. 🖥️
- Storage. 💾
- Network transfer. 🌐
- Managed databases. 📚
- Load balancers. ⚖️
- Logging and monitoring. 🔍
- Idle resources. 💤

## 44.2 Cost Optimisation Techniques

1. Remove unused resources. 🧹
2. Right-size instances. 📏
3. Use autoscaling appropriately. 📈
4. Apply storage lifecycle policies. 📦
5. Monitor data-transfer charges. 🌐
6. Use caching where appropriate. ⚡
7. Review logs and retention policies. 📜
8. Set budgets and alerts. 🚨

## 44.3 Performance vs Cost

The cheapest infrastructure is not always the best architecture. ⚠️

The goal is to meet reliability, performance and security requirements at an economically reasonable cost. ⚖️

---

# 45. Linux Practical Cloud Engineering Laboratory 🐧

Before operating cloud infrastructure, become comfortable with Linux. 🧠

## 45.1 System Information

```bash
uname -a
```

Displays kernel and system information. 🐧

```bash
lscpu
```

Displays CPU information. 🧠

```bash
free -h
```

Displays memory information. 💾

## 45.2 Disk Information

```bash
df -h
```

Displays filesystem usage. 💽

```bash
lsblk
```

Lists block devices. 📦

## 45.3 Process Inspection

```bash
ps aux
```

Displays process information. 👀

```bash
top
```

Displays a live process and resource view. 📊

## 45.4 Network Inspection

```bash
ip addr
```

Displays network interface information. 🌐

```bash
ip route
```

Displays routing information. 🧭

```bash
ss -tulpn
```

Displays listening sockets and associated process information where permissions allow. 🔌

## 45.5 Container Inspection

```bash
docker ps
```

```bash
docker stats
```

```bash
docker logs web
```

```bash
docker inspect web
```

## 45.6 Kubernetes Inspection

```bash
kubectl get nodes
```

```bash
kubectl get pods -A
```

```bash
kubectl get services
```

```bash
kubectl describe deployment web-app
```

```bash
kubectl logs deployment/web-app
```

These commands require the corresponding tools and access to the relevant system or cluster. 🔐

---

# 46. Engineering Project — CloudForge ☁️

Now it's time to combine the concepts. 😭🚀

We will build an educational cloud deployment platform called **CloudForge**. 🏗️

## 46.1 Project Objective

Create a reproducible deployment environment for a containerised application, with automated builds, infrastructure configuration, monitoring and controlled updates. 🛡️

## 46.2 Project Architecture

```text
                DEVELOPER
                    |
                    v
               GITHUB REPO
                    |
                    v
              CI/CD PIPELINE
                    |
             +------+------+
             |             |
             v             v
          BUILD          TEST
             |             |
             +------+------+
                    |
                    v
              BUILD IMAGE
                    |
                    v
             CONTAINER REGISTRY
                    |
                    v
             DEPLOYMENT SYSTEM
                    |
                    v
              KUBERNETES
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
      API         WORKER      FRONTEND
        |           |           |
        +-----------+-----------+
                    |
                    v
             STORAGE / DATABASE
                    |
                    v
              MONITORING
```

## 46.3 Phase 1 — Application Packaging

Tasks:

- Build a simple C++20 or Python application. 🧑‍💻
- Create a Dockerfile. 🐳
- Build an image. 📦
- Run it locally. 💻
- Test container networking. 🌐

Deliverable:

```text
cloudforge/
    app/
    Dockerfile
    README.md
```

## 46.4 Phase 2 — Multi-Container Development

Tasks:

- Add a backend. ⚙️
- Add a database. 💾
- Create Compose configuration. 🎼
- Add persistent volumes. 📦
- Configure service communication. 🔌

Deliverable:

```text
cloudforge/
    app/
    compose.yaml
    Dockerfile
    .env.example
```

## 46.5 Phase 3 — Kubernetes Deployment

Tasks:

- Create a Deployment. 🚀
- Configure replicas. 📈
- Create a Service. 🌐
- Configure readiness and liveness probes. 🩺
- Add ConfigMaps. 📜
- Configure storage claims if needed. 💾

Deliverable:

```text
cloudforge/
    k8s/
        deployment.yaml
        service.yaml
        configmap.yaml
        pvc.yaml
```

## 46.6 Phase 4 — CI/CD

Tasks:

- Configure GitHub Actions. 🐙
- Compile application. ⚙️
- Run automated tests. 🧪
- Build container image. 📦
- Scan dependencies and image. 🔍
- Publish image to a registry. 🌐

Deliverable:

```text
cloudforge/
    .github/
        workflows/
            ci.yml
            build-image.yml
```

## 46.7 Phase 5 — Infrastructure as Code

Tasks:

- Learn Terraform configuration. 🏗️
- Define infrastructure resources. 📜
- Generate a plan. 🔍
- Review changes. 🧠
- Apply changes in an isolated environment. 🚀

Deliverable:

```text
cloudforge/
    infrastructure/
        main.tf
        variables.tf
        outputs.tf
```

## 46.8 Phase 6 — Observability

Tasks:

- Collect application metrics. 📊
- Configure logs. 📜
- Add health checks. 🩺
- Create a dashboard. 📈
- Test failure alerts. 🚨

## 46.9 Phase 7 — Reliability

Tasks:

- Simulate a container failure. 💥
- Test automatic replacement. 🔄
- Test deployment rollback. ⏪
- Test storage persistence. 💾
- Validate backup restoration. 🛡️

## 46.10 Suggested Project Structure

```text
CloudForge/
│
├── README.md
│
├── app/
│   ├── src/
│   ├── include/
│   └── tests/
│
├── docker/
│   ├── Dockerfile
│   └── compose.yaml
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── ingress.yaml
│   ├── configmap.yaml
│   └── pvc.yaml
│
├── infrastructure/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── build.yml
│
├── monitoring/
│
└── docs/
```

The project is an educational platform and should not be treated as production-ready infrastructure without further security, reliability and operational work. 📌

---

# 47. AKTU Examination Preparation 🎓

## Important Theory Questions

1. Define cloud computing. ☁️
2. Explain the characteristics of cloud computing. 📚
3. Differentiate IaaS, PaaS and SaaS. 🧩
4. Explain public, private and hybrid cloud. 🌍
5. Define virtualisation. 💻
6. Explain Type 1 and Type 2 hypervisors. ⚙️
7. What is a virtual machine? 🖥️
8. Define containerisation. 📦
9. Differentiate containers and virtual machines. ⚖️
10. Explain Linux namespaces. 🧩
11. Explain cgroups. ⚙️
12. What is a container image? 📦
13. Explain Docker architecture. 🐳
14. Explain Dockerfile instructions. 📜
15. Explain Docker image layers. 🧅
16. What is a multi-stage Docker build? 🏗️
17. Explain Docker volumes. 💾
18. Explain Docker networking. 🌐
19. What is Docker Compose? 🎼
20. Define container orchestration. 🎼
21. Explain Kubernetes architecture. ☸️
22. Explain Kubernetes control-plane components. 🧠
23. Explain worker-node components. 🖥️
24. What is a Pod? 📦
25. Explain ReplicaSets and Deployments. 🔄
26. Explain Kubernetes Services. 🌐
27. Differentiate ClusterIP, NodePort and LoadBalancer. ⚖️
28. Explain ConfigMaps and Secrets. 🔐
29. Explain PersistentVolumes and PersistentVolumeClaims. 💾
30. Explain Kubernetes scheduling. ⚖️
31. Differentiate horizontal and vertical scaling. 📈
32. Explain Kubernetes probes. 🩺
33. Define CI/CD. 🚀
34. Explain Infrastructure as Code. 🏗️
35. Explain Terraform workflow. 📜
36. What is configuration management? 🔧
37. Explain cloud networking. 🌐
38. Explain serverless computing. ⚡
39. Explain observability. 🔍
40. Explain blue-green and canary deployment. 🔄

## Important Practical Questions

- Write a Dockerfile for a C++ application. 🐳
- Build and run a container image. 📦
- Explain Docker volume creation. 💾
- Create a Docker bridge network. 🌐
- Write a Docker Compose configuration. 🎼
- Write a Kubernetes Pod manifest. ☸️
- Write a Kubernetes Deployment manifest. 🚀
- Create a Kubernetes Service. 🔌
- Configure resource requests and limits. ⚙️
- Configure application probes. 🩺
- Write a basic Terraform configuration. 🏗️
- Create a basic GitHub Actions workflow. 🐙

---

# 48. GATE and Competitive Engineering Preparation 🧠

The exact examinable scope should always be checked against the official syllabus for the relevant examination. 📌

Important foundational connections include:

- Operating systems and process isolation. 🐧
- Computer networks and IP addressing. 🌐
- Virtualisation. 💻
- Resource scheduling. ⚖️
- Distributed systems. 🤝
- Storage systems. 💾
- Algorithms and complexity. 🧮
- Reliability engineering. 🛡️

## Practice Questions

**Q1.** Which Linux mechanism provides process isolation through separate process-ID views? 🤔

**Answer:** PID namespaces. 🧠

**Q2.** Which Linux mechanism accounts for and controls resource usage by process groups? 🤔

**Answer:** Control groups. ⚙️

**Q3.** What is the smallest deployable Kubernetes unit? 🤔

**Answer:** Pod. 📦

**Q4.** Which Kubernetes component selects nodes for unscheduled Pods? 🤔

**Answer:** Scheduler. ⚖️

**Q5.** What is the primary purpose of a Kubernetes Service? 🤔

**Answer:** To provide a stable network abstraction for accessing selected workloads. 🌐

**Q6.** What does a readiness probe determine? 🤔

**Answer:** Whether an application is ready to receive traffic. 🚦

**Q7.** What does Infrastructure as Code provide? 🤔

**Answer:** Version-controlled, repeatable and automatable infrastructure definitions. 🏗️

**Q8.** What is the purpose of a container registry? 🤔

**Answer:** To store and distribute container images. 📦

---

# 49. Industry and Open-Source Engineering Preparation 🌿

Cloud engineering connects many areas of computer science. 🧠

| CSE Domain | Cloud Engineering Connection |
|---|---|
| Operating Systems | Namespaces, cgroups and process isolation |
| Computer Networks | VPCs, routing, DNS and load balancing |
| DBMS | Managed databases and persistent storage |
| Computer Architecture | Virtual CPUs and resource scheduling |
| Distributed Systems | Replication and orchestration |
| DSA | Scheduling, queues, graphs and resource allocation |
| Software Engineering | CI/CD and testing |
| Cybersecurity | IAM, secrets and supply-chain security |

## Open-Source Projects Worth Exploring

- [Kubernetes](https://github.com/kubernetes/kubernetes?utm_source=chatgpt.com) — Container orchestration and distributed control-plane engineering. ☸️
- [Docker Moby](https://github.com/moby/moby?utm_source=chatgpt.com) — Container platform internals. 🐳
- [containerd](https://github.com/containerd/containerd?utm_source=chatgpt.com) — Container runtime and lifecycle management. 📦
- [Terraform](https://github.com/hashicorp/terraform?utm_source=chatgpt.com) — Infrastructure as Code. 🏗️
- [Prometheus](https://github.com/prometheus/prometheus?utm_source=chatgpt.com) — Metrics collection and monitoring. 📊
- [OpenTelemetry](https://github.com/open-telemetry/opentelemetry-collector?utm_source=chatgpt.com) — Observability instrumentation and telemetry pipelines. 🔍

## Suggested Engineering Progression

1. Understand Linux processes and namespaces. 🐧
2. Learn container execution and image construction. 📦
3. Understand networking and persistent storage. 🌐
4. Build multi-container applications. 🎼
5. Learn Kubernetes architecture. ☸️
6. Understand deployment and scaling. 📈
7. Automate builds and releases. 🚀
8. Learn Infrastructure as Code. 🏗️
9. Study observability and security. 🔐
10. Contribute to open-source infrastructure projects. 🌿

---

# 50. Thinking Skills Laboratory 🧠

### Challenge 1 — Containers

Why do containers usually start faster than traditional virtual machines? 🤔

**Answer:** Ordinary containers use the host kernel rather than booting a separate guest operating system, reducing startup work in many cases. ⚡

### Challenge 2 — Namespaces

What is the difference between a PID namespace and a network namespace? 🤔

**Answer:** PID namespaces isolate process-ID views, while network namespaces isolate networking resources and views. 🌐

### Challenge 3 — Cgroups

Can namespaces alone prevent a container from consuming excessive memory? 🤔

**Answer:** No, resource accounting and limits are handled through mechanisms such as cgroups, subject to configuration. 💾

### Challenge 4 — Docker Images

What is the difference between a Docker image and a running container? 🤔

**Answer:** An image is a packaged blueprint, while a container is a running or created instance based on that image. 📦

### Challenge 5 — Persistent Storage

Why should a database not rely solely on a container's writable filesystem? 🤔

**Answer:** Container replacement or recreation can remove its writable-layer data, so important data should use appropriate persistent storage. 💾

### Challenge 6 — Kubernetes

Why does Kubernetes use Deployments instead of relying only on manually created Pods? 🤔

**Answer:** Deployments provide declarative replica management and controlled application updates through ReplicaSets. 🔄

### Challenge 7 — Service Discovery

Why are Services useful when Pods can be recreated? 🤔

**Answer:** Services provide stable access to changing sets of Pod endpoints. 🌐

### Challenge 8 — Resource Management

Why are resource requests important when scheduling Pods? 🤔

**Answer:** They help the scheduler determine whether a node has sufficient allocatable resources for a workload. ⚖️

### Challenge 9 — CI/CD

Why should automated tests run before a production deployment? 🤔

**Answer:** They provide early evidence that a change meets expected behaviour and reduce the risk of releasing known defects. 🧪

### Challenge 10 — Infrastructure as Code

Why is manually creating infrastructure less reproducible than defining it in code? 🤔

**Answer:** Manual steps can be inconsistent and difficult to audit, while version-controlled definitions can be reviewed and applied repeatedly. 📜

### Challenge 11 — Canary Deployment

Why should a new version receive only a small amount of traffic initially? 🤔

**Answer:** A limited rollout reduces the initial impact of a defect and allows engineers to evaluate behaviour before expanding the release. 🐤

### Challenge 12 — Cloud Security

Why should a container not automatically receive root privileges? 🤔

**Answer:** Excessive privileges increase the possible impact of application compromise or configuration mistakes. 🔐

### Challenge 13 — Observability

Why are distributed traces useful when logs already exist? 🤔

**Answer:** Traces connect work across services and help identify where a request spent time or failed. 🔍

### Challenge 14 — Cost Engineering

Why can adding more servers sometimes make an application more expensive without making it faster? 🤔

**Answer:** The actual bottleneck may be the database, network or another shared resource rather than application-server capacity. 📊

### Challenge 15 — Infrastructure Reliability

Why should a deployment pipeline include rollback capability? 🤔

**Answer:** It provides a controlled way to return to a previous release when the new version causes unacceptable problems. 🛡️

---

# 51. Mini Assessment 📝

### Q1

What is IaaS? ☁️

A. Infrastructure delivered as a service.  
B. A programming language.  
C. A database query.  
D. A sorting algorithm.

### Q2

What does a hypervisor manage? 💻

A. Virtual machines.  
B. HTML files.  
C. Database tables.  
D. Network packets only.

### Q3

What do Linux namespaces provide? 🧩

A. Isolation of selected resource views.  
B. Automatic code compilation.  
C. Data compression.  
D. Database indexing.

### Q4

What are cgroups primarily used for? ⚙️

A. Resource accounting and control.  
B. File encryption.  
C. DNS resolution.  
D. Image compression.

### Q5

What is a container image? 📦

A. A packaged blueprint used to create containers.  
B. A running process only.  
C. A physical disk.  
D. A network cable.

### Q6

Which Docker command builds an image? 🐳

A. `docker build`  
B. `docker compile`  
C. `docker create-image-file`  
D. `docker install-image`

### Q7

What is the smallest deployable Kubernetes unit? ☸️

A. Pod.  
B. Cluster.  
C. Deployment.  
D. Node.

### Q8

Which Kubernetes component schedules Pods onto nodes? ⚖️

A. Scheduler.  
B. Kubelet.  
C. Container image.  
D. ConfigMap.

### Q9

What does a Kubernetes Service provide? 🌐

A. Stable network access to selected workloads.  
B. Source-code compilation.  
C. Hardware manufacturing.  
D. Automatic database backup in every configuration.

### Q10

What does a Deployment manage? 🚀

A. Application rollout and ReplicaSets.  
B. Physical network cables.  
C. CPU manufacturing.  
D. DNS root servers.

### Q11

What is a PersistentVolumeClaim? 💾

A. A request for storage.  
B. A container image.  
C. A CPU scheduling algorithm.  
D. A network firewall.

### Q12

What is the purpose of a readiness probe? 🚦

A. Determine whether a workload is ready to receive traffic.  
B. Restart every container periodically.  
C. Encrypt application data.  
D. Increase CPU frequency.

### Q13

What is Infrastructure as Code? 🏗️

A. Managing infrastructure using machine-readable definitions.  
B. Writing only frontend CSS.  
C. Manually configuring every server.  
D. A data compression method.

### Q14

What is the purpose of Terraform state? 📜

A. Track information about Terraform-managed resources.  
B. Store browser history.  
C. Compile C++ code.  
D. Replace application logs.

### Q15

What is a canary deployment? 🐤

A. Releasing a new version to a limited portion of traffic first.  
B. Deleting every server.  
C. Disabling monitoring.  
D. Replacing the database schema without testing.

## Answer Key

| Question | Answer |
|---|---|
| Q1 | A |
| Q2 | A |
| Q3 | A |
| Q4 | A |
| Q5 | A |
| Q6 | A |
| Q7 | A |
| Q8 | A |
| Q9 | A |
| Q10 | A |
| Q11 | A |
| Q12 | A |
| Q13 | A |
| Q14 | A |
| Q15 | A |

---

# 52. Module 46 Completion Checklist ✅

## Cloud Fundamentals

- [ ] Understand cloud computing. ☁️
- [ ] Understand IaaS, PaaS and SaaS. 🧩
- [ ] Understand public cloud. 🌍
- [ ] Understand private cloud. 🏢
- [ ] Understand hybrid cloud. 🔗
- [ ] Understand multi-cloud. 🌐

## Virtualisation and Containers

- [ ] Understand virtual machines. 💻
- [ ] Understand hypervisors. ⚙️
- [ ] Understand containers. 📦
- [ ] Understand Linux namespaces. 🧩
- [ ] Understand cgroups. 🐧
- [ ] Understand container runtimes. 🐳
- [ ] Understand images and containers. 📦
- [ ] Build a Docker image. 🏗️
- [ ] Write a Dockerfile. 📜
- [ ] Understand image layers. 🧅
- [ ] Understand multi-stage builds. 🏗️
- [ ] Understand volumes. 💾
- [ ] Understand container networking. 🌐
- [ ] Build a Compose application. 🎼
- [ ] Understand container security. 🔐

## Kubernetes

- [ ] Understand orchestration. 🎼
- [ ] Understand cluster architecture. ☸️
- [ ] Understand control-plane components. 🧠
- [ ] Understand worker nodes. 🖥️
- [ ] Understand Pods. 📦
- [ ] Understand ReplicaSets. 🔄
- [ ] Understand Deployments. 🚀
- [ ] Understand Services. 🌐
- [ ] Understand Ingress. 🚪
- [ ] Understand Gateway API. 🛣️
- [ ] Understand ConfigMaps. 📜
- [ ] Understand Secrets. 🔐
- [ ] Understand PersistentVolumes. 💾
- [ ] Understand PersistentVolumeClaims. 📦
- [ ] Understand scheduling. ⚖️
- [ ] Understand resource requests and limits. 📊
- [ ] Understand autoscaling. 📈
- [ ] Configure health probes. 🩺

## DevOps and Infrastructure Automation

- [ ] Understand CI. 🧪
- [ ] Understand Continuous Delivery. 🚀
- [ ] Understand Continuous Deployment. ⚡
- [ ] Build a GitHub Actions workflow. 🐙
- [ ] Understand container registries. 📦
- [ ] Understand deployment strategies. 🔄
- [ ] Understand Infrastructure as Code. 🏗️
- [ ] Understand Terraform. 📜
- [ ] Understand Terraform state. 💾
- [ ] Understand configuration management. 🔧
- [ ] Understand Ansible. 🧩
- [ ] Understand idempotency. 🔁

## Production Engineering

- [ ] Understand cloud networking. 🌐
- [ ] Understand cloud storage. 💾
- [ ] Understand serverless computing. ⚡
- [ ] Understand IAM. 🔐
- [ ] Understand observability. 🔍
- [ ] Understand metrics, logs and traces. 📊
- [ ] Understand capacity planning. 📈
- [ ] Understand cloud cost optimisation. 💳
- [ ] Understand rollback strategies. 🛡️
- [ ] Complete CloudForge. 🚀

---

# 53. Final Mental Model — From Code to Cloud 🌌

```text
                   YOUR CODE
                       |
                       v
                VERSION CONTROL
                       |
                       v
                 CI PIPELINE
                       |
                       v
                 AUTOMATED TESTS
                       |
                       v
                CONTAINER IMAGE
                       |
                       v
                IMAGE REGISTRY
                       |
                       v
              CONTAINER ORCHESTRATOR
                       |
          +------------+------------+
          |            |            |
          v            v            v
        NODE A       NODE B       NODE C
          |            |            |
          v            v            v
        PODS         PODS         PODS
          |            |            |
          +------------+------------+
                       |
                       v
                 NETWORK SERVICES
                       |
                       v
                 DATA AND STORAGE
                       |
                       v
                MONITORING SYSTEM
                       |
                       v
              AUTOMATED OPERATIONS
```

## Remember These Mental Models ❤️

| Concept | Remember It As |
|---|---|
| Cloud Computing | Renting computing resources through a network. ☁️ |
| IaaS | Renting infrastructure. 🖥️ |
| PaaS | Renting an application platform. ⚙️ |
| SaaS | Using complete software. 💻 |
| Virtualisation | Creating virtual computers. 🧩 |
| Hypervisor | Managing virtual machines. 🧠 |
| Container | Isolated application execution environment. 📦 |
| Namespace | Isolating what processes can see. 👀 |
| Cgroups | Controlling and accounting for resources. ⚖️ |
| Dockerfile | Instructions for building an image. 📜 |
| Image | Packaged application blueprint. 📦 |
| Container | Running image instance. 🚀 |
| Volume | Persistent container storage. 💾 |
| Docker Compose | Defining multiple related containers. 🎼 |
| Orchestration | Managing many containers automatically. 🤖 |
| Kubernetes | Container orchestration platform. ☸️ |
| Pod | Smallest deployable Kubernetes unit. 📦 |
| ReplicaSet | Maintaining the desired number of Pods. 🔄 |
| Deployment | Managing application releases and replicas. 🚀 |
| Service | Stable network access to workloads. 🌐 |
| Ingress | HTTP/HTTPS entry routing into a cluster. 🚪 |
| ConfigMap | Non-confidential application configuration. 📜 |
| Secret | Sensitive configuration data. 🔐 |
| PVC | Request for persistent storage. 💾 |
| Scheduler | Selecting suitable nodes for Pods. ⚖️ |
| HPA | Automatically adjusting Pod replica count. 📈 |
| CI/CD | Automating software delivery. 🧪 |
| Registry | Storing and distributing images. 📦 |
| Terraform | Describing infrastructure as code. 🏗️ |
| Ansible | Automating machine configuration. 🔧 |
| Blue-Green | Switching between two release environments. 🔄 |
| Canary | Releasing gradually to a small audience. 🐤 |
| Observability | Understanding system behaviour. 🔍 |
| IAM | Controlling identities and permissions. 🔐 |
| Serverless | Running code without managing the underlying servers directly. ⚡ |

---

# Module 46 — Advanced Cloud Infrastructure, Container Orchestration, Distributed Deployment & Infrastructure Automation ☁️

**Stage:** VII — Advanced Concepts 🧠  
**Previous Module:** Module 45 — Advanced Reliability Engineering, Fault-Tolerant Computing, Distributed Storage & Large-Scale System Architecture 🛡️  
**Next Module:** Module 47 — Advanced Platform Engineering, GitOps, Service Mesh, Cloud-Native Security & Production Operations 🚀

## Final Engineering Challenge 🚀

Build CloudForge and deploy a containerised application through an automated pipeline. 🧪

Your system should build an image, test the application, publish the image, deploy it using Kubernetes and expose it through a controlled network endpoint. ☸️

Then deliberately test what happens when a container crashes, a new version fails its health check or an application needs to scale. 🛡️

The goal is not merely to get an application running on a server. 🧠

The goal is to understand the complete journey from source code to reproducible, monitored and maintainable infrastructure. 🌍

## Ten Principles to Remember ❤️

1. Cloud computing provides access to infrastructure and managed services. ☁️
2. Virtualisation creates virtual computing environments. 💻
3. Containers package applications into isolated execution environments. 📦
4. Namespaces and cgroups are fundamental Linux container mechanisms. 🐧
5. Container orchestration automates workload management. 🎼
6. Kubernetes continuously reconciles actual state toward desired state. ☸️
7. CI/CD makes software delivery repeatable. 🚀
8. Infrastructure as Code makes infrastructure reviewable and reproducible. 🏗️
9. Security, observability and cost management are core infrastructure responsibilities. 🔐
10. Production engineering means understanding not only how software starts, but also how it scales, fails, recovers and evolves. 🌍

**Congratulations, engineer! 😭🚀 You have moved from understanding individual programs to understanding the infrastructure that allows software systems to operate at global scale.** ❤️
