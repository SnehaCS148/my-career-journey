# 🛡️ PostgreSQL L5 — Module 01
# Production Infrastructure, Security, Deployment and High Availability

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L5 — Operate  
**Module:** 01 of 03  
**Previous Level:** L4 — Evaluate  
**Next Module:** Backup, Disaster Recovery, Replication and Business Continuity

**Suggested file path:**

`SUBJECTS/04-database-management-systems/01-tier-a-deep-engineering/01-postgresql/05-operate/01-production-infrastructure-security-deployment-and-high-availability.md`

---

# 🌟 1. Welcome to the Production Engineering Room

Imagine that you have developed a learning platform. 🎓

Students can register, log in, enrol in courses, submit quizzes and track their progress.

Your application works perfectly on your laptop.

You proudly tell your friends:

"Bro, database ready hai! 😎"

Then you deploy it.

Suddenly:

- The application cannot connect to PostgreSQL. 😭
- Users receive authentication errors. 🔐
- The server runs out of memory. 💀
- The database becomes unavailable after a machine failure. 🚨
- Your database is exposed to an untrusted network. 🫠
- A deployment changes configuration and breaks existing connections. ⚠️

What happened?

You successfully built a database application, but you haven't yet engineered its production environment.

## 🧠 The difference

```text
       DEVELOPMENT ENVIRONMENT
                 |
                 v
          "IT WORKS!"
                 |
                 v
          PRODUCTION REALITY
                 |
       +---------+---------+
       |         |         |
       v         v         v
    SECURITY  AVAILABILITY PERFORMANCE
       |         |         |
       +---------+---------+
                 |
                 v
          PRODUCTION READY
```

A production database must do more than execute SQL.

It must operate reliably under real-world conditions.

## 🎯 Module objectives

By completing this module, you should be able to:

1. Understand production database infrastructure.
2. Distinguish development, staging and production.
3. Evaluate CPU, RAM, storage and network requirements.
4. Understand PostgreSQL configuration management.
5. Configure PostgreSQL services.
6. Understand native, containerised and managed deployments.
7. Design secure database access.
8. Implement least-privilege permissions.
9. Understand TLS and certificate validation.
10. Understand encryption at rest.
11. Design high-availability architectures.
12. Understand primary, standby, failover and fencing.
13. Investigate deployment and availability failures.
14. Document production infrastructure professionally.

---

# 🏠 2. Development vs Staging vs Production

Let's start with three environments.

Imagine a restaurant.

Before opening it to customers, the owner:

- Experiments with recipes.
- Tests food quality.
- Trains employees.
- Checks equipment.
- Finally opens the restaurant.

Software development follows a similar process.

## 2.1 Development Environment

This is where developers write and experiment with software.

Characteristics:

- Frequent code changes.
- Test databases.
- Debugging enabled.
- Small datasets.
- Flexible configuration.
- Temporary test records.

Example:

```text
Developer Laptop
       |
       v
   Backend API
       |
       v
 PostgreSQL
 localhost:5432
```

A developer might create and delete databases frequently.

That is acceptable in a disposable development environment.

It is not acceptable to treat production data the same way.

## 2.2 Staging Environment

Staging is a controlled environment used to validate a release before production deployment.

It should resemble production closely enough to expose important deployment problems.

Examples:

- Migration testing.
- Configuration verification.
- Authentication testing.
- Integration testing.
- Performance validation.
- Recovery procedure testing.

```text
           DEVELOPMENT
                |
                v
             TESTING
                |
                v
              STAGING
                |
          RELEASE APPROVAL
                |
                v
            PRODUCTION
```

Staging should not casually contain real sensitive production data.

If production-like data is needed, apply suitable masking, anonymisation and access controls.

## 2.3 Production Environment

Production is where real users depend on the application.

Characteristics:

- Real user data.
- Real traffic.
- Security requirements.
- Availability requirements.
- Backup requirements.
- Monitoring.
- Change control.
- Incident response.

A production database requires controlled access and carefully planned modifications.

## 2.4 Comparison

| Property | Development | Staging | Production |
|---|---|---|---|
| Main purpose | Build | Validate | Serve users |
| Data | Test data | Representative test data | Real application data |
| Changes | Frequent | Controlled | Carefully controlled |
| Monitoring | Basic | Release-focused | Continuous |
| Security | Development controls | Production-like controls | Strict controls |
| Backups | Usually disposable | Useful for testing | Essential |
| Availability | Flexible | Important | Business-critical |

### 🧠 Engineering lesson

Never assume that a command safe for a disposable development database is safe for production.

---

# 🏗️ 3. Understanding Production Database Infrastructure

A database is software running on infrastructure.

Infrastructure includes:

- CPU.
- RAM.
- Storage.
- Network.
- Operating system.
- Filesystem.
- Power and hardware reliability.
- Virtualisation or container runtime.
- Security boundaries.

Let's understand each component.

## 3.1 CPU — The Processing Brain

CPU performs calculations and executes instructions.

PostgreSQL uses CPU for:

- Query execution.
- Sorting.
- Joins.
- Aggregation.
- Index operations.
- Background processes.
- Parallel query workers.
- Compression and other processing tasks.

Imagine a classroom.

If 50 students need one teacher's attention simultaneously, the teacher becomes a bottleneck.

Similarly, too many CPU-intensive database operations can saturate available processing capacity.

### CPU bottleneck symptoms

- High CPU utilisation.
- Slow query execution.
- Increased request latency.
- CPU-intensive sorting and aggregation.
- High parallel workload.

However, high CPU utilisation alone does not prove a database problem.

You must inspect workload, query plans and system behaviour.

Useful Linux commands:

```bash
top
```

```bash
htop
```

```bash
mpstat 1
```

The `mpstat` command is provided by the sysstat package on common Linux distributions.

## 3.2 RAM — The Working Memory

RAM stores data and program state that the system needs quickly.

PostgreSQL uses memory for:

- Shared buffers.
- Connection-specific backend memory.
- Sort operations.
- Hash operations.
- Maintenance operations.
- Operating-system filesystem cache.

### Memory architecture

```text
                SYSTEM RAM
                    |
       +------------+------------+
       |            |            |
       v            v            v
   POSTGRES      BACKENDS     OS CACHE
   SHARED        AND QUERY
   BUFFERS       OPERATIONS
```

### Important PostgreSQL parameters

| Parameter | Purpose |
|---|---|
| `shared_buffers` | PostgreSQL shared buffer cache |
| `work_mem` | Memory limit for eligible query operations |
| `maintenance_work_mem` | Memory for maintenance operations |
| `effective_cache_size` | Planner estimate of available cache |

#### shared_buffers

This controls PostgreSQL's shared buffer cache.

For example:

```sql
SHOW shared_buffers;
```

This displays the current configured value.

#### work_mem

This parameter is frequently misunderstood.

