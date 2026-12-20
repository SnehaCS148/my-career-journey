# 🛡️ MongoDB L2 — Module 02
## Server Administration, Users, Security and Operational Management 🔐

> 🎯 **Mission:** MongoDB server ko sirf run karna nahi, balki securely administer, monitor, troubleshoot aur operate karna seekhna. 🚀

---

# 1. 🧠 First Understand: Database Administration Actually Means What?

Imagine karo tum ek college ke computer lab ke administrator ho. 🏫

Lab mein:
- Computers hain. 💻
- Students ke accounts hain. 👨‍🎓
- Teachers ke accounts hain. 👩‍🏫
- Different users ko different permissions chahiye. 🔑
- Kuch computers monitor karne hain. 📊
- Agar system crash ho jaaye toh recovery karni hai. 🚑

MongoDB administration bhi kuch aisa hi hai. 😎

Database administrator (DBA) ka kaam sirf database create karna nahi hota. 🧠

Uska responsibility hota hai:

1. Server ko start, stop aur configure karna. ⚙️
2. Databases aur collections manage karna. 🗂️
3. Users aur permissions manage karna. 👥
4. Network security maintain karna. 🛡️
5. Server health monitor karna. 📊
6. Errors aur failures troubleshoot karna. 🔍
7. Data aur infrastructure ko protect karna. 🔐

## 1.1 MongoDB Administration Architecture

```text
                  DATABASE ADMINISTRATOR
                           |
             +-------------+-------------+
             |             |             |
          SERVER         SECURITY      MONITORING
          ADMIN            |             |
             |          USERS &       SERVER STATUS
          mongod          ROLES          LOGS
             |             |             |
             +-------------+-------------+
                           |
                     MONGODB SERVER
                           |
             +-------------+-------------+
             |             |             |
          DATABASES     COLLECTIONS    STORAGE
             |             |             |
          DOCUMENTS     INDEXES       WIREDTIGER
```

🧠 **Remember:** Administration = Server + Data + Security + Monitoring + Reliability.

---

# 2. ⚙️ MongoDB Server Administration

## 2.1 What is `mongod`?

MongoDB ecosystem mein sabse important component hai:

```text
mongod
```

`mongod` MongoDB database server process hai. 🧠

Ye actual work perform karta hai:

- Client connections accept karta hai.
- Queries process karta hai.
- Documents read/write karta hai.
- Transactions manage karta hai.
- Storage engine ke saath interact karta hai.
- Data files maintain karta hai.

### Understand the difference

| Component | Responsibility |
|---|---|
| `mongod` | Database server process |
| `mongosh` | Interactive MongoDB shell |
| MongoDB Compass | Graphical database interface |
| MongoDB Database Tools | Backup, restore and import/export utilities |
| MongoDB Driver | Application-to-database communication |

😎 `mongosh` se tum database ko commands dete ho, lekin actual database server `mongod` hota hai.

## 2.2 Server Process vs Operating System Service

Do ways se MongoDB server run ho sakta hai. ⚙️

### Method A: Manually start the server

```bash
mongod --dbpath /var/lib/mongodb
```

Yahan:

- `mongod` starts the server.
- `--dbpath` specifies the database storage directory.
- Database files are stored in the specified directory.

⚠️ Directory exist honi chahiye aur MongoDB process ke paas required permissions honi chahiye.

### Method B: Start as an operating system service

Linux with systemd:

```bash
sudo systemctl start mongod
```

Check status:

```bash
sudo systemctl status mongod
```

Stop:

```bash
sudo systemctl stop mongod
```

Restart:

```bash
sudo systemctl restart mongod
```

Enable automatic startup:

```bash
sudo systemctl enable mongod
```

Check whether the service is enabled:

```bash
systemctl is-enabled mongod
```

### Why do we need services?

Imagine tumhara laptop restart hota hai. 🔄

Agar MongoDB manually run ho raha tha, toh process automatically restart nahi hoga.

Service manager MongoDB ko system startup par automatically launch kar sakta hai.

```text
                 COMPUTER START
                       |
                       v
                SYSTEMD STARTS
                       |
                       v
                 MONGOD SERVICE
                       |
                       v
                DATABASE AVAILABLE
```

