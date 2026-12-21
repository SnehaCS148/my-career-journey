# 🔴 REDIS LEVEL 02 — MODULE 02
# Advanced Data Operations & Application Integration

> 🧠 Mission: Redis ko real backend applications ke andar intelligently integrate karna — caching, rate limiting, transactions, background processing, event-driven architecture aur distributed coordination ke through.

---

# 🗺️ 1. MODULE INTRODUCTION

Welcome back, developer! 🚀

Pichhle module mein tumne Redis se connection banana seekha.

Python se Redis connect kiya.

Node.js se Redis connect kiya.

Commands execute kiye.

Connection pooling, serialization, error handling aur testing bhi seekhi.

Lekin ek real-world problem abhi baaki hai.

**Redis ko actual application architecture ka part kaise banaya jata hai?**

Imagine karo tum ek e-commerce application develop kar rahe ho.

Har din thousands of users:

- Products browse karte hain.
- Product details request karte hain.
- Login karte hain.
- Shopping cart update karte hain.
- Payments initiate karte hain.
- Notifications receive karte hain.

Agar har request par backend ko expensive database operations perform karne padhein, toh system slow ho sakta hai.

Redis yahan multiple problems solve kar sakta hai.

```text
                  E-COMMERCE APPLICATION
                            │
                   ┌────────┴────────┐
                   │                 │
                FRONTEND          BACKEND
                                      │
                    ┌─────────────────┼─────────────────┐
                    │                 │                 │
                    ▼                 ▼                 ▼
                  CACHE           RATE LIMIT        SESSION
                    │                 │                 │
                    └─────────────────┼─────────────────┘
                                      │
                                      ▼
                                    REDIS
                                      │
                    ┌─────────────────┼─────────────────┐
                    │                 │                 │
                    ▼                 ▼                 ▼
                 DATABASE           WORKERS          EVENTS
```

Is module mein hum in systems ko individually understand aur implement karenge.

---

# 🎯 2. MODULE LEARNING OBJECTIVES

Module complete hone ke baad tum:

1. Redis-based application architecture design kar sakoge.
2. Repository aur service patterns implement kar sakoge.
3. Cache-aside architecture build kar sakoge.
4. Read-through, write-through aur write-behind patterns understand kar sakoge.
5. Cache invalidation strategies implement kar sakoge.
6. Cache stampede, penetration aur avalanche prevent kar sakoge.
7. Fixed-window aur sliding-window rate limiters build kar sakoge.
8. Token bucket aur leaky bucket algorithms implement kar sakoge.
9. Redis transactions understand kar sakoge.
10. WATCH aur optimistic concurrency implement kar sakoge.
11. Lua scripts ke through atomic operations execute kar sakoge.
12. Redis Functions understand kar sakoge.
13. Background job queues build kar sakoge.
14. Redis Streams aur consumer groups use kar sakoge.
15. Dead-letter handling aur retry systems implement kar sakoge.
16. Pub/Sub-based event communication build kar sakoge.
17. Distributed locks aur coordination mechanisms understand kar sakoge.
18. Redis applications monitor aur troubleshoot kar sakoge.
19. FastAPI, Express aur Fastify ke saath Redis integrate kar sakoge.
20. Ek production-oriented CampusFlow backend develop kar sakoge.

---

# 📚 3. MODULE STRUCTURE

| Section | Topic | Engineering Outcome |
|---|---|---|
| M02.01 | Application Architecture | Structured Redis integration |
| M02.02 | Caching Fundamentals | Cache design |
| M02.03 | Advanced Caching Patterns | Reliable cache workflows |
| M02.04 | Cache Invalidation | Consistency management |
| M02.05 | Rate Limiting | Request protection |
| M02.06 | Transactions & Atomic Operations | Safe data modifications |
| M02.07 | Lua & Redis Functions | Server-side atomic logic |
| M02.08 | Background Jobs | Worker architecture |
| M02.09 | Redis Streams | Event processing |
| M02.10 | Pub/Sub | Real-time messaging |
| M02.11 | Distributed Locks | Coordination |
| M02.12 | Observability | Monitoring and diagnostics |
| M02.13 | Backend Integration | Framework integration |
| M02.14 | Capstone | Complete backend platform |

---

# 🧩 4. TOPIC 01 — REDIS APPLICATION ARCHITECTURE

## 4.1 What is application architecture?

Imagine tum ek school construct kar rahe ho.

School mein:

- Principal office
- Classrooms
- Library
- Laboratory
- Reception
- Staff room

Har room ka different purpose hai.

Agar tum sab activities ek hi room mein karoge, toh chaos create ho jayega. 😂

Software architecture mein bhi components ko responsibilities ke according divide kiya jata hai.

### Basic backend architecture

```text
                 USER REQUEST
                      │
                      ▼
                  API ROUTER
                      │
                      ▼
                SERVICE LAYER
                      │
             ┌────────┴────────┐
             │                 │
             ▼                 ▼
        REDIS LAYER       DATABASE LAYER
             │                 │
             ▼                 ▼
          REDIS              SQL DB
```

### Important components

**API Layer**

Receives HTTP requests and returns HTTP responses.

**Service Layer**

Contains business logic.

**Repository Layer**

Handles data access.

**Redis Layer**

Handles Redis-specific operations.

**Database Layer**

Handles persistent application data.

## 4.2 Why separate these layers?

Consider this example:

```python
def get_student(student_id):
    # API request
    # Redis query
    # Database query
    # Business logic
    # Response formatting
    ...
```

Agar ek function sab kuch handle karega, toh application difficult to maintain ho jayegi.

Better:

```text
Student API
    │
    ▼
Student Service
    │
    ├── Student Repository
    │       │
    │       └── SQL Database
    │
    └── Student Cache
            │
            └── Redis
```

Benefits:

- Easier testing.
- Better code organisation.
- Reusable business logic.
- Easier debugging.
- Easier database replacement.
- Clear responsibilities.

## 4.3 Repository pattern

Repository pattern application ke business logic ko database access details se separate karta hai.

Example:

```python
class StudentRepository:

    def get_student(self, student_id):
        # Database lookup
        ...

    def create_student(self, student):
        # Database insertion
        ...

    def update_student(self, student_id, data):
        # Database update
        ...
```

Redis caching ke liye separate repository:

```python
class StudentCache:

    def get(self, student_id):
        ...

    def set(self, student_id, student):
        ...

    def delete(self, student_id):
        ...
```

## 4.4 Service layer

Service layer business logic coordinate karti hai.

```python
class StudentService:

    def __init__(
        self,
        repository,
        cache
    ):
        self.repository = repository
        self.cache = cache

    def get_student(self, student_id):
        cached = self.cache.get(student_id)

        if cached is not None:
            return cached

        student = self.repository.get_student(student_id)

        if student is not None:
            self.cache.set(student_id, student)

        return student
```

This is a basic cache-aside workflow.

We will explore it deeply later.

## 4.5 Dependency injection

Imagine tumhare service ko Redis client chahiye.

Instead of creating a Redis connection inside every service, provide the dependency from outside.

```python
class StudentService:

    def __init__(self, redis_client):
        self.redis = redis_client
```

Why?

- Testing becomes easier.
- Configuration becomes centralised.
- Components become loosely coupled.
- Mock implementations can be used.

### Practical challenge

Create:

- StudentRepository
- StudentCache
- StudentService
- StudentController

Implement student creation and retrieval.

---

# 🧩 5. TOPIC 02 — CACHING FUNDAMENTALS

## 5.1 What is caching?

Imagine tum roz school jaate ho.

Tumhe school ka address pata hai.

Har din Google Maps par address search karne ki zarurat nahi.

Tum apni memory se directly school pahunch jaate ho.

Caching works similarly.

Frequently accessed information ko faster storage mein temporarily store kiya jata hai.

### Without caching

```text
USER
 │
 ▼
APPLICATION
 │
 ▼
DATABASE
 │
 ▼
RESULT
 │
 ▼
USER
```

### With caching

```text
USER
 │
 ▼
APPLICATION
 │
 ▼
REDIS CACHE
 │
 ├──── CACHE HIT ─────▶ RETURN RESULT
 │
 └──── CACHE MISS
          │
          ▼
       DATABASE
          │
          ▼
       REDIS CACHE
          │
          ▼
      RETURN RESULT
```

## 5.2 Cache hit

Jab requested data Redis mein mil jata hai, use cache hit kehte hain.

Example:

```python
cached = redis_client.get("product:101")
```

If data exists, database query avoid ho sakti hai.

## 5.3 Cache miss

Jab requested data cache mein nahi milta, use cache miss kehte hain.

Application ko original data source se data fetch karna padta hai.

## 5.4 Cache hit ratio

