# Distributed Systems

> **Multiple computers cooperating---and occasionally disagreeing about
> what time it is. 🌍**

## 🌷 What is this subject, and why should I care?

Distributed systems coordinate independent machines over networks. They
must handle partial failures, latency, concurrency, replication and
consistency.

## 🧭 Prerequisites

Networking, OS, databases, backend development and system design
fundamentals.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Distributed-system foundations

Understand nodes, messages, partial failure, latency, clocks, failure
detection and why a network call is not equivalent to a local function
call.

### 2. Time and ordering

Study physical versus logical clocks, event ordering, causality and the
limitations of assuming perfectly synchronised clocks.

### 3. Replication and consistency

Learn leader/follower replication, quorum concepts, strong consistency,
eventual consistency, read/write behaviour and conflict resolution.

### 4. Partitioning and coordination

Understand sharding, partition keys, rebalancing, coordination, leader
election concepts and consensus at a high level.

### 5. Messaging and event-driven design

Study queues, pub/sub, delivery semantics, ordering, retries,
idempotency, deduplication and outbox patterns.

### 6. Transactions across services

Explore distributed transaction challenges, sagas, compensating actions
and why global transactions can be costly.

### 7. Fault tolerance

Design timeouts, retries with backoff, circuit breakers, bulkheads,
redundancy and graceful degradation.

### 8. Observability and operations

Trace requests across services, correlate logs, measure lag and debug
failures that appear only under concurrency or network disruption.

## 👀 Concept visualisation

``` text
Service A ---- message ----> Service B
   |                           |
   v                           v
Replica A1                  Replica B1
   |                           |
   +------ network failures ---+

Assume messages can be delayed, duplicated or lost.
```

## 🏙️ Practical applications

-   Distributed databases replicate data across machines.
-   Chat systems deliver messages across regions.
-   Payment systems coordinate independent services.
-   Large platforms process events asynchronously.

## 🧪 Practical labs

-   [ ] Build a small producer/consumer service with a queue.
-   [ ] Simulate duplicate message delivery and make handlers
    idempotent.
-   [ ] Add timeouts and retry backoff to a service client.
-   [ ] Observe behaviour when one dependency is unavailable.

## 🧩 Problems and exercises

-   [ ] Explain why exactly-once delivery is difficult.
-   [ ] Choose a partition key for a growing dataset.
-   [ ] Design a saga for an order and payment workflow.
-   [ ] Explain the difference between consistency and availability in a
    specific failure scenario.

## 🧠 Engineering case study

An order service times out after sending a payment request. The payment
may have succeeded even though the response was lost. Design
idempotency, status reconciliation and compensation so retrying does not
charge twice.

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

-   https://www.distributed-systems.net/
-   https://martin.kleppmann.com/
-   https://raft.github.io/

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
