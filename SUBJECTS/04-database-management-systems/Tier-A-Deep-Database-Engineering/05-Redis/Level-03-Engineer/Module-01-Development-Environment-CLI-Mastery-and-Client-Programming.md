# 🔴 REDIS LEVEL 02 — MODULE 01
# Development Environment, CLI Mastery & Client Programming

> 🧠 Mission: Redis ko command line se control karna, Python aur Node.js applications se connect karna, aur reusable, reliable Redis client systems develop karna.

---

# 🗺️ 1. MODULE INTRODUCTION

Welcome back, developer! 🚀

Level 01 mein humne Redis ko samjha tha.

Humne seekha:

- Redis kya hai?
- Redis ka architecture kya hai?
- Redis memory mein data kaise store karta hai?
- Strings, Hashes, Lists, Sets aur Sorted Sets kaise work karte hain?
- Redis ke core mechanisms kya hain?

Ab ek important question:

**Agar tumne Redis ke concepts samajh liye, toh apni actual application mein Redis use kaise karoge?**

Suppose tum ek student management application bana rahe ho.

Application mein:

- Student registration hai.
- Login system hai.
- Student profiles hain.
- Attendance records hain.
- Search functionality hai.
- Notifications hain.

Ab tum chahte ho ki frequently accessed information Redis mein store ho.

Lekin tumhari application Python ya Node.js mein likhi hui hai.

Python aur Node.js Redis se directly baat kaise karenge?

Yahi is module ka central concept hai.

```text
          YOUR APPLICATION
                  │
          ┌───────┴────────┐
          │                │
        Python           Node.js
          │                │
          ▼                ▼
      redis-py          node-redis
          │                │
          └───────┬────────┘
                  │
                  ▼
              REDIS SERVER
                  │
                  ▼
               DATABASE
```

Python aur Node.js ke Redis clients application aur Redis server ke beech communication bridge ka kaam karte hain.

---

# 🎯 2. MODULE LEARNING OBJECTIVES

Module complete karne ke baad tum:

1. Redis development environment configure kar sakoge.
2. Redis server start, stop aur inspect kar sakoge.
3. Redis CLI confidently use kar sakoge.
4. Python se Redis connect kar sakoge.
5. Node.js se Redis connect kar sakoge.
6. Redis commands programmatically execute kar sakoge.
7. Connection pooling understand aur implement kar sakoge.
8. Async Redis programming samajh sakoge.
9. Redis data structures ko applications mein use kar sakoge.
10. JSON aur binary data serialize kar sakoge.
11. Redis connection errors diagnose kar sakoge.
12. Timeouts aur retry policies implement kar sakoge.
13. Redis clients ko test kar sakoge.
14. Reusable Redis utility libraries build kar sakoge.
15. Ek complete Student Management CLI application develop kar sakoge.

## Module roadmap

```text
               MODULE 01
                   │
       ┌───────────┴───────────┐
       │                       │
   ENVIRONMENT              PROGRAMMING
       │                       │
       ▼                       ▼
   Redis Setup              Python Client
   Redis Server             Node.js Client
   Redis CLI                Async Programming
       │                       │
       └───────────┬───────────┘
                   │
                   ▼
            CLIENT ENGINEERING
                   │
       ┌───────────┼───────────┐
       │           │           │
   Connection   Serialization  Error Handling
   Management   & Data Types   & Logging
       │           │           │
       └───────────┼───────────┘
                   │
                   ▼
             TESTING & TOOLS
                   │
                   ▼
           STUDENT MANAGEMENT
              CLI PROJECT
```

---

# 🧩 3. TOPIC 01 — DEVELOPMENT ENVIRONMENT FUNDAMENTALS

## 3.1 What is a development environment?

Imagine tum ek house construct kar rahe ho.

Tumhe chahiye:

- Bricks
- Cement
- Tools
- Electricity
- Water
- Construction workers

In sabke bina house properly construct nahi hoga.

Software development mein bhi aisa hi hota hai.

Development environment woh collection hai jisme tumhara software develop, execute, test aur debug hota hai.

Example:

```text
       DEVELOPMENT ENVIRONMENT
                 │
      ┌──────────┼──────────┐
      │          │          │
    Runtime    Database   Tools
      │          │          │
    Python      Redis      Git
    Node.js     Redis CLI  Docker
    JavaScript             Editor
```

## 3.2 Redis development environment components

| Component | Responsibility |
|---|---|
| Redis Server | Executes Redis commands and manages data |
| Redis CLI | Terminal interface for Redis |
| Python | Backend application development |
| Node.js | JavaScript backend development |
| redis-py | Python Redis client |
| node-redis | Node.js Redis client |
| Git | Version control |
| Docker | Containerised Redis environments |
| pytest | Python testing |
| Vitest | JavaScript/TypeScript testing |

## 3.3 What is a Redis client?

Suppose tum apne phone se kisi friend ko message bhejte ho.

Tumhara phone message create karta hai.

Network message deliver karta hai.

Friend ka phone message receive karta hai.

Redis client bhi similar communication responsibility handle karta hai.

A Redis client is a software library that allows an application to communicate with a Redis server.

Example:

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)

client.set("student:name", "Aman")

print(client.get("student:name"))
```

Output:

```text
Aman
```

Yahan:

- Python application request create karti hai.
- redis-py request Redis server tak bhejta hai.
- Redis command execute karta hai.
- Result Python application ko return hota hai.

## 3.4 Redis client vs Redis server

Confusion clear karte hain.

| Redis Server | Redis Client |
|---|---|
| Database service | Communication library/tool |
| Data manage karta hai | Commands send karta hai |
| Port par listen karta hai | Server se connect hota hai |
| Commands execute karta hai | Commands request karta hai |
| Example: redis-server | Example: redis-py |

Redis CLI bhi ek Redis client hai.

## 3.5 Local vs remote Redis

### Local Redis

Redis tumhare own computer par run karta hai.

```text
Your Laptop
    │
    ▼
Redis Server
localhost:6379
```

### Remote Redis

Redis kisi doosre server ya cloud machine par run karta hai.

```text
Your Laptop
    │
    │ Internet / Private Network
    ▼
Remote Machine
    │
    ▼
Redis Server
```

### Local Redis kab use karein?

- Learning
- Development
- Unit testing
- Local experiments

### Remote Redis kab use karein?

- Shared development environment
- Staging
- Production
- Distributed applications

Remote Redis ke liye authentication, TLS, firewall rules aur network access control important hain.

---

# 🧩 4. TOPIC 02 — REDIS SERVER INSTALLATION & CONFIGURATION

## 4.1 Redis server kya hai?

Redis server ek running process hai jo clients se commands receive karta hai aur Redis database manage karta hai.

Simple illustration:

```text
       APPLICATION
            │
            ▼
       REDIS CLIENT
            │
            ▼
       REDIS SERVER
            │
            ▼
       MEMORY DATA
```

## 4.2 Development environment setup

Choose the environment that suits your operating system.

### Option A — Docker

Docker Redis development ke liye convenient hai.

Official Redis image use karke container start kar sakte ho.

```bash
docker run -d \
  --name redis-dev \
  -p 6379:6379 \
  redis:latest
