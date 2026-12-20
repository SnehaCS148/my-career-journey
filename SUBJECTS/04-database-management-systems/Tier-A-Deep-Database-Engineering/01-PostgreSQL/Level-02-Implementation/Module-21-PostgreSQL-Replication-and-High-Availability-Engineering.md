# 🔄 Module 21 — PostgreSQL Replication and High Availability Engineering

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `21-postgresql-replication-and-high-availability-engineering.md`

---

# 🎯 1. Mission Brief — What If Your Primary Database Goes Offline?

Imagine DHritii University has a learning platform used by thousands of students.

Its PostgreSQL database runs on one server.

```text
              STUDENTS
                  |
                  v
             DHritii APP
                  |
                  v
          POSTGRESQL SERVER
                  |
                  v
             ALL DATA
```

Everything works perfectly.

Suddenly...

```text
           ⚡ SERVER FAILURE ⚡

             POSTGRESQL
                  |
                  X
                  |
             CONNECTION LOST
                  |
                  v
             APPLICATION
                  |
                  v
             SERVICE DOWN
```

Students cannot log in.

Teachers cannot update results.

Administrators cannot access records.

The application is unavailable until the database service is restored.

Even if backups exist, restoring a large database can take time.

### 💡 What if another database server already had a sufficiently up-to-date copy?

Imagine this:

```text
                  APPLICATION
                       |
                       v
                PRIMARY SERVER
                       |
                       |
                 REPLICATION
                       |
                       v
                STANDBY SERVER
```

If the primary server fails, an appropriately configured standby can be promoted to become the new primary.

This is the foundation of **database replication and high availability**.

### 🎮 Our mission

By the end of this module, you should be able to:

1. Understand database replication.
2. Explain primary and standby architecture.
3. Understand physical streaming replication.
4. Understand WAL senders and receivers.
5. Configure a replication role.
6. Configure PostgreSQL for streaming replication.
7. Create a standby using `pg_basebackup`.
8. Understand `standby.signal`.
9. Monitor replication status.
10. Understand replication lag.
11. Understand replication slots.
12. Compare synchronous and asynchronous replication.
13. Understand hot standby.
14. Understand read-only queries on standby servers.
15. Understand failover and promotion.
16. Understand split-brain problems.
17. Understand cascading replication.
18. Understand logical replication.
19. Understand replication security.
20. Design a high-availability architecture.

---

# 🧠 2. First Understand — What Is Replication?

Replication means maintaining another copy of database information on a different database server.

Imagine a teacher writes an announcement on the university's main notice board.

A second notice board receives the same announcement.

```text
           MAIN NOTICE BOARD
                   |
                   v
             NEW ANNOUNCEMENT
                   |
                   v
              COPY PROCESS
                   |
                   v
           SECOND NOTICE BOARD
```

Database replication follows a similar idea.

A primary PostgreSQL server generates changes.

Another PostgreSQL server receives those changes and applies them to its own database.

### Basic architecture

```text
             PRIMARY SERVER
                    |
                    | Changes
                    v
            REPLICATION STREAM
                    |
                    v
             STANDBY SERVER
                    |
                    v
             REPLICATED DATA
```

### Important terminology

| Term | Meaning |
|---|---|
| Primary | Server currently accepting the relevant write workload |
| Standby | Server receiving and applying replicated changes |
| Replication | Process of transferring and applying changes |
| WAL | Write-Ahead Log used by PostgreSQL |
| Replication lag | Difference in replication progress |
| Failover | Transition from failed primary to another server |
| Promotion | Making a standby a writable primary |

### Important distinction

Replication does not necessarily mean that both servers accept writes.

In the standard physical streaming replication architecture, the primary handles writes and the standby replays changes.

This is commonly called a **primary–standby** or **single-primary** architecture.

---

# 🏗️ 3. Primary and Standby — Understand the Architecture

Let's build a mental picture.

Imagine two database machines.

### Server A — Primary

Responsibilities:

- Accept application writes.
- Execute transactions.
- Generate WAL.
- Send WAL to standby servers.
- Maintain the primary database.

### Server B — Standby

Responsibilities:

- Receive WAL.
- Store received WAL.
- Replay WAL records.
- Maintain a replicated database state.
- Potentially serve read-only queries.

### Architecture

```text
                 APPLICATION
                      |
                      v
               ┌──────────────┐
               │   PRIMARY    │
               │              │
               │  READ/WRITE  │
               └──────┬───────┘
                      |
                      | WAL STREAM
                      |
                      v
               ┌──────────────┐
               │   STANDBY    │
               │              │
               │  WAL REPLAY  │
               └──────────────┘
```

### What happens when a user inserts data?

Suppose the application executes:

```sql
INSERT INTO students(student_name)
VALUES ('Aman');
```

The primary processes the transaction and generates WAL.

The standby receives the WAL and replays the corresponding changes.

```text
APPLICATION
    |
    v
INSERT STUDENT
    |
    v
PRIMARY DATABASE
    |
    v
GENERATE WAL
    |
    v
SEND WAL
    |
    v
STANDBY RECEIVES WAL
    |
    v
REPLAY WAL
    |
    v
UPDATED STANDBY
```

The standby is not normally executing the original application SQL statement again.

It is applying the physical WAL stream.

---

# 🧩 4. Why Does PostgreSQL Use WAL for Replication?

Remember Module 19?

We learned that PostgreSQL records database changes in WAL.

Now we can reuse that knowledge.

WAL provides an ordered stream of changes that can be transmitted to another PostgreSQL server.

### Without WAL

PostgreSQL would need another mechanism to identify and transfer all required database changes.

### With WAL

The primary can transmit WAL records, and the standby can replay them.

```text
             PRIMARY
                |
                v
          DATABASE CHANGE
                |
                v
             WAL LOG
                |
                v
          WAL TRANSMISSION
                |
                v
             STANDBY
                |
                v
           WAL REPLAY
                |
                v
          REPLICATED STATE
```

### Important principle

Physical streaming replication uses WAL as the primary change stream.

This connects three important PostgreSQL concepts:

- WAL generation.
- Crash recovery.
- Physical replication.

They are not isolated features.

They are closely related parts of PostgreSQL's storage and recovery architecture.

---

# 📡 5. Streaming Replication — What Does Streaming Mean?

Imagine a video streaming application.

You do not wait for the entire video to finish downloading before receiving the first part.

Data arrives continuously.

PostgreSQL streaming replication follows a similar idea.

The primary continuously sends WAL data to a connected standby.

### Visualisation

```text
PRIMARY WAL STREAM

[WAL 01] → [WAL 02] → [WAL 03] → [WAL 04] → ...


                    STREAM
                       |
                       v

STANDBY RECEIVES

[WAL 01] → [WAL 02] → [WAL 03] → [WAL 04]
```

The standby receives and replays the WAL stream.

### Why is streaming replication useful?

- Continuous data transfer.
- Reduced recovery point gap.
- Standby can remain relatively current.
- Supports high-availability architectures.
- Can support read-only workloads on hot standbys.

### Important distinction

Streaming replication is not the same as copying a database directory repeatedly.

It is a continuous WAL-based replication mechanism.

---

# 🧠 6. WAL Sender and WAL Receiver

PostgreSQL uses dedicated processes for streaming replication.

Two important components are:

1. WAL sender.
2. WAL receiver.

## 6.1 WAL Sender

The WAL sender runs on the primary.

It sends WAL data to a connected standby.

## 6.2 WAL Receiver

The WAL receiver runs on the standby.

It receives WAL data from the primary and writes it into the standby's WAL storage.

### Visualisation

```text
           PRIMARY SERVER
                 |
                 v
            WAL SENDER
                 |
                 |
          NETWORK CONNECTION
                 |
                 v
           WAL RECEIVER
                 |
                 v
           STANDBY SERVER
```

