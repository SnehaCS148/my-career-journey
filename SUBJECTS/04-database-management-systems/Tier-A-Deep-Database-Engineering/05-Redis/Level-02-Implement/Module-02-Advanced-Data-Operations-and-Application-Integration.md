# 🚀 Redis Level 02 — M02
# Advanced Data Operations and Application Integration

> **Mission:** Redis ko real-world backend applications ke andar integrate karna, advanced data operations implement karna aur caching, rate limiting, sessions, transactions, queues, event processing aur distributed coordination jaise engineering problems solve karna. 🧠⚙️

---

# 🌍 0. Welcome to Redis Application Engineering!

Hey developer! 😎

Imagine karo tumne ek online learning platform banaya hai.

Naam rakhte hain:

# 🎓 CampusFlow

Is platform par students:

- Login karte hain.
- Courses browse karte hain.
- Videos dekhte hain.
- Assignments submit karte hain.
- Notifications receive karte hain.
- Leaderboards check karte hain.
- Teachers se interact karte hain.

Ab maan lo platform par 10,000 students hain.

Ek student homepage open karta hai.

Backend ko kya karna padega?

```text
Student opens homepage
         │
         ▼
Backend receives request
         │
         ▼
Fetch user information
         │
         ▼
Fetch course information
         │
         ▼
Fetch notifications
         │
         ▼
Calculate dashboard statistics
         │
         ▼
Return response
```

Ab problem:

Agar 10,000 students repeatedly same information request kar rahe hain, toh kya har request par database se sab kuch dobara fetch karna sensible hai?

Not necessarily!

Yahin Redis ka real engineering role start hota hai.

Redis application ko help kar sakta hai:

- Frequently accessed data cache karne mein.
- User sessions maintain karne mein.
- API requests limit karne mein.
- Background tasks coordinate karne mein.
- Real-time events distribute karne mein.
- Multiple application instances ke beech shared state maintain karne mein.

But ek warning:

**Redis har problem ka solution nahi hai.**

Redis ko use karne se pehle problem, consistency requirement, failure behaviour aur data lifetime samajhna zaroori hai.

---

# 🧭 1. Module Learning Architecture

M02 ko 14 engineering domains mein divide kiya gaya hai.

| Domain | Learning area | Practical outcome |
|---|---|---|
| D01 | Application Architecture | Redis-integrated backend architecture |
| D02 | Caching Fundamentals | Cache service |
| D03 | Cache Patterns | Multiple caching strategies |
| D04 | Cache Invalidation | Consistency and invalidation engine |
| D05 | Rate Limiting | API rate limiter |
| D06 | Session Management | Redis-backed session manager |
| D07 | Transactions and Atomicity | Safe multi-operation workflows |
| D08 | Pipelining and Performance | High-throughput Redis operations |
| D09 | Background Jobs and Queues | Worker-based processing system |
| D10 | Redis Streams | Event processing architecture |
| D11 | Pub/Sub | Real-time message distribution |
| D12 | Distributed Locks | Coordination and locking lab |
| D13 | Framework Integration | FastAPI and Express integration |
| D14 | Observability and Reliability | Monitoring and diagnostics toolkit |

## 🎯 1.1 Expected Skills

Module complete hone ke baad tum:

- Application architecture mein Redis ki correct position decide kar sakoge.
- Cache hit aur cache miss understand karoge.
- Different caching patterns implement karoge.
- Cache invalidation problems solve karoge.
- API rate limiting build karoge.
- Redis-backed sessions manage karoge.
- Redis transactions aur Lua scripts use karoge.
- Pipelining se network overhead reduce karoge.
- Background job processing implement karoge.
- Redis Streams ke consumer groups use karoge.
- Pub/Sub aur Streams ke differences explain karoge.
- Distributed coordination ke risks understand karoge.
- Redis-integrated backend APIs build karoge.
- Application performance aur failures monitor karoge.

---

# 🧠 2. The Big Picture — Redis in an Application

Before writing code, understand where Redis actually fits.

Consider a typical backend application:

```text
                 👤 USER
                    │
                    ▼
              FRONTEND APP
                    │
                    ▼
                API SERVER
                    │
          ┌─────────┼──────────┐
          │         │          │
          ▼         ▼          ▼
       SERVICE   SERVICE    SERVICE
       LAYER     LAYER      LAYER
          │         │          │
          └─────────┼──────────┘
                    │
           ┌────────┴─────────┐
           │                  │
           ▼                  ▼
        REDIS             DATABASE
           │                  │
           │                  │
           ▼                  ▼
       Fast State        Durable Data
```

Redis can support several application responsibilities:

| Responsibility | Example |
|---|---|
| Cache | Frequently accessed course information |
| Session | Login session |
| Rate limiter | API request control |
| Queue | Pending email jobs |
| Event stream | Assignment submission events |
| Pub/Sub | Real-time notifications |
| Coordination | Temporary distributed lock |
| Counter | Page views and request counts |

### ⚠️ Important Architecture Principle

Redis and a relational database do not automatically replace each other.

A relational database may remain the authoritative source for important business records.

Redis may provide faster access, temporary state, coordination or event-processing capabilities.

Always decide which system owns the authoritative data.

---

# 🏗️ D01 — Application Architecture and Redis Integration

# 3. What Is Application Architecture?

Imagine tum ek school manage kar rahe ho.

There are different departments:

- Admission department.
- Examination department.
- Accounts department.
- Library department.

Each department has its own responsibilities.

A well-designed software application follows a similar principle.

Different components handle different responsibilities.

## 3.1 Three-Layer Application Architecture

```text
┌─────────────────────────────┐
│       PRESENTATION          │
│                             │
│  API / CLI / Frontend       │
└──────────────┬──────────────┘
               │
               ▼
┌─────────────────────────────┐
│       SERVICE LAYER         │
│                             │
│  Business Rules             │
│  Validation                 │
│  Application Logic          │
└──────────────┬──────────────┘
               │
               ▼
┌─────────────────────────────┐
│       DATA ACCESS           │
│                             │
│  Redis Repository           │
│  Database Repository        │
└──────────────┬──────────────┘
               │
          ┌────┴─────┐
          ▼          ▼
        REDIS     DATABASE
```

### Presentation Layer

Responsible for receiving requests and returning responses.

Examples:

- FastAPI endpoint.
- Express route.
- CLI interface.

### Service Layer

Responsible for business logic.

Example:

A student cannot enrol in a course if the course is full.

### Repository Layer

Responsible for data access.

Example:

- Retrieve course information.
- Store session state.
- Update cache.
- Read leaderboard entries.

---

## 3.2 Why Separate Redis Code?

Bad architecture:

```python
@app.get("/students/{student_id}")
def get_student(student_id):
    # Redis connection
    # Database query
    # Validation
    # Business rules
    # Serialization
    # Error handling
    # Response generation
    pass
```

Everything inside one function becomes difficult to maintain.

Better:

```text
app/
│
├── api/
│   └── student_routes.py
│
├── services/
│   └── student_service.py
│
├── repositories/
│   ├── student_repository.py
│   └── cache_repository.py
│
├── redis/
│   ├── client.py
│   └── keys.py
│
├── models/
│   └── student.py
│
└── main.py
```

### 3.3 Repository Pattern

A repository provides an abstraction over data storage.

Example:

```python
class CourseRepository:

    def __init__(self, redis_client):
        self.redis = redis_client

    def get_cached_course(self, course_id):
        key = f"course:{course_id}"

        return self.redis.hgetall(key)

    def save_course(self, course_id, data):
        key = f"course:{course_id}"

        self.redis.hset(key, mapping=data)
```

The service layer can use this repository without directly managing Redis connections.

### 3.4 Dependency Injection

Imagine your service needs Redis.

Instead of creating a new Redis client inside every service method, provide the dependency from outside.

```python
class CourseService:

    def __init__(self, repository):
        self.repository = repository

    def get_course(self, course_id):
        return self.repository.get_course(course_id)
```

Advantages:

- Easier testing.
- Better separation of responsibilities.
- Reusable services.
- Simpler configuration.
- Easier replacement of implementations.

---

## 3.5 Redis as Primary or Secondary Storage

This distinction is extremely important.

### Redis as Secondary Storage

```text
             APPLICATION
                  │
           ┌──────┴──────┐
           ▼             ▼
        REDIS         DATABASE
        Cache         Source of Truth
```

Example:

Course information lives in PostgreSQL.

Redis stores a temporary cached copy.

### Redis as Primary Storage

```text
          APPLICATION
               │
               ▼
             REDIS
               │
               ▼
       Persisted Redis Data
```

Example:

A temporary leaderboard may be maintained directly in Redis.

However, if Redis is the authoritative store, persistence, backups, replication, recovery and data-loss requirements must be carefully designed.

### 🧠 Engineering Decision

Before choosing Redis as primary storage, ask:

1. Is the data durable?
2. What happens if Redis restarts?
3. Is replication configured?
4. Are backups available?
5. What is the acceptable data-loss window?
6. Is the data model suitable for Redis?
7. Is another database better suited to the workload?

---

# ⚡ D02 — Caching Fundamentals

# 4. What Is Caching?

Imagine tum daily college jaate ho.

You need to remember your classroom number.

Option A:

Every morning, go to the administration office and ask.

Option B:

Remember it once and reuse that information.

Option B is faster.

Caching works on a similar principle.

**Caching means temporarily storing frequently needed information so that future requests can retrieve it faster.**

```text
       APPLICATION REQUEST
                │
                ▼
          CHECK CACHE
                │
          ┌─────┴─────┐
          │           │
          ▼           ▼
       CACHE HIT   CACHE MISS
          │           │
          ▼           ▼
      RETURN DATA  QUERY DATABASE
                      │
                      ▼
                  STORE CACHE
                      │
                      ▼
                  RETURN DATA
```

## 4.1 What Is a Cache Hit?

A cache hit happens when requested data already exists in the cache and is usable.

Example:

```text
Request: course:CS101

Redis:
course:CS101 → FOUND

Result: Return cached data.
```

## 4.2 What Is a Cache Miss?

A cache miss happens when the requested data is not available in the cache.

```text
Request: course:CS101

Redis:
course:CS101 → NOT FOUND

Application:
Query database
     │
     ▼
Receive data
     │
     ▼
Store in Redis
     │
     ▼
Return response
```

