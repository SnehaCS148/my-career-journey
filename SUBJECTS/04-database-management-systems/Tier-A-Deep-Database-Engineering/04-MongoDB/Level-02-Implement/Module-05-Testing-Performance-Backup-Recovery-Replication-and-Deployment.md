# 🍃 MongoDB L2 — Module 05
# Testing, Performance, Backup, Recovery, Replication and Deployment 🛡️

> 🎯 **Mission:** MongoDB-backed application ko test, optimise, protect, recover aur deploy karna — with production engineering discipline. 🚀

---

# 1. 🧠 First Understand: Building an Application Is Not the Finish Line

Imagine karo tumne ek university management application bana li. 🎓

Students register kar rahe hain, courses load ho rahe hain aur teachers records update kar rahe hain.

Sab kuch development laptop par perfectly work kar raha hai. 😎

Lekin ek din:

- Database server crash ho gaya. 💥
- Disk full ho gayi. 💾
- Application suddenly slow ho gayi. 🐌
- Kisi ne accidentally records delete kar diye. 😨
- Network disconnect ho gaya. 🌐
- Deployment ke baad application connect hi nahi ho rahi. 😭

Ab question hai:

**Kya tumhara application real-world ke liye ready hai?**

Not necessarily. 🧠

Professional engineering mein application ko sirf functional nahi, reliable bhi banana padta hai.

## 1.1 The Production Engineering Lifecycle

```text
                 APPLICATION
                      |
                      v
                   TESTING
                      |
                      v
                 PERFORMANCE
                      |
                      v
                    BACKUP
                      |
                      v
                   RECOVERY
                      |
                      v
                  REPLICATION
                      |
                      v
                  DEPLOYMENT
                      |
                      v
                 MONITORING
                      |
                      v
                MAINTENANCE
```

Ye cycle ek baar complete karke khatam nahi hoti.

Production systems continuously test, monitor aur improve kiye jaate hain. 🔄

---

# 2. 🧪 Database Testing — How Do We Know Our Database Works?

## 2.1 What Is Testing?

Testing means verifying that a system behaves according to its requirements.

Imagine tumne student registration feature banaya.

Expected behaviour:

1. Valid student register ho.
2. Invalid email reject ho.
3. Duplicate email reject ho.
4. Missing name reject ho.
5. Database unavailable hone par appropriate error mile.

Testing in behaviours ko verify karti hai. 🔍

## 2.2 Different Types of Testing

| Testing Type | Purpose |
|---|---|
| Unit Testing | Individual functions test karna |
| Integration Testing | Application and database interaction test karna |
| Functional Testing | Feature requirements verify karna |
| Regression Testing | Existing features break toh nahi hue |
| Performance Testing | Speed and resource usage measure karna |
| Load Testing | Expected workload handle karna |
| Stress Testing | System limits identify karna |
| Recovery Testing | Failure ke baad recovery verify karna |
| Security Testing | Access control and vulnerabilities inspect karna |

### Visualise Testing Layers

```text
              COMPLETE APPLICATION
                       |
                +------+------+
                |             |
              BACKEND       DATABASE
                |             |
                +------+------+
                       |
                 INTEGRATION
                       |
                   UNIT TESTS
                       |
                 TEST RESULTS
```

🧠 Testing ka objective sirf bugs find karna nahi, system behaviour par confidence build karna hai.

---

# 3. 🐍 Python Testing with Pytest

MongoDB-backed Python application test karte hain.

## 3.1 Install Testing Dependencies

```bash
python -m pip install pytest pymongo
```

## 3.2 Example Application Function

Create `student_service.py`:

```python
def create_student(collection, student):
    result = collection.insert_one(student)

    return result.inserted_id
```

## 3.3 Write a Test

Create `test_student_service.py`:

```python
def test_create_student(mongo_collection):
    student = {
        "name": "Aman",
        "email": "aman@example.test",
        "branch": "CSE"
    }

    student_id = create_student(
        mongo_collection,
        student
    )

    saved_student = mongo_collection.find_one({
        "_id": student_id
    })

    assert saved_student is not None
    assert saved_student["name"] == "Aman"
    assert saved_student["email"] == "aman@example.test"
```

## 3.4 Why Use Fixtures?

A fixture prepares reusable test resources.

Example:

```python
import pytest
from pymongo import MongoClient
from student_service import create_student


@pytest.fixture
def mongo_collection():
    client = MongoClient(
        "mongodb://localhost:27017"
    )

    database = client["university_test_db"]
    collection = database["students"]

    collection.delete_many({})

    yield collection

    client.drop_database("university_test_db")
    client.close()
```

