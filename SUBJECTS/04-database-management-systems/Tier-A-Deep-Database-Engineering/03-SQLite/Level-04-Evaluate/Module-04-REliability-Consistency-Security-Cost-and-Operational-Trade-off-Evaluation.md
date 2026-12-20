# SQLite L4 — Evaluate ⚖️
## Module 04 — Reliability, Consistency, Security, Cost and Operational Trade-Off Evaluation 🛡️

**Suggested filename:** `04-reliability-consistency-security-cost-and-operational-tradeoff-evaluation.md` 📄

**Learning tier:** Tier A — Deep Engineering 🚀  
**Mastery level:** L4 — Evaluate ⚖️  
**Technologies:** SQLite, PostgreSQL and MySQL 🗄️  
**Prerequisites:** SQLite L1–L3 and SQLite L4 Modules 01–03 📚

---

# 1. Welcome to the Engineering Decision Room 🧠

Imagine you are developing a university management application. 🎓

Your application has:

- 10,000 students.
- 500 teachers.
- Attendance records.
- Examination results.
- Fees and payment records.
- Course information.

You need a database.

You test SQLite, PostgreSQL and MySQL.

Your benchmark gives you these hypothetical results:

| Database | Illustrative average latency |
|---|---:|
| SQLite | 4 ms |
| PostgreSQL | 8 ms |
| MySQL | 7 ms |

Does this mean SQLite is automatically the best choice? 🤔

No!

Because database selection is not just a performance competition.

You must also investigate:

- Can the database protect important information?
- What happens when the system crashes?
- Can committed transactions survive failures?
- Can multiple users work concurrently?
- Can you recover data after corruption?
- Can you manage permissions?
- What will operating the database cost?
- Can the architecture grow with the application?

A database can be extremely fast and still be unsuitable for a particular application.

**Database evaluation means examining the complete engineering trade-off, not just one attractive metric.** 🧠

## Our Mission 🎯

By the end of this module, you should be able to:

1. Understand database reliability.
2. Evaluate consistency guarantees.
3. Understand durability and availability.
4. Evaluate database security.
5. Understand backup and recovery trade-offs.
6. Calculate basic operational costs.
7. Evaluate maintenance complexity.
8. Compare SQLite, PostgreSQL and MySQL beyond performance.
9. Identify architectural risks.
10. Make evidence-based database decisions.

---

# 2. Database Reliability — Can We Trust the System? 🛡️

Imagine you save an important examination result.

The application says:

```text
Result saved successfully!
```

You close the application.

The laptop suddenly loses power.

When you reopen the application, the result is missing.

Would you trust that application again? 😭

Probably not.

This is why reliability matters.

## 2.1 What Is Reliability?

Reliability is the ability of a system to perform its required functions correctly over a specified period under stated conditions.

In simpler words:

**Reliability asks whether the database continues doing its job correctly when things go wrong.** 🔐

Examples of failures:

- Power failure.
- Operating-system crash.
- Disk failure.
- Application crash.
- Database process failure.
- Network interruption.
- Storage corruption.
- Incorrect application behaviour.

## 2.2 Reliability Is Not One Single Feature

Think of reliability as a security team with several departments. 👮

```text
                DATABASE RELIABILITY
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   DURABILITY         RECOVERY         AVAILABILITY
       |                 |                 |
       v                 v                 v
  Preserve saved     Restore after     Continue serving
  transactions       failure           requests
       |
       v
   INTEGRITY
       |
       v
   Maintain valid and
   consistent data
```

These properties are related but not identical.

---

# 3. Durability — Will Saved Data Survive? 💾

Durability is one of the ACID transaction properties.

Once a transaction commits successfully, its effects should survive the failures covered by the database's durability guarantees.

Imagine a banking application.

```text
Account A = ₹5,000
Account B = ₹2,000
```

You transfer ₹500.

```text
Account A = ₹4,500
Account B = ₹2,500
```

The transaction commits.

Now the system crashes.

When the database recovers, the committed transfer should remain reflected in the database.

## 3.1 How Databases Support Durability

Database systems use mechanisms such as:

- Write-ahead logging.
- Transaction journals.
- Redo logs.
- Synchronisation operations.
- Crash recovery.
- Storage-system guarantees.

### SQLite

SQLite supports:

- Rollback journaling.
- Write-ahead logging.
- Configurable synchronous behaviour.
- Transaction recovery.

### PostgreSQL

PostgreSQL uses:

- Write-ahead logging.
- WAL recovery.
- Checkpoints.
- Configurable synchronous behaviour.
- Optional synchronous replication.

### MySQL

InnoDB uses:

- Redo logging.
- Undo logging.
- Buffer-pool management.
- Crash recovery.
- Configurable flushing behaviour.

## 3.2 Important Engineering Distinction ⚠️

A successful commit does not mean every possible hardware failure is automatically covered under every configuration.

Durability depends on:

- Database configuration.
- Filesystem behaviour.
- Storage hardware.
- Operating-system synchronisation.
- Replication configuration.
- Failure assumptions.

For example, weakening SQLite's synchronous setting may improve benchmark results but weaken durability guarantees.

Therefore:

**Never compare database durability without documenting the configuration and failure assumptions.** 🧠

---

# 4. Availability — Is the Database Accessible? 🌐

