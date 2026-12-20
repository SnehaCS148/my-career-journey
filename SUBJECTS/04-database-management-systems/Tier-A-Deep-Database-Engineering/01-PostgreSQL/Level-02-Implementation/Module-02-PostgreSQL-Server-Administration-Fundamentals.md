# Module 02 — PostgreSQL Server Administration Fundamentals 🎛️

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Phase:** A — Environment and Database Administration  
> **Module:** 02 of 36  
> **Previous Module:** 01 — Implementation Environment  
> **Next Module:** 03 — Database and Schema Management

---

# 🎯 1. Mission Briefing — Become the Controller of PostgreSQL

Imagine that you have successfully installed PostgreSQL.

You created a database.

You executed SQL queries.

Everything works perfectly. 🥳

But the next morning, you open your application and discover:

```text
ERROR: Connection refused
```

Your application cannot access the database.

What happened?

Maybe PostgreSQL stopped running.

Maybe its configuration changed.

Maybe the server failed during startup.

Maybe the database reached its connection limit.

Maybe the application is connecting to the wrong port.

A database engineer must know how to investigate these situations.

That is our mission in this module.

## 1.1 What Will You Learn?

You will learn how to:

- Understand PostgreSQL server lifecycle.
- Start and stop PostgreSQL safely.
- Restart and reload the server.
- Inspect PostgreSQL processes.
- Locate configuration files.
- Understand `postgresql.conf`.
- Understand `pg_hba.conf`.
- Inspect server logs.
- Monitor active connections.
- Diagnose startup failures.
- Investigate connection failures.
- Verify configuration changes.
- Maintain a development server safely.

**The goal is not to memorise administration commands. The goal is to understand what each command changes and why.** 🧠

---

# 🏙️ 2. PostgreSQL as a Living City

Let's build a mental model.

Imagine PostgreSQL as a small city. 🏙️

The city has:

- A central control office.
- Workers.
- Communication gates.
- Storage buildings.
- Security rules.
- Maintenance teams.
- Activity records.

PostgreSQL also has these components.

```text
                  POSTGRESQL CITY
                         |
              +----------+----------+
              |          |          |
              v          v          v
           CONTROL    WORKERS     SECURITY
           PROCESS    PROCESSES   RULES
              |          |          |
              v          v          v
           Startup    Backends    pg_hba.conf
           Shutdown   Autovacuum  Authentication
           Config     Checkpoint  Authorization
              |          |          |
              +----------+----------+
                         |
                         v
                    DATABASE SERVER
                         |
              +----------+----------+
              |                     |
              v                     v
           STORAGE                LOGS
              |                     |
              v                     v
          Data Files            Diagnostics
          WAL Files             Error History
          Indexes               Server Events
```

This is a conceptual model, not a literal PostgreSQL internal process diagram.

Let's examine each part.

---

# 🧠 3. What Is a PostgreSQL Server?

A PostgreSQL server is a running database engine that accepts client connections and performs database operations.

It manages:

1. Connections.
2. SQL processing.
3. Transactions.
4. Database storage.
5. Concurrency.
6. Memory.
7. Background activities.
8. Recovery.
9. Security.
10. Server configuration.

The server is not the same thing as a database.

A single PostgreSQL server instance can manage multiple databases within its cluster.

## 3.1 PostgreSQL Server Architecture

A simplified architecture looks like this:

```text
                    CLIENT APPLICATIONS
                            |
              +-------------+-------------+
              |             |             |
              v             v             v
            psql         DBeaver        Python App
              |             |             |
              +-------------+-------------+
                            |
                            v
                      POSTGRESQL
                       LISTENER
                            |
                            v
                       POSTMASTER
                            |
               +------------+------------+
               |            |            |
               v            v            v
            Backend      Backend      Backend
            Process      Process      Process
               |            |            |
               +------------+------------+
                            |
                            v
                     SHARED MEMORY
                            |
               +------------+------------+
               |                         |
               v                         v
           SHARED BUFFERS              WAL
               |                         |
               v                         v
          DATA PAGES                  WAL FILES
               |                         |
               +------------+------------+
                            |
                            v
                     DATABASE STORAGE
```

PostgreSQL normally uses a process-based server architecture.

A client connection generally gets a dedicated backend process.

There are also background processes and, depending on configuration and workload, parallel workers.

The exact process arrangement depends on the PostgreSQL version and enabled features.

## 3.2 The Postmaster Process

The main PostgreSQL server process is commonly called the postmaster.

Its responsibilities include:

- Starting the server.
- Listening for connection requests.
- Accepting connections.
- Creating backend processes.
- Managing server-level lifecycle.

Think of it as the central reception desk of our database city. 🏢

When a client wants to connect, the postmaster coordinates the connection process.

## 3.3 Backend Processes

A backend process handles a client session.

For example:

```text
CLIENT A ----> BACKEND A
CLIENT B ----> BACKEND B
CLIENT C ----> BACKEND C
```

Each backend processes requests for its associated session.

A backend can:

- Execute SQL.
- Manage transaction state.
- Access shared buffers.
- Acquire locks.
- Return results.

## 3.4 Background Processes

PostgreSQL also uses background processes.

Some important examples:

| Process | Purpose |
|---|---|
| Background writer | Writes dirty shared buffers opportunistically |
| Checkpointer | Coordinates checkpoints |
| WAL writer | Writes WAL buffers to WAL files |
| Autovacuum launcher | Coordinates autovacuum workers |
| Autovacuum worker | Performs vacuum and analyse maintenance |
| WAL sender | Sends WAL to connected replication clients |
| WAL receiver | Receives WAL from a primary server |
| Archiver | Archives completed WAL segments when archiving is enabled |

Not every process is necessarily active in every environment.

The process architecture can also change as PostgreSQL versions evolve.

---

# ⚙️ 4. PostgreSQL Server Lifecycle

A server has a lifecycle.

It can be:

- Installed.
- Initialised.
- Started.
- Running.
- Reloaded.
- Restarted.
- Stopped.

Let's visualise the lifecycle.

```text
               POSTGRESQL SERVER
                       |
                       v
                INITIALISED?
                       |
                 +-----+-----+
                 |           |
                NO          YES
                 |           |
                 v           v
             INITDB       STARTUP
                             |
                             v
                         RUNNING
                             |
             +---------------+---------------+
             |               |               |
             v               v               v
          RELOAD          RESTART           STOP
             |               |               |
             v               v               v
       SAME SERVER       NEW SERVER       SHUTDOWN
        PROCESS          STARTUP          COMPLETE
```

A critical distinction:

**Reload and restart are not the same operation.**

Let's understand why.

---

# ▶️ 5. Starting PostgreSQL

Starting PostgreSQL means bringing the database server into operation.

The exact command depends on the operating system and how PostgreSQL was installed.

## 5.1 Windows — Start PostgreSQL

Open PowerShell as an administrator when required.

First inspect available PostgreSQL services:

```powershell
Get-Service *postgres*
```

Example:

```text
Status      Name
------      ----
Stopped     postgresql-x64-18
```

Start the actual service:

```powershell
Start-Service -Name "postgresql-x64-18"
```

Replace the example service name with the one present on your computer.

Verify:

```powershell
Get-Service -Name "postgresql-x64-18"
```

Expected state:

```text
Status: Running
```

### Why Does This Work?

Windows manages background services through its Service Control Manager.

The PostgreSQL installer normally registers a Windows service.

Starting that service starts the configured PostgreSQL server instance.

## 5.2 Arch Linux — Start PostgreSQL

Execute:

```bash
sudo systemctl start postgresql
```

Check:

```bash
systemctl status postgresql
```

Expected state:

```text
Active: active (running)
```

### What Is systemd?

`systemd` is the service manager commonly used by modern Linux distributions, including Arch Linux.

It manages services and other system units.

For example:

```text
systemd
   |
   +---- PostgreSQL
   |
   +---- Network Manager
   |
   +---- SSH
   |
   +---- Other Services
```

PostgreSQL is one service among many.

---

# 🔄 6. Enabling PostgreSQL at System Startup

Starting a service and enabling it are different operations.

Imagine switching on a light.

- Start means turn it on now.
- Enable means configure it to turn on automatically under the relevant startup conditions.

## 6.1 Windows

A PostgreSQL Windows service commonly has an automatic startup configuration installed by the installer.

Inspect:

```powershell
Get-CimInstance Win32_Service |
    Where-Object {$_.Name -like "*postgres*"} |
    Select-Object Name, State, StartMode
```

Possible startup modes include:

- Auto.
- Manual.
- Disabled.

To configure automatic startup, use the actual service name:

```powershell
Set-Service -Name "postgresql-x64-18" -StartupType Automatic
```

## 6.2 Arch Linux

Enable PostgreSQL at boot:

```bash
sudo systemctl enable postgresql
```

Enable and start in one operation:

```bash
sudo systemctl enable --now postgresql
```

Check whether it is enabled:

```bash
systemctl is-enabled postgresql
```

Check whether it is running:

```bash
systemctl is-active postgresql
```

These commands answer different questions.

| Command | Question |
|---|---|
| `is-enabled` | Is startup integration enabled? |
| `is-active` | Is the service currently active? |
| `status` | What is the current service state and recent status information? |

---

# ⏹️ 7. Stopping PostgreSQL Safely

Stopping PostgreSQL means shutting down the server.

This matters because active applications may be using the database.

## 7.1 Windows

```powershell
Stop-Service -Name "postgresql-x64-18"
```

Use the actual service name.

Verify:

```powershell
Get-Service -Name "postgresql-x64-18"
```

## 7.2 Arch Linux

