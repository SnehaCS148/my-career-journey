# 🐘 Module 36 — PostgreSQL Production Deployment, Configuration and Operational Readiness

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `36-postgresql-production-deployment-configuration-and-operational-readiness.md`

---

# 🎯 1. Mission Brief — From Development Database to Production System

Imagine DHritii Companion OS is ready for its first public launch. 🚀

Your development database works perfectly.

Your FastAPI application connects successfully.

Your SQL queries return correct results.

Your migrations are working.

Your tests pass.

Everything looks beautiful. 😎

But now comes the real challenge.

You must deploy the database somewhere that real users can access through your application.

Suddenly, new questions appear:

- Where will PostgreSQL run?
- Who can connect to it?
- How will credentials be protected?
- How will database configuration be managed?
- What happens when PostgreSQL restarts?
- How will you know whether the database is healthy?
- How will you back up the data?
- How will you recover after a failure?
- How will application deployments interact with schema migrations?
- How will you prevent a configuration mistake from exposing the database publicly?

These are production engineering questions.

## 🧠 Our mission

By completing this module, you should be able to:

- Understand development, staging and production environments.
- Understand PostgreSQL deployment architectures.
- Install and configure PostgreSQL for a production-oriented environment.
- Understand database networking.
- Configure secure remote connectivity.
- Configure authentication and authorization.
- Manage production configuration.
- Understand TLS and database encryption considerations.
- Deploy PostgreSQL using native packages and containers.
- Understand Docker-based PostgreSQL deployment.
- Understand persistent storage and volumes.
- Integrate PostgreSQL with FastAPI.
- Manage database migrations during deployment.
- Configure health checks.
- Implement backup and recovery readiness.
- Monitor production database operations.
- Understand deployment strategies.
- Create operational runbooks.
- Build a production-readiness checklist.
- Complete the PostgreSQL L2 implementation journey.

---

# 🧠 2. What Does Production Actually Mean?

Let's understand the word production.

Imagine you are building a school management application.

During development, you may create fake students:

```text
Aman
Rahul
Priya
Sneha
```

You can delete these records whenever you want.

You can restart the database.

You can modify the schema.

You can experiment with configuration.

Nobody is depending on that database for their real academic records.

Now imagine a university uses your application.

It contains:

- Real student information.
- Examination records.
- Course registrations.
- Attendance.
- Payment information.
- Learning progress.

You cannot casually delete the database anymore.

That environment is production.

### Definition

**A production database is a database environment that supports real application workloads and stores data that users or business operations depend upon.**

### Three major environments

```text
       DEVELOPMENT
             |
             v
      BUILD AND EXPERIMENT
             |
             v
          STAGING
             |
             v
      TEST RELEASE SAFELY
             |
             v
        PRODUCTION
             |
             v
        REAL USERS
```

| Environment | Purpose | Data |
|---|---|---|
| Development | Build and debug | Fake or local test data |
| Staging | Verify release behaviour | Representative, controlled data |
| Production | Serve real workloads | Real operational data |

### Important lesson

Staging should resemble production closely enough to reveal important deployment problems.

However, production data should not be copied into development or staging casually.

Use sanitisation, masking and access controls when realistic data is required.

---

# 🏗️ 3. Understand Production Database Architecture

A production database is not simply a PostgreSQL process.

It is part of a larger infrastructure.

Consider DHritii:

```text
                  STUDENT
                     |
                     v
               REACT FRONTEND
                     |
                     v
                HTTPS REQUEST
                     |
                     v
                FASTAPI API
                     |
                     v
             APPLICATION SERVICE
                     |
                     v
             DATABASE CONNECTION
                     |
                     v
              CONNECTION POOL
                     |
                     v
                POSTGRESQL
                     |
          ┌──────────┼──────────┐
          |          |          |
          v          v          v
        STORAGE     WAL       MEMORY
          |          |          |
          └──────────┼──────────┘
                     |
                     v
              BACKUP SYSTEM
                     |
                     v
             RECOVERY CAPABILITY
```

### Production components

| Component | Responsibility |
|---|---|
| Frontend | User interface |
| API server | Application requests |
| Database driver | Application-to-database communication |
| Connection pool | Connection reuse |
| PostgreSQL | Data processing and storage |
| Persistent storage | Durable database files |
| WAL | Recovery and replication |
| Backup system | Recoverable copies |
| Monitoring | Operational visibility |
| Security controls | Protect access and data |

### Important architectural principle

Your PostgreSQL database should normally be reachable by trusted application components, not directly by every internet user.

---

# 🏢 4. Choose a Deployment Architecture

PostgreSQL can be deployed in several ways.

## Option A — Native installation

Install PostgreSQL directly on an operating system.

Examples:

- Arch Linux.
- Ubuntu.
- Debian.
- Windows Server.

Architecture:

```text
         SERVER MACHINE
               |
       ┌───────┴────────┐
       |                |
       v                v
   APPLICATION       POSTGRESQL
                          |
                          v
                     DATA DIRECTORY
```

### Advantages

- Direct access to operating-system services.
- Straightforward storage management.
- Familiar administration.
- No container orchestration required.

### Limitations

- Environment configuration requires careful management.
- Dependency and version management must be planned.
- Deployment automation is important.
- Moving environments may require more setup work.

## Option B — Container deployment

Run PostgreSQL inside a container.

Example:

```text
          HOST MACHINE
                |
                v
          CONTAINER RUNTIME
                |
                v
       POSTGRESQL CONTAINER
                |
                v
          PERSISTENT VOLUME
                |
                v
          HOST STORAGE
```

### Advantages

- Reproducible environments.
- Easier local development.
- Consistent packaging.
- Convenient automated deployment.

### Limitations

- Storage must be configured correctly.
- Networking needs careful setup.
- Container lifecycle must not be confused with database lifecycle.
- Backups and recovery still require explicit planning.

## Option C — Managed PostgreSQL

A cloud provider manages much of the database infrastructure.

Examples include:

- Amazon RDS for PostgreSQL.
- Google Cloud SQL for PostgreSQL.
- Azure Database for PostgreSQL.
- Neon.
- Other PostgreSQL-compatible managed services.

### Advantages

- Managed infrastructure.
- Convenient provisioning.
- Integrated monitoring and backup features, depending on provider.
- Reduced server-administration burden.

### Limitations

- Provider-specific behaviour and restrictions.
- Cost.
- Network and access configuration.
- Service limits.
- Vendor dependency.
- Backup and recovery features differ.