Imagine students are trying to check examination results.

The database contains all results.

But the application cannot connect to it.

Are the results useful at that moment?

Not if the system is unavailable.

Availability measures whether a system can provide its intended service when required.

## 4.1 Availability Formula

```text
Availability =
Uptime / Total Observed Time × 100
```

Example:

Suppose a service is expected to run for 100 hours.

It experiences 2 hours of downtime.

```text
Availability =
(100 - 2) / 100 × 100

= 98%
```

This is an illustrative calculation.

## 4.2 Availability and Downtime

```text
TOTAL SERVICE TIME
        |
        +---------------------------+
        |                           |
        v                           v
     UPTIME                      DOWNTIME
   98 HOURS                      2 HOURS
        |                           |
        v                           v
   Service works              Service unavailable
```

## 4.3 High Availability

High availability means designing systems to reduce service interruption.

Common techniques:

- Replication.
- Failover.
- Health checks.
- Redundant infrastructure.
- Recovery automation.
- Monitoring.
- Load balancing.

### SQLite's Architectural Position

SQLite is primarily an embedded database engine.

It does not provide a built-in server-cluster and automatic failover architecture comparable to a managed PostgreSQL or MySQL cluster.

However, applications can build their own replication, synchronisation and failover mechanisms around SQLite.

That distinction is important.

Do not confuse an embedded database's reliability with a complete distributed high-availability architecture.

---

# 5. Recovery — What Happens After Failure? 🔧

Suppose your database becomes unavailable because of a system crash.

What happens next?

A reliable architecture must have a recovery strategy.

Recovery is the process of bringing a system back to a valid and usable state after a failure.

## 5.1 Recovery Scenarios

| Failure | Possible recovery approach |
|---|---|
| Application crash | Restart application and reconnect |
| Database process crash | Database crash recovery |
| Power failure | Journal/WAL recovery |
| Accidental deletion | Restore backup |
| Disk failure | Restore from independent backup |
| Database corruption | Preserve evidence and restore or salvage |
| Deployment failure | Roll back application/schema where possible |

## 5.2 Recovery Is Not the Same as Backup

Think of a backup as a spare copy of your important notebook.

Recovery is the actual process of using that copy to resume work.

```text
              FAILURE
                 |
                 v
          IDENTIFY PROBLEM
                 |
                 v
          PROTECT EVIDENCE
                 |
                 v
          SELECT RECOVERY PLAN
                 |
                 v
          RESTORE OR REPAIR
                 |
                 v
          VERIFY DATABASE
                 |
                 v
          RESUME SERVICE
```

A backup that has never been tested is only an assumption.

A verified backup is much stronger evidence.

---

# 6. RPO and RTO — Two Critical Recovery Measurements ⏱️

These two concepts are extremely important in production engineering.

## 6.1 RPO — Recovery Point Objective

RPO answers:

**How much data loss can the business tolerate, measured in time?**

Imagine backups are taken every 24 hours.

A failure occurs just before the next backup.

You may lose nearly 24 hours of changes, depending on the backup and recovery design.

That is a potential RPO problem.

## 6.2 RTO — Recovery Time Objective

RTO answers:

**How long can the business tolerate the service being unavailable?**

Suppose a service must return within 30 minutes after failure.

Its target RTO is 30 minutes.

## 6.3 Visual Difference

```text
              DATABASE FAILURE
                     |
          +----------+----------+
          |                     |
          v                     v
         RPO                   RTO
          |                     |
          v                     v
     DATA LOSS LIMIT       DOWNTIME LIMIT
          |                     |
          v                     v
   How far back may       How long may
   recovery go?           recovery take?
```

### Example

An online examination system has:

```text
Target RPO = 5 minutes

Target RTO = 30 minutes
```

This means:

- The recovery design should limit acceptable data loss to five minutes.
- The service should be restored within thirty minutes.

These are business requirements, not automatic guarantees.

The architecture must be designed and tested to meet them.

---

# 7. Consistency — Is the Data Valid? 🧩

Now imagine a student database.

A student has:

```text
student_id = 101
department_id = 5
```

But department 5 does not exist.

What happened?

The database contains an invalid relationship.

Consistency is about preserving defined rules and valid states.

## 7.1 Database Integrity Rules

Consider this table:

```sql
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);
```

Now create a student table:

```sql
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,
    FOREIGN KEY (department_id)
        REFERENCES departments(id)
);
```

The foreign key expresses a relationship.

However, SQLite foreign-key enforcement must be enabled on each connection:

```sql
PRAGMA foreign_keys = ON;
```

PostgreSQL and MySQL/InnoDB enforce declared foreign-key constraints according to their respective database rules.

## 7.2 Consistency Through Constraints

Common constraints include:

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Identifies records |
| FOREIGN KEY | Protects relationships |
| UNIQUE | Prevents duplicate values under its rules |
| NOT NULL | Prevents missing values |
| CHECK | Enforces a condition |
| DEFAULT | Supplies a default value |

Example:

```sql
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    price REAL CHECK(price >= 0)
);
```

The CHECK constraint prevents negative prices in this example.

## 7.3 Consistency Is More Than Constraints

Database constraints cannot automatically guarantee every business rule.

Example:

```text
A student cannot enrol in more than 6 active courses.
```

This may require:

- Application validation.
- A transaction.
- Appropriate locking or concurrency control.
- A database trigger or other database-side enforcement.
- Careful handling of simultaneous requests.

The correct solution depends on the business rule and database architecture.

**A database can preserve structural integrity while the application still contains business-logic defects.** 🧠

---

# 8. ACID Consistency vs Distributed Consistency 🌍

There are two related but different ideas that students often mix up.

## 8.1 ACID Consistency

ACID consistency means a transaction takes the database from one valid state to another valid state, assuming the declared integrity rules and transaction logic are correctly defined.

Example:

```text
Before transaction:

Account A = ₹5,000
Account B = ₹2,000

Total = ₹7,000
```

After a ₹500 transfer:

```text
Account A = ₹4,500
Account B = ₹2,500

Total = ₹7,000
```

The business invariant is preserved.

## 8.2 Distributed Consistency

Distributed consistency concerns how changes become visible across multiple nodes, replicas or distributed components.

For example:

```text
               PRIMARY DATABASE
                       |
             +---------+---------+
             |                   |
             v                   v
          REPLICA A           REPLICA B
```

Suppose a transaction updates the primary.

The replicas may not immediately reflect that update in an asynchronous replication design.

This creates a replication-lag window.

Therefore:

- A transaction may be committed on the primary.
- A replica may temporarily return older data.

This is not the same as violating a local ACID constraint.

## 8.3 Strong and Eventual Consistency

In distributed systems, consistency models describe when and how updates become visible.

### Strong Consistency

A read is expected to observe a value consistent with the defined strong consistency guarantee.

### Eventual Consistency

If no further updates occur and the system continues operating, replicas are expected to converge.

Eventual consistency does not mean data can be incorrect forever.

It means temporary differences may be permitted.

Not every database offers the same consistency models, and terminology varies between products and architectures.

---

# 9. Isolation — Can Transactions Interfere? 🔐

Imagine two users attempt to purchase the last available product.

Initial stock:

```text
Available stock = 1
```

User A checks stock.

User B checks stock.

Both see one available item.

Both attempt to purchase it.

Without correct concurrency control, the system may oversell.

This is why transaction isolation matters.

## 9.1 Common Concurrency Problems

### Dirty Read

A transaction reads another transaction's uncommitted change.

### Non-Repeatable Read

A transaction reads the same row twice and gets different committed values.

### Phantom Read

A repeated query returns a different set of rows because other transactions inserted or deleted matching records.

### Lost Update

One transaction overwrites another transaction's update.

### Write Skew

Concurrent transactions independently make changes that together violate a business invariant.

These anomalies depend on the database's isolation implementation and transaction design.

## 9.2 Compare the Database Architectures

| Feature | SQLite | PostgreSQL | MySQL/InnoDB |
|---|---|---|---|
| Concurrency model | Multiple readers, one writer per database file | MVCC and concurrent transactions | MVCC and concurrent transactions |
| Write concurrency | Serialised writers | Concurrent writers subject to conflicts | Concurrent writers subject to conflicts |
| Default isolation | Serializable behaviour through serialised writes, with SQLite-specific transaction semantics | READ COMMITTED | REPEATABLE READ |
| Explicit locking | Database-level and transaction-related locking mechanisms | Row/table and other locks | Row/table and other locks |

This table is a high-level comparison.

Actual behaviour depends on transaction type, configuration and database version.

---

# 10. Security — Can We Protect the Data? 🔒

Now imagine your university application contains:

- Student names.
- Phone numbers.
- Examination results.
- Fee information.
- Teacher accounts.

A person gains unauthorised access.

This is a serious security incident.

Database security protects information against unauthorised access, modification, disclosure and destruction.

## 10.1 The CIA Triad

A fundamental security model is the CIA triad.

```text
                  SECURITY
                     |
          +----------+----------+
          |          |          |
          v          v          v
     CONFIDENTIALITY INTEGRITY AVAILABILITY
          |          |          |
          v          v          v
      Keep data     Prevent     Keep services
      private       improper    accessible
                     changes
```

### Confidentiality

Only authorised parties should access protected information.

### Integrity

Data should not be modified improperly.

### Availability

Authorised users should be able to access the service when needed.

Security is not merely about passwords.

---

# 11. Authentication vs Authorisation 👤

These terms are different.

## Authentication

Authentication asks:

**Who are you?**

Examples:

- Password verification.
- Multi-factor authentication.
- Client certificates.
- Identity-provider tokens.

## Authorisation

Authorisation asks:

**What are you allowed to do?**

Example:

```text
Student:
Can view own examination results.

Teacher:
Can update assigned course attendance.

Administrator:
Can manage academic records.
```

A person can be successfully authenticated but still not be authorised to access a particular record.

---

# 12. SQLite Security vs PostgreSQL and MySQL 🔐

This is an important architecture difference.

## 12.1 SQLite Security Model

SQLite is an embedded database engine.

It does not provide a built-in server-side account and role system comparable to PostgreSQL or MySQL.

Its security boundary commonly relies on:

- Operating-system file permissions.
- Application authentication.
- Application authorisation.
- Process isolation.
- Secure storage.
- Encryption solutions where required.

Example:

```text
APPLICATION
     |
     v
APPLICATION AUTHENTICATION
     |
     v
APPLICATION AUTHORISATION
     |
     v
SQLITE DATABASE FILE
     |
     v
OPERATING SYSTEM PERMISSIONS
```

Anyone who obtains sufficient access to the database file may be able to inspect or modify its contents.

Therefore, file protection is important.

## 12.2 PostgreSQL Security Model

PostgreSQL provides:

- Database roles.
- Login roles.
- Privileges.
- Schema permissions.
- Row-level security.
- Authentication configuration.
- TLS support for network connections.

## 12.3 MySQL Security Model

MySQL provides:

- User accounts.
- Privileges.
- Role management.
- Authentication plugins.
- TLS support.
- Database and object-level permissions.

Exact capabilities depend on version and configuration.

## 12.4 Comparison

| Security feature | SQLite | PostgreSQL | MySQL |
|---|---|---|---|
| Built-in server accounts | No | Yes | Yes |
| Database roles | No equivalent server-role model | Yes | Yes |
| Object-level privileges | Not native server-style privileges | Yes | Yes |
| Application authentication | Application responsibility | Can integrate with application | Can integrate with application |
| File-system security | Essential | Important | Important |
| Encryption | External options or application design | Deployment/configuration dependent | Deployment/configuration dependent |

Important:

SQLite encryption is not included in the standard SQLite core as a default built-in database-file encryption feature.

Solutions such as SQLCipher and SQLite Encryption Extension are separate options with their own licensing and deployment considerations.

---

# 13. SQL Injection — One of the Most Dangerous Application Mistakes 🚨

Imagine a login application.

The developer writes:

```python
query = (
    "SELECT * FROM users WHERE username = '"
    + username
    + "'"
)
```

The user enters unexpected SQL syntax.

The resulting query may execute something the developer never intended.

This is SQL injection.

## 13.1 Unsafe Query

```python
username = input("Username: ")

query = (
    "SELECT * FROM users "
    f"WHERE username = '{username}'"
)

connection.execute(query)
```

## 13.2 Safe Parameterised Query

```python
username = input("Username: ")

connection.execute(
    "SELECT * FROM users WHERE username = ?",
    (username,)
)
```

Parameterisation separates SQL structure from user-supplied values.

It is one of the primary protections against SQL injection.

## 13.3 Important Additional Rule

Parameters generally represent values, not arbitrary SQL identifiers.

For example, a table name cannot normally be supplied as an ordinary value parameter.

If identifiers must be dynamic:

- Use an allowlist.
- Validate against known identifiers.
- Use safe identifier-composition APIs where supported.

Never blindly concatenate untrusted input into SQL syntax.

---

# 14. Encryption — Protecting Data at Rest and in Transit 🔐

Encryption protects information by transforming readable data into a protected representation.

Two important categories exist.

## 14.1 Encryption at Rest

Protects stored data.

Examples:

- Encrypted database files.
- Encrypted disks.
- Encrypted backups.
- Protected storage volumes.

## 14.2 Encryption in Transit

Protects data moving across a network.

Examples:

```text
APPLICATION
     |
     | Encrypted TLS connection
     v
DATABASE SERVER
```

SQLite normally operates inside the application process, so the ordinary local database-file path is not the same network communication model as PostgreSQL or MySQL.

However, the application may still communicate with remote services over networks.

## 14.3 Encryption Does Not Solve Everything

Encryption does not automatically protect against:

- A compromised application.
- Stolen user sessions.
- Weak authorisation.
- Malware running with legitimate access.
- Poor key management.
- Exposed backups.
- SQL injection.

Key management is especially important.

If the encryption key is stored beside the encrypted database with identical access controls, the security benefit may be significantly reduced.

---

# 15. Backup and Disaster Recovery Evaluation 💾

Imagine your database contains five years of student examination history.

One day, the storage device fails.

You need a backup.

But how do you evaluate whether your backup strategy is good?

Consider:

1. Backup frequency.
2. Backup duration.
3. Backup storage location.
4. Backup encryption.
5. Retention period.
6. Restore duration.
7. Backup verification.
8. Recovery point.
9. Recovery procedure.
10. Disaster-recovery testing.

## 15.1 Three Important Backup Questions

```text
QUESTION 1:
Do we have a backup?

QUESTION 2:
Is the backup valid?

QUESTION 3:
Can we restore it within the required time?
```

The third question is frequently forgotten.

## 15.2 SQLite Backup Options

SQLite provides mechanisms including:

- Online Backup API.
- `VACUUM INTO`.
- Application-managed backup workflows.

For WAL databases, do not simply copy the main database file while ignoring the active WAL state.

Use a supported backup mechanism or a properly coordinated procedure.

Never manually delete active journal, WAL or SHM files as a backup shortcut.

## 15.3 PostgreSQL Backup Options

Common approaches include:

- Logical backups with `pg_dump`.
- Cluster-level backups with `pg_basebackup`.
- WAL archiving.
- Point-in-time recovery.

## 15.4 MySQL Backup Options

Common approaches include:

- Logical backups.
- Physical backups.
- Binary-log-based recovery.
- InnoDB-aware backup tooling.

The correct choice depends on database size, RPO, RTO and operational requirements.

---

# 16. Operational Complexity — How Difficult Is It to Run? ⚙️

A database may be technically excellent but difficult to operate.