Run:

```bash
pytest -v
```

⚠️ This is an educational fixture for an isolated local test database. Never point destructive test cleanup at production.

For parallel tests, unique test databases or isolated containers are safer.

## 3.5 What Did We Verify?

```text
TEST START
    |
    v
INSERT STUDENT
    |
    v
READ STUDENT
    |
    v
COMPARE EXPECTED RESULT
    |
    +------+
    |      |
   PASS   FAIL
    |      |
    v      v
 SUCCESS  INVESTIGATE
```

A test should verify behaviour, not simply whether a command executed without throwing an exception.

---

# 4. 🔌 Integration Testing

Unit testing checks individual pieces.

Integration testing checks whether multiple components work together.

Example:

```text
HTTP REQUEST
     |
     v
FASTAPI
     |
     v
VALIDATION
     |
     v
SERVICE LAYER
     |
     v
PYMONGO DRIVER
     |
     v
MONGODB
     |
     v
HTTP RESPONSE
```

An integration test should verify the complete flow.

## Example

```python
def test_student_registration(client):
    response = client.post(
        "/students",
        json={
            "name": "Aman Singh",
            "email": "aman@example.test",
            "branch": "CSE",
            "semester": 3
        }
    )

    assert response.status_code == 200
```

Actual response status depends on how your API is designed. A production REST API might use `201 Created` for successful creation.

### Important Testing Questions

- Did the application connect to the correct database?
- Was the document inserted?
- Did validation work?
- Did duplicate email get rejected?
- Did API return the correct response?
- Did errors get handled safely?

---

# 5. 📊 Performance Engineering — Make Queries Efficient

Now imagine your university database has:

- 10,000 students.
- 5,000 courses.
- 100,000 enrollments.
- Millions of learning events.

A query that was fast with 10 documents may become slow with millions.

Why? 🤔

Because performance depends on data volume, query shape, indexing, hardware, cache and workload.

## 5.1 What Is Database Performance?

Performance describes how efficiently a database performs its operations.

Important metrics:

| Metric | Meaning |
|---|---|
| Latency | Time required for an operation |
| Throughput | Operations completed per unit time |
| CPU Usage | Processor consumption |
| Memory Usage | Memory consumption |
| Disk I/O | Storage read/write activity |
| Connection Count | Active and available connections |
| Query Efficiency | Work required to execute a query |
| Error Rate | Failed operations relative to total operations |

### Latency vs Throughput

Imagine a restaurant. 🍽️

- Latency = How long one customer waits for an order.
- Throughput = How many orders the restaurant completes per minute.

A restaurant can have low average waiting time but poor total capacity.

Similarly, database performance needs multiple metrics.

## 5.2 Percentiles Matter

Suppose 100 requests are completed.

Average latency is useful, but it may hide slow requests.

Common measurements:

- p50: Median latency.
- p95: 95% of observations are at or below this value.
- p99: 99% of observations are at or below this value.

Example with illustrative values:

| Metric | Illustrative latency |
|---|---:|
| p50 | 20 ms |
| p95 | 90 ms |
| p99 | 250 ms |

The p99 tells us that a small portion of requests is considerably slower.

🧠 Do not optimise only for average latency.

---

# 6. 🔍 Query Performance Analysis

MongoDB provides `explain()` to inspect query execution plans.

## 6.1 Inspect a Query

```javascript
db.students.find({
    email: "aman@example.test"
}).explain("executionStats")
```

Important fields:

| Field | Meaning |
|---|---|
| `nReturned` | Number of results |
| `totalDocsExamined` | Number of documents examined |
| `totalKeysExamined` | Number of index entries examined |
| `executionTimeMillis` | Reported execution time |

## 6.2 Understand COLLSCAN

`COLLSCAN` means collection scan.

MongoDB examines documents in the collection to find matching records.

```text
COLLECTION
    |
    v
DOCUMENT 1
    |
    v
DOCUMENT 2
    |
    v
DOCUMENT 3
    |
    v
DOCUMENT 4
    |
    v
MATCH FOUND
```

For a large collection, this can be expensive.

But remember:

**COLLSCAN is not automatically a bad execution plan.**

For a tiny collection or a query returning many documents, scanning the collection can be reasonable.

## 6.3 Understand IXSCAN

`IXSCAN` means index scan.

MongoDB uses an index to locate relevant entries.

```text
             INDEX
               |
         MATCHING KEY
               |
               v
          DOCUMENT ID
               |
               v
          ACTUAL RECORD
```