## 4.3 Cache Hit Ratio

Cache hit ratio tells us what fraction of cache lookups were successful.

Formula:

\[
\text{Hit Ratio} =
\frac{\text{Cache Hits}}
{\text{Cache Hits}+\text{Cache Misses}}
\times 100
\]

Example:

- Hits = 800
- Misses = 200

\[
\text{Hit Ratio} = \frac{800}{1000}\times100
\]

\[
=80\%
\]

That means 80% of measured lookups were served from cache.

### Important

A high hit ratio does not automatically mean an application is fast.

You must also measure:

- Cache latency.
- Database latency.
- Payload size.
- Network latency.
- Cache maintenance overhead.
- Correctness and freshness.

---

# 5. Why Does an Application Need Caching?

Suppose a course API receives 1,000 requests.

Without caching:

```text
1,000 API requests
       │
       ▼
1,000 database reads
```

With effective caching:

```text
1,000 API requests
       │
       ▼
Redis Cache
       │
       ├── 900 cache hits
       │
       └── 100 cache misses
                 │
                 ▼
            Database reads
```

Illustrative numbers only.

Actual improvement depends on workload, cache effectiveness and infrastructure.

### Benefits

- Reduced database load.
- Lower response latency in suitable workloads.
- Improved scalability.
- Reduced repeated computation.
- Better handling of read-heavy workloads.

### Costs and risks

- Stale information.
- Cache invalidation complexity.
- Additional memory consumption.
- Cache misses.
- Cache stampedes.
- Operational complexity.

**Caching is an engineering trade-off, not free performance.**

---

# 🧊 D03 — Caching Patterns

# 6. Cache-Aside Pattern

This is one of the most common caching strategies.

It is also called lazy loading.

### How It Works

1. Application checks Redis.
2. If data exists, return it.
3. Otherwise, query the database.
4. Store the result in Redis.
5. Return the result.

```text
            REQUEST
               │
               ▼
         CHECK REDIS
               │
         ┌─────┴─────┐
         │           │
       FOUND       MISSING
         │           │
         ▼           ▼
       RETURN     DATABASE
                     │
                     ▼
                 REDIS SET
                     │
                     ▼
                   RETURN
```

### Python Implementation

```python
import json

class CourseCache:

    def __init__(self, redis_client, repository):
        self.redis = redis_client
        self.repository = repository

    def get_course(self, course_id):
        key = f"course:{course_id}"

        cached = self.redis.get(key)

        if cached is not None:
            return json.loads(cached)

        course = self.repository.get_course(course_id)

        if course is None:
            return None

        self.redis.set(
            key,
            json.dumps(course),
            ex=300
        )

        return course
```

### Advantages

- Simple to implement.
- Cache only stores requested information.
- Database remains the source of truth.
- Useful for read-heavy applications.

### Disadvantages

- First request may be slow.
- Cache miss increases database load.
- Invalidation must be handled.
- Concurrent misses can create a stampede.

---

# 7. Read-Through Caching

In read-through caching, the cache layer is responsible for loading missing information from the underlying data source.

```text
APPLICATION
     │
     ▼
 CACHE LAYER
     │
     ├── Cache Hit → Return Data
     │
     └── Cache Miss
              │
              ▼
          DATA SOURCE
              │
              ▼
          CACHE STORE
              │
              ▼
           RETURN
```

Difference from cache-aside:

- In cache-aside, application logic explicitly handles the cache miss and database retrieval.
- In read-through, the caching abstraction handles the loading process.

This pattern is often implemented through an application caching layer rather than assumed to be a built-in Redis feature.

---

# 8. Write-Through Caching

In write-through caching, a write updates the cache and the backing database as part of the write workflow.

Concept:

```text
        APPLICATION WRITE
                │
                ▼
           CACHE LAYER
                │
           ┌────┴────┐
           ▼         ▼
         CACHE    DATABASE
           │         │
           └────┬────┘
                ▼
             RESPONSE
```

### Advantages

- Cache can remain fresh after successful writes.
- Reads may find updated information.

### Disadvantages

- Write latency may increase.
- Failure handling becomes more complex.
- Database and cache updates are not automatically one atomic transaction.

You need a clear consistency strategy.

---

# 9. Write-Behind Caching

Also called write-back caching.

The application first updates the cache and later propagates changes to the backing database.

```text
APPLICATION
     │
     ▼
   REDIS
     │
     ▼
  WRITE QUEUE
     │
     ▼
 BACKGROUND WORKER
     │
     ▼
 DATABASE
```

### Advantages

- Can reduce synchronous write latency.
- Can batch database writes.
- Useful for suitable high-write workloads.

### Risks

- Redis failure may cause lost unpersisted updates.
- Worker failure may delay writes.
- Ordering and duplicate processing must be handled.
- Durable delivery requires appropriate persistence and recovery design.

Do not treat a simple Redis value as a durable write-behind queue.

---

# 10. Write-Around Caching

In write-around caching, writes go directly to the database.

The cache is populated later when the data is read.

```text
       APPLICATION
            │
            ▼
         DATABASE
            │
            ▼
        CACHE MISS
            │
            ▼
       CACHE POPULATED
```

Useful when:

- Data is written frequently.
- Data is not immediately read.
- Caching every write would waste memory.

---

## 10.1 Pattern Comparison

| Pattern | Read behaviour | Write behaviour |
|---|---|---|
| Cache-Aside | Application checks cache | Usually database first, then invalidate/update cache |
| Read-Through | Cache layer loads misses | Depends on implementation |
| Write-Through | Cache-backed reads | Update cache and database |
| Write-Behind | Read from cache | Cache first, database later |
| Write-Around | Cache populated on demand | Database directly |

### 🧠 Engineering Exercise

Imagine CampusFlow has:

- Course descriptions.
- Student profiles.
- Payment records.
- Real-time leaderboard scores.

Which data should be cached?

Which data should remain in the authoritative database?

There is no single universal answer.

The decision depends on freshness, access frequency, consistency, durability and business requirements.

---

# 🔄 D04 — Cache Invalidation and Consistency

# 11. The Famous Cache Invalidation Problem

Caching sounds easy until the original data changes.

Suppose:

```text
DATABASE:
Course Name = Computer Networks

REDIS:
Course Name = Computer Networks
```

Now an administrator updates the database:

```text
DATABASE:
Course Name = Advanced Computer Networks
```

But Redis still contains:

```text
REDIS:
Course Name = Computer Networks
```

What happened?

The cache is stale.

**Stale data means cached information no longer matches the current authoritative data.**

---

## 11.1 Cache Invalidation

Cache invalidation means removing or updating cached data when it is no longer valid.

A common cache-aside write workflow:

```text
ADMIN UPDATES COURSE
        │
        ▼
UPDATE DATABASE
        │
        ▼
DELETE CACHE KEY
        │
        ▼
NEXT READ
        │
        ▼
LOAD FRESH DATABASE DATA
        │
        ▼
STORE NEW CACHE VALUE
```

Python:

```python
def update_course(course_id, new_data):
    repository.update_course(course_id, new_data)

    redis_client.delete(f"course:{course_id}")
```

This is a basic example.

In real applications, database update and cache invalidation can fail independently.

A production design must account for that.

---

# 12. Cache Expiration and TTL

TTL means Time To Live.

It specifies how long a key remains available before expiration.

Example:

```redis
SET course:101 "Computer Networks" EX 300
```

The key expires after 300 seconds.

Python:

```python
redis_client.set(
    "course:101",
    "Computer Networks",
    ex=300
)
```

### Why Use TTL?

Because data changes over time.

TTL limits how long old cached values can remain available without an explicit invalidation.

But TTL is not a complete consistency strategy.

A five-minute TTL still allows five minutes of staleness.

---

# 13. Cache Stampede

Imagine a popular course cache expires.

10,000 students request the same course simultaneously.

```text
             10,000 REQUESTS
                    │
                    ▼
              CACHE MISS
                    │
           ┌────────┼────────┐
           ▼        ▼        ▼
        QUERY     QUERY    QUERY
        DATABASE  DATABASE DATABASE
           │        │        │
           └────────┼────────┘
                    ▼
             DATABASE OVERLOAD
```

This is a cache stampede.

### Prevention Strategies

1. Request coalescing.
2. Lock-based cache refresh.
3. Early refresh.
4. Stale-while-revalidate.
5. TTL jitter.
6. Background refresh.

### TTL Jitter

Instead of giving every key exactly 300 seconds:

```python
import random

ttl = 300 + random.randint(-30, 30)

redis_client.set(
    "course:101",
    "Computer Networks",
    ex=ttl
)
```

This spreads expiration times.

It does not independently solve a stampede for one very popular key.

---

# 14. Cache Penetration

A cache penetration problem occurs when requests repeatedly ask for data that does not exist.

Example:

```text
GET student:999999
GET student:999998
GET student:999997
```

Each request misses the cache and reaches the database.

### Solutions

- Validate identifiers.
- Use short-lived negative caching where appropriate.
- Use Bloom filters where suitable.
- Apply request limits.
- Detect abnormal access patterns.

### Negative Caching

You may temporarily cache the fact that a record does not exist.

```python
redis_client.set(
    "student:999999",
    "__NOT_FOUND__",
    ex=30
)
```

Your application must distinguish this marker from actual student data.

Never use a marker that could collide with valid application values.

---

# 15. Cache Avalanche

A cache avalanche occurs when many cache entries expire or become unavailable around the same time, potentially causing a large burst of backend requests.

```text
CACHE KEYS
   │
   ├── course:1
   ├── course:2
   ├── course:3
   ├── course:4
   └── course:5

All expire together
        │
        ▼
Huge database traffic
```

Possible prevention:

- TTL jitter.
- Controlled warm-up.
- Gradual refresh.
- Backend protection.
- Request coalescing.
- Monitoring.

### Three Problems Compared

| Problem | Main issue | Common mitigation |
|---|---|---|
| Cache stampede | Many requests rebuild one missing key | Coalescing or locking |
| Cache penetration | Repeated requests for nonexistent data | Negative caching and validation |
| Cache avalanche | Many keys expire or fail together | TTL jitter and controlled refresh |

---

# 16. Cache Versioning

Another useful strategy is versioned keys.

Example:

```text
course:v1:101
course:v2:101
```

When the data model changes, the application can use a new namespace.