### Important

Managed PostgreSQL does not eliminate database engineering responsibilities.

You still need to understand schema design, queries, permissions, backups, recovery and performance.

---

# 🧭 5. Understand the Database Deployment Lifecycle

A production deployment should follow a controlled sequence.

```text
       PLAN DEPLOYMENT
              |
              v
       PROVISION INFRASTRUCTURE
              |
              v
       INSTALL POSTGRESQL
              |
              v
       CONFIGURE DATABASE
              |
              v
       CREATE DATABASE ROLES
              |
              v
       CONFIGURE NETWORK SECURITY
              |
              v
       INITIALISE APPLICATION SCHEMA
              |
              v
       RUN MIGRATIONS
              |
              v
       CONNECT APPLICATION
              |
              v
       VERIFY HEALTH
              |
              v
       ENABLE PRODUCTION TRAFFIC
              |
              v
       MONITOR CONTINUOUSLY
```

Each stage should have a verification step.

Do not assume that a successful installation means a production-ready deployment.

---

# 🖥️ 6. PostgreSQL Installation on Linux

Let's use Arch Linux as one learning environment.

First, update packages:

```bash
sudo pacman -Syu
```

Install PostgreSQL:

```bash
sudo pacman -S postgresql
```

Check the installed version:

```bash
postgres --version
```

### Important

Package versions and service configuration can change.

Inspect the installed package and documentation before modifying an existing database installation.

## 6.1 Initialise a new database cluster

For a genuinely new cluster:

```bash
sudo -iu postgres initdb \
    -D /var/lib/postgres/data
```

### Very important warning

Only initialise an empty, intended data directory.

Never run `initdb` over an existing database cluster.

Never delete an existing database directory merely because PostgreSQL is not starting.

First identify and preserve existing data.

## 6.2 Start PostgreSQL

```bash
sudo systemctl start postgresql
```

Enable automatic startup:

```bash
sudo systemctl enable postgresql
```

Inspect status:

```bash
sudo systemctl status postgresql
```

## 6.3 Connect to PostgreSQL

```bash
sudo -iu postgres psql
```

Inspect the server:

```sql
SELECT version();
```

Inspect databases:

```sql
\l
```

### Important

A successful service start does not prove that the application can authenticate.

Test the exact application connection path separately.

---

# 🪟 7. PostgreSQL on Windows

On Windows, PostgreSQL is commonly installed using the official Windows distribution and installer.

After installation, verify the PostgreSQL service.

PowerShell:

```powershell
Get-Service *postgres*
```

Start the service if appropriate:

```powershell
Start-Service postgresql-x64-18
```

The service name above is an example.

Your installed PostgreSQL version may have a different service name.

Check:

```powershell
Get-Service *postgres*
```

Verify connectivity:

```powershell
psql -h localhost -p 5432 -U postgres -d postgres
```

### Important

The service account, installation directory, data directory and service name depend on installation choices.

Do not assume every Windows PostgreSQL installation uses the same paths.

---

# 🧱 8. Understand PostgreSQL's Important Configuration Files

PostgreSQL has several configuration files.

Three especially important ones are:

```text
postgresql.conf
pg_hba.conf
pg_ident.conf
```

## 8.1 postgresql.conf

Controls server configuration.

Examples:

- Port.
- Listening addresses.
- Memory settings.
- Connection limits.
- Logging.
- WAL behaviour.
- Checkpoint configuration.

Inspect its path:

```sql
SHOW config_file;
```

## 8.2 pg_hba.conf

Controls client authentication rules.

It determines which client connections are accepted and which authentication method is used.

Inspect:

```sql
SHOW hba_file;
```

## 8.3 pg_ident.conf

Maps external authentication identities to PostgreSQL roles for applicable authentication methods.

Inspect:

```sql
SHOW ident_file;
```

### Configuration architecture

```text
       CLIENT CONNECTION
               |
               v
          pg_hba.conf
               |
               v
        AUTHENTICATION
               |
               v
        POSTGRESQL ROLE
               |
               v
        DATABASE PRIVILEGES
               |
               v
          SQL ACCESS
```

### Important distinction

`postgresql.conf` configures server behaviour.

`pg_hba.conf` controls client authentication rules.

`pg_ident.conf` provides identity mappings for relevant authentication configurations.

---

# ⚙️ 9. Production Configuration Fundamentals

Let's inspect important parameters.

```sql
SHOW port;
```

```sql
SHOW listen_addresses;
```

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
SHOW logging_collector;
```

```sql
SHOW log_min_duration_statement;
```

### Understand the parameters

| Parameter | Purpose |
|---|---|
| `port` | TCP listening port |
| `listen_addresses` | Network addresses accepted by the server |
| `max_connections` | Maximum concurrent connections, subject to reserved slots and version-specific behaviour |
| `shared_buffers` | PostgreSQL shared buffer memory |
| `work_mem` | Memory budget for eligible query operations |
| `logging_collector` | Enables PostgreSQL's logging collector |
| `log_min_duration_statement` | Logs statements exceeding a configured duration |

### Important

Do not copy random production configuration values from the internet.

Configuration depends on:

- Hardware.
- Workload.
- PostgreSQL version.
- Connection count.
- Storage.
- Memory.
- Availability requirements.

Tune using measurements.

---

# 🔐 10. Create Production Database Roles

A production application should not connect as a PostgreSQL superuser.

Remember Module 04?

We learned roles, privileges and least privilege.

Let's apply that knowledge.

Create an application role:

```sql
CREATE ROLE dhritii_app
LOGIN
PASSWORD 'replace-with-a-secure-secret';
```

Create a database:

```sql
CREATE DATABASE dhritii_production
OWNER dhritii_app;
```

Connect to it:

```sql
\c dhritii_production
```

Create a schema:

```sql
CREATE SCHEMA app
AUTHORIZATION dhritii_app;
```

### Production role architecture

A more mature deployment can separate responsibilities.

```text
             POSTGRESQL
                  |
        ┌─────────┼──────────┐
        |         |          |
        v         v          v
     MIGRATION  APPLICATION  MONITORING
       ROLE       ROLE        ROLE
        |         |           |
        v         v           v
    DDL ACCESS  CRUD ACCESS  METRICS