An index can reduce the amount of data examined.

## 6.4 Create a Useful Index

```javascript
db.students.createIndex({
    email: 1
})
```

Now run:

```javascript
db.students.find({
    email: "aman@example.test"
}).explain("executionStats")
```

Compare the execution plan before and after.

Do not assume performance improvement without measuring actual results.

## 6.5 Covered Queries

A covered query can be answered using index keys without fetching full documents.

Example:

```javascript
db.students.createIndex({
    email: 1,
    name: 1
})
```

Query:

```javascript
db.students.find(
    {
        email: "aman@example.test"
    },
    {
        _id: 0,
        email: 1,
        name: 1
    }
)
```

If the index and query conditions are suitable, MongoDB may satisfy this query from the index alone.

Verify using `explain()` rather than assuming coverage.

---

# 7. 🧠 Index Engineering — More Indexes Are Not Always Better

Imagine tumhare paas 20 indexes hain.

Every insert may require maintaining multiple index structures.

Consequences can include:

- More disk space.
- Higher memory consumption.
- Additional write work.
- More maintenance overhead.

Therefore, indexes should be designed around actual workload.

## Index Decision Process

```text
          APPLICATION QUERY
                  |
                  v
           FREQUENT QUERY?
                  |
                  v
           ANALYSE FILTER
                  |
                  v
          CHECK SORT PATTERN
                  |
                  v
          CHECK EXISTING INDEX
                  |
                  v
         CREATE OR MODIFY INDEX
                  |
                  v
          MEASURE WITH EXPLAIN
                  |
                  v
          KEEP OR RECONSIDER
```

## Useful Index Types

| Index | Typical Purpose |
|---|---|
| Single-field | One field |
| Compound | Multiple fields |
| Unique | Enforce uniqueness |
| Partial | Index matching subset |
| TTL | Expire eligible documents |
| Text | Text search |
| Geospatial | Location queries |
| Wildcard | Flexible field paths |
| Multikey | Array fields |
| Hashed | Hashed key access patterns |

🧠 Index selection should follow query patterns, not random experimentation.

---

# 8. 🏋️ Load Testing and Benchmarking

Now imagine 500 users access your application simultaneously.

Can your backend handle it?

We need load testing.

## 8.1 What Is Load Testing?

Load testing evaluates system behaviour under an expected workload.

Example:

```text
              1 USER
                 |
                 v
              10 USERS
                 |
                 v
              50 USERS
                 |
                 v
             100 USERS
                 |
                 v
             500 USERS
```

Observe:

- Request latency.
- Throughput.
- Error rate.
- Database connections.
- CPU and memory.
- Query execution behaviour.

## 8.2 Benchmarking with YCSB

YCSB stands for Yahoo! Cloud Serving Benchmark.

It is a workload generator used to evaluate database systems.

It provides different workload patterns.

Examples:

- Read-heavy workloads.
- Update-heavy workloads.
- Mixed read/write workloads.

Official project:

`https://github.com/brianfrankcooper/YCSB`

Do not compare databases using different hardware, datasets, configurations or workloads and then claim the result is a fair benchmark.

## 8.3 MongoDB Benchmarks

MongoDB also provides `mongostat` and other monitoring utilities.

For controlled performance experiments, record:

1. MongoDB version.
2. Hardware specifications.
3. Dataset size.
4. Index definitions.
5. Read/write ratio.
6. Concurrency level.
7. Warm-up procedure.
8. Test duration.
9. Latency percentiles.
10. Error rate.

Never invent benchmark results.

---

# 9. 💾 Database Backup — Protecting Data

Now imagine your database contains 2 lakh student records.

One day storage corruption occurs.

What happens if you have no backup?

💀 Data loss.

This is why backup engineering is essential.

## 9.1 What Is Backup?

Backup means creating a recoverable copy of data.

Purpose:

- Recover accidental deletion.
- Recover from corruption.
- Recover after infrastructure failure.
- Support disaster recovery.
- Preserve historical data.

## 9.2 Backup vs Replication

Very important difference:

| Backup | Replication |
|---|---|
| Recoverable copy | Multiple database members |
| Helps restore lost data | Helps availability and redundancy |
| Can preserve historical states | Usually reflects current changes |
| Used for recovery | Used for continuity and failover |

Replication does not replace backup.

If an accidental deletion replicates to all members, replication alone may not save the deleted data.

---

# 10. 📦 MongoDB Backup with mongodump

MongoDB Database Tools include `mongodump`.