Advantages:

- Avoids some old-format conflicts.
- Supports controlled migrations.
- Makes cache invalidation easier in some architectures.

But old keys still need expiration or cleanup.

---

# 🚦 D05 — Rate Limiting

# 17. What Is Rate Limiting?

Imagine a website receives 100,000 requests from one user in a few seconds.

What happens?

- Server resources get consumed.
- Other users may experience delays.
- Expensive endpoints may become overloaded.
- Abuse becomes easier.

Rate limiting controls how frequently a client can perform an operation.

Example:

```text
Maximum 100 requests per minute
per authenticated user
```

If the user exceeds the limit, the application rejects or delays additional requests.

---

# 18. Fixed Window Counter

This is one of the simplest rate-limiting strategies.

Rule:

Allow at most 100 requests in each 60-second window.

Redis key:

```text
rate:user:101:minute:timestamp
```

Concept:

```text
Minute Window
┌──────────────────────────────┐
│ Request 1                    │
│ Request 2                    │
│ Request 3                    │
│ ...                          │
│ Request 100                  │
└──────────────────────────────┘

Request 101 → REJECTED
```

### Python Implementation

```python
import time

def fixed_window_limit(
    redis_client,
    user_id,
    limit=100,
    window=60
):
    now = int(time.time())

    window_id = now // window

    key = f"rate:{user_id}:{window_id}"

    count = redis_client.incr(key)

    if count == 1:
        redis_client.expire(key, window + 1)

    return count <= limit
```

### Problem

Fixed windows have boundary bursts.

A user may send 100 requests at the end of one window and another 100 at the start of the next.

This means 200 requests can happen in a very short period around the boundary.

---

# 19. Sliding Window Log

This strategy tracks individual request timestamps.

Imagine a 60-second moving window.

At every request:

1. Remove old timestamps.
2. Count recent requests.
3. Reject if the limit is reached.
4. Otherwise add the current timestamp.

Concept:

```text
CURRENT TIME
     │
     ▼
┌─────────────────────────┐
│ Last 60 seconds         │
│                         │
│ 10:00:01  Request       │
│ 10:00:08  Request       │
│ 10:00:21  Request       │
│ 10:00:42  Request       │
└─────────────────────────┘
```

Redis Sorted Sets are useful for this pattern.

Use timestamps as scores and unique request identifiers as members.

A correct implementation must make removal, counting and insertion atomic.

Lua scripts are one way to do that.

---

# 20. Token Bucket Algorithm

This is a popular rate-limiting algorithm.

Imagine you have a bucket containing tokens.

Each request consumes one token.

Tokens are periodically added back.

```text
         TOKEN REFILL
              │
              ▼
       ┌─────────────┐
       │ ● ● ● ● ●   │
       │ ● ● ●       │
       │             │
       └──────┬──────┘
              │
         REQUEST ARRIVES
              │
         ┌────┴────┐
         │         │
      TOKEN     NO TOKEN
      EXISTS
         │         │
         ▼         ▼
      ALLOW      REJECT
```

Parameters:

- Bucket capacity.
- Refill rate.
- Current token count.
- Last refill timestamp.

Example:

```text
Capacity: 10 tokens
Refill rate: 2 tokens/second
```

A user can make a short burst of requests up to available capacity while maintaining the long-term refill rate.

---

# 21. Leaky Bucket Algorithm

Imagine water entering a bucket.

Water leaves at a controlled rate.

Even if requests arrive rapidly, processing is regulated.

```text
Incoming Requests
   ↓ ↓ ↓ ↓ ↓
┌──────────────┐
│   QUEUE      │
│              │
│   Request A  │
│   Request B  │
│   Request C  │
└──────┬───────┘
       │
       ▼
 Controlled Output
```

This is useful for smoothing bursts.

Different implementations exist:

- Queue-based leaky bucket.
- Traffic-shaping leaky bucket.

Do not assume every leaky-bucket implementation is identical.

---

# 22. Rate-Limiting Algorithm Comparison

| Algorithm | Main idea | Burst handling |
|---|---|---|
| Fixed Window | Counter per time window | Boundary bursts possible |
| Sliding Window Log | Store request timestamps | Accurate rolling-window control |
| Sliding Window Counter | Estimate rolling count | Lower storage than full log |
| Token Bucket | Tokens refill over time | Allows controlled bursts |
| Leaky Bucket | Regulate outgoing flow | Smooths traffic |

### Engineering Decision

Choose based on:

- Accuracy requirement.
- Request volume.
- Memory usage.
- Allowed burst behaviour.
- Complexity.
- Distributed consistency.

---

# 23. Atomic Rate Limiting with Lua

Here is a critical concept.

Suppose your code does:

```text
1. Read counter
2. Check limit
3. Increment counter
```

Two requests may execute simultaneously.

```text
REQUEST A             REQUEST B
    │                     │
    ▼                     ▼
READ = 99             READ = 99
    │                     │
    ▼                     ▼
ALLOW                 ALLOW
    │                     │
    ▼                     ▼
WRITE 100             WRITE 100
```

Both requests were allowed, even though the limit should have been respected.

This is a race condition.

### Solution: Atomic Operation

Lua scripts execute atomically within Redis command execution.

Example fixed-window script:

```lua
local current = redis.call("INCR", KEYS[1])

if current == 1 then
    redis.call("EXPIRE", KEYS[1], ARGV[1])
end

if current > tonumber(ARGV[2]) then
    return 0
end

return 1
```

Python:

```python
rate_limit_script = """
local current = redis.call("INCR", KEYS[1])

if current == 1 then
    redis.call("EXPIRE", KEYS[1], ARGV[1])
end

if current > tonumber(ARGV[2]) then
    return 0
end

return 1
"""

script = redis_client.register_script(rate_limit_script)

allowed = script(
    keys=["rate:user:101"],
    args=[60, 100]
)

print(bool(allowed))
```

This example provides an atomic fixed-window counter.

It assumes the key is dedicated to this rate-limiting purpose and that the expiry is correctly maintained.

---

# 🔐 D06 — Session Management

# 24. What Is a Session?

Imagine tum college portal par login karte ho.

You enter:

```text
Username: Aman
Password: ********
```

Server verifies your identity.

But how does the website remember that you are logged in when you open another page?

It needs a way to maintain your authenticated state.

That is where sessions come in.

A session represents server-side state associated with a user's interaction with an application.

---

# 25. How Session Management Works

```text
USER
 │
 ▼
LOGIN REQUEST
 │
 ▼
SERVER VALIDATES CREDENTIALS
 │
 ▼
GENERATE SESSION ID
 │
 ▼
STORE SESSION IN REDIS
 │
 ▼
SEND SESSION COOKIE
 │
 ▼
USER MAKES NEXT REQUEST
 │
 ▼
SERVER READS SESSION ID
 │
 ▼
LOOKUP SESSION IN REDIS
 │
 ▼
VALIDATE SESSION
 │
 ▼
ALLOW REQUEST
```

Example Redis key:

```text
session:random-session-id
```

Stored information may include:

```json
{
  "user_id": "101",
  "role": "student",
  "created_at": 1790000000
}
```

Avoid storing passwords or unnecessary sensitive information in sessions.

---

# 26. Session Creation

Python example:

```python
import json
import secrets

def create_session(redis_client, user_id, role):
    session_id = secrets.token_urlsafe(32)

    session_data = {
        "user_id": str(user_id),
        "role": role
    }

    redis_client.set(
        f"session:{session_id}",
        json.dumps(session_data),
        ex=1800
    )

    return session_id
```

This creates a random session identifier and stores its associated data for 30 minutes.

In production, configure secure cookie attributes and ensure the session identifier is never exposed through logs or URLs.

---

# 27. Session Validation

```python
import json

def get_session(redis_client, session_id):
    if not session_id:
        return None

    key = f"session:{session_id}"

    data = redis_client.get(key)

    if data is None:
        return None

    return json.loads(data)
```

Example:

```python
session = get_session(
    redis_client,
    session_id
)

if session:
    print("Authenticated:", session["user_id"])
else:
    print("Invalid session")
```

---

# 28. Session Expiration

Sessions should not remain active forever unless the application deliberately supports that behaviour.

Possible expiration policies:

### Absolute Expiration

Session expires after a fixed duration from creation.

Example:

```text
Created: 10:00 AM
Expires: 10:30 AM
```

### Idle Expiration

Session expires after a period of inactivity.

Example:

```text
Last activity: 10:00 AM
Idle timeout: 30 minutes
```

A new request may refresh the expiration if the session is still valid.

### Session Revocation

When a user logs out:

```python
redis_client.delete(f"session:{session_id}")
```

### Security Considerations

- Use cryptographically secure session identifiers.
- Never expose session tokens in logs.
- Use HTTPS.
- Configure Secure and HttpOnly cookies.
- Configure appropriate SameSite behaviour.
- Consider CSRF protections.
- Rotate session identifiers after authentication or privilege changes.
- Enforce server-side expiration.
- Revoke sessions after logout or security events.
- Consider session fixation and theft risks.

Redis-backed sessions do not automatically make authentication secure.

---

# 29. Session Storage Architecture

```text
              USER
                │
                ▼
          FRONTEND / BROWSER
                │
                ▼
            API SERVER
                │
                ▼
          SESSION SERVICE
                │
                ▼
              REDIS
                │
                ▼
         SESSION VALIDATION
```

### Project Extension

Build a Session Manager with:

- Login session creation.
- Session retrieval.
- Session expiration.
- Logout.
- Session revocation.
- User session listing.
- Concurrent session management.
- Security event logging.

---

# ⚙️ D07 — Transactions, Atomicity and Lua

# 30. What Is a Transaction?

Imagine a bank transfer.

Aman sends ₹500 to Rahul.

The system must:

1. Deduct ₹500 from Aman.
2. Add ₹500 to Rahul.

What if the first operation succeeds but the second fails?

Money disappears from the application state.

That is why transaction design matters.

---

# 31. Redis MULTI and EXEC

Redis supports transactions using:

```text
MULTI
EXEC
DISCARD
WATCH
```

Concept:

```redis
MULTI
INCR account:aman
DECR account:rahul
EXEC
```

Commands queued after `MULTI` execute when `EXEC` is issued.

### Important

Redis transactions do not provide traditional relational-database rollback semantics.