```

### Suggested role responsibilities

| Role | Responsibility |
|---|---|
| `dhritii_owner` | Owns database objects |
| `dhritii_migrator` | Executes authorised schema migrations |
| `dhritii_app` | Performs application operations |
| `dhritii_monitor` | Reads approved monitoring information |

This is a conceptual role design.

Exact privileges should be determined by actual application requirements.

### Important

Do not grant SUPERUSER to the application role.

Do not grant unnecessary CREATEDB or CREATEROLE privileges.

Keep migration permissions separate from ordinary application permissions when practical.

---

# 🌐 11. Database Networking — localhost vs Remote Access

Let's understand where PostgreSQL listens.

Suppose PostgreSQL runs on a server.

Its default TCP port is commonly:

```text
5432
```

If your application runs on the same machine, it may connect using:

```text
localhost:5432
```

If the application runs on another machine, it needs a reachable server address.

Example:

```text
192.168.1.50:5432
```

### Network architecture

```text
      APPLICATION SERVER
               |
               |
          NETWORK
               |
               v
       DATABASE SERVER
               |
               v
           PORT 5432
               |
               v
           POSTGRESQL
```

### Configure listening addresses

Inspect:

```sql
SHOW listen_addresses;
```

A server configured to listen only on loopback addresses may reject remote TCP connections.

A remote deployment may require a suitable listening address.

Example configuration:

```conf
listen_addresses = '10.0.0.10'
port = 5432
```

The address must actually belong to the database server.

Avoid exposing PostgreSQL to every network interface without a clear requirement and appropriate network controls.

### Important

Changing `listen_addresses` requires a server restart.

Other parameters may require only reload or may be changed dynamically.

Always inspect parameter context.

---

# 🛡️ 12. Configure pg_hba.conf Safely

Suppose your FastAPI application runs on:

```text
10.0.1.20
```

Your PostgreSQL server runs on:

```text
10.0.1.30
```

You may need a rule similar to:

```conf
hostssl dhritii_production dhritii_app 10.0.1.20/32 scram-sha-256
```

### Understand the fields

| Field | Meaning |
|---|---|
| `hostssl` | TCP connection requiring SSL |
| `dhritii_production` | Database |
| `dhritii_app` | Database role |
| `10.0.1.20/32` | Allowed client address |
| `scram-sha-256` | Password authentication method |

### Why `/32`?

For IPv4, `/32` identifies one specific address.

It restricts access more narrowly than allowing an entire subnet.

### Dangerous example

```conf
host all all 0.0.0.0/0 trust
```

This is unsafe for production.

It allows matching IPv4 clients to connect without password authentication.

### Important rule

PostgreSQL uses the first matching authentication rule.

If authentication fails under that rule, PostgreSQL does not simply try the next matching line.

After editing the file, validate configuration and reload when appropriate.

---

# 🔒 13. TLS — Protect Database Communication

Imagine your application sends login credentials to PostgreSQL over a network.

Without appropriate transport protection, network attackers may be able to intercept sensitive traffic.

TLS helps protect communication.

### TLS provides

- Encryption in transit.
- Server authentication when correctly verified.
- Protection against network tampering.

### Visualisation

```text
        APPLICATION
             |
             |
       ENCRYPTED TLS
             |
             v
        POSTGRESQL
```

### Common client SSL modes

| Mode | Behaviour |
|---|---|
| `disable` | No TLS |
| `allow` | Prefer non-TLS, use TLS if needed |
| `prefer` | Prefer TLS, fall back to non-TLS |
| `require` | Require TLS, but does not necessarily verify server identity |
| `verify-ca` | Verify certificate against trusted CA |
| `verify-full` | Verify CA and server hostname |

For production clients, use an appropriately configured verification mode, commonly `verify-full`, with trusted certificates and correct hostnames.

Example connection URL:

```text
postgresql://dhritii_app:SECRET@db.example.internal:5432/dhritii_production?sslmode=verify-full
```

This is an illustrative URL.

The real hostname, credentials and certificate configuration must match your environment.

### Important

TLS does not replace authentication or authorization.

It protects communication, not the permissions granted to the database role.

---

# 🔐 14. Data Encryption at Rest

TLS protects data while travelling over a network.

But what happens if someone gains access to the underlying storage device?

That is where encryption at rest becomes relevant.

### Common approaches

- Encrypted disks.
- Encrypted cloud volumes.
- Managed database encryption.
- Filesystem-level encryption.
- Backup encryption.
- Carefully designed key management.

### Visualisation

```text
        APPLICATION
             |
             v
         POSTGRESQL
             |
             v
        DATABASE FILES
             |
             v
       ENCRYPTED STORAGE
```

### Important distinction

Storage encryption and application-level encryption solve different problems.

Storage encryption protects physical or logical storage media under the relevant threat model.

Application-level encryption can protect selected sensitive fields, but introduces key management, searchability and operational complexity.

Encryption at rest does not prevent an authorised database role from reading data through normal SQL access.

---

# 🐳 15. PostgreSQL with Docker

Containers are useful for reproducible environments.

Let's understand how PostgreSQL works inside Docker.

### Basic architecture

```text
             HOST MACHINE
                  |
                  v
              DOCKER
                  |
                  v
          POSTGRES CONTAINER
                  |
             ┌────┴────┐
             |         |
             v         v
         POSTGRES   CONFIGURATION
             |
             v
         DATA VOLUME
             |
             v
        PERSISTENT STORAGE
```

### Important concept

A container is not the same thing as persistent database storage.

If a container is removed, its writable container layer can disappear.

The database should use persistent storage.

## 15.1 Example Docker Compose configuration

File:

```text
compose.yaml
```

```yaml
services:
  db:
    image: postgres:18
    restart: unless-stopped

    environment:
      POSTGRES_DB: dhritii_lab
      POSTGRES_USER: dhritii_app
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}

    ports:
      - "127.0.0.1:5432:5432"

    volumes:
      - postgres_data:/var/lib/postgresql

volumes:
  postgres_data:
```

### Important version note

The example uses the PostgreSQL 18 image and its current official-image data-directory conventions.

For PostgreSQL 17 and earlier official images, the conventional persistent mount target is commonly `/var/lib/postgresql/data`.

Always check the official image documentation for the exact major version and selected image tag before deploying.

### Security note

The example binds the host port to loopback.

This is appropriate for local development.

For production, network exposure should be explicitly designed rather than opening the database port publicly.

### Start the container

```bash
docker compose up -d
```

Inspect containers:

```bash
docker compose ps
```

View logs:

```bash
docker compose logs db
```

Connect:

```bash
psql -h localhost -p 5432 -U dhritii_app -d dhritii_lab
```

### Important

The Compose example is a learning configuration, not a complete production deployment.

It still needs production-grade secrets management, network isolation, backup automation, monitoring, resource limits and recovery procedures.

---

# 💾 16. Persistent Storage — Never Confuse Container and Database Lifecycle

Imagine PostgreSQL is running inside a container.

The container restarts.

Should the database disappear?

No.

Persistent storage separates database files from the temporary lifecycle of a container.

### Without persistent storage

```text
CONTAINER
    |
    v
DATABASE FILES
    |
    v
CONTAINER REMOVED
    |
    v
DATA MAY BE LOST
```

### With persistent storage

```text
CONTAINER
    |
    v
DATABASE FILES
    |
    v
PERSISTENT VOLUME
    |
    v
CONTAINER RECREATED
    |
    v
DATA REMAINS AVAILABLE
```

### Important storage considerations

- Volume durability.
- Filesystem behaviour.
- Disk capacity.
- Disk performance.
- Backup coverage.
- Storage failure.
- Recovery testing.
- Permissions and ownership.

A persistent volume is not a backup.

If someone accidentally deletes all rows, the volume faithfully preserves the deleted state.

😂 That's why backups are still essential.

---

# 🔄 17. Deployment and Database Migrations

Remember Module 33?

We learned schema migrations.

Now let's apply them during application deployment.

Imagine you introduce a new field:

```sql
ALTER TABLE students
ADD COLUMN learning_level TEXT;
```

The application version deployed before this migration may not expect the new field.

The new application version may depend on it.

This creates a deployment-order problem.

### Safe conceptual sequence

```text
      OLD APPLICATION
             |
             v
      EXPAND SCHEMA
             |
             v
      DEPLOY COMPATIBLE CODE
             |
             v
       BACKFILL DATA
             |
             v
      VERIFY NEW BEHAVIOUR
             |
             v
       REMOVE OLD PATH
             |
             v
       CONTRACT SCHEMA
```

### Expand-and-contract strategy

The approach is designed to maintain compatibility while application versions change.

It is especially useful when:

- Multiple API instances run simultaneously.
- Background workers remain active.
- Deployments are rolling.
- Database migrations are not instantaneous.

### Important

Never assume that deploying a new application version and immediately dropping an old column is safe.

Old application instances may still be using that column.

---

# 🧰 18. Alembic Migration During Deployment

A common production workflow is:

```text
       CODE RELEASE
            |
            v
       BUILD ARTIFACT
            |
            v
       RUN VALIDATION
            |
            v
       EXECUTE MIGRATIONS
            |
            v
       VERIFY SCHEMA
            |
            v
       DEPLOY APPLICATION
            |
            v
       RUN HEALTH CHECKS
```

### Common Alembic commands

Inspect current migration:

```bash
alembic current
```

Inspect migration history:

```bash
alembic history
```

Apply all migrations:

```bash
alembic upgrade head
```

### Production precautions

- Review migration scripts.
- Test migrations on representative data.
- Estimate lock impact.
- Use appropriate timeouts.
- Plan for rollback or forward repair.
- Avoid running the same migration concurrently from multiple application replicas.
- Separate migration execution from normal API startup when possible.
- Verify the resulting schema.

### Important

Alembic migration history and actual database schema must remain consistent.

Do not manually modify the migration version table to make a deployment appear successful.

---

# 🏥 19. Health Checks — Is PostgreSQL Really Healthy?

A process can be running but still not be ready to serve application requests.

Consider these states:

```text
PROCESS RUNNING
       |
       v
PORT ACCEPTING CONNECTIONS
       |
       v
AUTHENTICATION WORKING
       |
       v
DATABASE AVAILABLE
       |
       v
APPLICATION QUERY SUCCESSFUL
       |
       v
READY FOR TRAFFIC
```

These are different levels of readiness.

### 19.1 Process health

Is the PostgreSQL process running?

### 19.2 Connection health

Can a client establish a connection?

### 19.3 Authentication health

Can the application authenticate using its intended role?

### 19.4 Query health

Can the application execute a simple query?

### 19.5 Application readiness

Can the complete application perform the database operations required to serve traffic?

### Example: pg_isready

```bash
pg_isready -h localhost -p 5432
```

This checks whether PostgreSQL is accepting connections.

It does not prove that a particular user can authenticate or access a specific database.

### Example: SQL health check

```sql
SELECT 1;
```

This verifies that a query can execute through the tested connection.

It is a basic check, not proof that every database subsystem is healthy.

---

# 🚦 20. Liveness vs Readiness

These two concepts are important in deployment systems.

## Liveness

Is the application process alive and making progress?

## Readiness

Is the application ready to receive traffic?

### Example

Suppose PostgreSQL is temporarily unavailable.

Your FastAPI process may still be running.

Its liveness check may succeed.

But its database-dependent readiness check may fail.

### Visualisation

```text
         FASTAPI PROCESS
                |
        ┌───────┴────────┐
        |                |
        v                v
      LIVENESS        READINESS
        |                |
        v                v
     PROCESS          DATABASE
      ALIVE           AVAILABLE?
        |                |
        v                v
      ALIVE           READY?
```

### Important

Do not make every transient database failure trigger an aggressive application restart loop.

Liveness and readiness should represent different operational conditions.

---

# 📊 21. Production Logging

Logs help us understand what happened.

PostgreSQL can log:

- Connection events.
- Disconnection events.
- Errors.
- Slow statements.
- Checkpoints.
- Deadlocks.
- Other configured server events.

Inspect relevant configuration:

```sql
SHOW log_destination;
```

```sql
SHOW logging_collector;
```

```sql
SHOW log_min_duration_statement;
```

### Example configuration

```conf
log_min_duration_statement = 500
log_connections = on
log_disconnections = on
```

This example logs statements taking longer than the configured threshold and records connection lifecycle events.

### Important

Enabling extensive connection and statement logging can increase log volume.

Choose settings according to operational requirements.

### Security considerations

Avoid logging:

- Passwords.
- Authentication secrets.
- Sensitive personal information.
- Full payment credentials.
- Sensitive SQL parameter values.

Logs should be protected with access controls and retention policies.

---

# 📈 22. Production Monitoring

Monitoring helps us detect problems before users report them.

Important metrics include:

| Category | Metrics |
|---|---|
| Availability | Connection success, readiness |
| Connections | Active, idle, waiting |
| Performance | Query latency, TPS |
| CPU | Utilisation and saturation |
| Memory | Memory pressure |
| Storage | Disk usage, I/O latency |
| WAL | Generation and retention |
| Replication | Lag and receiver status |
| Transactions | Commit and rollback activity |
| Maintenance | Autovacuum activity |
| Errors | Failed queries and connection errors |

### Useful PostgreSQL views

```sql
SELECT * FROM pg_stat_activity;
```

```sql
SELECT * FROM pg_stat_database;
```

```sql
SELECT * FROM pg_stat_replication;
```

```sql
SELECT * FROM pg_stat_user_tables;
```

### Important

System statistics views and columns differ across PostgreSQL versions.

Always verify the relevant documentation for your installed major version.

### Monitoring architecture

```text
         POSTGRESQL
              |
              v
         METRICS DATA
              |
              v
          EXPORTER
              |
              v
          PROMETHEUS
              |
              v
           GRAFANA
              |
              v
         ALERT SYSTEM