Hit ratio batata hai ki total cache requests mein se kitni requests successfully cache se serve hui.

Formula:

```text
Cache Hit Ratio = Cache Hits / Total Cache Requests
```

Percentage:

```text
Hit Ratio (%) =
(Cache Hits / Total Requests) × 100
```

Example:

```text
Total Requests = 1000
Cache Hits     = 800
Cache Misses   = 200

Hit Ratio = 800 / 1000 × 100

Hit Ratio = 80%
```

A higher hit ratio can indicate effective caching, but it is not the only performance metric that matters.

## 5.5 Why caching is useful

- Reduces repeated database queries.
- Reduces response latency.
- Reduces backend database load.
- Helps serve frequently requested data.
- Improves application scalability.

## 5.6 What should you cache?

Good candidates:

- Product details.
- Public profile information.
- Frequently requested configuration.
- Read-heavy catalogue data.
- Computed results.
- Frequently accessed metadata.

Careful candidates:

- Payment balances.
- Highly sensitive information.
- Rapidly changing records.
- Data requiring strict consistency.
- Large objects with high memory cost.

Caching is an architectural decision, not an automatic optimisation.

---

# 🧩 6. TOPIC 03 — CACHE-ASIDE PATTERN

## 6.1 What is cache-aside?

Cache-aside is one of the most common caching patterns.

The application itself checks the cache first.

If the data is missing, the application fetches it from the database and stores it in Redis.

### Visual workflow

```text
             USER REQUEST
                   │
                   ▼
             CHECK REDIS
                   │
          ┌────────┴────────┐
          │                 │
       CACHE HIT         CACHE MISS
          │                 │
          ▼                 ▼
      RETURN DATA       QUERY DATABASE
                            │
                            ▼
                       STORE IN REDIS
                            │
                            ▼
                        RETURN DATA
```

## 6.2 Python implementation

```python
import json

class StudentCacheService:

    def __init__(
        self,
        redis_client,
        repository
    ):
        self.redis = redis_client
        self.repository = repository

    def get_student(self, student_id):

        key = f"student:{student_id}"

        cached = self.redis.get(key)

        if cached is not None:
            return json.loads(cached)

        student = self.repository.get_student(
            student_id
        )

        if student is None:
            return None

        self.redis.set(
            key,
            json.dumps(student),
            ex=300
        )

        return student
```

## 6.3 Why TTL?

Suppose student data changes in the database.

Old cached data should not remain forever.

TTL provides automatic expiration.

Example:

```python
redis_client.set(
    "student:101",
    json.dumps(student),
    ex=300
)
```

Here data expires after five minutes.

## 6.4 Cache-aside advantages

- Simple implementation.
- Application controls cache logic.
- Only requested records are cached.
- Cache can be rebuilt from the database.

## 6.5 Cache-aside limitations

- First request after cache miss is slower.
- Cache invalidation must be managed.
- Concurrent misses may create duplicate database queries.
- Cache and database may temporarily disagree.

### Practical lab

Build a product service.

Requirements:

1. Check Redis first.
2. Fetch from database on miss.
3. Store result in Redis.
4. Add TTL.
5. Measure cache hit and miss latency.

---

# 🧩 7. TOPIC 04 — ADVANCED CACHING PATTERNS

Different applications require different caching strategies.

## 7.1 Read-through caching

In a read-through architecture, the cache layer is responsible for loading missing data from the underlying data source.

```text
APPLICATION
     │
     ▼
   CACHE
     │
     ├── HIT ─────▶ RETURN
     │
     └── MISS
          │
          ▼
       DATABASE
          │
          ▼
       CACHE
          │
          ▼
       RETURN
```

The application interacts with the cache abstraction instead of explicitly implementing every miss workflow.

A custom Redis-backed read-through abstraction can be built, but Redis itself does not automatically provide a generic database-loading read-through layer.

## 7.2 Write-through caching

In write-through architecture, writes are synchronously propagated to the primary data store and cache as part of the write workflow.

Conceptually:

```text
         APPLICATION
              │
              ▼
         WRITE REQUEST
              │
         ┌────┴────┐
         │         │
         ▼         ▼
      DATABASE   CACHE
         │         │
         └────┬────┘
              │
              ▼
           SUCCESS
```

The exact order and failure-handling strategy must be designed carefully.

A simple implementation is not automatically an atomic transaction across Redis and SQL.

## 7.3 Write-behind caching

Write-behind means writes are first accepted by the cache layer and propagated to the underlying database asynchronously.

```text
APPLICATION
     │
     ▼
   CACHE
     │
     ▼
 BACKGROUND QUEUE
     │
     ▼
 DATABASE
```

Advantages:

- Fast write acknowledgement.
- Database writes can be batched.
- Useful for selected high-throughput workloads.

Risks:

- Pending data can be lost if durability is insufficient.
- Background workers may fail.
- Ordering matters.
- Retries may create duplicates.
- Database and cache can diverge.

This pattern requires a reliable delivery design.

## 7.4 Write-around caching

Write-around sends writes directly to the database and does not immediately populate the cache.

```text
APPLICATION
     │
     ▼
 DATABASE
     │
     ▼
CACHE POPULATED ON FUTURE READ
```

Useful when data is written infrequently but read later.

## 7.5 Pattern comparison

| Pattern | Read behaviour | Write behaviour |
|---|---|---|
| Cache-aside | Application checks cache | Application manages database and cache |
| Read-through | Cache abstraction loads misses | Depends on implementation |
| Write-through | Cache serves reads | Write updates database and cache |
| Write-behind | Cache serves reads | Database update happens asynchronously |
| Write-around | Cache serves future reads | Write bypasses cache |

### Engineering challenge

Implement two caching strategies:

- Cache-aside.
- Write-through-style synchronous update.

Compare complexity, failure modes and consistency.

---

# 🧩 8. TOPIC 05 — CACHE INVALIDATION & CONSISTENCY

## 8.1 What is cache invalidation?

Imagine tumne apne notebook mein an old timetable save kar rakha hai.

College changes the timetable.

But tum old timetable hi follow kar rahe ho.

Problem!

Cache invalidation means removing or updating cached data when it is no longer valid.

## 8.2 The stale cache problem

```text
DATABASE:
Student age = 21

REDIS:
Student age = 20
```

Application cache se old information return kar rahi hai.

This is stale data.

## 8.3 Cache invalidation strategies

### Strategy 1 — Delete on update

When database record changes, delete the cached version.

```python
def update_student(student_id, data):

    repository.update(student_id, data)

    redis_client.delete(
        f"student:{student_id}"
    )
```

Next read repopulates the cache.

### Strategy 2 — Update cache on write

```python
def update_student(student_id, data):

    repository.update(student_id, data)

    redis_client.set(
        f"student:{student_id}",
        json.dumps(data),
        ex=300
    )
```

This requires ensuring that `data` represents the correct complete record.

### Strategy 3 — TTL-based expiration

Cache data automatically expires.

```redis
SET product:101 '{"name":"Laptop"}' EX 300
```

TTL limits how long stale information may remain, but it does not guarantee immediate consistency.

### Strategy 4 — Versioned cache keys

Example:

```text
student:101:v1
student:101:v2
student:101:v3
```

Application reads the active version.

This can help manage schema changes and invalidate groups of cached records.

## 8.4 Cache consistency problem

Imagine:

1. User A updates database.
2. User B reads Redis.
3. Redis still contains old data.
4. User B receives stale data.

This can happen when database and cache updates are not coordinated.

### Understand the dual-write problem

Suppose your application must update:

- SQL database.
- Redis cache.

There is no automatic distributed atomic transaction across these two systems.

Possible failure:

```text
DATABASE UPDATE SUCCESS
          │
          ▼
       PROCESS CRASH
          │
          ▼
   CACHE NOT INVALIDATED
```

The database is updated, but stale cache remains.

### More reliable strategies

Study:

- Transactional outbox pattern.
- Change data capture.
- Event-driven invalidation.
- Versioned keys.
- TTL fallback.
- Idempotent cache updates.
- Reconciliation jobs.

### Practical lab

Create a student update workflow.

Simulate:

1. Database update succeeds.
2. Cache deletion succeeds.
3. Cache deletion fails.
4. Application crashes between operations.

Document the resulting behaviour and recovery strategy.

---

# 🧩 9. TOPIC 06 — CACHE STAMPEDE, PENETRATION & AVALANCHE

These three problems are important in production caching.

## 9.1 Cache stampede

Imagine a popular shop.

Its main door suddenly closes.

Thousands of customers simultaneously rush towards the alternative entrance.

That entrance becomes overloaded.

This resembles a cache stampede.

### Technical scenario

A popular Redis key expires.

Many requests arrive simultaneously.

