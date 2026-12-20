# 🍃 MONGODB L2 — IMPLEMENT

# MODULE 01 — INSTALLATION, DEVELOPMENT ENVIRONMENT AND CONFIGURATION ⚙️

**Technology:** MongoDB 🍃  
**Tier:** A — Deep Engineering 🏆  
**Level:** L2 — Implement 🧑‍💻  
**Module:** 01 of 05 🎯  
**Prerequisite:** MongoDB L1 — Understand 🧠  
**Primary Objective:** Build, configure, connect to and verify a working MongoDB development environment. 🚀

---

# 1. Welcome to Your MongoDB Engineering Workshop! 🏭

Imagine tum ek software engineer ho aur tumhe ek new project mila hai. 😎

Project manager bolta hai:

> We need a database-backed application, and MongoDB will be our database system.

Ab tum coding start karne ke liye excited ho. 🥹

Lekin ek problem hai. 😭

Tumhare laptop mein MongoDB environment properly configured hi nahi hai.

Tum application likh sakte ho, lekin database server available nahi hai.

Tum query likh sakte ho, lekin connect karne ke liye database endpoint nahi hai.

Tum database commands execute kar sakte ho, lekin server process start hi nahi ho raha.

**This is why professional software development begins with environment engineering.** 🧠

## 1.1 What Are We Building? 🏗️

By the end of this module, you should have a working environment like this:

```text
                 YOUR LAPTOP
                      |
          +-----------+-----------+
          |                       |
          v                       v
       TERMINAL                EDITOR
          |                       |
          v                       v
       MONGOSH                APPLICATION
          |                       |
          |                  PYTHON / NODE
          |                       |
          +-----------+-----------+
                      |
                      v
                MONGODB SERVER
                      |
                      v
                 WIREDTIGER
                      |
                      v
               DATABASE STORAGE
```

This is our development architecture. 🚀

You will learn how every component connects to the others.

---

# 2. First Understand the MongoDB Ecosystem 🍃

Before installation, let's identify the important components.

Many beginners install MongoDB and then wonder why `mongosh` is not recognised or why Compass cannot connect. 😭

The reason is simple: MongoDB is an ecosystem of separate components.

## 2.1 MongoDB Server — The Actual Database Engine 🧠

MongoDB Server is the software that manages databases and handles client requests.

Its main server process is:

```bash
mongod
```

The name can be understood as MongoDB daemon.

A daemon is a background service or process that performs work without requiring an interactive terminal session.

### What Does `mongod` Do?

- Accepts client connections.
- Processes database operations.
- Manages collections and documents.
- Coordinates query execution.
- Communicates with the storage engine.
- Maintains indexes.
- Handles database-related operations.

Think of `mongod` as the engine of a car. 🚗

Without the engine, the car's dashboard and steering wheel cannot make it move.

Similarly, without a running MongoDB server, database clients cannot execute normal operations against that server.

## 2.2 MongoDB Shell — Your Database Command Interface 💻

MongoDB Shell is called:

```bash
mongosh
```

It is an interactive JavaScript-based environment for communicating with MongoDB.

You can execute commands such as:

```javascript
show dbs
```

```javascript
use university
```

```javascript
db.students.find()
```

Think of `mongosh` as the control panel of your database. 🎛️

Important distinction:

**`mongosh` is a client application, not the database server itself.**

## 2.3 MongoDB Compass — Graphical Database Interface 🖥️

MongoDB Compass is a graphical user interface for MongoDB.

It allows you to:

- Browse databases.
- Inspect collections.
- View documents.
- Create and modify documents.
- Build aggregation pipelines.
- Explore indexes.
- Inspect schema patterns.
- Run queries.

Imagine:

```text
MONGOSH
   |
   +--> Command-line database interaction


COMPASS
   |
   +--> Graphical database interaction
```

Both communicate with MongoDB Server.

Neither replaces the database server.

## 2.4 MongoDB Database Tools 📦

MongoDB Database Tools provide command-line utilities for administrative and data-transfer operations.

Important tools include:

| Tool | Purpose |
|---|---|
| `mongodump` | Create logical BSON backups |
| `mongorestore` | Restore BSON backups |
| `mongoexport` | Export collection data |
| `mongoimport` | Import JSON or CSV data |
| `mongostat` | Display server statistics |
| `mongotop` | Display collection activity statistics |

These tools are installed separately from some MongoDB Server distributions.

## 2.5 MongoDB Drivers 🔗

Applications generally communicate with MongoDB through language-specific drivers.

Examples:

| Language | Driver |
|---|---|
| Python | PyMongo |
| JavaScript | MongoDB Node.js Driver |
| Java | MongoDB Java Driver |
| Go | MongoDB Go Driver |
| C# | MongoDB .NET Driver |
| Rust | MongoDB Rust Driver |

Example architecture:

```text
             PYTHON APPLICATION
                     |
                     v
                 PYMONGO
                     |
                     v
               MONGODB SERVER
                     |
                     v
                  DATABASE
```

A driver provides the language-level APIs needed to send operations and receive results.

---

# 3. MongoDB Development Environment — What Do We Actually Need? 🧰

Our basic development environment consists of these components.

| Component | Required? | Responsibility |
|---|---|---|
| MongoDB Server | Yes for local server | Runs the database |
| MongoDB Shell | Strongly recommended | Command-line interaction |
| MongoDB Compass | Optional but useful | Graphical interaction |
| Database Tools | Useful | Import, export and backup |
| Python | Optional | Python application integration |
| Node.js | Optional | JavaScript/TypeScript integration |
| Git | Recommended | Version control |
| VS Code | Optional | Development environment |