```

---

# 💾 23. Backup Readiness

A production database must have a recovery strategy.

Remember Module 20?

We learned logical backups, physical backups, WAL archiving and point-in-time recovery.

Now let's connect those concepts to production operations.

### Backup architecture

```text
             POSTGRESQL
                  |
        ┌─────────┴─────────┐
        |                   |
        v                   v
   LOGICAL BACKUP      PHYSICAL BACKUP
        |                   |
        v                   v
    SQL EXPORT          BASE BACKUP
        |                   |
        └─────────┬─────────┘
                  |
                  v
            BACKUP STORAGE
                  |
                  v
          RECOVERY PROCEDURE
```

### Logical backup

Example:

```bash
pg_dump \
    -Fc \
    -d dhritii_production \
    -f dhritii_production.dump
```

### Logical restore

Create an empty destination database first, then:

```bash
pg_restore \
    -d dhritii_restore_test \
    dhritii_production.dump
```

### Important

Logical and physical backup approaches serve different recovery requirements.

Choose according to:

- Database size.
- Recovery time objective.
- Recovery point objective.
- Backup retention.
- Point-in-time recovery requirements.
- Operational complexity.

### Critical rule

A backup that has never been restored is an unverified recovery assumption.

Test restores regularly.

---

# 🚨 24. RPO and RTO

Two important disaster-recovery objectives:

## RPO — Recovery Point Objective

How much data loss, measured in time, is acceptable?

Example:

```text
RPO = 5 minutes
```

The recovery strategy aims to limit data loss to approximately five minutes or less under its defined failure scenario.

## RTO — Recovery Time Objective

How long can the service remain unavailable?

Example:

```text
RTO = 30 minutes
```

The recovery strategy aims to restore service within approximately 30 minutes.

### Visualisation

```text
FAILURE OCCURS
      |
      v
   RECOVERY
      |
      v
SERVICE RESTORED
```

- RPO concerns the recovery point.
- RTO concerns the recovery duration.

### Example DHritii objectives

| Objective | Example target |
|---|---|
| RPO | 5 minutes |
| RTO | 30 minutes |

These are illustrative targets, not guarantees.

Actual achievable values depend on backup, WAL archiving, replication, infrastructure and recovery procedures.

---

# 🔄 25. Production Deployment Strategies

Application deployment can happen in several ways.

## Strategy A — Rolling deployment

Gradually replace old application instances with new ones.

```text
OLD VERSION
     |
     v
REPLACE INSTANCE 1
     |
     v
REPLACE INSTANCE 2
     |
     v
REPLACE INSTANCE 3
     |
     v
NEW VERSION
```

### Advantage

Can reduce downtime.

### Risk

Old and new versions may coexist temporarily.

Database schema changes must support compatibility.

## Strategy B — Blue-green deployment

Maintain two application environments.

```text
       BLUE ENVIRONMENT
              |
              |
        SWITCH TRAFFIC
              |
              v
       GREEN ENVIRONMENT
```

One environment serves production traffic while the other is prepared for deployment.

Traffic is switched when the new environment is verified.

### Advantage

Can simplify application rollback.

### Risk

Database schema changes may not be reversible simply by switching application traffic.

## Strategy C — Canary deployment

Release the new application version to a small proportion of traffic.

Observe behaviour.

Gradually increase traffic if healthy.

```text
        NEW VERSION
             |
             v
         5% TRAFFIC
             |
             v
         MONITOR
             |
             v
        25% TRAFFIC
             |
             v
         MONITOR
             |
             v
        100% TRAFFIC
```

### Important

Application rollback and database rollback are different problems.

A new application version may already have changed persistent data.

Database compatibility must be designed before the deployment.

---

# 🛡️ 26. Production Security Architecture

Let's design a secure database access path.

```text
             INTERNET
                 |
                 v
             HTTPS API
                 |
                 v
            FASTAPI SERVER
                 |
                 v
          PRIVATE NETWORK
                 |
                 v
          POSTGRESQL SERVER
                 |
                 v
           PRIVATE STORAGE
```

### Security principles

1. Do not expose PostgreSQL publicly unless explicitly required and protected.
2. Restrict database network access.
3. Use TLS for remote connections.
4. Use SCRAM-SHA-256 where appropriate.
5. Apply least-privilege database roles.
6. Keep credentials in a secrets-management system.
7. Separate migration and application privileges.
8. Restrict monitoring access.
9. Protect backup files.
10. Apply security updates.
11. Audit sensitive administrative operations.
12. Test disaster-recovery procedures.

### Important

A private network is an additional security control, not a replacement for database authentication and authorization.

---

# 🧪 27. Production Readiness Testing

Before launching DHritii, test more than whether the application starts.

### Functional verification

- Can the application connect?
- Can users authenticate?
- Can data be inserted?
- Can data be retrieved?
- Do constraints work?
- Do transactions behave correctly?
- Do migrations apply?

### Performance verification

- Are important queries within latency targets?
- Is connection pooling configured?
- Is resource utilisation acceptable?
- Are slow queries monitored?
- Is capacity sufficient?

### Security verification

- Are credentials protected?
- Is network access restricted?
- Are roles least-privileged?
- Is TLS correctly configured?
- Are secrets excluded from logs?

### Operational verification

- Are backups running?
- Have restores been tested?
- Are alerts configured?
- Are logs available?
- Are runbooks documented?
- Is recovery ownership clear?

---

# 🧰 28. Production Troubleshooting Runbook

Imagine the DHritii API suddenly reports database connection failures.

Follow a structured process.

## Step 1 — Check PostgreSQL service

Linux:

```bash
systemctl status postgresql
```

Windows:

```powershell
Get-Service *postgres*
```

## Step 2 — Check port availability

Linux:

```bash
ss -ltnp
```

Windows:

```powershell
Get-NetTCPConnection -LocalPort 5432
```

## Step 3 — Check PostgreSQL readiness

```bash
pg_isready -h localhost -p 5432
```

## Step 4 — Check authentication

```bash
psql \
    -h localhost \
    -p 5432 \
    -U dhritii_app \
    -d dhritii_production
