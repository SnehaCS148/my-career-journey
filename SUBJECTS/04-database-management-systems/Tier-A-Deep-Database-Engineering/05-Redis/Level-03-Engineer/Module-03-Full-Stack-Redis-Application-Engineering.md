# 🔴 REDIS LEVEL 02 — MODULE 03
# Full-Stack Redis Application Engineering

> 🚀 Mission: Build, test, secure, deploy and monitor a complete full-stack application powered by Redis.

---

# 🧭 00. MODULE NAVIGATION

```text
                  REDIS LEARNING JOURNEY
                           │
                           ▼
                    LEVEL 01 — UNDERSTAND
                           │
              ┌────────────┼────────────┐
              │            │            │
             M01          M02          M03
          Fundamentals  Architecture  Data Structures
                           │
                           ▼
                    LEVEL 02 — IMPLEMENT
                           │
              ┌────────────┼────────────┐
              │            │            │
             M01          M02          M03
           Clients      Advanced     Full-Stack
           & CLI        Operations   Engineering
                           │
                           ▼
                    LEVEL 03 — ADVANCE
```

## Previous modules recap

| Module | What you learned |
|---|---|
| Level 02 M01 | Redis environment, CLI, Python clients, Node.js clients, connection management |
| Level 02 M02 | Application architecture, caching, rate limiting, transactions, workers, Streams, Pub/Sub, distributed locks |
| Level 02 M03 | Full-stack application development, production engineering, testing, security, deployment and monitoring |

## What makes M03 different?

Pichhle modules mein humne individual components banaye.

Ab hum unhe ek actual application mein integrate karenge.

Imagine:

Tum ek college management platform bana rahe ho.

Students login karenge, courses browse karenge, enrolment karenge, notifications receive karenge aur apna dashboard use karenge.

System ke andar:

- React frontend hoga.
- Backend API hogi.
- Redis caching hogi.
- Authentication aur session management hoga.
- Background workers honge.
- Real-time notifications hongi.
- Database persistence hogi.
- Monitoring aur automated testing hogi.

Ye sab milkar ek complete software system banayenge.

---

# 🎯 01. LEARNING OBJECTIVES

Module complete hone ke baad tum:

1. Full-stack application architecture design kar sakoge.
2. Frontend aur backend communication implement kar sakoge.
3. REST APIs design aur develop kar sakoge.
4. Redis ko application lifecycle ke saath integrate kar sakoge.
5. Secure authentication aur session management implement kar sakoge.
6. WebSockets aur Server-Sent Events understand kar sakoge.
7. Redis Pub/Sub aur Streams ke through real-time systems build kar sakoge.
8. Background job processing implement kar sakoge.
9. Multi-layer caching architecture design kar sakoge.
10. Performance bottlenecks identify kar sakoge.
11. Unit, integration aur end-to-end tests likh sakoge.
12. Concurrency aur failure scenarios test kar sakoge.
13. Redis security configuration implement kar sakoge.
14. Docker-based deployment configure kar sakoge.
15. Production monitoring aur observability establish kar sakoge.
16. CI/CD pipeline build kar sakoge.
17. Application reliability aur graceful degradation implement kar sakoge.
18. Complete Redis-powered full-stack capstone develop kar sakoge.

---

# 🗺️ 02. MODULE ROADMAP

| No. | Domain | Main Outcome |
|---|---|---|
| 01 | Full-Stack Architecture | Complete application structure |
| 02 | Backend API Engineering | REST API development |
| 03 | Frontend Integration | React + Redis-backed API |
| 04 | Authentication & Sessions | Secure identity management |
| 05 | WebSockets & SSE | Real-time communication |
| 06 | Distributed Background Processing | Reliable workers |
| 07 | Full-Stack Caching | Multi-layer cache design |
| 08 | Performance Engineering | Latency and throughput optimisation |
| 09 | Testing Engineering | Application quality assurance |
| 10 | Security Engineering | Production security |
| 11 | Deployment Engineering | Containerised deployment |
| 12 | Monitoring & Reliability | Operational visibility |
| 13 | CI/CD Engineering | Automated delivery |
| 14 | Capstone | CampusFlow full-stack platform |

---

# 🧩 03. TOPIC 01 — FULL-STACK APPLICATION ARCHITECTURE

## 3.1 What is a full-stack application?

Let's start from zero.

Imagine tum ek restaurant visit karte ho.

Tum menu dekhte ho, order place karte ho, kitchen food prepare karti hai aur waiter tumhe food deliver karta hai.

Different people different responsibilities handle karte hain.

Software applications bhi similar architecture follow karti hain.

```text
                 USER
                  │
                  ▼
              FRONTEND
           (React Interface)
                  │
                  ▼
              HTTP REQUEST
                  │
                  ▼
              BACKEND API
             (FastAPI/Node)
                  │
          ┌───────┴────────┐
          │                │
          ▼                ▼
       REDIS            DATABASE
          │                │
          └───────┬────────┘
                  │
                  ▼
              RESPONSE
                  │
                  ▼
              FRONTEND
```

### Frontend

Frontend is the part users interact with.

Examples:

- Login page.
- Dashboard.
- Student profile.
- Course catalogue.
- Notification panel.

Technology:

- HTML
- CSS
- JavaScript
- TypeScript
- React

### Backend

Backend handles application logic.

Examples:

- Authentication.
- Data validation.
- Business rules.
- API processing.
- Database access.
- Redis operations.

Technology:

- Python.
- FastAPI.
- Node.js.
- Express.
- Fastify.

### Database

Stores persistent application information.

For this capstone, PostgreSQL will be the primary relational database.

Redis will handle selected fast-access and coordination workloads.

## 3.2 Why not store everything in Redis?

Good question! 😂

Redis is fast, but speed alone does not make it the right storage system for every problem.

Consider:

| Requirement | Suitable Component |
|---|---|
| Persistent student records | PostgreSQL |
| Frequently accessed student data | Redis cache |
| Temporary session state | Redis |
| Real-time event delivery | Redis Pub/Sub or Streams |
| Background job coordination | Redis-based worker system |
| Long-term financial records | Durable database |
| Temporary rate-limit counters | Redis |

**Important principle: Redis should complement the primary database when the application requires both durable records and fast operational state.**

## 3.3 Recommended architecture

```text
                         USERS
                           │
                           ▼
                     REACT FRONTEND
                           │
                     HTTPS / WSS
                           │
                           ▼
                      API GATEWAY
                           │
                 ┌─────────┴─────────┐
                 │                   │
                 ▼                   ▼
            AUTH SERVICE        APP SERVICES
                 │                   │
                 └─────────┬─────────┘
                           │
                      SERVICE LAYER
                           │
              ┌────────────┼────────────┐
              │            │            │
              ▼            ▼            ▼
          CACHE LAYER  SESSION LAYER  JOB LAYER
              │            │            │
              └────────────┼────────────┘
                           │
                           ▼
                          REDIS
                           │
                  ┌────────┴────────┐
                  │                 │
                  ▼                 ▼
              POSTGRESQL        WORKERS
                                    │
                                    ▼
                              EXTERNAL SERVICES
```

## 3.4 Separation of concerns

A component should have a clearly defined responsibility.

Example:

```text
frontend/
    Handles user interface.

backend/api/
    Handles HTTP requests.

backend/services/
    Handles business logic.

backend/repositories/
    Handles database access.

backend/cache/
    Handles Redis caching.

backend/workers/
    Handles background jobs.

backend/security/
    Handles authentication and authorisation.
```

### Why is this important?

Suppose tomorrow you replace PostgreSQL with another database.

If your entire business logic is tightly coupled to PostgreSQL queries, replacement becomes difficult.

But if database operations are isolated behind repository interfaces, the change becomes easier.

This is called loose coupling.

## 3.5 Architecture exercise

Design a simple architecture for:

- Student registration.
- Student login.
- Course browsing.
- Course enrolment.
- Notification delivery.

Identify which operations use Redis and which require persistent database storage.

---

# 🧩 04. TOPIC 02 — BACKEND API ENGINEERING

## 4.1 What is an API?

API stands for Application Programming Interface.

Imagine frontend and backend are two people speaking different languages.