### Recommended Setup for Our Learning Journey 🎯

We will use:

- MongoDB Community Server for local development.
- MongoDB Shell for database commands.
- MongoDB Compass for visual inspection.
- Python with PyMongo for backend experiments.
- Node.js with the official driver for JavaScript/TypeScript experiments.
- Git for project tracking.

We do not need all components installed before starting the first database exercise.

---

# 4. Choosing Your MongoDB Deployment Model ☁️

MongoDB can be used in different deployment models.

Before installing anything, understand the difference.

## 4.1 Local Self-Managed MongoDB 🖥️

Here, you install and operate MongoDB on your own computer or server.

```text
            YOUR LAPTOP
                 |
                 v
          MONGODB SERVER
                 |
                 v
          LOCAL DATABASE
```

Advantages:

- Direct control.
- Offline development after installation.
- Local experimentation.
- No managed-cluster subscription required.
- Useful for learning administration.

Responsibilities:

- Installation.
- Configuration.
- Security.
- Updates.
- Backup.
- Monitoring.

This is our primary learning environment.

## 4.2 MongoDB Atlas ☁️

MongoDB Atlas is MongoDB's managed database platform.

Instead of administering the entire database infrastructure yourself, you use a managed service.

```text
             YOUR LAPTOP
                  |
                  v
             APPLICATION
                  |
                  v
              INTERNET
                  |
                  v
            MONGODB ATLAS
                  |
                  v
          MANAGED DATABASE
```

Atlas provides managed capabilities depending on the selected cluster tier and configuration.

These may include:

- Database hosting.
- Managed replication.
- Monitoring.
- Backup capabilities.
- Security controls.
- Scaling options.

You still remain responsible for application-level security, data modelling and appropriate configuration.

## 4.3 Local vs Atlas Comparison ⚖️

| Feature | Local MongoDB | MongoDB Atlas |
|---|---|---|
| Infrastructure ownership | You | Managed service |
| Installation | Required | Not required locally |
| Internet requirement | Not normally needed for local operations | Required for remote access |
| Server configuration | Direct control | Managed-service configuration |
| Backup | You arrange it | Depends on plan and configuration |
| Learning administration | Excellent | Excellent for managed-service operations |
| Hardware usage | Your machine | Cloud infrastructure |

### Which One Should We Start With?

Start with local MongoDB.

Then explore Atlas after understanding local installation, connections, databases and basic administration.

This gives you both infrastructure understanding and cloud database experience. 🚀

---

# 5. System Preparation Before Installation 🔍

Never install software blindly.

Professional engineers verify the environment first.

## 5.1 Check Operating System

On Windows PowerShell:

```powershell
Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion
```

On Linux:

```bash
cat /etc/os-release
```

On macOS:

```bash
sw_vers
```

## 5.2 Check Available Disk Space 💾

Windows:

```powershell
Get-Volume
```

Linux:

```bash
df -h
```

macOS:

```bash
df -h
```

MongoDB requires storage for database files, indexes, logs and temporary operational data.

Do not use a nearly full disk for database development.

## 5.3 Check Memory 🧠

Windows:

```powershell
Get-CimInstance Win32_ComputerSystem |
Select-Object TotalPhysicalMemory
```

Linux:

```bash
free -h
```

macOS:

```bash
sysctl hw.memsize
```

Remember that MongoDB is not the only process consuming memory.

Your operating system, browser, editor and application also need resources.

## 5.4 Check Network Port Availability 🌐

MongoDB's conventional default port is:

```text
27017
```

On Windows:

```powershell
Get-NetTCPConnection -LocalPort 27017 -State Listen -ErrorAction SilentlyContinue
```

On Linux:

```bash
ss -ltnp | grep 27017
```

If the port is already occupied, investigate which process is using it.

Do not randomly terminate processes just to free a port.

---

# 6. Installing MongoDB on Windows 🪟

Let's start with Windows because it is a common development environment.

MongoDB Community Server provides Windows installation packages.

### Official Download Resources

- MongoDB Community Server: https://www.mongodb.com/try/download/community
- MongoDB Installation Documentation: https://www.mongodb.com/docs/manual/installation/

## 6.1 Download MongoDB Community Server 📦

Open the official download page.

Select:

- MongoDB Community Server.
- Windows.
- Appropriate supported Windows architecture.
- MSI package.

Download the installer.

**Important:** Choose a MongoDB release that is currently supported and compatible with your operating system and planned driver versions.

## 6.2 Run the Installer ⚙️

During installation:

1. Accept the licence agreement.
2. Choose the installation type.
3. Keep the MongoDB Server component selected.
4. Select installation as a Windows service if offered.
5. Configure the service account appropriately.
6. Review the data and log paths.
7. Complete installation.

The exact installer screens and available options may differ between releases.

## 6.3 Understand the Windows Service 🧠

A Windows service allows MongoDB to run in the background.

You do not need to manually open a terminal and keep it running.

Check the service:

```powershell
Get-Service MongoDB
```

Start:

```powershell
Start-Service MongoDB
```

Stop:

```powershell
Stop-Service MongoDB
```

Restart:

```powershell
Restart-Service MongoDB
```

Check its status:

```powershell
Get-Service MongoDB | Format-List *
```

If the service name differs, inspect the installed service list.

```powershell
Get-Service *mongo*
```

## 6.4 Verify MongoDB Server Installation 🔍

Run:

```powershell
mongod --version
```

If Windows cannot find the command, the executable directory may not be in PATH.

