# MySQL L5 — Operate 🏭
# Module 01 — Production Infrastructure, Security, Deployment and High Availability 🛡️

> 🎯 Tier: A — Deep Database Engineering  
> 📚 Level: L5 — Operate  
> 🗄️ Technology: MySQL  
> 🧩 Module: 01 of 05  
> 🏗️ Domain: Production Infrastructure, Deployment, Security and High Availability  
> 🚀 Goal: Learn how to deploy and prepare a secure, reliable, production-style MySQL database environment.

---

# 1. Welcome to Production Database Engineering 🚀

Imagine tumne ek university management application develop ki hai. 🎓

Students register kar rahe hain, teachers courses upload kar rahe hain aur users examinations de rahe hain. ❤️

Application development environment mein perfectly work kar rahi hai. 😎

Lekin ab university ke 10,000 students ek saath application access karne lagte hain. 😵‍💫

Suddenly:

- Database connections increase ho jaate hain. 🔌
- CPU usage badhne lagta hai. 🔥
- Queries slow ho jaati hain. 🐌
- Storage consumption increase hota hai. 💽
- Application requests timeout hone lagti hain. 🚨

Ab problem sirf SQL ki nahi hai. 🧠

Problem infrastructure, configuration, security, networking aur reliability ki hai. 🏗️

**Yahi production database engineering ka actual battlefield hai.** ⚔️

## 1.1 Development database vs Production database

Pehle dono environments ka difference samjho. 👇

| Development database | Production database |
|---|---|
| Learning aur testing ke liye | Real users aur business operations ke liye |
| Limited data | Potentially large datasets |
| Few connections | Many concurrent connections |
| Relaxed security | Strict security requirements |
| Manual configuration acceptable | Controlled configuration management |
| Restart karna easy | Availability requirements important |
| Test data | Valuable business data |
| Failures usually manageable | Failures can affect real users |

### Visualise this difference 🧠

```text
       DEVELOPMENT ENVIRONMENT
       -----------------------
       Developer
           |
           v
       Application
           |
           v
       MySQL
           |
           v
       Test Data


       PRODUCTION ENVIRONMENT
       ----------------------
       Real Users
           |
           v
       Application Servers
           |
           v
       Connection Pool
           |
           v
       Network / Security Layer
           |
           v
       MySQL Infrastructure
           |
      +----+----+
      |         |
      v         v
    Backup   Monitoring
```

Development mein tum primarily application behaviour test karte ho. 🧪

Production mein tumhe application ke saath complete database infrastructure ki responsibility leni hoti hai. 🏭

---

# 2. What Exactly Is Production Infrastructure? 🏗️

Production infrastructure woh complete environment hai jo database ko execute, store, protect aur serve karne mein help karta hai. 🧠

Is infrastructure mein multiple components hote hain. 👇

```text
                  PRODUCTION DATABASE
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
     COMPUTE           STORAGE           NETWORK
       |                 |                 |
       v                 v                 v
      CPU              SSD/HDD          Connectivity
      RAM              Filesystem       Firewall
      OS               Data Files       TLS
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                    MYSQL SERVER
                         |
                         v
                   APPLICATION DATA
```

Let's understand every component. 🔍

## 2.1 CPU — Database ka processing engine 🧠

CPU database ke instructions execute karta hai. ⚙️

For example, consider this query:

```sql
SELECT *
FROM students
WHERE department_id = 10;
```

MySQL ko query process karni hogi, available access paths evaluate karne honge aur required records retrieve karne honge. 🔍

CPU is processing mein important role play karta hai. 🖥️

### CPU pressure kab badhta hai? 🔥

- Complex queries execute hone par.
- Large sorting operations ke time.
- Heavy aggregation ke time.
- High concurrent workload ke time.
- Expensive joins ke time.
- Excessive background processing ke time.

### CPU engineering principle

More CPU cores automatically better database performance guarantee nahi karte. ⚠️

Query design, locking, storage latency, memory availability aur workload distribution bhi performance affect karte hain. 🧠

## 2.2 RAM — Database ki working memory 🧠

RAM temporary working memory provide karti hai. ⚡

InnoDB ka Buffer Pool iska important example hai. 💡

Imagine tum ek library mein kaam kar rahe ho. 📚

Har baar book lene ke liye warehouse jaana expensive hoga. 😵

Isliye tum frequently used books apni desk par rakhte ho. 😎

Database bhi similar principle use karta hai. 🧠

Frequently accessed data pages memory mein available ho sakte hain, jisse storage access reduce hota hai. 🚀

```text
             APPLICATION QUERY
                    |
                    v
              INNODB ENGINE
                    |
                    v
              BUFFER POOL
                    |
           +--------+--------+
           |                 |
           v                 v
        PAGE HIT          PAGE MISS
           |                 |
           v                 v
      Read from RAM     Read from Storage
           |                 |
           |                 v
           |            Load Page into RAM
           |                 |
           +--------+--------+
                    |
                    v
               QUERY WORK
```

A buffer pool hit means the required page is available in the buffer pool. 🎯

A miss may require reading the page from storage. 💽

Important: Buffer Pool hit ratio alone complete database performance measure nahi hai. ⚠️

## 2.3 Storage — Permanent data ka ghar 💾

Storage database files ko persistently maintain karta hai. 🏠

Important storage components include:

- Data files.
- Tablespaces.
- Redo logs.
- Undo-related storage.
- Binary logs.
- Temporary files.
- System metadata.

### HDD vs SSD