An API acts like a communication contract.

Frontend sends a request.

Backend processes it.

Backend returns a response.

```text
FRONTEND
   │
   │ GET /students/101
   ▼
BACKEND
   │
   │ Fetch student information
   ▼
DATABASE / CACHE
   │
   ▼
BACKEND RESPONSE
   │
   ▼
FRONTEND
```

## 4.2 HTTP methods

| Method | Purpose | Example |
|---|---|---|
| GET | Retrieve data | Get student |
| POST | Create resource | Register student |
| PUT | Replace resource | Replace profile |
| PATCH | Partially update | Update email |
| DELETE | Remove resource | Delete student |

## 4.3 HTTP status codes

| Status | Meaning |
|---|---|
| 200 | OK |
| 201 | Created |
| 204 | No Content |
| 400 | Bad Request |
| 401 | Unauthenticated |
| 403 | Forbidden |
| 404 | Not Found |
| 409 | Conflict |
| 422 | Validation Error |
| 429 | Too Many Requests |
| 500 | Internal Server Error |
| 503 | Service Unavailable |

## 4.4 API request lifecycle

Suppose a user requests:

```http
GET /api/students/101
```

The lifecycle:

```text
HTTP REQUEST
     │
     ▼
ROUTER
     │
     ▼
AUTHENTICATION
     │
     ▼
RATE LIMIT CHECK
     │
     ▼
INPUT VALIDATION
     │
     ▼
SERVICE LAYER
     │
     ▼
CACHE LOOKUP
     │
     ├── HIT ──────▶ RETURN
     │
     └── MISS
           │
           ▼
       DATABASE
           │
           ▼
       CACHE STORE
           │
           ▼
        RESPONSE
```

## 4.5 FastAPI implementation

Install:

```bash
pip install fastapi uvicorn redis sqlalchemy
```

Basic API:

```python
from fastapi import FastAPI, HTTPException

app = FastAPI()


students = {
    101: {
        "id": 101,
        "name": "Aman",
        "course": "CSE"
    }
}


@app.get("/api/students/{student_id}")
async def get_student(student_id: int):

    student = students.get(student_id)

    if student is None:
        raise HTTPException(
            status_code=404,
            detail="Student not found"
        )

    return student
```

This example uses in-memory data only to demonstrate routing. It is not a persistent application.

## 4.6 API validation

Never trust incoming client data.

Example:

```python
from pydantic import BaseModel, Field


class StudentCreate(BaseModel):

    name: str = Field(
        min_length=2,
        max_length=100
    )

    email: str

    age: int = Field(
        ge=16,
        le=100
    )
```

Validation protects the application from invalid input.

## 4.7 API pagination

Imagine the database contains 100,000 students.

Returning all records in one request is inefficient.

Pagination returns data in manageable portions.

Example:

```http
GET /api/students?page=2&limit=20
```

Offset-based pagination:

```sql
SELECT *
FROM students
ORDER BY id
LIMIT 20 OFFSET 20;
```

For large datasets, cursor-based pagination may perform better.

## 4.8 API design requirements

Study and implement:

- Request validation.
- Response schemas.
- Pagination.
- Filtering.
- Sorting.
- Error handling.
- Authentication dependencies.
- Rate limiting.
- API versioning.
- OpenAPI documentation.
- Request IDs.
- Structured logging.

### Practical challenge

Build a complete Student API with:

- Create.
- Read.
- Update.
- Delete.
- Pagination.
- Search.
- Validation.
- Consistent error responses.

---

# 🧩 05. TOPIC 03 — FRONTEND INTEGRATION

## 5.1 How does React communicate with Redis?

Important question!

React should generally not connect directly to a private Redis instance.

Why?

Because exposing Redis credentials and network access to a browser would create a serious security risk.

Correct architecture:

```text
REACT FRONTEND
       │
       ▼
   BACKEND API
       │
       ▼
     REDIS
       │
       ▼
   DATABASE
```

The backend owns Redis access.

The frontend communicates through HTTP APIs or real-time protocols.

## 5.2 React API request

```typescript
interface Student {
    id: number;
    name: string;
    course: string;
}

async function getStudent(
    studentId: number
): Promise<Student> {

    const response = await fetch(
        `/api/students/${studentId}`,
        {
            credentials: "include"
        }
    );

    if (!response.ok) {
        throw new Error(
            "Unable to fetch student"
        );
    }

    return response.json();
}
```

## 5.3 Loading, success and error states

Every network request can have three major UI states.

```text
           API REQUEST
                │
         ┌──────┴──────┐
         │             │
         ▼             ▼
      LOADING        RESPONSE
                        │
                ┌───────┴───────┐
                │               │
                ▼               ▼
             SUCCESS          ERROR
                │               │
                ▼               ▼
           SHOW DATA       SHOW MESSAGE
```

React example:

```tsx
import { useEffect, useState } from "react";

interface Student {
    id: number;
    name: string;
    course: string;
}

export function StudentProfile() {

    const [student, setStudent] =
        useState<Student | null>(null);

    const [loading, setLoading] =
        useState(true);

    const [error, setError] =
        useState<string | null>(null);

    useEffect(() => {

        async function loadStudent() {

            try {

                const response = await fetch(
                    "/api/students/101",
                    {
                        credentials: "include"
                    }
                );

                if (!response.ok) {
                    throw new Error(
                        "Request failed"
                    );
                }

                const data = await response.json();

                setStudent(data);

            } catch (error) {

                setError(
                    error instanceof Error
                        ? error.message
                        : "Unknown error"
                );

            } finally {

                setLoading(false);
            }
        }

        loadStudent();

    }, []);

    if (loading) {
        return <p>Loading...</p>;
    }

    if (error) {
        return <p>{error}</p>;
    }

    if (!student) {
        return <p>No student found.</p>;
    }

    return (
        <section>
            <h2>{student.name}</h2>
            <p>{student.course}</p>
        </section>
    );
}
```

## 5.4 Frontend caching vs Redis caching

These are different layers.

### Browser-side caching

May store data in:

- React Query cache.
- SWR cache.
- Browser memory.
- HTTP cache.
- Service worker cache.

### Server-side caching

Redis stores selected data accessible to backend instances.

```text
                FRONTEND
                    │
              CLIENT CACHE
                    │
                    ▼
                BACKEND
                    │
               REDIS CACHE
                    │
                    ▼
                 DATABASE
```

Each layer needs its own invalidation and freshness policy.

## 5.5 Frontend integration project

Create:

- Login page.
- Student dashboard.
- Course catalogue.
- Course details.
- Notification panel.
- Profile editor.
- Error and loading states.

---

# 🧩 06. TOPIC 04 — AUTHENTICATION & SESSION SECURITY

## 6.1 Authentication vs authorisation

These concepts are not identical.

Authentication asks:

**Who are you?**

Authorisation asks:

**What are you allowed to do?**

Example:

A student can view courses.

An administrator can create and modify courses.

Both may be authenticated, but their permissions differ.

## 6.2 Session-based authentication

A simplified session flow:

```text
USER ENTERS CREDENTIALS
          │
          ▼
BACKEND VALIDATES PASSWORD
          │
          ▼
CREATE RANDOM SESSION ID
          │
          ▼
STORE SESSION IN REDIS
          │
          ▼
SEND SESSION COOKIE
          │
          ▼
BROWSER STORES COOKIE
          │
          ▼
FUTURE REQUESTS INCLUDE COOKIE
          │
          ▼
BACKEND VALIDATES SESSION
```

## 6.3 Session structure

Example:

```json
{
  "user_id": 101,
  "role": "student",
  "created_at": "2026-12-21T10:00:00Z",
  "last_activity": "2026-12-21T10:10:00Z"
}
```

Redis key:

```text
session:<random-session-id>
```

Store:

```python
import json
import secrets


def create_session(redis_client, user_id):

    session_id = secrets.token_urlsafe(32)

    session = {
        "user_id": user_id,
        "role": "student"
    }

    redis_client.set(
        f"session:{session_id}",
        json.dumps(session),
        ex=1800
    )

    return session_id
```

## 6.4 Secure cookies

A session cookie should normally use:

- HttpOnly.
- Secure.
- Appropriate SameSite policy.
- Appropriate expiration.
- HTTPS transport.

Example:

```python
response.set_cookie(
    key="session_id",
    value=session_id,
    httponly=True,
    secure=True,
    samesite="lax",
    max_age=1800
)
```

For local HTTP development, Secure-cookie behaviour needs deliberate configuration. Never weaken production settings just to make development convenient.

## 6.5 CSRF

Cross-Site Request Forgery is an attack in which a user's browser may send an authenticated request that the user did not intend.

Cookie-based authentication requires an appropriate CSRF defence.

Study:

- SameSite cookies.
- CSRF tokens.
- Origin validation.
- Referer validation.
- Safe HTTP methods.
- Credentialed CORS.

## 6.6 XSS

Cross-Site Scripting happens when malicious scripts execute in a user's browser through unsafe content handling.

Study:

- Output encoding.
- Safe rendering.
- Content Security Policy.
- Input validation.
- Avoiding unsafe HTML injection.

## 6.7 Session lifecycle

A complete session system needs:

```text
CREATE
  │
  ▼
VALIDATE
  │
  ▼
REFRESH
  │
  ▼
EXPIRE / REVOKE
```

Implement:

- Login.
- Logout.
- Session rotation.
- Session revocation.
- Inactivity expiration.
- Concurrent session policy.
- Role-based access control.

### Practical project

Build an authentication system with Redis-backed sessions.

---

# 🧩 07. TOPIC 05 — WEBSOCKETS & SERVER-SENT EVENTS

## 7.1 Why do we need real-time communication?

Traditional HTTP follows a request-response pattern.

The client asks.

The server responds.

But imagine a notification system.

A student is viewing their dashboard.

A teacher publishes an announcement.

The student should receive the update without repeatedly refreshing the page.

This is where real-time communication becomes useful.

## 7.2 WebSockets

WebSockets establish a persistent, bidirectional communication channel.

Both client and server can send messages.

```text
           BROWSER
              │
              │ WebSocket connection
              │
              ▼
          BACKEND
              │
              ▼
       MESSAGE PROCESSING
```

Use cases:

- Chat.
- Collaborative applications.
- Live dashboards.
- Interactive notifications.
- Multiplayer systems.

## 7.3 Server-Sent Events

SSE allows a server to push event updates to a browser over a persistent HTTP connection.

It is primarily server-to-client.

```text
          BROWSER
              │
              │ HTTP connection
              ▼
           SERVER
              │
              ▼
        EVENT STREAM
              │
              ▼
          BROWSER
```

Use cases:

- Live activity feeds.
- Progress updates.
- Server-generated notifications.
- Monitoring dashboards.

## 7.4 WebSocket vs SSE

| Feature | WebSocket | SSE |
|---|---|---|
| Direction | Bidirectional | Server to client |
| Transport | WebSocket protocol | HTTP |
| Browser support | Broad | Broad |
| Automatic reconnect | Application-dependent | EventSource supports reconnect |
| Binary messages | Supported | Text-oriented |
| Typical use | Chat, interactive updates | Notifications, live feeds |

## 7.5 Redis Pub/Sub integration

Suppose your application runs three backend instances.

A user connects to backend instance A.

A notification is generated by backend instance B.

How can A receive it?

Redis Pub/Sub can distribute the event.

```text
                BACKEND A
                    │
                    │ Subscribe
                    ▼
                REDIS CHANNEL
                    ▲
                    │ Publish
                    │
                BACKEND B
```

Backend B publishes the notification.

Backend A receives it and forwards it to connected clients.

For a multi-instance WebSocket system, each instance can subscribe to relevant channels.

## 7.6 Important limitation

Pub/Sub is not durable event storage.

A disconnected subscriber may miss messages.

If the application needs replay, acknowledgements and recovery, Redis Streams may be a better fit.

## 7.7 Real-time notification project

Implement:

- WebSocket endpoint.
- Connection manager.
- Redis Pub/Sub bridge.
- Multiple backend instances.
- User-specific channels.
- Connection cleanup.
- Reconnection behaviour.
- Authentication for socket connections.

---

# 🧩 08. TOPIC 06 — DISTRIBUTED BACKGROUND PROCESSING

## 8.1 Why background processing?

Imagine a user submits a request to generate a large report.

Report generation takes 40 seconds.

Should the API keep the HTTP request open for 40 seconds?

Usually, no.

A better architecture:

```text
USER REQUEST
     │
     ▼
BACKEND API
     │
     ▼
CREATE JOB
     │
     ▼
REDIS QUEUE
     │
     ▼
BACKGROUND WORKER
     │
     ▼
GENERATE REPORT
     │
     ▼
SAVE RESULT
     │
     ▼
NOTIFY USER
```

## 8.2 Job lifecycle

```text
PENDING
   │
   ▼
PROCESSING
   │
   ├──────────────┐
   │              │
   ▼              ▼
COMPLETED       FAILED
                  │
                  ▼
                RETRY
                  │
                  ▼
              DEAD LETTER
```

## 8.3 Job metadata

```json
{
  "job_id": "report-101",
  "type": "generate_report",
  "user_id": 101,
  "attempts": 0,
  "status": "pending",
  "created_at": "2026-12-21T10:00:00Z"
}
```

## 8.4 Worker responsibilities

A worker must:

1. Claim a job.
2. Validate its payload.
3. Execute the task.
4. Record its outcome.
5. Acknowledge successful processing.
6. Retry retryable failures.
7. Route permanently failed jobs to a dead-letter mechanism.

## 8.5 Retry with exponential backoff

A common retry strategy increases delay after each failure.

```text
Attempt 1 → 1 second
Attempt 2 → 2 seconds
Attempt 3 → 4 seconds
Attempt 4 → 8 seconds
```

Formula:

```text
delay = base_delay × 2^attempt
```

In production, add jitter to avoid many workers retrying simultaneously.

Also define:

- Maximum retry count.
- Maximum delay.
- Retryable exception types.
- Permanent failure types.
- Job timeout.

## 8.6 Idempotent jobs

A worker may process the same job more than once.

This can happen because:

- Worker crashes after performing an action.
- Acknowledgement fails.
- A retry occurs.
- A message is reclaimed.

Therefore, job handlers should be idempotent where possible.

Example:

A report-generation job should not create unlimited duplicate records every time it retries.

Use stable job IDs and persistent idempotency records.

## 8.7 Graceful shutdown

When a worker receives a shutdown signal:

- Stop accepting new work.
- Finish or safely release the current job.
- Close Redis connections.
- Close database connections.
- Exit cleanly.

### Practical project

Build a worker engine supporting:

- Multiple workers.
- Job states.
- Retry.
- Dead-letter queue.
- Idempotency.
- Graceful shutdown.
- Worker health checks.

---

# 🧩 09. TOPIC 07 — FULL-STACK CACHING ARCHITECTURE

## 9.1 What is multi-layer caching?

A modern application may use multiple cache layers.

```text
                 USER
                   │
                   ▼
             BROWSER CACHE
                   │
                   ▼
              API SERVER
                   │
                   ▼
             APPLICATION CACHE
                   │
                   ▼
               REDIS CACHE
                   │
                   ▼
                DATABASE
```

Each layer serves a different purpose.

## 9.2 Browser cache

The browser can cache certain HTTP responses.

This reduces repeated network requests.

## 9.3 Application cache

The backend may cache computed results in memory.

But local memory is not automatically shared across backend instances.

## 9.4 Redis cache

Redis provides shared caching across multiple backend instances when configured as a common service.

## 9.5 Database

The database remains the source of truth for persistent records.

## 9.6 Cache consistency problem

Imagine:

1. Browser has old course information.
2. Redis has newer information.
3. Database has the latest information.

Different layers may contain different versions.

Therefore, caching requires an explicit freshness policy.

## 9.7 Cache invalidation strategy

A course update may trigger:

```text
COURSE UPDATE
     │
     ▼
DATABASE COMMIT
     │
     ▼
INVALIDATION EVENT
     │
     ▼
REDIS CACHE DELETE
     │
     ▼
CLIENT CACHE REVALIDATION
```