Suppose:

```sql
SHOW work_mem;
```

returns:

```text
4MB
```

Does this mean the entire database can use only 4 MB for query processing?

No.

`work_mem` applies to eligible individual query operations.

A query may have multiple sort or hash operations, and multiple sessions can execute them concurrently.

Therefore, total memory consumption can become much greater than one `work_mem` value.

### Visualisation

```text
                 DATABASE SERVER
                        |
           +------------+------------+
           |            |            |
           v            v            v
        SESSION 1    SESSION 2    SESSION 3
           |            |            |
        SORT/HASH    SORT/HASH    SORT/HASH
           |            |            |
           v            v            v
       WORK_MEM      WORK_MEM     WORK_MEM
       OPERATIONS    OPERATIONS   OPERATIONS
```

Never blindly increase `work_mem`.

An excessive setting can create memory pressure under concurrency.

#### effective_cache_size

This is a planner estimate.

It does not allocate memory.

It helps PostgreSQL estimate how much data may be cached by PostgreSQL and the operating system.

## 3.3 Storage — Where Your Data Lives

Storage contains:

- Database relation files.
- Indexes.
- WAL files.
- Temporary files.
- Configuration files.
- Logs.
- Backup data, depending on architecture.

Storage performance influences database behaviour.

Important characteristics:

| Property | Meaning |
|---|---|
| Capacity | How much data can be stored |
| IOPS | Input/output operations per second |
| Throughput | Amount of data transferred per second |
| Latency | Time taken for an operation |
| Durability | Ability to retain data reliably |

### Storage layout

```text
             POSTGRESQL STORAGE
                     |
        +------------+------------+
        |            |            |
        v            v            v
      DATA          WAL          LOGS
        |            |            |
        v            v            v
      TABLES       RECOVERY     DIAGNOSTICS
      INDEXES      RECORDS
```

Separate storage devices or volumes may help isolate workloads, but they do not automatically improve performance.

The correct design depends on the storage platform, workload and operational requirements.

### Inspect disk capacity

```bash
df -h
```

Inspect directory usage:

```bash
du -sh /var/lib/postgres
```

The PostgreSQL data directory varies by installation and operating system.

Never assume a path without checking the active configuration.

## 3.4 Network — The Communication System

Your application communicates with PostgreSQL through a network connection.

The network influences:

- Connection latency.
- Query response time.
- Replication throughput.
- Backup transfer.
- Application availability.

### Client-server communication

```text
             APPLICATION
                  |
                  | SQL request
                  v
              NETWORK
                  |
                  | TCP connection
                  v
             POSTGRESQL
                  |
                  | Query result
                  v
             APPLICATION
```

Important network concepts:

- IP addresses.
- DNS.
- TCP.
- Ports.
- Routing.
- Firewalls.
- TLS.
- Network latency.
- Packet loss.
- Bandwidth.

PostgreSQL commonly uses TCP port `5432`.

However, the configured port can be different.

Check:

```sql
SHOW port;
```

Check listening sockets on Linux:

```bash
ss -ltnp
```

### 🧠 Important distinction

A database can be healthy while the application cannot reach it because of a network, firewall or DNS problem.

Never assume every connection failure is a PostgreSQL failure.

---

# 🧰 4. Choosing a PostgreSQL Deployment Model

There are several ways to run PostgreSQL.

Let's examine the major approaches.

## 4.1 Native Deployment

PostgreSQL is installed directly on the operating system.

```text
             LINUX SERVER
                  |
          +-------+-------+
          |               |
          v               v
      POSTGRESQL       APPLICATION
          |
          v
      DATA DIRECTORY
```

### Advantages

- Direct operating-system integration.
- Straightforward service management.
- Direct access to filesystem and networking.
- Familiar administration model.

### Limitations

- Environment-specific installation.
- Manual dependency management.
- Configuration drift.
- More responsibility for server maintenance.

Useful tools include:

```bash
systemctl
journalctl
psql
pg_ctl
```

## 4.2 Containerised Deployment

PostgreSQL runs inside a container.

A container packages the application process and its runtime environment.

It is not automatically a complete virtual machine.

```text
                HOST OS
                   |
              CONTAINER
                   |
               POSTGRES
                   |
             PERSISTENT VOLUME
                   |
               HOST STORAGE
```

### Why use containers?

- Reproducible environments.
- Easier development setup.
- Consistent deployment packaging.
- Isolation of processes and dependencies.
- Convenient orchestration.

### Critical concept: Container filesystem vs persistent storage

Imagine you store your school notes inside a temporary cardboard box.

If you throw away the box, the notes disappear.

A container's writable filesystem is not the same as a properly managed persistent database volume.

Database data must be stored using persistent storage designed for the deployment.

## 4.3 Docker Compose Example

The following is a learning example for a local environment.

```yaml
services:
  postgres:
    image: postgres:18
    container_name: postgres_lab
    restart: unless-stopped

    environment:
      POSTGRES_DB: learning_lab
      POSTGRES_USER: app_user
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}

    ports:
      - "127.0.0.1:5432:5432"

    volumes:
      - postgres_data:/var/lib/postgresql

volumes:
  postgres_data:
```

Create a `.env` file locally:

```env
POSTGRES_PASSWORD=replace_with_a_strong_local_password
```

Add `.env` to `.gitignore`.

Never commit actual database credentials.

### Important image-version detail

For the official PostgreSQL Docker image, the recommended persistent-data mount location depends on the major image version.

The example uses PostgreSQL 18 and `/var/lib/postgresql`.

PostgreSQL 17 and earlier official images conventionally use `/var/lib/postgresql/data`.

Always verify the current official image documentation before changing the mount path or upgrading major versions.

### Start the service

```bash
docker compose up -d
```

Inspect containers:

```bash
docker ps
```

Inspect logs:

```bash
docker logs postgres_lab
```

Connect:

```bash
docker exec -it postgres_lab psql -U app_user -d learning_lab
```

Stop the environment:

```bash
docker compose down
```

The named volume remains unless explicitly removed.

**Warning:** `docker compose down -v` removes declared named volumes and can destroy database data.

Never use it against a database containing valuable information.

## 4.4 Managed Database Deployment

A cloud provider operates much of the database infrastructure.

The provider may manage:

- Provisioning.
- Infrastructure maintenance.
- Automated backups.
- Monitoring integrations.
- Software maintenance.
- Failover capabilities.

The customer still needs to manage application-level responsibilities such as:

- Schema design.
- Queries.
- Access control.
- Connection management.
- Workload performance.
- Data lifecycle.
- Recovery requirements.
- Application compatibility.

Managed does not mean responsibility-free.

## 4.5 Deployment Comparison