| Property | HDD | SSD |
|---|---|---|
| Technology | Magnetic storage | Flash memory |
| Random access | Generally slower | Generally faster |
| Mechanical parts | Yes | No |
| Latency | Generally higher | Generally lower |
| Cost per capacity | Often lower | Often higher |

Production databases commonly benefit from SSD storage, especially when random I/O performance matters. 🚀

But SSD label alone does not guarantee suitable production storage. ⚠️

You must evaluate:

- Random read/write IOPS.
- Sequential throughput.
- Read/write latency.
- Endurance.
- Capacity.
- Durability characteristics.
- Storage failure protection.

## 2.4 Network — Application aur database ke beech communication 🌐

MySQL client-server architecture use karta hai. 🧠

Application database server ko network ke through requests bhejti hai. 📡

```text
       APPLICATION SERVER
              |
              |
        SQL / Protocol
              |
              v
          NETWORK
              |
              v
         MYSQL SERVER
              |
              v
          INNODB
```

Network problems can cause:

- Connection timeouts.
- Connection failures.
- Increased query response time.
- Interrupted communication.
- Replication delays.

Database performance investigate karte waqt network ko ignore mat karna. ⚠️

---

# 3. Operating System and MySQL Infrastructure 🖥️

MySQL directly hardware par operate nahi karta. 🧠

It runs inside an operating system environment. 🏗️

For example:

```text
              PHYSICAL HARDWARE
                      |
                      v
                OPERATING SYSTEM
                      |
           +----------+----------+
           |                     |
           v                     v
       FILESYSTEM             NETWORK
           |                     |
           +----------+----------+
                      |
                      v
                  MYSQL SERVER
                      |
                      v
                   INNODB
```

## 3.1 Operating system responsibilities

Operating system provides:

1. Process management.
2. Memory management.
3. File management.
4. Networking.
5. Device access.
6. Permissions.
7. Resource scheduling.

MySQL relies on these facilities. ⚙️

## 3.2 MySQL process

MySQL Server generally runs as a background service. 🖥️

On Linux, its service is commonly managed using systemd. 🐧

Check service status:

```bash
sudo systemctl status mysql
```

On some distributions or packages, the service may be named `mysqld` instead. ⚠️

Start the service:

```bash
sudo systemctl start mysql
```

Stop the service:

```bash
sudo systemctl stop mysql
```

Restart the service:

```bash
sudo systemctl restart mysql
```

Enable automatic startup:

```bash
sudo systemctl enable mysql
```

Check the service name installed on your system before executing these commands. 🔍

## 3.3 Important operational distinction

Starting a service and making it production-ready are two different things. ⚠️

```text
MYSQL SERVICE STARTED
         |
         v
CAN CLIENT CONNECT?
         |
         v
IS AUTHENTICATION SECURE?
         |
         v
IS STORAGE HEALTHY?
         |
         v
ARE BACKUPS CONFIGURED?
         |
         v
IS MONITORING AVAILABLE?
         |
         v
OPERATIONALLY PREPARED?
```

A running process is not proof of a healthy production database. 🧠

---

# 4. Production Environment Design 🏛️

Before deployment, define where your database will operate. 📐

Three common environment categories are:

| Environment | Purpose |
|---|---|
| Development | Build and test features |
| Staging | Validate production-like behaviour |
| Production | Serve actual users |

## 4.1 Development environment

Used by developers during implementation. 👨‍💻

Example:

```text
Developer Laptop
      |
      v
Application
      |
      v
Local MySQL
```

## 4.2 Staging environment

Staging should resemble production sufficiently to validate important deployment behaviour. 🧪

Example:

```text
       STAGING ENVIRONMENT
               |
       +-------+-------+
       |               |
       v               v
    Backend          MySQL
       |
       v
 Integration Tests
```

## 4.3 Production environment

Production serves actual users and real data. 🏭

Its security, monitoring, access control and recovery requirements are more demanding. 🛡️

## 4.4 Environment separation

Never casually connect development scripts to production credentials. 🚨

A safer conceptual arrangement is:

```text
              CONFIGURATION
                    |
          +---------+---------+
          |         |         |
          v         v         v
         DEV      STAGING     PROD
          |         |         |
          v         v         v
        DB-DEV    DB-TEST   DB-PROD
```

Each environment should have separately controlled credentials and access policies. 🔐

---

# 5. MySQL Installation and Deployment Engineering 🚀

Now we move from architecture to actual deployment. 🛠️

## 5.1 What is deployment?

Deployment means preparing and placing a software system into an environment where it can operate. 🏗️

For MySQL, deployment includes:

1. Selecting a supported version.
2. Preparing the operating system.
3. Installing MySQL.
4. Configuring the server.
5. Preparing storage.
6. Creating administrative access.
7. Applying security controls.
8. Validating connectivity.
9. Configuring backups and monitoring.
10. Documenting operational procedures.

## 5.2 MySQL deployment approaches

There are several ways to deploy MySQL. 🧠

### Approach A — Native installation

Install MySQL directly on the operating system. 🖥️

Advantages:

- Direct OS integration.
- Straightforward service management.
- Useful for learning system administration.
- No container abstraction required.

Limitations:

- Environment management can become difficult.
- Version isolation requires additional work.
- Multiple deployments need careful configuration.

### Approach B — Container-based deployment

Run MySQL inside a container. 📦

Example architecture:

```text
             HOST OPERATING SYSTEM
                      |
                      v
                 CONTAINER ENGINE
                      |
                      v
                MYSQL CONTAINER
                      |
                      v
                MYSQL SERVER
                      |
                      v
                PERSISTENT VOLUME
```