If a command encounters a runtime error during execution, other queued commands are not automatically rolled back.

Understanding this difference is essential.

---

# 32. WATCH and Optimistic Locking

Suppose two users attempt to update the same value.

Both read:

```text
Stock = 10
```

Both calculate:

```text
Stock = 9
```

Without coordination, one update may overwrite the other.

`WATCH` enables optimistic concurrency control.

Concept:

```text
WATCH KEY
    │
    ▼
READ CURRENT VALUE
    │
    ▼
CALCULATE UPDATE
    │
    ▼
MULTI
    │
    ▼
QUEUE UPDATE
    │
    ▼
EXEC
```

If a watched key changes before `EXEC`, the transaction is aborted.

Example:

```redis
WATCH inventory:course101

GET inventory:course101

MULTI

DECR inventory:course101

EXEC
```

A complete application must handle an aborted transaction and decide whether to retry.

---

# 33. Atomicity vs Isolation vs Durability

These terms are often confused.

| Property | Meaning |
|---|---|
| Atomicity | Operations execute as one indivisible operation in the relevant execution model |
| Isolation | Concurrent operations do not interfere in prohibited ways |
| Durability | Committed data survives failures according to persistence guarantees |

Redis transaction behaviour should not be assumed to be equivalent to a fully featured relational database transaction.

Persistence and replication settings also affect durability guarantees.

---

# 34. Redis Lua Scripting

Lua scripts allow multiple Redis operations to execute atomically.

Why useful?

Suppose you need:

1. Check inventory.
2. Verify availability.
3. Decrease inventory.
4. Return result.

These steps should not be separated by application network round trips.

### Inventory Example

```lua
local stock = tonumber(
    redis.call("GET", KEYS[1]) or "0"
)

local quantity = tonumber(ARGV[1])

if quantity <= 0 then
    return -1
end

if stock < quantity then
    return 0
end

redis.call(
    "DECRBY",
    KEYS[1],
    quantity
)

return 1
```

Python:

```python
reserve_script = """
local stock = tonumber(
    redis.call("GET", KEYS[1]) or "0"
)

local quantity = tonumber(ARGV[1])

if quantity <= 0 then
    return -1
end

if stock < quantity then
    return 0
end

redis.call(
    "DECRBY",
    KEYS[1],
    quantity
)

return 1
"""

script = redis_client.register_script(reserve_script)

result = script(
    keys=["inventory:course101"],
    args=[2]
)

if result == 1:
    print("Reserved")
elif result == 0:
    print("Insufficient stock")
else:
    print("Invalid quantity")
```

### Important Lua Rules

- Keep scripts efficient.
- Validate inputs.
- Understand script execution time.
- Use keys explicitly.
- In Redis Cluster, keys used together must satisfy cluster key-slot requirements.
- Avoid long-running scripts.
- Understand script caching and deployment behaviour.

Redis Functions are another server-side programmability mechanism worth studying after Lua scripts.

---

# 35. Idempotency

Imagine a user clicks "Buy" twice.

Or the application retries a request after a timeout.

Should the same purchase be processed twice?

Usually not.

An idempotent operation can be repeated without producing additional unintended effects.

Example:

```text
Request ID: order-101
```

Before processing, check whether the request was already handled.

Concept:

```text
REQUEST ARRIVES
      │
      ▼
CHECK IDEMPOTENCY KEY
      │
  ┌───┴────┐
  │        │
EXISTS   MISSING
  │        │
  ▼        ▼
RETURN   PROCESS
RESULT   REQUEST
```

Example Redis key:

```text
idempotency:order-101
```

An idempotency implementation should atomically claim the request and store a result or status.

A simple `GET` followed by `SET` is not sufficient under concurrency.

Use an atomic creation mechanism such as `SET ... NX`, or a Lua script for more complex workflows.

---

# 🚀 D08 — Pipelining and Performance

# 36. What Is Pipelining?

Imagine tum restaurant mein ho.

You order one item.

Wait.

Then order the next.

Wait.

Then order another.

This creates unnecessary waiting.

Now imagine sending several orders together.

That's the basic idea of pipelining.

Redis pipelining sends multiple commands without waiting for each individual response.

```text
WITHOUT PIPELINING

Application → Redis → Response
Application → Redis → Response
Application → Redis → Response


WITH PIPELINING

Application ── Commands 1, 2, 3 ──► Redis
Application ◄── Responses 1, 2, 3 ── Redis
```

---

# 37. Why Does Pipelining Improve Performance?

Suppose each network round trip takes 5 milliseconds.

For 100 sequential operations, network waiting can become significant.

Pipelining reduces the number of round trips.

But note:

- It does not make each Redis command inherently faster.
- It does not eliminate command execution cost.
- It may increase response buffering.
- Very large pipelines can consume memory.

---

# 38. Python Pipeline

```python
pipe = redis_client.pipeline()

for student_id in range(1, 101):
    pipe.set(
        f"student:{student_id}:status",
        "active"
    )

results = pipe.execute()

print(len(results))
```

### Transaction Behaviour

By default, redis-py pipelines commonly use transactional behaviour.

If you want a non-transactional pipeline:

```python
pipe = redis_client.pipeline(transaction=False)
```

Understand the difference.

A pipeline is a transport optimisation.

A transaction is an execution-semantics feature.

They are not the same concept.

---

# 39. Node.js Pipelining

Node-redis supports auto-pipelining for suitable commands issued within the same event-loop tick.

Example:

```javascript
const operations = [];

for (let i = 1; i <= 100; i++) {
    operations.push(
        client.set(`student:${i}:status`, "active")
    );
}

const results = await Promise.all(operations);

console.log(results.length);
```

The client may automatically pipeline suitable commands.

Do not assume every group of asynchronous commands is automatically a Redis transaction.

For explicit command batching and transaction semantics, study the node-redis multi/exec APIs.

---

# 40. Performance Measurement

Do not say:

"My code is fast."

Measure it.

Useful metrics:

- Average latency.
- Median latency.
- p95 latency.
- p99 latency.
- Throughput.
- Error rate.
- Connection count.
- Cache hit ratio.
- Payload size.

### Latency Percentiles

Suppose 100 requests are measured.

- p50 = 5 ms
- p95 = 20 ms
- p99 = 50 ms

Interpretation:

- 50% of requests completed in 5 ms or less.
- 95% completed in 20 ms or less.
- 99% completed in 50 ms or less.

The slowest requests matter too.

A good benchmark must use realistic payloads and workload patterns.

---

# 📬 D09 — Background Jobs and Queues

# 41. What Is a Background Job?

Imagine a student uploads an assignment.

The application needs to:

1. Save the submission.
2. Generate a confirmation email.
3. Scan the uploaded file.
4. Update statistics.
5. Notify the teacher.

Should the user wait for every operation to finish?

Not necessarily.

Some work can happen in the background.

A background job is a task that is executed outside the immediate request-response path.

---

# 42. Queue Architecture

```text
               USER
                 │
                 ▼
            API SERVER
                 │
                 ▼
            CREATE JOB
                 │
                 ▼
             REDIS QUEUE
                 │
          ┌──────┴──────┐
          ▼             ▼
       WORKER 1      WORKER 2
          │             │
          ▼             ▼
      PROCESS JOB   PROCESS JOB
          │             │
          └──────┬──────┘
                 ▼
           JOB COMPLETED
```

### Example Jobs

- Send email.
- Generate PDF.
- Process uploaded image.
- Create report.
- Send notifications.
- Synchronise data.

---

# 43. Basic Redis Queue with Lists

Redis Lists can implement simple queue patterns.

Producer:

```python
import json

job = {
    "id": "job-101",
    "type": "send_email",
    "user_id": "101"
}

redis_client.rpush(
    "jobs:pending",
    json.dumps(job)
)
```

Worker:

```python
import json

while True:
    item = redis_client.blpop(
        "jobs:pending",
        timeout=5
    )

    if item is None:
        continue

    _, raw_job = item

    job = json.loads(raw_job)

    print("Processing:", job)
```

This demonstrates a basic queue.

But it has an important weakness:

**If the worker removes a job and crashes before processing it, the job may be lost from the queue.**

A production system needs recovery semantics.

---

# 44. Reliable Queue Design

A simple improvement is to move jobs into a processing list before handling them.

Concept:

```text
PENDING QUEUE
      │
      ▼
WORKER CLAIMS JOB
      │
      ▼
PROCESSING QUEUE
      │
      ▼
EXECUTE JOB
      │
      ▼
SUCCESS?
  ┌───┴────┐
  │        │
 YES       NO
  │        │
  ▼        ▼
REMOVE   RETRY / DEAD LETTER
```

Redis commands such as `LMOVE` can support moving an item between lists.

However, production-grade reliable processing also needs:

- Job identifiers.
- Duplicate detection.
- Acknowledgement.
- Processing leases or visibility timeouts.
- Stale-job recovery.
- Retry limits.
- Dead-letter handling.
- Idempotent workers.

A processing list alone does not solve every failure scenario.

---

# 45. Retry and Dead-Letter Queues

Suppose a job fails.

Should we retry it forever?

No.

Some failures are permanent.

Example:

- Invalid email address.
- Missing file.
- Unsupported format.

Repeated retries will not fix those problems.

### Retry Strategy

```text
JOB FAILED
    │
    ▼
RETRY COUNT
    │
    ├── Below Limit
    │       │
    │       ▼
    │    RETRY LATER
    │
    └── Limit Reached
            │
            ▼
       DEAD-LETTER QUEUE
```

Dead-letter queues store jobs that cannot be processed successfully after the configured retry policy.

They support investigation and controlled reprocessing.

---

# 46. Backpressure

Imagine 100,000 jobs are arriving but workers can process only 1,000 per minute.

The queue keeps growing.

This is a backpressure problem.

Possible solutions:

- Limit job submission.
- Increase worker capacity.
- Prioritise jobs.
- Reject low-priority work.
- Apply rate limits.
- Monitor queue depth.
- Pause upstream producers.

**A queue does not magically create processing capacity.**

It only stores work until workers can process it.

---

# 🌊 D10 — Redis Streams and Event Processing

# 47. What Are Redis Streams?

Redis Streams are an append-oriented data structure used for event and message processing.

Imagine a college notice board.

Whenever something happens, a new event is added:

```text
10:00 — Student registered
10:05 — Assignment submitted
10:10 — Course completed
10:15 — Certificate generated
```

A Stream stores ordered entries with identifiers.

Concept:

```text
course:events
     │
     ├── 1710000000000-0
     │       └── student_registered
     │
     ├── 1710000000001-0
     │       └── assignment_submitted
     │
     └── 1710000000002-0
             └── course_completed
```

---

# 48. Adding Stream Events

Redis command:

```redis
XADD course:events * type student_registered student_id 101
```

Python:

```python
event_id = redis_client.xadd(
    "course:events",
    {
        "type": "student_registered",
        "student_id": "101"
    }
)

print(event_id)
```

The `*` asks Redis to generate an entry ID.

---

# 49. Reading Stream Events

```redis
XRANGE course:events - +
```

Python:

```python
events = redis_client.xrange(
    "course:events",
    min="-",
    max="+"
)

for event_id, fields in events:
    print(event_id, fields)
```

### Important

`XRANGE` retrieves entries from the stream.

It does not create consumer-group delivery or acknowledgement semantics.

---

# 50. Consumer Groups

Imagine a restaurant receives 100 orders.

Instead of one worker processing every order, several workers share the work.

Redis Streams support consumer groups.

```text
             EVENT STREAM
                  │
                  ▼
            CONSUMER GROUP
                  │
         ┌────────┼────────┐
         ▼        ▼        ▼
      Worker A Worker B Worker C
         │        │        │
         ▼        ▼        ▼
       Events   Events   Events
```

Create group:

```redis
XGROUP CREATE course:events course-workers 0 MKSTREAM
```

Read events:

```redis
XREADGROUP GROUP course-workers worker-1 COUNT 10 BLOCK 5000 STREAMS course:events >
```

The `>` identifier requests messages that have not previously been delivered to a consumer in that group.

---

# 51. Acknowledgement

After successful processing, the consumer acknowledges the message.

```redis
XACK course:events course-workers 1710000000000-0
```

Acknowledgement removes the message from the group's pending-entry list.

It does not delete the event from the stream itself.

### Why Is Acknowledgement Important?

Suppose worker crashes.

The message may remain pending.

Another worker can inspect and recover pending work using appropriate recovery commands.

---

# 52. Pending Entries and Recovery

Useful commands:

```redis
XPENDING course:events course-workers
```

Inspect pending messages:

```redis
XPENDING course:events course-workers - + 10
```

Claim an abandoned message:

```redis
XCLAIM course:events course-workers worker-2 60000 1710000000000-0
```

The actual recovery policy must consider:

- Consumer health.
- Idle time.
- Processing duration.
- Duplicate processing.
- Acknowledgement behaviour.

A worker may finish processing but crash before acknowledging.

Therefore, consumers should be idempotent.

---

# 53. Stream Retention

Streams can grow indefinitely if entries are never removed.

Redis supports trimming.

Example:

```redis
XADD course:events MAXLEN ~ 10000 * type activity
```

This approximately limits the retained number of entries.

Another approach:

```redis
XTRIM course:events MAXLEN ~ 10000
```

Choose retention based on recovery and replay requirements.

Do not delete events before consumers have had a reasonable opportunity to process them.

---

# 54. Redis Streams vs Lists

| Feature | Lists | Streams |
|---|---|---|
| Basic queue | Yes | Yes |
| Event identifiers | Not inherent | Yes |
| Consumer groups | No native group abstraction | Yes |
| Acknowledgement | Must be designed | Built-in group acknowledgement |
| Pending message tracking | Must be designed | Yes |
| Event history | Limited by list operations | Native append-oriented model |
| Replay | Application-managed | Supported through IDs and stream reads |

---

# 📢 D11 — Redis Pub/Sub

# 55. What Is Pub/Sub?

Pub/Sub means Publish/Subscribe.

Imagine a teacher announces:

"Tomorrow's class is cancelled."

All students currently listening receive the announcement.

The teacher does not need to contact every student individually.

Redis Pub/Sub follows a similar model.

```text
            PUBLISHER
                │
                ▼
         CHANNEL: notices
                │
       ┌────────┼────────┐
       ▼        ▼        ▼
    Subscriber Subscriber Subscriber
       A         B         C
```

---

# 56. Publishing a Message

```redis
PUBLISH notices "Class cancelled tomorrow"
```

Python:

```python
redis_client.publish(
    "notices",
    "Class cancelled tomorrow"
)
```

Subscribe:

```redis
SUBSCRIBE notices
```

Python:

```python
pubsub = redis_client.pubsub()

pubsub.subscribe("notices")

for message in pubsub.listen():
    if message["type"] == "message":
        print(message["data"])
```

In production, run the subscriber loop in an appropriate worker or dedicated task.

---

# 57. Pub/Sub Characteristics

Redis Pub/Sub is designed for live message delivery.

Important characteristics:

- Messages are delivered to active subscribers.
- Messages are not stored as a durable event history.
- Offline subscribers do not automatically receive old messages.
- Delivery is not equivalent to a persistent queue.
- Applications must handle subscriber lifecycle and reconnect behaviour.

Example use cases:

- Live notifications.
- Dashboard updates.
- Presence signals.
- Temporary coordination messages.

---

# 58. Pub/Sub vs Streams

This difference is extremely important.

| Feature | Pub/Sub | Streams |
|---|---|---|
| Message retention | No durable message history | Entries retained in stream |
| Offline subscriber recovery | No automatic replay | Possible through stored entries |
| Consumer groups | No | Yes |
| Acknowledgement | No | Yes |
| Event history | No | Yes |
| Typical use | Live broadcast | Event processing |

### Engineering Decision

Use Pub/Sub when you need live broadcast and can tolerate missed messages.

Use Streams when you need stored events, consumer groups, acknowledgement and recovery.

Do not use Pub/Sub as a replacement for a durable job queue.

---

# 🔒 D12 — Distributed Coordination and Locks

# 59. What Is a Distributed System?

Imagine CampusFlow runs on three application servers.

```text
          LOAD BALANCER
                │
       ┌────────┼────────┐
       ▼        ▼        ▼
     SERVER A SERVER B SERVER C
       │        │        │
       └────────┼────────┘
                ▼
              REDIS
```

All servers may attempt to perform the same operation.

How can they coordinate?

This is where distributed coordination becomes important.

---

# 60. What Is a Distributed Lock?

A lock is a mechanism used to control access to a shared resource.

Imagine only one student can reserve the final available seat.

Without coordination:

```text
SERVER A             SERVER B
   │                    │
   ▼                    ▼
Check stock = 1     Check stock = 1
   │                    │
   ▼                    ▼
Reserve              Reserve
```

Both may believe the seat is available.

A lock can help coordinate access.

---

# 61. Basic Redis Lock

A basic Redis lock can use:

```redis
SET lock:course101 random-token NX PX 10000
```

Understand each part:

| Component | Meaning |
|---|---|
| SET | Store a key |
| lock:course101 | Lock key |
| random-token | Unique ownership token |
| NX | Only set if key does not exist |
| PX 10000 | Expire after 10,000 milliseconds |

If the command succeeds, the caller acquired the lock.

If the key already exists, acquisition fails.

---

# 62. Why Is the Ownership Token Necessary?

Imagine:

1. Server A acquires the lock.
2. Server A pauses for a long time.
3. Lock expires.
4. Server B acquires a new lock.
5. Server A resumes and tries to release the lock.

If Server A simply deletes the key, it may delete Server B's lock.

That is dangerous.

The lock must be released only if the stored token matches the owner's token.

Lua release script:

```lua
if redis.call("GET", KEYS[1]) == ARGV[1] then
    return redis.call("DEL", KEYS[1])
end

return 0
```

Python:

```python
release_lock_script = """
if redis.call("GET", KEYS[1]) == ARGV[1] then
    return redis.call("DEL", KEYS[1])
end

return 0
"""

release = redis_client.register_script(
    release_lock_script
)
```

---

# 63. Lock Expiration and Failure

Why should a lock expire?

Because a server might crash while holding it.

Without expiration, the lock could remain forever.

But expiration creates another problem.

What if the original owner is still working after its lock expires?

Two servers may now execute the critical section simultaneously.

### Important Concept: Fencing Tokens

A fencing token is a monotonically increasing value associated with lock ownership.

A downstream resource can reject operations carrying an older token.

This helps prevent a paused, outdated lock holder from modifying a protected resource after a newer owner has taken control.

A simple Redis lock does not automatically provide fencing guarantees.

---

# 64. Distributed Lock Engineering Rules

- Use unique ownership tokens.
- Set a sensible expiry.
- Release only when the token matches.
- Keep critical sections bounded.
- Understand lease expiration.
- Handle network timeouts.
- Handle client pauses.
- Consider fencing tokens for critical resources.
- Do not assume a lock guarantees correctness in every failure scenario.

### What About Redlock?

Redlock is a distributed locking algorithm proposed for Redis deployments using multiple independent Redis masters.

It has specific assumptions and limitations.

It is not a universal solution to distributed consistency.

Before using distributed locks for high-value business operations, study the failure model and determine whether database constraints, conditional writes or another coordination mechanism provides stronger correctness.

---

# 🏢 D13 — Backend Framework Integration

# 65. Redis with FastAPI

FastAPI is a Python framework used to build APIs.

Imagine creating a course endpoint.

```text
GET /courses/101
```

We want:

1. Check Redis.
2. If available, return cached data.
3. Otherwise, fetch from the database.
4. Cache the result.
5. Return response.

### Example Project Structure

```text
fastapi-redis-app/
│
├── app/
│   ├── main.py
│   ├── redis_client.py
│   ├── routes/
│   │   └── courses.py
│   ├── services/
│   │   └── course_service.py
│   └── repositories/
│       └── course_repository.py
│
├── tests/
├── requirements.txt
└── README.md
```

### Redis Client

```python
import redis.asyncio as redis

redis_client = redis.from_url(
    "redis://localhost:6379",
    decode_responses=True
)
```

### FastAPI Endpoint

```python
from fastapi import FastAPI

app = FastAPI()

@app.get("/health/redis")
async def redis_health():
    try:
        result = await redis_client.ping()

        return {
            "redis": "healthy",
            "response": result
        }

    except redis.RedisError:
        return {
            "redis": "unavailable"
        }
```