| Property | Native | Container | Managed |
|---|---|---|---|
| Infrastructure control | High | High, platform-dependent | Provider-dependent |
| Installation | Manual/package-based | Image-based | Provider-managed |
| Portability | Moderate | Often high | Provider-dependent |
| Maintenance | Customer | Customer/platform split | Shared responsibility |
| Storage | OS-managed | Persistent volume | Provider-managed |
| Operational burden | Higher | Variable | Often lower |

### Decision principle

Choose the deployment model according to operational requirements, skills, cost, control and reliability.

---

# ⚙️ 5. PostgreSQL Production Configuration Engineering

Now let's enter PostgreSQL's control room.

PostgreSQL configuration determines how the server behaves.

The primary configuration files include:

| File | Responsibility |
|---|---|
| `postgresql.conf` | Server configuration |
| `pg_hba.conf` | Client authentication rules |
| `pg_ident.conf` | External identity mapping |

The exact locations depend on the installation.

Find the active configuration files:

```sql
SHOW config_file;
```

```sql
SHOW hba_file;
```

```sql
SHOW ident_file;
```

## 5.1 Configuration Context

Not every PostgreSQL setting can be changed in the same way.

Some settings can be changed immediately.

Others require a configuration reload.

Some require a server restart.

Inspect a parameter:

```sql
SELECT
    name,
    setting,
    unit,
    context,
    pending_restart
FROM pg_settings
WHERE name IN (
    'shared_buffers',
    'work_mem',
    'max_connections',
    'listen_addresses'
);
```

### Configuration change categories

```text
             CONFIGURATION CHANGE
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       SESSION      RELOAD      RESTART
       LEVEL        REQUIRED    REQUIRED
          |           |           |
          v           v           v
       CURRENT      CONFIG       SERVER
       SESSION      RELOADED     RESTART
```

The `context` field in `pg_settings` helps identify when a parameter can be changed.

## 5.2 Inspect Current Configuration

```sql
SHOW max_connections;
```

```sql
SHOW shared_buffers;
```

```sql
SHOW work_mem;
```

```sql
SHOW maintenance_work_mem;
```

```sql
SHOW effective_cache_size;
```

Inspect configuration source:

```sql
SELECT
    name,
    setting,
    source,
    sourcefile,
    sourceline,
    pending_restart
FROM pg_settings
WHERE name = 'work_mem';
```

Some source details may be hidden from users without sufficient privileges.

## 5.3 Change Configuration Safely

PostgreSQL supports `ALTER SYSTEM` for supported configuration parameters.

Example:

```sql
ALTER SYSTEM SET log_min_duration_statement = '1000ms';
```

Reload:

```sql
SELECT pg_reload_conf();
```

Verify:

```sql
SHOW log_min_duration_statement;
```

`ALTER SYSTEM` writes to `postgresql.auto.conf`.

It should be used deliberately because it creates another configuration source that can override settings from the main configuration file.

For controlled configuration management, maintain documented and version-controlled configuration wherever practical.

## 5.4 Production Configuration Principles

Do not copy random configuration values from another server.

Evaluate:

- Available RAM.
- CPU count.
- Concurrent sessions.
- Query complexity.
- Workload type.
- Storage performance.
- Connection pooling.
- Maintenance operations.
- Replication requirements.

A configuration suitable for a small development laptop may be inappropriate for a large production database.

---

# 🔐 6. Database Security — Understanding the Security Boundary

Imagine your database is a house. 🏠

It contains valuable information.

You need to control:

- Who can enter.
- Which rooms they can access.
- Which items they can modify.
- Which doors are exposed.
- How visitors are verified.

Database security follows similar principles.

## 6.1 Authentication vs Authorisation

These concepts are different.

### Authentication

Authentication answers:

**Who are you?**

Example:

A client connects using a database role and an authentication method.

### Authorisation

Authorisation answers:

**What are you allowed to do?**

Example:

A role may be allowed to read student records but not modify them.

### Visualisation

```text
             DATABASE CLIENT
                    |
                    v
              AUTHENTICATION
                    |
              WHO ARE YOU?
                    |
                    v
              AUTHORISATION
                    |
             WHAT CAN YOU DO?
                    |
                    v
                DATABASE
```

Successful authentication does not automatically grant access to every table.

## 6.2 Role Separation

A production application should not normally connect using the PostgreSQL superuser.

Instead, create dedicated roles for different responsibilities.

Example:

```sql
CREATE ROLE dhritii_app
LOGIN
PASSWORD 'replace_with_a_secret';
```

Create a read-only role:

```sql
CREATE ROLE dhritii_readonly
LOGIN
PASSWORD 'replace_with_a_secret';
```

Create a migration role:

```sql
CREATE ROLE dhritii_migrator
LOGIN
PASSWORD 'replace_with_a_secret';
```

These passwords are illustrative placeholders.

For real deployments, use an appropriate secret-management mechanism rather than embedding credentials in source code or shell history.

## 6.3 Least Privilege

The principle of least privilege means:

Give each role only the permissions required to perform its responsibility.

Example:

```text
                 DATABASE
                     |
          +----------+----------+
          |          |          |
          v          v          v
       APP ROLE   MIGRATOR    MONITOR
          |          |          |
          v          v          v
       REQUIRED    SCHEMA     READ-ONLY
        DML         CHANGES    ACCESS
```

An application role should not receive superuser permissions merely because doing so makes development easier.

## 6.4 Privilege Example

Assume the application database is:

`dhritii_lab`

Connect to it and configure schema privileges.

```sql
GRANT CONNECT
ON DATABASE dhritii_lab
TO dhritii_app;
```

```sql
GRANT USAGE
ON SCHEMA public
TO dhritii_app;
```