🧠 **Important:** Service name and installation paths can vary by operating system and package.

Windows installations commonly register MongoDB as a Windows service. Service management can be performed through Windows Services or PowerShell.

macOS installation methods may use Homebrew services or another service manager.

---

# 3. 🔍 Inspecting the MongoDB Server

Ab maan lo MongoDB running hai. 🟢

Question: Kaise pata chalega ki server healthy hai?

Database administrator ko server se information collect karni hoti hai.

## 3.1 Connect to MongoDB

```bash
mongosh
```

Check connection:

```javascript
db.adminCommand({ ping: 1 })
```

Expected successful response:

```javascript
{ ok: 1 }
```

Meaning: MongoDB ne ping command successfully execute kar di. ✅

## 3.2 Server Information

```javascript
db.version()
```

Server version check karta hai.

```javascript
db.getName()
```

Current database ka naam return karta hai.

```javascript
db.adminCommand({ buildInfo: 1 })
```

Build and version information inspect karta hai.

## 3.3 Server Status

```javascript
db.serverStatus()
```

Ye important administrative command hai. 🔥

Server ke internal operational metrics return karta hai.

Isme information mil sakti hai:

- Connections.
- Memory.
- Network.
- Operations.
- WiredTiger.
- Storage.
- Replication.
- Locks and metrics.

Output kaafi large ho sakta hai. 😅

Specific information inspect kar sakte ho:

```javascript
const status = db.serverStatus();

status.connections
```

```javascript
status.network
```

```javascript
status.opcounters
```

🧠 **Important:** `serverStatus` ki output structure MongoDB version aur deployment ke according vary kar sakti hai.

## 3.4 Database Statistics

```javascript
db.stats()
```

Current database ke statistics deta hai.

Example information:

- Collections count.
- Objects count.
- Data size.
- Storage size.
- Index count.
- Index size.

Specific collection:

```javascript
db.students.stats()
```

### Visualise the difference

```text
db.serverStatus()
       |
       +---- Entire MongoDB server health

db.stats()
       |
       +---- Current database statistics

db.students.stats()
       |
       +---- Students collection statistics
```

🎯 Server, database aur collection teen different administrative scopes hain.

---

# 4. 🗂️ Database and Collection Administration

Ab practical administration karte hain. 🛠️

## 4.1 List Databases

```javascript
show dbs
```

Ya:

```javascript
db.adminCommand({ listDatabases: 1 })
```

## 4.2 Switch Database

```javascript
use dhritii_learning
```

⚠️ Ek important concept:

`use dhritii_learning` execute karne se database context switch hota hai.

Database necessarily disk par immediately create nahi hota.

Database usually tab visible hota hai jab usme data persist hota hai ya collection create ki jaati hai.

## 4.3 Create Collection

```javascript
db.createCollection("students")
```

Verify:

```javascript
show collections
```

## 4.4 Insert a Document

```javascript
db.students.insertOne({
    name: "Aman",
    branch: "CSE",
    semester: 3
})
```

Ab database mein persisted data available hai. ✅

## 4.5 Drop Collection

```javascript
db.students.drop()
```

Ye collection aur uska data remove kar deta hai. ⚠️

## 4.6 Drop Database

```javascript
db.dropDatabase()
```

Ye current database drop kar sakta hai. 🚨

**Production safety rule:**

Destructive commands execute karne se pehle:

1. Current database verify karo.
2. Correct environment verify karo.
3. Backup status verify karo.
4. Operation ka scope verify karo.
5. Approval process follow karo, if required.

😅 Production mein ek wrong `dropDatabase()` aur tumhara weekend officially khatam!

---

# 5. 🔐 Authentication vs Authorization

Ye module ka sabse important security concept hai. 🛡️

Dono terms similar lagti hain, lekin meaning different hai.

## 5.1 Authentication

Authentication answers:

**"Who are you?"**

Example:

College security gate par guard tumhara identity card check karta hai. 🪪

Agar identity valid hai, toh tum authenticated ho.

MongoDB mein authentication verify karta hai ki user ka identity credential valid hai.

Examples:

- Username and password.
- SCRAM authentication.
- X.509 certificates.
- Enterprise or managed deployment integrations such as LDAP, Kerberos or OIDC, where supported.

