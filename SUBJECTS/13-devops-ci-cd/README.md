# DevOps, CI/CD & Reliability

> **Automate the boring parts so humans can focus on the interesting
> bugs. 🤖**

## 🌷 What is this subject, and why should I care?

DevOps combines engineering practices, automation and operational
feedback to deliver software reliably and repeatedly.

## 🧭 Prerequisites

Linux command line, Git, basic backend development and networking.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Linux and shell operations

Manage users, permissions, processes, services, filesystems, environment
variables, logs and package updates. Learn shell scripting for
repeatable tasks.

### 2. Build and release automation

Understand build artefacts, dependency pinning, reproducible builds, CI
pipelines, test stages and release versioning.

### 3. Containers

Learn images, layers, registries, volumes, networks and container
security. Understand what containers isolate and what they share with
the host.

### 4. Deployment patterns

Compare rolling, blue-green and canary deployments. Practise health
checks, rollback and database migration safety.

### 5. Infrastructure and configuration

Learn environment separation, infrastructure as code, configuration
management and secret handling.

### 6. Monitoring and observability

Use logs, metrics and traces to understand system behaviour. Define
useful alerts and service-level indicators.

### 7. Reliability engineering

Study availability, latency, error budgets, incident response,
postmortems, capacity planning and disaster recovery.

### 8. Orchestration and cloud-native basics

Understand why orchestration exists, then learn Kubernetes objects such
as Pods, Deployments, Services, ConfigMaps and Secrets.

## 👀 Concept visualisation

``` text
Commit --> CI build --> Tests --> Package --> Deploy
   ^                                      |
   |                                      v
Feedback <-- Monitor <-- Health checks <-- Release
```

## 🏙️ Practical applications

-   Automated testing before deployment.
-   Repeatable environments for development and production.
-   Monitoring a service and rolling back a bad release.

## 🧪 Practical labs

-   [ ] Write a CI workflow that runs lint and tests.
-   [ ] Containerise a small API.
-   [ ] Deploy a test service and configure health checks.
-   [ ] Create a rollback runbook and practise it in a safe environment.

## 🧩 Problems and exercises

-   [ ] Diagnose a container that exits immediately.
-   [ ] Find why a deployment passes tests but fails health checks.
-   [ ] Design a secret-management approach.
-   [ ] Choose a deployment strategy for a critical service.

## 🧠 Engineering case study

A release introduces elevated errors. Use metrics and logs to detect
impact, stop rollout, roll back safely, assess database compatibility
and write a blameless postmortem.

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

-   https://docs.docker.com/
-   https://kubernetes.io/docs/home/
-   https://docs.github.com/actions
-   https://sre.google/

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
