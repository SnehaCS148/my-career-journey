# System Design

> **Draw boxes and arrows, but make sure the arrows actually mean
> something. 📐**

## 🌷 What is this subject, and why should I care?

System design is the process of turning product requirements into
components and interactions that meet scale, reliability, security, cost
and maintainability goals.

## 🧭 Prerequisites

Backend/API basics, databases, networking, OS fundamentals and practical
project experience.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Requirements and constraints

Separate functional requirements from non-functional requirements.
Estimate users, request rates, storage, bandwidth, latency targets and
growth assumptions.

### 2. API and data modelling

Define interfaces, resource identifiers, schemas, access patterns and
consistency requirements before choosing infrastructure.

### 3. Scaling strategies

Understand vertical/horizontal scaling, stateless services, load
balancing, caching, CDNs and database read/write scaling.

### 4. Data architecture

Compare relational and NoSQL stores, indexing, replication, sharding,
partitioning, materialised views and data lifecycle.

### 5. Asynchronous architecture

Use message queues, event streams, workers, retries, ordering,
idempotency and eventual consistency where appropriate.

### 6. Reliability and resilience

Study redundancy, timeouts, circuit breakers, bulkheads, graceful
degradation, backups, disaster recovery and service-level
indicators/objectives.

### 7. Security and privacy

Threat-model trust boundaries, protect secrets, enforce least privilege,
encrypt sensitive data and plan auditability.

### 8. Trade-offs and communication

Explain why a design fits its requirements, what it sacrifices, what may
fail and how it evolves. There is rarely one universally correct
architecture.

## 👀 Concept visualisation

``` text
Users --> DNS/CDN --> Load balancer --> API services
                                      |       |
                                      v       v
                                  Database  Queue
                                               |
                                               v
                                            Workers

Cross-cutting: logs, metrics, traces, security, backups
```

## 🏙️ Practical applications

-   Design URL shorteners, chat systems, feeds, file storage and booking
    systems.
-   Scale an API as traffic grows.
-   Plan graceful degradation when a dependency fails.

## 🧪 Practical labs

-   [ ] Estimate storage and request volume for a small product.
-   [ ] Design a URL shortener with API and data model.
-   [ ] Add caching to a read-heavy endpoint and define invalidation
    rules.
-   [ ] Draw failure paths for a chat message delivery flow.

## 🧩 Problems and exercises

-   [ ] Design a rate limiter.
-   [ ] Design a notification service.
-   [ ] Design a file upload and download service.
-   [ ] Explain when a queue is preferable to synchronous calls.

## 🧠 Engineering case study

A campus application sees a traffic spike during course registration.
Estimate peak load, identify bottlenecks, design queueing/back-pressure
and prevent duplicate enrolments.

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

-   https://github.com/donnemartin/system-design-primer
-   https://sre.google/books/
-   https://aws.amazon.com/architecture/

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