## 5.2 Authorization

Authorization answers:

**"What are you allowed to do?"**

Example:

College mein:

- Student classroom enter kar sakta hai.
- Teacher attendance update kar sakta hai.
- Administrator student records manage kar sakta hai.

Sabki identity valid hai, lekin permissions different hain. 🧠

MongoDB mein authorization decide karta hai ki authenticated user kaunse operations perform kar sakta hai.

### Authentication vs Authorization

| Authentication | Authorization |
|---|---|
| Identity verify karta hai | Permissions verify karta hai |
| Who are you? | What can you do? |
| Credentials | Roles and privileges |
| Login process | Access control |

```text
               USER CONNECTS
                      |
                      v
                AUTHENTICATION
                      |
              Identity Verified?
                 /        \
               NO          YES
               |            |
             DENY           v
                      AUTHORIZATION
                            |
                    Permission Check
                            |
                      /           \
                    DENY          ALLOW
                     |              |
                  BLOCK          EXECUTE
```

🔥 Authentication successful hone ka matlab ye nahi ki user har command execute kar sakta hai.

---

# 6. 👥 MongoDB Users

MongoDB users database ke andar identities represent karte hain.

User ke saath roles attach kiye jaate hain.

## 6.1 Create an Administrative User

Fresh self-managed MongoDB deployment mein localhost exception available ho sakta hai.

Ye special mechanism tab help karta hai jab deployment mein abhi koi user ya role configured nahi hai aur first administrator localhost se connect karke create kiya ja raha hai.

First user create karne ke liye:

```javascript
use admin

db.createUser({
    user: "db_admin",
    pwd: passwordPrompt(),
    roles: [
        { role: "root", db: "admin" }
    ]
})
```

`passwordPrompt()` supported `mongosh` versions mein password interactively request karta hai.

Isse password ko command history mein directly type karne ki zaroorat nahi padti.

⚠️ `root` highly privileged role hai.

Is account ko normal application ke andar use nahi karna chahiye.

## 6.2 Enable Authorization

Configuration file mein:

```yaml
security:
  authorization: enabled
```

MongoDB restart karo:

```bash
sudo systemctl restart mongod
```

Ab MongoDB users aur their permissions enforce karega.

⚠️ First administrator create karne ka sequence carefully follow karo. Existing users, roles aur connection location ke according localhost exception available nahi ho sakta.

## 6.3 Create an Application User

Ab application ke liye separate user create karte hain.

```javascript
use dhritii_learning

db.createUser({
    user: "dhritii_app",
    pwd: passwordPrompt(),
    roles: [
        {
            role: "readWrite",
            db: "dhritii_learning"
        }
    ]
})
```

Ab `dhritii_app` ko `dhritii_learning` database par `readWrite` role assign hai.

Ye user automatically `admin` database ka administrator nahi ban jaata.

## 6.4 List Users

```javascript
db.getUsers()
```

Specific user inspect karne ke liye:

```javascript
db.getUser("dhritii_app")
```

Update user:

```javascript
db.updateUser("dhritii_app", {
    roles: [
        {
            role: "read",
            db: "dhritii_learning"
        }
    ]
})
```

Drop user:

```javascript
db.dropUser("dhritii_app")
```

⚠️ User-management commands require sufficient privileges.

---

# 7. 🧩 Role-Based Access Control (RBAC)

RBAC ka full form hai:

**Role-Based Access Control.**

Iska meaning hai users ko individual permissions manually assign karne ke bajay roles assign karna.

## 7.1 Why Roles?

Imagine 100 employees hain. 🏢

Agar har employee ko individually 20 permissions assign karoge, toh management complicated ho jaayega.

Instead:

```text
             ORGANISATION
                  |
          +-------+-------+
          |       |       |
        ADMIN  DEVELOPER MONITOR
          |       |       |
       Full     App     Read-only
       Admin   Access   Monitoring
```

MongoDB mein bhi roles isi problem ko solve karte hain.

## 7.2 Important Built-in Roles