Advantages:

- Reproducible environments.
- Easier version isolation.
- Convenient development labs.
- Consistent deployment configuration.

Limitations:

- Containerisation does not automatically provide high availability.
- Persistent storage must be configured correctly.
- Resource limits and networking still require planning.
- Container data can be lost if storage is configured incorrectly.

### Approach C — Managed database service

A cloud provider operates the underlying database infrastructure. ☁️

The provider may manage some responsibilities such as automated backups, infrastructure maintenance and failover, depending on the service and configuration. 🛠️

However, application security, query design, schema management, access policy and recovery verification remain important responsibilities. 🧠

---

# 6. Selecting a MySQL Version and Configuration ⚙️

Database versions matter because features, defaults, compatibility and security behaviour can change. 🔍

## 6.1 Version selection

Before selecting a release, evaluate:

- Support lifecycle.
- Security updates.
- Application compatibility.
- Connector compatibility.
- Replication compatibility.
- Available features.
- Upgrade path.
- Operational tooling.

Do not select a production version merely because it is the newest available version. ⚠️

Use an appropriate supported release compatible with your application and deployment environment. 🛡️

## 6.2 Inspect your installed version

Connect to MySQL:

```bash
mysql -u root -p
```

Then execute:

```sql
SELECT VERSION();
```

Inspect server information:

```sql
SHOW VARIABLES LIKE 'version%';
```

Inspect important settings:

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';

SHOW VARIABLES LIKE 'max_connections';

SHOW VARIABLES LIKE 'innodb_flush_log_at_trx_commit';
```

## 6.3 Configuration files

MySQL configuration is commonly stored in option files. 📄

On Linux, common locations include:

```text
/etc/my.cnf
/etc/mysql/my.cnf
/etc/mysql/mysql.conf.d/
```

Actual paths depend on the distribution and installation method. ⚠️

Inspect configuration sources using:

```bash
mysqld --verbose --help
```

MySQL also supports options that can override values from configuration files. 🧠

## 6.4 Important production configuration variables

### A. innodb_buffer_pool_size

Controls the InnoDB Buffer Pool size. 🧠

The Buffer Pool caches frequently accessed InnoDB pages. ⚡

Example inspection:

```sql
SHOW VARIABLES LIKE 'innodb_buffer_pool_size';
```

Its value must be chosen according to:

- Total available memory.
- MySQL workload.
- Operating system memory requirements.
- Other running processes.
- Deployment architecture.

Do not allocate nearly all system RAM to MySQL on a machine that also runs other important services. ⚠️

### B. max_connections

Defines the configured maximum number of simultaneous client connections. 🔌

Inspect:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

A larger value does not automatically increase throughput. ⚠️

Every connection can consume resources, and excessive concurrency may increase memory pressure and contention. 🧠

### C. innodb_flush_log_at_trx_commit

Controls important InnoDB redo-log flushing behaviour. 💾

Common values:

| Value | General behaviour |
|---|---|
| 0 | Redo log writing and flushing are performed periodically |
| 1 | Redo log is written and flushed at each transaction commit |
| 2 | Redo log is written at commit and flushed periodically |

Value `1` is commonly used when stronger transaction durability is required. 🛡️

Actual durability also depends on operating-system, filesystem, storage-device and hardware behaviour. ⚠️

### D. sync_binlog

Controls binary log synchronisation behaviour. 📜

A commonly used value for stronger binary-log durability is `1`, subject to the actual storage and deployment characteristics. 🛡️

### E. innodb_redo_log_capacity

Controls the configured total capacity for InnoDB redo logs in modern MySQL versions. 🔄

Redo logs support crash recovery and durability. 💾

Configuration recommendations must be validated against the installed MySQL release and workload. ⚠️

---

# 7. Production Storage and Filesystem Engineering 💽

Database storage is not simply a place to save files. 🧠

It directly affects performance, recovery and availability. 🏗️

## 7.1 MySQL data directory

The data directory contains important database storage files. 📁

Inspect the configured location:

```sql
SHOW VARIABLES LIKE 'datadir';
```

Example output may resemble:

```text
/var/lib/mysql/
```

The actual location varies by installation. ⚠️

Never move or manipulate an active MySQL data directory casually. 🚨

## 7.2 Storage capacity planning

Suppose your database currently uses 20 GB. 📦

Its size increases as users create records, indexes grow and logs accumulate. 📈

A simplified storage model is:

```text
TOTAL STORAGE REQUIREMENT
          |
          +---- DATA FILES
          |
          +---- INDEXES
          |
          +---- REDO / UNDO STORAGE
          |
          +---- BINARY LOGS
          |
          +---- TEMPORARY FILES
          |
          +---- BACKUPS
          |
          +---- OPERATIONAL HEADROOM