### Important distinction

The WAL receiver is not the same as the startup process that replays WAL during recovery.

Receiving WAL and replaying WAL are different activities.

### Complete flow

```text
PRIMARY
   |
   v
WAL GENERATION
   |
   v
WAL SENDER
   |
   v
NETWORK
   |
   v
WAL RECEIVER
   |
   v
STANDBY WAL STORAGE
   |
   v
WAL REPLAY
   |
   v
UPDATED STANDBY
```

---

# 🏗️ 7. Physical Streaming Replication Architecture

PostgreSQL physical replication maintains a physical copy of the primary cluster.

The standby receives and replays WAL records to maintain its database state.

### Important properties

- The standby is based on a physical copy of the primary.
- It replays physical WAL changes.
- It follows the primary's physical database structure.
- It is generally tied to compatible PostgreSQL major versions and physical replication requirements.
- It replicates the cluster rather than selecting individual tables.

### What gets replicated?

Physical replication covers the physical database cluster state represented through WAL.

This includes database data and cluster-wide database changes.

It is not limited to one application table.

### What is not automatically replicated?

External files and services are not magically included.

For example:

- Application source code.
- External object storage.
- Reverse proxy configuration.
- Application environment variables.
- Operating-system configuration.
- External payment provider records.

Replication protects PostgreSQL database state, not the entire application ecosystem.

---

# 🔧 8. Prepare the Replication Environment

Now we will build a two-server laboratory.

For the examples, assume:

| Component | Primary | Standby |
|---|---|---|
| Hostname | `192.168.1.10` | `192.168.1.20` |
| PostgreSQL port | `5432` | `5432` |
| Role | Primary | Standby |
| Database state | Writable | Read-only during standby operation |

These are illustrative private-network addresses.

Replace them with the addresses of your own test machines.

### Required conditions

Both machines should have:

- Compatible PostgreSQL installations.
- Network connectivity.
- Correct server configuration.
- Adequate storage.
- Appropriate firewall rules.
- Compatible PostgreSQL major versions.
- Sufficient permissions.

### Check PostgreSQL version

On both servers:

```sql
SELECT version();
```

### Check port

```sql
SHOW port;
```

### Check server address

```sql
SHOW listen_addresses;
```

### Test network connectivity

From the standby machine, test the primary server's PostgreSQL port using an appropriate network utility.

On Linux:

```bash
nc -vz 192.168.1.10 5432
```

On Windows PowerShell:

```powershell
Test-NetConnection 192.168.1.10 -Port 5432
```

A successful TCP connection only confirms network reachability.

It does not prove PostgreSQL authentication or replication permissions are correct.

---

# ⚙️ 9. Configure the Primary Server

PostgreSQL requires suitable configuration for physical replication.

Open the primary server's configuration.

Find its location:

```sql
SHOW config_file;
```

### Important settings

```conf
listen_addresses = '*'
wal_level = replica
max_wal_senders = 10
max_replication_slots = 10
```

Let's understand each one.

| Setting | Purpose |
|---|---|
| `listen_addresses` | Controls which network interfaces accept connections |
| `wal_level` | Controls WAL information needed for replication and other features |
| `max_wal_senders` | Maximum concurrent WAL sender processes |
| `max_replication_slots` | Maximum replication slots |

### wal_level

For physical streaming replication, `replica` is the normal appropriate level.

Other available levels include:

- `minimal`
- `replica`
- `logical`

Logical replication requires `logical`.

### max_wal_senders

This determines how many concurrent WAL sender connections PostgreSQL can support.

The appropriate value depends on:

- Number of standby servers.
- Backup connections.
- WAL receiving connections.
- Other replication workloads.

### max_replication_slots

This controls the maximum number of replication slots.

A slot can retain WAL needed by a replication consumer.

Too many abandoned slots can create serious storage problems.

### Important configuration warning

Some settings require a server restart.

Check:

```sql
SELECT
    name,
    setting,
    context,
    pending_restart
FROM pg_settings
WHERE name IN (
    'wal_level',
    'max_wal_senders',
    'max_replication_slots',
    'listen_addresses'
);
```

Use the appropriate service-management procedure after changing restart-required settings.

---

# 🔐 10. Create a Dedicated Replication Role

The standby needs permission to establish a replication connection.

Create a dedicated role on the primary.

```sql
CREATE ROLE replication_user
WITH LOGIN REPLICATION PASSWORD 'Replace-With-Strong-Test-Password';
```

This is an illustrative test password placeholder.

Never use a weak or hardcoded production password.

### Understand the attributes

| Attribute | Meaning |
|---|---|
| `LOGIN` | Allows authentication |
| `REPLICATION` | Allows replication-related connections |
| `PASSWORD` | Sets an authentication password |

### Verify the role

```sql
SELECT
    rolname,
    rolcanlogin,
    rolreplication
FROM pg_roles
WHERE rolname = 'replication_user';
```

Expected conceptual result:

```text
       rolname       | rolcanlogin | rolreplication
---------------------+-------------+---------------
 replication_user    | true        | true
```

### Security principle

Do not use your normal application database role for replication.

Create a dedicated account with only the permissions required.

---

# 🧱 11. Configure pg_hba.conf on the Primary

Remember Module 4?

We studied PostgreSQL authentication.

Now we will use that knowledge.

Find the file:

```sql
SHOW hba_file;
```

Add a replication rule on the primary.

Example:

```conf
host replication replication_user 192.168.1.20/32 scram-sha-256
```

### Understand the rule

```text
host replication replication_user 192.168.1.20/32 scram-sha-256
```

| Part | Meaning |
|---|---|
| `host` | TCP/IP connection |
| `replication` | Replication connection |
| `replication_user` | Allowed role |
| `192.168.1.20/32` | Standby client address |
| `scram-sha-256` | Password authentication method |

### Why `/32`?

It restricts the rule to one IPv4 address.

A broad network range should only be used when necessary and properly protected.

### Reload configuration

```sql
SELECT pg_reload_conf();
```

Check:

```sql
SHOW hba_file;
```

Remember that the first matching `pg_hba.conf` rule applies.

An earlier conflicting rule may affect authentication.

---

# 📦 12. Create the Standby Using pg_basebackup

Now comes the interesting part.

The standby needs an initial physical copy of the primary database.

We will use:

`pg_basebackup`

This connects to the primary and creates a physical base backup.

### Basic command

Run from the standby machine:

```bash
pg_basebackup \
    -h 192.168.1.10 \
    -p 5432 \
    -U replication_user \
    -D /var/lib/postgresql/standby \
    -Fp \
    -Xs \
    -P \
    -R
```

The exact destination path depends on the operating system and PostgreSQL installation.

### Understand the options

| Option | Meaning |
|---|---|
| `-h` | Primary server hostname or address |
| `-p` | Primary PostgreSQL port |
| `-U` | Replication role |
| `-D` | Backup destination |
| `-F p` | Plain physical backup format |
| `-X s` | Stream required WAL during backup |
| `-P` | Display progress |
| `-R` | Configure the resulting backup for standby operation |

### What does `-R` do?

This option is particularly useful.

It creates a `standby.signal` file in the backup directory.

It also writes connection settings into `postgresql.auto.conf`, including the required primary connection information.

This makes the resulting data directory ready for standby operation when started correctly.

### Visualisation

```text
             PRIMARY SERVER
                    |
                    v
              PG_BASEBACKUP
                    |
                    v
             PHYSICAL COPY
                    |
                    v
             STANDBY DATA DIR
                    |
             ┌──────┴──────┐
             |             |
             v             v
       standby.signal  CONNECTION
                       SETTINGS
             |             |
             └──────┬──────┘
                    |
                    v
              START STANDBY
```