Grant table permissions:

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO dhritii_app;
```

Grant sequence permissions where required:

```sql
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO dhritii_app;
```

These commands affect existing objects.

For future objects, configure default privileges for the role that will create them.

Example:

```sql
ALTER DEFAULT PRIVILEGES
FOR ROLE dhritii_migrator
IN SCHEMA public
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLES TO dhritii_app;
```

```sql
ALTER DEFAULT PRIVILEGES
FOR ROLE dhritii_migrator
IN SCHEMA public
GRANT USAGE, SELECT
ON SEQUENCES TO dhritii_app;
```

Remember:

Default privileges apply to future objects created by the specified owner role.

They do not automatically modify existing objects.

Also, database CONNECT, schema USAGE, table privileges and sequence privileges are separate permission layers.

## 6.5 PUBLIC and Access Control

PostgreSQL includes a special role called `PUBLIC`.

Privileges granted to `PUBLIC` apply to all roles.

Inspect permissions carefully.

Do not assume that revoking one privilege removes every possible access path.

Ownership, superuser privileges, role memberships and other grants can still provide access.

---

# 🚪 7. PostgreSQL Network Security and pg_hba.conf

Now imagine that your database server is inside a building.

A firewall controls which roads reach the building.

But once someone reaches the building, another security check decides whether they are allowed inside.

PostgreSQL uses several layers of network and authentication control.

## 7.1 listen_addresses

This parameter controls which network interfaces PostgreSQL listens on.

Check:

```sql
SHOW listen_addresses;
```

A development server might listen only on loopback.

A server intended to accept connections from a private application network may require a private interface or another carefully configured listening arrangement.

Changing `listen_addresses` requires a server restart.

## 7.2 pg_hba.conf

`pg_hba.conf` defines client authentication rules.

Its structure is conceptually:

```text
TYPE  DATABASE  USER  ADDRESS  METHOD
```

Example:

```text
host    dhritii_lab    dhritii_app    10.20.0.0/16    scram-sha-256
```

This rule allows matching TCP clients from the specified network to authenticate using SCRAM-SHA-256.

The network is illustrative.

Do not copy it unless it matches your actual network design.

## 7.3 Rule Ordering

PostgreSQL processes authentication rules in order.

The first matching rule applies.

If authentication fails under that rule, PostgreSQL does not simply continue to the next matching rule.

### Visualisation

```text
                CLIENT REQUEST
                      |
                      v
                 RULE 1
                      |
                 MATCHES?
                  /     \
                YES      NO
                 |        |
                 v        v
             APPLY      RULE 2
             RULE 1        |
                       MATCHES?
                        /     \
                      YES      NO
                       |        |
                       v        v
                    APPLY     NEXT RULE
                    RULE 2
```

This is why authentication rule ordering matters.

## 7.4 Authentication Methods

Common methods include:

- `scram-sha-256`.
- `trust`.
- `reject`.
- `peer`.
- `cert`.
- `ident`.
- `password`.
- `md5` compatibility behaviour.

### Important security rule

Never expose a production database using a broad unauthenticated rule such as:

```text
host all all 0.0.0.0/0 trust
```

This is dangerous because it permits matching clients to connect without password authentication.

Use carefully scoped network rules and appropriate authentication.

## 7.5 Reload Authentication Configuration

After modifying `pg_hba.conf`, validate its syntax and reload configuration.

Inspect parsed rules:

```sql
SELECT
    line_number,
    type,
    database,
    user_name,
    address,
    auth_method,
    error
FROM pg_hba_file_rules;
```

Reload:

```sql
SELECT pg_reload_conf();
```

A successful reload does not mean every intended rule is correct.

Test actual connections using the expected network path and identity.

---

# 🔒 8. TLS — Protecting Data During Network Communication

Imagine sending a confidential letter.

If you send it openly, someone who can observe the communication may read its contents.

TLS helps protect communication between clients and servers.

TLS stands for Transport Layer Security.

It provides cryptographic protection for data in transit.

## 8.1 Without TLS

```text
             APPLICATION
                   |
                   |
             NETWORK DATA
                   |
                   v
              POSTGRESQL
```

Without appropriate transport protection, network communication may be exposed to interception or tampering.

## 8.2 With TLS

```text
             APPLICATION
                   |
                   v
             TLS CONNECTION
                   |
             ENCRYPTED DATA
                   |
                   v
              POSTGRESQL
```

TLS provides confidentiality and integrity protections, with server authentication when certificate verification is correctly configured.

## 8.3 PostgreSQL SSL Configuration

Inspect:

```sql
SHOW ssl;
```

```sql
SHOW ssl_cert_file;
```

```sql
SHOW ssl_key_file;
```

```sql
SHOW ssl_ca_file;
```

Relevant settings include:

- `ssl`.
- `ssl_cert_file`.
- `ssl_key_file`.
- `ssl_ca_file`.
- `ssl_min_protocol_version`.

The exact certificate configuration depends on the deployment.

## 8.4 Client SSL Modes

PostgreSQL clients support different SSL modes.

Important examples:

| Mode | Behaviour |
|---|---|
| `disable` | Do not use TLS |
| `allow` | Try non-TLS first |
| `prefer` | Prefer TLS, with non-TLS fallback |
| `require` | Require TLS |
| `verify-ca` | Require TLS and validate certificate chain |
| `verify-full` | Validate certificate chain and server hostname |

### Why verify-full matters

Suppose your application connects to:

`db.example.internal`

A certificate may be issued by a trusted authority but belong to a different hostname.

`verify-full` checks both the certificate chain and the hostname.

This helps prevent connecting securely to the wrong server.

## 8.5 Python Connection Example

Using Psycopg:

```python
import psycopg

connection = psycopg.connect(
    "host=db.example.internal "
    "dbname=dhritii_lab "
    "user=dhritii_app "
    "sslmode=verify-full "
    "sslrootcert=/etc/ssl/certs/database-ca.pem"
)

try:
    with connection.cursor() as cursor:
        cursor.execute("SELECT current_database(), current_user")
        print(cursor.fetchone())
finally:
    connection.close()
```

The certificate path and hostname are examples.

The application must use the correct trusted CA and server hostname.

### Important distinction

`sslmode=require` encrypts the connection but does not provide the same server identity verification as `verify-full`.

For production systems requiring server identity verification, use a suitable certificate-validation configuration.

---

# 🔐 9. Encryption at Rest

TLS protects data while travelling through the network.

But what happens when the data is stored on disk?

That is where encryption at rest becomes relevant.

Imagine someone steals a physical storage device.

Without suitable protection, the stored data may be exposed.

Encryption at rest helps protect stored information against certain physical storage exposure scenarios.

## 9.1 Encryption in Transit vs Encryption at Rest

| Type | Protects |
|---|---|
| Encryption in transit | Network communication |
| Encryption at rest | Stored data |

### Visualisation

```text
       APPLICATION
            |
            v
      ENCRYPTION IN TRANSIT
            |
            v
        POSTGRESQL
            |
            v
      ENCRYPTION AT REST
            |
            v
       STORAGE DEVICE
```

## 9.2 Common Encryption Approaches

- Full-disk encryption.
- Encrypted storage volumes.
- Cloud-provider managed disk encryption.
- Backup encryption.
- Application-level encryption for selected sensitive fields.

PostgreSQL does not provide a universal built-in transparent encryption-at-rest feature for every installation.

The implementation depends on the infrastructure and security architecture.

## 9.3 Key Management

Encryption is only useful if keys are managed properly.

Consider:

- Key generation.
- Secure storage.
- Key access permissions.
- Rotation.
- Recovery.
- Separation of duties.
- Backup of encryption keys.
- Incident response.

If the database backup is encrypted but the decryption key is lost, recovery may become impossible.

### 🧠 Engineering lesson

A backup strategy must include the availability and protection of required encryption keys.

---

# 🚀 10. Production Deployment Lifecycle

A production deployment should be controlled and repeatable.

Let's imagine a new release of DHritii.

The backend code has changed.

A database migration adds a new column.

The deployment team must ensure that the old application and new database schema remain compatible during rollout.

## 10.1 Deployment Pipeline

```text
                CODE CHANGE
                     |
                     v
                  REVIEW
                     |
                     v
                   TESTS
                     |
                     v
               BUILD RELEASE
                     |
                     v
              STAGING DEPLOY
                     |
                     v
             MIGRATION VALIDATION
                     |
                     v
              PRODUCTION RELEASE
                     |
                     v
               HEALTH CHECKS
                     |
                     v
                 MONITOR