| Role | Purpose |
|---|---|
| `read` | Database data read |
| `readWrite` | Read and write data |
| `dbAdmin` | Database administration tasks |
| `userAdmin` | User and role administration |
| `clusterMonitor` | Monitoring cluster/server |
| `readAnyDatabase` | Read across databases, subject to role scope and restrictions |
| `root` | Highly privileged administrative access |
| `backup` | Backup-related privileges |

Role privileges deployment and version ke according additional restrictions rakh sakte hain.

## 7.3 Database-Scoped Roles

Example:

```javascript
use dhritii_learning

db.createUser({
    user: "learning_reader",
    pwd: passwordPrompt(),
    roles: [
        {
            role: "read",
            db: "dhritii_learning"
        }
    ]
})
```

User ko `dhritii_learning` database ke liye read role diya gaya hai.

## 7.4 Grant Roles

```javascript
use dhritii_learning

db.grantRolesToUser(
    "dhritii_app",
    [
        {
            role: "dbAdmin",
            db: "dhritii_learning"
        }
    ]
)
```

## 7.5 Revoke Roles

```javascript
db.revokeRolesFromUser(
    "dhritii_app",
    [
        {
            role: "dbAdmin",
            db: "dhritii_learning"
        }
    ]
)
```

## 7.6 Create a Custom Role

Kabhi-kabhi built-in roles application requirements ke liye sufficient nahi hote.

Tab custom role create kar sakte hain.

Example:

```javascript
use dhritii_learning

db.createRole({
    role: "studentReportReader",
    privileges: [
        {
            resource: {
                db: "dhritii_learning",
                collection: "reports"
            },
            actions: [
                "find"
            ]
        }
    ],
    roles: []
})
```

Is role ko user assign karne ke liye:

```javascript
db.grantRolesToUser(
    "learning_reader",
    [
        {
            role: "studentReportReader",
            db: "dhritii_learning"
        }
    ]
)
```

Ab role specifically `reports` collection par `find` action allow karta hai.

🧠 MongoDB privileges resources aur actions ke through define hote hain.

- Resource: Kis database ya collection par permission apply hogi?
- Action: User kya operation kar sakta hai?

## 7.7 Least Privilege Principle

Ye professional security ka fundamental rule hai. 🔐

**User ko sirf utni permission do jitni uske kaam ke liye required hai.**

Example:

| Account | Appropriate Access |
|---|---|
| Database administrator | Administrative access |
| Application backend | Required application DB read/write |
| Report service | Required report data read |
| Monitoring account | Monitoring permissions |
| Backup process | Required backup privileges |

🚫 Har user ko `root` dena security engineering nahi, security disaster hai.

---

# 8. 🌐 MongoDB Network Security

Ab maan lo MongoDB server correctly configured hai.

Lekin ek major question:

**Kaun server tak pahunch sakta hai?**

MongoDB network configuration yahan important hoti hai.

## 8.1 MongoDB Port

Default MongoDB server port:

```text
27017
```

MongoDB generally TCP connections accept karta hai.

## 8.2 Bind IP

Configuration:

```yaml
net:
  port: 27017
  bindIp: 127.0.0.1
```

Meaning:

MongoDB localhost interface par listen karega.

Local application aur local shell connect kar sakte hain.

### What happens with 0.0.0.0?

```yaml
net:
  bindIp: 0.0.0.0
```

Iska meaning hai server all available IPv4 interfaces par bind karega.

⚠️ Isse server automatically secure ya publicly reachable nahi ho jaata, lekin network exposure ka scope significantly increase ho sakta hai.

Never expose a database publicly without proper:

- Authentication.
- Authorization.
- Firewall restrictions.
- TLS.
- Private networking where appropriate.
- Monitoring.

## 8.3 Network Security Architecture

```text
             INTERNET
                 |
             FIREWALL
                 |
          PRIVATE NETWORK
                 |
           BACKEND SERVER
                 |
          AUTHENTICATED URI
                 |
           MONGODB SERVER
                 |
           ACCESS CONTROL
                 |
             DATABASE
```

🧠 Production application mein frontend ko directly database credentials dena generally incorrect architecture hai.

Backend application database connection manage karegi.

---

# 9. 🔒 TLS and Secure Communication

Authentication credentials verify karta hai.

Lekin network ke through communication ko protect kaun karta hai?