It creates BSON backup data and metadata.

## 10.1 Full Database Backup

```bash
mongodump \
  --uri="mongodb://localhost:27017" \
  --db=university_db \
  --out=./backup
```

Example directory:

```text
backup/
   |
   +--- university_db/
           |
           +--- students.bson
           +--- students.metadata.json
           +--- courses.bson
           +--- courses.metadata.json
```

Exact contents depend on the selected database and collections.

## 10.2 Archive Backup

```bash
mongodump \
  --uri="mongodb://localhost:27017" \
  --db=university_db \
  --archive=university.archive
```

## 10.3 Compressed Archive

```bash
mongodump \
  --uri="mongodb://localhost:27017" \
  --db=university_db \
  --archive=university.archive.gz \
  --gzip
```

### Important Backup Considerations

- Database Tools must be installed.
- Use appropriate backup permissions.
- Protect backup files.
- Verify backup completion.
- Understand consistency requirements.
- Consider replica-set and sharded-cluster topology.
- Avoid exposing credentials in command history.

For production, prefer secure credential configuration such as a protected configuration file or supported credential mechanism instead of putting passwords directly into command-line arguments.

---

# 11. ♻️ Restore with mongorestore

Backup is only useful if recovery works.

`mongorestore` restores data produced by MongoDB dump tools.

## 11.1 Restore Directory

```bash
mongorestore \
  --uri="mongodb://localhost:27017" \
  --db=university_restore \
  ./backup/university_db
```

## 11.2 Restore Archive

```bash
mongorestore \
  --uri="mongodb://localhost:27017" \
  --archive=university.archive
```

## 11.3 Restore Compressed Archive

```bash
mongorestore \
  --uri="mongodb://localhost:27017" \
  --archive=university.archive.gz \
  --gzip
```

⚠️ Restore behaviour depends on selected options, existing data, namespaces and topology.

Do not blindly use destructive restore options on a production database.

## 11.4 Verify Restored Data

```javascript
use university_restore

show collections

db.students.countDocuments()

db.students.findOne()
```

Compare restored records and important indexes with the expected source.

A successful restore command alone does not prove business-level data correctness.

---

# 12. 🧯 Backup Strategy — RPO and RTO

Professional database engineers plan recovery before incidents occur.

Two important concepts:

## RPO — Recovery Point Objective

RPO answers:

**How much data loss can the organisation tolerate?**

Example:

If RPO is 15 minutes, the recovery strategy should aim to limit data loss to that acceptable window.

## RTO — Recovery Time Objective

RTO answers:

**How quickly must the service be restored?**

Example:

If RTO is 2 hours, the service should be recoverable within that target.

### Visualisation

```text
              FAILURE OCCURS
                    |
                    v
             LAST RECOVERABLE
                  POINT
                    |
                    v
             POSSIBLE DATA LOSS
                    |
                    v
             SERVICE RESTORED
```

- RPO concerns the recovery point.
- RTO concerns the recovery duration.

## Example Recovery Plan

| Item | Illustrative Target |
|---|---|
| RPO | 15 minutes |
| RTO | 2 hours |
| Backup frequency | Every 15 minutes or suitable continuous strategy |
| Backup retention | 30 days |
| Restore verification | Scheduled |
| Offsite copy | Required |

⚠️ These are hypothetical targets, not universal recommendations. Actual backup frequency and retention must follow workload, cost and business requirements.

---

# 13. 🛡️ Backup Security and Storage

A backup may contain the entire database.

Therefore, it must be protected like production data.

Important controls:

1. Encrypt backup storage where appropriate. 🔐
2. Restrict access. 👥
3. Use separate backup credentials. 🔑
4. Store copies separately from primary infrastructure. 🌍
5. Maintain retention policies. 📅
6. Monitor backup failures. 📊
7. Perform restore drills. 🧪
8. Protect encryption keys separately. 🛡️

## 3-2-1 Backup Principle

A common backup strategy is:

- 3 copies of data.
- 2 different storage media or systems.
- 1 copy offsite.

```text
              ORIGINAL DATA
                    |
             +------+------+
             |             |
             v             v
          BACKUP 1      BACKUP 2
             |             |
          LOCAL         OFFSITE
```

The exact strategy may differ based on infrastructure and recovery requirements.

---

# 14. 🔄 Replication — Keeping Multiple Database Members

Now imagine MongoDB server crashes.

Can another database server continue serving requests?

Replication helps build redundancy.

## 14.1 What Is Replication?

Replication maintains copies of data across multiple MongoDB members.