```bash
sudo systemctl stop postgresql
```

Verify:

```bash
systemctl status postgresql
```

## 7.3 Why Must Shutdown Be Controlled?

Imagine someone suddenly disconnects power from a computer laboratory.

The database may need to perform recovery when it starts again.

A normal PostgreSQL shutdown coordinates termination of processes and flushing of required state.

PostgreSQL supports different shutdown modes through its server-control mechanisms.

| Shutdown mode | Behaviour |
|---|---|
| Smart | Waits for clients to disconnect |
| Fast | Terminates active sessions and performs a controlled shutdown |
| Immediate | Stops processes immediately; crash recovery is required on next startup |

For normal administration, use the service manager or an appropriate controlled shutdown procedure.

Do not use immediate shutdown as a routine shortcut.

---

# 🔁 8. Restarting PostgreSQL

A restart means stopping and starting the server.

Why would we restart?

Examples:

- A configuration parameter requires restart.
- Server settings have changed.
- A controlled maintenance operation is required.
- A service recovery procedure requires a restart.

## Windows

```powershell
Restart-Service -Name "postgresql-x64-18"
```

## Arch Linux

```bash
sudo systemctl restart postgresql
```

Verify the service after restarting.

```bash
systemctl status postgresql
```

On Windows:

```powershell
Get-Service *postgres*
```

**Important:** A restart interrupts existing database sessions.

Never casually restart a production database without understanding its application impact.

---

# 🔃 9. Reloading PostgreSQL Configuration

Now comes a very important distinction.

Suppose you change a configuration setting.

Does PostgreSQL always need a complete restart?

No.

Some configuration parameters can be reloaded while the server continues running.

This is called configuration reload.

## 9.1 What Happens During Reload?

```text
              POSTGRESQL RUNNING
                      |
                      v
              CONFIGURATION EDITED
                      |
                      v
                 RELOAD SIGNAL
                      |
                      v
              CONFIGURATION READ
                      |
                      v
              NEW VALUES APPLIED
                      |
                      v
             SERVER CONTINUES RUNNING
```

A reload does not mean every configuration parameter is applied immediately.

Some parameters require a restart.

## 9.2 Windows Reload

Use:

```powershell
& "C:\Program Files\PostgreSQL\18\bin\pg_ctl.exe" reload -D "C:\Program Files\PostgreSQL\18\data"
```

Adjust the installation version and data directory to your actual environment.

You can also use SQL:

```sql
SELECT pg_reload_conf();
```

## 9.3 Arch Linux Reload

Use:

```bash
sudo systemctl reload postgresql
```

You can also execute:

```sql
SELECT pg_reload_conf();
```

## 9.4 How Do You Know Whether a Setting Needs Restart?

PostgreSQL provides configuration metadata.

Execute:

```sql
SELECT
    name,
    setting,
    context,
    pending_restart
FROM pg_settings
WHERE name IN (
    'max_connections',
    'shared_buffers',
    'work_mem',
    'log_min_duration_statement'
);
```

Important columns:

| Column | Meaning |
|---|---|
| `name` | Configuration parameter |
| `setting` | Current effective value |
| `context` | Configuration change context |
| `pending_restart` | Whether a restart is pending for the changed value |

The `context` field provides information about when a parameter can be changed.

Common contexts include:

- `postmaster`: Requires server restart.
- `sighup`: Can be changed through configuration reload.
- `backend`: Applies to newly started backend processes.
- `superuser`: Can be changed by a superuser.
- `user`: Can be changed by a user within permitted scope.
- `internal`: Not intended for ordinary user modification.

The exact parameter behaviour must be checked in the documentation for the installed PostgreSQL version.

---

# 🧠 10. The Three Important Server Operations

Let's compare them.

| Operation | What happens? | Existing sessions |
|---|---|---|
| Reload | Re-read reloadable configuration | Normally remain connected |
| Restart | Stop and start server | Interrupted |
| Stop | Shut down server | Disconnected |

### Memory Trick

```text
RELOAD  = REFRESH SETTINGS
RESTART = REBUILD RUNNING SERVER
STOP    = SHUT DOWN SERVER
```

These are different operational decisions.

---

# 🗂️ 11. PostgreSQL Configuration Files

PostgreSQL behaviour is controlled by configuration settings.

Two particularly important files are:

1. `postgresql.conf`
2. `pg_hba.conf`

Think of them as two different instruction manuals.

```text
             POSTGRESQL CONFIGURATION
                       |
              +--------+--------+
              |                 |
              v                 v
       postgresql.conf      pg_hba.conf
              |                 |
              v                 v
        SERVER SETTINGS     CONNECTION RULES
              |                 |
              v                 v
         How server runs   Who can connect
                           How authentication works
```

Let's understand them individually.

---

# ⚙️ 12. postgresql.conf — Server Configuration

`postgresql.conf` contains many server configuration parameters.

Examples include:

- Port.
- Listening addresses.
- Memory settings.
- Connection limits.
- Logging settings.
- WAL configuration.
- Checkpoint settings.
- Planner settings.
- Autovacuum settings.

## 12.1 Locate the Active Configuration File

Connect using `psql` and execute:

```sql
SHOW config_file;
```

Example:

```text
/etc/postgresql/postgresql.conf
```

The actual location depends on the installation and packaging.

Do not assume the configuration file always lives in the same directory.

## 12.2 Find the Data Directory

Execute:

```sql
SHOW data_directory;
```

This reports the active PostgreSQL data directory.

The data directory is where PostgreSQL maintains its database cluster files.

It is not simply the same thing as the configuration directory in every installation.

## 12.3 Find the Port

```sql
SHOW port;
```

## 12.4 Find the Listening Addresses

```sql
SHOW listen_addresses;
```

A common local configuration is:

```text
localhost
```

The server may listen on other addresses depending on configuration.

Do not change listening addresses to public interfaces unless remote connectivity is genuinely required and security has been configured.

## 12.5 Inspect Multiple Settings

```sql
SELECT
    name,
    setting,
    unit,
    source,
    context
FROM pg_settings
WHERE name IN (
    'port',
    'listen_addresses',
    'max_connections',
    'shared_buffers',
    'work_mem',
    'maintenance_work_mem'
)
ORDER BY name;
```

This is more useful than guessing configuration values.

---

# 🧮 13. Important Configuration Parameters

We will study configuration in depth later, but these are essential to recognise.

## 13.1 max_connections

Controls the maximum number of concurrent connections accepted by the server, subject to reserved connection mechanisms and configuration details.

Example:

```conf
max_connections = 100
```

This is a setting example, not a universal recommendation.

Why does it matter?

Every connection consumes resources.

More connections do not automatically mean better performance.

Too many concurrent sessions can increase memory pressure and scheduling overhead.

## 13.2 shared_buffers

Controls the amount of memory PostgreSQL allocates for its shared buffer cache.

Example:

```conf
shared_buffers = 256MB
```

This is only an illustrative value.

The correct value depends on available RAM, workload, operating system and deployment design.

## 13.3 work_mem

Controls the memory limit used by certain query operations before they may spill to temporary files.

Examples include:

- Sort operations.
- Hash operations.
- Some aggregation and join operations.

Important:

`work_mem` is not a single global memory pool shared by the entire server.

It can be consumed by multiple operations within a query plan and across concurrent sessions.

## 13.4 maintenance_work_mem

Controls memory available for certain maintenance operations.

Examples:

- VACUUM.
- CREATE INDEX.
- Some ALTER TABLE operations.

## 13.5 logging_collector

Controls whether PostgreSQL's logging collector process captures server messages into log files.

Example:

```conf
logging_collector = on
```

Its availability and interaction with logging settings should be checked against the installed version and environment.

## 13.6 log_min_duration_statement

Controls logging of statements whose duration reaches the configured threshold.

For example:

```conf
log_min_duration_statement = 1000
```

This illustrative value represents one second because the parameter uses milliseconds.

Do not enable overly verbose logging without considering log volume and sensitive data exposure.

---

# 🔐 14. pg_hba.conf — Host-Based Authentication

Now let's understand PostgreSQL's connection security rules.

`pg_hba.conf` stands for:

**PostgreSQL Host-Based Authentication configuration file.**

It controls which connection requests are accepted for authentication and which authentication method is used.

Imagine a security guard standing at the entrance of a building. 🛂

Before allowing someone inside, the guard checks:

- Where the request comes from.
- Which database is requested.
- Which PostgreSQL role is requested.
- Which authentication method applies.

## 14.1 Authentication Flow

```text
             CLIENT CONNECTION
                     |
                     v
               CONNECTION RULE
                     |
                     v
                pg_hba.conf
                     |
          +----------+----------+
          |          |          |
          v          v          v
       DATABASE     ROLE      ADDRESS
          |          |          |
          +----------+----------+
                     |
                     v
            AUTHENTICATION METHOD
                     |
             +-------+-------+
             |               |
             v               v
          ACCEPT           REJECT
             |
             v
        DATABASE SESSION
```

## 14.2 Find pg_hba.conf

Execute:

```sql
SHOW hba_file;
```

This returns the active file path.

## 14.3 Understand Its Structure

A typical record looks like:

```conf
# TYPE  DATABASE  USER  ADDRESS  METHOD
```

Let's break it down.

| Field | Meaning |
|---|---|
| TYPE | Connection type |
| DATABASE | Target database |
| USER | PostgreSQL role |
| ADDRESS | Client address/network |
| METHOD | Authentication method |

## 14.4 Common Connection Types

| Type | Meaning |
|---|---|
| `local` | Unix-domain socket connection |
| `host` | TCP/IP connection |
| `hostssl` | TCP connection using SSL/TLS |
| `hostnossl` | TCP connection without SSL/TLS |