### Important warning

The destination must be prepared appropriately.

Do not run this command against an existing valuable PostgreSQL data directory.

`pg_basebackup` normally requires a suitable empty destination directory.

---

# 🧠 13. What Is standby.signal?

PostgreSQL uses signal files to identify certain recovery and standby modes.

For a modern standby server, the important file is:

```text
standby.signal
```

When PostgreSQL starts and detects this file in its data directory, it enters standby mode and attempts to continue recovery by obtaining WAL from the configured sources.

### Visualisation

```text
          POSTGRESQL STARTUP
                  |
                  v
          CHECK DATA DIRECTORY
                  |
                  v
          standby.signal EXISTS?
                  |
              YES |
                  v
           ENTER STANDBY MODE
                  |
                  v
           RECEIVE AND REPLAY WAL
```

### Important version distinction

Modern PostgreSQL versions use:

- `standby.signal`
- `recovery.signal`

Recovery configuration is stored in normal PostgreSQL configuration files.

PostgreSQL 12 and later removed the old `recovery.conf` mechanism.

Older versions used `recovery.conf`.

Do not follow an old tutorial that tells you to create `recovery.conf` for a modern PostgreSQL release.

---

# 🔌 14. Configure the Standby Connection

The standby must know how to connect to the primary.

A simplified `primary_conninfo` setting looks like this:

```conf
primary_conninfo = 'host=192.168.1.10 port=5432 user=replication_user application_name=standby_1'
```

If authentication requires a password, configure it using a suitably protected credential mechanism.

Avoid exposing passwords in shell history or unrestricted configuration files.

### What is application_name?

It identifies the standby connection to the primary.

This name can be useful when inspecting replication status.

### Example

On the primary:

```sql
SELECT
    application_name,
    client_addr,
    state,
    sync_state
FROM pg_stat_replication;
```

You may see:

```text
 application_name | client_addr  | state     | sync_state
------------------+--------------+-----------+------------
 standby_1        | 192.168.1.20 | streaming | async
```

The exact values depend on the actual replication state and configuration.

---

# 🔄 15. Start the Standby Server

After preparing the data directory and standby configuration, start PostgreSQL using the appropriate service manager.

For a Linux system using systemd, the service name may vary by distribution and cluster setup.

Example:

```bash
sudo systemctl start postgresql
```

Some distributions use version-specific or cluster-specific service names.

Verify the actual service unit before using a command.

### Check standby state

Connect to the standby:

```bash
psql -U postgres
```

Run:

```sql
SELECT pg_is_in_recovery();
```

If it returns:

```text
t
```

The server is currently in recovery or standby mode.

### Check primary state

On the primary:

```sql
SELECT pg_is_in_recovery();
```

A normal writable primary returns:

```text
f
```

### Important concept

`pg_is_in_recovery()` is a useful way to distinguish a server currently operating in recovery mode from a normal primary.

It does not by itself prove that replication is healthy.

---

# 🧪 16. First Replication Test

Now let's verify whether the standby is actually receiving changes.

### Step 1 — Create a table on the primary

```sql
CREATE TABLE replication_lab (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
```

### Step 2 — Insert data on the primary

```sql
INSERT INTO replication_lab(message)
VALUES
    ('First replication test'),
    ('WAL streaming is working'),
    ('Standby verification');
```

### Step 3 — Query the standby

```sql
SELECT *
FROM replication_lab
ORDER BY id;
```

If replication has caught up, the rows should be visible.

### Architecture

```text
PRIMARY
   |
   v
INSERT THREE ROWS
   |
   v
GENERATE WAL
   |
   v
STREAM WAL
   |
   v
STANDBY
   |
   v
REPLAY WAL
   |
   v
THREE ROWS VISIBLE
```

### Important warning

Do not immediately conclude that replication is broken if the standby does not show the new rows at the exact same moment.

Asynchronous replication can have a short delay.

First inspect the replication state and lag.

---

# 📍 17. Monitor Replication on the Primary

PostgreSQL provides a system view:

```sql
pg_stat_replication
```

Run:

```sql
SELECT
    pid,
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

### Understand the columns

| Column | Meaning |
|---|---|
| `pid` | WAL sender process ID |
| `application_name` | Standby connection identifier |
| `client_addr` | Standby client address |
| `state` | Replication connection state |
| `sync_state` | Synchronous replication status |
| `sent_lsn` | WAL position sent by primary |
| `write_lsn` | WAL position written by standby |
| `flush_lsn` | WAL position flushed by standby |
| `replay_lsn` | WAL position replayed by standby |

### Visualisation

```text
PRIMARY WAL PROGRESS
       |
       v
    SENT LSN
       |
       v
    WRITE LSN
       |
       v
    FLUSH LSN
       |
       v
   REPLAY LSN
```

These positions describe different stages of replication progress.

### Important detail

The exact columns and available statistics can differ across PostgreSQL versions.

Check the documentation for your installed release.

---

# 📡 18. Monitor Replication on the Standby

On the standby, inspect:

```sql
SELECT *
FROM pg_stat_wal_receiver;
```

This view reports information about the WAL receiver process when it is active.

Useful fields can include:

- Status.
- Sender host.
- Sender port.
- Received WAL position.
- Latest message receipt time.
- Latest WAL end position.

### Check recovery status

```sql
SELECT pg_is_in_recovery();
```

### Check last received WAL position

```sql
SELECT pg_last_wal_receive_lsn();
```

### Check last replayed WAL position

```sql
SELECT pg_last_wal_replay_lsn();
```

### Check replay timestamp

```sql
SELECT pg_last_xact_replay_timestamp();
```

### Important caution

`pg_last_xact_replay_timestamp()` is not a perfect universal replication-lag measurement.

If the primary has not generated a transaction recently, the timestamp can be old even when the standby is fully caught up.

Use WAL position differences and connection statistics alongside timestamps.

---

# ⏱️ 19. What Is Replication Lag?

Replication lag is the delay or difference between the primary's progress and the standby's progress.

Imagine the primary has generated 100 units of WAL.

The standby has replayed only 80 units.

```text
PRIMARY WAL
[01][02][03][04][05][06][07][08][09][10]

STANDBY WAL
[01][02][03][04][05][06][07][08]
```

The standby is behind.

That difference represents replication progress lag.

### Types of lag

Replication involves multiple stages.

| Stage | Meaning |
|---|---|
| Send lag | Primary has generated WAL not yet sent |
| Write lag | WAL sent but not yet written on standby |
| Flush lag | WAL written but not yet flushed durably |
| Replay lag | WAL received but not yet replayed |

### Calculate replay difference

On the primary, where the standby status is visible:

```sql
SELECT
    application_name,
    pg_wal_lsn_diff(sent_lsn, replay_lsn)
        AS sent_to_replay_bytes
FROM pg_stat_replication;
```

This estimates the amount of WAL between the sent and replay positions.

### Important caveat

The result is a byte difference in WAL positions, not a direct measure of seconds of application delay.

For more meaningful monitoring, combine it with workload rate, timestamps and replay status.

### Why does lag happen?

Possible causes:

- Network congestion.
- Slow standby storage.
- Heavy primary write workload.
- Slow WAL replay.
- CPU bottlenecks.
- Long-running recovery operations.
- Standby resource limitations.

### Why does lag matter?

A standby that is behind may lose more recent committed transactions if it is promoted during a primary failure.

The exact risk depends on replication mode and the last durable/replayed WAL positions.

---

# 🔐 20. What Are Replication Slots?

Now imagine the standby temporarily disconnects.

The primary continues generating WAL.

When the standby reconnects, it needs the WAL that it missed.

But what if PostgreSQL has already recycled those WAL segments?

The standby may no longer be able to catch up using the retained WAL.

This is where replication slots help.

**A replication slot prevents PostgreSQL from removing WAL that may still be required by a replication consumer.**

### Visualisation

```text
           PRIMARY
              |
              v
           WAL LOG
              |
              v
       REPLICATION SLOT
              |
              v
       RETAIN REQUIRED WAL
              |
              v
       STANDBY RECONNECTS
              |
              v
       CONTINUE REPLICATION