TLS. 🔐

TLS stands for Transport Layer Security.

TLS network communication ko encrypt aur authenticate karne mein help karta hai.

## 9.1 Without TLS

```text
APPLICATION -------- NETWORK -------- DATABASE
                Unprotected channel
```

## 9.2 With TLS

```text
APPLICATION ===== ENCRYPTED TLS ===== DATABASE
```

TLS configuration modern MongoDB versions mein `net.tls` ke through define hoti hai.

Illustrative configuration:

```yaml
net:
  tls:
    mode: requireTLS
    certificateKeyFile: /path/to/server.pem
    CAFile: /path/to/ca.pem
```

⚠️ Ye example tabhi work karega jab valid certificate files, correct permissions aur matching client TLS configuration available ho.

Production mein `requireTLS` enable karne se pehle clients ko TLS-ready karna zaroori hai.

### TLS vs Encryption at Rest

| TLS | Encryption at Rest |
|---|---|
| Network communication protect karta hai | Stored data protect karta hai |
| Data travelling | Data stored on disk |
| Transport security | Storage security |

MongoDB deployment edition, platform aur configuration ke according encryption-at-rest options differ kar sakte hain.

---

# 10. 🔑 Credential and Secret Management

Application ko database se connect karne ke liye credentials chahiye.

Example connection URI:

```text
mongodb://dhritii_app:YOUR_PASSWORD@localhost:27017/dhritii_learning?authSource=dhritii_learning
```

Yahan:

- `dhritii_app`: username.
- `YOUR_PASSWORD`: credential placeholder.
- `localhost`: server address.
- `27017`: port.
- `dhritii_learning`: target database.
- `authSource`: database where the user is authenticated.

🧠 Authentication database aur role-access database different ho sakte hain.

For example, admin database mein created user ko application database par role diya ja sakta hai. Aise case mein `authSource=admin` ho sakta hai.

## 10.1 Never Hardcode Credentials

Bad practice:

```python
client = MongoClient(
    "mongodb://admin:realpassword123@localhost:27017"
)
```

Better practice:

```python
import os
from pymongo import MongoClient

mongo_uri = os.environ["MONGODB_URI"]

client = MongoClient(mongo_uri)
```

Environment variable example:

```text
MONGODB_URI=mongodb://dhritii_app:YOUR_PASSWORD@localhost:27017/dhritii_learning?authSource=dhritii_learning
```

`.env` files use kar rahe ho toh:

- `.env` ko Git mein commit mat karo.
- `.gitignore` mein include karo.
- Real credentials logs mein print mat karo.
- Password rotation plan rakho.
- Production mein proper secret manager use karo.

⚠️ URI mein special characters wale passwords percent-encode karne pad sakte hain.

---

# 11. 📊 MongoDB Operational Monitoring

Ab hum administrator ki tarah server observe karenge. 🔍

## 11.1 Connections

```javascript
db.serverStatus().connections
```

Connections ke metrics inspect kar sakte hain.

Important fields may include:

- Current connections.
- Available connections.
- Total created connections.

High connection count automatically problem prove nahi karta.

Context, limits, workload aur trends analyse karne padte hain.

## 11.2 Operation Counters

```javascript
db.serverStatus().opcounters
```

Operations ke counters inspect kar sakte hain.

Examples:

- Insert.
- Query.
- Update.
- Delete.
- GetMore.
- Command.

## 11.3 Current Operations

```javascript
db.currentOp()
```

Running operations inspect karne mein help karta hai.

Administrative privileges required ho sakte hain.

## 11.4 Collection Statistics

```javascript
db.students.stats()
```

Collection storage aur index statistics inspect karo.

## 11.5 MongoDB Tools

MongoDB Database Tools package mein useful monitoring utilities mil sakti hain.

### mongostat

```bash
mongostat
```

Server-level operational activity observe karne ke liye.

### mongotop

```bash
mongotop
```

Collections ke read/write activity time ko observe karne ke liye.

⚠️ Ye tools har installation mein automatically available nahi hote. Database Tools separately install karne pad sakte hain.

`mongotop` query profiler ka replacement nahi hai.

## 11.6 Logs

Logs server behaviour samajhne ka important source hain.