For important changes, define how invalidation events are reliably delivered.

A transactional outbox pattern can help coordinate database changes with event publication.

## 9.8 Cache stampede protection

Multiple backend instances may attempt to regenerate the same missing cache key.

Protection techniques:

- Request coalescing.
- Per-key regeneration locks.
- TTL jitter.
- Early refresh.
- Background refresh.
- Stale-while-revalidate.

## 9.9 Cache performance metrics

Track:

```text
cache_hits_total
cache_misses_total
cache_hit_ratio
cache_read_latency
cache_write_latency
cache_invalidation_total
cache_regeneration_total
```

## 9.10 Practical challenge

Implement a product catalogue cache.

Requirements:

- Cache product details.
- Cache course lists.
- Add TTL.
- Invalidate after updates.
- Avoid repeated regeneration.
- Track cache metrics.
- Test concurrent cache misses.

---

# 🧩 10. TOPIC 08 — PERFORMANCE ENGINEERING

## 10.1 What is performance engineering?

Performance engineering means measuring and improving system performance using evidence.

Not random optimisation.

Not adding Redis to everything.

Not making code unnecessarily complicated.

**Measure first. Optimise second.**

## 10.2 Important metrics

### Latency

Time taken to complete an operation.

Example:

```text
Request started: 10:00:00.000
Request ended:   10:00:00.120

Latency = 120 ms
```

### Throughput

Number of operations completed per unit of time.

Example:

```text
1000 requests / 10 seconds

Throughput = 100 requests per second
```

### Error rate

Percentage of failed requests.

```text
Error Rate =
(Failed Requests / Total Requests) × 100
```

### Percentiles

Understand:

- p50.
- p90.
- p95.
- p99.

Average latency can hide slow requests.

For example, p99 latency tells you that 99% of measured requests completed at or below that latency.

## 10.3 Redis performance bottlenecks

Study:

- Network latency.
- Slow commands.
- Large values.
- Connection pool exhaustion.
- Excessive round trips.
- Memory pressure.
- Evictions.
- Blocking operations.
- Expensive Lua scripts.
- Large pipelines.
- Hot keys.

## 10.4 Hot key problem

Suppose every user requests the same Redis key.

That key becomes extremely popular.

```text
USER A ─┐
USER B ─┤
USER C ─┼────▶ SAME REDIS KEY
USER D ─┤
USER E ─┘
```

This can create concentrated load.

Study:

- Key distribution.
- Replication reads where appropriate.
- Local caching.
- Request coalescing.
- Data partitioning.
- Load distribution.

## 10.5 Benchmarking

Compare:

1. Database-only reads.
2. Cache-aside reads.
3. Cache hits.
4. Cache misses.
5. Concurrent requests.
6. Large-value operations.

Record:

| Experiment | p50 | p95 | p99 | Throughput |
|---|---:|---:|---:|---:|
| Database-only | Measure | Measure | Measure | Measure |
| Redis cache hit | Measure | Measure | Measure | Measure |
| Redis cache miss | Measure | Measure | Measure | Measure |

Never invent benchmark results.

Run the tests on your actual development environment and document the hardware, software versions, dataset size and workload.

## 10.6 Performance project

Build a benchmarking toolkit that measures:

- Latency.
- Throughput.
- Error rate.
- Cache hit ratio.
- Concurrent workload behaviour.
- Redis command performance.

---

# 🧩 11. TOPIC 09 — TESTING ENGINEERING

## 11.1 Why do we test?

Imagine tumne 3,000 lines of code likh diye.

Everything works on your laptop.

But when another user runs it, authentication breaks.

This is why testing matters.

Testing provides evidence that software behaves as expected.

## 11.2 Testing pyramid

```text
                 E2E TESTS
                ┌─────────┐
                │  Small  │
                └─────────┘
              INTEGRATION TESTS
            ┌─────────────────┐
            │                 │
            └─────────────────┘
                 UNIT TESTS
       ┌─────────────────────────┐
       │                         │
       └─────────────────────────┘
```

### Unit tests

Test one small unit of logic.

Examples:

- TTL calculation.
- Cache-key generation.
- Rate-limit calculation.
- Input validation.

### Integration tests

Test multiple components working together.

Examples:

- API + Redis.
- Worker + Redis Streams.
- Session service + Redis.
- Repository + database.

### End-to-end tests

Test the complete user journey.

Example:

```text
USER OPENS LOGIN PAGE
        │
        ▼
ENTERS CREDENTIALS
        │
        ▼
LOGIN REQUEST
        │
        ▼
SESSION CREATED
        │
        ▼
DASHBOARD OPENS
        │
        ▼
COURSE DATA LOADED
```

## 11.3 Python unit test example

```python
def calculate_remaining(limit, used):

    return max(0, limit - used)


def test_remaining_requests():

    assert calculate_remaining(
        10,
        4
    ) == 6


def test_remaining_never_negative():

    assert calculate_remaining(
        10,
        15
    ) == 0
```

Run:

```bash
pytest
```

## 11.4 Redis integration testing

Tests should use an isolated Redis instance.

Possible approaches:

- Testcontainers.
- Docker Compose.
- Dedicated test Redis.
- Controlled fixtures.

Do not casually run destructive integration tests against production Redis.

## 11.5 Concurrency testing

Test:

- Simultaneous cache misses.
- Concurrent rate-limit requests.
- Multiple workers.
- Duplicate job processing.
- Simultaneous inventory reservations.
- Lock expiration.
- Message recovery.

## 11.6 Failure injection

Intentionally simulate:

- Redis unavailable.
- Database unavailable.
- Network timeout.
- Worker crash.
- Connection interruption.
- Expired session.
- Duplicate message.
- Invalid payload.

This helps discover weaknesses before production users do.

## 11.7 Testing checklist

- [ ] Unit tests.
- [ ] Integration tests.
- [ ] API tests.
- [ ] Authentication tests.
- [ ] WebSocket tests.
- [ ] Worker tests.
- [ ] Concurrency tests.
- [ ] Failure injection.
- [ ] Regression tests.
- [ ] End-to-end tests.

---

# 🧩 12. TOPIC 10 — SECURITY ENGINEERING

## 12.1 Why security matters

A fast application is useless if an attacker can access user data.

Security must be included in architecture from the beginning.

## 12.2 Redis security fundamentals

Study and implement:

- Authentication.
- Redis ACLs.
- Least-privilege access.
- TLS.
- Private networking.
- Firewall restrictions.
- Secret management.
- Command permissions.
- Connection limits.
- Security monitoring.

## 12.3 Redis ACL

Redis Access Control Lists define what users can do.

Example:

```redis
ACL SETUSER appuser on >strong-password ~app:* +get +set +del
```

This is a basic illustration.

Production ACLs must be designed around actual key patterns and required commands. Do not grant broad permissions unnecessarily.

## 12.4 Never expose Redis publicly

Avoid exposing Redis directly to the public internet.

Prefer:

```text
PUBLIC INTERNET
      │
      ▼
APPLICATION GATEWAY
      │
      ▼
PRIVATE BACKEND NETWORK
      │
      ▼
REDIS
```

Redis should only be accessible to authorised application components.

## 12.5 Secret management

Never hardcode credentials.

Bad:

```python
REDIS_PASSWORD = "my-secret-password"
```

Better:

```python
import os

REDIS_URL = os.environ["REDIS_URL"]
```

Use a secret manager or protected deployment environment variables.

Never commit `.env` files containing real credentials.

## 12.6 Application security

Study:

- SQL injection.
- XSS.
- CSRF.
- Broken access control.
- Authentication weaknesses.
- Session fixation.
- Insecure cookies.
- Sensitive data exposure.
- Dependency vulnerabilities.
- Excessive request payloads.

## 12.7 Security project

Perform a security review of CampusFlow.

Create:

- Threat model.
- Authentication review.
- Redis ACL configuration.
- Network architecture.
- Secret management plan.
- Dependency audit.
- Security test suite.

---

# 🧩 13. TOPIC 11 — PRODUCTION DEPLOYMENT

## 13.1 Development vs production

Your laptop environment is not the same as production.

Development may use:

- Local Redis.
- Local PostgreSQL.
- Debug mode.
- Test accounts.
- Temporary credentials.

Production requires:

- Reliable infrastructure.
- Secure configuration.
- Monitoring.
- Backup and recovery.
- Deployment procedures.
- Failure handling.

## 13.2 Docker

Docker packages applications and their dependencies into containers.

Basic architecture:

```text
              DOCKER ENVIRONMENT
                     │
         ┌───────────┼───────────┐
         │           │           │
         ▼           ▼           ▼
      FRONTEND     BACKEND     REDIS
         │           │           │
         └───────────┼───────────┘
                     │
                     ▼
                 POSTGRESQL
```

## 13.3 Docker Compose example

```yaml
services:

  redis:
    image: redis:7
    command:
      - redis-server
      - --appendonly
      - "yes"
    volumes:
      - redis_data:/data
    healthcheck:
      test:
        - CMD
        - redis-cli
        - ping
      interval: 10s
      timeout: 3s
      retries: 5

  postgres:
    image: postgres:17
    environment:
      POSTGRES_DB: campusflow
      POSTGRES_USER: campusflow
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD}
    volumes:
      - postgres_data:/var/lib/postgresql/data

  backend:
    build: ./backend
    environment:
      REDIS_URL: redis://redis:6379/0
      DATABASE_URL: ${DATABASE_URL}
    depends_on:
      redis:
        condition: service_healthy

volumes:
  redis_data:
  postgres_data:
```

This is a learning-oriented Compose example.

For production:

- Pin tested image versions or digests.
- Protect credentials.
- Configure persistent storage.
- Configure Redis authentication and private networking.
- Define backups and recovery.
- Configure resource limits.
- Avoid exposing internal ports unnecessarily.

## 13.4 Redis persistence

Understand:

- RDB snapshots.
- AOF.
- Hybrid persistence behaviour where supported.
- Persistence trade-offs.
- Backup procedures.
- Restore testing.

Important:

Redis persistence configuration must match the business importance of the stored data.

Do not assume a cache configuration is sufficient for critical application state.

## 13.5 Health checks

Distinguish:

### Liveness

Is the process alive?

### Readiness

Can this instance safely receive requests?

Example:

```text
/health/live
/health/ready
```

A service may be alive but not ready because Redis or PostgreSQL is unavailable.

## 13.6 Deployment project

Deploy:

- React frontend.
- Backend API.
- Redis.
- PostgreSQL.
- Background workers.

Document all environment variables and service dependencies.

---

# 🧩 14. TOPIC 12 — MONITORING & RELIABILITY ENGINEERING

## 14.1 What is monitoring?

Monitoring helps you understand whether the application is operating correctly.

You should be able to answer:

- Is Redis reachable?
- Are API requests becoming slower?
- Are workers failing?
- Is the cache hit ratio decreasing?
- Is memory usage increasing?
- Are users receiving errors?

## 14.2 Three pillars of observability

```text
                OBSERVABILITY
                      │
           ┌──────────┼──────────┐
           │          │          │
           ▼          ▼          ▼
          LOGS      METRICS     TRACES
```

### Logs

Detailed event records.

### Metrics

Numerical measurements over time.

### Traces

Show how requests move through distributed components.

## 14.3 Structured logging

Example:

```json
{
  "level": "INFO",
  "service": "campusflow-api",
  "event": "cache_hit",
  "student_id": 101,
  "request_id": "req-123"
}
```

Avoid logging passwords, session tokens or other sensitive information.

## 14.4 Important metrics

### API metrics

```text
http_requests_total
http_request_duration_seconds
http_errors_total
http_requests_in_progress
```

### Redis metrics

```text
redis_connected_clients
redis_memory_used_bytes
redis_commands_total
redis_cache_hits_total
redis_cache_misses_total
redis_evicted_keys_total
redis_expired_keys_total
```

### Worker metrics

```text
jobs_processed_total
jobs_failed_total
jobs_retried_total
jobs_pending
job_processing_duration_seconds
```

## 14.5 Alerting

Create alerts for:

- Redis unavailable.
- High API error rate.
- High p95 latency.
- Worker backlog increasing.
- Repeated job failures.
- Redis memory pressure.
- Database connectivity failure.

## 14.6 Graceful degradation

Imagine Redis suddenly becomes unavailable.

What should happen?

Answer depends on the Redis feature.

| Feature | Possible Failure Behaviour |
|---|---|
| Product cache | Database fallback if safe |
| Login session | Reject request if session cannot be validated |
| Rate limiter | Apply a documented fail-open or fail-closed policy |
| Payment idempotency | Do not bypass duplicate protection |
| Analytics cache | Degrade analytics temporarily |

## 14.7 Circuit breaker

A circuit breaker helps prevent repeated calls to an unhealthy dependency.

It typically has three states:

```text
             CLOSED
                │
          FAILURES EXCEED
              LIMIT
                │
                ▼
              OPEN
                │
          WAIT / TIMEOUT
                │
                ▼
             HALF-OPEN
                │
          TEST REQUESTS
           ┌────┴────┐
           │         │
         SUCCESS   FAILURE
           │         │
           ▼         ▼
         CLOSED     OPEN
```

Implement:

- Failure threshold.
- Open duration.
- Half-open trial requests.
- Recovery behaviour.
- Metrics.

---

# 🧩 15. TOPIC 13 — CI/CD ENGINEERING

## 15.1 What is CI/CD?

CI means Continuous Integration.

CD commonly refers to Continuous Delivery or Continuous Deployment.

The goal is to automate software validation and delivery.

Instead of manually testing every change, the pipeline executes defined checks.

```text
             DEVELOPER PUSH
                    │
                    ▼
                 GITHUB
                    │
                    ▼
              CI PIPELINE
                    │
          ┌─────────┼─────────┐
          │         │         │
          ▼         ▼         ▼
       LINTING    TESTS     BUILD
          │         │         │
          └─────────┼─────────┘
                    │
                    ▼
              ALL CHECKS PASS
                    │
                    ▼
              DEPLOYMENT
```

## 15.2 Example GitHub Actions workflow

```yaml
name: CampusFlow CI

on:
  push:
    branches:
      - main

  pull_request:
    branches:
      - main

jobs:

  backend-tests:

    runs-on: ubuntu-latest

    services:

      redis:
        image: redis:7
        ports:
          - 6379:6379

      postgres:
        image: postgres:17
        env:
          POSTGRES_USER: test
          POSTGRES_PASSWORD: test
          POSTGRES_DB: campusflow_test
        ports:
          - 5432:5432

    steps:

      - name: Checkout
        uses: actions/checkout@v4

      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install -r backend/requirements.txt

      - name: Run tests
        env:
          REDIS_URL: redis://localhost:6379/0
          DATABASE_URL: postgresql://test:test@localhost:5432/campusflow_test
        run: |
          pytest backend/tests
```

For a real pipeline, add:

- Dependency caching.
- Linting.
- Formatting.
- Type checking.
- Frontend build.
- Security scanning.
- Coverage reporting.
- Migration checks.
- Deployment approval.

Also pin third-party Actions to reviewed versions or commit SHAs according to your repository's security policy.

## 15.3 Deployment strategies

Study:

- Rolling deployment.
- Blue-green deployment.
- Canary deployment.
- Rollback.
- Database migration compatibility.
- Health-based deployment validation.

## 15.4 CI/CD project

Build an automated pipeline that:

1. Installs dependencies.
2. Runs backend tests.
3. Runs frontend tests.
4. Builds frontend.
5. Checks formatting.
6. Checks types.
7. Performs dependency security checks.
8. Builds deployment artifacts.
9. Deploys only after required checks pass.

---

# 🏗️ 16. MODULE PROJECTS

Now we convert theory into working engineering projects. 🔥

Each project must contain:

- README.
- Source code.
- Tests.
- Configuration.
- Architecture diagram.
- Error handling.
- Logging.
- Usage examples.
- Technical documentation.

## Project 01 — Full-Stack Redis Starter

Build a basic full-stack application.

Features:

- React frontend.
- FastAPI backend.
- Redis connection.
- PostgreSQL integration.
- Health endpoints.
- Environment configuration.