You can locate the installation directory and execute `mongod.exe` using its full path.

For example, a typical installation may place the binary under:

```text
C:\Program Files\MongoDB\Server\<version>\bin\
```

The actual directory depends on your installed version.

## 6.5 Add MongoDB to PATH

If necessary:

1. Open Windows Environment Variables.
2. Find the system or user `Path`.
3. Add the MongoDB Server `bin` directory.
4. Save changes.
5. Open a new PowerShell terminal.

Verify:

```powershell
mongod --version
```

Also verify:

```powershell
mongosh --version
```

Remember that the Shell may need a separate installation.

---

# 7. Installing MongoDB on Arch Linux 🐧

Since Linux development is part of our learning environment, understand the Linux installation workflow too.

MongoDB's official Community Server Linux installation instructions are available here:

https://www.mongodb.com/docs/manual/administration/install-on-linux/

### Important Arch Linux Note ⚠️

Do not assume that an official MongoDB Community Server package is available in the standard Arch repositories.

Package availability, AUR packaging and support status can change.

Use the official MongoDB documentation to identify supported installation options for your specific Arch environment.

## 7.1 Inspect Available Packages

Search your package repositories:

```bash
pacman -Ss mongodb
```

Search the AUR if you use an AUR helper:

```bash
yay -Ss mongodb
```

Package names and maintenance status vary.

Before installing an AUR package, inspect:

- Package source.
- PKGBUILD.
- Maintainer activity.
- Dependencies.
- Version.
- Build instructions.

Never blindly install an unfamiliar database package.

## 7.2 Alternative: Use a Supported Container Environment 🐳

For development, Docker or another compatible container runtime can be useful when a suitable native package is unavailable.

A container allows you to run a MongoDB server without manually building the database server from source.

We will explore containerisation later in Module 05.

## 7.3 Linux Service Management

For an installation that provides a systemd service, inspect the actual service name:

```bash
systemctl list-unit-files | grep -i mongo
```

If the package provides `mongod.service`, typical commands are:

```bash
sudo systemctl start mongod
```

```bash
sudo systemctl status mongod
```

```bash
sudo systemctl enable mongod
```

```bash
sudo systemctl restart mongod
```

Do not run these commands until you have verified that the service unit exists.

---

# 8. Installing MongoDB on macOS 🍎

MongoDB provides macOS installation instructions.

Official guide:

https://www.mongodb.com/docs/manual/tutorial/install-mongodb-on-os-x/

A common installation route uses Homebrew where supported.

First inspect your Homebrew installation:

```bash
brew --version
```

Search available MongoDB formulae:

```bash
brew search mongodb
```

Follow the current official MongoDB instructions for the supported server package and version.

After installation, verify:

```bash
mongod --version
```

And:

```bash
mongosh --version
```

The exact service-management commands depend on how MongoDB was installed.

---

# 9. Understanding MongoDB Server Configuration ⚙️

Installing MongoDB is only the beginning.

A database server needs configuration.

Think of configuration as the rules that tell MongoDB how to behave.

For example:

- Where should database files be stored?
- Which port should it listen on?
- Which network interfaces should it accept connections from?
- Where should logs be written?
- Is authentication enabled?

## 9.1 Common Configuration Options

A MongoDB configuration file commonly uses YAML.

Example:

```yaml
storage:
  dbPath: /var/lib/mongodb

systemLog:
  destination: file
  path: /var/log/mongodb/mongod.log
  logAppend: true

net:
  port: 27017
  bindIp: 127.0.0.1

processManagement:
  fork: false
```

This is an illustrative configuration.

Actual paths, permissions and process-management options must match the operating system and service setup.

## 9.2 Understanding Each Section

### Storage

```yaml
storage:
  dbPath: /var/lib/mongodb
```

This defines the database storage directory.

Think of it as the cupboard where MongoDB keeps its persistent data. 💾

### System Log

```yaml
systemLog:
  destination: file
  path: /var/log/mongodb/mongod.log
  logAppend: true
```

This controls logging.

Logs help investigate:

- Startup failures.
- Connection issues.
- Storage errors.
- Configuration problems.
- Operational events.

### Network

```yaml
net:
  port: 27017
  bindIp: 127.0.0.1
```

This configures network access.

`127.0.0.1` means loopback or localhost.

It allows local applications to connect through the local machine.

### Process Management

```yaml
processManagement:
  fork: false
```

This is a process-management setting.

Service managers generally supervise the MongoDB process themselves, so the exact configuration should match the chosen startup method.

---

# 10. What Is `dbPath`? 💾

`dbPath` is the directory where MongoDB stores its database files.

Imagine:

```text
MongoDB
   |
   v
Storage Directory
   |
   +-- Database files
   |
   +-- Collection data
   |
   +-- Index data
   |
   +-- Storage-engine files
```

The actual files and their organisation are internal implementation details.

### Important Rules

- The directory must be writable by the MongoDB service account.
- It must have sufficient storage.
- It should be protected from unauthorised access.
- It should not be treated as a normal folder for manual database editing.
- Do not manually modify or delete WiredTiger internal files.

### Check Storage Location

On a system where the MongoDB configuration is known, inspect the configured `storage.dbPath`.

Do not assume the default location is identical across Windows, Linux and macOS.

---

# 11. Understanding `bindIp` — Who Can Connect? 🌐

This is a critical networking concept.

Consider:

```yaml
net:
  bindIp: 127.0.0.1
```

MongoDB listens on the local loopback interface.

Your own machine can connect, but other machines generally cannot connect through that interface.

Now consider:

```yaml
net:
  bindIp: 0.0.0.0
```