All requests observe a cache miss.

All requests query the database.

```text
          CACHE EXPIRES
                │
      ┌─────────┼─────────┐
      │         │         │
    User A    User B    User C
      │         │         │
      ▼         ▼         ▼
   CACHE MISS CACHE MISS CACHE MISS
      │         │         │
      └─────────┼─────────┘
                │
                ▼
            DATABASE
          OVERLOADED
```

### Prevention strategies

- Request coalescing.
- Distributed locks for regeneration.
- TTL jitter.
- Early refresh.
- Background refresh.
- Stale-while-revalidate.
- Bounded database concurrency.

### TTL jitter

Instead of every cache entry expiring at exactly 300 seconds, introduce randomness.

```python
import random

ttl = 300 + random.randint(0, 60)

redis_client.set(
    "product:101",
    value,
    ex=ttl
)
```

This helps avoid synchronized expiration across many keys.

## 9.2 Cache penetration

Cache penetration happens when requests repeatedly query data that does not exist.

Example:

```text
student:999999
student:999998
student:999997
```

Suppose none of these records exist.

Every request misses the cache and queries the database.

### Prevention

- Negative caching.
- Input validation.
- Rate limiting.
- Bloom filters where appropriate.

Negative caching example:

```python
NOT_FOUND = "__NOT_FOUND__"

def get_student(student_id):

    key = f"student:{student_id}"

    cached = redis_client.get(key)

    if cached is not None:
        if cached == NOT_FOUND:
            return None

        return json.loads(cached)

    student = repository.get_student(student_id)

    if student is None:
        redis_client.set(
            key,
            NOT_FOUND,
            ex=30
        )

        return None

    redis_client.set(
        key,
        json.dumps(student),
        ex=300
    )

    return student
```

Use a short negative-cache TTL because missing records may later be created.

## 9.3 Cache avalanche

Cache avalanche occurs when many cached keys expire around the same time or the cache infrastructure becomes unavailable, causing a sudden increase in requests to the underlying database.

### Prevention

- TTL randomisation.
- Staggered cache expiration.
- Cache warming.
- Load shedding.
- Circuit breakers.
- Database protection.
- Graceful degradation.

## 9.4 Comparison

| Problem | Main Cause | Common Protection |
|---|---|---|
| Stampede | Many requests regenerate one missing key | Request coalescing |
| Penetration | Repeated requests for nonexistent data | Negative caching |
| Avalanche | Many cache entries expire or cache becomes unavailable | TTL jitter and load protection |

---

# 🧩 10. TOPIC 07 — RATE LIMITING

## 10.1 What is rate limiting?

Suppose one person enters your college library 500 times in one minute.

The library may become crowded.

You might impose a rule:

One person can make only 10 requests per minute.

This is rate limiting.

Rate limiting controls how frequently clients can perform operations.

### Why is rate limiting needed?

- API abuse prevention.
- DDoS impact reduction.
- Fair resource usage.
- Cost control.
- Login protection.
- Service stability.

## 10.2 Fixed-window rate limiter

Suppose a user can make 5 requests per minute.

The system maintains a counter for each time window.

```text
WINDOW 1: 10:00–10:01

Request 1 → Allowed
Request 2 → Allowed
Request 3 → Allowed
Request 4 → Allowed
Request 5 → Allowed
Request 6 → Rejected
```

Redis implementation:

```python
def allow_request(redis_client, user_id):

    key = f"rate:{user_id}"

    count = redis_client.incr(key)

    if count == 1:
        redis_client.expire(key, 60)

    return count <= 5
```

### Important race condition

The `INCR` and `EXPIRE` operations are separate commands.

If the application crashes between them, a key might remain without expiration.

For reliable implementation, combine the operations atomically using a Lua script or another appropriate atomic mechanism.

### Limitation

Fixed windows can permit a burst around the boundary between two windows.

## 10.3 Sliding-window log

Sliding-window log tracks timestamps of requests.

A Sorted Set can be used.

```text
USER REQUEST
     │
     ▼
ADD TIMESTAMP
     │
     ▼
REMOVE OLD TIMESTAMPS
     │
     ▼
COUNT RECENT REQUESTS
     │
     ▼
ALLOW OR REJECT
```

Conceptual Python implementation:

```python
import time

def sliding_window_log(
    redis_client,
    user_id,
    limit=5,
    window=60
):
    key = f"rate:{user_id}"

    now = time.time()
    cutoff = now - window

    pipe = redis_client.pipeline()

    pipe.zremrangebyscore(
        key,
        0,
        cutoff
    )

    pipe.zcard(key)

    results = pipe.execute()

    current_count = results[1]

    if current_count >= limit:
        return False

    request_id = f"{now}:{time.time_ns()}"

    redis_client.zadd(
        key,
        {
            request_id: now
        }
    )

    redis_client.expire(
        key,
        window
    )

    return True
```

⚠️ This educational version is not fully atomic because concurrent workers can observe the same count before inserting their timestamps.

Use a Lua script or another atomic server-side implementation for a production-safe limiter.

## 10.4 Sliding-window counter

Sliding-window counter combines information from current and previous fixed windows.

It estimates recent request count without storing every individual timestamp.

Useful when a precise request log would consume too much memory.

## 10.5 Token bucket algorithm

Imagine a bucket containing tokens.

Each request consumes one token.

Tokens are added gradually.

If the bucket has tokens, the request is allowed.

Otherwise, it is rejected.

```text
            TOKEN GENERATOR
                   │
                   ▼
              TOKEN BUCKET
             ┌───────────┐
             │ ● ● ● ●   │
             │ ● ●       │
             └───────────┘
                   │
                   ▼
             REQUEST ARRIVES
                   │
            ┌──────┴──────┐
            │             │
         TOKEN         NO TOKEN
            │             │
            ▼             ▼
         ALLOW          REJECT
```

Study:

- Bucket capacity.
- Refill rate.
- Token consumption.
- Burst handling.
- Time calculations.
- Atomic updates.

## 10.6 Leaky bucket algorithm

Imagine water entering a bucket.

Water leaves through a small hole at a controlled rate.

Even if incoming requests arrive in bursts, processing can be smoothed.

Study:

- Queue capacity.
- Drain rate.
- Overflow handling.
- Request scheduling.
- Backpressure.

## 10.7 Rate limiter comparison

| Algorithm | Main Behaviour | Suitable Use |
|---|---|---|
| Fixed window | Counter per time window | Simple API limits |
| Sliding log | Exact timestamp tracking | Precise limits |
| Sliding counter | Weighted window estimate | Efficient approximate limits |
| Token bucket | Controlled bursts | APIs with burst allowance |
| Leaky bucket | Smooth processing | Traffic shaping |

## 10.8 Rate limiter project

Build a reusable RateLimiter library.

Features:

- User-based limits.
- IP-based limits.
- Endpoint-based limits.
- Multiple algorithms.
- Configurable windows.
- Atomic implementation.
- Remaining request count.
- Retry-after calculation.
- Tests for concurrent requests.

---

# 🧩 11. TOPIC 08 — SESSION MANAGEMENT

## 11.1 What is a session?

Suppose tum website par login karte ho.

Server needs a way to recognise that you are the same authenticated user across multiple HTTP requests.

A session represents authenticated or application state associated with a user.

Redis is commonly used to store session data.

### Architecture

```text
            USER LOGIN
                │
                ▼
         AUTHENTICATION
                │
                ▼
          SESSION CREATED
                │
                ▼
          SESSION ID
                │
                ▼
             REDIS
                │
                ▼
          FUTURE REQUESTS
                │
                ▼
          SESSION VALIDATION
```

## 11.2 Session data

Example:

```json
{
  "user_id": 101,
  "role": "student",
  "created_at": "2026-12-21T10:00:00Z"
}
```

Redis key:

```text
session:random-session-token
```

Store session:

```python
redis_client.set(
    session_key,
    json.dumps(session_data),
    ex=1800
)
```

Session expires after 30 minutes.

## 11.3 Session security

Study:

- Random session identifiers.
- Secure cookies.
- HttpOnly cookies.
- SameSite cookies.
- HTTPS.
- Session expiration.
- Session rotation.
- Logout.
- Revocation.
- CSRF protection.
- Authentication validation.

Never store plaintext passwords in Redis session records.

Never place sensitive session tokens in logs.

## 11.4 Session revocation

When a user logs out:

```python
redis_client.delete(session_key)
```

The next request should fail session validation.

### Practical project

Build a Session Manager.

Features:

- Create session.
- Validate session.
- Refresh session.
- Revoke session.
- Expire inactive sessions.
- Track session metadata.

---

# 🧩 12. TOPIC 09 — REDIS TRANSACTIONS