```

### Create a physical replication slot

On the primary:

```sql
SELECT *
FROM pg_create_physical_replication_slot('standby_slot');
```

### Configure standby

In the standby configuration:

```conf
primary_slot_name = 'standby_slot'
```

The standby must be configured to use that slot.

### Inspect slots

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn
FROM pg_replication_slots;
```

### Why are slots dangerous if unmanaged?

Imagine a standby disappears permanently.

The primary may continue retaining WAL for its inactive slot.

Over time:

```text
WAL RETENTION
      |
      v
MORE WAL FILES
      |
      v
MORE DISK SPACE
      |
      v
DISK FILLS UP
      |
      v
DATABASE INCIDENT
```

### Professional rule

Monitor replication slots and establish appropriate retention safeguards.

Never drop a slot without checking which replication consumer depends on it.

---

# 🔄 21. Asynchronous Replication

Now we need to understand two important replication modes.

First:

**Asynchronous replication.**

In asynchronous replication, the primary does not wait for the standby to confirm that the transaction's WAL has been received or flushed before acknowledging the commit.

### Visualisation

```text
APPLICATION
    |
    v
PRIMARY COMMIT
    |
    v
ACKNOWLEDGE SUCCESS
    |
    v
APPLICATION CONTINUES

        Meanwhile...

PRIMARY WAL
    |
    v
STANDBY RECEIVES
    |
    v
STANDBY REPLAYS
```

### Advantages

- Lower commit latency.
- Primary is less dependent on standby response time.
- Useful when performance and availability are priorities.

### Disadvantages

- Standby can lag behind.
- Recent committed transactions may not have reached the standby.
- Promotion during primary failure can result in data loss.

### Example

The primary commits a payment transaction.

It acknowledges success.

Before the standby receives the corresponding WAL, the primary fails.

The transaction may not exist on the standby.

This is the central durability trade-off of asynchronous replication.

---

# 🔐 22. Synchronous Replication

Now consider an application that cannot tolerate losing acknowledged transactions under its defined single-primary failure model.

Synchronous replication can help.

In synchronous replication, the primary waits for acknowledgement from the required standby or standbys before completing the commit according to the configured synchronous commit level.

### Simplified architecture

```text
              APPLICATION
                   |
                   v
              PRIMARY
                   |
                   v
             COMMIT REQUEST
                   |
          ┌────────┴────────┐
          |                 |
          v                 v
     LOCAL WAL          STANDBY
       FLUSH            ACKNOWLEDGEMENT
          |                 |
          └────────┬────────┘
                   |
                   v
            COMMIT RESPONSE
```

### Important advantage

With suitable synchronous configuration and a correctly managed failover process, the primary can avoid acknowledging a transaction before the required standby has reached the configured durability stage.

### Important disadvantage

Commit latency can increase because the primary depends on standby acknowledgement.

If the required synchronous standby is unavailable, commits may block depending on configuration and mode.

### Important distinction

Synchronous replication does not automatically mean that every standby has replayed the transaction before the primary responds.

That depends on the synchronous commit level.

---

# 🧠 23. synchronous_commit — Four Important Modes

PostgreSQL provides several synchronous commit settings.

Inspect:

```sql
SHOW synchronous_commit;
```

Important modes include:

| Mode | Meaning |
|---|---|
| `off` | Does not wait for local WAL flush before acknowledging commit |
| `local` | Waits for local WAL flush but not synchronous standby acknowledgement |
| `remote_write` | Waits for synchronous standby WAL to be written to its operating-system storage interface |
| `on` | Waits for local WAL flush and the configured synchronous standby to flush WAL |
| `remote_apply` | Waits for synchronous standby to replay the transaction |

The exact behaviour also depends on synchronous standby configuration.

### Visualisation — Durability ladder

```text
PRIMARY COMMIT
      |
      v
LOCAL WAL FLUSH
      |
      v
REMOTE WRITE
      |
      v
REMOTE FLUSH
      |
      v
REMOTE REPLAY
```

Each stage provides a different acknowledgement guarantee.

### Important lesson

A stronger synchronous acknowledgement can increase transaction latency.

You must choose the durability level based on the application's requirements.

### Important warning

Synchronous replication does not eliminate every possible data-loss scenario.

For example:

- Multiple servers may fail.
- Storage may violate durability assumptions.
- Incorrect failover procedures may cause data loss.
- Network partitions can create operational hazards.
- A standby may be promoted without the required coordination.

High availability requires more than setting one configuration parameter.

---

# ⚙️ 24. Configure Synchronous Replication

On the primary, configure the standby name.

Example:

```conf
synchronous_standby_names = 'FIRST 1 (standby_1)'
```

This means PostgreSQL requires one synchronous standby selected according to the configured priority order.

For an appropriate test setup, inspect:

```sql
SHOW synchronous_standby_names;
```

Then:

```sql
SHOW synchronous_commit;
```

For example:

```sql
ALTER SYSTEM SET synchronous_commit = 'on';
```

Reload the configuration where appropriate:

```sql
SELECT pg_reload_conf();
```

### Important details

- The standby's `application_name` must match the configured name.
- The standby must connect and become eligible.
- Synchronous replication can affect commit availability.
- A synchronous standby disappearing can cause transactions to wait.
- `FIRST` and `ANY` selection strategies have different semantics.

### FIRST vs ANY

Conceptually:

```conf
synchronous_standby_names = 'FIRST 1 (standby_1, standby_2)'
```

Selects a synchronous standby using priority order.

```conf
synchronous_standby_names = 'ANY 1 (standby_1, standby_2)'
```

Requires acknowledgement from any one eligible standby.

Choose the policy according to the required failure model.

---

# 👀 25. Hot Standby — Can We Read From a Standby?

Yes.

PostgreSQL supports hot standby.

A hot standby can accept read-only queries while it is replaying WAL.

### Example architecture

```text
                 APPLICATION
                      |
           ┌──────────┴──────────┐
           |                     |
           v                     v
        PRIMARY               STANDBY
           |                     |
           v                     v
         WRITES                 READS
```

### Why is this useful?

Imagine a university platform.

The primary handles:

- Student registration.
- Result updates.
- Payments.
- Course enrolment.

The standby can serve suitable read-only workloads such as:

- Reporting.
- Analytics queries.
- Read-heavy dashboards.
- Some search operations.

### Important configuration

The standby needs:

```conf
hot_standby = on
```

This is commonly enabled by default.

Check:

```sql
SHOW hot_standby;
```

### What happens if you attempt an UPDATE on the standby?

Example:

```sql
UPDATE students
SET marks = 95
WHERE student_id = 100;
```

The operation will fail because the standby is in recovery and is not a normal writable primary.

### Important caution

Read queries on standby can conflict with WAL replay.

Long-running queries may be cancelled depending on recovery conflict settings.

Hot standby is not simply a free performance upgrade.

---

# 🧠 26. Replication and Read Scaling

Imagine the application receives:

- 10,000 read requests.
- 1,000 write requests.

If the primary handles every request, it may become overloaded.

We can route suitable read-only requests to standbys.

### Example architecture

```text
                 APPLICATION
                      |
               DATABASE ROUTER
                      |
          ┌───────────┴───────────┐
          |                       |
          v                       v
       PRIMARY                 STANDBY
          |                       |
          v                       v
        WRITES                  READS
```