```

Container status:

```bash
docker ps
```

Redis logs:

```bash
docker logs redis-dev
```

Redis CLI:

```bash
docker exec -it redis-dev redis-cli
```

Stop:

```bash
docker stop redis-dev
```

Start again:

```bash
docker start redis-dev
```

Remove:

```bash
docker rm redis-dev
```

⚠️ Learning ke liye `redis:latest` convenient hai, lekin reproducible projects mein specific Redis version pin karna better practice hai.

### Option B — Linux

On Arch-based systems, Redis package install kar sakte ho:

```bash
sudo pacman -S redis
```

Start the service:

```bash
sudo systemctl start redis
```

Enable automatic startup:

```bash
sudo systemctl enable redis
```

Check status:

```bash
sudo systemctl status redis
```

Connect:

```bash
redis-cli
```

### Option C — Windows

Redis development ke liye Docker Desktop ya WSL2-based Linux environment practical choices hain.

Docker Desktop installed ho toh Docker commands use kar sakte ho.

WSL2 mein Linux-based Redis setup use karna bhi possible hai.

## 4.3 Verify Redis installation

Execute:

```bash
redis-server --version
```

And:

```bash
redis-cli --version
```

Expected output will contain version information.

Now check connectivity:

```bash
redis-cli PING
```

Expected:

```text
PONG
```

Congratulations! 🎉

Tumhara client Redis server se successfully communicate kar raha hai.

## 4.4 Redis configuration fundamentals

Redis configuration controls server behaviour.

Study these settings:

| Setting | Purpose |
|---|---|
| port | TCP listening port |
| bind | Network interfaces |
| protected-mode | Basic network exposure protection |
| requirepass | Legacy password authentication configuration |
| maxmemory | Memory limit |
| maxmemory-policy | Eviction policy |
| appendonly | AOF persistence |
| dir | Working directory |
| logfile | Log destination |
| databases | Number of logical databases |

Example:

```redis
CONFIG GET port
CONFIG GET maxmemory
CONFIG GET maxmemory-policy
```

Inspect server information:

```redis
INFO
```

Inspect server statistics:

```redis
INFO stats
```

Inspect memory:

```redis
INFO memory
```

### Important security rule

Do not expose an unauthenticated Redis server directly to the public internet.

Use:

- Private networking
- Firewall restrictions
- Authentication
- Redis ACLs
- TLS where required
- Secure secret management

---

# 🧩 5. TOPIC 03 — REDIS CLI MASTERY

## 5.1 What is CLI?

CLI means Command Line Interface.

Instead of clicking buttons, you communicate with software through terminal commands.

Imagine a remote control.

Instead of physically touching a television, you send commands using buttons.

CLI is a command-based interface for controlling software.

Redis CLI is called:

```bash
redis-cli
```

## 5.2 Connecting to Redis

Default local connection:

```bash
redis-cli
```

Specific host:

```bash
redis-cli -h 127.0.0.1
```

Specific port:

```bash
redis-cli -p 6379
```

Host and port together:

```bash
redis-cli -h 127.0.0.1 -p 6379
```

Check connectivity:

```bash
redis-cli PING
```

## 5.3 Authentication

For password-protected Redis:

```bash
redis-cli -a YOUR_PASSWORD
```

For security, avoid putting real production passwords directly into shell commands because they may be exposed through shell history or process information.

Interactive authentication:

```redis
AUTH username password
```

When ACL authentication is configured, use the appropriate username and password.

## 5.4 Understanding Redis databases

Redis supports logical database selection in deployments that enable multiple logical databases.

Example:

```redis
SELECT 0
SELECT 1
SELECT 2
```

Check current database key count:

```redis
DBSIZE
```

Important:

Logical databases are not separate Redis server processes.

They are logical namespaces within the same server.

## 5.5 Basic CLI commands

### Server commands

```redis
PING
ECHO "Hello Redis"
INFO
DBSIZE
TIME
```

### Key commands

```redis
SET student:name Aman
GET student:name
EXISTS student:name
TYPE student:name
DEL student:name
UNLINK student:name
```

Difference:

- `DEL` deletes keys synchronously in the command execution path.
- `UNLINK` performs logical removal and can free memory asynchronously.

### Expiration commands

```redis
SET session:101 active
EXPIRE session:101 60
TTL session:101
PTTL session:101
PERSIST session:101
```

### Key inspection

```redis
TYPE student:name
OBJECT ENCODING student:name
MEMORY USAGE student:name
```

## 5.6 SCAN vs KEYS

Suppose tumhare Redis mein 1 million keys hain.

Tumhe matching keys find karni hain.

A beginner may use:

```redis
KEYS student:*
```

But `KEYS` can block Redis while it scans the keyspace.

For application and operational iteration, prefer:

```redis
SCAN 0 MATCH student:* COUNT 100
```

Important:

- `SCAN` is incremental.
- It uses a cursor.
- Cursor `0` indicates completion.
- A scan may return duplicate keys.
- `COUNT` is a hint, not a guaranteed result count.
- The dataset may change while scanning.

Example sequence:

```redis
SCAN 0 MATCH student:* COUNT 100
SCAN 42 MATCH student:* COUNT 100
SCAN 91 MATCH student:* COUNT 100
```

Continue using the cursor returned by the previous response until it becomes `0`.

## 5.7 Redis CLI data structure operations

### Strings

```redis
SET student:1 Aman
GET student:1
APPEND student:1 Singh
STRLEN student:1
```

### Hashes

```redis
HSET student:1 name Aman age 20 branch CSE
HGET student:1 name
HGETALL student:1
HDEL student:1 age
```

### Lists

```redis
LPUSH tasks task1 task2
RPUSH tasks task3
LRANGE tasks 0 -1
LPOP tasks
RPOP tasks
```

### Sets

```redis
SADD skills Python Redis Git
SMEMBERS skills
SISMEMBER skills Python
SREM skills Git
```

### Sorted Sets

```redis
ZADD leaderboard 100 Aman
ZADD leaderboard 150 Rahul
ZRANGE leaderboard 0 -1 WITHSCORES
ZREVRANGE leaderboard 0 -1 WITHSCORES
```

### Streams

```redis
XADD events * user Aman action login
XRANGE events - +
XLEN events
```

## 5.8 Redis CLI monitoring

Useful commands:

```redis
INFO
INFO clients
INFO stats
INFO memory
INFO persistence
INFO replication
```

Inspect slow commands:

```redis
SLOWLOG GET 10
```

Monitor commands:

```redis
MONITOR
```

⚠️ `MONITOR` can impose significant overhead and expose command data. Use it carefully in controlled development environments, not casually in production.

## 5.9 Redis CLI practice challenge

Create a small dataset:

```redis
HSET student:101 name Aman age 20 branch CSE
HSET student:102 name Rahul age 21 branch IT
HSET student:103 name Priya age 19 branch CSE
```

Create an attendance counter:

```redis
INCR attendance:101
INCR attendance:101
INCR attendance:102
```

Create a leaderboard:

```redis
ZADD marks 95 Aman
ZADD marks 88 Rahul
ZADD marks 97 Priya
```

Now answer:

1. How many students are stored?
2. How do you fetch Aman’s branch?
3. How do you find Priya’s score?
4. How do you identify the data type of `marks`?
5. How do you find all keys matching `student:*` safely?

---

# 🧩 6. TOPIC 04 — PYTHON REDIS CLIENT PROGRAMMING

## 6.1 Why connect Python with Redis?

Python is widely used for:

- Backend development
- APIs
- Automation
- Data processing
- Machine learning
- Background workers

Redis can provide fast data access and shared state to these applications.

Example architecture:

```text
             PYTHON APPLICATION
                     │
                     ▼
                 REDIS-PY
                     │
                     ▼
                REDIS SERVER
                     │
                     ▼
                  DATA