## 12.1 What is a transaction?

Imagine tum online shopping kar rahe ho.

You buy a product.

Two operations must happen:

1. Reduce available stock.
2. Record the purchase.

If only one operation succeeds, data can become inconsistent.

A transaction groups operations under defined execution semantics.

## 12.2 MULTI and EXEC

Redis transactions use:

- MULTI
- EXEC
- DISCARD
- WATCH

Example:

```redis
MULTI
SET account:101 800
SET account:102 700
EXEC
```

Commands are queued after `MULTI`.

`EXEC` executes the queued transaction.

## 12.3 WATCH

WATCH provides optimistic concurrency control.

Suppose two users try to update the same account balance.

Both read the same old value.

Both calculate a new value.

Without concurrency protection, one update may overwrite the other.

WATCH helps detect modifications to watched keys before EXEC.

Example:

```redis
WATCH account:101

MULTI
DECRBY account:101 100

EXEC
```

If the watched key is modified before EXEC, the transaction is aborted.

The application must handle the abort and decide whether to retry.

## 12.4 Optimistic concurrency

Optimistic concurrency assumes conflicts are relatively uncommon.

Instead of locking everything, the system checks whether the data changed before committing.

### Workflow

```text
READ VALUE
    │
    ▼
CALCULATE UPDATE
    │
    ▼
WATCH KEY
    │
    ▼
QUEUE TRANSACTION
    │
    ▼
EXEC
    │
 ┌──┴──┐
 │     │
OK   ABORT
 │     │
 ▼     ▼
DONE RETRY
```

## 12.5 Python transaction example

```python
import redis

client = redis.Redis(
    host="localhost",
    port=6379,
    decode_responses=True
)

def transfer(source, destination, amount):

    with client.pipeline() as pipe:

        while True:

            try:
                pipe.watch(source)

                balance = pipe.get(source)

                if balance is None:
                    raise ValueError(
                        "Source account not found"
                    )

                balance = int(balance)

                if balance < amount:
                    raise ValueError(
                        "Insufficient balance"
                    )

                pipe.multi()

                pipe.decrby(
                    source,
                    amount
                )

                pipe.incrby(
                    destination,
                    amount
                )

                pipe.execute()

                return True

            except redis.WatchError:
                continue

            finally:
                pipe.reset()
```

This is an educational transaction pattern.

Production implementations should also:

- Validate positive transfer amounts.
- Verify destination account existence.
- Limit retry attempts.
- Handle persistent contention.
- Consider idempotency.
- Define how account records are created.

## 12.6 Important transaction limitation

Redis transactions do not provide general rollback semantics like some relational databases.

If a command fails at execution time because of a runtime error, other queued commands may still execute.

Understand the difference between:

- Errors while queuing commands.
- Errors during EXEC.
- WATCH aborts.
- Runtime command errors.

---

# 🧩 13. TOPIC 10 — PIPELINING

## 13.1 What is pipelining?

Imagine tum restaurant mein ho.

Instead of placing one order, waiting, and then placing another, you submit several orders together.

Pipelining reduces network round trips by sending multiple commands without waiting for every individual response.

### Without pipelining

```text
CLIENT → COMMAND 1 → SERVER
CLIENT ← RESPONSE 1 ← SERVER

CLIENT → COMMAND 2 → SERVER
CLIENT ← RESPONSE 2 ← SERVER

CLIENT → COMMAND 3 → SERVER
CLIENT ← RESPONSE 3 ← SERVER
```

### With pipelining

```text
CLIENT
  │
  ├── COMMAND 1
  ├── COMMAND 2
  └── COMMAND 3
       │
       ▼
     SERVER
       │
       ▼
   RESPONSES
```

## 13.2 Python pipeline

```python
pipe = client.pipeline(
    transaction=False
)

pipe.set("student:101", "Aman")
pipe.set("student:102", "Rahul")
pipe.set("student:103", "Priya")

results = pipe.execute()
```

## 13.3 Pipelining vs transactions

Important distinction:

Pipelining reduces network round trips.

Transactions provide grouped execution semantics.

Pipelining does not automatically mean atomic execution.

## 13.4 When to use pipelining

- Bulk inserts.
- Multiple independent reads.
- Batch updates.
- Network-latency optimisation.

Avoid extremely large unbounded pipelines because they can increase memory usage and response latency.

---

# 🧩 14. TOPIC 11 — LUA SCRIPTING & REDIS FUNCTIONS

## 14.1 What is Lua scripting?

Redis supports server-side scripting with Lua.

Instead of sending multiple independent commands from the application, you can execute a script on Redis.

### Why is this useful?

Imagine checking account balance and then reducing it.

If you perform:

1. GET balance.
2. Check balance in application.
3. DECRBY balance.

Another request may change the balance between these operations.

A Lua script can perform the relevant logic atomically within Redis.

## 14.2 Basic Lua script

```lua
local balance = redis.call(
    "GET",
    KEYS[1]
)

if not balance then
    return redis.error_reply("ACCOUNT_NOT_FOUND")
end

balance = tonumber(balance)

local amount = tonumber(ARGV[1])

if amount <= 0 then
    return redis.error_reply("INVALID_AMOUNT")
end

if balance < amount then
    return redis.error_reply("INSUFFICIENT_BALANCE")
end

redis.call(
    "DECRBY",
    KEYS[1],
    amount
)

return balance - amount
```

### Understanding KEYS and ARGV

`KEYS` contains Redis keys supplied to the script.

`ARGV` contains additional arguments.

Example:

```text
KEYS[1] = account:101
ARGV[1] = 100
```

## 14.3 Python Lua execution

```python
script = """
local balance = redis.call("GET", KEYS[1])

if not balance then
    return -1
end

balance = tonumber(balance)
local amount = tonumber(ARGV[1])

if balance < amount then
    return 0
end

redis.call("DECRBY", KEYS[1], amount)

return 1
"""

transfer_script = client.register_script(script)

result = transfer_script(
    keys=["account:101"],
    args=[100]
)

print(result)
```

## 14.4 Lua atomicity

Redis executes a script without interleaving other normal command executions during that script's execution.

However, scripts block the main command execution path while running.

Therefore:

- Keep scripts short.
- Avoid expensive loops.
- Avoid unbounded processing.
- Validate arguments.
- Test failure cases.

Also, atomic execution does not imply rollback if a script encounters a runtime error after performing earlier writes.

## 14.5 Redis Functions

Redis Functions provide a server-side mechanism for deploying reusable functions.

Study:

- Function libraries.
- Function registration.
- Function invocation.
- Function persistence.
- Deployment.
- Version management.
- Error handling.

Important commands include:

```redis
FUNCTION LOAD
FUNCTION LIST
FUNCTION DELETE
FCALL
```

Availability and command behaviour should be checked against the Redis version deployed.

### Lua vs Functions

| Feature | Lua Scripts | Redis Functions |
|---|---|---|
| Execution | Server-side | Server-side |
| Purpose | Atomic server-side logic | Reusable server-side functions |
| Invocation | EVAL / EVALSHA | FCALL |
| Deployment | Script loading or execution | Function library deployment |
| Reusability | Application-managed | Server-managed library |

---

# 🧩 15. TOPIC 12 — BACKGROUND JOB PROCESSING

## 15.1 What is a background job?

Imagine tum ek website par registration karte ho.

Immediately response dena zaroori hai.

But after registration, system must:

- Send welcome email.
- Generate a PDF.
- Update analytics.
- Send notifications.

These tasks may take time.

Instead of making the user wait, application can schedule them for background processing.

## 15.2 Background worker architecture

```text
              USER REQUEST
                   │
                   ▼
               API SERVER
                   │
                   ▼
              CREATE JOB
                   │
                   ▼
                REDIS
                   │
                   ▼
             JOB QUEUE
                   │
           ┌───────┼───────┐
           │       │       │
           ▼       ▼       ▼
        WORKER  WORKER  WORKER
           │       │       │
           └───────┼───────┘
                   │
                   ▼
             JOB COMPLETED
```

## 15.3 Job structure

A job may contain:

```json
{
  "job_id": "job-101",
  "type": "send_email",
  "payload": {
    "user_id": 101
  },
  "status": "pending",
  "attempts": 0
}
```

## 15.4 Redis Lists as queues

Producer:

```python
job = {
    "job_id": "job-101",
    "type": "send_email",
    "user_id": 101
}

client.lpush(
    "jobs",
    json.dumps(job)
)
```

Worker:

```python
while True:

    result = client.brpop(
        "jobs",
        timeout=5
    )

    if result is None:
        continue

    queue_name, payload = result

    job = json.loads(payload)

    process_job(job)
```

### Problem with simple BRPOP queue

Once a worker removes a job, it owns the job.