### Important application requirement

The application must understand that standby reads can be stale.

Consider:

1. A student updates their profile.
2. The primary commits successfully.
3. The application immediately queries the standby.
4. The standby has not replayed the change yet.

The student may temporarily see old information.

This is called a read-after-write consistency problem.

### Possible solutions

- Route read-after-write requests to the primary.
- Wait for a suitable replication position.
- Use synchronous replication where appropriate.
- Use application-level consistency policies.

### Engineering lesson

Read scaling and consistency must be designed together.

---

# 💥 27. Failover — What Happens When the Primary Dies?

Now we reach one of the most important high-availability concepts.

**Failover is the process of moving database service from a failed primary to a suitable standby.**

Imagine:

```text
BEFORE FAILURE

          PRIMARY
             |
             v
          STANDBY
```

Then the primary fails.

```text
          PRIMARY
             X
             |
             v
          STANDBY
```

The standby is promoted.

```text
AFTER PROMOTION

          NEW PRIMARY
                |
                v
           APPLICATION
```

### What is promotion?

Promotion changes the standby into a writable primary.

PostgreSQL provides:

```sql
SELECT pg_promote();
```

Promotion can also be performed through `pg_ctl promote`.

Example:

```bash
pg_ctl promote -D /path/to/data_directory
```

Use the correct data directory and appropriate administrative procedure.

### Important warning

Do not promote a standby merely because the primary is temporarily unreachable.

First establish whether the primary is truly unavailable and prevent it from continuing to accept writes.

Otherwise, you may create split brain.

---

# 🧨 28. Split Brain — The Dangerous High-Availability Problem

Imagine the primary loses network connectivity to the standby.

But the primary itself is still running.

The application can still reach the primary.

An administrator mistakenly promotes the standby.

Now both servers accept writes.

```text
       OLD PRIMARY
             |
             v
        ACCEPTING WRITES


       NEW PRIMARY
             |
             v
        ACCEPTING WRITES
```

Two writable databases now exist.

This is called a **split-brain condition**.

### Why is it dangerous?

The two databases may accept different transactions.

Their data diverges.

Physical streaming replication cannot simply merge those independent histories.

### Visualisation

```text
             NETWORK PARTITION
                    |
          ┌─────────┴─────────┐
          |                   |
          v                   v
       SERVER A            SERVER B
          |                   |
          v                   v
       WRITE X             WRITE Y
          |                   |
          v                   v
      DATABASE A         DATABASE B
          |                   |
          └─────────┬─────────┘
                    |
                    v
              DIVERGED DATA
```

### How do professionals prevent split brain?

They use mechanisms such as:

- Fencing.
- Reliable failure detection.
- Quorum-based coordination.
- Controlled promotion.
- Infrastructure-level isolation.
- Failover orchestration.

### What is fencing?

Fencing means ensuring that the old primary cannot continue to operate as a writable primary before another server is promoted.

This can involve powering off, isolating or otherwise disabling the failed primary through a trusted control mechanism.

### Critical principle

**Never treat network unreachability as proof that a database server has stopped accepting writes.**

---

# 🧭 29. Manual Failover vs Automatic Failover

These are different operational models.

## Manual failover

An administrator evaluates the failure and promotes a standby using a controlled procedure.

Advantages:

- Human verification.
- Explicit decision-making.
- Simpler orchestration.

Disadvantages:

- Slower recovery.
- Human error risk.
- Requires trained operators.

## Automatic failover

A failover manager monitors cluster health and performs promotion when its safety conditions are met.

Advantages:

- Faster response.
- Reduced manual intervention.
- Can support complex cluster policies.

Disadvantages:

- Incorrect failure detection can be dangerous.
- Requires careful quorum and fencing design.
- Operational complexity is higher.

### PostgreSQL ecosystem tools

Examples include:

- `Patroni`
- `repmgr`
- `pg_auto_failover`

These are external tools used to manage high-availability workflows around PostgreSQL.

They are not interchangeable with PostgreSQL's built-in streaming replication mechanism.

### Important distinction

PostgreSQL provides replication and promotion capabilities.

It does not automatically provide a complete production-grade automatic failover manager simply because a standby exists.

---

# 🔄 30. What Happens to the Old Primary After Failover?

Suppose:

- Server A was the primary.
- Server B was the standby.
- Server A failed.
- Server B was promoted.

Now Server B is the new primary.

What should happen to Server A when it returns?

It must not simply restart as an independent writable primary.

Its database history may have diverged.

It needs to be reconciled with the new primary.

### Two common approaches

1. Rebuild the old primary from a fresh base backup.
2. Use `pg_rewind` when its requirements are satisfied.

### What is pg_rewind?

`pg_rewind` can synchronize a data directory that has diverged from another PostgreSQL cluster after a timeline split, provided the required conditions are met.

It is useful for preparing an old primary to rejoin as a standby.

### Important requirements

Depending on configuration and version, the required conditions include:

- Data checksums enabled or `wal_log_hints` enabled.
- `full_page_writes` enabled.
- A common ancestor timeline.
- Required WAL history available.
- Correct cluster identity and compatibility.

Inspect:

```sql
SHOW wal_log_hints;
SHOW full_page_writes;
```

### Important warning

`pg_rewind` is not a general-purpose repair utility.

If its prerequisites are not satisfied, rebuild the standby from a fresh base backup.

---

# 🌳 31. Cascading Replication

What if we have several standby servers?

For example:

- One primary.
- Three standby servers.
- One reporting server in another region.

The primary may become overloaded if it directly serves many replication consumers.

Cascading replication allows a standby to forward WAL to another standby.

### Architecture

```text
              PRIMARY
                 |
                 v
            STANDBY A
                 |
          ┌──────┴──────┐
          |             |
          v             v
      STANDBY B     STANDBY C
```

### Why is this useful?

- Reduces direct replication connections to the primary.
- Supports geographically distributed replication.
- Helps build larger replication topologies.

### Important limitation

A cascading standby must itself receive and process WAL correctly.

Failures and lag can propagate through the topology.

Monitoring becomes increasingly important.

---

# 🧩 32. Physical Replication vs Logical Replication

PostgreSQL supports more than one replication model.

We have focused on physical streaming replication.

Now let's understand logical replication.

## Physical replication

Transfers and replays physical WAL-level changes.

It maintains a physical copy of the cluster.

## Logical replication

Replicates selected logical data changes using publications and subscriptions.

It can replicate selected tables rather than requiring the entire physical cluster to be copied.

### Visualisation

```text
PHYSICAL REPLICATION

PRIMARY
   |
   v
PHYSICAL WAL STREAM
   |
   v
STANDBY


LOGICAL REPLICATION

PUBLISHER
   |
   v
LOGICAL CHANGES
   |
   v
SUBSCRIBER
```

### Comparison

| Physical replication | Logical replication |
|---|---|
| Physical cluster changes | Logical row changes |
| Usually cluster-wide | Selective publication |
| Physical standby recovery | Independent subscriber database |
| Physical WAL stream | Logical decoding and replication protocol |
| Same physical database architecture | Can support different logical schemas in supported workflows |

### Important logical replication concepts

- Publisher.
- Subscriber.
- Publication.
- Subscription.
- Logical replication slot.
- Initial table synchronization.

### Important limitations

Logical replication does not automatically replicate every database object or every type of database state.

For example:

- DDL changes are not automatically replicated as ordinary schema migrations.
- Sequence state is not replicated as normal table-row changes.
- Large-object replication has limitations.
- Tables generally need suitable replica identity for UPDATE and DELETE replication.
- Conflict handling requires deliberate application and operational design.

### Example: Create a publication

On the publisher:

```sql
CREATE PUBLICATION university_publication
FOR TABLE students, courses;
```