This tells MongoDB to listen on all available IPv4 interfaces.

That can expose the database to other network devices.

**Never expose a database server to an untrusted network simply because an application needs remote access.** 🚨

For remote access, use appropriate network restrictions, authentication, TLS and firewall controls.

### Visual Comparison

```text
127.0.0.1
    |
    v
LOCAL MACHINE ONLY


0.0.0.0
    |
    v
ALL IPV4 INTERFACES
    |
    v
EXPOSURE DEPENDS ON NETWORK CONTROLS
```

Binding to an interface does not itself provide authentication or encryption.

---

# 12. Starting MongoDB Manually ⚙️

Sometimes you need to start MongoDB manually for development or troubleshooting.

First, create a storage directory.

### Windows PowerShell

```powershell
New-Item -ItemType Directory -Force C:\mongodb\data
```

Then start:

```powershell
mongod --dbpath C:\mongodb\data
```

### Linux

```bash
mkdir -p ~/mongodb-data
```

Then:

```bash
mongod --dbpath ~/mongodb-data
```

The server should start and display startup messages.

Keep that terminal open while the process is running.

Open another terminal for `mongosh`.

### Why Does MongoDB Need a Data Directory?

The server needs a location to store persistent database information.

If the directory does not exist or permissions are incorrect, startup can fail.

### Important

If MongoDB is already running as a system service, do not start a second `mongod` process using the same database directory.

Two independent processes must not attempt to use the same database storage path simultaneously.

---

# 13. MongoDB Shell — Your First Connection 💻

Now we have a server.

Let's connect to it.

Run:

```bash
mongosh
```

If MongoDB is running on the default local port, the Shell normally attempts a local connection.

You can also specify a connection URI:

```bash
mongosh "mongodb://127.0.0.1:27017"
```

Expected conceptual connection flow:

```text
              MONGOSH
                 |
                 v
        mongodb://127.0.0.1:27017
                 |
                 v
           LOCAL NETWORK
                 |
                 v
           MONGODB SERVER
                 |
                 v
           CONNECTION READY
```

The exact terminal output depends on the installed versions and configuration.

## 13.1 Verify the Connection

Inside `mongosh`, execute:

```javascript
db.runCommand({
  ping: 1
});
```

A successful response should contain:

```javascript
{
  ok: 1
}
```

This verifies that the server responded to the command.

## 13.2 Check Server Information

```javascript
db.version();
```

Check the current database:

```javascript
db;
```

Display databases:

```javascript
show dbs
```

Display collections:

```javascript
show collections
```

---

# 14. Understanding the MongoDB Connection URI 🔗

A connection URI describes how a client connects to MongoDB.

Basic format:

```text
mongodb://[username:password@]host[:port]/[database]
```

Example:

```text
mongodb://127.0.0.1:27017
```

Let's break it down.

| Component | Meaning |
|---|---|
| `mongodb://` | MongoDB URI scheme |
| `127.0.0.1` | Server address |
| `27017` | Server port |

## 14.1 URI with Authentication

Example structure:

```text
mongodb://USERNAME:PASSWORD@HOST:27017/DATABASE?authSource=admin
```

This is an illustrative structure.

Replace placeholders with the actual credentials and host.

If credentials contain special URI characters, they must be percent-encoded correctly.

## 14.2 Important Connection Options

Common options include:

| Option | Purpose |
|---|---|
| `authSource` | Authentication database |
| `replicaSet` | Replica-set name |
| `tls` | TLS configuration |
| `retryWrites` | Retryable write behaviour |
| `serverSelectionTimeoutMS` | Server selection timeout |
| `connectTimeoutMS` | Connection establishment timeout |

Supported options and defaults depend on driver versions and deployment type.

### Never Do This! 🚨

Do not hardcode production passwords inside source code.

Bad:

```python
MONGO_URI = "mongodb://admin:MyPassword123@server:27017"
```

Better:

```python
import os

MONGO_URI = os.environ["MONGODB_URI"]
```

The secret should be supplied through a secure configuration mechanism.

---

# 15. MongoDB Compass — Visual Database Exploration 🖥️

Now let's use MongoDB Compass.

Official download:

https://www.mongodb.com/try/download/compass

## 15.1 Connect to Local MongoDB

Open Compass.

Enter:

```text
mongodb://127.0.0.1:27017
```

Click Connect.

If the server is running and listening on the expected interface and port, Compass should connect.

## 15.2 Explore the Interface

Learn these areas:

- Databases.
- Collections.
- Documents.
- Aggregations.
- Indexes.
- Schema.
- Validation.
- Explain Plan.

### Visualisation

```text
           MONGODB COMPASS
                  |
      +-----------+-----------+
      |           |           |
      v           v           v
  DATABASES   COLLECTIONS   DOCUMENTS
      |           |           |
      +-----------+-----------+
                  |
                  v
             INSPECTION
```

## 15.3 Create a Database

Use Compass to create:

```text
Database: university
Collection: students
```

Then inspect the newly created collection.

## 15.4 Insert a Document

Example:

```json
{
  "name": "Aman",
  "age": 20,
  "branch": "CSE",
  "active": true
}
```

After insertion, inspect the document.

Notice how Compass displays BSON-related values.

---

# 16. Your First Database — University Database 🎓

Now let's build our first structured database.

We will use a fictional university.

Our database name:

```text
university
```

Collections:

```text
university
|
+-- students
|
+-- courses
|
+-- instructors
|
+-- enrollments
```

## 16.1 Select the Database

Inside `mongosh`:

```javascript
use university
```