If the worker crashes after removing it but before completing processing, the job may be lost.

Therefore, a production queue needs a more reliable acknowledgement and recovery strategy.

## 15.5 Reliable queue pattern

A simple reliable pattern uses separate processing and pending lists.

```text
         PENDING QUEUE
               │
               ▼
          WORKER CLAIMS
               │
               ▼
        PROCESSING QUEUE
               │
          ┌────┴────┐
          │         │
       SUCCESS    FAILURE
          │         │
          ▼         ▼
       REMOVE     RETRY / DLQ
```

Redis Lists can implement parts of this pattern using atomic list operations.

But recovery, ownership, duplicate processing and acknowledgement rules must be designed explicitly.

For more advanced processing, investigate Redis Streams and consumer groups.

## 15.6 Job retry

Suppose an email service is temporarily unavailable.

Should the worker retry?

Yes, when the failure is retryable.

Study:

- Retry attempts.
- Exponential backoff.
- Delayed jobs.
- Retry limits.
- Permanent failures.
- Dead-letter queues.
- Idempotency.

Example policy:

```text
Attempt 1 → Immediate
Attempt 2 → 5 seconds
Attempt 3 → 15 seconds
Attempt 4 → 60 seconds
Then → Dead Letter Queue
```

These are example values, not universal settings.

## 15.7 Idempotency

Suppose a payment notification is sent twice.

The same job may execute more than once because of retries or worker recovery.

An idempotent operation produces the intended effect even when the same request is processed repeatedly.

Example:

```text
job_id = payment-notification-101
```

Before processing, the worker checks whether that job has already completed.

For stronger correctness, use an appropriate durable idempotency record and define atomic transitions.

## 15.8 Background worker project

Build a reusable job system.

Required features:

- Job producer.
- Worker process.
- Job identifier.
- Job status.
- Retry mechanism.
- Delayed retry.
- Dead-letter handling.
- Idempotency.
- Worker heartbeat.
- Graceful shutdown.
- Monitoring.

---

# 🧩 16. TOPIC 13 — REDIS STREAMS & CONSUMER GROUPS

## 16.1 What is a stream?

Imagine a college notice board.

Every new announcement is added.

Students can read announcements later.

They can also track which announcements they have processed.

Redis Streams provide an append-oriented data structure for event records.

## 16.2 Create a stream entry

```redis
XADD events * user Aman action login
```

Redis generates an entry ID.

Example:

```text
1730000000000-0
```

## 16.3 Read entries

```redis
XRANGE events - +
```

Read using XREAD:

```redis
XREAD COUNT 10 STREAMS events 0
```

## 16.4 Consumer groups

Consumer groups allow multiple consumers to cooperate when processing stream entries.

```text
                REDIS STREAM
                      │
                      ▼
                CONSUMER GROUP
                      │
            ┌─────────┼─────────┐
            │         │         │
            ▼         ▼         ▼
        Consumer A Consumer B Consumer C
            │         │         │
            └─────────┼─────────┘
                      │
                      ▼
                 JOB PROCESSING
```

## 16.5 Create consumer group

```redis
XGROUP CREATE events workers 0 MKSTREAM
```

## 16.6 Read group entries

```redis
XREADGROUP GROUP workers worker-1
COUNT 5 BLOCK 5000
STREAMS events >
```

## 16.7 Acknowledge processed message

```redis
XACK events workers 1730000000000-0
```

Acknowledgement indicates that the consumer has finished processing the entry.

## 16.8 Pending entries

If a consumer receives a message but does not acknowledge it, the entry remains pending.

Inspect:

```redis
XPENDING events workers
```

## 16.9 Claim abandoned messages

Redis supports mechanisms to claim pending messages from inactive consumers.

Study:

- XCLAIM.
- XAUTOCLAIM.
- Consumer ownership.
- Pending Entry List.
- Idle time.
- Retry handling.

## 16.10 Consumer group reliability

Important questions:

1. What happens when a worker crashes?
2. How are pending entries recovered?
3. What happens if processing succeeds but acknowledgement fails?
4. How do you avoid duplicate side effects?
5. How do you handle poison messages?

### Poison message

A message that repeatedly fails processing.

It should not block the entire processing pipeline forever.

Use bounded retries and dead-letter handling.

## 16.11 Streams vs Lists vs Pub/Sub

| Feature | Lists | Streams | Pub/Sub |
|---|---|---|---|
| Data model | Queue-like list | Persistent event log | Message channels |
| Consumer groups | No native stream-style groups | Yes | No |
| Acknowledgements | Application-managed | XACK | No durable acknowledgement |
| Pending tracking | Application-managed | Built-in consumer-group tracking | No |
| Replay | Application-dependent | Yes, subject to retention | No |
| Best fit | Simple queues | Reliable event processing | Live notifications |

---

# 🧩 17. TOPIC 14 — REDIS PUB/SUB

## 17.1 What is Pub/Sub?

Imagine a teacher makes an announcement over a microphone.

Everyone currently listening receives the announcement.

This is publish/subscribe messaging.

One component publishes a message.

Other components subscribe to a channel.

```text
              PUBLISHER
                   │
                   ▼
              REDIS CHANNEL
                   │
          ┌────────┼────────┐
          │        │        │
          ▼        ▼        ▼
      Subscriber Subscriber Subscriber
          A        B        C
```

## 17.2 Publish message

```redis
PUBLISH notifications "New announcement"
```

## 17.3 Subscribe

```redis
SUBSCRIBE notifications
```

## 17.4 Pattern subscription

```redis
PSUBSCRIBE notification:*
```

## 17.5 Important limitation

Redis Pub/Sub is generally at-most-once delivery.

If a subscriber is disconnected when a message is published, it does not automatically receive that old message later.

Therefore, Pub/Sub is appropriate for live notifications where missed messages can be acceptable.

For durable event processing, investigate Redis Streams.

## 17.6 Pub/Sub project

Build a real-time notification service.

Features:

- Multiple subscribers.
- Multiple channels.
- Message publishing.
- Channel-based routing.
- Reconnection handling.
- Event logging.

---

# 🧩 18. TOPIC 15 — DISTRIBUTED LOCKS & COORDINATION

## 18.1 What is a distributed lock?

Imagine two workers trying to edit the same document.

If both modify it independently, data may become inconsistent.

A lock coordinates access to a shared resource.

In distributed systems, the workers may run on different machines.

A local Python `threading.Lock` cannot coordinate independent machines.

A distributed coordination mechanism may be required.

## 18.2 Basic Redis lock acquisition

```redis
SET lock:resource:101 unique-token NX PX 10000
```

Understand:

| Component | Meaning |
|---|---|
| SET | Create key |
| NX | Only if key does not exist |
| PX | Expiration in milliseconds |
| unique-token | Lock ownership identifier |

If Redis returns `OK`, lock acquisition succeeded.

If it returns null, another owner may hold the lock.

## 18.3 Why unique tokens matter

Imagine Worker A creates a lock.

Worker A pauses.

Lock expires.

Worker B acquires the same lock.

Worker A resumes and tries to release the lock.

If Worker A blindly deletes the key, it could delete Worker B's lock.

That is dangerous.

### Safe release

Use a Lua script to compare the stored token with the owner's token before deleting.

```lua
if redis.call(
    "GET",
    KEYS[1]
) == ARGV[1] then

    return redis.call(
        "DEL",
        KEYS[1]
    )

else
    return 0
end
```

## 18.4 Lock renewal

Long-running tasks may need lock renewal.

But renewal must verify ownership.

Never blindly extend a lock that might belong to another worker.

## 18.5 Lock limitations

Study:

- Lock expiration.
- Process pauses.
- Network delay.
- Lease expiration.
- Clock assumptions.
- Stale lock holders.
- Fencing tokens.
- Split-brain scenarios.

A lock alone does not guarantee that an old owner cannot continue modifying an external resource after its lease expires.

For critical systems, fencing tokens should be considered and enforced by the protected resource.

## 18.6 Redlock

Study the Redlock algorithm as a distributed locking approach involving multiple independent Redis instances.

Understand:

- Its assumptions.
- Timing model.
- Failure scenarios.
- Safety discussions.
- Criticisms and limitations.
- Appropriate use cases.

Do not treat Redlock as a universal solution to every distributed coordination problem.

## 18.7 Distributed lock lab

Build:

- Lock manager.
- Unique token generator.
- Acquire operation.
- Safe release.
- Lock renewal.
- Expiration handling.
- Concurrent worker tests.
- Failure simulation.

---

# 🧩 19. TOPIC 16 — OBSERVABILITY & APPLICATION MONITORING

## 19.1 What is observability?

Imagine tumhari application slow ho gayi.

You need to know:

- What failed?
- When did it fail?
- Which request was affected?
- Redis was healthy or not?
- How much latency occurred?

Observability means understanding system behaviour through available telemetry.

Three important pillars:

```text
              OBSERVABILITY
                    │
          ┌─────────┼─────────┐
          │         │         │
          ▼         ▼         ▼
         LOGS     METRICS    TRACES
```

### Logs

Detailed records of events.

### Metrics

Numerical measurements over time.

### Traces

Show how one request moves through multiple components.

## 19.2 Redis metrics

Monitor:

- Memory usage.
- Connected clients.
- Operations per second.
- Keyspace hits.
- Keyspace misses.
- Evicted keys.
- Expired keys.
- Command latency.
- Replication status.
- Persistence status.

Useful commands:

```redis
INFO
INFO memory
INFO stats
INFO clients
INFO persistence
INFO replication
SLOWLOG GET 20
LATENCY LATEST
```

## 19.3 Application-level metrics

Your application should also monitor:

```text
redis_connection_success_total
redis_connection_failure_total
redis_command_duration_seconds
redis_command_errors_total
redis_cache_hits_total
redis_cache_misses_total
redis_retry_total
redis_pool_exhaustion_total
```

These are illustrative metric names.

Use a consistent naming convention in the actual monitoring stack.

## 19.4 Graceful degradation

Suppose Redis becomes unavailable.

Should the entire application stop?

Not always.

Example:

If Redis is only used as a cache, the application may temporarily fetch directly from the database.

But if Redis stores critical session or coordination state, bypassing Redis may not be safe.

Understand:

- Fail-open.
- Fail-closed.
- Circuit breaker.
- Fallback.
- Load shedding.
- Backpressure.

### Fail-open

Allow the operation to continue when the dependency fails.

### Fail-closed

Reject or stop the operation when the dependency fails.

Choice depends on security and business requirements.

Example:

| Feature | Possible approach |
|---|---|
| Public product cache | Database fallback may be acceptable |
| Login rate limiter | Fail-closed may be safer |
| Payment idempotency state | Must not silently bypass protection |
| Analytics cache | Temporary degradation may be acceptable |

---

# 🧩 20. TOPIC 17 — BACKEND FRAMEWORK INTEGRATION

Now Redis ko actual backend frameworks ke saath integrate karte hain.

## 20.1 FastAPI integration

FastAPI is a Python framework for building APIs.

Install:

```bash
pip install fastapi uvicorn redis
```

Example:

```python
from contextlib import asynccontextmanager

import redis.asyncio as redis

from fastapi import FastAPI


@asynccontextmanager
async def lifespan(app: FastAPI):

    client = redis.Redis(
        host="localhost",
        port=6379,
        decode_responses=True
    )

    await client.ping()

    app.state.redis = client

    try:
        yield

    finally:
        await client.aclose()


app = FastAPI(
    lifespan=lifespan
)


@app.get("/health")
async def health():

    result = await app.state.redis.ping()

    return {
        "redis": result
    }
```

Run:

```bash
uvicorn main:app --reload
```

### What happened?

- Application starts.
- Redis client is created.
- Connectivity is checked.
- Client becomes available through application state.
- On shutdown, connection is closed.

In production, readiness and liveness checks should be designed separately.

## 20.2 Express integration

Install:

```bash
npm install express redis
npm install -D typescript tsx @types/express @types/node
```

Example:

```typescript
import express from "express";
import { createClient } from "redis";

const app = express();

const redisClient = createClient({
    url: process.env.REDIS_URL ??
        "redis://localhost:6379"
});

redisClient.on("error", (error) => {
    console.error("Redis error:", error);
});

async function start() {

    await redisClient.connect();

    app.get("/health", async (_req, res) => {

        try {
            const result = await redisClient.ping();

            res.json({
                redis: result
            });

        } catch {
            res.status(503).json({
                error: "Redis unavailable"
            });
        }
    });

    const server = app.listen(3000);

    async function shutdown() {

        server.close();

        if (redisClient.isOpen) {
            await redisClient.quit();
        }
    }

    process.on("SIGTERM", shutdown);
    process.on("SIGINT", shutdown);
}

start().catch(console.error);
```

## 20.3 Fastify integration

Fastify provides a plugin-based backend architecture.

Study:

- Plugin lifecycle.
- Decorators.
- Application hooks.
- Connection management.
- Shutdown lifecycle.
- Request-level dependency access.

Create a Redis plugin that registers one managed Redis client and exposes it to application routes.

### Framework comparison

| Framework | Language | Architecture |
|---|---|---|
| FastAPI | Python | Async API framework |
| Express | Node.js | Minimal middleware framework |
| Fastify | Node.js | Plugin-oriented backend framework |

---

# 🏗️ 21. MODULE PROJECTS

Now theory ko engineering projects mein convert karte hain. 🔥

Every project should contain:

- README.
- Source code.
- Tests.
- Configuration.
- Logging.
- Error handling.
- Usage examples.
- Architecture explanation.

## PROJECT 01 — Cache-Aside Service

Features:

- Cache lookup.
- Database fallback.
- TTL.
- Cache hit/miss metrics.
- Serialization.
- Error handling.

## PROJECT 02 — Cache Invalidation Engine

Features:

- Update invalidation.
- Delete invalidation.
- Versioned cache keys.
- TTL management.
- Invalidation events.
- Recovery mechanisms.

## PROJECT 03 — Advanced Rate Limiter

Features:

- Fixed window.
- Sliding-window log.
- Sliding-window counter.
- Token bucket.
- Leaky bucket.
- Atomic scripts.
- Concurrent tests.

## PROJECT 04 — Session Manager

Features:

- Session creation.
- Session validation.
- Session refresh.
- Session revocation.
- Expiration.
- Secure session identifiers.

## PROJECT 05 — Inventory Reservation System

Features:

- Inventory counters.
- Atomic reservation.
- Stock validation.
- Concurrent requests.
- Reservation expiration.
- Idempotent operations.

## PROJECT 06 — Background Worker Engine

Features:

- Job producers.
- Worker consumers.
- Retry system.
- Delayed jobs.
- Dead-letter queue.
- Idempotency.
- Graceful shutdown.

## PROJECT 07 — Event Processing Service

Features:

- Redis Streams.
- Consumer groups.
- Pending messages.
- Acknowledgement.
- Message recovery.
- Duplicate protection.

## PROJECT 08 — Notification Service

Features:

- Pub/Sub.
- Channel subscriptions.
- Event routing.
- Real-time message delivery.
- Subscriber reconnect handling.

## PROJECT 09 — Distributed Lock Lab

Features:

- Lock acquisition.
- Unique ownership.
- Safe release.
- Lease renewal.
- Fencing-token experiments.
- Failure testing.

## PROJECT 10 — Redis Observability Toolkit

Features:

- Health monitoring.
- Cache metrics.
- Latency metrics.
- Connection metrics.
- Error reporting.
- Diagnostic reports.

---

# 🎓 22. MAIN CAPSTONE — CAMPUSFLOW BACKEND PLATFORM

This is the final major project for Module 02.

You will build a backend system that combines the concepts learned in this module.

## 22.1 Project objective

Build a campus management backend with Redis integration.

The platform should support:

- Student profiles.
- Authentication sessions.
- Course catalogues.
- Course enrolment.
- Attendance.
- Notifications.
- Background processing.
- API protection.

## 22.2 Architecture

```text
                    CAMPUSFLOW
                        │
                  FRONTEND CLIENT
                        │
                        ▼
                    API GATEWAY
                        │
          ┌─────────────┼─────────────┐
          │             │             │
          ▼             ▼             ▼
      AUTH SERVICE  STUDENT API   COURSE API
          │             │             │
          └─────────────┼─────────────┘
                        │
                 SERVICE LAYER
                        │
          ┌─────────────┼─────────────┐
          │             │             │
          ▼             ▼             ▼
        CACHE       RATE LIMIT      SESSION
          │             │             │
          └─────────────┼─────────────┘
                        │
                        ▼
                      REDIS
                        │
          ┌─────────────┼─────────────┐
          │             │             │
          ▼             ▼             ▼
        STREAMS       QUEUES        PUB/SUB
          │             │             │
          ▼             ▼             ▼
       CONSUMERS      WORKERS     NOTIFICATIONS
                        │
                        ▼
                   SQL DATABASE
```

## 22.3 Required modules

### Authentication

- User login.
- Session creation.
- Session validation.
- Session expiration.
- Logout.

### Student management

- Create student.
- Read student.
- Update student.
- Delete student.
- Search student.

### Course management

- Course catalogue.
- Course details.
- Course enrolment.
- Course cache.

### Attendance

- Attendance recording.
- Attendance counter.
- Attendance retrieval.