### Example: Create a subscription

On the subscriber:

```sql
CREATE SUBSCRIPTION university_subscription
CONNECTION
'host=192.168.1.10 port=5432 dbname=university_db user=replication_user password=REPLACE_ME'
PUBLICATION university_publication;
```

This is an illustrative example.

Use protected credential handling rather than placing production passwords in SQL scripts or unrestricted logs.

### Important distinction

The logical replication connection role and publication privileges must be configured appropriately.

The publisher and subscriber must also have compatible table definitions.

---

# 🧠 33. Replication Security Engineering

Replication connections transfer valuable database information.

They must be protected.

### Security checklist

1. Use dedicated replication roles.
2. Use SCRAM authentication where appropriate.
3. Restrict replication client addresses.
4. Use TLS for connections across untrusted networks.
5. Protect replication credentials.
6. Monitor replication slots.
7. Restrict administrative access.
8. Secure backup and recovery storage.
9. Monitor unexpected standby connections.
10. Document promotion permissions.

### Example authentication rule

```conf
hostssl replication replication_user 192.168.1.20/32 scram-sha-256
```

This requires a suitable TLS configuration and an SSL-enabled PostgreSQL server.

### Important principle

A standby is not merely a secondary machine.

It contains a copy of valuable database information and must be secured accordingly.

---

# 📊 34. Replication Monitoring Dashboard

A production system should monitor both connection health and replication progress.

### Primary monitoring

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

### Standby monitoring

```sql
SELECT *
FROM pg_stat_wal_receiver;
```

### Replication slot monitoring

```sql
SELECT
    slot_name,
    slot_type,
    active,
    restart_lsn,
    wal_status
FROM pg_replication_slots;
```

Some columns vary by PostgreSQL version.

### Recovery status

```sql
SELECT pg_is_in_recovery();
```

### WAL replay position

```sql
SELECT pg_last_wal_replay_lsn();
```

### Monitor replication delay

```sql
SELECT
    application_name,
    pg_wal_lsn_diff(sent_lsn, replay_lsn)
        AS replay_distance_bytes
FROM pg_stat_replication;
```

### What should a monitoring system alert on?

| Condition | Why it matters |
|---|---|
| Standby disconnected | Replication may stop |
| Replay lag increasing | Standby may be falling behind |
| WAL receiver stopped | No active streaming reception |
| Replication slot inactive | WAL may accumulate |
| WAL storage growing | Disk exhaustion risk |
| Synchronous standby unavailable | Commits may wait |
| Unexpected promotion | Potential failover incident |

### Important lesson

A green connection indicator does not necessarily mean the standby is sufficiently current for safe promotion.

Monitor both connectivity and replay progress.

---

# 🧪 35. Practical Laboratory — Build Physical Streaming Replication

This is the main laboratory for Module 21.

Use two disposable PostgreSQL servers or virtual machines.

Do not experiment with production data directories.

## Lab Architecture

| Property | Primary | Standby |
|---|---|---|
| Address | `192.168.1.10` | `192.168.1.20` |
| Port | `5432` | `5432` |
| Role | Primary | Standby |
| Application writes | Yes | No |
| WAL sender | Yes | No |
| WAL receiver | No | Yes |

## Step 1 — Verify PostgreSQL versions

On both servers:

```sql
SELECT version();
```

## Step 2 — Configure the primary

Set:

```conf
listen_addresses = '*'
wal_level = replica
max_wal_senders = 10
max_replication_slots = 10
```

Restart if required.

## Step 3 — Create replication role

```sql
CREATE ROLE replication_user
WITH LOGIN REPLICATION PASSWORD 'Replace-With-Strong-Test-Password';
```

## Step 4 — Configure pg_hba.conf

Add:

```conf
host replication replication_user 192.168.1.20/32 scram-sha-256
```

Reload configuration.

## Step 5 — Create standby data directory

Prepare an empty destination directory with appropriate permissions.

## Step 6 — Run pg_basebackup

On the standby:

```bash
pg_basebackup \
    -h 192.168.1.10 \
    -p 5432 \
    -U replication_user \
    -D /var/lib/postgresql/standby \
    -Fp \
    -Xs \
    -P \
    -R
```

## Step 7 — Start standby

Use the appropriate service manager and data directory.

## Step 8 — Verify recovery state

```sql
SELECT pg_is_in_recovery();
```

Expected:

```text
t
```

## Step 9 — Inspect primary replication state

On the primary:

```sql
SELECT *
FROM pg_stat_replication;
```

## Step 10 — Create test data

On the primary:

```sql
CREATE TABLE replication_test (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO replication_test(message)
VALUES
    ('Primary to standby'),
    ('Physical streaming replication'),
    ('Replication laboratory');
```

## Step 11 — Verify standby data

On the standby:

```sql
SELECT *
FROM replication_test
ORDER BY id;
```

## Step 12 — Record replication metrics

Capture:

- Primary WAL positions.
- Standby receive position.
- Standby replay position.
- Replication state.
- Replication lag estimate.

### Required evidence

- Primary and standby version information.
- Replication role configuration.
- `pg_stat_replication` output.
- `pg_stat_wal_receiver` output.
- `pg_is_in_recovery()` output.
- Test table results on both servers.

---

# 🧪 36. Practical Laboratory — Replication Slot

In a disposable environment, create a physical replication slot.

On the primary:

```sql
SELECT *
FROM pg_create_physical_replication_slot('standby_slot');
```

Inspect:

```sql
SELECT *
FROM pg_replication_slots;
```

Configure the standby to use:

```conf
primary_slot_name = 'standby_slot'
```

Restart or reload only as required by the relevant setting and version.

Verify that the standby connects and the slot becomes active.

### Experiment

Temporarily stop the standby in the test environment.

Observe whether the replication slot retains WAL.

Restart the standby and inspect whether it catches up.

### Important warning

Do not deliberately retain large amounts of WAL on a production primary.

A replication slot can cause storage exhaustion.

---

# 🧪 37. Practical Laboratory — Observe Replication Lag

Generate data on the primary:

```sql
CREATE TABLE replication_load (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    payload TEXT NOT NULL
);
```

Insert:

```sql
INSERT INTO replication_load(payload)
SELECT repeat('X', 1000)
FROM generate_series(1, 10000);
```

Inspect on the primary:

```sql
SELECT
    application_name,
    state,
    sent_lsn,
    write_lsn,
    flush_lsn,
    replay_lsn,
    pg_wal_lsn_diff(sent_lsn, replay_lsn)
        AS replay_distance_bytes
FROM pg_stat_replication;
```

Repeat the query.

Observe how the positions change.

### Your task

Explain:

1. Why sent, write, flush and replay positions differ.
2. Why replication lag can increase.
3. Why byte difference is not automatically time delay.
4. Why a standby with high replay lag may be a poor failover candidate.

---

# 🧪 38. Practical Laboratory — Controlled Standby Promotion

This laboratory must be performed using disposable servers.

### Step 1

Verify that the standby is receiving and replaying WAL.

### Step 2

Record the standby replay position.

### Step 3

Stop the test primary using a controlled service-management procedure.

Do not simulate this by abruptly destroying the machine or killing random processes.

### Step 4

Verify that the old primary is not accepting writes.

### Step 5

Promote the standby.

```sql
SELECT pg_promote();
```

### Step 6

Check:

```sql
SELECT pg_is_in_recovery();
```

After successful promotion, it should return:

```text
f
```

### Step 7

Test a write on the promoted server.

```sql
CREATE TABLE failover_test (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL
);
```

### Step 8

Document:

- Failure detection time.
- Promotion time.
- Last replayed WAL position.
- Data validation.
- Application connection changes.
- Total recovery duration.

### Important warning