```

## 10.2 Database Migration Coordination

Suppose a new application version expects a column named:

`learning_status`

If the application is deployed before the database schema contains that column, requests may fail.

Likewise, immediately deleting an old column may break older application instances that are still running.

This is why production migrations need compatibility planning.

## 10.3 Expand-and-Contract Pattern

This is a common strategy for evolving schemas safely.

### Step 1 — Expand

Add the new structure without immediately removing the old structure.

```sql
ALTER TABLE students
ADD COLUMN learning_status TEXT;
```

### Step 2 — Deploy Compatible Application

Deploy application code that can work with the old and new structure as appropriate.

### Step 3 — Backfill

Populate the new column in controlled batches.

### Step 4 — Switch

Move application reads and writes to the new structure.

### Step 5 — Verify

Confirm that all active application instances use the new structure.

### Step 6 — Contract

Remove obsolete structures only after compatibility is no longer required.

```text
       OLD SCHEMA
           |
           v
       ADD NEW FIELD
           |
           v
       COMPATIBLE CODE
           |
           v
        BACKFILL
           |
           v
       SWITCH APPLICATION
           |
           v
          VERIFY
           |
           v
       REMOVE OLD FIELD
```

This reduces the risk of breaking deployments.

It does not guarantee that every migration is lock-free or interruption-free.

## 10.4 Rolling Deployment

A rolling deployment replaces application instances gradually.

```text
          APPLICATION INSTANCES

        OLD       OLD       OLD
         |         |         |
         v         v         v
       INSTANCE REPLACEMENT
         |         |         |
         v         v         v
        NEW       OLD       OLD
         |         |         |
         v         v         v
        NEW       NEW       OLD
         |         |         |
         v         v         v
        NEW       NEW       NEW
```

This can reduce application deployment interruption.

However, database schema compatibility must be maintained during the transition.

## 10.5 Blue-Green Deployment

Two application environments are maintained:

- Blue: current environment.
- Green: new environment.

Traffic switches after validation.

This can simplify application rollback, but database state changes still require careful compatibility and recovery planning.

Rolling back application code does not automatically reverse database migrations.

## 10.6 Canary Deployment

A small portion of traffic is routed to the new version.

Engineers observe its behaviour before expanding the rollout.

This can help detect regressions early.

---

# ❤️ 11. High Availability — Keeping the Database Available

Now let's discuss one of the most important production concepts.

**What happens if the primary database server fails?**

Suppose DHritii has 10,000 active users.

The primary database suddenly becomes unavailable.

Users can no longer:

- Log in.
- Submit quizzes.
- Save learning progress.
- Update enrolments.

The system needs a strategy for maintaining or restoring service.

This is where High Availability comes in.

## 11.1 What Is Availability?

Availability describes whether a service is usable when required.

A simplified formula is:

\[
Availability =
\frac{Uptime}{Total\ Time}
\times 100
\]

Example:

Suppose a service is available for 99 hours during a 100-hour observation period.

\[
Availability =
\frac{99}{100}\times100
=99\%
\]

This is an illustrative calculation.

Actual service-level availability measurement must define the observation window and what counts as a successful request.

## 11.2 Availability Targets

Commonly discussed targets include:

| Availability | Approximate downtime per 30-day month |
|---|---:|
| 99% | 7 hours 12 minutes |
| 99.9% | 43 minutes 12 seconds |
| 99.99% | 4 minutes 19 seconds |
| 99.999% | 26 seconds |

These are mathematical approximations assuming a 30-day month.

Higher availability targets usually require more investment and operational complexity.

## 11.3 Single-Server Architecture

```text
              APPLICATION
                   |
                   v
                DATABASE
                   |
                   v
                 STORAGE
```

If the database server fails, database availability is lost until service is restored.

This is a single point of failure.

## 11.4 Primary-Standby Architecture

```text
              APPLICATION
                   |
                   v
                PRIMARY
                   |
                 WAL
                   |
                   v
                STANDBY
```

The standby receives WAL from the primary and replays changes.

If the primary fails, the standby may be promoted according to the failover procedure.

## 11.5 What Is WAL?

WAL means Write-Ahead Logging.

PostgreSQL records changes in its write-ahead log.

A simplified sequence:

```text
          SQL UPDATE
               |
               v
          DATABASE CHANGE
               |
               v
            WAL RECORD
               |
               v
          WAL DURABILITY
               |
               v
          DATA PAGE WRITE
```

The central rule is:

WAL must be made durable before the corresponding modified data page is written to durable storage.

WAL is also used for replication and crash recovery.

You studied WAL in earlier levels; here we use that knowledge operationally.

## 11.6 Streaming Replication

In physical streaming replication:

1. Primary generates WAL.
2. WAL sender communicates WAL.
3. Standby receives WAL.
4. Standby replays WAL.
5. Standby database state advances.

### Architecture

```text
                PRIMARY
                   |
                   v
              WAL SENDER
                   |
                   v
              NETWORK STREAM
                   |
                   v
              WAL RECEIVER
                   |
                   v
              STANDBY REPLAY
                   |
                   v
             UPDATED STANDBY
```

Streaming replication is not simply copying SQL statements.

It transfers WAL information for physical replication.

## 11.7 Synchronous vs Asynchronous Replication

### Asynchronous replication

The primary does not wait for a standby acknowledgement before acknowledging a normal transaction commit.

Advantages:

- Lower commit latency in many configurations.
- Less dependency on standby response time.

Risks:

- Recent acknowledged transactions may be absent from a standby promoted during failure.

### Synchronous replication

The primary waits for acknowledgement from configured synchronous standby servers according to the selected acknowledgement mode.

Advantages:

- Stronger protection against losing recently committed transactions on eligible failover paths.

Trade-offs:

- Higher commit latency.
- Availability dependence on synchronous standby configuration.
- More complex failure behaviour.

### Comparison

| Property | Asynchronous | Synchronous |
|---|---|---|
| Commit waiting | No standby wait by default | Waits for configured acknowledgement |
| Latency | Often lower | Can be higher |
| Data-loss risk on failover | Recent transactions may be missing | Can be reduced according to acknowledgement mode |
| Availability trade-off | More independent of standby response | Can depend on synchronous standby availability |

Do not assume that the word synchronous automatically means every standby has replayed every transaction.

The configured acknowledgement level matters.

## 11.8 Standby Modes

A PostgreSQL standby can be configured for:

- Recovery-only operation.
- Hot standby read access.
- Promotion when selected as the new primary.

A hot standby can serve read-only queries while replaying WAL.

However, replay conflicts can cancel standby queries.

Reads from a standby may also be stale because replication and replay are not instantaneous.

For read-after-write requirements, route appropriate reads to the primary or use a consistency-aware strategy.

---

# 🚨 12. Failover — What Happens When the Primary Fails?

Imagine your primary database is running.

Then its machine becomes unavailable.

You need to decide whether another server can safely become primary.

That transition is called failover.

## 12.1 Failover Lifecycle

```text
               PRIMARY FAILURE
                      |
                      v
                FAILURE DETECTION
                      |
                      v
               SAFETY VALIDATION
                      |
                      v
              STANDBY SELECTION
                      |
                      v
                  PROMOTION
                      |
                      v
              CONNECTION ROUTING
                      |
                      v
                APPLICATION TEST
                      |
                      v
               SERVICE RESTORED