```

## 6.2 Install redis-py

Inside your Python project:

```bash
python -m venv .venv
```

Activate on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Activate on Linux:

```bash
source .venv/bin/activate
```

Install:

```bash
pip install redis
```

Check:

```bash
pip show redis
```

The package is called `redis` and the Python client library is commonly referred to as redis-py.

## 6.3 First Python Redis connection

Create:

`redis_connection.py`

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    db=0,
    decode_responses=True
)

client.ping()

print("Connected to Redis!")
```

Run:

```bash
python redis_connection.py
```

Expected:

```text
Connected to Redis!
```

### Understand every parameter

```python
redis.Redis(
    host="localhost",
    port=6379,
    db=0,
    decode_responses=True
)
```

| Parameter | Meaning |
|---|---|
| host | Redis server hostname |
| port | Redis server port |
| db | Logical database index |
| decode_responses | Decode string responses to Python strings |

## 6.4 Understanding bytes vs strings

This is an important Python concept.

Python distinguishes between:

- `str`
- `bytes`

Example:

```python
name = "Aman"
raw = b"Aman"

print(type(name))
print(type(raw))
```

Output:

```text
<class 'str'>
<class 'bytes'>
```

Redis protocol data is transmitted as bytes.

By default, redis-py commonly returns byte responses.

Example:

```python
client = redis.Redis(
    host="localhost",
    port=6379
)

client.set("student:name", "Aman")

value = client.get("student:name")

print(value)
```

Output:

```python
b'Aman'
```

Enable decoding:

```python
client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)
```

Now:

```python
value = client.get("student:name")
print(value)
```

Output:

```text
Aman
```

### When should you use bytes?

Use bytes when:

- Working with binary data
- Handling files
- Storing encrypted payloads
- Preserving raw protocol data

Use decoded strings when:

- Working with ordinary text
- Building JSON-based APIs
- Handling readable application data

---

## 6.5 Redis Strings using Python

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)

client.set("student:name", "Aman")

name = client.get("student:name")

print(name)
```

### Expiration

```python
client.set(
    "session:101",
    "active",
    ex=60
)
```

Here `ex=60` means expiration after 60 seconds.

### Increment

```python
client.set("views", 10)

client.incr("views")

print(client.get("views"))
```

Output:

```text
11
```

### Increment by amount

```python
client.incrby("views", 5)
```

### Decrement

```python
client.decr("views")
```

### Multiple commands

```python
client.mset({
    "student:101": "Aman",
    "student:102": "Rahul",
    "student:103": "Priya"
})

students = client.mget(
    "student:101",
    "student:102",
    "student:103"
)

print(students)
```

---

## 6.6 Redis Hashes using Python

Hashes are useful for representing objects with multiple fields.

Example:

```python
student = {
    "name": "Aman",
    "age": "20",
    "branch": "CSE"
}
```

Store:

```python
client.hset(
    "student:101",
    mapping=student
)
```

Fetch all fields:

```python
data = client.hgetall("student:101")

print(data)
```

Fetch one field:

```python
name = client.hget("student:101", "name")
```

Update:

```python
client.hset(
    "student:101",
    "branch",
    "Computer Science"
)
```

Delete a field:

```python
client.hdel("student:101", "age")
```

Check field:

```python
exists = client.hexists(
    "student:101",
    "name"
)
```

---

## 6.7 Redis Lists using Python

Lists are ordered collections.

```python
client.lpush(
    "tasks",
    "task1",
    "task2"
)
```

Append:

```python
client.rpush("tasks", "task3")
```

Read:

```python
tasks = client.lrange(
    "tasks",
    0,
    -1
)

print(tasks)
```

Remove:

```python
client.lpop("tasks")
client.rpop("tasks")
```

Check length:

```python
length = client.llen("tasks")
```

---

## 6.8 Redis Sets using Python

Sets store unique elements.

```python
client.sadd(
    "skills",
    "Python",
    "Redis",
    "Git"
)
```

Retrieve:

```python
skills = client.smembers("skills")
```

Membership:

```python
is_present = client.sismember(
    "skills",
    "Python"
)
```

Remove:

```python
client.srem(
    "skills",
    "Git"
)
```

Set operations:

```python
client.sadd("student:101:skills", "Python", "Git")
client.sadd("student:102:skills", "Python", "Java")

common = client.sinter(
    "student:101:skills",
    "student:102:skills"
)
```

---

## 6.9 Redis Sorted Sets using Python

Sorted Sets are useful for rankings.

```python
client.zadd(
    "leaderboard",
    {
        "Aman": 95,
        "Rahul": 88,
        "Priya": 97
    }
)
```

Retrieve ranking:

```python
ranking = client.zrevrange(
    "leaderboard",
    0,
    -1,
    withscores=True
)

print(ranking)
```

Expected:

```python
[
    ("Priya", 97.0),
    ("Aman", 95.0),
    ("Rahul", 88.0)
]
```

Update score:

```python
client.zincrby(
    "leaderboard",
    5,
    "Aman"
)
```

---

# 🧩 7. TOPIC 05 — PYTHON CONNECTION MANAGEMENT

## 7.1 Why connection management matters

Imagine 100 students entering a college.

If every student must build a new entrance every time they enter, the college will become inefficient.

Network connections also have setup and resource costs.

Applications should manage connections intelligently.

## 7.2 Direct Redis connections

A simple client:

```python
client = redis.Redis(
    host="localhost",
    port=6379
)
```

redis-py clients generally use connection pools internally.

You should understand the pool rather than creating a new client for every request.

## 7.3 Connection pooling

A connection pool maintains reusable connections.

```text
          APPLICATION
               │
               ▼
         CONNECTION POOL
               │
        ┌──────┼──────┐
        │      │      │
      CONN1  CONN2  CONN3
        │      │      │
        └──────┼──────┘
               │
               ▼
           REDIS SERVER
```

Example:

```python
import redis

pool = redis.ConnectionPool(
    host="localhost",
    port=6379,
    db=0,
    max_connections=20,
    decode_responses=True
)

client = redis.Redis(
    connection_pool=pool
)
```

### Why pooling?

- Reuse connections.
- Reduce connection setup overhead.
- Control connection resources.
- Improve application scalability.

### Important

A connection pool is not unlimited.

If the pool is exhausted, additional requests may wait or raise errors depending on pool configuration.

Design connection limits deliberately.

## 7.4 Connection timeout

A timeout defines how long an operation may wait.

```python
client = redis.Redis(
    host="localhost",
    port=6379,
    socket_connect_timeout=3,
    socket_timeout=5
)
```

Understand:

- Connection timeout
- Socket timeout
- Command timeout
- Application request timeout

These are related but not interchangeable.

## 7.5 Health checks

A health check verifies whether Redis is reachable.

```python
def check_redis_health(client):
    try:
        return bool(client.ping())
    except redis.RedisError:
        return False
```

Usage:

```python
if check_redis_health(client):
    print("Redis is healthy")
else:
    print("Redis is unavailable")
```

A successful `PING` verifies basic connectivity, not that every application workflow is functioning correctly.

## 7.6 Closing connections

For a long-running application, manage client lifecycle properly.

```python
client.close()
```

When a shared pool is used by multiple clients, understand who owns the pool and when it should be disconnected.

Do not close a shared pool while other components are still using it.

---

# 🧩 8. TOPIC 06 — ASYNC REDIS PROGRAMMING IN PYTHON

## 8.1 What is asynchronous programming?

Imagine a student submits an assignment.

Instead of standing outside the teacher's room waiting, the student submits it and works on another task.

When the teacher finishes, the student receives the result.

This is a simplified way to understand asynchronous programming.

### Synchronous

```text
Task A starts
     │
     ▼