This is a controlled manual promotion exercise.

It is not a complete production automatic failover architecture.

Do not allow the original primary to return as a writable server without a safe reconciliation procedure.

---

# 🏭 39. Industry Case Study — DHritii High Availability

Imagine DHritii has:

- One PostgreSQL primary.
- Two physical standbys.
- One reporting application.
- One backup storage environment.

### Proposed architecture

```text
                  APPLICATION
                       |
                       v
                CONNECTION ROUTER
                       |
             ┌─────────┴─────────┐
             |                   |
             v                   v
          PRIMARY             STANDBY 1
             |                   |
             |                   v
             |                REPORTING
             |
             v
          STANDBY 2
             |
             v
         DISASTER RECOVERY
```

This is a conceptual architecture.

Actual routing and failover orchestration require additional infrastructure.

### Workload allocation

| Workload | Server |
|---|---|
| Student registration | Primary |
| Payment updates | Primary |
| Result updates | Primary |
| Reporting | Suitable standby |
| Read-only analytics | Suitable standby |
| Recovery target | Backup and standby infrastructure |

### Failure scenario

The primary becomes unavailable.

The operational process must:

1. Detect the failure.
2. Determine whether the primary is truly unavailable.
3. Prevent the old primary from accepting writes.
4. Select a sufficiently current standby.
5. Promote the standby.
6. Redirect application traffic.
7. Validate critical business operations.
8. Monitor the new primary.
9. Rebuild or rewind the old primary.
10. Restore the intended topology.

### Engineering conclusion

High availability is a combination of replication, monitoring, safe failure detection, fencing, promotion and recovery procedures.

A standby alone does not guarantee automatic recovery.

---

# ⚠️ 40. Common Replication Mistakes

| Mistake | Consequence | Better approach |
|---|---|---|
| No dedicated replication role | Excessive privileges | Create restricted role |
| Incorrect pg_hba.conf | Authentication failure | Validate first matching rule |
| Wrong standby address | Connection failure | Verify network and client IP |
| Missing standby.signal | Standby mode not activated as expected | Verify base backup and recovery configuration |
| Insufficient WAL senders | Replication connections unavailable | Size configuration appropriately |
| Abandoned replication slots | WAL storage growth | Monitor and clean safely |
| Ignoring replication lag | Risky promotion | Monitor replay progress |
| Treating replication as backup | Data loss after replicated mistakes | Maintain independent backups |
| Promoting without fencing | Split brain | Establish old-primary isolation |
| Ignoring standby query conflicts | Query cancellation | Tune workload and recovery settings |
| Using synchronous replication blindly | Commit latency or blocking | Define durability requirements |
| No failover drill | Unverified recovery process | Test controlled failover |

---

# 🧯 41. Troubleshooting Laboratory

## Problem A — Standby cannot connect to primary

Investigate:

- Primary `listen_addresses`.
- PostgreSQL port.
- Firewall.
- Network routing.
- `pg_hba.conf`.
- Replication role.
- Password authentication.

Test network:

```bash
nc -vz 192.168.1.10 5432
```

## Problem B — Replication authentication fails

Check:

```sql
SELECT
    rolname,
    rolreplication,
    rolcanlogin
FROM pg_roles
WHERE rolname = 'replication_user';
```

Review the primary's `pg_hba.conf`.

## Problem C — Standby is not receiving WAL

Inspect:

```sql
SELECT *
FROM pg_stat_wal_receiver;
```

Then inspect the primary:

```sql
SELECT *
FROM pg_stat_replication;
```

Review server logs.

## Problem D — Replication lag keeps increasing

Investigate:

- Primary write rate.
- Standby disk throughput.
- Network latency.
- Standby CPU usage.
- WAL replay performance.
- Long-running recovery conflicts.

## Problem E — Primary disk is filling

Inspect:

```sql
SELECT *
FROM pg_replication_slots;
```

Look for inactive slots retaining WAL.

Also inspect WAL archive health.

## Problem F — Standby cannot catch up

Possible causes:

- Required WAL is unavailable.
- Replication slot configuration is incorrect.
- WAL retention is insufficient.
- Standby has diverged.
- Network or storage problems.

If required WAL is unavailable, a fresh base backup may be necessary.

## Problem G — Standby becomes read-only

That is normal for a physical standby.

Check:

```sql
SELECT pg_is_in_recovery();
```

A standby in recovery is not a writable primary.

## Problem H — Split-brain risk

Stop and investigate.

Do not casually promote another server.

Establish which server is authoritative and ensure the old primary cannot continue accepting writes.

---

# 🔐 42. Production High-Availability Checklist

| Area | Verification |
|---|---|
| Primary | Healthy and monitored |
| Standby | Receiving and replaying WAL |
| Network | Secure and reliable |
| Authentication | Dedicated replication role |
| WAL senders | Adequately configured |
| Replication slots | Monitored |
| Lag | Measured and alerted |
| Synchronous mode | Chosen according to requirements |
| Read routing | Consistency-aware |
| Failover | Tested |
| Fencing | Available and documented |
| Split brain | Prevention procedure documented |
| Old primary | Safe rejoin procedure |
| Backups | Independent and tested |
| Recovery | Runbook available |
| Monitoring | Alerts operational |

---

# 📝 43. AKTU Examination Preparation

## Important theory questions

### Q1. Define database replication.

Database replication is the process of maintaining another copy of database information on a separate database server by transferring and applying changes.

### Q2. What is a primary server?

A primary is the PostgreSQL server currently accepting the relevant write workload in a primary–standby architecture.

### Q3. What is a standby server?

A standby is a PostgreSQL server that receives and applies changes from a primary.

### Q4. What is streaming replication?

Streaming replication is a WAL-based mechanism in which the primary continuously sends WAL data to a standby.

### Q5. What is a WAL sender?

A WAL sender is a PostgreSQL process on the primary that sends WAL data to a replication client.

### Q6. What is a WAL receiver?

A WAL receiver is a PostgreSQL process on the standby that receives WAL data from the primary.

### Q7. What is replication lag?

Replication lag is the delay or progress difference between WAL generation on the primary and WAL reception or replay on the standby.

### Q8. Differentiate synchronous and asynchronous replication.

Asynchronous replication does not wait for standby acknowledgement before primary commit acknowledgement, whereas synchronous replication waits for the configured standby acknowledgement stage.

### Q9. What is failover?

Failover is the process of moving database service from a failed primary to a suitable standby.

### Q10. What is split brain?

Split brain occurs when two servers independently operate as writable primaries for what should be one authoritative database history.

### Q11. What is hot standby?

Hot standby allows a standby server to accept read-only queries while it replays WAL.

### Q12. What is a replication slot?

A replication slot is a mechanism that retains WAL needed by a replication consumer.

---

# 🧠 44. GATE-Style Conceptual Questions

**Q1.** Which mechanism carries physical replication changes?

**Answer:** WAL.

**Q2.** Which process sends WAL from the primary?

**Answer:** WAL sender.

**Q3.** Which process receives WAL on the standby?

**Answer:** WAL receiver.

**Q4.** Which function checks whether a server is in recovery?

**Answer:** `pg_is_in_recovery()`.

**Q5.** What does `pg_promote()` do?

**Answer:** Promotes a standby to become a primary.

**Q6.** Which replication mode can acknowledge a primary commit without waiting for standby acknowledgement?

**Answer:** Asynchronous replication.

**Q7.** What is the main risk of asynchronous replication during failover?

**Answer:** Recent acknowledged transactions may not have reached the standby.

**Q8.** What is the purpose of a replication slot?

**Answer:** To retain WAL required by a replication consumer.

**Q9.** Can physical replication selectively replicate only one table?

**Answer:** No, physical replication maintains a physical copy of the cluster.