```

A real failover workflow must also address transaction uncertainty, replication state and the possibility that the former primary is still running.

## 12.2 Manual Promotion

PostgreSQL supports promotion using:

```sql
SELECT pg_promote();
```

Alternatively, an administrator can use the appropriate `pg_ctl promote` operation for the deployment.

Promotion should only occur after validating that the selected standby is safe to promote.

Do not run promotion commands blindly.

## 12.3 Split-Brain Problem

This is a dangerous distributed-systems failure.

Imagine:

- Primary A becomes unreachable from the application.
- The monitoring system incorrectly assumes A is dead.
- Standby B is promoted.
- Primary A is still running and accepting writes.

Now both servers may accept writes.

```text
              NETWORK PARTITION
                     |
          +----------+----------+
          |                     |
          v                     v
       SERVER A              SERVER B
       PRIMARY               PROMOTED
          |                     |
          v                     v
        WRITES                WRITES
```

This is split brain.

The two databases can diverge.

Reconciliation may become difficult or destructive.

## 12.4 Fencing

Fencing prevents a former primary from continuing to operate as an active writer after failover.

Possible strategies include:

- Power fencing.
- Cloud infrastructure controls.
- Storage fencing.
- Network isolation.
- Orchestrator-controlled role transitions.
- Strongly coordinated leader management.

The exact approach depends on infrastructure.

**A server being unreachable does not prove that it has stopped running.**

That is one of the most important high-availability lessons.

## 12.5 Failback and Rejoining

After the original primary becomes available again, it must not simply resume writing independently.

It needs a controlled rejoin procedure.

Possible approaches include:

- `pg_rewind`, when prerequisites are satisfied.
- Taking a fresh base backup.
- Rebuilding the former primary as a standby.

The chosen method depends on WAL availability, timeline history, configuration and recovery state.

---

# 🧰 13. High Availability Tools and Orchestration

PostgreSQL provides replication and promotion capabilities.

A complete automatic HA system usually requires additional orchestration.

Examples include:

### Patroni

Helps manage PostgreSQL HA using distributed coordination and cluster management.

### repmgr

Provides tools for managing replication and failover workflows.

### pg_auto_failover

Provides an architecture for PostgreSQL monitoring and automated failover management.

### Important distinction

A replication standby is not automatically an HA solution.

A complete HA architecture also needs:

- Failure detection.
- Leader coordination.
- Fencing.
- Promotion.
- Routing.
- Application reconnection.
- Recovery procedures.
- Monitoring.

---

# 🧪 14. Practical Laboratory 01 — Production Environment Inspection

## Objective

Inspect an existing PostgreSQL installation without changing its configuration.

This is a read-only inspection exercise.

### Step 1 — Identify PostgreSQL version

```sql
SELECT version();
```

### Step 2 — Inspect server status

```sql
SELECT
    current_database(),
    current_user,
    inet_server_addr(),
    inet_server_port();
```

For Unix-domain socket connections, server address may be NULL.

### Step 3 — Inspect configuration locations

```sql
SHOW config_file;
```

```sql
SHOW hba_file;
```

```sql
SHOW data_directory;
```

### Step 4 — Inspect important settings

```sql
SELECT
    name,
    setting,
    unit,
    context,
    pending_restart
FROM pg_settings
WHERE name IN (
    'max_connections',
    'shared_buffers',
    'work_mem',
    'maintenance_work_mem',
    'effective_cache_size',
    'listen_addresses',
    'ssl'
)
ORDER BY name;
```

### Step 5 — Inspect active connections

```sql
SELECT
    usename,
    application_name,
    client_addr,
    state,
    COUNT(*) AS connection_count
FROM pg_stat_activity
GROUP BY
    usename,
    application_name,
    client_addr,
    state
ORDER BY connection_count DESC;
```

### Step 6 — Document findings

Create:

`production-environment-inspection.md`

Include:

- PostgreSQL version.
- Operating system.
- Deployment model.
- Configuration paths.
- Listening port.
- Memory settings.
- Connection limits.
- SSL status.
- Active connection summary.

Do not publish credentials, private addresses or sensitive infrastructure details in a public report.

---

# 🧪 15. Practical Laboratory 02 — Role and Permission Hardening

## Objective

Create separate application and read-only identities in a disposable database.

### Step 1 — Create database

```sql
CREATE DATABASE security_lab;
```

### Step 2 — Create roles

```sql
CREATE ROLE lab_owner NOLOGIN;

CREATE ROLE lab_app
LOGIN
PASSWORD 'replace_with_a_local_secret';

CREATE ROLE lab_reader
LOGIN
PASSWORD 'replace_with_a_local_secret';
```

### Step 3 — Connect to security_lab

Use `psql` to connect to the new database.

### Step 4 — Create a schema

```sql
CREATE SCHEMA learning AUTHORIZATION lab_owner;
```

### Step 5 — Create a test table as the owner

```sql
SET ROLE lab_owner;

CREATE TABLE learning.students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE
);

RESET ROLE;
```

### Step 6 — Grant access

```sql
GRANT USAGE ON SCHEMA learning TO lab_app;
```

```sql
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA learning
TO lab_app;
```

```sql
GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA learning
TO lab_app;
```

Grant read-only access:

```sql
GRANT USAGE ON SCHEMA learning TO lab_reader;
```

```sql
GRANT SELECT
ON ALL TABLES IN SCHEMA learning
TO lab_reader;
```

### Step 7 — Test permissions

Connect as `lab_reader`.

Try:

```sql
SELECT * FROM learning.students;
```

Then try:

```sql
INSERT INTO learning.students (student_name)
VALUES ('Test Student');
```

The SELECT should be allowed.

The INSERT should be denied.

### Step 8 — Document the result

Create:

`role-access-validation.md`

Record:

- Roles created.
- Permissions granted.
- Successful operations.
- Rejected operations.
- Remaining permission risks.

---

# 🧪 16. Practical Laboratory 03 — TLS Verification

## Objective

Understand how PostgreSQL clients establish TLS connections.

### Step 1

Inspect server SSL status:

```sql
SHOW ssl;
```

### Step 2

Inspect current connection information:

```sql
SELECT
    ssl,
    version,
    cipher,
    bits