Imagine two database systems.

```text
DATABASE A:

Install
  |
  v
Configure
  |
  v
Run application
```

```text
DATABASE B:

Install
  |
  v
Configure server
  |
  v
Configure authentication
  |
  v
Configure storage
  |
  v
Configure backups
  |
  v
Configure monitoring
  |
  v
Configure replication
  |
  v
Maintain infrastructure
```

The second system may provide capabilities that the first does not natively provide.

But it also introduces more operational responsibilities.

## 16.1 Operational Complexity Includes

- Installation.
- Configuration.
- Monitoring.
- Backup management.
- Security administration.
- Replication.
- Failover.
- Capacity planning.
- Upgrade planning.
- Incident response.
- Documentation.

## 16.2 SQLite Operational Characteristics

SQLite can be very simple to deploy.

Often, the application and database engine operate together without a separately managed database server.

Advantages:

- Minimal infrastructure.
- No separate database server process.
- Simple local development.
- Convenient embedded deployment.
- Easy local database-file management.

Challenges:

- Application owns many security responsibilities.
- Shared multi-user access requires architectural care.
- Write concurrency is limited to one writer per database file.
- Distributed replication requires additional architecture.
- Database-file lifecycle must be managed carefully.

## 16.3 PostgreSQL and MySQL Operational Characteristics

These are client-server database systems.

They provide more built-in server administration capabilities but also require additional operational planning.

Examples:

- Server configuration.
- Connection management.
- Authentication.
- Network security.
- Backup scheduling.
- Monitoring.
- Replication.
- Capacity planning.

Managed services can reduce some operational burden but introduce service costs and provider dependencies.

---

# 17. Cost Evaluation — What Does the Database Really Cost? 💰

Now let's discuss money.

A database's cost is not just the installation price.

Suppose one system is free to install but requires several hours of manual administration every week.

Another system has a managed-service bill but requires less maintenance.

Which one is cheaper?

We need evidence.

## 17.1 Total Cost of Ownership — TCO

TCO means Total Cost of Ownership.

It includes the complete cost of using and operating a system over a defined period.

A simplified model:

```text
TCO =
Infrastructure Cost
+ Storage Cost
+ Licensing Cost
+ Operations Cost
+ Maintenance Cost
+ Backup Cost
+ Migration Cost
+ Support Cost
```

This is a conceptual model.

Some costs may overlap, so define categories carefully when calculating actual TCO.

## 17.2 Direct Costs

Examples:

- Server rental.
- Managed database subscription.
- Storage.
- Network traffic.
- Backup storage.
- Software licences.

## 17.3 Indirect Costs

Examples:

- Engineering time.
- Database administration.
- Incident response.
- Training.
- Migration.
- Operational complexity.
- Downtime.
- Vendor dependency.

## 17.4 Example Cost Model

Suppose a hypothetical application has the following monthly costs:

| Cost component | Monthly cost |
|---|---:|
| Compute | ₹3,000 |
| Storage | ₹1,000 |
| Backup | ₹500 |
| Operations | ₹2,000 |
| Support | ₹1,000 |
| **Total** | **₹7,500** |

Calculation:

```text
TCO per month =
3,000 + 1,000 + 500 + 2,000 + 1,000

= ₹7,500
```

This is an illustrative calculation, not a current market quote.

## 17.5 Cost Per Transaction

Another useful metric:

```text
Cost per transaction =
Total operating cost / Completed transactions
```

Suppose:

```text
Monthly cost = ₹7,500

Completed transactions = 1,500,000
```

Then:

```text
Cost per transaction =
7500 / 1500000

= ₹0.005
```

This is only meaningful when the transaction definition and cost boundaries are consistent.

---

# 18. Vendor Lock-In and Portability 🔗

Imagine your application uses a database-specific feature.

You later decide to migrate to another database.

But the application depends on:

- Database-specific SQL.
- Stored procedures.
- Special data types.
- Proprietary extensions.
- Provider-specific APIs.
- Managed-service features.

Migration may become expensive.

This is called vendor or technology lock-in.

## 18.1 How to Evaluate Portability

Ask:

- Does the application use standard SQL where practical?
- Are database-specific features isolated?
- Are migrations documented?
- Can the data be exported?
- Can the application run against another database?
- Are extensions replaceable?
- Is the backup format portable?
- Are there contractual or licensing restrictions?

## 18.2 Portability Does Not Mean Identical Behaviour

SQLite, PostgreSQL and MySQL have SQL dialect differences.

Even when queries look similar, semantics may differ.

Therefore, moving from one database to another requires testing.

A portable application still needs a migration strategy.

---

# 19. The Trade-Off Triangle — You Cannot Optimise Everything Simultaneously ⚖️

Database architecture is full of trade-offs.

Consider these three goals:

```text
                 PERFORMANCE
                      /\
                     /  \
                    /    \
                   /      \
                  /        \
                 /__________\
          RELIABILITY     LOW COST
```

This is a conceptual model, not a formal law.

It reminds us that improving one property can increase the cost of another.

Examples:

- More replicas may improve availability but increase infrastructure and operational cost.
- Stronger durability settings may increase commit latency.
- More indexes may improve reads but increase storage and write overhead.
- More complex encryption may increase operational requirements.
- Simpler embedded deployment may reduce infrastructure cost but limit certain multi-node capabilities.