```

Do not assume the database's current table size represents its complete storage requirement. ⚠️

## 7.3 Inspect disk usage on Linux

```bash
df -h
```

This displays filesystem capacity and usage. 🔍

Inspect directory usage:

```bash
du -sh /var/lib/mysql
```

Use the correct data directory for your installation. ⚠️

Inspect block devices:

```bash
lsblk
```

## 7.4 Why disk exhaustion is dangerous

Imagine MySQL needs to write important files but the filesystem has no free space. 😵

Possible consequences include:

- Write failures.
- Failed transactions.
- Binary logging problems.
- Temporary table failures.
- Backup failures.
- Service instability.

Disk monitoring is therefore an operational requirement. 🛡️

---

# 8. Production Security Architecture 🔐

Security is not a final decoration added after deployment. 🧠

It must be designed into the database environment from the beginning. 🏗️

## 8.1 Authentication vs Authorisation

These concepts are different. ⚠️

### Authentication

Authentication answers:

**Who are you?** 👤

Example:

A user provides a username and valid authentication credentials. 🔑

### Authorisation

Authorisation answers:

**What are you allowed to do?** 🛡️

Example:

A student can view their own learning records but cannot modify university-wide administrative settings. 🎓

Visualise:

```text
              USER
               |
               v
         AUTHENTICATION
               |
               v
          IDENTITY VERIFIED
               |
               v
          AUTHORISATION
               |
               v
         CHECK PERMISSIONS
               |
         +-----+-----+
         |           |
         v           v
       ALLOW       DENY
```

## 8.2 Principle of Least Privilege

This is one of the most important security principles. 🛡️

A user or application should receive only the permissions necessary to perform its job. 🎯

Imagine an application only needs to read course information. 📚

Why should it have permission to delete every database table? 😭

It should not. 🚫

### Example

Create a dedicated application account:

```sql
CREATE USER 'dhritii_app'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';
```

Grant only the permissions required by the application:

```sql
GRANT SELECT, INSERT, UPDATE
ON dhritii_db.*
TO 'dhritii_app'@'localhost';
```

Inspect its grants:

```sql
SHOW GRANTS FOR 'dhritii_app'@'localhost';
```

The password shown above is a placeholder. Use a unique secret managed outside source code. 🔐

## 8.3 Separate administrative and application accounts

A production system should not use its most privileged administrative account for ordinary application queries. ⚠️

A safer conceptual structure:

```text
              MYSQL ACCOUNTS
                    |
          +---------+---------+
          |         |         |
          v         v         v
       ADMIN       APP      READONLY
          |         |         |
          v         v         v
      DBA Tasks  App Tasks  Reporting
```

Each account should have a clearly defined purpose. 🎯

## 8.4 MySQL account identity: user and host

In MySQL, an account is represented using both a username and a host component. 🧠

For example:

```sql
'dhritii_app'@'localhost'
```

and:

```sql
'dhritii_app'@'10.0.0.15'
```

are distinct account identities. 🔍

The host component controls where the account can connect from. 🌐

Avoid unnecessarily broad host access such as `%` when a narrower restriction is possible. ⚠️

## 8.5 Authentication plugins

Modern MySQL installations commonly use `caching_sha2_password` as the default authentication plugin. 🔐

Other plugins and compatibility behaviours depend on the MySQL release and configuration. 🧠

Inspect account information using appropriate administrative privileges:

```sql
SELECT user, host, plugin
FROM mysql.user;
```

Do not expose authentication metadata unnecessarily to application accounts. 🛡️

## 8.6 TLS — Protect communication 🔒

Imagine a user sends database credentials through a network. 🌐

Without appropriate transport protection, network communication may be exposed to interception. 🚨

TLS helps protect communication between supported MySQL clients and servers. 🛡️

Conceptually:

```text
       APPLICATION
            |
            |
       ENCRYPTED TLS
            |
            v
        MYSQL SERVER
```

TLS provides protection for data in transit. 🔐

It does not replace account permissions, endpoint security or encryption at rest. ⚠️

### Inspect TLS configuration

```sql
SHOW VARIABLES LIKE 'require_secure_transport';
```

Inspect session status:

```sql
SHOW SESSION STATUS LIKE 'Ssl_cipher';
```

A non-empty cipher value can indicate that the current connection is using TLS. 🔍

### Require secure transport

In an appropriately configured environment, the server can enforce secure transport using:

```ini
[mysqld]
require_secure_transport=ON
```

Before enabling this, ensure that the required certificates and client connection configuration are correctly prepared. ⚠️

## 8.7 Encryption at rest

Encryption at rest protects stored information against certain forms of unauthorised storage access. 🔐

MySQL supports encryption capabilities for relevant data and log storage, depending on release, edition, configuration and key-management integration. 🧠

Important considerations:

- Key management.
- Key rotation.
- Backup encryption.
- Encryption scope.
- Recovery compatibility.
- Access separation.

Encryption without a recoverable and properly managed key strategy can create a serious recovery problem. ⚠️

## 8.8 Secret management

Never store production database passwords directly inside public repositories. 🚨

Bad example:

```python
DB_PASSWORD = "my-production-password"
```

Better conceptual approach:

```python
import os

DB_PASSWORD = os.environ["DB_PASSWORD"]
```

Environment variables are one possible delivery mechanism, but they still need secure provisioning and access controls. 🔐

For production, dedicated secret-management systems may be more appropriate. 🛡️

---

# 9. Network Security and Database Connectivity 🌐

MySQL commonly listens for client connections on TCP port `3306`, although configuration can change this. 🔌

Check the configured port:

```sql
SHOW VARIABLES LIKE 'port';
```

## 9.1 Database exposure

Imagine your database is connected directly to the public internet. 😵‍💫

Attackers may attempt:

- Password guessing.
- Vulnerability exploitation.
- Unauthorised connection attempts.
- Resource exhaustion.

A safer architecture restricts database access to trusted application networks. 🛡️

```text
                INTERNET
                    |
                    v
                FIREWALL
                    |
                    v
              APPLICATION
                    |
                    v
              PRIVATE NETWORK
                    |
                    v
                MYSQL SERVER