Remember:

Selecting a database does not necessarily create persistent database files immediately.

MongoDB databases generally become visible in database listings after they contain stored data.

## 16.2 Insert Students

```javascript
db.students.insertMany([
  {
    studentId: 101,
    name: "Aman",
    age: 20,
    branch: "CSE",
    active: true
  },
  {
    studentId: 102,
    name: "Rahul",
    age: 21,
    branch: "IT",
    active: true
  },
  {
    studentId: 103,
    name: "Neha",
    age: 19,
    branch: "CSE",
    active: true
  }
]);
```

## 16.3 Verify Data

```javascript
db.students.find();
```

Formatted output:

```javascript
db.students.find().pretty();
```

The availability and display behaviour of shell helpers may vary by shell version, but the query itself remains the same.

## 16.4 Count Documents

```javascript
db.students.countDocuments();
```

## 16.5 Find One Document

```javascript
db.students.findOne({
  studentId: 101
});
```

Congratulations! 🥹

You have now created and queried your first MongoDB collection.

---

# 17. Understanding MongoDB Process and Connection Architecture 🧠

Let's connect the pieces.

Suppose you run:

```javascript
db.students.find({
  branch: "CSE"
});
```

What happens?

```text
                 YOUR COMMAND
                       |
                       v
                    MONGOSH
                       |
                       v
                NETWORK CONNECTION
                       |
                       v
                 MONGODB SERVER
                       |
                       v
                QUERY PROCESSING
                       |
                       v
                STORAGE ENGINE
                       |
                       v
                  WIREDTIGER
                       |
                       v
                  STORED DATA
                       |
                       v
                 QUERY RESULTS
                       |
                       v
                    MONGOSH
```

This diagram gives the conceptual request path.

The actual internal execution path is more sophisticated and depends on query type and MongoDB version.

### Important Distinction

`mongosh` does not directly read WiredTiger files.

It communicates with MongoDB Server, which performs the database operation.

---

# 18. Environment Variables — Keeping Configuration Separate 🔐

Professional applications should not mix configuration with business logic.

Imagine your application connects to different databases:

```text
DEVELOPMENT DATABASE
        |
        v
mongodb://localhost:27017/dev


TEST DATABASE
        |
        v
mongodb://localhost:27017/test


PRODUCTION DATABASE
        |
        v
SECURE REMOTE CONNECTION
```

Your application should be able to switch environments without rewriting source code.

## 18.1 Windows Environment Variable

PowerShell:

```powershell
$env:MONGODB_URI = "mongodb://127.0.0.1:27017"
```

Verify:

```powershell
echo $env:MONGODB_URI
```

This assignment applies to the current PowerShell session.

## 18.2 Linux Environment Variable

```bash
export MONGODB_URI="mongodb://127.0.0.1:27017"
```

Verify:

```bash
echo "$MONGODB_URI"
```

## 18.3 Python Example

```python
import os
from pymongo import MongoClient

uri = os.environ["MONGODB_URI"]

client = MongoClient(uri)

client.admin.command("ping")

print("MongoDB connection successful")
```

## 18.4 Node.js Example

```javascript
import { MongoClient } from "mongodb";

const uri = process.env.MONGODB_URI;

if (!uri) {
  throw new Error("MONGODB_URI is not configured");
}

const client = new MongoClient(uri);

async function main() {
  try {
    await client.connect();

    await client.db("admin").command({
      ping: 1
    });

    console.log("MongoDB connection successful");
  } finally {
    await client.close();
  }
}

main().catch(console.error);
```

These are basic connectivity examples.

Production applications should manage client lifecycle appropriately rather than opening and closing a new client for every request.

---

# 19. Python Environment Preparation 🐍

Python will be one of our primary integration languages.

Let's prepare a clean environment.

## 19.1 Verify Python

```bash
python --version
```

If your system uses `python3`:

```bash
python3 --version
```

## 19.2 Create Project Directory

```bash
mkdir mongodb-lab
cd mongodb-lab
```

## 19.3 Create Virtual Environment

Windows:

```powershell
python -m venv .venv
```

Linux/macOS:

```bash
python3 -m venv .venv
```

## 19.4 Activate Environment

Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

Linux/macOS:

```bash
source .venv/bin/activate
```

## 19.5 Install PyMongo

```bash
python -m pip install pymongo
```

Verify:

```bash
python -m pip show pymongo
```

## 19.6 First Connection Test

Create:

```text
connection_test.py
```

Code:

```python
import os
from pymongo import MongoClient

uri = os.getenv(
    "MONGODB_URI",
    "mongodb://127.0.0.1:27017"
)

client = MongoClient(
    uri,
    serverSelectionTimeoutMS=5000
)

try:
    result = client.admin.command("ping")
    print("MongoDB connected:", result)

except Exception as error:
    print("Connection failed:", error)

finally:
    client.close()
```

Run:

```bash
python connection_test.py
```

A successful ping confirms that the application can communicate with the MongoDB server.

It does not prove that every application operation or permission is correctly configured.

---

# 20. Node.js and TypeScript Environment Preparation 🟨

We will also use JavaScript and TypeScript.

## 20.1 Verify Node.js

```bash
node --version
```

Verify npm:

```bash
npm --version
```

## 20.2 Create Project

```bash
mkdir mongodb-node-lab
cd mongodb-node-lab
```

Initialise:

```bash
npm init -y
```

Install the official MongoDB Node.js driver:

```bash
npm install mongodb
```

For TypeScript development:

```bash
npm install -D typescript tsx @types/node
```

Initialise TypeScript:

```bash
npx tsc --init
```