### Notification

- Notification creation.
- Event publishing.
- Worker processing.
- Notification delivery status.

### API protection

- IP-based rate limits.
- User-based rate limits.
- Endpoint-specific policies.

### Background processing

- Email jobs.
- Notification jobs.
- Report generation.
- Retry processing.

## 22.4 Redis key design

| Key | Redis Type | Purpose |
|---|---|---|
| `session:{id}` | String | Session data |
| `student:{id}` | Hash | Cached profile |
| `course:{id}` | String/Hash | Course cache |
| `courses:all` | Set | Course identifiers |
| `rate:{user_id}` | Algorithm-dependent | Rate limit state |
| `attendance:{id}` | String | Attendance counter |
| `notifications` | Stream | Notification events |
| `jobs` | List or Stream | Background jobs |
| `leaderboard` | Sorted Set | Student ranking |
| `lock:enrolment:{id}` | String | Coordination experiment |

Key naming must be consistent and documented.

## 22.5 Required API endpoints

```text
POST   /auth/login
POST   /auth/logout
GET    /auth/session

POST   /students
GET    /students/{id}
PUT    /students/{id}
DELETE /students/{id}

GET    /courses
GET    /courses/{id}
POST   /courses/{id}/enrol

POST   /attendance/{student_id}
GET    /attendance/{student_id}

GET    /leaderboard

GET    /health
GET    /metrics
```

## 22.6 Acceptance criteria

- All endpoints validate input.
- Authentication is enforced where required.
- Sessions expire correctly.
- Rate limits work under concurrency.
- Cache invalidation works after updates.
- Background jobs are recoverable.
- Stream messages are acknowledged.
- Duplicate job processing is handled.
- Errors are logged.
- Redis health is monitored.
- Tests cover failure scenarios.
- Configuration uses environment variables.

---

# 📁 23. RECOMMENDED REPOSITORY STRUCTURE

```text
redis-level-02-module-02/
│
├── README.md
│
├── src/
│   │
│   ├── architecture/
│   │   ├── repositories/
│   │   ├── services/
│   │   └── dependencies/
│   │
│   ├── caching/
│   │   ├── cache_aside.py
│   │   ├── read_through.py
│   │   ├── write_through.py
│   │   ├── write_behind.py
│   │   ├── invalidation.py
│   │   └── stampede_protection.py
│   │
│   ├── rate_limiting/
│   │   ├── fixed_window.py
│   │   ├── sliding_log.py
│   │   ├── sliding_counter.py
│   │   ├── token_bucket.py
│   │   └── leaky_bucket.py
│   │
│   ├── sessions/
│   │   ├── manager.py
│   │   ├── validation.py
│   │   └── revocation.py
│   │
│   ├── transactions/
│   │   ├── pipelines.py
│   │   ├── optimistic_lock.py
│   │   └── lua_scripts.py
│   │
│   ├── workers/
│   │   ├── producer.py
│   │   ├── consumer.py
│   │   ├── retry.py
│   │   └── dead_letter.py
│   │
│   ├── streams/
│   │   ├── producer.py
│   │   ├── consumer_group.py
│   │   ├── recovery.py
│   │   └── acknowledgement.py
│   │
│   ├── messaging/
│   │   └── pubsub.py
│   │
│   ├── coordination/
│   │   ├── lock_manager.py
│   │   └── fencing.py
│   │
│   ├── monitoring/
│   │   ├── metrics.py
│   │   ├── health.py
│   │   └── diagnostics.py
│   │
│   └── api/
│       ├── fastapi/
│       ├── express/
│       └── fastify/
│
├── capstone/
│   └── campusflow/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── concurrency/
│   └── failure/
│
├── scripts/
│
├── docs/
│   ├── architecture/
│   ├── experiments/
│   └── decisions/
│
└── .github/
    └── workflows/
```

---

# 📊 24. IMPLEMENTATION LOC REQUIREMENT

## Mandatory target: 3,500+ meaningful LOC

M02 must contain at least 3,500 meaningful implementation lines.

### Suggested allocation

| Component | Target LOC |
|---|---:|
| Application architecture | 300 |
| Caching service | 500 |
| Cache invalidation engine | 350 |
| Rate limiter | 450 |
| Session manager | 300 |
| Transaction and Lua experiments | 350 |
| Background worker system | 450 |
| Streams and event processing | 350 |
| Observability toolkit | 250 |
| Tests and integration utilities | 250 |
| **Total** | **3,500+** |

### What counts?

✅ Working source code.

✅ Reusable implementations.

✅ Algorithms.

✅ Integration tests.

✅ Concurrency tests.

✅ Failure handling.

✅ Monitoring utilities.

✅ Background worker implementations.

### What does not count?

❌ Blank lines.

❌ Artificial padding.

❌ Repeated boilerplate.

❌ Duplicate code.

❌ Comments pretending to be implementation.

**3,500+ LOC is a required implementation target, not a claim that implementation has already been completed.**

---

# 🧪 25. PRACTICAL LAB CHECKLIST

| Lab | Task | Expected Result |
|---|---|---|
| L01 | Build service/repository architecture | Separation of concerns |
| L02 | Implement cache-aside | Cache hits and misses |
| L03 | Implement write-through workflow | Coordinated updates |
| L04 | Implement invalidation | Stale data reduced |
| L05 | Simulate cache stampede | Understand concurrency |
| L06 | Implement negative caching | Avoid repeated misses |
| L07 | Implement TTL jitter | Avoid synchronized expiry |
| L08 | Build fixed-window limiter | Request counting |
| L09 | Build sliding-window limiter | Recent request control |
| L10 | Implement token bucket | Burst-aware limiting |
| L11 | Implement session manager | Session lifecycle |
| L12 | Implement WATCH transaction | Optimistic concurrency |
| L13 | Implement Lua script | Atomic server-side logic |
| L14 | Build job queue | Background execution |
| L15 | Implement retry handling | Failure recovery |
| L16 | Build Streams consumer group | Event processing |
| L17 | Implement Pub/Sub | Live communication |
| L18 | Implement distributed lock | Coordination |
| L19 | Build observability toolkit | Operational visibility |
| L20 | Integrate Redis with API | Backend integration |

---

# 🧠 26. CONCEPTUAL KNOWLEDGE CHECKPOINTS

Before moving to Module 03, answer these questions confidently.

## Application architecture

1. What is the repository pattern?
2. Why use a service layer?
3. What is dependency injection?
4. Why separate Redis access from business logic?

## Caching

5. What is a cache hit?
6. What is a cache miss?
7. What is cache-aside?
8. What is write-through?
9. What is write-behind?
10. What is cache invalidation?
11. What is stale data?
12. What is cache stampede?
13. What is cache penetration?
14. What is cache avalanche?

## Rate limiting

15. What is a fixed-window limiter?
16. How does sliding-window logging work?
17. What is a token bucket?
18. What is a leaky bucket?
19. Why is atomicity important in rate limiting?

## Transactions

20. What is MULTI/EXEC?
21. What is WATCH?
22. What is optimistic concurrency?
23. What is pipelining?
24. Why is pipelining different from transactions?
25. What are Lua scripts?

## Background processing

26. What is a background job?
27. What is a worker?
28. What is a dead-letter queue?
29. What is idempotency?
30. What is a Redis Stream consumer group?
31. What is a pending entry?
32. What is message acknowledgement?

## Distributed coordination

33. What is a distributed lock?
34. Why use unique lock tokens?
35. Why is safe release necessary?
36. What is a fencing token?
37. What are the limitations of Redis-based locks?

---

# 📝 27. MODULE ASSESSMENT — MCQ

**Q1. Which caching pattern checks Redis before querying the database?**

A. Write-around  
B. Cache-aside  
C. Write-behind  
D. None

**Q2. What does a cache hit mean?**

A. Data found in cache  
B. Database unavailable  
C. Key deleted  
D. Connection failed

**Q3. Which algorithm uses tokens that refill over time?**

A. Fixed window  
B. Token bucket  
C. Sliding log  
D. Random eviction

**Q4. What does WATCH provide?**

A. Data compression  
B. Optimistic concurrency control  
C. Encryption  
D. Backup

**Q5. Which command executes queued transaction commands?**

A. MULTI  
B. EXEC  
C. WATCH  
D. DISCARD

**Q6. What is Redis pipelining primarily used for?**

A. Reducing network round trips  
B. Encrypting data  
C. Creating databases  
D. Deleting sessions

**Q7. Which Redis feature supports consumer groups?**

A. Strings  
B. Lists  
C. Streams  
D. Pub/Sub

**Q8. What does XACK do?**

A. Deletes a stream  
B. Acknowledges processed stream entries  
C. Creates a consumer  
D. Publishes a message