```

## 9.2 Network access principles

1. Expose only necessary ports. 🔐
2. Restrict trusted source addresses. 🛡️
3. Avoid direct public database exposure when unnecessary. 🚫
4. Use TLS for protected connections. 🔒
5. Monitor connection attempts. 👀
6. Separate application and administration access. 🧠

## 9.3 Check listening sockets on Linux

```bash
sudo ss -lntp
```

This helps inspect TCP listening sockets and associated processes where permissions allow. 🔍

Do not assume that a firewall alone provides complete database security. ⚠️

---

# 10. Production Deployment Procedure 📋

Let's combine the concepts into a structured deployment process. 🚀

## 10.1 Pre-deployment checklist

Before installation:

- [ ] Select a supported MySQL version.
- [ ] Verify application compatibility.
- [ ] Prepare the operating system.
- [ ] Plan CPU and memory.
- [ ] Plan storage capacity.
- [ ] Define network access.
- [ ] Define security requirements.
- [ ] Define backup requirements.
- [ ] Prepare configuration management.
- [ ] Document deployment ownership.

## 10.2 Installation verification

After installation:

```bash
mysql --version
```

Check the service:

```bash
sudo systemctl status mysql
```

Connect:

```bash
mysql -u root -p
```

Check the server:

```sql
SELECT VERSION();

SELECT @@hostname;

SELECT @@port;

SHOW VARIABLES LIKE 'datadir';
```

## 10.3 Operational verification

Verify:

1. MySQL service starts correctly. 🟢
2. Administrative authentication works. 🔐
3. Application account permissions are restricted. 🛡️
4. Network access is limited. 🌐
5. Storage capacity is sufficient. 💾
6. Configuration values are documented. 📄
7. Backup mechanism is prepared. 🛟
8. Monitoring is available. 👀

---

# 11. High Availability — Keeping the Database Available 🛡️

Now we enter one of the most important production concepts. 🧠

## 11.1 What is availability?

Availability describes whether a service is accessible when it is required. 🎯

Imagine students are trying to open their examination portal. 🎓

If the database is unavailable, the application may not be able to retrieve or update their records. 😵

Availability engineering attempts to reduce the impact of failures. 🛡️

## 11.2 Single-server architecture

The simplest database architecture uses one database server. 🖥️

```text
          APPLICATION
               |
               v
          MYSQL SERVER
               |
               v
             DATA
```

Advantages:

- Simple deployment.
- Lower infrastructure complexity.
- Easy to understand.
- Suitable for learning and some workloads.

Limitations:

- The server can become a single point of failure.
- Maintenance may require downtime.
- Hardware failure may interrupt service.
- Scaling and recovery require planning.

## 11.3 Single Point of Failure — SPOF

A Single Point of Failure is a component whose failure can cause the system or an important service to become unavailable. 🚨

Example:

```text
        APPLICATION
             |
             v
       MYSQL SERVER
             |
             X
        SERVER FAILED
             |
             v
       DATABASE UNAVAILABLE
```

If the only database server fails, the database service may become unavailable. 😵

This is why production architectures often introduce redundancy. 🛡️

## 11.4 Primary-replica architecture

A common MySQL architecture uses a primary server and one or more replicas. 🔁

```text
              APPLICATION
                   |
                   v
                PRIMARY
                   |
              Binary Logs
                   |
          +--------+--------+
          |                 |
          v                 v
        REPLICA 1        REPLICA 2
```

The primary commonly handles writes. ✍️

Replicas receive and apply replicated changes according to the configured replication mode. 🔄

Replicas may serve selected read workloads, subject to consistency requirements. 📖

### Important limitation

Ordinary asynchronous replication does not guarantee that a replica has applied every transaction committed on the primary. ⚠️

Replication lag can cause stale reads. 🕒

Also, having a replica does not automatically provide automatic failover. 🚨

Failover requires a controlled promotion and routing strategy. 🧠

---

# 12. MySQL Replication — Understanding the Foundation 🔁

You studied replication earlier in L2 and L4. 📚

Now we connect it to production operation. 🏗️

## 12.1 How replication works conceptually

```text
                 PRIMARY SERVER
                       |
                       v
                  BINLOG EVENTS
                       |
                       v
               REPLICATION CHANNEL
                       |
                       v
                REPLICA RECEIVER
                       |
                       v
                 RELAY LOG
                       |
                       v
                REPLICA APPLIER
                       |
                       v
                REPLICA DATABASE
```

The primary records relevant changes in binary logs. 📜

The replica receives replication events and applies them according to the configured replication mechanism. 🔄

## 12.2 Important replication components

| Component | Responsibility |
|---|---|
| Primary | Source of replicated changes |
| Binary log | Records relevant changes |
| Receiver | Receives replication events |
| Relay log | Stores received events |
| Applier | Applies changes on the replica |
| GTID | Identifies transactions globally within the replication topology |

## 12.3 GTID-based replication

GTID stands for Global Transaction Identifier. 🧠

It provides a transaction identity mechanism that can simplify replication position tracking and topology changes. 🔄

GTID-based replication is widely used in modern MySQL replication architectures. 🛠️

However, GTID does not automatically solve every replication or failover problem. ⚠️

You still need correct configuration, topology management and recovery procedures. 🛡️

---

# 13. High Availability Technologies in MySQL 🏛️

MySQL provides several technologies and architectural options. 🧠

We will study three important components. 👇

## 13.1 MySQL Group Replication

MySQL Group Replication is a distributed replication technology that coordinates a group of MySQL servers. 🔁

It uses group communication and distributed coordination mechanisms to support group membership and transaction certification. 🧠

Important concepts:

- Group membership.
- Transaction certification.
- Single-primary mode.
- Multi-primary mode.
- Failure detection.
- Quorum.
- Member recovery.
- Consistency settings.

Conceptual architecture:

```text
            MYSQL GROUP
                 |
      +----------+----------+
      |          |          |
      v          v          v
   MEMBER A   MEMBER B   MEMBER C
      |          |          |
      +----------+----------+
                 |
          GROUP COORDINATION