A good architecture identifies which properties are mandatory and which can be traded.

---

# 20. Failure Mode and Effects Analysis — FMEA 🔍

FMEA is a structured method for identifying possible failures and their consequences.

Let's apply it to a student application.

| Failure mode | Effect | Possible mitigation |
|---|---|---|
| Database file deleted | Data loss | Independent backup |
| Disk full | Writes fail | Disk monitoring and capacity planning |
| Invalid data inserted | Incorrect records | Constraints and validation |
| Database locked | Request delay or failure | Transaction design and bounded retry |
| Database corruption | Data unavailable | Verified backups and recovery plan |
| Weak authentication | Unauthorised access | Strong authentication |
| Exposed backup | Information disclosure | Encryption and access control |
| Failed migration | Application failure | Tested migrations and rollback strategy |

## 20.1 Risk Evaluation

A simple risk-priority model can consider:

```text
Risk Priority =
Likelihood × Impact
```

This is a simplified scoring method.

Real FMEA often considers severity, occurrence and detectability separately.

Example:

| Failure | Likelihood | Impact | Illustrative score |
|---|---:|---:|---:|
| Disk full | 3 | 5 | 15 |
| Accidental deletion | 2 | 5 | 10 |
| Temporary lock contention | 4 | 2 | 8 |

Scores are illustrative and depend on the organisation's defined scale.

The purpose is to prioritise engineering work, not to create a false impression of mathematical certainty.

---

# 21. Comparing SQLite, PostgreSQL and MySQL Beyond Performance ⚔️

Let's bring everything together.

| Evaluation dimension | SQLite | PostgreSQL | MySQL |
|---|---|---|---|
| Architecture | Embedded | Client-server | Client-server |
| Deployment complexity | Usually low | Moderate to high | Moderate to high |
| Built-in server roles | No | Yes | Yes |
| Concurrent writers | One per database file | Multiple, subject to conflicts | Multiple, subject to conflicts |
| Local application storage | Excellent fit | Possible, but usually more infrastructure | Possible, but usually more infrastructure |
| Central multi-user service | Possible with application architecture, but concurrency limits matter | Strong general-purpose option | Strong general-purpose option |
| Replication | Application or external architecture | Built-in replication capabilities | Built-in replication capabilities |
| Server-side administration | Limited embedded model | Extensive | Extensive |
| Backup/recovery | Supported mechanisms, app responsibility | Extensive tooling | Extensive tooling |
| Operational footprint | Often small | Larger | Larger |

This is a qualitative comparison.

It is not a performance ranking or universal product recommendation.

---

# 22. DHritii Companion OS — Real Architecture Evaluation 🧠

Now let's apply these concepts to our longitudinal project.

DHritii Companion OS may contain:

- Local user preferences.
- Learning progress.
- Notes.
- Conversation metadata.
- Semantic memory.
- Shared server-side account information.
- Course data.
- Background synchronisation.
- AI-generated learning material.

Should all this information live in one SQLite database?

Not automatically.

We must classify the data.

## 22.1 Local Data

Examples:

- Device preferences.
- Offline learning progress.
- Local application state.
- Temporary cache.
- Offline task queue.

SQLite can be a suitable candidate.

Why?

- Embedded deployment.
- Low infrastructure overhead.
- Local file persistence.
- Convenient offline operation.

## 22.2 Shared Server Data

Examples:

- Account information.
- Shared learning records.
- Centralised permissions.
- Multi-user application state.

PostgreSQL or MySQL may be stronger candidates where concurrent server-side workloads, central administration and replication are required.

## 22.3 Proposed High-Level Architecture

```text
                 DHRITII COMPANION OS
                          |
             +------------+------------+
             |                         |
             v                         v
        LOCAL CLIENT              CLOUD BACKEND
             |                         |
             v                         v
       SQLITE DATABASE           POSTGRESQL
             |                         |
             v                         v
       LOCAL STATE             SHARED APPLICATION DATA
             |                         |
             +------------+------------+
                          |
                          v
                  SYNCHRONISATION
                          |
                          v
                 CONFLICT RESOLUTION
```

This is a proposed architecture for evaluation, not a claim about the current implementation.

## 22.4 Important Synchronisation Questions

Suppose a user edits the same note on two devices while offline.

```text
DEVICE A:
Note = "Database Engineering"

DEVICE B:
Note = "Database Systems"
```

Both devices reconnect.

Which version should win?

Possible approaches:

- Last-write-wins.
- Version-based conflict detection.
- Explicit user resolution.
- Operational transformation.
- Conflict-free replicated data types where appropriate.

The correct choice depends on the data type and user experience.

A simple timestamp is not always enough because device clocks can differ.

## 22.5 DHritii Evaluation Questions

Before selecting databases, answer:

1. Which information must be available offline?
2. Which information must be shared across devices?
3. Which data requires strong transactional guarantees?
4. Which data can tolerate eventual synchronisation?
5. Which information is sensitive?
6. What are the recovery objectives?
7. What is the expected concurrency?
8. What is the infrastructure budget?
9. How will conflicts be resolved?
10. How will database migrations be managed?

These are architecture questions, not merely SQL questions.

---

# 23. Practical Laboratory — Reliability and Security Evaluation 🧪