The exact supported record options depend on PostgreSQL version.

## 14.5 Common Authentication Methods

| Method | Meaning |
|---|---|
| `scram-sha-256` | Password authentication using SCRAM-SHA-256 |
| `md5` | Legacy MD5-based password authentication |
| `trust` | Allows matching connections without password authentication |
| `peer` | Uses operating-system identity for local connections |
| `reject` | Rejects matching connections |
| `cert` | Uses client certificates for authentication |

For modern password-based authentication, SCRAM-SHA-256 is generally preferred.

Avoid using `trust` for network-accessible connections.

## 14.6 Example Local Rules

A configuration might contain:

```conf
local   all   all                     peer

host    all   all   127.0.0.1/32      scram-sha-256

host    all   all   ::1/128           scram-sha-256
```

These rules illustrate:

- Local Unix-socket connections.
- IPv4 loopback TCP connections.
- IPv6 loopback TCP connections.

Your installed configuration may be different.

Do not replace your entire authentication configuration with this example without understanding its effect.

## 14.7 Rule Ordering Matters

PostgreSQL checks matching `pg_hba.conf` records in order.

The first matching record determines the authentication method.

If authentication fails under that rule, PostgreSQL does not simply continue searching for a later matching rule.

This is an important debugging detail.

## 14.8 Validate Authentication Configuration

Execute:

```sql
SELECT
    line_number,
    type,
    database,
    user_name,
    address,
    auth_method,
    error
FROM pg_hba_file_rules
ORDER BY line_number;
```

This view helps inspect parsed authentication rules.

If the `error` field contains a problem, investigate it before reloading configuration.

---

# 🔍 15. Configuration Sources and Overrides

A beginner often changes a configuration file and expects the displayed setting to change immediately.

But PostgreSQL can obtain configuration values from different sources.

For example:

- Configuration files.
- Included configuration files.
- Command-line options.
- Database-level settings.
- Role-level settings.
- Session-level settings.

Inspect the effective value and its source:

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

This helps answer:

- What value is active?
- Where did it come from?
- Is a restart pending?

Not every source or file field is available to every user with the same visibility.

Some administrative information may require elevated privileges.

## 15.1 Configuration Precedence

A simplified mental model:

```text
        DEFAULT VALUE
              |
              v
      CONFIGURATION FILES
              |
              v
       COMMAND-LINE OPTIONS
              |
              v
       DATABASE / ROLE SETTINGS
              |
              v
        SESSION OVERRIDES
              |
              v
       EFFECTIVE PARAMETER
```

This diagram is conceptual.

Actual precedence and setting scope depend on the parameter and PostgreSQL configuration mechanism.

For example, `ALTER ROLE ... SET` and `ALTER DATABASE ... SET` apply defaults to sessions for the relevant role or database.

A session-level `SET` can override a user-settable parameter for that session.

---

# 📝 16. Inspect PostgreSQL Server Logs

Logs are one of the most useful diagnostic tools.

Imagine PostgreSQL as a machine that writes down important events in a diary. 📖

When something fails, the diary can tell us what happened.

## 16.1 What Are Database Logs?

Logs record server events such as:

- Startup.
- Shutdown.
- Connection attempts.
- Authentication failures.
- Configuration errors.
- SQL errors.
- Checkpoint activity.
- Background process events.
- Recovery messages.

The actual information depends on logging configuration.

## 16.2 Inspect the Log Destination

Execute:

```sql
SHOW log_destination;
```

PostgreSQL supports logging destinations such as:

- `stderr`.
- `csvlog`.
- `jsonlog`.
- `syslog`, where supported.

The logging collector determines whether PostgreSQL captures server output into managed log files.

## 16.3 Inspect the Logging Collector

```sql
SHOW logging_collector;
```

## 16.4 Inspect the Log Directory

```sql
SHOW log_directory;
```

## 16.5 Inspect the Log Filename Pattern

```sql
SHOW log_filename;
```

These settings help explain where logs are written.

Relative log-directory paths are interpreted in relation to the data directory.

## 16.6 Windows — Inspect Logs

The actual log location depends on installation configuration.

You can inspect it through:

```sql
SHOW data_directory;
SHOW log_directory;
SHOW log_filename;
```

You can also inspect Windows Event Viewer for service-related events where applicable.

## 16.7 Arch Linux — Inspect Service Logs

Execute:

```bash
journalctl -u postgresql
```

To inspect recent logs:

```bash
journalctl -u postgresql -n 100
```

To follow logs live:

```bash
journalctl -u postgresql -f
```

To inspect logs from the current boot:

```bash
journalctl -u postgresql -b
```

The PostgreSQL service may use a different unit name depending on the package and deployment.

Check the actual unit name on your system.

---

# 🧯 17. Practical Troubleshooting — Read the Error, Find the Cause