Task A finishes
     │
     ▼
Task B starts
     │
     ▼
Task B finishes
```

### Asynchronous

```text
Task A starts ───────────────┐
                             │
Task B starts ───────┐       │
                     │       │
Task B finishes ◀────┘       │
                             │
Task A finishes ◀────────────┘
```

Asynchronous programming is particularly useful when an application spends time waiting for network or I/O operations.

## 8.2 Python asyncio

Python provides `asyncio` for asynchronous programming.

Example:

```python
import asyncio

async def greet():
    print("Hello")
    await asyncio.sleep(1)
    print("Redis learner!")

asyncio.run(greet())
```

## 8.3 Install and use async Redis client

redis-py supports asynchronous operation.

Example:

```python
import asyncio
import redis.asyncio as redis

async def main():
    client = redis.Redis(
        host="localhost",
        port=6379,
        decode_responses=True
    )

    try:
        await client.set(
            "student:name",
            "Aman"
        )

        name = await client.get(
            "student:name"
        )

        print(name)

    finally:
        await client.aclose()

asyncio.run(main())
```

Notice:

```python
await client.set(...)
await client.get(...)
```

The `await` keyword allows the coroutine to suspend while waiting for the asynchronous operation.

## 8.4 Concurrent Redis requests

```python
import asyncio
import redis.asyncio as redis

async def main():
    client = redis.Redis(
        host="localhost",
        port=6379,
        decode_responses=True
    )

    try:
        async def save_student(student_id, name):
            await client.set(
                f"student:{student_id}",
                name
            )

        await asyncio.gather(
            save_student(101, "Aman"),
            save_student(102, "Rahul"),
            save_student(103, "Priya")
        )

        print(
            await client.mget(
                "student:101",
                "student:102",
                "student:103"
            )
        )

    finally:
        await client.aclose()

asyncio.run(main())
```

### Important distinction

Asynchronous code does not automatically make Redis commands execute faster.

It helps the application manage concurrent I/O efficiently.

Performance depends on:

- Workload
- Network
- Server capacity
- Connection management
- Application architecture

---

# 🧩 9. TOPIC 07 — NODE.JS REDIS CLIENT PROGRAMMING

## 9.1 Why Node.js with Redis?

Node.js is popular for backend development.

Common use cases:

- REST APIs
- Real-time applications
- WebSocket servers
- Background workers
- Microservices
- Event-driven systems

Redis provides shared fast-access data storage.

## 9.2 Project setup

Create a project:

```bash
mkdir redis-node-client
cd redis-node-client
```

Initialize:

```bash
npm init -y
```

Install Redis client:

```bash
npm install redis
```

Install development dependencies:

```bash
npm install -D typescript tsx @types/node vitest
```

Create TypeScript configuration:

```bash
npx tsc --init
```

Suggested structure:

```text
redis-node-client/
│
├── src/
│   ├── client.ts
│   ├── strings.ts
│   ├── hashes.ts
│   ├── lists.ts
│   ├── sets.ts
│   ├── sorted-sets.ts
│   └── index.ts
│
├── tests/
│
├── package.json
└── tsconfig.json
```

## 9.3 First Node.js Redis connection

Create `src/client.ts`.

```typescript
import { createClient } from "redis";

const client = createClient({
    url: "redis://localhost:6379"
});

client.on("error", (error) => {
    console.error("Redis Client Error:", error);
});

async function connectRedis() {
    if (!client.isOpen) {
        await client.connect();
    }

    return client;
}

export { client, connectRedis };
```

Create `src/index.ts`.

```typescript
import { connectRedis, client } from "./client";

async function main() {
    try {
        await connectRedis();

        await client.set(
            "student:name",
            "Aman"
        );

        const name = await client.get(
            "student:name"
        );

        console.log(name);

    } finally {
        if (client.isOpen) {
            await client.quit();
        }
    }
}

main().catch(console.error);
```

Run:

```bash
npx tsx src/index.ts
```

Expected:

```text
Aman
```

## 9.4 Understanding createClient

```typescript
const client = createClient({
    url: "redis://localhost:6379"
});
```

This creates a Redis client instance.

The URL describes the Redis connection endpoint.

Common formats:

```text
redis://localhost:6379
redis://username:password@localhost:6379
rediss://username:password@host:port
```

`rediss://` represents a TLS-enabled connection.

Never hardcode production credentials in source code.

## 9.5 Event handling

Redis clients can emit events.

Example:

```typescript
client.on("connect", () => {
    console.log("Connecting to Redis...");
});

client.on("ready", () => {
    console.log("Redis connection ready");
});

client.on("reconnecting", () => {
    console.log("Reconnecting...");
});

client.on("error", (error) => {
    console.error(error);
});

client.on("end", () => {
    console.log("Redis connection ended");
});
```

Events help observe connection lifecycle.

Do not treat an event handler as a substitute for proper error handling around commands.

---

## 9.6 Redis Strings in Node.js

```typescript
await client.set(
    "student:name",
    "Aman"
);

const name = await client.get(
    "student:name"
);

console.log(name);
```

Expiration:

```typescript
await client.set(
    "session:101",
    "active",
    {
        EX: 60
    }
);
```

Increment:

```typescript
await client.incr("views");
```

Increment by amount:

```typescript
await client.incrBy(
    "views",
    5
);
```

Multiple values:

```typescript
await client.mSet({
    "student:101": "Aman",
    "student:102": "Rahul"
});
```

---

## 9.7 Redis Hashes in Node.js

```typescript
await client.hSet(
    "student:101",
    {
        name: "Aman",
        age: "20",
        branch: "CSE"
    }
);
```

Read:

```typescript
const student = await client.hGetAll(
    "student:101"
);

console.log(student);
```

Read one field:

```typescript
const name = await client.hGet(
    "student:101",
    "name"
);
```

Delete:

```typescript
await client.hDel(
    "student:101",
    "age"
);
```

---

## 9.8 Redis Lists in Node.js

```typescript
await client.lPush(
    "tasks",
    ["task1", "task2"]
);
```

Append:

```typescript
await client.rPush(
    "tasks",
    "task3"
);
```

Read:

```typescript
const tasks = await client.lRange(
    "tasks",
    0,
    -1
);
```

Remove:

```typescript
await client.lPop("tasks");
await client.rPop("tasks");
```

---

## 9.9 Redis Sets in Node.js

```typescript
await client.sAdd(
    "skills",
    ["Python", "Redis", "Git"]
);
```

Retrieve:

```typescript
const skills = await client.sMembers(
    "skills"
);
```

Membership:

```typescript
const exists = await client.sIsMember(
    "skills",
    "Python"
);
```

Remove:

```typescript
await client.sRem(
    "skills",
    "Git"
);
```

---

## 9.10 Redis Sorted Sets in Node.js

```typescript
await client.zAdd(
    "leaderboard",
    [
        {
            score: 95,
            value: "Aman"
        },
        {
            score: 88,
            value: "Rahul"
        },
        {
            score: 97,
            value: "Priya"
        }
    ]
);
```

Retrieve:

```typescript
const ranking = await client.zRangeWithScores(
    "leaderboard",
    0,
    -1,
    {
        REV: true
    }
);

console.log(ranking);
```

---

# 🧩 10. TOPIC 08 — NODE.JS ASYNC PROGRAMMING

Node.js uses an event-driven runtime.