**Q9. Redis Pub/Sub generally provides which delivery model?**

A. At-most-once  
B. Exactly-once  
C. Guaranteed replay  
D. Durable acknowledgement

**Q10. Why does a distributed lock need an ownership token?**

A. To increase memory usage  
B. To prevent one owner from releasing another owner's lock  
C. To disable expiration  
D. To create a database

## Answer key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | A |
| Q3 | B |
| Q4 | B |
| Q5 | B |
| Q6 | A |
| Q7 | C |
| Q8 | B |
| Q9 | A |
| Q10 | B |

---

# 💼 28. INDUSTRY ENGINEERING SCENARIOS

## Scenario 01 — E-commerce product caching

Problem:

Thousands of users request the same product information.

Questions:

- Which caching strategy should you choose?
- How will you invalidate the cache after an update?
- How will you prevent stampedes?
- How will you measure hit ratio?

Relevant topics:

Cache-aside, invalidation, TTL, stampede protection.

## Scenario 02 — Login API protection

Problem:

An attacker sends repeated login requests.

Questions:

- How will you identify the user?
- Should limits be based on IP, account or both?
- Which rate-limiting algorithm is appropriate?
- What happens when Redis becomes unavailable?

Relevant topics:

Rate limiting, Lua, atomic counters, security.

## Scenario 03 — Payment processing

Problem:

A payment worker receives the same job more than once.

Questions:

- How will you prevent duplicate side effects?
- How will you implement idempotency?
- How will you recover failed jobs?
- How will you monitor job state?

Relevant topics:

Transactions, background workers, idempotency, Streams.

## Scenario 04 — Real-time notifications

Problem:

A notification service needs to deliver live updates.

Questions:

- Should you use Pub/Sub or Streams?
- Do notifications need replay?
- What happens when a subscriber disconnects?
- How will reconnect work?

Relevant topics:

Pub/Sub, Streams, event processing.

## Scenario 05 — Inventory reservation

Problem:

Two users attempt to purchase the last available product simultaneously.

Questions:

- How do you prevent overselling?
- How do you perform atomic reservation?
- How should reservation expiration work?
- How do you recover abandoned reservations?

Relevant topics:

Lua, transactions, TTL, distributed coordination.

---

# 🎓 29. CSE CONNECTIONS

Redis application engineering is directly connected to core CSE subjects.

| Redis Topic | CSE Subject |
|---|---|
| Repository pattern | Software Engineering |
| Dependency injection | Software Architecture |
| Cache algorithms | Operating Systems |
| Hashing | Data Structures |
| Rate limiting | Algorithms |
| Transactions | Database Management Systems |
| Optimistic concurrency | DBMS and Concurrency |
| Lua scripts | Programming Languages |
| Background workers | Operating Systems |
| Message queues | Distributed Systems |
| Streams | Event-driven Architecture |
| Distributed locks | Distributed Systems |
| Idempotency | System Design |
| Observability | Site Reliability Engineering |
| API integration | Web Development |

This module connects database knowledge with backend engineering.

---

# 📖 30. OFFICIAL LEARNING RESOURCES

Use official documentation as your primary technical reference.

### Redis

- Documentation: https://redis.io/docs/latest/
- Commands: https://redis.io/docs/latest/commands/
- Transactions: https://redis.io/docs/latest/develop/using-commands/transactions/
- Pipelining: https://redis.io/docs/latest/develop/using-commands/pipelining/
- Lua scripting: https://redis.io/docs/latest/develop/programmability/eval-intro/
- Redis Functions: https://redis.io/docs/latest/develop/programmability/functions-intro/
- Streams: https://redis.io/docs/latest/develop/data-types/streams/
- Pub/Sub: https://redis.io/docs/latest/develop/pubsub/

### Python and backend frameworks

- Python: https://docs.python.org/3/
- redis-py: https://redis.readthedocs.io/
- FastAPI: https://fastapi.tiangolo.com/

### Node.js

- Node.js: https://nodejs.org/docs/latest/api/
- node-redis: https://github.com/redis/node-redis
- Express: https://expressjs.com/
- Fastify: https://fastify.dev/

---

# 🏁 31. FINAL MODULE COMPLETION CHECKLIST

## Architecture

- [ ] Repository pattern understood.
- [ ] Service layer implemented.
- [ ] Dependency injection understood.
- [ ] Redis integration separated from business logic.

## Caching

- [ ] Cache-aside implemented.
- [ ] Read-through understood.
- [ ] Write-through implemented.
- [ ] Write-behind understood.
- [ ] Write-around understood.
- [ ] Cache invalidation implemented.
- [ ] TTL strategies understood.
- [ ] Cache stampede investigated.
- [ ] Cache penetration investigated.
- [ ] Cache avalanche investigated.

## Rate limiting

- [ ] Fixed-window limiter implemented.
- [ ] Sliding-window log implemented.
- [ ] Sliding-window counter understood.
- [ ] Token bucket implemented.
- [ ] Leaky bucket implemented.
- [ ] Atomic rate limiting tested.

## Sessions

- [ ] Session manager implemented.
- [ ] Session validation implemented.
- [ ] Session revocation implemented.
- [ ] Expiration configured.
- [ ] Cookie security understood.

## Transactions

- [ ] MULTI/EXEC understood.
- [ ] WATCH implemented.
- [ ] Optimistic concurrency tested.
- [ ] Pipelining implemented.
- [ ] Lua scripts implemented.
- [ ] Redis Functions studied.

## Background processing

- [ ] Job producer implemented.
- [ ] Worker implemented.
- [ ] Retry mechanism implemented.
- [ ] Dead-letter handling implemented.
- [ ] Idempotency implemented.
- [ ] Streams consumer groups implemented.
- [ ] Pending entry recovery tested.
- [ ] Pub/Sub implemented.

## Distributed coordination

- [ ] Lock acquisition implemented.
- [ ] Unique token ownership implemented.
- [ ] Safe release implemented.
- [ ] Lock renewal studied.
- [ ] Fencing tokens understood.
- [ ] Failure scenarios tested.

## Observability

- [ ] Structured logs implemented.
- [ ] Cache metrics implemented.
- [ ] Latency metrics implemented.
- [ ] Error metrics implemented.
- [ ] Health checks implemented.
- [ ] Graceful degradation strategy documented.

## Capstone

- [ ] CampusFlow backend implemented.
- [ ] API endpoints implemented.
- [ ] Authentication integrated.
- [ ] Caching integrated.
- [ ] Rate limiting integrated.
- [ ] Background workers integrated.
- [ ] Event processing integrated.
- [ ] Tests passed.
- [ ] Documentation completed.
- [ ] 3,500+ meaningful LOC target verified.

---

# 🎉 32. MODULE 02 COMPLETION

Bhai, ab tum sirf Redis ko application se connect nahi kar rahe.

Ab tum Redis se actual backend problems solve kar rahe ho. 🔥

Tumne seekha:

- Application architecture.
- Advanced caching.
- Cache consistency.
- Rate limiting.
- Transactions.
- Lua scripting.
- Background jobs.
- Streams.
- Pub/Sub.
- Distributed coordination.
- Monitoring.
- Backend framework integration.

Ab tumhe ek important engineering difference samajhna chahiye:

**A working application and a reliable application are not the same thing.**

A working application tab hoti hai jab normal requests successfully complete hoti hain.

A reliable application tab hoti hai jab:

- Concurrent requests safely handle hoti hain.
- Failures recover kiye ja sakte hain.
- Duplicate jobs controlled hote hain.
- Cache stale data manage karta hai.
- Rate limits correctly enforce hote hain.
- Operations monitor ki ja sakti hain.

That is the engineering mindset we are building. 🧠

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

# 🚀 NEXT DESTINATION

## MODULE 03 — FULL-STACK REDIS APPLICATION ENGINEERING

Next module mein hum complete application engineering karenge:

- Full-stack architecture.
- Backend API development.
- Frontend integration.
- Authentication and sessions.
- WebSockets and SSE.
- Distributed background processing.
- Full-stack caching.
- Performance engineering.
- Testing.
- Security.
- Production deployment.
- Monitoring.
- CI/CD.

---

## ❤️ FINAL WORD

Ek baat yaad rakhna:

Redis mein `SET` aur `GET` seekhna easy hai.

Lekin 5,000 users ek hi waqt mein same cache key access kar rahe hon, database slow ho, worker crash ho jaye aur Redis temporarily unavailable ho...

Tab actual engineering shuru hoti hai. 😂

**Learn the pattern. Understand the failure. Build the solution. Test the behaviour.**

🔥 MODULE 02 — ADVANCED DATA OPERATIONS & APPLICATION INTEGRATION.