This demonstrates an asynchronous Redis health endpoint.

A production application should manage client lifecycle using application startup and shutdown mechanisms rather than leaving resources unmanaged.

---

# 66. Redis with Express.js

Node.js applications can use Redis through node-redis.

Example:

```javascript
const express = require("express");
const { createClient } = require("redis");

const app = express();

const redis = createClient({
    url: "redis://localhost:6379"
});

redis.on("error", console.error);

async function start() {
    await redis.connect();

    app.get("/health/redis", async (req, res) => {
        try {
            const result = await redis.ping();

            res.json({
                redis: "healthy",
                response: result
            });

        } catch (error) {
            res.status(503).json({
                redis: "unavailable"
            });
        }
    });

    app.listen(3000);
}

start().catch(console.error);
```

This is a learning example. Production code should include graceful shutdown and avoid exposing internal error details.

---

# 67. Redis in API Architecture

Consider a cached course endpoint.

```text
               CLIENT
                  │
                  ▼
             API REQUEST
                  │
                  ▼
             FASTAPI / EXPRESS
                  │
                  ▼
             COURSE SERVICE
                  │
                  ▼
              CACHE LAYER
                  │
             ┌────┴────┐
             ▼         ▼
           REDIS    DATABASE
```

### Engineering Considerations

- What happens if Redis is unavailable?
- Should the endpoint fall back to the database?
- How much additional database load can fallback create?
- Should the endpoint return stale data?
- How will cache invalidation happen?
- How will cache errors be monitored?

A good application defines these behaviours before production.

---

# 📈 D14 — Observability, Monitoring and Reliability

# 68. What Is Observability?

Imagine your application is running.

Users report:

"The dashboard is slow."

But you don't know why.

Possible reasons:

- Redis latency.
- Database latency.
- Network problems.
- High request volume.
- Large payloads.
- Application CPU usage.
- Connection exhaustion.

Observability helps you understand the internal behaviour of a system through its outputs.

Three important pillars:

```text
          OBSERVABILITY
                │
      ┌─────────┼─────────┐
      ▼         ▼         ▼
    LOGS     METRICS    TRACES
      │         │         │
      ▼         ▼         ▼
   Events    Numbers   Request Flow
```

---

# 69. Logging

Logs describe events.

Example:

```text
INFO  Redis connected
INFO  Cache hit
WARNING Cache miss
ERROR  Redis timeout
```

Useful log fields:

- Timestamp.
- Severity.
- Service name.
- Request ID.
- Operation.
- Error category.
- Duration.

Do not log passwords, session tokens or private data.

---

# 70. Metrics

Metrics are numerical measurements.

Important Redis application metrics:

| Metric | What it tells you |
|---|---|
| Cache hit ratio | How often cached data is found |
| Cache miss count | How often backend fallback occurs |
| Redis latency | Time spent waiting for Redis |
| Connection count | Active client connections |
| Queue depth | Pending jobs |
| Job processing time | Worker performance |
| Error rate | Failure frequency |
| Stream pending count | Unacknowledged consumer-group entries |

### Queue Depth

Suppose:

```text
Pending Jobs = 5,000
Processed Jobs Per Minute = 500
```

You should investigate whether incoming work is exceeding processing capacity.

### Stream Pending Count

A large pending count may indicate:

- Consumer failures.
- Slow processing.
- Missing acknowledgements.
- Insufficient worker capacity.

---

# 71. Distributed Tracing

A single user request may travel through multiple services.

```text
USER REQUEST
     │
     ▼
API GATEWAY
     │
     ▼
COURSE SERVICE
     │
     ├── Redis lookup
     │
     └── Database query
     │
     ▼
RESPONSE
```

Distributed tracing helps identify where time is being spent.

Example:

```text
Total request: 80 ms

API processing: 10 ms
Redis lookup:    5 ms
Database query:  55 ms
Serialization:  10 ms
```

Now you know that the database query is the main bottleneck.

Without measurement, you might waste time optimising Redis unnecessarily.

---

# 72. Graceful Degradation

What happens if Redis becomes unavailable?

A robust application should have an intentional failure strategy.

Example:

```text
          REDIS FAILURE
                │
                ▼
          APPLICATION
                │
          ┌─────┴─────┐
          ▼           ▼
      CACHE ONLY   CRITICAL STATE
      OPERATION    OPERATION
          │           │
          ▼           ▼
      MAY FALL     MAY NEED
      BACK TO DB   FAIL CLOSED
```

For a non-critical cached course description, database fallback may be acceptable.

For a security-sensitive rate limit or coordination operation, silently bypassing Redis may be dangerous.

### Fail Open vs Fail Closed

**Fail Open:**

Allow the operation when the dependency fails.

**Fail Closed:**

Reject the operation when the dependency fails.

Neither is universally correct.

Choose based on the business and security consequences.

---

# 73. Circuit Breakers

Imagine Redis is failing repeatedly.

Your application continues sending requests.

Those requests time out.

Resources get consumed.

A circuit breaker can temporarily stop calls to an unhealthy dependency.

Concept:

```text
          CLOSED
             │
        Failures Rise
             │
             ▼
           OPEN
             │
        Wait Period
             │
             ▼
         HALF-OPEN
          /      \
         ▼        ▼
      SUCCESS   FAILURE
         │        │
         ▼        ▼
       CLOSED   OPEN
```

States:

- Closed: calls are allowed.
- Open: calls are rejected or handled through fallback.
- Half-open: limited trial requests check recovery.

Circuit breakers are usually implemented in the application or resilience library, not assumed to be an automatic Redis feature.

---

# 74. Production Configuration Checklist

Before deploying a Redis-integrated application:

### Security

- [ ] Authentication configured.
- [ ] ACL permissions reviewed.
- [ ] TLS configured where required.
- [ ] Network access restricted.
- [ ] Secrets stored securely.
- [ ] Sensitive logs avoided.

### Reliability

- [ ] Connection timeouts configured.
- [ ] Retry policy reviewed.
- [ ] Client lifecycle managed.
- [ ] Failure behaviour documented.
- [ ] Recovery strategy tested.

### Performance

- [ ] Cache TTL designed.
- [ ] Key naming standardised.
- [ ] Payload sizes reviewed.
- [ ] Large scans avoided.
- [ ] Pipeline sizes controlled.
- [ ] Queue depth monitored.

### Operations

- [ ] Health checks implemented.
- [ ] Logs available.
- [ ] Metrics collected.
- [ ] Alerts configured.
- [ ] Backups and persistence reviewed.
- [ ] Deployment configuration documented.

---

# 🏗️ 75. Major Practical Projects

Now we move from concepts to engineering implementations.

Each project must have:

- Clear problem statement.
- Architecture.
- Data model.
- Implementation.
- Tests.
- Failure handling.
- Documentation.
- Performance considerations.

## Project 01 — Cache-Aside Service

**Goal:** Build a reusable caching service.

Features:

- Cache lookup.
- Database fallback.
- TTL management.
- Cache hit/miss metrics.
- JSON support.
- Error handling.

## Project 02 — Cache Invalidation Engine

**Goal:** Maintain cache correctness when authoritative data changes.

Features:

- Key invalidation.
- TTL policies.
- Versioned keys.
- Negative caching.
- Invalidation events.
- Stale-data tests.

## Project 03 — API Rate Limiter

**Goal:** Implement configurable API request limits.

Features:

- Fixed window.
- Sliding window.
- Token bucket.
- Per-user limits.
- Per-IP limits.
- Atomic Lua operations.
- Retry information.

## Project 04 — Session Manager

**Goal:** Create a Redis-backed session management service.

Features:

- Session creation.
- Session validation.
- Session expiration.
- Logout.
- Revocation.
- Session metadata.
- Security-focused testing.

## Project 05 — Inventory Reservation Engine

**Goal:** Prevent overselling of limited inventory.

Features:

- Inventory creation.
- Availability checks.
- Atomic reservation.
- Duplicate request protection.
- Reservation expiry.
- Failure recovery.

## Project 06 — Background Worker System

**Goal:** Build a producer-consumer job processing system.

Features:

- Job creation.
- Job claiming.
- Job execution.
- Acknowledgement.
- Retry policy.
- Dead-letter queue.
- Worker recovery.

## Project 07 — Event Processing Service

**Goal:** Build an event-driven application using Redis Streams.

Features:

- Event publishing.
- Stream reading.
- Consumer groups.
- Acknowledgement.
- Pending entry management.
- Recovery.
- Idempotent processing.

## Project 08 — Real-Time Notification Service

**Goal:** Deliver live notifications through Redis Pub/Sub.

Features:

- Channel management.
- Publishers.
- Subscribers.
- Notification formatting.
- Reconnection handling.
- Multiple subscribers.

## Project 09 — Distributed Lock Laboratory

**Goal:** Understand distributed coordination.

Features:

- Lock acquisition.
- Unique tokens.
- Expiration.
- Safe release.
- Lease expiration experiments.
- Failure simulation.
- Fencing-token study.

## Project 10 — Observability Toolkit

**Goal:** Monitor Redis-backed application behaviour.

Features:

- Cache metrics.
- Request latency.
- Error counts.
- Queue depth.
- Stream pending count.
- Health reporting.
- Structured logs.

---

# 🎓 76. Capstone Project — CampusFlow Backend Engine

This is the major M02 project.

We will combine several Redis capabilities into one backend architecture.

## Problem Statement

CampusFlow is an online learning platform.

It needs:

- Fast course retrieval.
- Student session management.
- API abuse protection.
- Assignment event processing.
- Background notifications.
- Live updates.
- Inventory-like seat reservation.
- Application observability.

## 76.1 System Architecture

```text
                    USERS
                      │
                      ▼
                FRONTEND APP
                      │
                      ▼
                 API GATEWAY
                      │
                      ▼
               BACKEND SERVICES
                      │
        ┌─────────────┼─────────────┐
        │             │             │
        ▼             ▼             ▼
      CACHE        SESSION       RATE LIMIT
      SERVICE      SERVICE        SERVICE
        │             │             │
        └─────────────┼─────────────┘
                      │
                      ▼
                    REDIS
                      │
       ┌──────────────┼──────────────┐
       │              │              │
       ▼              ▼              ▼
     CACHE          STREAMS         PUB/SUB
       │              │              │
       ▼              ▼              ▼
   FAST READS      WORKERS        LIVE EVENTS
                      │
                      ▼
                   DATABASE
```