Now perform these experiments.

## Lab 01 — Constraint Enforcement

Create a student table with:

- Primary key.
- NOT NULL.
- UNIQUE.
- CHECK.
- Foreign key.

Try inserting invalid records.

Record which operations fail.

## Lab 02 — Transaction Rollback

Start a transaction.

Perform an update.

Rollback the transaction.

Verify that the change was not committed.

## Lab 03 — SQLite Foreign-Key Enforcement

Open two separate SQLite connections.

Enable foreign keys on one.

Leave them disabled on the other in an isolated test database.

Attempt an invalid foreign-key insertion from both.

Observe the difference.

Do not use this as a production configuration pattern.

## Lab 04 — Backup Verification

1. Create a test database.
2. Insert records.
3. Create a backup using a supported mechanism.
4. Restore into a separate location.
5. Verify record counts.
6. Run integrity checks.
7. Verify application-level data.

## Lab 05 — File Permission Review

Inspect:

- Database file permissions.
- Parent directory permissions.
- Backup permissions.
- Application process ownership.

Check whether unauthorised local users can access the data.

## Lab 06 — SQL Injection Demonstration

Create an intentionally vulnerable login example in a disposable test environment.

Then replace string concatenation with parameterised queries.

Compare the behaviour.

Never run destructive injection experiments against real systems.

## Lab 07 — Recovery Time Measurement

Measure:

- Backup duration.
- Restore duration.
- Verification duration.
- Total service restoration time.

Compare your results with the target RTO.

---

# 24. Engineering Evaluation Scorecard 🏆

Create a scorecard for candidate databases.

Example:

| Evaluation dimension | Weight |
|---|---:|
| Reliability | 20% |
| Consistency | 15% |
| Security | 20% |
| Performance | 15% |
| Operational complexity | 10% |
| Cost | 10% |
| Portability | 10% |
| **Total** | **100%** |

Now score each candidate from 1 to 5.

The weighted score can be calculated as:

```text
Weighted Score =
Σ (Dimension Score × Dimension Weight)
```

Suppose a hypothetical candidate receives:

| Dimension | Weight | Score |
|---|---:|---:|
| Reliability | 0.20 | 4 |
| Consistency | 0.15 | 5 |
| Security | 0.20 | 4 |
| Performance | 0.15 | 4 |
| Operations | 0.10 | 3 |
| Cost | 0.10 | 5 |
| Portability | 0.10 | 4 |

Calculation:

```text
= (4 × 0.20)
+ (5 × 0.15)
+ (4 × 0.20)
+ (4 × 0.15)
+ (3 × 0.10)
+ (5 × 0.10)
+ (4 × 0.10)

= 4.15 / 5
```

This is an illustrative score.

A weighted score should not override mandatory requirements.

For example, if a database cannot satisfy a required security control, a high total score does not make it acceptable.

Use hard constraints first, then weighted evaluation.

---

# 25. AKTU Examination Preparation 🎓

## Short Questions

1. Define database reliability.
2. What is durability?
3. Define availability.
4. What is database recovery?
5. Define RPO.
6. Define RTO.
7. What is database consistency?
8. Differentiate authentication and authorisation.
9. What is SQL injection?
10. Define encryption at rest.
11. Define encryption in transit.
12. What is vendor lock-in?
13. Define Total Cost of Ownership.
14. What is FMEA?
15. What is operational complexity?

## Long Questions

### Q1. Explain database reliability and its important components.

Include:

- Durability.
- Availability.
- Recovery.
- Integrity.
- Failure scenarios.

### Q2. Explain RPO and RTO with examples.

Include:

- Definitions.
- Differences.
- Practical recovery scenarios.

### Q3. Explain database security mechanisms.

Include:

- Authentication.
- Authorisation.
- Access control.
- Encryption.
- SQL injection prevention.

### Q4. Compare SQLite, PostgreSQL and MySQL from a security perspective.

Include:

- Embedded vs client-server architecture.
- User management.
- Privileges.
- File protection.
- Application responsibilities.

### Q5. Explain Total Cost of Ownership.

Include:

- Infrastructure.
- Licensing.
- Storage.
- Operations.
- Maintenance.
- Support.

### Q6. Explain database evaluation trade-offs.

Include:

- Performance.
- Reliability.
- Security.
- Cost.
- Scalability.
- Operational complexity.

---

# 26. GATE-Oriented Concept Checks 🧠

### Question 1

Which ACID property ensures committed transaction effects survive supported failures?

A. Atomicity  
B. Consistency  
C. Isolation  
D. Durability  

**Answer: D — Durability.**

### Question 2

RPO primarily describes:

A. Maximum acceptable data-loss window  
B. Maximum query execution time  
C. Number of concurrent users  
D. Database storage size  

**Answer: A.**

### Question 3

RTO primarily describes:

A. Data encryption strength  
B. Acceptable recovery duration  
C. Query throughput  
D. Transaction isolation  

**Answer: B.**

### Question 4

Which security concept determines what an authenticated user is allowed to do?

A. Authentication  
B. Authorisation  
C. Encryption  
D. Replication  

**Answer: B.**

### Question 5

Which SQLite characteristic is important when evaluating its security architecture?