Its asynchronous programming model is central to handling network operations.

### Understand these concepts

- Event loop
- Promise
- Async function
- Await
- Error propagation
- Concurrent requests
- Connection lifecycle
- Backpressure

### Sequential execution

```typescript
const first = await client.get("student:101");
const second = await client.get("student:102");
const third = await client.get("student:103");
```

Each operation waits for the previous operation to finish.

### Concurrent execution

```typescript
const results = await Promise.all([
    client.get("student:101"),
    client.get("student:102"),
    client.get("student:103")
]);

console.log(results);
```

These requests can be in flight concurrently.

### Important warning

`Promise.all()` rejects when one of its promises rejects.

If partial results are required, investigate:

```typescript
Promise.allSettled()
```

Also remember that concurrency must be bounded.

Launching thousands of simultaneous requests without limits can overload the application or Redis.

---

# 🧩 11. TOPIC 09 — PYTHON VS NODE.JS REDIS CLIENTS

Both clients communicate with Redis, but their programming models differ.

| Feature | redis-py | node-redis |
|---|---|---|
| Language | Python | JavaScript/TypeScript |
| Package | redis | redis |
| Sync support | Yes | Primarily async API |
| Async support | Yes | Yes |
| Connection pool | Supported | Managed by client connection architecture |
| Data handling | Python types and bytes | JavaScript types |
| Error handling | Exceptions | Promise rejection and errors |
| Common ecosystem | FastAPI, Flask, workers | Express, Fastify, NestJS |

### Python example

```python
client.set("name", "Aman")
name = client.get("name")
```

### Node.js example

```typescript
await client.set("name", "Aman");
const name = await client.get("name");
```

### What should you learn?

Do not select one language and completely ignore the other.

Understand both clients.

This helps when working with:

- Multi-language microservices
- Existing codebases
- Open-source repositories
- Backend infrastructure
- Distributed applications

---

# 🧩 12. TOPIC 10 — DATA SERIALIZATION & REPRESENTATION

## 12.1 What is serialization?

Imagine tumhe apna school project kisi friend ko bhejna hai.

Tum project ko aise format mein convert karoge jise doosra person receive aur understand kar sake.

Programming mein serialization converts data structures into a representation suitable for storage or transmission.

Deserialization converts that representation back into usable data.

```text
       PYTHON OBJECT
             │
             ▼
        SERIALIZATION
             │
             ▼
         REDIS DATA
             │
             ▼
       DESERIALIZATION
             │
             ▼
       PYTHON OBJECT
```

## 12.2 Why serialization is necessary

Redis primarily stores binary-safe strings and its structured data types.

Application objects need an appropriate representation before being stored.

Example Python dictionary:

```python
student = {
    "id": 101,
    "name": "Aman",
    "branch": "CSE"
}
```

JSON representation:

```json
{
  "id": 101,
  "name": "Aman",
  "branch": "CSE"
}
```

## 12.3 JSON serialization in Python

```python
import json

student = {
    "id": 101,
    "name": "Aman",
    "branch": "CSE"
}

serialized = json.dumps(student)

print(serialized)
```

Store:

```python
client.set(
    "student:101",
    serialized
)
```

Retrieve:

```python
data = client.get("student:101")

student_data = json.loads(data)

print(student_data["name"])
```

## 12.4 JSON serialization in Node.js

```typescript
const student = {
    id: 101,
    name: "Aman",
    branch: "CSE"
};

const serialized = JSON.stringify(student);

await client.set(
    "student:101",
    serialized
);
```

Retrieve:

```typescript
const raw = await client.get(
    "student:101"
);

const studentData = raw
    ? JSON.parse(raw)
    : null;

console.log(studentData);
```

## 12.5 Hash vs JSON string

Two common approaches:

### Redis Hash

```redis
HSET student:101 name Aman branch CSE
```

### JSON String

```redis
SET student:101 '{"name":"Aman","branch":"CSE"}'
```

Comparison:

| Feature | Redis Hash | JSON String |
|---|---|---|
| Field-level operations | Native | Requires parsing or JSON commands |
| Structure | Fields and values | Serialized document |
| Partial updates | Convenient | Usually rewrite whole document without specialised commands |
| Application portability | Good | Good |
| Schema handling | Application-defined | Application-defined |
| Nested objects | Not naturally represented | Naturally represented in JSON |

Redis also provides RedisJSON through Redis Stack or compatible Redis offerings.

Do not assume RedisJSON commands are available in every basic Redis installation.

## 12.6 Schema evolution

Suppose old student data:

```json
{
  "name": "Aman",
  "age": 20
}
```

New application expects:

```json
{
  "name": "Aman",
  "age": 20,
  "department": "CSE"
}
```

What happens to old records?

This is a schema evolution problem.

Study:

- Optional fields
- Default values
- Version numbers
- Backward compatibility
- Forward compatibility
- Data migration
- Validation

Example:

```json
{
  "schema_version": 2,
  "name": "Aman",
  "age": 20,
  "department": "CSE"
}
```

---

# 🧩 13. TOPIC 11 — BINARY DATA & ENCODING

## 13.1 What is binary data?

Everything stored and transmitted by computers ultimately has a binary representation.

Text is one possible interpretation of bytes.

Images, encrypted payloads and files can also be represented as bytes.

Python example:

```python
data = b"\x48\x65\x6c\x6c\x6f"

client.set("binary:data", data)

result = client.get("binary:data")

print(result)
```

## 13.2 UTF-8 encoding

```python
text = "Hello Redis"

encoded = text.encode("utf-8")

decoded = encoded.decode("utf-8")

print(decoded)
```

Study:

- Unicode
- UTF-8
- Byte sequences
- Binary-safe storage
- Encoding errors
- Decoding errors
- Serialization boundaries

### Practical challenge

Store:

1. English text.
2. Hindi text.
3. Emoji-containing text.
4. Binary byte sequences.

Retrieve and verify that the data remains correct.

---

# 🧩 14. TOPIC 12 — ERROR HANDLING & DEBUGGING

A good developer does not only write code that works.

A good developer understands what happens when code fails.

Let's investigate common Redis errors.

## 14.1 Connection refused

Example:

```text
ConnectionError: Connection refused
```

Possible reasons:

- Redis server is not running.
- Wrong host.
- Wrong port.
- Firewall restriction.
- Container networking issue.

Debugging:

```bash
redis-cli PING
```

Check service:

```bash
sudo systemctl status redis
```

Check listening port:

```bash
ss -ltnp
```

## 14.2 Authentication error

Example:

```text
NOAUTH Authentication required.
```

Possible reasons:

- Authentication not provided.
- Incorrect credentials.
- ACL username mismatch.

Investigate server ACL configuration and application credentials.

## 14.3 Wrong type error

Example:

```redis
SET student Aman
LPUSH student task1
```

Redis returns a WRONGTYPE error because the key already contains a string, not a list.

Always understand the key's existing data type.

## 14.4 Timeout

A command may fail because:

- Server is overloaded.
- Network is slow.
- Command is expensive.
- Connection is unhealthy.
- Client timeout is too short.

Do not immediately increase the timeout.

Investigate the underlying reason first.

## 14.5 Python error handling

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True,
    socket_connect_timeout=3,
    socket_timeout=5
)

try:
    client.ping()
    print("Redis connected")

except redis.AuthenticationError:
    print("Redis authentication failed")

except redis.TimeoutError:
    print("Redis request timed out")

except redis.ConnectionError:
    print("Could not connect to Redis")

except redis.RedisError as error:
    print("Redis error:", error)