MongoDB replica sets use a primary-secondary architecture in common configurations.

```text
                 APPLICATION
                      |
                      v
                   PRIMARY
                      |
             Oplog Replication
                /         \
               v           v
           SECONDARY   SECONDARY
```

### Primary

- Accepts writes in the standard replica-set model.
- Records changes in the oplog.
- Replicates changes to other members.

### Secondary

- Replicates data from the primary.
- Can serve eligible reads depending on read preference and configuration.
- May become primary through an election.

## 14.2 What Is an Oplog?

Oplog means operations log.

It records data-changing operations that replica-set members use to replicate changes.

Conceptually:

```text
PRIMARY
   |
   v
OPLOG ENTRY
   |
   v
SECONDARY FETCHES CHANGES
   |
   v
SECONDARY APPLIES CHANGES
```

Replication lag can occur when secondary members fall behind the primary.

---

# 15. 🏗️ Configure a Local Replica Set

For learning purposes, we can configure a single-node replica set.

This is useful for transaction and replica-set experiments.

⚠️ A single-node replica set is not high availability because it has no independent failover member.

## 15.1 Start MongoDB with Replica Set Name

Example Linux command:

```bash
mongod \
  --dbpath /var/lib/mongodb-rs \
  --replSet rs0 \
  --bind_ip 127.0.0.1 \
  --port 27017
```

Ensure the data directory exists and permissions are correct.

## 15.2 Connect

```bash
mongosh
```

## 15.3 Initiate Replica Set

```javascript
rs.initiate()
```

## 15.4 Check Status

```javascript
rs.status()
```

Check replica-set configuration:

```javascript
rs.conf()
```

A single member should eventually become primary.

## 15.5 Production Replica Set

A production replica set typically uses multiple independent members distributed across suitable failure domains.

```text
              REPLICA SET
                   |
        +----------+----------+
        |          |          |
        v          v          v
      NODE 1     NODE 2     NODE 3
      PRIMARY   SECONDARY  SECONDARY
```

Independent members improve availability, subject to correct topology and operational design.

---

# 16. 🗳️ Elections and Failover

What happens if the primary becomes unavailable?

Replica-set members can hold an election.

An eligible secondary may become the new primary.

```text
             PRIMARY NODE
                  |
              FAILURE
                  |
                  v
             ELECTION
                  |
          +-------+-------+
          |               |
          v               v
       MEMBER A        MEMBER B
          |
          v
      NEW PRIMARY
```

Important concepts:

- Election.
- Member priority.
- Voting members.
- Majority.
- Heartbeats.
- Primary step-down.
- Replication lag.

⚠️ Failover is not instantaneous, and applications must handle temporary errors during elections.

Drivers with replica-set awareness can discover topology changes and reconnect according to their retry behaviour.

---

# 17. 🔐 Write Concern and Read Concern

Replication introduces important consistency decisions.

## 17.1 Write Concern

Write concern specifies the acknowledgement level required for a write operation.

Example:

```javascript
db.students.insertOne(
    {
        name: "Aman"
    },
    {
        writeConcern: {
            w: "majority"
        }
    }
)
```

`w: "majority"` requests acknowledgement from a majority of the replica-set voting members according to the applicable write concern rules.

## 17.2 Read Concern

Read concern controls the consistency and isolation guarantees for reads.

Example:

```javascript
db.students.find().readConcern("majority")
```

Read concern levels include:

- `local`
- `available`
- `majority`
- `linearizable`
- `snapshot`

Availability of specific levels depends on operation and deployment context.

### Write Concern vs Read Concern

| Write Concern | Read Concern |
|---|---|
| Controls write acknowledgement | Controls read visibility/consistency |
| Concerned with write durability acknowledgement | Concerned with read consistency guarantees |
| `w: "majority"` example | `majority` example |

🧠 Replication, write concern and read concern work together to define database behaviour.

---

# 18. 🌐 Sharding — Horizontal Scaling Awareness

Replication improves redundancy and availability.

Sharding distributes data across multiple shards.

This is a different concept.

## 18.1 What Is Sharding?

Sharding is horizontal partitioning of data across multiple database servers.

Imagine one server cannot efficiently handle the entire dataset.

Instead of storing all data on one server, divide data across multiple shards.

```text
                APPLICATION
                     |
                     v
                MONGOS ROUTER
                     |
          +----------+----------+
          |          |          |
          v          v          v
        SHARD 1    SHARD 2    SHARD 3
          |          |          |
       DATA A     DATA B     DATA C
```

Important components:

- Shard.
- `mongos` query router.
- Config servers.
- Shard key.
- Chunk or range distribution concepts.

## 18.2 Shard Key

Shard key determines how documents are distributed.

A poor shard key may cause:

- Uneven distribution.
- Hotspots.
- Targeting problems.
- Inefficient queries.

Shard-key design requires understanding actual workload and data distribution.

### Replication vs Sharding

| Replication | Sharding |
|---|---|
| Copies data across members | Partitions data across shards |
| Availability and redundancy | Horizontal scaling |
| Replica-set members hold replicated datasets | Shards hold different data partitions |
| Election-based failover | Distributed query routing |

---

# 19. 🚀 Application Deployment

Now database ko application deployment architecture mein place karte hain.

A working local application is not automatically production-ready.

Production deployment requires:

- Secure configuration.
- Database access control.
- Network restrictions.
- Environment variables.
- Health checks.
- Monitoring.
- Backup strategy.
- Recovery procedures.

## 19.1 Deployment Architecture

```text
                 INTERNET
                    |
                    v
               LOAD BALANCER
                    |
                    v
                BACKEND API
                    |
              SECURE NETWORK
                    |
                    v
             MONGODB REPLICA SET
                /          \
               v            v
           SECONDARY      SECONDARY
```

## 19.2 Environment Configuration

Development:

```text
MONGODB_URI=mongodb://localhost:27017/university_db
```

Production:

```text
MONGODB_URI=<secure-production-connection-string>
```

Never commit real production credentials into Git.

Use a secret manager or deployment platform's protected environment variables.

## 19.3 Production Configuration Checklist

- [ ] Authentication enabled.
- [ ] Least-privilege users created.
- [ ] TLS configured where required.
- [ ] Firewall and network access restricted.
- [ ] Backup schedule defined.
- [ ] Restore process verified.
- [ ] Logs available.
- [ ] Monitoring configured.
- [ ] Application health checks available.
- [ ] Database resource capacity reviewed.
- [ ] Deployment secrets protected.

---

# 20. 🩺 Health Checks and Graceful Shutdown

A backend must know whether the database is reachable.

## Python Health Check

```python
from pymongo.errors import PyMongoError

def database_health(client):
    try:
        client.admin.command("ping")

        return {
            "status": "healthy"
        }

    except PyMongoError:
        return {
            "status": "unavailable"
        }
```

A health endpoint should distinguish:

- Process alive.
- Application ready.
- Database available.

These are not always the same thing.

## Graceful Shutdown

When the application stops:

1. Stop accepting new requests.
2. Allow active requests to finish within a deadline.
3. Close database client resources.
4. Exit cleanly.

For example:

```python
client.close()
```

Don't close a shared database client after every request.

---

# 21. 🚨 Incident Response — When Production Breaks

Imagine a production alert arrives:

```text
DATABASE CONNECTION FAILURE
```

What should you do?

Not panic.

Not randomly restart every service.

Use a systematic response. 🧠

## 21.1 Incident Response Workflow

```text
              ALERT RECEIVED
                    |
                    v
             IDENTIFY IMPACT
                    |
                    v
             COLLECT EVIDENCE
                    |
                    v
             CHECK SERVER HEALTH
                    |
                    v
             FIND ROOT CAUSE
                    |
                    v
              APPLY FIX
                    |
                    v
            VERIFY RECOVERY
                    |
                    v
             WRITE POSTMORTEM
```

## 21.2 Common Incidents

| Incident | Possible Cause | Investigation |
|---|---|---|
| Database unavailable | Process crash | Service status and logs |
| Slow queries | Poor index or workload | Explain and metrics |
| High memory usage | Large working set or workload | Server statistics |
| Disk full | Data/log growth | Filesystem inspection |
| Authentication failure | Credential or authSource issue | User configuration |
| Replication lag | Network or overloaded secondary | Replica-set status |
| Backup failure | Permissions or storage issue | Backup logs |
| Connection exhaustion | Pool or workload issue | Connection metrics |

## 21.3 Root Cause Analysis

After an incident, identify why it happened.

Example:

**Incident:** Student API became unavailable.

Investigation:

1. API logs show database connection failures.
2. Database process is running.
3. Disk usage is at capacity.
4. MongoDB cannot perform required writes.
5. Storage capacity was not monitored adequately.

Root cause may be insufficient storage monitoring and capacity planning.

A proper postmortem should include:

- Impact.
- Timeline.
- Detection method.
- Root cause.
- Contributing factors.
- Resolution.
- Preventive actions.