```

Group Replication is not simply ordinary asynchronous source-replica replication with extra nodes. ⚠️

Its coordination and certification behaviour must be understood before deployment. 🧠

## 13.2 MySQL InnoDB Cluster

InnoDB Cluster provides an integrated solution built around:

- MySQL Group Replication.
- MySQL Shell.
- MySQL Router.

It helps manage a supported high-availability MySQL topology. 🏗️

Conceptual architecture:

```text
               APPLICATION
                    |
                    v
               MYSQL ROUTER
                    |
                    v
             INNODB CLUSTER
                    |
          +---------+---------+
          |         |         |
          v         v         v
       MYSQL A   MYSQL B   MYSQL C
```

## 13.3 MySQL Router

MySQL Router provides routing functionality between clients and MySQL servers. 🌐

It can route connections according to supported routing strategies and cluster metadata. 🔀

Think of it as a traffic controller. 🚦

It helps direct application connections to appropriate database endpoints. 🧠

However, Router does not itself make an unhealthy database healthy or guarantee that every failover scenario is automatically safe. ⚠️

---

# 14. Failover — What Happens When the Primary Dies? 🚨

This is a critical production engineering scenario. 🧠

Imagine:

```text
              BEFORE FAILURE
                    |
                    v
                PRIMARY A
                    |
                    v
                 REPLICA B
```

Now Primary A fails. 💥

The system must determine what happens next. 🛠️

A possible controlled failover sequence:

```text
             PRIMARY FAILURE
                    |
                    v
              DETECT FAILURE
                    |
                    v
          CHECK REPLICA ELIGIBILITY
                    |
                    v
          VERIFY REPLICATION POSITION
                    |
                    v
           SELECT PROMOTION TARGET
                    |
                    v
              PROMOTE REPLICA
                    |
                    v
             UPDATE ROUTING
                    |
                    v
          VERIFY APPLICATION HEALTH
```

## 14.1 Why failover is difficult

A replica may not have received or applied every transaction from the failed primary. ⚠️

This creates potential data-loss considerations. 🧠

Other problems include:

- Replication lag.
- In-flight transactions.
- Network partition.
- Old primary becoming reachable again.
- Duplicate writes.
- Application connection failures.

## 14.2 Split-brain problem

Split brain occurs when multiple nodes behave as independent writable primaries when the architecture expects a single authoritative writer. 🚨

Visualise:

```text
             NETWORK PARTITION
                     |
            +--------+--------+
            |                 |
            v                 v
         NODE A             NODE B
         WRITES              WRITES
            |                 |
            +--------X--------+
                     |
              CONSISTENCY RISK
```

This can produce conflicting database histories. 😵

Preventing split brain requires correct coordination, fencing, quorum or other architecture-specific safeguards. 🛡️

Never promote a replica simply because the original primary is temporarily unreachable. ⚠️

---

# 15. Availability, Reliability and Durability Are Different 🧠

These concepts are related but not identical. 🔍

| Concept | Meaning |
|---|---|
| Availability | Is the service accessible? |
| Reliability | Does it operate correctly over time? |
| Durability | Are committed changes protected against loss according to defined guarantees? |
| Recoverability | Can the service and data be restored after failure? |

Example:

A database might be available but returning incorrect results. 😵

That means availability alone is not sufficient. ⚠️

A database might be unavailable temporarily but recover successfully with its committed data intact. 🛟

That demonstrates why availability and durability must be evaluated separately. 🧠

## 15.1 Availability percentage

A simplified availability formula is:

\[
Availability = \frac{Uptime}{Uptime + Downtime} \times 100
\]

For example, if a service is available for 99 hours out of a 100-hour observation window:

\[
Availability = \frac{99}{100} \times 100 = 99\%
\]

This is an illustrative calculation. 📊

## 15.2 Downtime intuition

| Availability | Approximate downtime in a 30-day month |
|---|---:|
| 99% | 7 hours 12 minutes |
| 99.9% | 43 minutes 12 seconds |
| 99.99% | 4 minutes 19 seconds |
| 99.999% | 26 seconds |

These values are mathematical approximations assuming a 30-day month. 📐

Higher availability targets usually require more investment in infrastructure, monitoring, redundancy and operational discipline. 💰

---

# 16. Connection Pooling and Production Connections 🔌

Imagine 5,000 users open your application. 😵‍💫

Should every request create a completely new database connection? 🤔

Usually, that is inefficient. ⚠️

Connection pooling manages reusable database connections. 🧠

```text
             1000 APPLICATION REQUESTS
                        |
                        v
                 CONNECTION POOL
                        |
             +----------+----------+
             |          |          |
             v          v          v
           CONN 1     CONN 2     CONN 3
             |          |          |
             +----------+----------+
                        |
                        v
                    MYSQL SERVER