```

## 14.6 Node.js error handling

```typescript
import { createClient } from "redis";

const client = createClient({
    url: "redis://localhost:6379"
});

client.on("error", (error) => {
    console.error("Redis error:", error);
});

async function main() {
    try {
        await client.connect();

        const result = await client.ping();

        console.log(result);

    } catch (error) {
        console.error(
            "Redis operation failed:",
            error
        );

    } finally {
        if (client.isOpen) {
            await client.quit();
        }
    }
}

main();
```

## 14.7 Retry strategies

Suppose Redis becomes temporarily unavailable.

Should your application retry?

Sometimes yes.

But uncontrolled retries can make the situation worse.

Study:

- Retryable errors
- Non-retryable errors
- Exponential backoff
- Random jitter
- Maximum attempts
- Retry budgets
- Connection recovery
- Idempotency

Example exponential backoff:

```python
import time

def calculate_backoff(
    attempt: int,
    base_delay: float = 0.5,
    max_delay: float = 10.0
):
    return min(
        base_delay * (2 ** attempt),
        max_delay
    )
```

In production, add jitter so multiple clients do not retry simultaneously.

Avoid blindly retrying non-idempotent operations.

For example, retrying an `INCR` after an ambiguous network timeout may increment the value twice if the first command succeeded but its response was lost.

---

# 🧩 15. TOPIC 13 — LOGGING & APPLICATION OBSERVABILITY

## 15.1 What is logging?

Logging means recording important events and errors during application execution.

Example:

```text
[INFO] Redis connected
[INFO] Student created
[WARNING] Redis response slow
[ERROR] Redis connection lost
```

Logs help developers understand what happened.

## 15.2 Python logging

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

logger = logging.getLogger("redis-app")

logger.info("Application started")
logger.warning("Redis latency increased")
logger.error("Redis connection failed")
```

## 15.3 Structured logging

Instead of:

```text
Redis connection failed
```

Prefer structured information:

```json
{
  "level": "ERROR",
  "service": "student-api",
  "component": "redis-client",
  "event": "connection_failed",
  "retry_attempt": 2
}
```

Never log:

- Passwords
- Authentication tokens
- Sensitive personal information
- Full confidential payloads

## 15.4 Metrics to monitor

| Metric | Purpose |
|---|---|
| Connection status | Is Redis reachable? |
| Command latency | How long commands take |
| Error rate | How many operations fail |
| Pool usage | Are connections exhausted? |
| Retry count | Are failures increasing? |
| Timeout count | Are operations timing out? |
| Throughput | How many operations are processed? |

---

# 🧩 16. TOPIC 14 — TESTING REDIS APPLICATIONS

Testing ensures that your Redis integration behaves correctly.

## 16.1 Types of tests

### Unit testing

Test individual functions independently.

### Integration testing

Test actual interaction between application and Redis.

### Error testing

Test connection failures, invalid inputs and timeouts.

### Concurrency testing

Test multiple simultaneous requests.

### Data integrity testing

Verify that data is stored and retrieved correctly.

## 16.2 Python pytest setup

Install:

```bash
pip install pytest
```

Create:

`tests/test_redis_client.py`

```python
import os
import uuid
import pytest
import redis

@pytest.fixture
def redis_client():
    client = redis.Redis(
        host=os.getenv(
            "REDIS_HOST",
            "localhost"
        ),
        port=int(
            os.getenv(
                "REDIS_PORT",
                "6379"
            )
        ),
        db=15,
        decode_responses=True
    )

    client.ping()

    yield client

    client.close()


def test_set_and_get(redis_client):
    key = f"test:{uuid.uuid4()}"

    redis_client.set(key, "Aman")

    assert redis_client.get(key) == "Aman"

    redis_client.delete(key)


def test_counter(redis_client):
    key = f"counter:{uuid.uuid4()}"

    redis_client.set(key, 0)

    redis_client.incr(key)

    assert redis_client.get(key) == "1"

    redis_client.delete(key)
```

Run:

```bash
pytest -v
```

For isolated integration tests, use a dedicated Redis instance or database.

Do not run tests against a production Redis database.

## 16.3 Node.js testing

Install Vitest:

```bash
npm install -D vitest
```

Example:

```typescript
import {
    describe,
    it,
    expect,
    beforeAll,
    afterAll
} from "vitest";

import { createClient } from "redis";

describe("Redis integration", () => {
    const client = createClient({
        url: "redis://localhost:6379"
    });

    beforeAll(async () => {
        await client.connect();
    });

    afterAll(async () => {
        if (client.isOpen) {
            await client.quit();
        }
    });

    it("should store and retrieve a value", async () => {
        const key = `test:${crypto.randomUUID()}`;

        await client.set(key, "Aman");

        const result = await client.get(key);

        expect(result).toBe("Aman");

        await client.del(key);
    });
});
```

Add a test script in `package.json`:

```json
{
  "scripts": {
    "test": "vitest run"
  }
}
```

Run:

```bash
npm test
```

## 16.4 Test isolation

Avoid tests that depend on shared key names.

Bad:

```python
client.set("test", "Aman")
```

Better:

```python
key = f"test:{uuid.uuid4()}"
```

Always clean up test data.

A test should not depend on the execution order of another test.

---

# 🧩 17. TOPIC 15 — DEVELOPMENT TOOLING & PROJECT QUALITY

Professional Redis applications need more than a working client.

They need a maintainable project structure.

## 17.1 Python project tooling

Study:

- Virtual environments
- pip
- requirements files
- pyproject.toml
- pytest
- Ruff
- mypy
- Logging
- Environment variables

Example dependencies:

`requirements.txt`

```text
redis
pytest
python-dotenv
```

Install:

```bash
pip install -r requirements.txt
```

## 17.2 Node.js project tooling

Study:

- npm
- pnpm
- package.json
- package-lock.json
- TypeScript
- ESLint
- Prettier
- Vitest
- Environment variables

Install dependencies:

```bash
npm install
```

Or use pnpm:

```bash
pnpm install
```

## 17.3 Environment variables

Never hardcode deployment-specific settings.

Example `.env`:

```env
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_DB=0
```

Python:

```python
import os

host = os.getenv(
    "REDIS_HOST",
    "localhost"
)

port = int(
    os.getenv(
        "REDIS_PORT",
        "6379"
    )
)
```

Node.js:

```typescript
const host = process.env.REDIS_HOST ?? "localhost";

const port = Number(
    process.env.REDIS_PORT ?? 6379
);
```

Validate configuration values before using them.

Do not commit secrets into Git.

Add `.env` to `.gitignore`.

---

# 🏗️ 18. MODULE PROJECTS

Now theory ko real engineering projects mein convert karte hain. 🔥

Each project must have:

- README
- Source code
- Tests
- Error handling
- Logging
- Configuration
- Usage examples
- Architecture explanation

## PROJECT 01 — Redis CLI Toolkit

Build a Python command-line utility for common Redis operations.

Features:

- Connect to Redis.
- Ping server.
- Get and set values.
- Inspect key types.
- Check TTL.
- Display server information.
- Scan keys.
- Delete selected keys.
- Handle connection errors.

Suggested interface:

```bash
python cli.py ping
python cli.py set student:101 Aman
python cli.py get student:101
python cli.py ttl student:101
python cli.py info
```

## PROJECT 02 — Python Redis Client Library

Build a reusable Redis client wrapper.

Features:

- Connection configuration.
- String operations.
- Hash operations.
- List operations.
- Set operations.
- Sorted Set operations.
- Expiration helpers.
- Health checks.
- Error handling.