## 20.3 First Connection Test

Create:

```text
connection-test.mjs
```

Code:

```javascript
import { MongoClient } from "mongodb";

const uri =
  process.env.MONGODB_URI ??
  "mongodb://127.0.0.1:27017";

const client = new MongoClient(uri);

async function main() {
  try {
    await client.connect();

    const result = await client
      .db("admin")
      .command({ ping: 1 });

    console.log("MongoDB connected:", result);

  } catch (error) {
    console.error("Connection failed:", error);

  } finally {
    await client.close();
  }
}

main();
```

Run:

```bash
node connection-test.mjs
```

Now you have tested MongoDB connectivity from both Python and Node.js. 🔥

---

# 21. Connection Pooling — Why Not Create a New Connection Every Time? 🏊

Imagine a college has 500 students.

Instead of constructing a new classroom for every student, the college maintains a collection of classrooms that can be reused.

Connection pooling follows a similar principle.

A connection pool maintains reusable database connections.

```text
             APPLICATION
                   |
          +--------+--------+
          |        |        |
          v        v        v
       REQUEST  REQUEST  REQUEST
          |        |        |
          +--------+--------+
                   |
                   v
             CONNECTION POOL
              |     |     |
              v     v     v
             DB1   DB2   DB3
              \     |     /
               \    |    /
                MONGODB
```

This is a conceptual diagram.

### Why Is Connection Pooling Useful?

- Reduces repeated connection establishment.
- Reuses established connections.
- Helps manage concurrent requests.
- Controls connection resource usage.

### Important Engineering Rule

Create a MongoDB client at the appropriate application lifecycle level and reuse it.

Do not create a brand-new `MongoClient` for every HTTP request.

For PyMongo and the Node.js driver, the client manages connection pooling internally.

---

# 22. Common MongoDB Connection Errors 🚨

Now comes the real engineering part.

Software does not always work on the first attempt. 😂

A good engineer knows how to diagnose problems systematically.

## 22.1 Error: Connection Refused

Possible causes:

- MongoDB server is not running.
- Wrong port.
- Wrong host.
- Server is listening on a different interface.
- Firewall or network restriction.

Investigation:

Windows:

```powershell
Get-Service MongoDB
```

```powershell
Test-NetConnection 127.0.0.1 -Port 27017
```

Linux:

```bash
systemctl status mongod
```

```bash
ss -ltnp | grep 27017
```

## 22.2 Error: Authentication Failed

Possible causes:

- Incorrect username.
- Incorrect password.
- Incorrect authentication database.
- User does not exist.
- Authentication mechanism mismatch.

Check:

- Credentials.
- `authSource`.
- User roles.
- Server authentication configuration.

Never solve an authentication failure by permanently disabling security.

## 22.3 Error: Server Selection Timeout

This means the driver could not select a suitable server within the configured time.

Possible causes:

- Server unavailable.
- Incorrect URI.
- Network problem.
- TLS configuration issue.
- Replica-set discovery problem.
- Firewall restriction.

Investigate the topology and connection logs.

## 22.4 Error: Permission Denied

Possible causes:

- Database directory permissions.
- Log directory permissions.
- Service account permissions.
- Filesystem restrictions.

Do not use unrestricted permissions such as `chmod 777` as a routine fix.

Correct the ownership and access rights for the intended service account.

## 22.5 Error: Address Already in Use

Another process may already be listening on the selected port.

Investigate the process before changing configuration or terminating it.

---

# 23. MongoDB Logging — Your Troubleshooting Diary 📓

Logs provide information about server operations and failures.

Think of logs as the database's diary. 😂

When something goes wrong, the diary may reveal what happened.

## 23.1 Common Log Information

- Server startup.
- Shutdown.
- Connection activity.
- Authentication events.
- Warnings.
- Errors.
- Storage-engine events.
- Network events.
- Operational diagnostics.

## 23.2 Linux Log Inspection

If MongoDB logs to a systemd journal:

```bash
journalctl -u mongod
```

Follow logs:

```bash
journalctl -u mongod -f
```

If the service uses a file-based log:

```bash
tail -f /var/log/mongodb/mongod.log
```

The actual log path depends on configuration.

## 23.3 Windows Log Inspection

If MongoDB uses a configured file log:

```powershell
Get-Content "C:\path\to\mongod.log" -Tail 50
```

Follow new entries:

```powershell
Get-Content "C:\path\to\mongod.log" -Wait
```

Replace the example path with your actual configured log file.

---

# 24. Database Configuration Best Practices 🛡️

Before moving forward, understand these rules.

| Area | Recommended Practice |
|---|---|
| Network | Keep local development restricted to localhost |
| Authentication | Enable appropriate authentication for exposed environments |
| Passwords | Never commit credentials |
| TLS | Use encryption for appropriate network deployments |
| Storage | Use a dedicated persistent data directory |
| Logs | Configure and inspect logs |
| Memory | Monitor available memory |
| Disk | Monitor free disk space |
| Versions | Track server and driver compatibility |
| Configuration | Separate development and production settings |
| Backups | Establish a backup and restore strategy |
| Access | Follow least privilege |

### One Very Important Warning 🚨

MongoDB's local development configuration is not automatically production-secure.

A database that works perfectly on localhost may be dangerously exposed if its network binding, firewall and authentication configuration are changed carelessly.

---

# 25. Practical Laboratory — Build Your Own MongoDB Environment 🧪

Now let's perform the complete environment exercise.

## Lab 01 — Environment Audit

Record:

- Operating system.
- OS version.
- Available RAM.
- Available storage.
- MongoDB server version.
- MongoDB Shell version.
- MongoDB Compass version.

## Lab 02 — Server Installation

Install MongoDB Community Server using the appropriate supported installation method.

Verify:

```bash
mongod --version
```

## Lab 03 — Server Startup

Start MongoDB through the appropriate service manager or controlled manual process.

Verify that it is running.

## Lab 04 — Shell Connection

Connect:

```bash
mongosh "mongodb://127.0.0.1:27017"
```

Execute:

```javascript
db.runCommand({
  ping: 1
});
```

## Lab 05 — Compass Connection

Connect Compass using the same local endpoint.

Verify that the database server is accessible.

## Lab 06 — Database Creation

Create:

```text
university
```

Create:

```text
students
```

## Lab 07 — Insert and Verify Data

```javascript
db.students.insertMany([
  {
    studentId: 101,
    name: "Aman",
    branch: "CSE"
  },
  {
    studentId: 102,
    name: "Rahul",
    branch: "IT"
  }
]);
```

Verify:

```javascript
db.students.find();
```

## Lab 08 — Python Connectivity

Install PyMongo and run the connection test.

## Lab 09 — Node.js Connectivity

Install the official MongoDB driver and run the connection test.

## Lab 10 — Failure Investigation

Stop MongoDB and attempt to connect.

Observe the error.

Restart MongoDB and reconnect.

Document the difference.

---

# 26. Mini Project — MongoDB Environment Health Checker 🩺

Let's build something useful.

Instead of manually checking every component, create a small script that verifies your environment.

### Project Objective

Build a health-check script that checks:

1. MongoDB connectivity.
2. Database server response.
3. Database version.
4. Available database names.
5. Basic application connection.

### Python Implementation

Create:

```text
mongodb_health_check.py
```

Code:

```python
import os
from datetime import datetime, timezone

from pymongo import MongoClient
from pymongo.errors import PyMongoError


def run_health_check():
    uri = os.getenv(
        "MONGODB_URI",
        "mongodb://127.0.0.1:27017"
    )

    client = MongoClient(
        uri,
        serverSelectionTimeoutMS=5000
    )

    report = {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "connected": False,
        "server_version": None,
        "databases": [],
        "error": None
    }

    try:
        client.admin.command("ping")

        report["connected"] = True

        server_info = client.server_info()

        report["server_version"] = server_info.get(
            "version"
        )

        report["databases"] = client.list_database_names()

    except PyMongoError as error:
        report["error"] = str(error)

    finally:
        client.close()

    return report


if __name__ == "__main__":
    result = run_health_check()

    for key, value in result.items():
        print(f"{key}: {value}")
```

Run:

```bash
python mongodb_health_check.py
```

### What Did We Build? 😎

A small operational diagnostic utility.

It is not a complete production monitoring system, but it introduces a useful engineering habit:

**Verify system health programmatically instead of assuming everything is working.**

---

# 27. Practical Debugging Method — The CONNECTION Method 🧠

Whenever MongoDB connection fails, follow this order.

```text
             CONNECTION FAILURE
                     |
                     v
              C — CLIENT CHECK
                     |
                     v
              O — OPERATING SYSTEM
                     |
                     v
              N — NETWORK CHECK
                     |
                     v
              N — NODE / SERVER
                     |
                     v
              E — ENDPOINT CHECK
                     |
                     v
              C — CREDENTIALS
                     |
                     v
              T — TEST AGAIN
```

### C — Client Check

Is `mongosh`, Compass or your application driver installed correctly?

### O — Operating System

Is the operating system healthy?

Are permissions and processes correct?

### N — Network Check

Can the client reach the server?

### N — Node / Server

Is MongoDB running?

### E — Endpoint Check

Is the host and port correct?

### C — Credentials

Are authentication details and permissions correct?

### T — Test Again

Repeat the connection test and inspect the actual result.

This method prevents random troubleshooting.

---

# 28. AKTU and GATE Preparation 🎓

Although this is an implementation module, its concepts strengthen database and networking fundamentals.

## Short-Answer Questions

1. What is MongoDB Server?
2. What is `mongod`?
3. What is MongoDB Shell?
4. What is MongoDB Compass?
5. What is a database driver?
6. Define connection URI.
7. What is a database service?
8. What is `dbPath`?
9. What is `bindIp`?
10. Why are environment variables useful?
11. What is connection pooling?
12. What is a database log?

## Long-Answer Questions

1. Explain the MongoDB ecosystem and its components.
2. Describe MongoDB installation and configuration.
3. Explain MongoDB Server and MongoDB Shell.
4. Explain the role of MongoDB Compass and database drivers.
5. Describe the structure of a MongoDB connection URI.
6. Explain database server configuration.
7. Discuss the importance of network binding.
8. Explain connection pooling and its benefits.
9. Describe common MongoDB connection errors and troubleshooting.
10. Explain environment separation in application development.

## GATE-Oriented Thinking

1. Differentiate a database server and database client.
2. Explain the role of network ports in database connectivity.
3. Analyse the purpose of connection pooling.
4. Differentiate authentication and network connectivity failures.
5. Explain the importance of configuration management.

---

# 29. Knowledge Check 🧠

### Q1. Which process runs the MongoDB database server?

A. `mongosh`  
B. `mongod`  
C. `mongodump`  
D. `mongoexport`

**Answer: B** ✅

### Q2. Which tool provides a graphical interface for MongoDB?

A. MongoDB Compass  
B. PyMongo  
C. npm  
D. Git

**Answer: A** ✅

### Q3. What is the conventional default MongoDB port?