Let's practise with realistic situations.

## Incident A — PostgreSQL Service Does Not Start

Possible symptoms:

```text
Failed to start PostgreSQL database server.
```

Possible causes:

- Invalid configuration.
- Missing or invalid data directory.
- File permission problems.
- Port conflict.
- Insufficient disk space.
- Incompatible cluster.
- Damaged files.

Investigation:

### Windows

```powershell
Get-Service *postgres*
```

Inspect relevant Windows Event Viewer entries and PostgreSQL logs.

### Arch Linux

```bash
systemctl status postgresql
```

```bash
journalctl -u postgresql -b
```

Then inspect the configured data directory and configuration files.

Do not delete the data directory as the first troubleshooting step.

## Incident B — Connection Refused

Error:

```text
connection refused
```

Check:

```bash
pg_isready -h localhost -p 5432
```

Then inspect:

- Server status.
- Port.
- Listening addresses.
- Network endpoint.
- Firewall configuration where applicable.

## Incident C — Password Authentication Failed

Error:

```text
password authentication failed for user
```

Check:

- Username.
- Password.
- Target database.
- Host.
- Port.
- Matching `pg_hba.conf` rule.

Do not weaken authentication merely to make the error disappear.

## Incident D — Configuration Change Not Applied

Check:

```sql
SELECT
    name,
    setting,
    source,
    context,
    pending_restart
FROM pg_settings
WHERE name = 'max_connections';
```

Possible explanation:

The setting requires a server restart.

## Incident E — Invalid pg_hba.conf Rule

Inspect:

```sql
SELECT *
FROM pg_hba_file_rules
WHERE error IS NOT NULL;
```

Fix the configuration syntax and then reload the configuration.

## Incident F — Too Many Connections

Inspect:

```sql
SELECT
    state,
    COUNT(*)
FROM pg_stat_activity
GROUP BY state
ORDER BY COUNT(*) DESC;
```

Also inspect:

```sql
SHOW max_connections;
```

Possible causes:

- Application connection leaks.
- Too many independent clients.
- Missing connection pooling.
- Long-running idle sessions.
- Connection limit too low for the workload.

Do not immediately increase `max_connections` without analysing memory and workload implications.

---

# 🔬 18. Process Monitoring Laboratory

Now let's investigate running PostgreSQL sessions.

PostgreSQL exposes session information through system views.

The most important starting point is:

```sql
pg_stat_activity
```

## 18.1 Inspect Active Sessions

```sql
SELECT
    pid,
    usename,
    datname,
    application_name,
    client_addr,
    state,
    backend_start
FROM pg_stat_activity
ORDER BY backend_start;
```

Important fields:

| Field | Meaning |
|---|---|
| pid | Backend process ID |
| usename | Connected role |
| datname | Connected database |
| application_name | Client application identifier |
| client_addr | Client IP address |
| state | Session state |
| backend_start | Backend process start time |

Some session details may be hidden from ordinary users.

## 18.2 Inspect Long-Running Queries

```sql
SELECT
    pid,
    usename,
    state,
    query_start,
    NOW() - query_start AS query_duration,
    query
FROM pg_stat_activity
WHERE state = 'active'
ORDER BY query_start;
```

Be careful when sharing query output because SQL statements can contain sensitive information.

## 18.3 Find Idle-in-Transaction Sessions

```sql
SELECT
    pid,
    usename,
    datname,
    state,
    xact_start,
    NOW() - xact_start AS transaction_duration
FROM pg_stat_activity
WHERE state = 'idle in transaction';
```

Why is this important?

An idle-in-transaction session has an open transaction but is not currently executing a query.

Long-lived transactions can:

- Retain old snapshots.
- Delay vacuum cleanup.
- Hold locks.
- Increase operational risk.

## 18.4 Understand Session States

| State | Meaning |
|---|---|
| active | Currently executing a query |
| idle | Waiting for a new client command |
| idle in transaction | Inside a transaction, waiting for a command |
| idle in transaction (aborted) | Transaction failed and has not been rolled back |
| disabled | Statistics collection is disabled for that backend |

These states are useful for diagnosing application behaviour.

---

# 🧪 19. Hands-On Lab — Observe Server Lifecycle

We will now perform a complete administration experiment.

Use a dedicated practice environment.

Do not perform service shutdown experiments on a production database.

## Lab A — Check Server Status

Windows:

```powershell
Get-Service *postgres*
```

Arch:

```bash
systemctl status postgresql
```

Record the result.

## Lab B — Check Server Readiness

```bash
pg_isready -h localhost -p 5432
```

Record the result.

## Lab C — Inspect Configuration

Execute:

```sql
SHOW config_file;
SHOW hba_file;
SHOW data_directory;
SHOW port;
SHOW listen_addresses;
```

Record the actual values.

## Lab D — Inspect Configuration Metadata

