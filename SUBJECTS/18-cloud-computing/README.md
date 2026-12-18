# Cloud Computing

> **Someone else's computers---managed carefully, billed monthly. ☁️**

## 🌷 What is this subject, and why should I care?

Cloud computing provides on-demand compute, storage, networking and
managed services. Engineers must understand architecture, security,
reliability and cost rather than treating cloud as magic.

## 🧭 Prerequisites

Linux, networking, backend basics, databases and Git.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Cloud service models

Compare IaaS, PaaS, SaaS and serverless. Understand shared
responsibility and what the provider versus customer manages.

### 2. Compute and networking

Learn virtual machines, containers, virtual networks, subnets, routing,
load balancers, DNS and firewall/security-group concepts.

### 3. Storage

Compare object, block and file storage. Study durability, availability,
lifecycle policies, backups and access controls.

### 4. Identity and security

Understand IAM, roles, least privilege, secret storage, encryption,
network isolation and audit logging.

### 5. Managed data services

Learn managed relational databases, caches, queues and analytics
services. Understand service limits, backups and migration
considerations.

### 6. Reliability and scaling

Study autoscaling, multi-zone deployment, health checks, failover,
recovery objectives and graceful degradation.

### 7. Cost management

Estimate compute, storage, data transfer and managed-service costs. Use
budgets, tagging and right-sizing to avoid surprise bills.

### 8. Infrastructure as code

Define infrastructure declaratively, review changes, manage state and
separate environments.

## 👀 Concept visualisation

``` text
Users --> DNS --> Load balancer --> Compute
                                  |       |
                                  v       v
                              Database  Object storage
                                  |
                          Logs / metrics / alerts
```

## 🏙️ Practical applications

-   Host APIs and websites.
-   Store user uploads and backups.
-   Run scheduled data processing.
-   Scale services as demand changes.

## 🧪 Practical labs

-   [ ] Deploy a small API using a free-tier or local emulator where
    possible.
-   [ ] Create a private object-storage bucket and test access policies.
-   [ ] Estimate monthly costs for a simple workload.
-   [ ] Write infrastructure configuration for a disposable test
    environment.

## 🧩 Problems and exercises

-   [ ] Choose object versus block storage for a workload.
-   [ ] Design backup and restore for a database.
-   [ ] Identify an overly permissive IAM policy.
-   [ ] Estimate the effect of outbound data transfer costs.

## 🧠 Engineering case study

A student project suddenly receives ten times its normal traffic. Design
a safe scaling plan, set spending alerts, protect the database and
define what happens when the budget or service limit is reached.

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

-   https://aws.amazon.com/training/
-   https://cloud.google.com/learn
-   https://learn.microsoft.com/azure/
-   https://developer.hashicorp.com/terraform/docs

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