**Q10.** Does a physical standby normally accept writes?

**Answer:** No.

**Q11.** What is split brain?

**Answer:** Multiple servers independently accepting writes as competing primaries.

**Q12.** Does synchronous replication automatically eliminate every possible data-loss scenario?

**Answer:** No.

---

# 🧠 45. Knowledge Check

Try these before looking at the answers. 😈

### Question 1

Which mechanism is used by PostgreSQL physical streaming replication?

A. SQL file transfer  
B. WAL  
C. CSV export  
D. Table copying

### Question 2

Which process sends WAL from the primary?

A. WAL receiver  
B. Checkpointer  
C. WAL sender  
D. Autovacuum

### Question 3

Which function identifies whether a server is in recovery?

A. `pg_is_in_recovery()`  
B. `pg_is_primary()`  
C. `pg_server_status()`  
D. `pg_replication_check()`

### Question 4

Which utility can create a standby-ready physical backup using `-R`?

A. pg_dump  
B. pg_restore  
C. pg_basebackup  
D. vacuumdb

### Question 5

What does replication lag measure?

A. Database size  
B. Replication progress delay  
C. Number of tables  
D. Number of users

### Question 6

Which mode waits for the configured synchronous standby acknowledgement?

A. Asynchronous replication  
B. Synchronous replication  
C. Logical export  
D. Plain backup

### Question 7

What is the purpose of a replication slot?

A. Store SQL queries  
B. Retain WAL required by a replication consumer  
C. Create database users  
D. Compress database tables

### Question 8

What is split brain?

A. Two database schemas  
B. Two servers independently accepting writes as competing primaries  
C. A database backup  
D. A standby query

### Question 9

Can a hot standby serve read-only queries?

A. Yes  
B. No

### Question 10

Does replication replace backups?

A. Yes  
B. No

### Question 11

Which function can promote a standby?

A. `pg_reload_conf()`  
B. `pg_promote()`  
C. `pg_cancel_backend()`  
D. `pg_current_wal_lsn()`

### Question 12

Does logical replication automatically replicate DDL changes?

A. Yes  
B. No

**Answer key:** 1-B, 2-C, 3-A, 4-C, 5-B, 6-B, 7-B, 8-B, 9-A, 10-B, 11-B, 12-B.

---

# 🧪 46. Independent Engineering Challenges

## Beginner Challenges

1. Explain primary and standby architecture.
2. Explain physical streaming replication.
3. Identify WAL sender and receiver.
4. Inspect `pg_stat_replication`.
5. Inspect `pg_stat_wal_receiver`.
6. Check `pg_is_in_recovery()`.
7. Create a dedicated replication role.
8. Explain asynchronous replication.

## Intermediate Challenges

9. Configure physical streaming replication.
10. Create a standby using `pg_basebackup`.
11. Configure a physical replication slot.
12. Monitor replay lag.
13. Configure synchronous replication in a test environment.
14. Test read-only queries on a hot standby.
15. Investigate WAL retention.
16. Design a read-routing strategy.

## Advanced Challenges

17. Perform controlled standby promotion.
18. Document manual failover.
19. Design a fencing procedure.
20. Rejoin an old primary using a supported recovery method.
21. Explore cascading replication.
22. Configure logical publication and subscription.
23. Design replication monitoring.
24. Perform a controlled recovery exercise.

## Professional Challenge — DHritii High Availability Lab

Design a PostgreSQL high-availability system for the DHritii learning platform.

### Requirements

- One primary server.
- At least one physical standby.
- Dedicated replication role.
- Secure replication connection.
- WAL streaming.
- Replication monitoring.
- Replication lag alerts.
- Replication slot monitoring.
- Backup integration.
- Controlled promotion.
- Split-brain prevention.
- Old-primary rejoin procedure.

### Simulated incidents

1. Primary server failure.
2. Standby network disconnection.
3. Replication lag increase.
4. Replication slot retaining WAL.
5. Standby storage failure.
6. Network partition.
7. Unexpected standby promotion.

### Required deliverables

- Architecture diagram.
- PostgreSQL configuration.
- Replication setup commands.
- Monitoring queries.
- Failover runbook.
- Fencing strategy.
- Recovery procedure.
- Test evidence.
- RPO and RTO estimates.

### Success criteria

Your laboratory must demonstrate that:

- The standby receives and replays WAL.
- Replication status can be monitored.
- A controlled promotion works.
- The old primary cannot create a competing writable history.
- The new topology can be validated.

---

# 🏆 47. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Replication fundamentals | Explain replication |
| Primary and standby | Explain architecture |
| WAL streaming | Explain WAL-based transfer |
| WAL sender | Identify primary-side process |
| WAL receiver | Identify standby-side process |
| Physical replication | Configure a standby |
| pg_basebackup | Create standby base backup |
| standby.signal | Explain standby mode |
| Replication monitoring | Inspect system views |
| Replication lag | Calculate WAL position difference |
| Replication slots | Configure and monitor slots |
| Asynchronous replication | Explain durability trade-off |
| Synchronous replication | Configure and test |
| Hot standby | Run read-only queries |
| Failover | Perform controlled promotion |
| Split brain | Explain prevention |
| Fencing | Design safe isolation |
| Cascading replication | Explain topology |
| Logical replication | Configure publication/subscription |
| High availability | Design recovery architecture |

### Mastery levels

- **Level 1 — Understand:** Explain replication architecture and concepts.
- **Level 2 — Implement:** Configure primary–standby streaming replication.
- **Level 3 — Engineer:** Monitor lag, troubleshoot WAL retention and perform controlled promotion.
- **Level 4 — Professional readiness:** Design and validate a safe high-availability architecture.

---

# 🔗 48. Knowledge Bridge — Module 22

Congratulations! 🎉

You now understand how PostgreSQL maintains a standby server and how that server can become a primary after a controlled failover.

But a new challenge appears.

Imagine your organisation has:

- Multiple applications.
- Different database workloads.
- Millions of records.
- A need to replicate only selected tables.
- Independent analytics databases.
- Data integration between services.

Physical replication may not be the right solution for every requirement.

We need to explore logical replication more deeply and understand how PostgreSQL handles data distribution.

## Next Module 22 — PostgreSQL Logical Replication and Data Distribution Engineering

We'll explore:

- Logical replication architecture.
- Publisher and subscriber.
- Publications.
- Subscriptions.
- Logical replication slots.
- Initial table synchronization.
- Replica identity.
- UPDATE and DELETE replication.
- Sequence limitations.
- DDL migration coordination.
- Conflict handling.
- Replication filtering.
- Row filters.
- Column lists.
- Multi-database data distribution.
- Logical decoding fundamentals.
- Practical publisher–subscriber laboratory.

---

# ❤️ Final Engineering Reminder

A production database should not depend on a single machine remaining healthy forever. 🛡️

Replication provides another layer of resilience, but it must be designed carefully.

Remember these principles:

**1. Physical streaming replication uses WAL to maintain a standby.** 🔄

**2. WAL sender transmits WAL; WAL receiver receives it.** 📡

**3. A standby replays WAL and can serve read-only queries in hot standby mode.** 👀

**4. Asynchronous replication can lose recent transactions during failover.** ⚠️

**5. Synchronous replication improves configured acknowledgement guarantees but introduces latency and availability trade-offs.** 🔐

**6. Replication slots can retain WAL and consume disk space.** 💾

**7. Failover requires safe promotion and prevention of split brain.** 🧠

**8. Replication does not replace independent backups.** 📦

**9. Automatic failover requires reliable coordination, fencing and orchestration.** 🛠️

Your goal is not simply to keep two PostgreSQL servers running.

Your goal is to maintain one authoritative database history, recover safely from failures and keep critical services available. 🚀