```

## Step 5 — Inspect authentication configuration

```sql
SHOW hba_file;
```

## Step 6 — Inspect server logs

Linux systems using systemd may expose service logs through:

```bash
journalctl -u postgresql -n 100
```

The service unit name may vary.

## Step 7 — Inspect active sessions

```sql
SELECT
    pid,
    usename,
    state,
    wait_event_type,
    wait_event
FROM pg_stat_activity;
```

## Step 8 — Inspect connection limits

```sql
SHOW max_connections;
```

## Step 9 — Check storage capacity

Linux:

```bash
df -h
```

## Step 10 — Verify application configuration

Check:

- Database hostname.
- Port.
- Database name.
- Username.
- Secret availability.
- SSL mode.
- Connection timeout.
- Application pool configuration.

### Important

Do not delete PostgreSQL data directories, WAL files or database files as a troubleshooting shortcut.

Preserve evidence and investigate the failure safely.

---

# 🏗️ 29. Complete DHritii Production Deployment Architecture

Now let's combine the complete architecture.

```text
                       USERS
                         |
                         v
                    INTERNET
                         |
                         v
                  CLOUDFLARE / CDN
                         |
                         v
                   REACT FRONTEND
                         |
                         v
                    HTTPS API
                         |
                         v
                  FASTAPI BACKEND
                         |
             ┌───────────┼───────────┐
             |           |           |
             v           v           v
           AUTH       SERVICES    WORKERS
             |           |           |
             └───────────┼───────────┘
                         |
                         v
                  DATABASE LAYER
                         |
                         v
                  CONNECTION POOL
                         |
                         v
                   PRIVATE NETWORK
                         |
                         v
                     POSTGRESQL
                         |
             ┌───────────┼───────────┐
             |           |           |
             v           v           v
           WAL        STORAGE     MONITORING
             |           |           |
             v           v           v
        REPLICATION   BACKUPS     METRICS
             |           |           |
             └───────────┼───────────┘
                         |
                         v
                   OPERATIONS