A. 3306  
B. 5432  
C. 27017  
D. 8080

**Answer: C** ✅

### Q4. What does `dbPath` configure?

A. Database password  
B. Database storage directory  
C. Network port  
D. Application frontend

**Answer: B** ✅

### Q5. What does `127.0.0.1` represent?

A. Public internet  
B. Loopback interface  
C. Remote database cluster  
D. DNS server

**Answer: B** ✅

### Q6. Which component connects Python applications to MongoDB?

A. PyMongo  
B. MongoDB Compass  
C. Git  
D. HTML

**Answer: A** ✅

### Q7. What is connection pooling?

A. Deleting database connections  
B. Reusing and managing database connections  
C. Compressing collections  
D. Creating database backups

**Answer: B** ✅

### Q8. Why should passwords not be committed to GitHub?

A. They increase database size  
B. They expose sensitive credentials  
C. They disable indexes  
D. They reduce query performance

**Answer: B** ✅

---

# 30. Engineering Assignment — Environment Implementation Report 📝

Create:

```text
mongodb-environment-implementation-report.md
```

Your report must contain:

## Part A — Environment Information

- OS.
- OS version.
- Hardware resources.
- MongoDB version.
- Shell version.
- Driver versions.

## Part B — Installation

- Installation method.
- Installation directory.
- Service configuration.
- Storage directory.
- Log configuration.

## Part C — Connection

- Connection URI with secrets removed.
- Connection verification.
- Shell output.
- Compass verification.
- Python verification.
- Node.js verification.

## Part D — Troubleshooting

Document at least two problems or controlled failure scenarios.

For each:

- Observed error.
- Root cause.
- Investigation.
- Resolution.
- Verification.

## Part E — Security

Document:

- Network binding.
- Authentication status.
- Credential handling.
- File permissions.
- Network exposure.

## Part F — Reflection

Answer:

1. Which component actually stores database data?
2. Why is MongoDB Shell not the database server?
3. Why do applications use drivers?
4. Why is localhost safer for initial local development?
5. Why is connection pooling useful?

---

# 31. Module 01 Mastery Checklist 🏆

## Environment Foundations

- [ ] Understand MongoDB ecosystem components.
- [ ] Differentiate server, shell and Compass.
- [ ] Understand MongoDB deployment models.
- [ ] Understand database drivers.

## Installation

- [ ] Install MongoDB Server.
- [ ] Verify server version.
- [ ] Install MongoDB Shell.
- [ ] Install MongoDB Compass.
- [ ] Understand Database Tools.
- [ ] Verify installation paths.

## Configuration

- [ ] Understand configuration files.
- [ ] Configure storage paths.
- [ ] Understand logging.
- [ ] Understand network binding.
- [ ] Understand service management.
- [ ] Verify port availability.

## Connectivity

- [ ] Connect using `mongosh`.
- [ ] Connect using Compass.
- [ ] Understand connection URIs.
- [ ] Connect using Python.
- [ ] Connect using Node.js.
- [ ] Understand connection pooling.

## Troubleshooting

- [ ] Diagnose connection refused.
- [ ] Diagnose authentication failures.
- [ ] Diagnose server-selection timeouts.
- [ ] Investigate service status.
- [ ] Inspect server logs.
- [ ] Verify configuration.

## Engineering Practice

- [ ] Use environment variables.
- [ ] Avoid hardcoded secrets.
- [ ] Document installation.
- [ ] Document configuration.
- [ ] Create a health-check utility.

---

# 32. What Have We Actually Built? 🎯

Let's review the architecture you now understand.

```text
                  DEVELOPMENT MACHINE
                           |
           +---------------+---------------+
           |               |               |
           v               v               v
        MONGOSH          COMPASS       APPLICATION
           |               |               |
           |               |          +----+----+
           |               |          |         |
           |               |          v         v
           |               |       PYTHON    NODE.JS
           |               |          |         |
           +---------------+----------+---------+
                           |
                           v
                    MONGODB SERVER
                           |
                           v
                       WIREDTIGER
                           |
                           v
                    DATABASE STORAGE
```

You now understand the difference between:

- Database server and client.
- Shell and graphical interface.
- Server installation and application integration.
- Configuration and application logic.
- Local deployment and managed deployment.
- Network connectivity and authentication.
- Database connection and connection pooling.

Most importantly, you have a repeatable process for setting up a MongoDB environment.

---

# 33. Knowledge Bridge — Module 02 Is Next! 🔗

Your database server is installed.

Your environment is configured.

Your applications can connect.

Your first database is working. 🥹

But now a new engineering problem appears.

Imagine 20 developers and 100 application services need to access the same database.

Should every developer use the administrator account?

Should every application have full database permissions?

Should the database be publicly accessible?

Obviously not. 😭

We need proper administration and security.

That brings us to the next module.

## NEXT MODULE — MODULE 02 🔐

**MongoDB Server Administration, Users, Security and Operational Management**

We will learn:

- Database administration.
- User creation.
- Authentication.
- Role-based access control.
- Custom roles.
- Network security.
- TLS.
- Credential management.
- Server monitoring.
- Logs and operational inspection.

---

# 🍃 MONGODB L2 — MODULE 01 COMPLETE

**Your first MongoDB development environment is now conceptually and practically mapped out.** 🏆

Remember this, bhai:

Installing a database is not the same as engineering a database environment. 🧠

A professional engineer knows how to install it, configure it, connect to it, verify it, troubleshoot it and protect it. 🔥

**Next mission: Become the administrator of your MongoDB environment.** 😎🔐