## 76.2 Required Modules

### A. Course Cache

- Course data caching.
- Cache-aside strategy.
- TTL.
- Invalidation.

### B. Authentication Session

- Session creation.
- Session validation.
- Session revocation.
- Expiration.

### C. API Protection

- Per-user rate limit.
- Per-IP rate limit.
- Atomic counter.
- Request rejection.

### D. Assignment Processing

- Event creation.
- Stream storage.
- Consumer group.
- Acknowledgement.
- Recovery.

### E. Notification System

- Notification publishing.
- Subscriber management.
- Real-time delivery.

### F. Course Seat Reservation

- Inventory management.
- Atomic reservation.
- Idempotency.
- Reservation expiry.

### G. Observability

- Health checks.
- Metrics.
- Structured logs.
- Failure reporting.

## 76.3 Capstone Acceptance Criteria

The application must demonstrate:

1. Cache hit and cache miss behaviour.
2. Correct invalidation after an update.
3. Session creation and revocation.
4. Rate-limit enforcement under concurrent requests.
5. Safe inventory reservation.
6. Duplicate job protection.
7. Stream consumer acknowledgement.
8. Pending-event recovery.
9. Pub/Sub notification delivery.
10. Redis failure handling.
11. Automated integration tests.
12. Performance measurements.

---

# 🧪 77. Advanced Engineering Laboratories

These labs are not just coding exercises.

They are designed to make you understand how systems behave under pressure.

## Lab 01 — Cache Stampede Simulation

Create a popular cache key.

Expire it.

Generate multiple concurrent requests.

Measure:

- Database calls.
- Cache misses.
- Response latency.
- Duplicate refreshes.

Then implement request coalescing.

Compare results.

## Lab 02 — Rate Limiter Race Condition

Implement a non-atomic rate limiter.

Send simultaneous requests.

Observe whether the limit can be exceeded.

Then implement atomic logic using Lua.

Compare behaviour.

## Lab 03 — Worker Crash Simulation

Create a queue.

Start a worker.

Make the worker claim a job and crash during processing.

Investigate:

- Where did the job go?
- Can another worker recover it?
- Can the operation execute twice?
- How will acknowledgement work?

## Lab 04 — Stream Consumer Recovery

1. Create a Stream.
2. Create a consumer group.
3. Deliver messages.
4. Stop a consumer before acknowledgement.
5. Inspect pending entries.
6. Recover an abandoned message.
7. Verify idempotent processing.

## Lab 05 — Distributed Lock Expiration

1. Server A acquires a lock.
2. Pause Server A.
3. Allow the lock to expire.
4. Server B acquires the lock.
5. Resume Server A.
6. Observe why token-based release matters.
7. Study how fencing tokens protect downstream resources.

## Lab 06 — Redis Failure Testing

1. Start your application.
2. Stop Redis.
3. Send requests.
4. Observe errors.
5. Restart Redis.
6. Observe reconnection.
7. Verify application recovery.

## Lab 07 — Pipeline Benchmark

Compare:

- Sequential commands.
- Pipelined commands.
- Different batch sizes.

Measure:

- Total duration.
- Throughput.
- p50 latency.
- p95 latency.
- Memory consumption.

## Lab 08 — Cache Consistency

1. Cache a course.
2. Update the database.
3. Observe stale cache data.
4. Implement invalidation.
5. Test concurrent reads and writes.
6. Document remaining consistency limitations.

---

# 🧠 78. Industry Problem-Solving Scenarios

## Scenario 01 — Course Page Is Slow

**Problem:** Students repeatedly open the same course page.

**Possible causes:**

- Repeated database reads.
- Expensive joins.
- Large response payload.
- Network delay.

**Possible solution:**

Implement cache-aside caching for suitable course information.

**Measure:**

- Cache hit ratio.
- Database request count.
- API latency.

---

## Scenario 02 — Students Can Bypass API Limits

**Problem:** Concurrent requests exceed the configured limit.

**Possible cause:**

Read-check-increment logic is not atomic.

**Possible solution:**

Use an atomic Redis script.

**Measure:**

- Allowed requests.
- Rejected requests.
- Concurrent request behaviour.

---

## Scenario 03 — Duplicate Assignment Emails

**Problem:** Students receive the same email multiple times.

**Possible causes:**

- Worker retry.
- Lost acknowledgement.
- Duplicate event.
- No idempotency protection.

**Possible solution:**

Use unique event IDs and idempotent job processing.

---

## Scenario 04 — Worker Stops Processing

**Problem:** Jobs remain pending.

**Possible causes:**

- Worker crash.
- Network interruption.
- Missing acknowledgement.
- Processing exception.

**Possible solution:**

Implement pending-job inspection and recovery.

---

## Scenario 05 — Stale Course Information

**Problem:** Updated course details are not visible immediately.

**Possible causes:**

- Missing invalidation.
- Long TTL.
- Multiple cache copies.
- Race between database update and cache refresh.

**Possible solution:**

Design a deliberate invalidation and consistency strategy.

---

## Scenario 06 — Duplicate Seat Reservation

**Problem:** Two users reserve the final available seat.

**Possible causes:**

- Non-atomic availability check.
- Race condition.
- Duplicate client retries.

**Possible solution:**

Use an atomic reservation operation and idempotency key.

For high-value reservations, also enforce correctness at the authoritative database layer where appropriate.

---

# 💻 79. Mandatory Implementation Standards

This module has a strict implementation target.

# 🎯 3,500+ Meaningful LOC

Planned allocation:

| Component | Target LOC |
|---|---:|
| Application architecture and integration | 300 |
| Caching and invalidation services | 500 |
| Rate limiter | 350 |
| Session management | 300 |
| Transactions, Lua and idempotency | 400 |
| Pipelining and performance utilities | 250 |
| Background jobs and queues | 450 |
| Streams and Pub/Sub | 400 |
| Distributed coordination | 250 |
| Observability and testing | 300 |
| **TOTAL** | **3,500+** |

### What Counts as Meaningful LOC?

Counts:

- Working source code.
- Business logic.
- Reusable utilities.
- Data access implementations.
- Automated tests.
- Integration modules.
- Failure-handling implementations.
- Benchmark utilities.
- Real project functionality.

Does not count:

- Blank lines.
- Repeated boilerplate.
- Artificial padding.
- Duplicate files.
- Comments pretending to be implementation.
- Generated files without meaningful original implementation.

**LOC targets are implementation goals, not verified achievements.**

---

# 📂 80. Recommended Repository Structure

```text
redis-level-02/
│
├── M01-development-environment-client-programming/
│
├── M02-advanced-data-operations-application-integration/
│   │
│   ├── README.md
│   │
│   ├── 01-application-architecture/
│   │
│   ├── 02-caching-fundamentals/
│   │
│   ├── 03-caching-patterns/
│   │
│   ├── 04-cache-invalidation/
│   │
│   ├── 05-rate-limiting/
│   │
│   ├── 06-session-management/
│   │
│   ├── 07-transactions-lua/
│   │
│   ├── 08-pipelining-performance/
│   │
│   ├── 09-background-jobs/
│   │
│   ├── 10-redis-streams/
│   │
│   ├── 11-pubsub/
│   │
│   ├── 12-distributed-locks/
│   │
│   ├── 13-framework-integration/
│   │
│   ├── 14-observability/
│   │
│   ├── projects/
│   │   ├── cache-aside-service/
│   │   ├── cache-invalidation-engine/
│   │   ├── api-rate-limiter/
│   │   ├── session-manager/
│   │   ├── inventory-reservation/
│   │   ├── background-worker/
│   │   ├── event-processing/
│   │   ├── notification-service/
│   │   ├── distributed-lock-lab/
│   │   ├── observability-toolkit/
│   │   └── campusflow-backend/
│   │
│   ├── benchmarks/
│   │
│   ├── tests/
│   │
│   └── progress/
│       └── implementation-report.md
│
└── shared/
    ├── docker/
    ├── config/
    └── utilities/
```

---

# 📝 81. Coding Challenges

## 🟢 Beginner Challenges

1. Create a Redis cache for course information.
2. Implement cache hit and miss detection.
3. Add TTL to cached records.
4. Implement cache invalidation.
5. Create a fixed-window rate limiter.
6. Store user sessions in Redis.
7. Implement session logout.
8. Publish and subscribe to a Redis channel.
9. Create a basic Redis List queue.
10. Read entries from a Redis Stream.

## 🟡 Intermediate Challenges

1. Implement cache-aside architecture.
2. Build negative caching.
3. Simulate cache stampede.
4. Implement token bucket rate limiting.
5. Build a session revocation system.
6. Use WATCH and MULTI for optimistic locking.
7. Implement an atomic Lua rate limiter.
8. Benchmark pipelined operations.
9. Build a retry-enabled worker.
10. Implement Stream consumer groups.
11. Recover pending Stream messages.
12. Create an observability dashboard.

## 🔴 Advanced Challenges

1. Build a complete cache invalidation engine.
2. Implement a sliding-window rate limiter.
3. Create a secure Redis session manager.
4. Build an idempotent inventory reservation system.
5. Implement reliable background job processing.
6. Design a Stream-based event processing platform.
7. Build a distributed lock laboratory.
8. Study fencing-token-based coordination.
9. Design Redis failure recovery.
10. Benchmark multiple caching strategies.
11. Build a complete CampusFlow backend.
12. Perform concurrency and failure testing.

---

# 🎯 82. Knowledge Assessment

## Part A — Multiple Choice Questions

**Q1. What is caching?**

A. Permanent deletion of data  
B. Temporary storage of frequently accessed information  
C. Encryption of database records  
D. Network routing

**Q2. What is a cache hit?**

A. Data is found in the cache  
B. Redis is unavailable  
C. Database is deleted  
D. Cache expires

**Q3. Which caching strategy loads data when a cache miss occurs?**

A. Write-behind  
B. Cache-aside  
C. Pub/Sub  
D. Distributed locking

**Q4. What does TTL represent?**

A. Total Transaction Limit  
B. Time To Live  
C. Temporary Transfer Layer  
D. Token Type List

**Q5. What is a cache stampede?**

A. A single request reading a cache  
B. Many requests rebuilding the same missing cache entry  
C. Redis shutting down normally  
D. A database backup