Common log categories:

- Startup.
- Shutdown.
- Authentication failures.
- Network connections.
- Query-related events.
- Warnings.
- Errors.
- Storage activity.

Configuration example:

```yaml
systemLog:
  destination: file
  path: /var/log/mongodb/mongod.log
  logAppend: true
```

Actual log path installation ke according change ho sakta hai.

Linux service installation mein:

```bash
sudo journalctl -u mongod
```

Recent entries:

```bash
sudo journalctl -u mongod -n 100
```

Follow logs:

```bash
sudo journalctl -u mongod -f
```

---

# 12. 🚨 Troubleshooting MongoDB Administration

Professional engineer ki identity commands yaad rakhne se nahi, problems solve karne se banti hai. 🧠

## Problem 1: MongoDB server start nahi ho raha

Possible causes:

- Invalid configuration.
- Incorrect YAML indentation.
- Permission issue.
- Port conflict.
- Invalid storage path.
- Disk space exhausted.

Diagnostic:

```bash
sudo systemctl status mongod
```

Logs:

```bash
sudo journalctl -u mongod -n 100
```

## Problem 2: Port already in use

Linux:

```bash
sudo ss -ltnp | grep 27017
```

Isse port listener inspect kar sakte ho.

🚫 Existing MongoDB process ko blindly kill mat karo.

Pehle identify karo ki process kya hai aur kis purpose se running hai.

## Problem 3: Authentication Failed

Possible causes:

- Wrong username.
- Wrong password.
- Wrong `authSource`.
- Incorrect authentication mechanism.
- User not created.
- Account configuration issue.

Example:

```bash
mongosh \
  "mongodb://localhost:27017/dhritii_learning?authSource=dhritii_learning" \
  --username dhritii_app \
  --password
```

Password prompt use karo instead of command mein real password type karne ke.

## Problem 4: Not Authorized

Authentication successful ho sakti hai, lekin requested operation ke liye permission insufficient hai.

Example:

```text
not authorized on dhritii_learning to execute command
```

Diagnosis:

1. Current user identify karo.
2. User roles inspect karo.
3. Database scope verify karo.
4. Required action identify karo.
5. Minimum required permission grant karo.

🚫 Fix ke naam par `root` assign mat kar dena.

## Problem 5: TLS Handshake Error

Possible causes:

- Invalid certificate.
- Expired certificate.
- Wrong CA.
- Hostname mismatch.
- Client/server TLS configuration mismatch.

Security disable karna permanent fix nahi hai.

Certificate chain aur client configuration investigate karo.

---

# 13. 🧪 Practical Laboratory — Become a MongoDB Administrator

Ab theory ko practical engineering mein convert karte hain. 🔥

## Lab 01 — Server Inspection

MongoDB shell open karo:

```bash
mongosh
```

Execute:

```javascript
db.adminCommand({ ping: 1 })

db.version()

db.serverStatus()

db.stats()
```

Observe:

- Server health.
- Version.
- Connection information.
- Database statistics.

## Lab 02 — Database Administration

```javascript
use dhritii_learning

db.createCollection("students")

db.students.insertOne({
    name: "Student One",
    branch: "CSE",
    semester: 3
})

show collections
```

Verify:

```javascript
db.students.find()
```

## Lab 03 — Create a Read-Only User

First ensure you are connected as an administrator.

```javascript
use dhritii_learning

db.createUser({
    user: "report_reader",
    pwd: passwordPrompt(),
    roles: [
        {
            role: "read",
            db: "dhritii_learning"
        }
    ]
})
```

Reconnect using the read-only account.

Test:

```javascript
db.students.find()
```

Then try:

```javascript
db.students.insertOne({
    name: "Test Student"
})
```

Expected result: The write operation should be denied if the account has only the intended read permissions. ✅

## Lab 04 — Create a Custom Role

```javascript
use dhritii_learning

db.createRole({
    role: "studentCollectionReader",
    privileges: [
        {
            resource: {
                db: "dhritii_learning",
                collection: "students"
            },
            actions: ["find"]
        }
    ],
    roles: []
})
```

Assign it to a test user.

Verify permitted and denied operations.

## Lab 05 — Monitoring