A. It requires a separate database server process.  
B. It has built-in server-side database roles.  
C. It commonly relies on application and operating-system security boundaries.  
D. It requires network replication for every transaction.

**Answer: C.**

### Question 6

What does TCO represent?

A. Total number of connections  
B. Total cost of ownership  
C. Transaction consistency output  
D. Table creation operation  

**Answer: B.**

---

# 27. Knowledge Check — Engineering Decision Mode 🧩

Answer these without looking at the explanations.

1. Why is reliability more than just database uptime?
2. Differentiate durability and availability.
3. What happens during crash recovery?
4. Explain RPO with an example.
5. Explain RTO with an example.
6. Differentiate ACID consistency and distributed consistency.
7. Why are foreign keys important?
8. Can database constraints enforce every business rule?
9. Differentiate authentication and authorisation.
10. Explain the CIA triad.
11. Why does SQLite rely heavily on application and file-system security?
12. What is SQL injection?
13. Why are parameterised queries important?
14. Differentiate encryption at rest and in transit.
15. Why is encryption not a complete security solution?
16. Why must backups be tested?
17. Differentiate backup and recovery.
18. What is operational complexity?
19. Explain TCO.
20. What is vendor lock-in?
21. What is FMEA?
22. Why should hard constraints be evaluated before weighted scoring?
23. Why might a database with better performance be rejected?
24. How does write concurrency influence database selection?
25. How would you evaluate a local-first and cloud-backed architecture?

---

# 28. Final Practical Assignment — Database Reliability Evaluation Report 🏆

Build an evaluation report for three candidate databases:

- SQLite.
- PostgreSQL.
- MySQL.

Your report must contain:

```text
database-evaluation/
│
├── README.md
│
├── requirements/
│   └── system-requirements.md
│
├── reliability/
│   └── reliability-analysis.md
│
├── consistency/
│   └── consistency-analysis.md
│
├── security/
│   └── security-analysis.md
│
├── backup-recovery/
│   └── recovery-analysis.md
│
├── cost/
│   └── tco-analysis.md
│
├── risk/
│   └── fmea.md
│
├── comparison/
│   └── database-comparison.md
│
└── decision/
    └── evaluation-summary.md
```

## Required Evidence

- [ ] Reliability requirements documented.
- [ ] RPO and RTO defined.
- [ ] Consistency requirements documented.
- [ ] Security model evaluated.
- [ ] Authentication and authorisation analysed.
- [ ] Encryption requirements evaluated.
- [ ] Backup strategy compared.
- [ ] Recovery procedure tested.
- [ ] Operational complexity compared.
- [ ] TCO estimated.
- [ ] Risks documented.
- [ ] Hard requirements identified.
- [ ] Weighted evaluation completed.
- [ ] Final recommendation justified.

---

# 29. Module 04 — Mastery Checklist 🏅

You should independently be able to:

- [ ] Explain reliability.
- [ ] Explain durability.
- [ ] Explain availability.
- [ ] Explain recovery.
- [ ] Calculate basic availability.
- [ ] Explain RPO and RTO.
- [ ] Differentiate ACID and distributed consistency.
- [ ] Explain transaction isolation.
- [ ] Identify concurrency anomalies.
- [ ] Explain authentication and authorisation.
- [ ] Explain the CIA triad.
- [ ] Identify SQL injection risks.
- [ ] Implement parameterised queries.
- [ ] Evaluate encryption requirements.
- [ ] Compare database security models.
- [ ] Evaluate backup strategies.
- [ ] Explain operational complexity.
- [ ] Calculate basic TCO.
- [ ] Identify vendor lock-in.
- [ ] Perform basic FMEA.
- [ ] Build a database evaluation scorecard.
- [ ] Justify an architecture decision using evidence.

---

# 30. Knowledge Bridge — Module 05 Is Next 🌉

We have now evaluated:

- Workloads.
- Database architectures.
- Performance.
- Reliability.
- Consistency.
- Security.
- Operational complexity.
- Cost.

But there is one final challenge.

Imagine a company asks you:

> We are building a new application. Which database should we choose, and why? 🤔

You cannot simply answer:

```text
PostgreSQL is popular.

SQLite is lightweight.

MySQL is fast.
```

These are incomplete arguments.

You need a structured engineering decision.

That is exactly what we will build next.

## Module 05 — Database Selection, Architecture Decision Records and Evaluation Capstone 🏗️

We will learn:

- Requirement-to-database mapping.
- Hard constraints.
- Weighted decision matrices.
- Technology selection.
- Polyglot persistence.
- Architecture Decision Records.
- Migration and exit strategies.
- Complete DHritii database architecture evaluation.

---

# FINAL MESSAGE ❤️

Bhai, ab ek important baat samajh aa gayi hogi. 🥹

A database engineer ka kaam sirf queries optimise karna nahi hota.

Uska kaam hota hai aisa system choose karna jo:

- Data ko protect kare. 🔐
- Failures se recover kar sake. 🛡️
- Correctness maintain kare. 🧠
- Security requirements satisfy kare. 🔒
- Business workload handle kare. 🚀
- Affordable aur maintainable rahe. 💰

**Fast database is useful, but a dependable database architecture is what businesses actually need.** 😎

Remember this engineering rule:

**Never select a database because it is popular; select it because evidence shows that it satisfies the workload and business requirements.** 🔥