```sql
SELECT
    name,
    setting,
    context,
    source,
    pending_restart
FROM pg_settings
WHERE name IN (
    'port',
    'max_connections',
    'shared_buffers',
    'work_mem'
)
ORDER BY name;
```

## Lab E — Inspect Connections

```sql
SELECT
    pid,
    usename,
    datname,
    state,
    application_name
FROM pg_stat_activity;
```

## Lab F — Reload Configuration

Execute:

```sql
SELECT pg_reload_conf();
```

A successful return indicates that PostgreSQL accepted the reload signal.

It does not guarantee that every setting was changed or that every configuration file is error-free.

Check the configuration metadata and logs.

## Lab G — Inspect Logs

Arch:

```bash
journalctl -u postgresql -n 100
```

Windows:

Inspect the configured PostgreSQL log directory and relevant service events.

## Lab H — Restart the Server

Only after finishing the active database work:

Arch:

```bash
sudo systemctl restart postgresql
```

Windows:

```powershell
Restart-Service -Name "postgresql-x64-18"
```

Verify the service and reconnect.

---

# 🧩 20. Important Administration Concepts

Let's consolidate the concepts that are easy to confuse.

## 20.1 PostgreSQL Server vs PostgreSQL Service

The PostgreSQL server is the running database engine.

The operating system service is a mechanism used to manage its lifecycle.

A service manager can start, stop and monitor the PostgreSQL server.

They are related, but not identical concepts.

## 20.2 Configuration File vs Data Directory

The configuration file defines server settings.

The data directory contains the database cluster's physical files.

These may be located in different directories.

Never assume they are identical.

## 20.3 Authentication vs Authorisation

Authentication asks:

**Who are you?**

Authorisation asks:

**What are you allowed to do?**

For example:

A user may successfully authenticate but still lack permission to read a particular table.

Authentication and privilege management are separate security concerns.

## 20.4 Reload vs Restart

Reload re-reads reloadable configuration.

Restart stops and starts the server.

A parameter's configuration context determines whether a restart is required.

## 20.5 Server Logs vs Application Logs

PostgreSQL server logs record database-server events.

Application logs record application-level behaviour.

Both are useful during incident investigation.

A database error may originate in the application, the connection layer or the database server itself.

---

# 🏢 21. Industry Scenario — Database Administrator on Call

Imagine you are responsible for a learning platform.

At 9:00 AM, users report that they cannot log in.

Your monitoring system reports:

```text
Database connection failures increased.
```

What should you do?

### Step 1 — Verify Server State

Check whether PostgreSQL is running.

### Step 2 — Verify Readiness

Check whether it accepts connection attempts.

### Step 3 — Inspect Connections

Look for unusual connection counts and session states.

### Step 4 — Inspect Logs

Look for authentication failures, connection errors and server events.

### Step 5 — Check Configuration

Verify connection limits, listening addresses and authentication rules.

### Step 6 — Check Resource Availability

Investigate disk space, memory pressure and relevant operating-system conditions.

### Step 7 — Identify the Root Cause

Do not guess.

Use evidence from server status, logs, session views and operating-system diagnostics.

### Step 8 — Apply a Controlled Fix

Make the smallest appropriate change.

### Step 9 — Verify Recovery

Check that clients can connect and normal operations resume.

### Step 10 — Document the Incident

Record:

- Symptoms.
- Timeline.
- Root cause.
- Fix.
- Verification.
- Preventive actions.

This is the beginning of operational engineering.

---

# 🎓 22. AKTU and GATE Preparation

## Short Answer Questions

1. What is the PostgreSQL postmaster process?
2. What is a backend process?
3. What is the purpose of `postgresql.conf`?
4. What is `pg_hba.conf`?
5. Differentiate authentication and authorisation.
6. What is a configuration reload?
7. What is the difference between restart and reload?
8. What is the purpose of `pg_stat_activity`?
9. What is the purpose of `pg_isready`?
10. What is the difference between a database server and a service?

## Long Answer Questions

1. Explain PostgreSQL server architecture.
2. Explain the PostgreSQL server lifecycle.
3. Explain the configuration structure of PostgreSQL.
4. Explain the purpose and format of `pg_hba.conf`.
5. Explain PostgreSQL authentication methods.
6. Explain PostgreSQL server monitoring using system views.
7. Explain PostgreSQL logging and troubleshooting.
8. Explain how PostgreSQL configuration changes are applied.

## Practical Examination

Demonstrate:

1. Start PostgreSQL.
2. Verify its status.
3. Inspect configuration paths.
4. Find the current port.
5. Inspect authentication rules.
6. Inspect active sessions.
7. Reload configuration.
8. Inspect logs.
9. Restart PostgreSQL.
10. Verify successful reconnection.

---

# 🧠 23. Knowledge Check

Try to answer before reading the explanations.

### Q1. Which process manages PostgreSQL connection requests?

**Answer:** The postmaster process coordinates incoming connections and backend creation.