FROM pg_stat_ssl
WHERE pid = pg_backend_pid();
```

### Step 3

If the environment supports TLS, connect using the appropriate certificate configuration.

Example connection options:

```text
host=db.example.internal
dbname=learning_lab
user=lab_app
sslmode=verify-full
sslrootcert=/path/to/trusted-ca.pem
```

### Step 4

Validate:

- Certificate chain.
- Hostname.
- Certificate validity.
- Trusted CA.
- Connection encryption.

### Step 5

Document the result.

Create:

`tls-connection-validation.md`

Never disable certificate verification merely to silence a certificate error in production.

---

# 🧪 17. Practical Laboratory 04 — Docker PostgreSQL Deployment

## Objective

Deploy a disposable PostgreSQL container with persistent storage.

### Step 1

Create a project directory:

```bash
mkdir postgres-production-lab
cd postgres-production-lab
```

### Step 2

Create a Compose file using the appropriate PostgreSQL image version and persistent-volume path.

### Step 3

Start the service:

```bash
docker compose up -d
```

### Step 4

Check:

```bash
docker ps
```

### Step 5

Inspect logs:

```bash
docker compose logs postgres
```

### Step 6

Connect:

```bash
docker exec -it postgres_lab psql -U app_user -d learning_lab
```

### Step 7

Create a test record:

```sql
CREATE TABLE deployment_test (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL
);
```

```sql
INSERT INTO deployment_test (message)
VALUES ('Persistent storage test');
```

### Step 8

Stop the container:

```bash
docker compose down
```

Start it again:

```bash
docker compose up -d
```

Verify that the record remains.

This demonstrates persistence across container recreation when the correct named volume is retained.

Do not remove the volume during this experiment.

---

# 🧪 18. Practical Laboratory 05 — High Availability Architecture Inspection

## Objective

Understand the primary and standby relationship.

This laboratory begins with inspection, not destructive failover.

### On the primary

```sql
SELECT
    application_name,
    client_addr,
    state,
    sync_state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn
FROM pg_stat_replication;
```

### On the standby

```sql
SELECT pg_is_in_recovery();
```

Expected result on a standby:

```text
true
```

Inspect receiver status:

```sql
SELECT
    status,
    sender_host,
    sender_port,
    latest_end_lsn,
    latest_end_time