## Project 02 — Secure Authentication Platform

Features:

- User registration.
- Login.
- Session creation.
- Session validation.
- Session revocation.
- Secure cookies.
- Role-based permissions.

## Project 03 — Real-Time Notification System

Features:

- WebSockets.
- SSE experiment.
- Redis Pub/Sub.
- Multiple backend instances.
- User-specific notifications.
- Connection lifecycle management.

## Project 04 — Distributed Worker Platform

Features:

- Job producer.
- Worker processes.
- Retry mechanism.
- Dead-letter handling.
- Idempotency.
- Worker monitoring.

## Project 05 — Multi-Layer Cache Engine

Features:

- Browser caching.
- Backend caching.
- Redis caching.
- Invalidation.
- TTL management.
- Cache metrics.

## Project 06 — Performance Benchmark Toolkit

Features:

- Request benchmarking.
- Redis benchmarking.
- Latency measurement.
- Throughput measurement.
- Concurrency testing.
- Performance reports.

## Project 07 — Automated Testing Framework

Features:

- Unit tests.
- Integration tests.
- API tests.
- WebSocket tests.
- Worker tests.
- Failure injection.

## Project 08 — Redis Security Toolkit

Features:

- ACL configuration.
- Connection security.
- Secret validation.
- Permission testing.
- Security documentation.

## Project 09 — Deployment Toolkit

Features:

- Dockerfiles.
- Docker Compose.
- Health checks.
- Persistent volumes.
- Environment validation.
- Deployment documentation.

## Project 10 — Monitoring Dashboard

Features:

- API metrics.
- Redis metrics.
- Worker metrics.
- Error rates.
- Latency charts.
- Health indicators.

---

# 🏆 17. FINAL CAPSTONE — CAMPUSFLOW FULL-STACK PLATFORM

This is the central project of Module 03.

You will combine the engineering concepts from all three Redis Level 02 modules.

## 17.1 Project vision

CampusFlow is a college management platform.

Students should be able to:

- Register.
- Login.
- Manage profiles.
- Browse courses.
- Enrol in courses.
- View attendance.
- Receive notifications.
- Access dashboards.

Administrators should be able to:

- Manage students.
- Create courses.
- Update course details.
- Publish announcements.
- View platform statistics.

## 17.2 Technology stack

| Layer | Technology |
|---|---|
| Frontend | React + TypeScript |
| Styling | CSS / Tailwind CSS |
| Backend | FastAPI |
| API | REST |
| Real-time | WebSockets |
| Cache | Redis |
| Primary Database | PostgreSQL |
| ORM | SQLAlchemy |
| Migrations | Alembic |
| Testing | Pytest |
| Containerisation | Docker |
| CI/CD | GitHub Actions |
| Monitoring | Prometheus-compatible metrics |

## 17.3 Complete architecture

```text
                        CAMPUSFLOW
                            │
                            ▼
                     REACT FRONTEND
                            │
                      HTTPS / WSS
                            │
                            ▼
                      BACKEND API
                            │
                ┌───────────┼───────────┐
                │           │           │
                ▼           ▼           ▼
             AUTH API   STUDENT API   COURSE API
                │           │           │
                └───────────┼───────────┘
                            │
                       SERVICE LAYER
                            │
          ┌─────────────────┼─────────────────┐
          │                 │                 │
          ▼                 ▼                 ▼
      CACHE SERVICE    SESSION SERVICE   RATE LIMITER
          │                 │                 │
          └─────────────────┼─────────────────┘
                            │
                            ▼
                           REDIS
                            │
           ┌────────────────┼────────────────┐
           │                │                │
           ▼                ▼                ▼
         CACHE           STREAMS          PUB/SUB
           │                │                │
           │                ▼                │
           │             WORKERS             │
           │                │                │
           └────────────────┼────────────────┘
                            │
                            ▼
                       POSTGRESQL
                            │
                            ▼
                      PERSISTENT DATA
```

## 17.4 Database entities

Design these relational entities:

### Users

```text
users
-----
id
name
email
password_hash
role
created_at
updated_at
```

### Students

```text
students
--------
id
user_id
roll_number
department
semester
created_at
```

### Courses

```text
courses
-------
id
title
description
instructor_id
capacity
created_at
updated_at
```

### Enrolments

```text
enrolments
----------
id
student_id
course_id
status
created_at
```

### Notifications

```text
notifications
-------------
id
user_id
title
message
status
created_at
```

Use proper foreign keys, unique constraints and indexes.

## 17.5 Redis key architecture

| Key | Type | Purpose |
|---|---|---|
| `session:{id}` | String | Session data |
| `student:{id}` | String/Hash | Cached profile |
| `course:{id}` | String/Hash | Course cache |
| `courses:all` | Set | Course identifiers |
| `rate:user:{id}` | Algorithm-dependent | User rate limiting |
| `rate:ip:{ip}` | Algorithm-dependent | IP rate limiting |
| `notifications:events` | Stream | Notification events |
| `jobs:pending` | Queue structure | Background jobs |
| `leaderboard` | Sorted Set | Student rankings |
| `lock:course:{id}` | String | Coordination experiment |

Document every key's:

- Purpose.
- Data type.
- TTL.
- Owner.
- Access pattern.
- Invalidation strategy.

## 17.6 API specification

### Authentication

```http
POST /api/auth/register
POST /api/auth/login
POST /api/auth/logout
GET  /api/auth/me
```

### Students

```http
POST   /api/students
GET    /api/students
GET    /api/students/{id}
PATCH  /api/students/{id}
DELETE /api/students/{id}
```

### Courses

```http
POST   /api/courses
GET    /api/courses
GET    /api/courses/{id}
PATCH  /api/courses/{id}
DELETE /api/courses/{id}
```

### Enrolment

```http
POST /api/courses/{id}/enrol
GET  /api/students/{id}/enrolments
```

### Notifications

```http
GET  /api/notifications
POST /api/notifications
```

### Health

```http
GET /health/live
GET /health/ready
GET /metrics
```

## 17.7 Complete user journey

```text
               STUDENT OPENS CAMPUSFLOW
                          │
                          ▼
                     LOGIN PAGE
                          │
                          ▼
                  AUTHENTICATION API
                          │
                          ▼
                   REDIS SESSION
                          │
                          ▼
                    DASHBOARD
                          │
               ┌──────────┼──────────┐
               │          │          │
               ▼          ▼          ▼
            COURSES    ATTENDANCE  PROFILE
               │
               ▼
          COURSE DETAILS
               │
               ▼
           ENROLMENT
               │
               ▼
        BACKEND VALIDATION
               │
               ▼
          DATABASE COMMIT
               │
               ▼
         CACHE INVALIDATION
               │
               ▼
         NOTIFICATION EVENT
               │
               ▼
          BACKGROUND WORKER
               │
               ▼
        STUDENT NOTIFICATION
```

## 17.8 Critical engineering requirements

### Authentication

- Passwords must be securely hashed.
- Session identifiers must be unpredictable.
- Cookies must use appropriate security attributes.
- Session revocation must work.
- Protected routes must enforce permissions.

### Enrolment

- Prevent duplicate enrolment.
- Validate course capacity.
- Handle concurrent enrolment.
- Use database transactions for persistent business invariants.
- Use idempotency where duplicate requests are possible.

### Notifications

- Record durable notification state in the database.
- Publish events reliably.
- Handle duplicate event delivery.
- Retry transient failures.
- Expose notification status.

### Caching

- Define TTL.
- Invalidate after writes.
- Protect popular keys.
- Track hit and miss metrics.
- Avoid caching sensitive information without a justified security design.

### Workers

- Handle crashes.
- Recover pending jobs.
- Implement retries.
- Support graceful shutdown.
- Prevent duplicate side effects.

---

# 📁 18. RECOMMENDED REPOSITORY STRUCTURE