### Q2. Does every PostgreSQL client connection normally have a dedicated backend process?

**Answer:** Yes, PostgreSQL's standard connection architecture is process-based, with a backend process for each client session.

### Q3. Which file contains server configuration parameters?

**Answer:** `postgresql.conf`.

### Q4. Which file controls host-based connection authentication?

**Answer:** `pg_hba.conf`.

### Q5. Does reload terminate all database connections?

**Answer:** Normally no.

### Q6. Does restart interrupt existing sessions?

**Answer:** Yes.

### Q7. What does `pg_isready` verify?

**Answer:** Whether a PostgreSQL server is accepting connection attempts at the specified endpoint.

### Q8. Which system view helps inspect active PostgreSQL sessions?

**Answer:** `pg_stat_activity`.

### Q9. What does `pending_restart` indicate?

**Answer:** Whether a configuration parameter has a changed value that requires a server restart to take effect.

### Q10. What is the difference between authentication and authorisation?

**Answer:** Authentication establishes identity; authorisation determines permitted actions.

### Q11. Does editing `pg_hba.conf` automatically apply its changes?

**Answer:** No. PostgreSQL must reload the relevant configuration.

### Q12. Does a successful reload guarantee that every changed parameter is applied?

**Answer:** No. Some parameters require a restart.

---

# 🏆 24. Module 02 Mastery Assessment

| Competency | Evidence required |
|---|---|
| Server lifecycle | Start, stop and restart PostgreSQL |
| Service management | Inspect service status |
| Configuration | Locate active configuration files |
| Parameter inspection | Query `pg_settings` |
| Authentication | Interpret `pg_hba.conf` |
| Monitoring | Inspect `pg_stat_activity` |
| Logging | Locate and inspect server logs |
| Troubleshooting | Diagnose a simulated failure |
| Reload | Apply reloadable configuration |
| Restart | Apply a restart-required configuration in a safe lab |

## Independent Challenge

You receive this error:

```text
FATAL: no pg_hba.conf entry for host
```

Prepare a troubleshooting report that explains:

1. What the error means.
2. Which configuration file is involved.
3. How to locate the active file.
4. How to inspect the configured rules.
5. How to identify the missing matching rule.
6. How to add a safe, narrowly scoped rule.
7. How to validate the configuration.
8. How to reload it.
9. How to test the connection.
10. How to verify that you did not accidentally expose PostgreSQL to unauthorised clients.

Do not blindly add a broad `host all all 0.0.0.0/0 trust` rule.

That would be a dangerous shortcut.

---

# 📋 25. Final Completion Checklist

```text
POSTGRESQL L2 — MODULE 02

[ ] Understand PostgreSQL server architecture
[ ] Understand postmaster and backend processes
[ ] Start PostgreSQL on Windows
[ ] Start PostgreSQL on Arch Linux
[ ] Enable automatic startup
[ ] Stop PostgreSQL safely
[ ] Restart PostgreSQL
[ ] Reload PostgreSQL configuration
[ ] Locate postgresql.conf
[ ] Locate pg_hba.conf
[ ] Understand configuration parameters
[ ] Understand authentication methods
[ ] Inspect pg_settings
[ ] Inspect pg_stat_activity
[ ] Inspect server logs
[ ] Diagnose connection failures
[ ] Diagnose startup failures
[ ] Complete the administration laboratory
[ ] Document investigation results
```

**Completion rule:** You must demonstrate these operations in a real PostgreSQL environment.

---

# 🔗 26. Knowledge Bridge — Module 03

We have learned how to control and inspect the PostgreSQL server.

Now we must learn how to organise the databases and their internal objects.

Imagine you manage a large company.

You cannot store every document in one giant folder.

You need departments, categories, folders and clear ownership.

PostgreSQL provides a similar organisational structure.

Our next module is:

## Module 03 — Database and Schema Management 🏗️

We will implement:

- CREATE DATABASE.
- ALTER DATABASE.
- DROP DATABASE.
- CREATE SCHEMA.
- ALTER SCHEMA.
- DROP SCHEMA.
- Search paths.
- Schema ownership.
- Tables and views.
- Sequences.
- Database object organisation.
- Multi-schema application architecture.

We will build a properly organised database rather than throwing every table into one namespace. 😂

---

# ❤️ 27. Final Words — Think Like a Database Administrator

A database administrator is not someone who only knows how to restart PostgreSQL.

A good administrator understands:

- What is running.
- Why it is running.
- Which configuration controls it.
- How clients connect.
- Which processes are active.
- What the logs reveal.
- How to diagnose failures.
- How to apply changes safely.

And the most important habit:

**Never change a database server configuration without knowing how you will verify the result.**

That one habit can save hours of unnecessary debugging. 🧠

**Module 02 — PostgreSQL Server Administration Fundamentals: Build control, confidence and operational discipline.** 🚀