FROM pg_stat_wal_receiver;
```

The exact available columns depend on the PostgreSQL version.

### Interpret the results

- Is the standby connected?
- Is WAL being received?
- Is replay progressing?
- Is replication synchronous or asynchronous?
- Is the standby serving read-only traffic?
- Is the standby sufficiently current for the intended application use?

Create:

`ha-health-inspection.md`

---

# 🚨 19. Production Troubleshooting Scenarios

A production engineer must diagnose failures systematically.

Let's examine common scenarios.

## Scenario 1 — Application Cannot Connect

Possible causes:

- PostgreSQL service stopped.
- Wrong hostname.
- Wrong port.
- Firewall restriction.
- Incorrect password.
- Incorrect `pg_hba.conf` rule.
- DNS failure.
- Server not listening on expected interface.

### Investigation

```bash
pg_isready -h localhost -p 5432
```

Remember that `pg_isready` checks whether PostgreSQL is accepting connections.

It does not prove that the application can successfully authenticate.

Then inspect:

```sql
SHOW listen_addresses;
```

```sql
SHOW port;
```

Review the relevant authentication rules and server logs.

## Scenario 2 — Connection Exhaustion

Symptoms:

- New application connections fail.
- Connection count approaches `max_connections`.
- Backend requests wait or fail.

Possible approaches:

- Investigate connection leaks.
- Review application pool sizing.
- Consider PgBouncer.
- Inspect long-running sessions.
- Review idle-in-transaction sessions.
- Evaluate database connection limits.

Do not blindly increase `max_connections`.

More connections consume additional resources and can reduce performance.

## Scenario 3 — Database Server Uses Excessive Memory

Investigate:

- `work_mem`.
- Concurrent queries.
- Large sorts and hash operations.
- Backend memory consumption.
- Operating-system memory pressure.
- Swap usage.
- Application connection count.

Do not assume `shared_buffers` is the only source of PostgreSQL memory consumption.

## Scenario 4 — Standby Is Not Receiving WAL

Investigate:

- Primary availability.
- Network connectivity.
- Replication authentication.
- `pg_hba.conf`.
- Replication role.
- WAL sender capacity.
- Replication slot state.
- Standby logs.
- Disk capacity.
- WAL retention.

Never delete WAL files manually to resolve replication storage pressure.

## Scenario 5 — Unexpected Database Exposure

Immediate priorities:

1. Restrict unintended network exposure.
2. Preserve relevant logs and evidence.
3. Identify affected database roles.
4. Investigate authentication activity.
5. Rotate credentials where appropriate.
6. Review permissions.
7. Assess potential data access.
8. Follow the incident response procedure.

Avoid destroying evidence while attempting to fix the problem.

---

# 🧠 20. Production Readiness Checklist

Before deploying a PostgreSQL system, review these areas.

| Area | Validation question |
|---|---|
| Infrastructure | Is compute capacity appropriate? |
| Storage | Is storage capacity sufficient? |
| Networking | Is access restricted appropriately? |
| Authentication | Are suitable authentication methods configured? |
| Authorisation | Are roles least-privileged? |
| TLS | Is server identity verified where required? |
| Encryption | Is stored data adequately protected? |
| Configuration | Are settings documented and reviewed? |
| Deployment | Is deployment repeatable? |
| Migrations | Are schema changes compatible? |
| Availability | Is there a defined failure strategy? |
| Replication | Is replication health observable? |
| Backup | Is backup strategy defined? |
| Recovery | Has restoration been tested? |
| Monitoring | Are important failure conditions detected? |
| Documentation | Are runbooks available? |

A checklist is not proof by itself.

Every important item should have supporting validation evidence.

---

# 📚 21. AKTU Examination Preparation

## Short-Answer Questions

1. Define production database infrastructure.
2. Differentiate development, staging and production.
3. What is `postgresql.conf`?
4. What is `pg_hba.conf`?
5. Define authentication.
6. Define authorisation.
7. What is the principle of least privilege?
8. What is TLS?
9. Differentiate encryption at rest and encryption in transit.
10. Define high availability.
11. What is streaming replication?
12. Define failover.
13. What is split brain?
14. What is fencing?
15. What is a rolling deployment?

## Long-Answer Questions

1. Explain the components of PostgreSQL production infrastructure.
2. Explain PostgreSQL configuration management.
3. Discuss database authentication and authorisation.
4. Explain `pg_hba.conf` and its rule-processing behaviour.
5. Explain TLS and certificate validation.
6. Discuss encryption at rest and encryption in transit.
7. Explain containerised PostgreSQL deployment.
8. Explain PostgreSQL high-availability architecture.
9. Differentiate synchronous and asynchronous replication.
10. Explain failover and split-brain prevention.

## GATE-Style Questions

### Question 1

Which PostgreSQL configuration file primarily controls client authentication rules?

A. `postgresql.conf`  
B. `pg_hba.conf`  
C. `pg_ident.conf`  
D. `pg_wal`

**Answer:** B.

### Question 2

Which statement about `work_mem` is correct?

A. It is a fixed memory allocation for the entire server.  
B. It applies to eligible individual query operations.  
C. It stores all database tables.  
D. It controls the WAL directory size.

**Answer:** B.

### Question 3

What is the primary purpose of TLS?

A. Database indexing.  
B. Network communication protection.  
C. Table partitioning.  
D. Query optimisation.

**Answer:** B.

### Question 4

Which architecture is commonly used for PostgreSQL physical high availability?

A. Primary and standby.  
B. Single client and one table.  
C. Multiple independent CSV files.  
D. One SQL query and multiple indexes.

**Answer:** A.

### Question 5

What is the major danger of split brain?

A. Both servers become read-only automatically.  
B. Multiple nodes may accept writes and diverge.  
C. WAL is no longer generated.  
D. All backups are automatically deleted.

**Answer:** B.

---

# 🧠 22. Deep Understanding Challenge

Try answering these questions without looking at the explanations.

1. Why is a development database not automatically suitable for production?
2. What is the difference between CPU pressure and memory pressure?
3. Why can excessive `work_mem` become dangerous?
4. Why is `effective_cache_size` not an actual memory allocation?
5. What is the difference between a container and a virtual machine?
6. Why must database storage persist beyond the container lifecycle?
7. Why should an application avoid connecting as PostgreSQL superuser?
8. Why does `pg_hba.conf` rule ordering matter?
9. What is the difference between TLS encryption and hostname verification?
10. Why is encrypted backup storage useless if encryption keys are lost?
11. Why are database migrations important during application deployment?
12. Why does application rollback not automatically reverse database changes?
13. Why does a standby server not automatically guarantee high availability?
14. What is the difference between synchronous and asynchronous replication?
15. Why is fencing necessary in some failover architectures?

---

# 🏆 23. Module 01 Mastery Checklist

## Infrastructure

- [ ] I understand production infrastructure.
- [ ] I can distinguish development, staging and production.
- [ ] I understand CPU, RAM, storage and network requirements.
- [ ] I can inspect Linux resource utilisation.
- [ ] I understand database storage architecture.
- [ ] I understand deployment models.

## Configuration

- [ ] I understand PostgreSQL configuration files.
- [ ] I can inspect active configuration paths.
- [ ] I understand configuration contexts.
- [ ] I can inspect parameter sources.
- [ ] I understand reload versus restart.
- [ ] I can explain important memory settings.

## Security

- [ ] I understand authentication and authorisation.
- [ ] I can create separate database roles.
- [ ] I understand least privilege.
- [ ] I can configure appropriate privileges.
- [ ] I understand `pg_hba.conf`.
- [ ] I understand SCRAM-SHA-256.
- [ ] I understand TLS.
- [ ] I understand `verify-full`.
- [ ] I understand encryption at rest.
- [ ] I understand secret management.

## Deployment

- [ ] I understand native deployment.
- [ ] I understand containerised deployment.
- [ ] I understand persistent volumes.
- [ ] I can deploy a disposable PostgreSQL container.
- [ ] I understand managed database services.
- [ ] I understand migration compatibility.
- [ ] I understand rolling deployment.
- [ ] I understand blue-green deployment.

## High Availability

- [ ] I understand primary and standby.
- [ ] I understand WAL-based physical replication.
- [ ] I understand synchronous replication.
- [ ] I understand asynchronous replication.
- [ ] I understand standby replay.
- [ ] I understand promotion.
- [ ] I understand failover.
- [ ] I understand split brain.
- [ ] I understand fencing.
- [ ] I understand safe rejoining of a former primary.

## Final Evidence

- [ ] Infrastructure inspection report completed.
- [ ] Role-access validation completed.
- [ ] TLS validation completed.
- [ ] Container deployment completed.
- [ ] HA architecture inspection completed.
- [ ] Production readiness checklist completed.

---

# 📊 24. Module 01 Assessment Rubric

| Competency | Beginner | Practitioner | Independent |
|---|---|---|---|
| Infrastructure | Identifies resources | Inspects resources | Evaluates capacity |
| Configuration | Reads settings | Changes settings safely | Manages configuration systematically |
| Security | Understands roles | Configures access | Designs security boundaries |
| TLS | Understands encryption | Validates connections | Troubleshoots certificate and identity issues |
| Deployment | Understands models | Deploys test environments | Designs controlled deployments |
| High availability | Understands replication | Inspects cluster state | Designs and validates safe failover |

Your target is independent competency supported by practical evidence.

---

# 🎉 25. Module Completion — What Comes Next?

Congratulations! 🎉

You have completed the learning roadmap for **PostgreSQL L5 Module 01 — Production Infrastructure, Security, Deployment and High Availability**.

You have learned that production database engineering requires much more than SQL.

It involves:

- Infrastructure.
- Resource planning.
- Configuration management.
- Security.
- Deployment.
- Network protection.
- Replication.
- High availability.
- Failover engineering.

But we have not yet completed the entire L5 level.

Our next module focuses on protecting data and restoring services after failures.

## 🚀 Next: L5 Module 02

**Backup, Disaster Recovery, Replication and Business Continuity Engineering**

We will deeply investigate:

1. Logical and physical backups.
2. PostgreSQL backup tools.
3. WAL archiving.
4. Point-in-time recovery.
5. Backup validation.
6. Replication operations.
7. Recovery objectives.
8. Disaster recovery architecture.
9. Business continuity.
10. Controlled recovery exercises.

---

# ❤️ Final Engineering Lesson

A beginner asks:

"How do I start PostgreSQL?" 😎

A database developer asks:

"How do I connect my application?" 🧑‍💻

A production engineer asks:

"How do I keep PostgreSQL secure and available when the application has thousands of users?" 🛡️

And an experienced reliability engineer asks:

"What happens if the primary fails, the standby is behind, the network is partitioned and the application is still trying to write?" 😭

That last question is where real production engineering begins.

**Build it carefully. Secure it properly. Test its failure behaviour. Never trust an unverified recovery procedure.** 🐘🚀
