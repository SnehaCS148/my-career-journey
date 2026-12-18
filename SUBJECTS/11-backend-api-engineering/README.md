# Backend & API Engineering

> **The part of the app that does the work while the frontend looks
> fabulous. 🧁**

## 🌷 What is this subject, and why should I care?

Backend engineering builds the server-side logic, data access,
authentication, integrations and reliability behind applications and
services.

## 🧭 Prerequisites

One programming language, HTTP/network fundamentals, SQL basics and Git.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. HTTP and API fundamentals

Understand request/response, methods, status codes, headers, JSON,
cookies, caching and idempotency. Learn REST conventions and when other
API styles may fit.

### 2. Application structure

Separate routing, validation, business logic, persistence and
infrastructure. Learn configuration management and dependency
boundaries.

### 3. Data access

Use SQL safely, transactions, migrations, connection pools and indexes.
Understand ORM benefits and the need to inspect generated queries.

### 4. Authentication and authorisation

Distinguish identity verification from permission checks. Study
sessions, password hashing, tokens, OAuth concepts, roles and
object-level access control.

### 5. Validation and error handling

Validate untrusted input, return consistent error responses, avoid
leaking secrets and design retry-safe operations.

### 6. Asynchronous work

Use queues, background workers, scheduled tasks, retries, dead-letter
queues and idempotency to handle work outside a request lifecycle.

### 7. Testing and observability

Write unit/API/integration tests. Add structured logs, metrics, traces,
health checks and actionable alerts.

### 8. Deployment and performance

Configure environments, secrets, TLS, reverse proxies, rate limits,
caching, horizontal scaling and graceful shutdown.

## 👀 Concept visualisation

``` text
Client --> HTTP/API --> Validation --> Business rules
                                      |
                              +-------+-------+
                              v               v
                           Database        Queue/worker
                              |               |
                              +---- Response/Events
```

## 🏙️ Practical applications

-   A chat backend manages users, rooms, messages and delivery.
-   An e-commerce API handles carts, orders, inventory and payment
    integration.
-   A learning platform manages courses, enrolments and progress.

## 🧪 Practical labs

-   [ ] Build CRUD APIs with validation and pagination.
-   [ ] Add authentication and role-based authorisation.
-   [ ] Write integration tests against a test database.
-   [ ] Add a background email/notification worker.
-   [ ] Deploy with environment-based configuration and health checks.

## 🧩 Problems and exercises

-   [ ] Design idempotent order creation.
-   [ ] Prevent users from reading another user's records.
-   [ ] Handle duplicate webhook delivery safely.
-   [ ] Investigate an API endpoint with high latency.

## 🧠 Engineering case study

A payment provider retries a webhook several times. Design signature
verification, idempotent processing, transaction boundaries, event
logging and recovery for partial failures.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://developer.mozilla.org/en-US/docs/Web/HTTP
-   https://fastapi.tiangolo.com/
-   https://expressjs.com/
-   https://12factor.net/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