## PROJECT 03 — Node.js Redis Client Library

Build the equivalent TypeScript client library.

Features:

- Client lifecycle.
- Async operations.
- Typed method signatures.
- Error handling.
- Connection events.
- Tests.

## PROJECT 04 — Redis Connection Manager

Build a reusable connection management component.

Features:

- Configuration validation.
- Connection pooling.
- Connection lifecycle.
- Timeout configuration.
- Health checks.
- Controlled shutdown.
- Error reporting.

## PROJECT 05 — Serialization Toolkit

Build a reusable serialization library.

Features:

- JSON encoding.
- JSON decoding.
- UTF-8 conversion.
- Binary payload support.
- Schema version handling.
- Validation.
- Invalid payload detection.

## PROJECT 06 — Redis Test Toolkit

Build reusable testing infrastructure.

Features:

- Test fixtures.
- Unique key generation.
- Cleanup utilities.
- Integration test helpers.
- Connection availability checks.
- Failure test helpers.

## PROJECT 07 — Student Management CLI

Build a complete command-line application.

Features:

- Create student.
- Get student.
- Update student.
- Delete student.
- Search student.
- List students.
- Store marks.
- Maintain leaderboard.
- Track attendance.

## PROJECT 08 — Redis Developer Diagnostics Toolkit

Features:

- Server health inspection.
- Memory information.
- Key inspection.
- Slowlog inspection.
- Client connection information.
- Structured diagnostic reports.

---

# 🎓 19. MAIN CAPSTONE — STUDENT MANAGEMENT REDIS APPLICATION

This project combines all major concepts of M01.

## 19.1 Problem statement

Build a command-line student management application using Python and Redis.

The application should support:

- Student registration.
- Student profile storage.
- Student search.
- Marks management.
- Attendance tracking.
- Leaderboards.
- Basic system diagnostics.

## 19.2 Architecture

```text
             USER
              │
              ▼
          CLI INTERFACE
              │
              ▼
        APPLICATION SERVICE
              │
      ┌───────┼────────┐
      │       │        │
   Student  Marks   Attendance
   Service  Service   Service
      │       │        │
      └───────┼────────┘
              │
              ▼
         REDIS CLIENT
              │
              ▼
         REDIS SERVER
```

## 19.3 Data modelling

Use the following key structure.

| Key | Redis Type | Purpose |
|---|---|---|
| student:101 | Hash | Student profile |
| student:102 | Hash | Student profile |
| students:all | Set | All student IDs |
| attendance:101 | String | Attendance counter |
| leaderboard | Sorted Set | Marks ranking |
| student:101:skills | Set | Student skills |

Example student:

```redis
HSET student:101 name Aman age 20 branch CSE
```

Register student ID:

```redis
SADD students:all 101
```

Set attendance:

```redis
SET attendance:101 0
```

Add marks:

```redis
ZADD leaderboard 95 Aman
```

## 19.4 Required commands

Your CLI must support:

```text
create-student
get-student
update-student
delete-student
list-students
search-student
mark-attendance
get-attendance
add-marks
show-leaderboard
redis-health
redis-info
```

## 19.5 Application requirements

### Functional requirements

- Student IDs must be unique.
- Invalid student records must be rejected.
- Student information must be retrievable.
- Deleting a student must clean associated records.
- Marks must be stored and ranked.
- Attendance must increment correctly.

### Engineering requirements

- Use reusable modules.
- Validate inputs.
- Handle Redis exceptions.
- Use environment configuration.
- Add structured logging.
- Write unit tests.
- Write integration tests.
- Document key design.

### Important implementation consideration

Student creation should not silently overwrite an existing student.

Use an appropriate existence check and atomic creation strategy.

For workflows involving multiple related Redis keys, investigate transactions or Lua scripting so that concurrent operations do not create inconsistent records.

---

# 🧪 20. PRACTICAL LAB CHECKLIST

| Lab | Task | Expected Result |
|---|---|---|
| L01 | Install Redis | Server available |
| L02 | Start and stop Redis | Lifecycle understood |
| L03 | Connect with redis-cli | PING returns PONG |
| L04 | Inspect server configuration | Configuration understood |
| L05 | Practice key operations | Key management understood |
| L06 | Practice all core data structures | Commands understood |
| L07 | Connect using Python | redis-py works |
| L08 | Perform Python CRUD | Data operations work |
| L09 | Configure Python pool | Connection reuse understood |
| L10 | Use async Python client | Async operations work |
| L11 | Connect using Node.js | node-redis works |
| L12 | Perform Node.js CRUD | Data operations work |
| L13 | Handle connection errors | Failures handled |
| L14 | Serialize JSON | Objects round-trip correctly |
| L15 | Handle binary data | Bytes preserved |
| L16 | Configure logging | Events recorded |
| L17 | Write Python tests | Tests pass |
| L18 | Write Node.js tests | Tests pass |
| L19 | Build CLI toolkit | CLI works |
| L20 | Build student application | Capstone works |

---

# 📊 21. IMPLEMENTATION LOC REQUIREMENT

## Mandatory target: 3,200+ meaningful LOC

This is a hard implementation target for M01.

The LOC must represent real functionality.

### Suggested allocation

| Component | Target LOC |
|---|---:|
| Development tooling and CLI | 350 |
| Python Redis client | 650 |
| Node.js Redis client | 650 |
| Data structure service modules | 500 |
| Connection and serialization utilities | 400 |
| Error handling and logging | 300 |
| Tests and integration utilities | 350 |
| **Total** | **3,200+** |

### What counts?

✅ Application logic.

✅ Reusable utilities.

✅ Python and TypeScript implementations.

✅ Unit tests.

✅ Integration tests.

✅ CLI features.

✅ Validation and error-handling logic.

✅ Meaningful automation.

### What does not count?

❌ Blank lines.

❌ Artificially repeated code.

❌ Comments pretending to be implementation.

❌ Duplicate boilerplate.

❌ Generated dependency files.

### LOC verification

Example using `cloc`:

```bash
cloc src tests
```

Or use an appropriate source-code counting tool.

Keep separate counts for:

- Python
- TypeScript
- JavaScript
- Test code
- Utility scripts

The target is not considered achieved until actual implementation has been written and measured.

---

# 🧠 22. CONCEPTUAL CHALLENGES

Try solving these without looking at the previous sections.

### Challenge 01

Why is a Redis client needed?

### Challenge 02

What is the difference between Redis CLI and Redis server?

### Challenge 03

What happens when a client executes `PING`?

### Challenge 04

Why should applications use connection pooling?

### Challenge 05

What is the difference between synchronous and asynchronous programming?

### Challenge 06

Why does Python sometimes return `bytes` instead of `str`?

### Challenge 07

What is serialization?

### Challenge 08

When should you use a Redis Hash instead of a JSON string?

### Challenge 09

Why should you not retry every Redis operation blindly?

### Challenge 10

What is the difference between a connection timeout and a socket timeout?

---

# 📝 23. MODULE ASSESSMENT — MCQ

**Q1. Redis default port is:**

A. 3306  
B. 6379  
C. 8080  
D. 5432

**Q2. Which Python package provides the common Redis client?**

A. redis-py package named `redis`  
B. flask  
C. numpy  
D. pandas

**Q3. Which command checks Redis connectivity?**

A. CHECK  
B. TEST  
C. PING  
D. STATUS

**Q4. Which command is preferable for incremental keyspace iteration?**

A. KEYS  
B. SCAN  
C. GET  
D. TYPE