```javascript
db.serverStatus().connections

db.serverStatus().opcounters

db.students.stats()
```

Write down observations in your engineering notebook.

Do not invent measurements. Record the actual values from your own environment.

## Lab 06 — Network Inspection

Inspect your MongoDB configuration.

Identify:

- Port.
- Bind IP.
- TLS mode.
- Authorization status.
- Log destination.
- Database storage path.

Never publish your real connection URI, passwords, certificates or private network details.

---

# 14. 🏗️ DHritii Companion OS — Real Engineering Case Study

Now let's connect MongoDB administration to a real application architecture. 🚀

Imagine DHritii has:

- Learning modules.
- Courses.
- Lessons.
- Student progress.
- Learning analytics.
- Reports.

We should not give every component administrative access.

## Proposed Access Architecture

```text
                 DHritii Companion OS
                          |
                      BACKEND API
                          |
                 MONGODB CONNECTION
                          |
                 AUTHENTICATED USER
                          |
              +-----------+-----------+
              |           |           |
           APP USER   REPORT USER  MONITOR USER
              |           |           |
           READ/WRITE     READ      MONITORING
              |           |           |
              +-----------+-----------+
                          |
                   MONGODB SERVER
                          |
                   DHritii Database
```

## Suggested account design

| Account | Purpose | Access |
|---|---|---|
| `dhritii_admin` | Database administration | Administrative |
| `dhritii_app` | Backend application | Required application read/write |
| `dhritii_report` | Reporting service | Read-only where sufficient |
| `dhritii_monitor` | Monitoring | Monitoring permissions |
| `dhritii_backup` | Backup operations | Required backup privileges |

### Security rules

1. Frontend never receives database credentials. 🔐
2. Backend uses its own restricted database identity. 🧠
3. Administrative account is not used for ordinary application requests. 🛡️
4. Credentials are stored in secure environment configuration. 🔑
5. Production traffic uses appropriate TLS and network restrictions. 🌐
6. Backup and monitoring identities are separated where practical. 📊

### Why is this important?

Imagine application code gets compromised.

If the application uses `root`, the attacker may gain highly privileged database access.

If the application uses a narrowly scoped identity, the potential damage can be limited.

This is called reducing the **blast radius**. 🎯

---

# 15. 🧠 Industry Engineering Principles

## Principle 01 — Least Privilege

Give each identity only the permissions it needs.

## Principle 02 — Defence in Depth

Do not rely on only one security mechanism.

Use multiple layers:

```text
          NETWORK FIREWALL
                  |
               TLS
                  |
           AUTHENTICATION
                  |
           AUTHORIZATION
                  |
           APPLICATION RULES
                  |
             DATA ACCESS
```

## Principle 03 — Secure Defaults

Prefer localhost-only binding for a local development database.

Do not expose the server unnecessarily.

## Principle 04 — Separate Environments

```text
DEVELOPMENT
     |
     v
TESTING
     |
     v
STAGING
     |
     v
PRODUCTION
```

Each environment should have appropriate credentials and access boundaries.

## Principle 05 — Observe Before Changing

When an incident happens:

1. Collect logs.
2. Inspect server status.
3. Identify affected operations.
4. Understand the failure.
5. Apply the smallest safe correction.
6. Verify recovery.

Don't randomly change configuration and hope for magic. 😂

---

# 16. 🎓 AKTU Examination Preparation

## Short Answer Questions

**Q1. What is MongoDB?**

MongoDB is a document-oriented NoSQL database that stores data in BSON documents organized into collections.

**Q2. What is `mongod`?**

`mongod` is the MongoDB database server process responsible for accepting connections, processing database operations and managing persistent data.

**Q3. Define authentication.**

Authentication is the process of verifying the identity of a user or client.

**Q4. Define authorization.**

Authorization determines which database operations an authenticated user is permitted to perform.

**Q5. What is RBAC?**

Role-Based Access Control assigns permissions to roles and roles to users to manage access systematically.

**Q6. What is TLS?**

Transport Layer Security protects network communication through encryption and authentication mechanisms.

**Q7. What is the purpose of `db.serverStatus()`?**

It returns server-level operational information and metrics.

## Long Answer Questions