```text
redis-level-02-module-03/
│
├── README.md
│
├── frontend/
│   ├── public/
│   └── src/
│       ├── components/
│       ├── pages/
│       ├── hooks/
│       ├── services/
│       ├── contexts/
│       ├── types/
│       └── utils/
│
├── backend/
│   ├── app/
│   │   ├── api/
│   │   ├── core/
│   │   ├── models/
│   │   ├── schemas/
│   │   ├── services/
│   │   ├── repositories/
│   │   ├── cache/
│   │   ├── sessions/
│   │   ├── workers/
│   │   ├── streams/
│   │   ├── messaging/
│   │   ├── security/
│   │   ├── monitoring/
│   │   └── main.py
│   │
│   ├── migrations/
│   └── requirements.txt
│
├── capstone/
│   └── campusflow/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── api/
│   ├── websocket/
│   ├── workers/
│   ├── concurrency/
│   └── failure/
│
├── deployment/
│   ├── Dockerfile.backend
│   ├── Dockerfile.frontend
│   └── docker-compose.yml
│
├── monitoring/
│   ├── dashboards/
│   └── alerts/
│
├── docs/
│   ├── architecture/
│   ├── api/
│   ├── security/
│   ├── deployment/
│   ├── experiments/
│   └── decisions/
│
├── scripts/
│
└── .github/
    └── workflows/
        └── ci.yml
```

---

# 📊 19. IMPLEMENTATION REQUIREMENT — 4,000+ MEANINGFUL LOC

This module has a mandatory implementation target of **4,000+ meaningful lines of code**.

The purpose is not to inflate the codebase.

The purpose is to develop a sufficiently complete application with reusable modules, tests, integrations and operational tooling.

## Suggested allocation

| Component | Target LOC |
|---|---:|
| Full-stack architecture and configuration | 300 |
| Backend API and business services | 650 |
| Frontend integration | 500 |
| Authentication and session security | 400 |
| WebSockets and real-time services | 350 |
| Background workers and event processing | 450 |
| Multi-layer caching and performance | 350 |
| Testing and failure simulation | 450 |
| Security and deployment utilities | 250 |
| Monitoring and CI/CD utilities | 300 |
| **Total** | **4,000+** |

### What counts?

✅ Real source code.

✅ Reusable components.

✅ Business logic.

✅ API implementations.

✅ Worker implementations.

✅ Integration tests.

✅ Concurrency tests.

✅ Deployment utilities.

✅ Monitoring utilities.

### What does not count?

❌ Blank lines.

❌ Artificial padding.

❌ Repeated boilerplate.

❌ Duplicate implementations.

❌ Comments used as a replacement for working code.

**The 4,000+ LOC figure is a target, not a claim of completed implementation.**

Track actual LOC using a source-code-aware tool such as `cloc`, excluding generated files, dependencies and build output.

---

# 🧪 20. PRACTICAL LABS

| Lab | Task | Expected Outcome |
|---|---|---|
| L01 | Design full-stack architecture | Architecture diagram |
| L02 | Build backend API | REST endpoints |
| L03 | Connect React frontend | API integration |
| L04 | Implement authentication | Secure sessions |
| L05 | Implement role-based access | Authorisation |
| L06 | Build WebSocket endpoint | Bidirectional communication |
| L07 | Integrate Redis Pub/Sub | Cross-instance events |
| L08 | Implement SSE | Server-to-client streaming |
| L09 | Build background workers | Asynchronous processing |
| L10 | Implement retries and DLQ | Failure recovery |
| L11 | Build multi-layer caching | Cache architecture |
| L12 | Benchmark cache performance | Performance report |
| L13 | Implement integration tests | Verified components |
| L14 | Simulate Redis failure | Failure handling |
| L15 | Configure Redis ACLs | Least-privilege security |
| L16 | Build Docker environment | Containerised application |
| L17 | Implement monitoring | Metrics and logs |
| L18 | Build CI pipeline | Automated validation |
| L19 | Deploy CampusFlow | Running application |
| L20 | Perform final system audit | Completion report |

---

# 🧠 21. ADVANCED ENGINEERING CHALLENGES

These challenges are designed to train problem-solving ability.

## Challenge 01 — Redis unavailable

Scenario:

Redis becomes unavailable for 30 seconds.

Questions:

1. Which APIs should continue working?
2. Which APIs should reject requests?
3. How will you protect PostgreSQL?
4. How will you recover after Redis returns?
5. How will you prevent retry storms?

## Challenge 02 — Multiple backend instances

Scenario:

Your application runs on three backend instances.

A user connects to instance A.

A notification is generated by instance C.

Questions:

1. How will instance A receive the event?
2. How will you authenticate the WebSocket connection?
3. What happens when A restarts?
4. Can Pub/Sub lose messages?
5. When should Streams be used instead?

## Challenge 03 — Worker crash

Scenario:

A worker processes a job but crashes before acknowledgement.

Questions:

1. How will the job be recovered?
2. Could the job execute twice?
3. How will you prevent duplicate side effects?
4. What information should be logged?
5. How will you monitor pending jobs?

## Challenge 04 — Cache inconsistency

Scenario:

A student updates their profile.

The database contains the new information.

Redis contains the old information.

Questions:

1. How did inconsistency occur?
2. How will you invalidate the cache?
3. What happens if invalidation fails?
4. Can an outbox pattern help?
5. How will you test this scenario?

## Challenge 05 — Traffic spike

Scenario:

10,000 users request the same course page.

Questions:

1. What happens to Redis?
2. What happens to PostgreSQL?
3. Could a hot key appear?
4. How will you protect the database?
5. How will you measure the bottleneck?

---

# 📝 22. MODULE ASSESSMENT — MCQs

**Q1. Should a browser connect directly to a private Redis instance?**

A. Always  
B. Never as a normal application architecture  
C. Only for every API request  
D. Only for authentication  

**Q2. What is the main purpose of a service layer?**

A. Store images  
B. Coordinate business logic  
C. Replace HTTP  
D. Encrypt CSS  

**Q3. Which protocol supports bidirectional communication?**

A. WebSocket  
B. Basic polling  
C. Ordinary static HTML  
D. DNS  

**Q4. Which technology provides server-to-client event streaming over HTTP?**

A. SSE  
B. SQL  
C. FTP  
D. SMTP  

**Q5. Which Redis feature is suitable for durable event processing with consumer groups?**

A. Pub/Sub  
B. Streams  
C. Strings only  
D. PING  

**Q6. What is idempotency?**

A. Repeating an operation has no additional unintended effect  
B. Deleting all data  
C. Increasing latency  
D. Disabling authentication  

**Q7. What is p99 latency?**

A. Minimum latency  
B. Maximum possible latency  
C. 99th percentile latency  
D. Average throughput  

**Q8. What is the purpose of integration testing?**

A. Test only CSS  
B. Verify components work together  
C. Replace deployment  
D. Delete test data  

**Q9. What does HttpOnly help protect against?**

A. JavaScript directly reading the cookie  
B. SQL injection  
C. Network congestion  
D. Database corruption  

**Q10. What does CI primarily automate?**

A. Source-code validation and integration checks  
B. Manual UI design  
C. Hardware manufacturing  
D. DNS registration  

## Answer key

| Question | Answer |
|---|---|
| Q1 | B |
| Q2 | B |
| Q3 | A |
| Q4 | A |
| Q5 | B |
| Q6 | A |
| Q7 | C |
| Q8 | B |
| Q9 | A |
| Q10 | A |

---

# 💼 23. INDUSTRY CONNECTIONS

This module prepares you for practical backend engineering work.

| Engineering Domain | Skills Developed |
|---|---|
| Backend Development | REST APIs, services, repositories |
| Full-Stack Development | React + API integration |
| Database Engineering | Redis + PostgreSQL |
| Distributed Systems | Workers, Streams, Pub/Sub |
| Security Engineering | Sessions, ACLs, CSRF, XSS |
| Performance Engineering | Benchmarking, latency, throughput |
| Testing Engineering | Integration, concurrency, failure tests |
| DevOps | Docker, CI/CD, deployment |
| Site Reliability Engineering | Monitoring, alerting, recovery |

## Interview preparation questions