```

A connection pool can reduce connection creation overhead and limit the number of concurrent database connections. ⚡

Important configuration concepts:

- Minimum pool size.
- Maximum pool size.
- Connection timeout.
- Idle timeout.
- Connection lifetime.
- Validation.
- Pool exhaustion.
- Application concurrency.

A pool that is too small can create request queues. 🐌

A pool that is too large can overload MySQL. 😵

The correct size must be measured against the actual workload. 📊

---

# 17. Production Maintenance and Change Management 🔧

Production systems need maintenance. 🛠️

Examples include:

- Configuration changes.
- Version upgrades.
- Security patches.
- Schema migrations.
- Certificate rotation.
- Storage expansion.
- Replication changes.

But every change introduces some risk. ⚠️

## 17.1 Safe change lifecycle

```text
             CHANGE REQUEST
                    |
                    v
              RISK ANALYSIS
                    |
                    v
               TEST CHANGE
                    |
                    v
            APPROVAL / SCHEDULE
                    |
                    v
             APPLY CHANGE
                    |
                    v
            VERIFY SYSTEM HEALTH
                    |
              +-----+-----+
              |           |
              v           v
           SUCCESS      FAILURE
              |           |
              v           v
          DOCUMENT      RECOVER
```

## 17.2 Change management principles

1. Understand the change. 🧠
2. Identify affected components. 🔍
3. Test before production. 🧪
4. Define a rollback or recovery strategy. 🛟
5. Schedule appropriately. 🗓️
6. Monitor after the change. 👀
7. Document the outcome. 📝

## 17.3 Database upgrade caution

MySQL upgrades require compatibility checks. ⚠️

Review:

- Application compatibility.
- Connector compatibility.
- SQL behaviour.
- Authentication compatibility.
- Replication compatibility.
- Backup and restore compatibility.
- Upgrade-path restrictions.

Never assume that upgrading MySQL is equivalent to updating an ordinary application library. 🚨

---

# 18. Practical Laboratory Environment — Designed for a Modest Laptop 🧪

Your learning environment should be powerful enough to teach production concepts without unnecessarily exhausting laptop resources. 🧠

We will use a staged laboratory strategy. 🛠️

## 18.1 Laboratory stages

| Stage | Environment | Purpose |
|---|---|---|
| Stage 1 | Local MySQL | Configuration and administration |
| Stage 2 | MySQL container | Reproducible deployment |
| Stage 3 | Multiple lightweight instances | Replication concepts |
| Stage 4 | Multi-node simulation | HA architecture understanding |
| Stage 5 | Production-like design exercise | Operational planning |

A full multi-node cluster is not required for every exercise. 🧠

Some high-availability concepts can first be investigated through architecture diagrams, configuration inspection and controlled single-node demonstrations. 📚

## 18.2 Lab 01 — Inspect the current environment

Run:

```bash
uname -a
```

Check memory:

```bash
free -h
```

Check storage:

```bash
df -h
```

Check CPU:

```bash
lscpu
```

Check MySQL version:

```bash
mysql --version
```

## 18.3 Lab 02 — Inspect MySQL server settings

Connect:

```bash
mysql -u root -p
```

Execute:

```sql
SELECT VERSION();

SHOW VARIABLES LIKE 'port';

SHOW VARIABLES LIKE 'datadir';

SHOW VARIABLES LIKE 'max_connections';

SHOW VARIABLES LIKE 'innodb_buffer_pool_size';

SHOW VARIABLES LIKE 'require_secure_transport';
```

Record the results. 📝

Do not change settings before understanding the current environment. ⚠️

## 18.4 Lab 03 — Create a separate application account

```sql
CREATE DATABASE dhritii_db;

CREATE USER 'dhritii_app'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';

GRANT SELECT, INSERT, UPDATE
ON dhritii_db.*
TO 'dhritii_app'@'localhost';

SHOW GRANTS FOR 'dhritii_app'@'localhost';
```

Test the application account separately. 🧪

Verify that it cannot perform administrative operations outside its granted privileges. 🛡️

## 18.5 Lab 04 — Inspect server connectivity

On Linux:

```bash
sudo ss -lntp
```

Inside MySQL:

```sql
SHOW VARIABLES LIKE 'bind_address';

SHOW VARIABLES LIKE 'port';
```

Understand which network interfaces and ports are involved. 🌐

## 18.6 Lab 05 — Prepare a deployment report

Create a document containing:

```text
MYSQL DEPLOYMENT REPORT