Avoid blaming individuals.

The goal is improving system reliability. 🛡️

---

# 22. 🧪 Complete Practical Capstone — MongoDB Production Readiness Lab

Now we combine everything.

## Project: DHritii Learning Database Reliability Platform

### Part A — Database Implementation

Create:

- `students`
- `courses`
- `enrollments`
- `progress`

### Part B — Application Integration

Build:

- Student registration API.
- Student retrieval API.
- Course enrolment API.
- Learning progress API.

### Part C — Testing

Implement:

- Unit tests.
- Integration tests.
- Duplicate-key tests.
- Validation tests.
- Database failure tests.

### Part D — Performance

Measure:

- Query latency.
- p50.
- p95.
- p99.
- Throughput.
- Error rate.
- Index usage.

### Part E — Backup

Create a backup:

```bash
mongodump \
  --db=university_db \
  --out=./backup
```

### Part F — Restore

Restore to an isolated database:

```bash
mongorestore \
  --db=university_restore \
  ./backup/university_db
```

Verify:

- Collections.
- Document counts.
- Important indexes.
- Sample documents.

### Part G — Replication

Set up a local replica-set laboratory.

Verify:

- Replica-set initiation.
- Primary state.
- Member status.
- Replication behaviour.
- Transaction support.

### Part H — Deployment Readiness

Document:

- Database URI management.
- User roles.
- TLS/network design.
- Backup schedule.
- Recovery objectives.
- Monitoring.
- Incident runbooks.

---

# 23. 🎓 AKTU Examination Preparation

## Short Answer Questions

**Q1. What is database testing?**

Database testing verifies that database operations, data integrity, application interactions and performance behave according to requirements.

**Q2. What is `mongodump`?**

`mongodump` is a MongoDB Database Tool used to create BSON-based database backups.

**Q3. What is `mongorestore`?**

`mongorestore` restores data produced by MongoDB dump tools.

**Q4. Define replication.**

Replication maintains copies of data across multiple database members to improve redundancy and availability.

**Q5. What is a replica set?**

A replica set is a group of MongoDB instances that maintain the same dataset through replication and participate in elections.

**Q6. What is sharding?**

Sharding distributes data across multiple database servers to support horizontal scaling.

**Q7. What is RPO?**

Recovery Point Objective specifies the acceptable amount of data loss measured in time.

**Q8. What is RTO?**

Recovery Time Objective specifies the target duration for restoring a service after failure.

## Long Answer Questions

1. Explain MongoDB database testing and its different types.
2. Explain MongoDB query performance optimisation.
3. Describe backup and restore operations using `mongodump` and `mongorestore`.
4. Explain MongoDB replica-set architecture.
5. Differentiate replication and sharding.
6. Explain write concern and read concern.
7. Discuss RPO and RTO with examples.
8. Explain production deployment and incident response.

## GATE-Style Questions

**Question 1:** Which MongoDB tool creates database backups?

A. `mongosh`  
B. `mongodump`  
C. `mongostat`  
D. `mongotop`

**Answer:** B — `mongodump`.

**Question 2:** Which architecture provides replicated copies of MongoDB data?

A. Single collection  
B. Replica set  
C. Single index  
D. Aggregation pipeline

**Answer:** B — Replica set.

**Question 3:** Which concept describes the acceptable time-based amount of data loss?

A. RTO  
B. RPO  
C. TTL  
D. Throughput

**Answer:** B — RPO.

**Question 4:** Which architecture distributes data across multiple shards?

A. Replication  
B. Indexing  
C. Sharding  
D. Projection

**Answer:** C — Sharding.

---

# 24. 🧠 Brain Training — Production Engineering Challenges

Try solving these scenarios independently. 😎

### Challenge 01 — Accidental Deletion

An administrator accidentally deletes important student records.

Questions:

- Can replication alone recover them?
- Which backup should be selected?
- How will you verify restored data?

### Challenge 02 — Slow Application

The API is taking 3 seconds to return student records.

Investigate:

- Query plan.
- Indexes.
- Network latency.
- Application processing.
- Connection pool.
- Dataset size.

### Challenge 03 — Database Failure

The primary replica-set member becomes unavailable.

Explain:

- What happens to elections?
- Can an eligible secondary become primary?
- How should the application handle temporary errors?

### Challenge 04 — Backup Corruption

A scheduled backup completed but cannot be restored.

What was missing from the operational strategy?

**Expected direction:** Restore verification and recovery testing.

### Challenge 05 — High Database Load

The application experiences a sudden increase in concurrent requests.