**Q5. What is connection pooling?**

A. Deleting connections  
B. Reusing managed connections  
C. Storing passwords  
D. Compressing values

**Q6. Which Python keyword is used to await an asynchronous operation?**

A. wait  
B. async  
C. await  
D. future

**Q7. What does JSON serialization do?**

A. Deletes objects  
B. Converts structured data into JSON representation  
C. Starts Redis  
D. Creates a connection pool

**Q8. Which Redis type is suitable for a leaderboard?**

A. String  
B. List  
C. Sorted Set  
D. Bitmap

**Q9. What does WRONGTYPE generally indicate?**

A. Server is offline  
B. Operation does not match the existing key's data type  
C. Password is incorrect  
D. Port is closed

**Q10. Why should retry attempts use backoff?**

A. To increase command duplication  
B. To reduce uncontrolled repeated requests  
C. To delete keys  
D. To disable authentication

## Answer key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | A |
| Q3 | C |
| Q4 | B |
| Q5 | B |
| Q6 | C |
| Q7 | B |
| Q8 | C |
| Q9 | B |
| Q10 | B |

---

# 💼 24. INDUSTRY ENGINEERING CONNECTIONS

The concepts from this module appear in real engineering work.

| Industry Problem | Relevant Knowledge |
|---|---|
| Backend API needs Redis | Client programming |
| Thousands of requests | Connection management |
| Multiple microservices | Redis client architecture |
| Session storage | Serialization and expiration |
| Application crashes | Error handling |
| Redis unavailable | Retry and timeout strategy |
| Slow application | Logging and diagnostics |
| Data corruption | Serialization and validation |
| Production deployment | Environment configuration |
| Continuous integration | Automated tests |

## Example: E-commerce application

Suppose an e-commerce platform uses Python for its backend and Node.js for its real-time notification service.

Both applications use Redis.

```text
             E-COMMERCE PLATFORM
                       │
              ┌────────┴────────┐
              │                 │
          PYTHON API         NODE SERVICE
              │                 │
           redis-py          node-redis
              │                 │
              └────────┬────────┘
                       │
                       ▼
                    REDIS
```

Both services communicate with the same Redis infrastructure.

This is why understanding client libraries and connection management matters.

---

# 📚 25. OFFICIAL LEARNING RESOURCES

Use official documentation as the primary reference.

### Redis

- Documentation: https://redis.io/docs/latest/
- Redis CLI: https://redis.io/docs/latest/develop/tools/cli/
- Commands: https://redis.io/docs/latest/commands/
- Redis configuration: https://redis.io/docs/latest/operate/oss_and_stack/management/config/

### Python

- Python documentation: https://docs.python.org/3/
- redis-py repository: https://github.com/redis/redis-py
- redis-py documentation: https://redis.readthedocs.io/

### Node.js

- Node.js documentation: https://nodejs.org/docs/latest/api/
- node-redis repository: https://github.com/redis/node-redis

### Testing and tools

- pytest: https://docs.pytest.org/
- Vitest: https://vitest.dev/
- Docker: https://docs.docker.com/
- Git: https://git-scm.com/doc

Always verify examples against the versions installed in your project.

---

# 🏁 26. FINAL MODULE COMPLETION CHECKLIST

## Environment

- [ ] Redis installed.
- [ ] Redis server started.
- [ ] Redis server stopped and restarted.
- [ ] Redis CLI installed.
- [ ] Server configuration inspected.
- [ ] Local and remote connection concepts understood.

## Redis CLI

- [ ] Basic commands practiced.
- [ ] Key operations practiced.
- [ ] TTL operations practiced.
- [ ] SCAN understood.
- [ ] All core data structures practiced.
- [ ] Server information inspected.
- [ ] Slowlog inspected.

## Python

- [ ] redis-py installed.
- [ ] Basic connection implemented.
- [ ] Strings implemented.
- [ ] Hashes implemented.
- [ ] Lists implemented.
- [ ] Sets implemented.
- [ ] Sorted Sets implemented.
- [ ] Async Redis client implemented.
- [ ] Connection pooling understood.
- [ ] Timeouts configured.

## Node.js

- [ ] node-redis installed.
- [ ] TypeScript project created.
- [ ] Client connection implemented.
- [ ] Strings implemented.
- [ ] Hashes implemented.
- [ ] Lists implemented.
- [ ] Sets implemented.
- [ ] Sorted Sets implemented.
- [ ] Async operations implemented.
- [ ] Connection lifecycle handled.

## Data handling

- [ ] JSON serialization implemented.
- [ ] JSON deserialization implemented.
- [ ] UTF-8 encoding understood.
- [ ] Binary data tested.
- [ ] Schema versioning understood.

## Engineering quality

- [ ] Error handling implemented.
- [ ] Retry strategy understood.
- [ ] Structured logging implemented.
- [ ] Python tests written.
- [ ] Node.js tests written.
- [ ] Test isolation implemented.
- [ ] Environment variables configured.
- [ ] Secrets excluded from Git.

## Projects

- [ ] Redis CLI Toolkit.
- [ ] Python Redis Client Library.
- [ ] Node.js Redis Client Library.
- [ ] Connection Manager.
- [ ] Serialization Toolkit.
- [ ] Redis Test Toolkit.
- [ ] Developer Diagnostics Toolkit.
- [ ] Student Management CLI.

## Implementation

- [ ] 3,200+ meaningful LOC target verified.
- [ ] Unit tests passed.
- [ ] Integration tests passed.
- [ ] Documentation completed.
- [ ] Project structure reviewed.

---

# 🎉 27. MODULE 01 COMPLETION

Bhai, ab ek baar socho tumne kya achieve kiya.

Pehle tum Redis CLI mein commands execute kar rahe the.

Ab tum:

- Python applications ko Redis se connect kar sakte ho.
- Node.js applications ko Redis se connect kar sakte ho.
- Connection pools manage kar sakte ho.
- Async applications develop kar sakte ho.
- Data serialize kar sakte ho.
- Errors diagnose kar sakte ho.
- Automated tests likh sakte ho.
- Reusable Redis client libraries bana sakte ho.

Yeh sirf Redis seekhna nahi hai.

Yeh backend engineering ki foundation build karna hai. 🧠

## What's next?

```text
             REDIS LEVEL 02
                    │
                    ▼
              MODULE 01
       Development Environment,
       CLI & Client Programming
                    │
                    ▼
              MODULE 02
        Advanced Data Operations
         & Application Integration
                    │
                    ▼
              MODULE 03
        Full-Stack Redis Application
             Engineering
                    │
                    ▼
             LEVEL 02 COMPLETE
```

### Next destination:

# 🔥 MODULE 02 — ADVANCED DATA OPERATIONS & APPLICATION INTEGRATION

Next module mein hum Redis ko real backend systems ke andar deeply integrate karenge:

- Application architecture
- Caching strategies
- Cache invalidation
- Rate limiting
- Transactions
- Lua scripting
- Background jobs
- Redis Streams
- Distributed locking
- Observability
- Backend framework integration

---

## ❤️ FINAL NOTE

Ek funny baat yaad rakhna:

Redis connect kar lena developer banna nahi hai.

Redis disconnect hone par calmly problem diagnose kar pana developer banna hai. 😂

Aur production mein 10,000 requests ke beech connection pool, timeout aur retry strategy correctly manage kar pana — that's engineering.

**Learn the concept. Build the implementation. Test the failure. Understand the result.**

🚀 MODULE 01 — BUILD THE FOUNDATION.