1. Operating System
2. MySQL Version
3. CPU Information
4. Memory Information
5. Storage Information
6. MySQL Data Directory
7. Network Configuration
8. Database Port
9. Administrative Account
10. Application Account
11. Important Configuration Variables
12. Security Observations
13. Backup Readiness
14. Monitoring Readiness
15. Identified Risks
```

This report becomes your first production infrastructure evidence. 🏆

---

# 19. Engineering Challenge — DHritii Production Infrastructure Blueprint 🧩

Now let's apply the knowledge. 🚀

## Scenario

DHritii is preparing a learning platform that stores student accounts, courses, enrolments and quiz results. 🎓

Your task is to design its MySQL infrastructure. 🏗️

### Requirements

1. The application must use a dedicated database account. 🔐
2. Administrative access must be separate. 🛡️
3. Database network exposure must be restricted. 🌐
4. The database must have a documented backup strategy. 💾
5. The architecture must consider server failure. 🚨
6. Monitoring must be planned. 👀
7. Deployment configuration must be documented. 📄

### Your deliverables

- Infrastructure architecture diagram.
- Database security design.
- Deployment checklist.
- Configuration report.
- High-availability proposal.
- Failure scenario analysis.

### Think like an engineer

Do not immediately select a three-node cluster because it sounds professional. 😭

First ask:

- What is the workload?
- What availability is required?
- What is the recovery objective?
- What is the infrastructure budget?
- Who operates the system?
- What failure scenarios must be handled?

Good engineering means choosing an architecture that satisfies actual requirements. 🧠

---

# 20. Common Production Engineering Mistakes 🚨

| Mistake | Why it is dangerous |
|---|---|
| Using root for application queries | Excessive privilege |
| Exposing MySQL publicly without necessity | Increased attack surface |
| Copying random configuration values | Workload mismatch |
| Increasing max_connections blindly | Memory and concurrency pressure |
| Ignoring disk capacity | Storage exhaustion |
| Assuming replicas guarantee zero data loss | Replication lag and failure behaviour |
| Assuming Router is complete HA | Routing does not replace recovery and coordination |
| Storing passwords in Git | Credential exposure |
| Treating backups as automatically valid | Restore may fail |
| Upgrading without compatibility checks | Application or replication failure |
| Running destructive tests on production | Potential data loss |
| Ignoring monitoring | Delayed failure detection |

---

# 21. AKTU and GATE Knowledge Connection 🎓

Although this is a production engineering module, it reinforces important CSE foundations. 🧠

## Important academic concepts

| Topic | Connection |
|---|---|
| Operating systems | Process and memory management |
| Computer networks | TCP/IP, ports and secure communication |
| DBMS | Transactions and storage engines |
| Distributed systems | Replication and coordination |
| Computer security | Authentication and authorisation |
| Computer architecture | CPU, RAM and storage |
| Software engineering | Deployment and change management |

## AKTU-style questions ✍️

1. Explain the architecture of a production database system.
2. Differentiate between development and production database environments.
3. Explain authentication and authorisation with examples.
4. What is the principle of least privilege?
5. Explain the role of TLS in database communication.
6. What is database replication?
7. Explain primary-replica architecture.
8. What is high availability?
9. Explain the concept of a single point of failure.
10. Differentiate between availability, reliability and durability.

## GATE-style conceptual questions 🧠

**Q1.** A database replica is asynchronously replicating from a primary server. The primary fails immediately after committing a transaction. Is it guaranteed that the replica contains that transaction?

**Answer:** No. Asynchronous replication can have lag, so the latest committed transaction may not have reached or been applied by the replica.

**Q2.** An application has permission to execute SELECT and INSERT statements. Does that automatically mean it can execute DROP TABLE?

**Answer:** No. MySQL authorisation depends on the privileges granted to the account.

**Q3.** A database server has high Buffer Pool hit activity but application latency remains high. Does this prove that the database is healthy?

**Answer:** No. Lock contention, CPU pressure, query execution, network latency and other bottlenecks may still exist.

**Q4.** Why can increasing max_connections reduce rather than improve overall performance?

**Answer:** Excessive concurrency can increase memory consumption, scheduling overhead and resource contention.

---

# 22. Module 01 Mastery Checklist 🏆

## Conceptual understanding

- [ ] Explain production database infrastructure.
- [ ] Explain CPU, RAM, storage and networking roles.
- [ ] Differentiate development, staging and production.
- [ ] Explain native, container and managed deployments.
- [ ] Explain important MySQL configuration variables.
- [ ] Explain database storage planning.
- [ ] Differentiate authentication and authorisation.
- [ ] Explain least privilege.
- [ ] Explain TLS.
- [ ] Explain network restrictions.
- [ ] Explain primary-replica architecture.
- [ ] Explain Group Replication.
- [ ] Explain InnoDB Cluster.
- [ ] Explain MySQL Router.
- [ ] Explain failover and split brain.
- [ ] Explain connection pooling.
- [ ] Explain safe production changes.

## Practical implementation

- [ ] Inspect operating system resources.
- [ ] Verify MySQL installation.
- [ ] Inspect server configuration.
- [ ] Create a dedicated application account.
- [ ] Verify account privileges.
- [ ] Inspect network connectivity.
- [ ] Prepare deployment documentation.
- [ ] Design a high-availability architecture.
- [ ] Document failure scenarios.

## Engineering thinking

- [ ] Justify infrastructure choices.
- [ ] Identify single points of failure.
- [ ] Explain security risks.
- [ ] Identify resource bottlenecks.
- [ ] Explain replication limitations.
- [ ] Design safe deployment procedures.
- [ ] Distinguish theoretical architecture from validated implementation.

---

# 23. Bridge to Module 02 — Backup and Disaster Recovery 💾

In this module, you learned how to prepare and secure a MySQL production environment. 🏗️

But imagine the database storage becomes corrupted tomorrow. 😨

Your infrastructure may be beautifully configured, but how will you restore the information? 🤔

That is our next challenge. 🛟

## Next Module

**MySQL L5 — Module 02: Backup, Disaster Recovery, Replication and Business Continuity**

We will investigate:

1. Logical and physical backups.
2. Full and incremental backup concepts.
3. Backup consistency.
4. Binary logs.
5. Point-in-time recovery.
6. GTID-based replication operations.
7. Replication lag.
8. Disaster recovery.
9. RPO and RTO.
10. Business continuity planning.

The next module will teach you how to protect the most valuable thing inside your database: **the data itself.** ❤️

---

# Final Engineering Thought 🧠

A beginner asks:

"How do I install MySQL?"

A database developer asks:

"How do I create tables and execute queries?"

A database engineer asks:

"Why is this query slow?"

A database architect asks:

"Which database architecture should we select?"

A production database engineer asks:

"What happens when this system fails, and how do I keep the service dependable?"

**That final question is the mindset we are developing in L5.** 🏆