1. Why should Redis not be exposed directly to frontend applications?
2. What is the difference between Redis cache and browser cache?
3. How does a backend session work?
4. How would you design real-time notifications across multiple backend instances?
5. Why is Pub/Sub not suitable for every background-processing workload?
6. How do you prevent duplicate job execution?
7. What is graceful degradation?
8. How would you benchmark Redis?
9. What is a hot key?
10. How would you design Redis security in production?
11. How do you monitor cache effectiveness?
12. What happens when a worker crashes?
13. How would you design cache invalidation?
14. What is the difference between liveness and readiness?
15. How would you deploy a Redis-backed application?

---

# 📚 24. OFFICIAL LEARNING RESOURCES

Use official documentation as your primary technical reference.

## Redis

- Documentation: https://redis.io/docs/latest/
- Commands: https://redis.io/docs/latest/commands/
- Streams: https://redis.io/docs/latest/develop/data-types/streams/
- Pub/Sub: https://redis.io/docs/latest/develop/pubsub/
- Transactions: https://redis.io/docs/latest/develop/using-commands/transactions/
- Lua scripting: https://redis.io/docs/latest/develop/programmability/eval-intro/
- Security: https://redis.io/docs/latest/operate/oss_and_stack/management/security/

## Frontend

- React: https://react.dev/
- TypeScript: https://www.typescriptlang.org/docs/
- MDN Web Docs: https://developer.mozilla.org/

## Backend

- FastAPI: https://fastapi.tiangolo.com/
- Python: https://docs.python.org/3/
- SQLAlchemy: https://docs.sqlalchemy.org/
- Alembic: https://alembic.sqlalchemy.org/

## Node.js alternatives

- Node.js: https://nodejs.org/docs/latest/api/
- Express: https://expressjs.com/
- Fastify: https://fastify.dev/
- node-redis: https://github.com/redis/node-redis

## Deployment and testing

- Docker: https://docs.docker.com/
- GitHub Actions: https://docs.github.com/en/actions
- Pytest: https://docs.pytest.org/
- PostgreSQL: https://www.postgresql.org/docs/

---

# 🏁 25. FINAL COMPLETION CHECKLIST

## Architecture

- [ ] Full-stack architecture documented.
- [ ] Frontend and backend separated.
- [ ] Service layer implemented.
- [ ] Repository layer implemented.
- [ ] Redis integration centralised.
- [ ] Database responsibilities documented.

## Backend

- [ ] REST APIs implemented.
- [ ] Validation implemented.
- [ ] Pagination implemented.
- [ ] Error handling implemented.
- [ ] API documentation generated.
- [ ] Health endpoints implemented.

## Frontend

- [ ] React frontend implemented.
- [ ] API integration completed.
- [ ] Loading states implemented.
- [ ] Error states implemented.
- [ ] Authentication flow integrated.
- [ ] Dashboard completed.

## Authentication

- [ ] Registration implemented.
- [ ] Login implemented.
- [ ] Secure password hashing implemented.
- [ ] Session management implemented.
- [ ] Session revocation implemented.
- [ ] Secure cookie settings configured.
- [ ] CSRF protection considered.
- [ ] Role-based access implemented.

## Real-time communication

- [ ] WebSocket endpoint implemented.
- [ ] SSE experiment completed.
- [ ] Redis Pub/Sub integrated.
- [ ] Multi-instance communication tested.
- [ ] Connection cleanup implemented.
- [ ] Reconnection behaviour documented.

## Background processing

- [ ] Job producer implemented.
- [ ] Worker implemented.
- [ ] Retry mechanism implemented.
- [ ] Dead-letter handling implemented.
- [ ] Idempotency implemented.
- [ ] Worker recovery tested.
- [ ] Graceful shutdown implemented.

## Caching

- [ ] Browser caching understood.
- [ ] Backend caching implemented.
- [ ] Redis caching implemented.
- [ ] Cache invalidation implemented.
- [ ] Cache stampede protection implemented.
- [ ] Cache metrics implemented.

## Performance

- [ ] Latency measured.
- [ ] Throughput measured.
- [ ] p95 and p99 analysed.
- [ ] Hot keys investigated.
- [ ] Slow commands investigated.
- [ ] Performance report created.

## Testing

- [ ] Unit tests.
- [ ] Integration tests.
- [ ] API tests.
- [ ] WebSocket tests.
- [ ] Worker tests.
- [ ] Concurrency tests.
- [ ] Failure injection.
- [ ] End-to-end tests.

## Security

- [ ] Redis ACLs configured.
- [ ] Secrets protected.
- [ ] Private networking configured.
- [ ] Authentication reviewed.
- [ ] Authorisation reviewed.
- [ ] Dependency security checked.
- [ ] Sensitive logs prevented.

## Deployment

- [ ] Dockerfiles created.
- [ ] Docker Compose configured.
- [ ] Redis persistence considered.
- [ ] Database persistence configured.
- [ ] Health checks implemented.
- [ ] Deployment documentation created.
- [ ] Recovery procedure documented.

## Monitoring

- [ ] Structured logging.
- [ ] API metrics.
- [ ] Redis metrics.
- [ ] Worker metrics.
- [ ] Alerting.
- [ ] Circuit breaker or fallback policy.
- [ ] Operational runbook.

## CI/CD

- [ ] Automated backend tests.
- [ ] Automated frontend checks.
- [ ] Build validation.
- [ ] Dependency checks.
- [ ] Deployment workflow.
- [ ] Rollback strategy.

## Capstone

- [ ] CampusFlow architecture complete.
- [ ] Database models complete.
- [ ] Redis key design documented.
- [ ] APIs implemented.
- [ ] Frontend integrated.
- [ ] Authentication working.
- [ ] Real-time notifications working.
- [ ] Workers operational.
- [ ] Tests passing.
- [ ] Deployment successful.
- [ ] Documentation complete.
- [ ] 4,000+ meaningful LOC target verified.

---

# 🎉 26. REDIS LEVEL 02 — COMPLETE

Bhai, pause for a second. 😭🔥

Tumne Redis journey mein teen major stages complete kiye:

```text
               REDIS LEVEL 02
                     │
          ┌──────────┼──────────┐
          │          │          │
          ▼          ▼          ▼
         M01        M02        M03
          │          │          │
          ▼          ▼          ▼
       CLIENTS    ADVANCED    FULL-STACK
       & CLI      OPERATIONS  ENGINEERING
          │          │          │
          └──────────┼──────────┘
                     │
                     ▼
             COMPLETE APPLICATION
```

### What you have learned

**M01 — Client Engineering**

You learned how applications communicate with Redis.

**M02 — Advanced Operations**

You learned how Redis solves caching, rate limiting, transactions, event processing and coordination problems.

**M03 — Full-Stack Engineering**

You learned how to integrate those capabilities into a complete application and prepare it for production.

## The real engineering mindset

Remember these five principles:

1. **Understand before implementing.**
2. **Measure before optimising.**
3. **Design failure handling before production.**
4. **Test concurrency, not just normal behaviour.**
5. **Treat security and reliability as architectural requirements.**

A project that works on your laptop is a good beginning.

A project that handles concurrent users, worker failures, network interruptions, stale caches and deployment problems is a much stronger engineering achievement.

---

# 🚀 NEXT DESTINATION — REDIS LEVEL 03

```text
                 REDIS JOURNEY
                      │
                      ▼
              LEVEL 01 — UNDERSTAND
                      │
                      ▼
              LEVEL 02 — IMPLEMENT
                      │
                      ▼
               LEVEL 03 — ADVANCE
                      │
          ┌───────────┼───────────┐
          │           │           │
          ▼           ▼           ▼
       ADVANCED    DISTRIBUTED   PRODUCTION
       INTERNALS   ARCHITECTURE  ENGINEERING
```

Level 03 will move beyond building Redis-backed applications.

The focus will shift towards advanced Redis internals, distributed architecture, high availability, scaling, resilience, advanced data modelling and production-grade system design.

**LEVEL 02: LEARNING SPECIFICATION COMPLETE.**

**IMPLEMENTATION STATUS: COMPLETE ONLY AFTER THE PROJECTS, TESTS AND 4,000+ MEANINGFUL LOC TARGET ARE ACTUALLY VERIFIED.**

🔥 Keep building. Keep breaking things in your test environment. Keep learning why they broke.

That's how developers become engineers. 🧠🚀