**Q6. What is the purpose of rate limiting?**

A. Control request frequency  
B. Increase password length  
C. Delete user sessions  
D. Encrypt values

**Q7. What does NX mean in Redis SET?**

A. Never Execute  
B. Only set if the key does not exist  
C. Delete key  
D. Set expiration

**Q8. What does WATCH support?**

A. Optimistic concurrency control  
B. Image compression  
C. Network encryption  
D. Logging

**Q9. What is Redis pipelining?**

A. Sending multiple commands without waiting for every individual response  
B. Deleting multiple databases  
C. Creating user sessions  
D. Encrypting a Stream

**Q10. Which Redis data structure supports consumer groups?**

A. String  
B. Hash  
C. Stream  
D. Set

**Q11. Does Redis Pub/Sub retain messages for offline subscribers?**

A. Always  
B. No, it does not provide durable replay  
C. Only for 30 days  
D. Only in database 0

**Q12. What does XACK do?**

A. Deletes the entire Stream  
B. Acknowledges a consumer-group message  
C. Creates a new Redis database  
D. Starts a Redis server

**Q13. Why use a unique lock token?**

A. To safely identify lock ownership  
B. To increase cache hit ratio  
C. To encrypt all keys  
D. To create a database backup

**Q14. What is a dead-letter queue?**

A. A location for jobs that exhausted their retry policy or require separate handling  
B. A queue for successful jobs only  
C. A cache expiration mechanism  
D. A Redis connection pool

**Q15. What is backpressure?**

A. Controlling incoming work when processing capacity is limited  
B. Increasing database passwords  
C. Removing all Redis keys  
D. Compressing application logs

### Answer Key

| Question | Answer |
|---|---|
| 1 | B |
| 2 | A |
| 3 | B |
| 4 | B |
| 5 | B |
| 6 | A |
| 7 | B |
| 8 | A |
| 9 | A |
| 10 | C |
| 11 | B |
| 12 | B |
| 13 | A |
| 14 | A |
| 15 | A |

---

# 🧑‍💻 83. Interview Preparation

Prepare to explain these concepts without memorising definitions.

## Application Architecture

1. Why use a repository pattern?
2. How should Redis fit into a backend architecture?
3. What is the difference between primary and secondary storage?
4. Why is dependency injection useful?

## Caching

5. What is cache-aside?
6. What is write-through caching?
7. What is write-behind caching?
8. What is cache invalidation?
9. What is a cache stampede?
10. What is negative caching?
11. What is a cache avalanche?
12. How do you measure cache effectiveness?

## Rate Limiting

13. What is fixed-window rate limiting?
14. What is a sliding-window algorithm?
15. How does token bucket work?
16. Why does rate limiting require atomic operations?
17. Why might Lua scripts be useful?

## Sessions

18. What is server-side session management?
19. Why do sessions need expiration?
20. How does session revocation work?
21. What is session fixation?
22. What are Secure, HttpOnly and SameSite cookies?

## Transactions

23. What are MULTI and EXEC?
24. What is WATCH?
25. What is the difference between pipelining and transactions?
26. What does idempotency mean?
27. Why are Lua scripts useful?

## Queues and Events

28. What is a background job?
29. What is a dead-letter queue?
30. What is backpressure?
31. What is a Redis Stream?
32. What is a consumer group?
33. What is XACK?
34. How can pending Stream entries be recovered?
35. What is the difference between Pub/Sub and Streams?

## Distributed Coordination

36. What is a distributed lock?
37. Why use a unique ownership token?
38. Why does a lock need expiration?
39. What is a fencing token?
40. What are the limitations of distributed locks?

---

# 📚 84. Official Learning Resources

Use official documentation as your primary technical reference.

### Redis Fundamentals and Architecture

- [Redis Documentation](https://redis.io/docs/latest/)
- [Redis Commands](https://redis.io/docs/latest/commands/)
- [Redis Data Types](https://redis.io/docs/latest/develop/data-types/)

### Caching

- [Redis Caching Documentation](https://redis.io/docs/latest/develop/use/patterns/)

### Transactions and Scripting

- [Redis Transactions](https://redis.io/docs/latest/develop/using-commands/transactions/)
- [Redis Lua Scripting](https://redis.io/docs/latest/develop/programmability/eval-intro/)
- [Redis Functions](https://redis.io/docs/latest/develop/programmability/functions-intro/)

### Streams and Messaging

- [Redis Streams](https://redis.io/docs/latest/develop/data-types/streams/)
- [Redis Pub/Sub](https://redis.io/docs/latest/develop/pubsub/)

### Performance

- [Redis Pipelining](https://redis.io/docs/latest/develop/using-commands/pipelining/)
- [Redis Benchmark](https://redis.io/docs/latest/operate/oss_and_stack/management/optimization/benchmarks/)

### Backend Frameworks

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Express Documentation](https://expressjs.com/)

---

# ✅ 85. Final Module Completion Checklist

Do not mark this module complete just because you finished reading it.

You must implement and test the actual systems.

## Application Architecture

- [ ] Service layer implemented.
- [ ] Repository layer implemented.
- [ ] Redis client injected properly.
- [ ] Data ownership documented.
- [ ] Key naming strategy established.

## Caching

- [ ] Cache-aside implemented.
- [ ] Read-through concept understood.
- [ ] Write-through concept understood.
- [ ] Write-behind risks understood.
- [ ] Write-around understood.
- [ ] TTL policies implemented.
- [ ] Cache invalidation implemented.
- [ ] Negative caching implemented.
- [ ] Stampede simulation completed.
- [ ] Avalanche mitigation studied.

## Rate Limiting

- [ ] Fixed-window limiter implemented.
- [ ] Sliding-window limiter implemented.
- [ ] Token bucket implemented.
- [ ] Leaky bucket understood.
- [ ] Atomic Lua implementation tested.
- [ ] Concurrent requests tested.

## Session Management

- [ ] Session creation implemented.
- [ ] Session retrieval implemented.
- [ ] Session expiration implemented.
- [ ] Logout implemented.
- [ ] Revocation implemented.
- [ ] Secure cookie requirements understood.

## Transactions and Performance

- [ ] MULTI and EXEC understood.
- [ ] WATCH implemented.
- [ ] Lua script implemented.
- [ ] Idempotency mechanism implemented.
- [ ] Pipelining benchmark completed.
- [ ] Performance measurements documented.

## Background Jobs

- [ ] Producer implemented.
- [ ] Worker implemented.
- [ ] Acknowledgement strategy implemented.
- [ ] Retry strategy implemented.
- [ ] Dead-letter queue implemented.
- [ ] Worker crash recovery tested.
- [ ] Backpressure strategy documented.

## Streams and Pub/Sub

- [ ] Stream events created.
- [ ] Consumer group created.
- [ ] Messages consumed.
- [ ] Messages acknowledged.
- [ ] Pending entries inspected.
- [ ] Recovery tested.
- [ ] Retention strategy designed.
- [ ] Pub/Sub publisher implemented.
- [ ] Pub/Sub subscriber implemented.
- [ ] Pub/Sub and Streams compared.

## Distributed Coordination

- [ ] Lock acquisition implemented.
- [ ] Unique tokens implemented.
- [ ] Safe lock release implemented.
- [ ] Expiration tested.
- [ ] Lock ownership failure tested.
- [ ] Fencing tokens understood.

## Observability

- [ ] Structured logging implemented.
- [ ] Health checks implemented.
- [ ] Cache metrics collected.
- [ ] Queue metrics collected.
- [ ] Stream metrics collected.
- [ ] Latency measured.
- [ ] Failure handling documented.

## Final Implementation

- [ ] All major projects implemented.
- [ ] CampusFlow backend built.
- [ ] Integration tests passing.
- [ ] Concurrency tests completed.
- [ ] Failure scenarios tested.
- [ ] 3,500+ meaningful implementation LOC achieved.
- [ ] Implementation report written.
- [ ] Documentation updated.

---

# 🏁 86. Final Mission — Think Like a Backend Engineer

Let's look at what you have learned.

```text
             REDIS LEVEL 02
                    │
          ┌─────────┴─────────┐
          │                   │
         M01                 M02
          │                   │
          ▼                   ▼
      CONNECT REDIS      USE REDIS
          │                   │
          ▼                   ▼
     CLIENT PROGRAMMING   CACHING
                          RATE LIMITING
                          SESSIONS
                          TRANSACTIONS
                          PIPELINING
                          BACKGROUND JOBS
                          STREAMS
                          PUB/SUB
                          LOCKS
                          OBSERVABILITY
                               │
                               ▼
                       BACKEND ENGINEERING
```

## 🧠 What Changed?

Before M02:

You knew how to connect an application to Redis.

After M02:

You should understand how Redis can help solve application engineering problems.

You should be able to answer:

- Why is my API slow?
- Should this data be cached?
- When should the cache expire?
- What happens if Redis is unavailable?
- How do I stop duplicate requests?
- How do I process jobs reliably?
- How do I recover unacknowledged events?
- How do multiple servers coordinate?
- How do I measure whether my optimisation actually worked?

These are real backend engineering questions.

## 💬 One Last Developer Reminder

Redis mein `SET` aur `GET` likhna easy hai.

But deciding:

- What should be cached?
- How long should it remain cached?
- What happens when it becomes stale?
- What happens when a worker crashes?
- What happens when two requests arrive simultaneously?
- What happens when Redis goes down?

That is the actual engineering challenge. 😎

Don't just build the happy path.

Build the failure path too.

Because production software is not judged only by how it behaves when everything works.

It is judged by how intelligently it behaves when things go wrong.

**Understand the system. Build the system. Break the system. Recover the system.** 🚀

---

## 📌 Module Status

| Field | Status |
|---|---|
| Module | Redis Level 02 — M02 |
| Name | Advanced Data Operations and Application Integration |
| Learning specification | Documented |
| Planned implementation | 3,500+ meaningful LOC |
| Practical projects | 10 |
| Capstone | CampusFlow Backend Engine |
| Implementation verification | Pending |
| Next module | Redis Level 02 — M03: Full-Stack Redis Application Engineering |

**Remember:** Learning specification complete karna aur actual engineering implementation complete karna do different achievements hain. M02 tabhi complete mark hoga jab implementation, tests aur practical verification successfully finish honge. 🎯