1. Explain MongoDB server administration and its major responsibilities.
2. Differentiate authentication and authorization with examples.
3. Explain MongoDB Role-Based Access Control.
4. Discuss MongoDB network security and TLS.
5. Explain database monitoring and troubleshooting techniques.
6. Describe how users and roles can be managed in MongoDB.

## GATE-Style Conceptual Questions

**Question 1:** A database user can successfully log in but cannot insert documents. What is the most likely reason?

A. Authentication failed  
B. Insufficient authorization  
C. Server is necessarily down  
D. Database must be corrupted  

**Answer:** B — Identity verification succeeded, but the user may not have the required write privilege.

**Question 2:** Which mechanism protects database traffic during network transmission?

A. Indexing  
B. Sharding  
C. TLS  
D. Aggregation  

**Answer:** C — TLS protects communication in transit.

**Question 3:** Which principle recommends assigning only the permissions required for a task?

A. Data duplication  
B. Least privilege  
C. Denormalisation  
D. Replication  

**Answer:** B — Least privilege.

---

# 17. 🧩 Knowledge Check — Test Your Brain

Try answering without looking at the notes. 😎

1. What is the difference between `mongod` and `mongosh`?
2. Why is authentication not sufficient without authorization?
3. Why should an application not use the `root` role?
4. What does `bindIp: 127.0.0.1` mean?
5. Why is TLS different from encryption at rest?
6. What does `authSource` represent?
7. What is the purpose of a custom role?
8. Why should database credentials never be committed to Git?
9. What is the difference between server statistics and collection statistics?
10. Why should administrators inspect logs before changing production configuration?

### Challenge — Find the Security Mistake

Consider this configuration:

```yaml
net:
  port: 27017
  bindIp: 0.0.0.0
```

And imagine:

- Authorization is disabled.
- The database is reachable from an untrusted network.
- No firewall restriction exists.

**Question:** Identify the security risks and propose a safer configuration strategy.

Expected direction:

- Restrict network exposure.
- Enable access control.
- Configure authentication.
- Use TLS where required.
- Apply firewall/private-network controls.
- Verify the configuration before exposing the service.

---

# 18. 🏆 Module Completion Checklist

You should be able to perform these tasks independently:

- [ ] Explain `mongod`, `mongosh`, Compass and drivers.
- [ ] Start, stop and inspect the MongoDB service.
- [ ] Read and understand MongoDB configuration.
- [ ] Inspect server status and database statistics.
- [ ] Create and manage databases and collections.
- [ ] Explain authentication vs authorization.
- [ ] Create administrative and application users.
- [ ] Enable MongoDB authorization.
- [ ] Understand built-in roles.
- [ ] Create and assign custom roles.
- [ ] Apply least privilege.
- [ ] Configure network binding safely.
- [ ] Explain TLS and encryption at rest.
- [ ] Manage credentials securely.
- [ ] Inspect logs and operational metrics.
- [ ] Diagnose common administration failures.
- [ ] Design separate access identities for an application.

**Completion evidence:** Save your command outputs, configuration notes, role definitions and lab observations in your MongoDB engineering notebook. 📘

---

# 19. 🚀 Knowledge Bridge — What Comes Next?

You now understand how to administer and secure the MongoDB server. 🧠

But a server alone is not an application database.

Next, we need to understand how to implement its actual data structures.

## Module 03 — Database, Schema, Collections, BSON and Data Structure Implementation

We will engineer:

- Database creation and organisation.
- Collection design.
- BSON document implementation.
- `_id` and ObjectId.
- Schema validation.
- Data types.
- Index implementation.
- Embedding and referencing.
- Collection options.
- Data integrity.
- Practical application data structures.

```text
MODULE 01
Environment Setup
       |
       v
MODULE 02
Server Administration & Security
       |
       v
MODULE 03
Database & Data Structure Implementation
       |
       v
MODULE 04
CRUD, Aggregation & Transactions
       |
       v
MODULE 05
Testing, Performance & Deployment
```

🔥 **Final thought:** A beginner learns how to connect to a database. An engineer learns how to control access, protect data, observe the server and recover when something goes wrong.

And that, my friend, is the difference between merely using MongoDB and actually engineering with MongoDB. 😎