What should you inspect?

- Connection usage.
- CPU.
- Memory.
- Throughput.
- Query latency.
- Slow operations.
- Replication lag.

### Challenge 06 — Deployment Security

Your production connection URI is committed to a public repository.

What actions should you take?

**Expected direction:**

1. Revoke or rotate exposed credentials.
2. Audit access.
3. Replace the secret in deployment configuration.
4. Inspect logs for suspicious activity.
5. Remove the exposed secret from repository history where appropriate.
6. Add secret scanning and prevention controls.

---

# 25. 🏆 MongoDB L2 — Final Mastery Checklist

You should now independently be able to:

### Environment and Administration

- [ ] Install and configure MongoDB.
- [ ] Manage MongoDB server processes.
- [ ] Create databases and collections.
- [ ] Manage users and roles.
- [ ] Configure authentication and authorisation.
- [ ] Understand TLS and network security.

### Data Engineering

- [ ] Implement BSON documents.
- [ ] Select suitable data types.
- [ ] Implement schema validation.
- [ ] Design embedding and referencing.
- [ ] Create indexes.
- [ ] Implement CRUD operations.
- [ ] Build aggregation pipelines.

### Application Engineering

- [ ] Integrate Python with MongoDB.
- [ ] Integrate Node.js with MongoDB.
- [ ] Build a FastAPI backend.
- [ ] Manage database connections.
- [ ] Implement transactions.
- [ ] Handle database exceptions.

### Reliability Engineering

- [ ] Write unit and integration tests.
- [ ] Analyse query execution plans.
- [ ] Measure application performance.
- [ ] Create database backups.
- [ ] Restore backups.
- [ ] Understand replica sets.
- [ ] Understand replication and sharding.
- [ ] Configure production environments.
- [ ] Design incident response procedures.

**Evidence of completion:** A working application, automated test results, benchmark records, backup files, successful restore verification and a documented deployment design. 📘

---

# 26. 🎉 MongoDB L2 — LEVEL COMPLETE!

Bhai, we have reached the end of MongoDB L2. 🥹🔥

Look at the journey:

```text
          MONGODB L2 — IMPLEMENT
                    |
          +---------+---------+
          |         |         |
          v         v         v
        MODULE 01 MODULE 02 MODULE 03
        SETUP     SECURITY  DATA MODEL
          |         |         |
          +---------+---------+
                    |
                    v
                 MODULE 04
             CRUD + AGGREGATION
             APPLICATION + TXNS
                    |
                    v
                 MODULE 05
             TESTING + PERFORMANCE
             BACKUP + RECOVERY
             REPLICATION + DEPLOY
                    |
                    v
             L2 LEARNING COMPLETE
```

## What You Have Learned

You have covered:

- MongoDB environment setup.
- Server administration.
- User and role management.
- Security engineering.
- Database and collection implementation.
- BSON and document modelling.
- Schema validation.
- Indexing.
- CRUD.
- Aggregation.
- Python and Node.js integration.
- Transactions.
- Testing.
- Performance.
- Backup and restore.
- Replica sets.
- Sharding fundamentals.
- Deployment.
- Incident response.

But remember:

**Completing learning material is not the same as proving practical mastery.**

Your next goal is to implement these concepts, run the labs, break things safely, debug them and document the results. 🧠

---

# 27. 🚀 Knowledge Bridge — MongoDB L3

Now we move from implementation to deeper engineering.

L2 taught us how to build MongoDB-backed applications.

L3 will teach us how to understand internal behaviour, diagnose complex problems and engineer performance and reliability.

## MongoDB L3 — Engineer

### Five Modules

1. MongoDB Internals, Storage Engine and Execution Diagnostics.
2. Advanced Query Performance, Index Engineering and Optimisation Diagnostics.
3. Transactions, Concurrency and Locking Failure Engineering.
4. Replication, Sharding and Distributed Database Diagnostics.
5. Production Troubleshooting, Root-Cause Analysis and Engineering Capstone.

### The Next Level

```text
L1 — UNDERSTAND
      |
      v
L2 — IMPLEMENT
      |
      v
L3 — ENGINEER
      |
      v
L4 — EVALUATE
      |
      v
L5 — OPERATE
      |
      v
L6 — INNOVATE
```

😎 **Final thought:** A developer builds an application that works. An engineer investigates why it becomes slow, how it fails, how it recovers and how it can become more reliable.

**Ab MongoDB ko sirf use nahi karna — uske behaviour ko deeply understand aur engineer karna hai!** 🥹🔥