```

### Architectural responsibilities

| Component | Responsibility |
|---|---|
| Cloudflare/CDN | Edge services and frontend delivery |
| React | User interface |
| FastAPI | Application APIs |
| Workers | Background processing |
| SQLAlchemy | Database toolkit and ORM |
| Psycopg | PostgreSQL driver |
| Alembic | Schema migrations |
| PostgreSQL | Persistent relational data |
| WAL | Recovery and replication |
| Backup storage | Recoverable database copies |
| Monitoring | Operational visibility |

The exact infrastructure will depend on the selected hosting platform.

---

# 🧪 30. Complete Practical Project — DHritii Production Database Deployment

## Project objective

Create a production-oriented PostgreSQL deployment for a FastAPI application.

## Required architecture

```text
dhritii-production/
├── app/
│   ├── main.py
│   ├── database.py
│   ├── dependencies.py
│   ├── models.py
│   ├── routers/
│   └── services/
├── migrations/
├── deployment/
│   ├── compose.yaml
│   └── database/
├── scripts/
│   ├── health_check.sh
│   └── backup.sh
├── tests/
├── docs/
│   ├── DEPLOYMENT.md
│   ├── SECURITY.md
│   ├── BACKUP_RECOVERY.md
│   └── OPERATIONS_RUNBOOK.md
├── alembic.ini
├── requirements.txt
└── .gitignore
```

### Required implementation stages

**Stage 1 — Environment**

- Prepare the deployment environment.
- Install or provision PostgreSQL.
- Record the PostgreSQL version.
- Configure persistent storage.

**Stage 2 — Security**

- Create dedicated database roles.
- Configure authentication.
- Restrict network access.
- Configure TLS.
- Protect credentials.

**Stage 3 — Database configuration**

- Configure server settings.
- Configure logging.
- Set appropriate timeouts.
- Review connection capacity.

**Stage 4 — Application integration**

- Configure SQLAlchemy.
- Configure connection pooling.
- Integrate FastAPI.
- Validate application connectivity.

**Stage 5 — Schema deployment**

- Configure Alembic.
- Review migrations.
- Apply migrations.
- Verify schema state.

**Stage 6 — Operational readiness**

- Configure health checks.
- Configure monitoring.
- Configure backups.
- Test restore procedures.
- Prepare incident runbooks.

**Stage 7 — Release verification**

- Run integration tests.
- Run application smoke tests.
- Verify database access controls.
- Validate latency and resource behaviour.

---

# 🧪 31. Independent Experiments

Perform these experiments in a disposable environment.

### Experiment A — Native installation

Install PostgreSQL on your Linux or Windows environment.

Verify service status and connection.

### Experiment B — Remote connectivity

Configure a controlled private-network connection between two machines.

Test authentication and connectivity.

### Experiment C — Role separation

Create application, migration and monitoring roles.

Verify that each role has only the required privileges.

### Experiment D — TLS

Configure TLS for a test PostgreSQL server.

Verify certificate validation using the intended client configuration.

### Experiment E — Docker persistence

Run PostgreSQL using Docker Compose.

Insert records.

Restart the container.

Verify that data remains available through the persistent volume.

### Experiment F — Migration deployment

Apply an Alembic migration to a test deployment.

Verify schema and application compatibility.

### Experiment G — Health checks

Compare:

- Process status.
- `pg_isready`.
- Authenticated connection.
- SQL health check.
- Application readiness.

### Experiment H — Backup restoration

Create a logical backup.

Restore it into a separate test database.

Validate important records.

### Experiment I — Deployment failure

Simulate a controlled application startup failure.

Verify that the database remains intact.

### Experiment J — Operational investigation

Create a controlled database connection failure.

Use logs, readiness checks and configuration inspection to identify the cause.

---

# 📋 32. Production Deployment Checklist

| Area | Requirement | Verified |
|---|---|---|
| Installation | Correct PostgreSQL version | ☐ |
| Storage | Persistent database storage | ☐ |
| Networking | Restricted database access | ☐ |
| Authentication | Secure authentication method | ☐ |
| Authorization | Least-privilege roles | ☐ |
| TLS | Secure remote connections | ☐ |
| Secrets | Protected credentials | ☐ |
| Configuration | Reviewed PostgreSQL settings | ☐ |
| Application | Successful database connection | ☐ |
| Pooling | Controlled connection pool | ☐ |
| Migrations | Migration state verified | ☐ |
| Health | Database health checks | ☐ |
| Logging | Useful and protected logs | ☐ |
| Monitoring | Metrics and alerts | ☐ |
| Backup | Automated backup process | ☐ |
| Recovery | Restore procedure tested | ☐ |
| Performance | Representative workload tested | ☐ |
| Documentation | Operational runbook | ☐ |
| Security | Deployment security review | ☐ |
| Release | Application smoke tests | ☐ |

---

# 🧠 33. AKTU Examination Preparation

## Important theory questions

**Q1. What is a production database?**

A production database is a database environment supporting real application workloads and storing operational data.

**Q2. Differentiate development and production environments.**

Development is primarily used to build and debug applications, while production serves real users and requires controlled operations.

**Q3. What is PostgreSQL deployment?**

Deployment is the process of provisioning, configuring and making PostgreSQL available for application use.

**Q4. What is `postgresql.conf`?**

It is PostgreSQL's main server configuration file.

**Q5. What is `pg_hba.conf`?**

It controls client authentication rules.

**Q6. What is TLS?**

Transport Layer Security protects communication through encryption and appropriate authentication.

**Q7. What is persistent storage?**

Persistent storage retains data beyond the lifecycle of an individual container or process.

**Q8. What is a database health check?**

A health check verifies a defined aspect of database availability or operation.

**Q9. Differentiate liveness and readiness.**

Liveness checks whether a process is alive, while readiness checks whether it is prepared to serve traffic.

**Q10. What is a production migration?**

It is a controlled schema or data change applied to an operational database.

**Q11. What is RPO?**

Recovery Point Objective defines the acceptable recovery point and associated data-loss window.

**Q12. What is RTO?**

Recovery Time Objective defines the target time to restore service after a failure.

**Q13. Why is backup restoration testing important?**

It verifies that backups are usable and that the recovery procedure works.

**Q14. What is a rolling deployment?**

A deployment strategy that gradually replaces old application instances with new instances.

---

# 🧩 34. GATE-Style Conceptual Questions

**Q1.** Which PostgreSQL configuration file controls server settings?

Answer: `postgresql.conf`.

**Q2.** Which file defines client authentication rules?

Answer: `pg_hba.conf`.

**Q3.** Does a running PostgreSQL process prove that an application can authenticate?

Answer: No.

**Q4.** Does a persistent Docker volume replace database backups?

Answer: No.

**Q5.** Which SSL mode verifies both trusted certificate chain and server hostname?

Answer: `verify-full`.

**Q6.** Does TLS automatically provide database authorization?

Answer: No.

**Q7.** What does `pg_isready` verify?

Answer: Whether PostgreSQL is accepting connections.

**Q8.** What does RPO describe?

Answer: The acceptable recovery point and data-loss window.

**Q9.** What does RTO describe?

Answer: The target recovery duration.

**Q10.** Should ordinary application roles normally have SUPERUSER privileges?

Answer: No.

---

# 🧠 35. Knowledge Check

### Question 1

Which file contains PostgreSQL server configuration?

A. `postgresql.conf`  
B. `README.md`  
C. `package.json`  
D. `index.html`

### Question 2

Which file controls client authentication rules?

A. `pg_hba.conf`  
B. `postgresql.auto.conf` only  
C. `Dockerfile`  
D. `requirements.txt`

### Question 3

What is the purpose of TLS?

A. Encrypt communication  
B. Create indexes  
C. Delete sessions  
D. Increase table size

### Question 4

What is persistent storage used for?

A. Retaining database files beyond container lifecycle  
B. Replacing SQL  
C. Removing WAL  
D. Creating API endpoints

### Question 5

Does `pg_isready` verify that a specific application role can access all required tables?

A. Yes  
B. No

### Question 6

Which SSL mode verifies the certificate chain and server hostname?

A. `disable`  
B. `require`  
C. `verify-full`  
D. `allow`

### Question 7

What does RPO measure?

A. Recovery point objective  
B. Query plan output  
C. Connection pool size  
D. Database schema version

### Question 8

What does RTO measure?

A. Recovery time objective  
B. Row count  
C. CPU frequency  
D. Number of databases

### Question 9

Should production application roles normally have SUPERUSER?

A. Yes  
B. No

### Question 10

Why should database restores be tested?

A. To verify recovery capability  
B. To delete indexes  
C. To increase latency  
D. To bypass authentication

**Answer key:** 1-A, 2-A, 3-A, 4-A, 5-B, 6-C, 7-A, 8-A, 9-B, 10-A.

---

# 🏆 36. Independent Engineering Challenges

## Beginner Challenges

1. Explain development, staging and production.
2. Install PostgreSQL on your operating system.
3. Inspect PostgreSQL service status.
4. Identify PostgreSQL configuration files.
5. Inspect `listen_addresses`.
6. Inspect `max_connections`.
7. Create a dedicated application role.
8. Explain database authentication.
9. Run `pg_isready`.
10. Explain TLS.

## Intermediate Challenges

11. Configure a controlled remote connection.
12. Configure SCRAM authentication.
13. Restrict database access through networking.
14. Configure PostgreSQL logging.
15. Deploy PostgreSQL using Docker.
16. Configure persistent storage.
17. Integrate FastAPI with production configuration.
18. Run Alembic migrations.
19. Configure database readiness checks.
20. Create a logical backup.

## Advanced Challenges

21. Restore a backup into a separate environment.
22. Design role separation.
23. Configure TLS certificate verification.
24. Create an operational runbook.
25. Design a deployment strategy.
26. Design an expand-and-contract migration.
27. Define RPO and RTO objectives.
28. Design monitoring and alerting.
29. Test a controlled failure scenario.
30. Produce a production-readiness report.

## Professional Challenge — DHritii Production Database Deployment

Prepare a complete production-oriented PostgreSQL deployment architecture for DHritii Companion OS.

### Required evidence

- Architecture diagram.
- PostgreSQL deployment configuration.
- Database role design.
- Network access policy.
- TLS configuration.
- Secret-management strategy.
- Persistent storage design.
- Application connection configuration.
- Alembic migration workflow.
- Health-check implementation.
- Monitoring strategy.
- Backup and restore procedures.
- RPO and RTO definitions.
- Incident runbook.
- Security review.
- Production-readiness checklist.

---

# 📋 37. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Environment management | Distinguish development, staging and production |
| Deployment architecture | Explain deployment options |
| PostgreSQL installation | Install and verify server |
| Configuration | Inspect and configure server parameters |
| Networking | Configure controlled database connectivity |
| Authentication | Configure secure authentication |
| Authorization | Implement least-privilege roles |
| TLS | Configure and verify encrypted connections |
| Storage | Configure persistent database storage |
| Docker | Deploy PostgreSQL in a container |
| Migrations | Apply schema changes safely |
| Health checks | Verify database readiness |
| Logging | Configure operational logs |
| Monitoring | Identify useful database metrics |
| Backup | Execute database backups |
| Recovery | Restore and verify backups |
| Security | Apply production access controls |
| Deployment | Execute a controlled release |
| Operations | Document troubleshooting procedures |

### L2 completion standard

You should be able to prepare, configure, deploy, connect, verify, secure and maintain a production-oriented PostgreSQL environment, with documented backup, recovery, monitoring and operational procedures.

---

# 🎓 38. PostgreSQL L2 — Implementation Journey Completion

Congratulations! 🎉

You have reached the final module of PostgreSQL L2. 🐘

Let's review the engineering journey.

| Module | Engineering capability |
|---|---|
| 01 | Implementation environment |
| 02 | Server administration |
| 03 | Database and schema management |
| 04 | Roles and access control |
| 05 | DDL and schema implementation |
| 06 | Data types |
| 07 | INSERT, UPDATE and DELETE |
| 08 | SELECT and filtering |
| 09 | Expressions and functions |
| 10 | Aggregation |
| 11 | Joins |
| 14 | Views and materialised views |
| 15 | Functions, procedures and triggers |
| 17 | Query optimisation |
| 18 | Transactions and concurrency |
| 20 | Backup and recovery |
| 21 | Replication and high availability |
| 22 | Logical replication |
| 23 | Import, export and ETL |
| 24 | Partitioning |
| 32 | Monitoring and observability |
| 33 | Schema migrations |
| 34 | Application integration |
| 35 | Benchmarking and capacity planning |
| 36 | Production deployment |

**Note:** The table records the modules delivered in this learning sequence; skipped module numbers have not been silently treated as completed.

---

# 🧠 39. Final L2 Engineering Assessment

Before moving to L3, you should demonstrate that you can independently perform the following.

### Database implementation

- Install PostgreSQL.
- Create and manage databases.
- Create schemas.
- Create roles.
- Implement tables and constraints.
- Execute CRUD operations.
- Write joins and aggregate queries.
- Implement database functions and triggers.

### Database engineering

- Analyse query execution plans.
- Implement indexing strategies.
- Manage transactions.
- Investigate locking.
- Understand WAL and recovery.
- Configure backups.
- Configure replication.
- Implement logical replication.
- Import and export data.
- Implement partitioning.

### Application engineering

- Connect PostgreSQL to Python.
- Use Psycopg.
- Use SQLAlchemy.
- Integrate FastAPI.
- Implement parameterised SQL.
- Manage connection pools.
- Implement migrations.
- Write integration tests.

### Operational engineering

- Monitor PostgreSQL.
- Investigate bottlenecks.
- Benchmark workloads.
- Estimate capacity.
- Deploy PostgreSQL.
- Configure security.
- Verify backups.
- Execute recovery procedures.
- Document operations.

### Mastery rule

Reading an explanation is not sufficient evidence of mastery.

For each capability, you should be able to:

1. Explain the concept.
2. Implement it.
3. Test it.
4. Debug it.
5. Explain the trade-offs.
6. Document the result.

---

# 🔗 40. Knowledge Bridge — PostgreSQL L3: Engineering

L2 taught us how to implement PostgreSQL systems.

But professional engineering demands something more.

Imagine PostgreSQL is already deployed in DHritii.

It serves thousands of users.

Now a production incident occurs.

A query becomes slow.

The database experiences lock contention.

Autovacuum falls behind.

Replication lag increases.

A migration creates an unexpected lock.

A backup fails.

You are responsible for finding the cause and restoring reliable operation.

This is no longer just implementation.

This is **database engineering**.

## 🚀 Next Level — PostgreSQL L3: Engineer

The next level will focus on independent troubleshooting and deeper engineering capabilities.

### Expected engineering domains

- Advanced query-plan investigation.
- Index design and diagnosis.
- MVCC and vacuum engineering.
- Transaction and lock investigation.
- Deadlock analysis.
- WAL and checkpoint tuning.
- Replication-lag diagnosis.
- Backup and recovery incident simulations.
- Schema-migration failure recovery.
- Production incident response.
- Database performance optimisation.
- Root-cause analysis.
- Advanced PostgreSQL internals.
- Independent technical decision-making.

---

# ❤️ Final Engineering Reminder

A beginner asks:

"How do I install PostgreSQL?"

An implementer asks:

"How do I configure PostgreSQL and connect my application?"

An engineer asks:

"What happens when the server loses power, storage fills up, connections are exhausted, replication falls behind and a deployment fails halfway through?" 😂

And a professional engineer has already prepared the recovery plan before those incidents happen. 🧠

Remember:

1. **Production requires controlled configuration.** ⚙️
2. **Database access must be restricted.** 🔐
3. **TLS protects network communication.** 🛡️
4. **Persistent storage is not a backup.** 💾
5. **Migrations require deployment planning.** 📜
6. **Health checks must test the intended level of readiness.** 🏥
7. **Monitoring must reveal operational problems.** 📊
8. **Recovery procedures must be tested.** 🔄
9. **Application and database deployments must remain compatible.** 🏗️
10. **Production readiness is demonstrated through evidence, not assumptions.** 🚀

**L2 is not about memorising PostgreSQL commands anymore; it is about being able to build a working database system that another engineer can deploy, verify, operate and recover.** ❤️
