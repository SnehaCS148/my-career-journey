# 🍃 MONGODB LEVEL 06 — INNOVATE

# MODULE 02 — BUG REPRODUCTION, DEBUGGING AND REGRESSION TESTING

> **Mission:** Develop the ability to investigate complex software failures, reproduce defects, understand their root causes, debug implementations, design regression tests and validate engineering fixes with evidence. 🔬

---

# 🌟 0. WELCOME TO MODULE 02

Bhai, imagine karo tum ek software engineer ho.

Tumhari company ka production database application suddenly report karta hai:

```text
ERROR: Database operation failed.

Expected:
Student record should be returned.

Actual:
No record returned.
```

Developer bolta hai:

"MongoDB mein problem hai."

Tester bolta hai:

"Mere system par toh work kar raha hai."

Backend engineer bolta hai:

"Kal tak toh sab sahi tha."

Aur manager poochta hai:

"Problem kab fix hogi?" 😭

Ab tumhari responsibility hai problem investigate karna.

Lekin ek serious engineer immediately code modify nahi karta.

Woh pehle questions poochta hai:

1. Exactly kya fail ho raha hai?
2. Expected behaviour kya tha?
3. Actual behaviour kya hai?
4. Kya failure consistently reproduce ho raha hai?
5. Kya environment change hua?
6. Kya recent code modification hui?
7. Kya problem MongoDB server mein hai ya application mein?
8. Kaunsa component responsible hai?
9. Kya root cause identify ho chuka hai?
10. Fix ke baad kaise prove karenge ki problem solve hui?

This module trains you to answer these questions.

## Our Engineering Transformation

```text
MODULE 01                         MODULE 02
-----------                       -----------

Understand source code     →     Investigate failures

Understand architecture    →     Locate defects

Trace execution            →     Trace failure paths

Study implementation       →     Debug implementation

Study tests                →     Design regression tests

Understand components      →     Validate fixes
```

**Module 01 taught us how to understand the machine. Module 02 teaches us how to investigate when the machine behaves unexpectedly.** 🧠

---

# 🎯 1. MODULE LEARNING OBJECTIVES

By completing this module, you should be able to:

## Software Defect Understanding

- Understand what a software defect is.
- Distinguish errors, defects and failures.
- Identify functional and non-functional defects.
- Understand regression defects.
- Understand intermittent failures.
- Recognise concurrency-related defects.
- Understand memory-related problems.
- Understand distributed-system failures.

## Bug Reproduction

- Read and interpret bug reports.
- Identify expected and actual behaviour.
- Create minimal reproduction cases.
- Control experimental conditions.
- Reproduce deterministic failures.
- Investigate intermittent failures.
- Document reproduction environments.
- Collect technical evidence.

## Debugging

- Understand debugging fundamentals.
- Read stack traces.
- Understand call stacks.
- Use breakpoints.
- Inspect variables.
- Use conditional breakpoints.
- Understand watchpoints.
- Debug C++ applications.
- Investigate memory-related failures.
- Analyse logs and assertions.

## Testing

- Understand unit testing.
- Understand integration testing.
- Understand functional testing.
- Design negative tests.
- Design boundary tests.
- Develop regression tests.
- Understand test determinism.
- Investigate flaky tests.
- Understand concurrency testing.

## MongoDB-Specific Investigation

- Investigate query-related failures.
- Investigate index-related failures.
- Investigate transaction behaviour.
- Investigate storage engine problems.
- Investigate replication failures.
- Investigate sharding-related defects.
- Read MongoDB test cases.
- Trace failures through relevant source components.

## Engineering Validation

- Develop root-cause analysis reports.
- Design technically justified fixes.
- Validate code modifications.
- Run targeted tests.
- Run relevant regression suites.
- Identify unintended side effects.
- Produce reproducible engineering evidence.

---

# 🗺️ 2. MODULE ARCHITECTURE

This module contains five complete learning domains.

| Chapter | Engineering Domain | Main Objective |
|---|---|---|
| CH01 | Software Defect Fundamentals and Failure Analysis | Understand software failures |
| CH02 | Bug Reproduction and Experimental Isolation | Reproduce defects reliably |
| CH03 | Advanced Debugging and Root-Cause Investigation | Find the actual cause |
| CH04 | Test Engineering and Regression Testing | Prevent defects from returning |
| CH05 | Advanced Defect Analysis and MongoDB Investigation | Investigate production-grade failures |

All five domains are explained inside this one document.

---

# 📘 CHAPTER 01 — SOFTWARE DEFECT FUNDAMENTALS AND FAILURE ANALYSIS

# 3. WHAT EXACTLY IS A SOFTWARE BUG?

Let's begin from zero.

Imagine you write this program:

```python
def add(a, b):
    return a + b

print(add(5, 3))
```

Expected output:

```text
8
```

Actual output:

```text
8
```

Everything is fine.

Now imagine you accidentally write:

```python
def add(a, b):
    return a - b

print(add(5, 3))
```

Actual output:

```text
2
```

Expected output:

```text
8
```

There is a problem in the implementation.

That problem is a software defect.

## 3.1 Defect, Error and Failure

These three terms are related but not identical.

### Error

A human mistake or incorrect understanding during development.

Example:

A developer misunderstands a requirement.

### Defect

An incorrect implementation or condition in the software.

Example:

The addition function uses subtraction.

### Failure

The observable incorrect behaviour when the software executes.

Example:

The program displays `2` instead of `8`.

Visualise:

```text
HUMAN MISTAKE
      |
      v
SOFTWARE DEFECT
      |
      v
EXECUTION
      |
      v
OBSERVABLE FAILURE
```

A defect does not necessarily cause an observable failure every time.

Sometimes a defect exists but the execution conditions required to expose it never occur.

This distinction is important in real software engineering.

---

# 4. EXPECTED BEHAVIOUR VS ACTUAL BEHAVIOUR

Every defect investigation begins with understanding the difference between what should happen and what actually happens.

Imagine an ATM.

You request ₹500.

Expected:

```text
Account balance decreases by ₹500.
Cash of ₹500 is dispensed.
Transaction is recorded.
```

Actual:

```text
Account balance decreases by ₹500.
No cash is dispensed.
```

This is an observable failure.

In software testing, we describe this using:

```text
EXPECTED RESULT
       |
       | Compare
       v
ACTUAL RESULT
       |
       v
BEHAVIOUR DIFFERENCE
       |
       v
POTENTIAL DEFECT
```

### Example: MongoDB Application

Suppose an application expects to find a student.

```javascript
db.students.findOne({
    studentId: 101
});
```

Expected:

```json
{
  "studentId": 101,
  "name": "Aman"
}
```

Actual:

```json
null
```

Possible explanations:

- Document does not exist.
- Wrong database selected.
- Wrong collection selected.
- Incorrect query.
- Incorrect data type.
- Data was modified.
- Application connected to another environment.
- An application-level filtering condition removed the result.

Notice something important.

**An unexpected result does not automatically prove that MongoDB itself contains a defect.**

The investigation must establish which component is responsible.

---

# 5. CLASSIFICATION OF SOFTWARE DEFECTS

Different defects require different investigation techniques.

## 5.1 Functional Defects

The software performs an operation incorrectly.

Example:

A query returns the wrong records.

```javascript
db.students.find({
    age: {
        $gt: 18
    }
});
```

Suppose the application incorrectly includes students whose age is exactly 18.

The investigation must determine whether the query, application logic or database implementation is responsible.

## 5.2 Performance Defects

The operation produces correct results but takes too much time or consumes excessive resources.

Example:

```text
Expected query latency: 50 ms

Observed query latency: 8,000 ms
```

This is an illustrative scenario, not a measured benchmark.

Possible causes:

- Missing index.
- Poor query selectivity.
- Large dataset.
- Inefficient execution plan.
- Resource contention.
- Network latency.
- Storage pressure.

## 5.3 Memory Defects

Memory-related problems include:

- Memory leaks.
- Invalid memory access.
- Use-after-free.
- Double free.
- Buffer overflow.
- Excessive memory allocation.

These problems are especially important in C++ systems.

## 5.4 Concurrency Defects

Imagine two users modifying the same account simultaneously.

```text
THREAD A             THREAD B
   |                    |
   v                    v
READ BALANCE          READ BALANCE
   |                    |
   v                    v
UPDATE VALUE          UPDATE VALUE
   |                    |
   +---------+----------+
             |
             v
       POSSIBLE CONFLICT
```

Concurrency defects can appear when multiple execution paths interact incorrectly.

Examples:

- Race conditions.
- Deadlocks.
- Lost updates.
- Incorrect synchronisation.
- Unexpected ordering.

## 5.5 Data Consistency Defects

These occur when data does not satisfy expected consistency rules.

Examples:

- Incorrect transaction outcome.
- Unexpected replicated state.
- Incorrect application-level data relationships.
- Invalid state transitions.

## 5.6 Regression Defects

A regression occurs when previously working behaviour becomes incorrect after a change.

Example:

```text
VERSION A

Query works.
      |
      v
CODE MODIFICATION
      |
      v
VERSION B

Query fails.
```

The modification might have introduced the defect.

But temporal correlation is not enough to prove causation.

The investigation must establish the relationship.

## 5.7 Intermittent Defects

An intermittent defect appears only sometimes.

Example:

```text
RUN 1 → PASS
RUN 2 → PASS
RUN 3 → FAIL
RUN 4 → PASS
RUN 5 → FAIL
```

Possible causes:

- Race conditions.
- Timing dependencies.
- External services.
- Resource pressure.
- Unstable test setup.
- Randomised input.
- Environment differences.

These defects are often harder to investigate because the failure is not consistently reproducible.

---

# 6. THE DEFECT LIFECYCLE

A defect passes through multiple engineering stages.

```text
       DEFECT INTRODUCED
               |
               v
       FAILURE CONDITION
               |
               v
       FAILURE OBSERVED
               |
               v
       DEFECT REPORTED
               |
               v
       REPRODUCTION
               |
               v
       ROOT-CAUSE ANALYSIS
               |
               v
       FIX DEVELOPMENT
               |
               v
       REGRESSION TESTING
               |
               v
       VALIDATION
               |
               v
       RELEASE / RESOLUTION
```

Every stage produces evidence.

A professional engineering investigation should maintain a record of that evidence.

---

# 7. FAILURE SEVERITY AND PRIORITISATION

Not all defects have equal impact.

Imagine:

| Defect | Impact |
|---|---|
| Button colour incorrect | Low |
| Query executes slowly | Medium or high |
| Authentication bypass | Critical |
| Data corruption | Critical |
| Application crashes occasionally | Depends on scope and frequency |

Severity describes the impact of a defect.

Priority describes how urgently the organisation should address it.

They are related but different.

### Example

A cosmetic defect on a critical login page might receive high priority despite low technical severity.

A rare defect in an internal reporting tool may have high severity but lower immediate priority depending on its impact and exposure.

## 7.1 Risk-Based Investigation

A simple prioritisation model:

```text
RISK = IMPACT × LIKELIHOOD
```

For example:

```python
impact = 5
likelihood = 4

risk = impact * likelihood

print(risk)
```

Output:

```text
20
```

This is a simplified prioritisation model, not an objective probability or universal industry standard.

Real risk analysis may also consider:

- Exposure.
- Detectability.
- Recovery difficulty.
- Affected users.
- Data sensitivity.
- Operational consequences.

---

# 8. FAILURE ANALYSIS — THINK LIKE A DETECTIVE 🕵️

Imagine you receive this bug report:

```text
Title:
Student search occasionally returns no results.

Environment:
MongoDB-backed application.

Expected:
Student record should be returned.

Actual:
Application sometimes displays "Student not found".

Frequency:
Intermittent.
```

What should you do?

### Step 1 — Understand the Symptom

Do not immediately assume the database is defective.

### Step 2 — Identify Components

Potential components:

```text
FRONTEND
   |
   v
BACKEND API
   |
   v
DATABASE DRIVER
   |
   v
MONGODB SERVER
   |
   v
STORAGE ENGINE
```

### Step 3 — Collect Evidence

- Application logs.
- Query parameters.
- Database name.
- Collection name.
- Connection information.
- Execution timestamps.
- Relevant server logs.
- Recent code changes.

### Step 4 — Form Hypotheses

Possible hypotheses:

1. Incorrect query value.
2. Wrong database selection.
3. Connection to different environment.
4. Data race in application logic.
5. Incorrect caching.
6. Data was deleted.
7. Server-side execution issue.

### Step 5 — Test Hypotheses

Test one hypothesis at a time.

Do not change five things simultaneously and then claim you found the cause.

😂

---

# 9. DEFECT CLASSIFICATION LAB

We will build our first practical investigation tool.

### Objective

Create a Python-based defect classification system.

The system should:

- Store defect reports.
- Classify defects.
- Record severity.
- Calculate a simple risk score.
- Identify investigation priority.
- Export structured reports.

### Implementation

```python
from dataclasses import dataclass, asdict
from enum import Enum
from typing import List
import json


class DefectType(Enum):
    FUNCTIONAL = "functional"
    PERFORMANCE = "performance"
    MEMORY = "memory"
    CONCURRENCY = "concurrency"
    CONSISTENCY = "consistency"
    REGRESSION = "regression"


@dataclass
class DefectReport:
    defect_id: str
    title: str
    description: str
    defect_type: DefectType
    impact: int
    likelihood: int
    affected_component: str
    status: str = "open"

    def risk_score(self) -> int:
        if not 1 <= self.impact <= 5:
            raise ValueError("Impact must be between 1 and 5")

        if not 1 <= self.likelihood <= 5:
            raise ValueError("Likelihood must be between 1 and 5")

        return self.impact * self.likelihood


class DefectRegistry:

    def __init__(self):
        self.defects: List[DefectReport] = []

    def add(self, defect: DefectReport):
        if any(
            item.defect_id == defect.defect_id
            for item in self.defects
        ):
            raise ValueError("Duplicate defect ID")

        self.defects.append(defect)

    def find(self, defect_id: str):
        for defect in self.defects:
            if defect.defect_id == defect_id:
                return defect

        return None

    def by_type(self, defect_type: DefectType):
        return [
            defect
            for defect in self.defects
            if defect.defect_type == defect_type
        ]

    def highest_risk(self):
        return sorted(
            self.defects,
            key=lambda item: item.risk_score(),
            reverse=True
        )

    def export_json(self, path: str):
        records = []

        for defect in self.defects:
            record = asdict(defect)
            record["defect_type"] = defect.defect_type.value
            record["risk_score"] = defect.risk_score()
            records.append(record)

        with open(path, "w", encoding="utf-8") as file:
            json.dump(records, file, indent=4)


registry = DefectRegistry()

registry.add(
    DefectReport(
        defect_id="DB-001",
        title="Unexpected query result",
        description="Application receives an unexpected result",
        defect_type=DefectType.FUNCTIONAL,
        impact=4,
        likelihood=3,
        affected_component="Query application"
    )
)

registry.add(
    DefectReport(
        defect_id="DB-002",
        title="High query latency",
        description="Query execution exceeds expected latency",
        defect_type=DefectType.PERFORMANCE,
        impact=3,
        likelihood=5,
        affected_component="Query execution"
    )
)

for defect in registry.highest_risk():
    print(
        defect.defect_id,
        defect.title,
        defect.risk_score()
    )

registry.export_json("defect-report.json")
```

### What did we build?

```text
DEFECT REPORT
      |
      v
CLASSIFICATION
      |
      v
RISK CALCULATION
      |
      v
PRIORITY ANALYSIS
      |
      v
JSON REPORT
```

This is the beginning of our defect investigation toolkit.

---

# 📘 CHAPTER 02 — BUG REPRODUCTION AND EXPERIMENTAL ISOLATION

# 10. WHAT DOES REPRODUCING A BUG MEAN?

Imagine your friend tells you:

"My laptop crashes."

You ask:

"When?"

Friend:

"Sometimes."

You ask:

"What were you doing?"

Friend:

"Nothing special."

Can you fix the laptop from this information?

No. 😂

You need a repeatable procedure that makes the failure occur.

This is bug reproduction.

**Bug reproduction means creating the conditions necessary to observe the reported failure again.**

## 10.1 Why Reproduction Is Important

Without reproduction:

- The defect may be misunderstood.
- The proposed fix may target the wrong component.
- Testing becomes unreliable.
- Root-cause analysis becomes speculative.
- The fix may not address the original failure.

Reproduction provides a controlled starting point for investigation.

---

# 11. EXPECTED AND ACTUAL RESULTS IN A REPRODUCTION CASE

Every reproduction case should define:

```text
INPUT
  |
  v
EXECUTION CONDITIONS
  |
  v
SOFTWARE OPERATION
  |
  v
OBSERVED OUTPUT
  |
  v
EXPECTED OUTPUT
```

A good reproduction report includes:

| Field | Description |
|---|---|
| ID | Unique investigation identifier |
| Environment | OS and software versions |
| Preconditions | Required initial state |
| Input | Exact test input |
| Steps | Exact execution sequence |
| Expected | Correct behaviour |
| Actual | Observed behaviour |
| Frequency | How often failure occurs |
| Evidence | Logs, outputs and traces |

---

# 12. MINIMAL REPRODUCTION CASES

This is a very important engineering concept.

Suppose an application has 50,000 lines of code.

A bug appears when a user searches for a student.

Does that mean you must understand all 50,000 lines before investigating?

Not necessarily.

Try to reduce the problem.

A minimal reproduction case contains the smallest practical setup that still demonstrates the defect.

## 12.1 Example

Original application:

```text
Frontend
   |
   v
Authentication
   |
   v
Backend API
   |
   v
Business Logic
   |
   v
Database Driver
   |
   v
MongoDB
```

Suppose the failure can be reproduced with only:

```javascript
db.students.insertOne({
    age: "18"
});

db.students.find({
    age: {
        $gt: 17
    }
});
```

Now the problem is easier to investigate.

The smaller test removes unrelated application complexity.

### Visualise Minimal Reproduction

```text
ORIGINAL SYSTEM
+-----------------------+
| Frontend              |
| Authentication        |
| Backend               |
| Business Logic        |
| Driver                |
| MongoDB               |
+-----------------------+
            |
            v
      ISOLATION
            |
            v
MINIMAL REPRODUCTION
+-----------------------+
| Controlled Input      |
| Specific Operation    |
| Observed Behaviour    |
+-----------------------+
```

## 12.2 Reduction Strategy

Use the following process:

1. Start with the failing scenario.
2. Identify required components.
3. Remove unrelated components.
4. Simplify the input.
5. Remove unnecessary operations.
6. Re-run the test.
7. Verify that the failure remains.
8. Repeat until the smallest useful case is found.

Be careful: removing components may accidentally remove the condition responsible for the failure.

---

# 13. REPRODUCTION ENVIRONMENT

Software behaviour depends on its environment.

Imagine two developers:

```text
DEVELOPER A

MongoDB: Version X
OS: Linux
Driver: Version A
Configuration: A
```

```text
DEVELOPER B

MongoDB: Version Y
OS: Windows
Driver: Version B
Configuration: B
```

One developer reproduces the defect.

The other does not.

Why?

Because the environments are different.

## 13.1 Important Environment Variables

Record:

- Operating system.
- Architecture.
- MongoDB server version.
- MongoDB driver version.
- Programming language.
- Compiler.
- Build configuration.
- Storage engine.
- Deployment topology.
- Configuration settings.
- Dataset.
- Resource limits.

## 13.2 Environment Fingerprinting

We can build a simple Python environment collector.

```python
import platform
import sys
import json
import subprocess


def command_output(command):
    try:
        result = subprocess.run(
            command,
            capture_output=True,
            text=True,
            check=False
        )

        return result.stdout.strip() or result.stderr.strip()

    except OSError as error:
        return str(error)


def collect_environment():
    return {
        "platform": platform.platform(),
        "system": platform.system(),
        "architecture": platform.machine(),
        "python_version": sys.version,
        "processor": platform.processor(),
        "hostname": platform.node(),
        "git_version": command_output(["git", "--version"]),
        "compiler": command_output(["g++", "--version"])
    }


environment = collect_environment()

print(json.dumps(environment, indent=4))
```

This is a starting point. A production investigation tool should also capture MongoDB server version, driver version, topology and relevant configuration using authorised diagnostic interfaces.

---

# 14. DETERMINISTIC AND NON-DETERMINISTIC FAILURES

## 14.1 Deterministic Failure

A deterministic failure occurs consistently under the same relevant conditions.

Example:

```text
RUN 1 → FAIL
RUN 2 → FAIL
RUN 3 → FAIL
RUN 4 → FAIL
```

This is easier to reproduce.

## 14.2 Non-Deterministic Failure

The failure appears inconsistently.

```text
RUN 1 → PASS
RUN 2 → FAIL
RUN 3 → PASS
RUN 4 → PASS
RUN 5 → FAIL
```

Possible causes:

- Timing.
- Thread scheduling.
- Race conditions.
- Randomised input.
- External dependencies.
- Resource pressure.

## 14.3 Repeated Execution

A basic experiment runner:

```python
from dataclasses import dataclass
from typing import Callable
import time


@dataclass
class RunResult:
    iteration: int
    passed: bool
    duration: float
    error: str = ""


def run_repeated(
    operation: Callable[[], None],
    iterations: int = 10
):
    results = []

    for number in range(1, iterations + 1):
        started = time.perf_counter()

        try:
            operation()

            results.append(
                RunResult(
                    iteration=number,
                    passed=True,
                    duration=time.perf_counter() - started
                )
            )

        except Exception as error:
            results.append(
                RunResult(
                    iteration=number,
                    passed=False,
                    duration=time.perf_counter() - started,
                    error=str(error)
                )
            )

    return results
```

This runner catches exceptions, but a real testing framework should also distinguish assertion failures, process crashes, timeouts and infrastructure failures.

---

# 15. TEST ISOLATION

Imagine you want to investigate one student's exam result.

But every experiment also modifies:

- Attendance.
- Fees.
- Course registration.
- Other student records.

Now you cannot determine which change caused the result.

That is a poor experiment.

Test isolation means controlling unrelated state so that one experiment does not contaminate another.

### Database Test Isolation

Possible techniques:

- Separate test database.
- Temporary collections.
- Unique document identifiers.
- Controlled test fixtures.
- Explicit cleanup.
- Transactions where appropriate.
- Disposable containers.
- Dedicated test environments.

Example:

```python
from pymongo import MongoClient
from uuid import uuid4


client = MongoClient("mongodb://localhost:27017")

database_name = f"debug_lab_{uuid4().hex}"

database = client[database_name]

students = database["students"]

try:
    students.insert_one({
        "studentId": 101,
        "name": "Test Student"
    })

    result = students.find_one({
        "studentId": 101
    })

    print(result)

finally:
    client.drop_database(database_name)
    client.close()
```

Run such experiments only against an environment you own or are authorised to use.

---

# 16. REDUCING A FAILURE AUTOMATICALLY

A reproduction minimiser attempts to reduce an input while preserving the failure.

Imagine a failing test containing 100 operations.

The goal is to find whether only 3 operations are necessary.

Conceptually:

```text
100 OPERATIONS
      |
      v
REMOVE 50
      |
      v
FAILURE STILL EXISTS?
      |
   +--+--+
   |     |
  YES    NO
   |     |
   v     v
REDUCE  RESTORE
   |
   v
REPEAT
   |
   v
MINIMAL CASE
```

This resembles delta debugging.

## 16.1 Simplified Reduction Algorithm

```python
def reduce_sequence(items, fails):
    current = list(items)
    granularity = 2

    while len(current) >= 2:

        chunk_size = max(
            1,
            len(current) // granularity
        )

        reduced = False

        for start in range(
            0,
            len(current),
            chunk_size
        ):
            candidate = (
                current[:start]
                + current[start + chunk_size:]
            )

            if candidate and fails(candidate):
                current = candidate
                granularity = max(2, granularity - 1)
                reduced = True
                break

        if not reduced:
            if granularity >= len(current):
                break

            granularity = min(
                len(current),
                granularity * 2
            )

    return current
```

This is an educational reduction algorithm, not a complete implementation of every delta-debugging strategy.

It assumes that the failure predicate is reliable and that removing operations does not change the meaning of the remaining test in an uncontrolled way.

---

# 17. REPRODUCTION EXPERIMENT

Create a small MongoDB dataset.

```javascript
db.students.insertMany([
    {
        studentId: 101,
        name: "Aman",
        age: 20
    },
    {
        studentId: 102,
        name: "Riya",
        age: 18
    },
    {
        studentId: 103,
        name: "Karan",
        age: 17
    }
]);
```

Execute:

```javascript
db.students.find({
    age: {
        $gt: 18
    }
});
```

Expected:

Only documents with age greater than 18 should match.

Now change the input:

```javascript
db.students.insertOne({
    studentId: 104,
    name: "Test",
    age: "20"
});
```

Investigate how BSON data types affect query matching.

Do not label this behaviour a MongoDB bug merely because the string-valued age behaves differently from numeric ages.

Your job is to establish the expected semantics and compare them with actual behaviour.

### Experiment Report

Record:

- Input dataset.
- BSON types.
- Query.
- Expected result.
- Actual result.
- Server version.
- Reproduction steps.
- Conclusion.

---

# 18. BUG REPRODUCTION MANAGER

Now extend the initial practical toolkit.

Required functionality:

- Create reproduction cases.
- Store preconditions.
- Store exact steps.
- Record expected output.
- Record actual output.
- Track environment metadata.
- Attach evidence references.
- Record reproduction frequency.
- Export reports.

### Suggested Architecture

```text
REPRODUCTION MANAGER
        |
        +------------------+
        |                  |
        v                  v
   CASE REGISTRY      ENVIRONMENT
        |                  |
        v                  v
   TEST STEPS          METADATA
        |                  |
        +--------+---------+
                 |
                 v
          EXECUTION RECORD
                 |
                 v
          EVIDENCE REPORT
```

### Independent Challenge

Build a command-line interface:

```text
buglab create
buglab list
buglab show DB-001
buglab run DB-001
buglab export DB-001
```

---

# 📘 CHAPTER 03 — ADVANCED DEBUGGING AND ROOT-CAUSE INVESTIGATION

# 19. WHAT IS DEBUGGING?

Imagine a car suddenly stops working.

You do not replace the engine immediately.

First, you investigate:

- Is fuel available?
- Is the battery working?
- Is the ignition system functioning?
- Is the engine receiving the required input?

This is the mindset of debugging.

**Debugging is the systematic process of identifying, understanding and resolving the cause of incorrect software behaviour.**

---

# 20. DEBUGGING VS TESTING

These concepts are related but different.

| Testing | Debugging |
|---|---|
| Detects failures | Investigates causes |
| Checks expected behaviour | Traces incorrect behaviour |
| Executes test cases | Inspects program execution |
| Produces test results | Produces root-cause findings |
| Can be automated | Often involves interactive investigation |

Visual:

```text
TESTING
   |
   v
FAILURE DETECTED
   |
   v
DEBUGGING
   |
   v
ROOT CAUSE IDENTIFIED
   |
   v
FIX
   |
   v
TESTING AGAIN
```

---

# 21. HOW A PROGRAM EXECUTES

Before debugging, understand program execution.

Consider:

```cpp
#include <iostream>

int add(int a, int b) {
    return a + b;
}

int main() {
    int result = add(5, 3);

    std::cout << result << std::endl;

    return 0;
}
```

Execution:

```text
main()
  |
  v
add(5, 3)
  |
  v
a = 5
b = 3
  |
  v
a + b
  |
  v
8
  |
  v
return to main()
  |
  v
print 8
```

When a program executes functions, the runtime maintains information about active function calls.

This is closely related to the call stack.

---

# 22. WHAT IS A CALL STACK?

Imagine a stack of plates.

You place one plate above another.

When you remove a plate, the top plate is removed first.

Program function calls use a similar last-in, first-out structure.

Example:

```cpp
void third() {
    int x = 10;
}

void second() {
    third();
}

void first() {
    second();
}

int main() {
    first();
}
```

Conceptually:

```text
main()
  |
  v
first()
  |
  v
second()
  |
  v
third()
```

While `third()` is executing, its call frame is active above the frames of its callers.

When `third()` returns, execution resumes in `second()`.

## 22.1 Why Is the Call Stack Useful?

When an exception or crash occurs, a stack trace can show the chain of function calls leading to the failure.

Example:

```text
function_c()
function_b()
function_a()
main()
```

This is a simplified illustrative stack trace.

A real stack trace may include:

- Function names.
- Source file paths.
- Line numbers.
- Addresses.
- Library frames.
- Thread information.

---

# 23. BREAKPOINTS

A breakpoint tells the debugger to pause execution at a selected location.

Example:

```cpp
int calculate(int a, int b) {
    int result = a * b;

    return result;
}
```

Set a breakpoint on:

```cpp
int result = a * b;
```

The debugger pauses before or at the selected instruction, depending on the debugger and source mapping.

You can inspect:

- `a`
- `b`
- `result`
- Call stack
- Current execution location

## 23.1 Breakpoint Types

### Normal Breakpoint

Pauses when execution reaches a location.

### Conditional Breakpoint

Pauses only when a specified condition is true.

Example:

```text
Pause when:

studentId == 101
```

### Function Breakpoint

Pauses when a selected function is entered.

### Watchpoint

Monitors access or modification of a selected memory location or expression, subject to debugger and hardware support.

---

# 24. STEP INTO, STEP OVER AND STEP OUT

These are fundamental debugging operations.

Imagine:

```cpp
int multiply(int a, int b) {
    return a * b;
}

int main() {
    int result = multiply(4, 5);
    return 0;
}
```

### Step Into

Enter the called function.

```text
main()
   |
   v
multiply()
```

### Step Over

Execute the current statement without entering the called function.

### Step Out

Continue execution until the current function returns.

Memory trick:

```text
STEP INTO  → ENTER FUNCTION
STEP OVER  → SKIP INTERNAL DETAIL
STEP OUT   → EXIT CURRENT FUNCTION
```

---

# 25. USING GDB

GDB is a debugger commonly used for native applications.

Compile a C++ program with debugging symbols:

```bash
g++ -g -O0 main.cpp -o debug_app
```

Start GDB:

```bash
gdb ./debug_app
```

Useful commands:

```text
break main
run
next
step
continue
backtrace
print variable
info locals
info args
quit
```

### Example Workflow

```text
(gdb) break main
(gdb) run
(gdb) next
(gdb) step
(gdb) backtrace
(gdb) info locals
```

The exact output depends on the program and environment.

## 25.1 Debug Symbols

Debug symbols provide information that helps a debugger associate machine instructions with source-level information.

Without appropriate symbols, debugging may be more difficult.

## 25.2 Why Optimisation Matters

Optimised builds can:

- Reorder instructions.
- Inline functions.
- Remove unused variables.
- Transform control flow.

Therefore, source-level debugging may not always correspond directly to the original source statements.

A debug-oriented build is often easier for initial investigation.

---

# 26. DEBUGGING MEMORY PROBLEMS

C++ gives developers substantial control over memory.

That control also creates opportunities for mistakes.

## 26.1 Memory Leak

A memory leak occurs when allocated memory is no longer reachable for intended use but remains allocated.

Simplified example:

```cpp
void broken() {
    int* value = new int(10);

    // Missing delete.
}
```

The allocated memory is not released by this function.

Repeated calls can cause memory consumption to grow.

A better approach is automatic resource management:

```cpp
#include <memory>

void safe_example() {
    auto value = std::make_unique<int>(10);
}
```

When `value` leaves scope, the managed object is released.

## 26.2 Use-After-Free

Using memory after its lifetime has ended.

```cpp
int* value = new int(10);

delete value;

int result = *value;
```

The final access is invalid.

## 26.3 Double Free

Releasing the same dynamically allocated memory more than once.

```cpp
int* value = new int(10);

delete value;
delete value;
```

This produces undefined behaviour.

## 26.4 Buffer Overflow

Writing beyond the permitted bounds of a buffer.

```cpp
int values[3];

values[3] = 100;
```

Valid indexes are:

```text
0, 1, 2
```

Index `3` is outside the array.

---

# 27. SANITIZERS

Sanitizers help detect classes of programming errors during execution.

Important examples:

### AddressSanitizer

Detects many memory-safety errors, including:

- Out-of-bounds accesses.
- Use-after-free.
- Certain stack and heap memory errors.

### UndefinedBehaviorSanitizer

Detects many forms of undefined behaviour.

### ThreadSanitizer

Helps detect data races.

Availability and compatibility depend on compiler, platform and project configuration.

Example for a small C++ program:

```bash
g++ \
  -g \
  -O1 \
  -fsanitize=address,undefined \
  -fno-omit-frame-pointer \
  main.cpp \
  -o instrumented_app
```

Run:

```bash
./instrumented_app
```

For ThreadSanitizer, use a separate compatible build:

```bash
g++ \
  -g \
  -O1 \
  -fsanitize=thread \
  main.cpp \
  -o threaded_app
```

Do not combine sanitizers indiscriminately. Their compatibility and runtime requirements differ.

---

# 28. DEBUGGING LOGS

Logs record information about application or system behaviour.

Imagine an aircraft flight recorder.

It preserves evidence about events that occurred.

Logs serve a similar investigative purpose.

Example:

```text
2026-12-21 10:00:01 INFO Request received
2026-12-21 10:00:02 INFO Database operation started
2026-12-21 10:00:04 ERROR Database operation failed
2026-12-21 10:00:04 INFO Request completed
```

Logs help establish:

- Event order.
- Operation timing.
- Failure conditions.
- Component interactions.
- Error context.

## 28.1 Log Levels

Common levels:

| Level | Purpose |
|---|---|
| DEBUG | Detailed investigation information |
| INFO | Normal operational events |
| WARNING | Unexpected but potentially recoverable condition |
| ERROR | Operation failed |
| CRITICAL | Severe system-level condition |

Avoid logging passwords, credentials, authentication tokens or sensitive personal information.

---

# 29. ROOT-CAUSE ANALYSIS

This is where debugging becomes engineering.

Imagine your application crashes.

You restart it.

It works again.

Did you fix the problem?

No.

You only restored operation temporarily.

Root-cause analysis investigates the underlying reason for the failure.

## 29.1 Symptom Versus Root Cause

Example:

```text
SYMPTOM:

Database connection timeout.
```

Possible underlying causes:

- Server unavailable.
- Network interruption.
- Connection pool exhaustion.
- Incorrect configuration.
- Authentication failure.
- Resource exhaustion.

The timeout is an observed symptom.

It does not identify the root cause.

## 29.2 Five Whys Technique

A simple investigative technique.

Problem:

Application cannot complete database requests.

Why 1?

Because connections are unavailable.

Why 2?

Because the connection pool is exhausted.

Why 3?

Because connections remain occupied for too long.

Why 4?

Because a particular operation blocks while waiting for another dependency.

Why 5?

Because the application has an incorrect resource-handling design.

This is an illustrative chain, not a diagnosis of a real MongoDB incident.

The technique helps guide investigation but should not replace technical evidence.

## 29.3 Root-Cause Analysis Workflow

```text
OBSERVED FAILURE
       |
       v
COLLECT EVIDENCE
       |
       v
IDENTIFY FAILURE CONDITIONS
       |
       v
FORM HYPOTHESES
       |
       v
TEST HYPOTHESES
       |
       v
ELIMINATE ALTERNATIVES
       |
       v
IDENTIFY ROOT CAUSE
       |
       v
VALIDATE EXPLANATION
```

---

# 30. INVESTIGATING A MONGODB FAILURE

Suppose a query unexpectedly becomes slow.

Start with:

```javascript
db.students.find({
    department: "CSE"
}).explain("executionStats");
```

Inspect:

- Execution stages.
- Documents examined.
- Index keys examined.
- Returned records.
- Execution time.

Then inspect server diagnostics:

```javascript
db.serverStatus();
```

Investigate:

- Memory.
- Connections.
- Storage metrics.
- Replication information.
- Operation statistics.

Use logs and relevant application traces to correlate the failure.

### Investigation Questions

1. Did the query change?
2. Did the dataset grow?
3. Did the index change?
4. Did the execution plan change?
5. Did the workload change?
6. Did server resources become constrained?
7. Did network latency increase?
8. Did a recent deployment introduce a regression?

A performance investigation requires measurements and controlled comparisons.

---

# 31. PRACTICAL STACK-TRACE ANALYSER

We can build a simple tool that organises stack-trace information.

```python
from dataclasses import dataclass
from pathlib import Path
import re


@dataclass
class StackFrame:
    index: int
    function: str
    source_file: str
    line: int


class StackTraceParser:

    FRAME_PATTERN = re.compile(
        r"#(?P<index>\d+)\s+"
        r"(?P<function>.*?)\s+at\s+"
        r"(?P<file>.*?):"
        r"(?P<line>\d+)"
    )

    def parse(self, content: str):

        frames = []

        for line in content.splitlines():

            match = self.FRAME_PATTERN.search(line)

            if not match:
                continue

            frames.append(
                StackFrame(
                    index=int(match.group("index")),
                    function=match.group("function"),
                    source_file=match.group("file"),
                    line=int(match.group("line"))
                )
            )

        return frames

    def read_file(self, path: str):

        content = Path(path).read_text(
            encoding="utf-8"
        )

        return self.parse(content)

    def display(self, frames):

        for frame in frames:

            print(
                f"#{frame.index} "
                f"{frame.function} "
                f"at {frame.source_file}:"
                f"{frame.line}"
            )


sample = """
#0 calculate at main.cpp:10
#1 process at worker.cpp:25
#2 main at main.cpp:40
"""

parser = StackTraceParser()

frames = parser.parse(sample)

parser.display(frames)
```

This is an educational parser for a simplified GDB-style format.

Real stack traces have different formats across GDB, LLDB, operating systems and crash-reporting systems. A production parser should support those variations and preserve unrecognised frames.

---

# 32. ADVANCED DEBUGGING CHALLENGE

Create a C++ application with a controlled defect.

Tasks:

1. Compile with debugging symbols.
2. Run the program.
3. Observe the failure.
4. Use GDB.
5. Set breakpoints.
6. Inspect variables.
7. Read the call stack.
8. Identify the incorrect operation.
9. Fix the code.
10. Run the original test again.

Do not deliberately introduce defects into production systems or environments containing important data.

---

# 📘 CHAPTER 04 — TEST ENGINEERING AND REGRESSION TESTING

# 33. WHAT IS SOFTWARE TESTING?

Imagine buying a new phone.

Before selling it, the manufacturer should verify:

- Screen works.
- Buttons work.
- Camera works.
- Battery charges.
- Network connectivity works.

Software also requires systematic verification.

Testing checks whether a system behaves according to defined expectations.

---

# 34. WHY DO WE NEED DIFFERENT TYPES OF TESTS?

Imagine testing a university application.

You need to verify:

1. Individual functions.
2. Communication between modules.
3. Complete user workflows.
4. Error conditions.
5. Performance under load.

One test type cannot answer every question.

---

# 35. UNIT TESTING

A unit test checks a relatively small unit of software in isolation.

Example:

```python
def calculate_total(price, quantity):
    return price * quantity
```

Test:

```python
def test_calculate_total():
    assert calculate_total(100, 3) == 300
```

A unit test should usually be:

- Fast.
- Focused.
- Repeatable.
- Independent.
- Easy to diagnose.

---

# 36. INTEGRATION TESTING

Integration testing checks whether components work correctly together.

Example:

```text
APPLICATION SERVICE
       |
       v
DATABASE DRIVER
       |
       v
MONGODB SERVER
       |
       v
DATABASE
```

A test may verify that:

- A document can be inserted.
- The application can retrieve it.
- The expected data is returned.
- Error handling works.

Example with PyMongo and pytest:

```python
import pytest
from pymongo import MongoClient
from uuid import uuid4


@pytest.fixture
def database():
    client = MongoClient(
        "mongodb://localhost:27017",
        serverSelectionTimeoutMS=3000
    )

    name = f"test_{uuid4().hex}"

    db = client[name]

    try:
        yield db

    finally:
        client.drop_database(name)
        client.close()


def test_insert_and_find(database):

    students = database["students"]

    students.insert_one({
        "studentId": 101,
        "name": "Aman"
    })

    result = students.find_one({
        "studentId": 101
    })

    assert result is not None
    assert result["name"] == "Aman"
```

Run:

```bash
pytest -v
```

Use a disposable MongoDB test instance. Never point destructive integration tests at production data.

---

# 37. FUNCTIONAL TESTING

Functional testing verifies that software features behave according to requirements.

Example requirement:

"Students with marks greater than or equal to 40 should pass."

Implementation:

```python
def has_passed(marks):
    return marks >= 40
```

Tests:

```python
def test_student_passes():
    assert has_passed(60) is True


def test_student_fails():
    assert has_passed(30) is False


def test_boundary_pass():
    assert has_passed(40) is True
```

---

# 38. NEGATIVE TESTING

Negative testing checks how the system handles invalid or unexpected inputs.

Examples:

- Missing required field.
- Invalid data type.
- Empty input.
- Invalid identifier.
- Unauthorised operation.
- Invalid configuration.

Example:

```python
def validate_student_id(student_id):

    if not isinstance(student_id, int):
        raise TypeError("Student ID must be an integer")

    if student_id <= 0:
        raise ValueError("Student ID must be positive")

    return True
```

Tests:

```python
import pytest


def test_valid_id():
    assert validate_student_id(101) is True


def test_invalid_type():
    with pytest.raises(TypeError):
        validate_student_id("101")


def test_negative_id():
    with pytest.raises(ValueError):
        validate_student_id(-1)
```

---

# 39. BOUNDARY TESTING

Many defects occur near the boundaries of valid input.

Suppose a system accepts marks between 0 and 100.

Test:

```text
-1
 0
 1
 99
100
101
```

Why?

Because developers may correctly handle ordinary values but forget edge conditions.

A boundary test checks the limits.

---

# 40. REGRESSION TESTING

Now we reach one of the most important concepts in this module.

Imagine:

Your application worked yesterday.

Today you add a new feature.

After the change, the old login feature stops working.

What happened?

A regression may have been introduced.

**Regression testing verifies that previously working functionality continues to work after software changes.**

Visualise:

```text
VERSION 1
   |
   v
FEATURE A WORKS
FEATURE B WORKS
FEATURE C WORKS
   |
   v
CODE CHANGE
   |
   v
VERSION 2
   |
   v
FEATURE A WORKS
FEATURE B FAILS
FEATURE C WORKS
   |
   v
REGRESSION DETECTED
```

---

# 41. REPRODUCTION TEST TO REGRESSION TEST

This connection is fundamental.

Suppose a defect has been reported.

Before fixing it, create a test that demonstrates the failure.

Then implement the fix.

Finally, run the same test again.

```text
BUG REPORTED
     |
     v
REPRODUCE FAILURE
     |
     v
CREATE TEST
     |
     v
TEST FAILS
     |
     v
IMPLEMENT FIX
     |
     v
RUN TEST AGAIN
     |
     v
TEST PASSES
     |
     v
RUN RELATED REGRESSION TESTS
```

Why write the test before fixing?

Because the test captures the original failure condition.

It helps prevent the same defect from returning.

---

# 42. TEST PYRAMID

Visualise a testing strategy as a pyramid.

```text
              /\
             /  \
            / E2E\
           /------\
          /INTEG.  \
         /----------\
        / UNIT TESTS \
       /--------------\
```

### Unit Tests

Many small tests that run quickly.

### Integration Tests

Fewer tests that verify interactions between components.

### End-to-End Tests

A smaller number of complete workflow tests.

This is a useful general testing model, not a mandatory numerical ratio for every project.

---

# 43. TEST DETERMINISM

A good automated test should produce predictable results under controlled conditions.

Example:

```python
def test_addition():
    assert 2 + 3 == 5
```

This is deterministic.

But consider:

```python
import random

def test_random():
    assert random.randint(1, 10) == 5
```

This test may pass or fail unpredictably.

Randomised tests can be valuable, but their seeds and generated cases should be recorded when reproducibility matters.

---

# 44. FLAKY TESTS

A flaky test sometimes passes and sometimes fails without an intended code change.

Example:

```text
RUN 1 → PASS
RUN 2 → PASS
RUN 3 → FAIL
RUN 4 → PASS
```

Possible causes:

- Timing assumptions.
- Race conditions.
- Shared state.
- External dependencies.
- Uncontrolled test data.
- Incomplete cleanup.
- Resource constraints.

A flaky test should not simply be deleted.

Investigate why its outcome is unstable.

---

# 45. CONCURRENCY TESTING

Consider:

Two threads modify a shared counter.

```cpp
#include <iostream>
#include <thread>

int counter = 0;

void increment() {
    for (int i = 0; i < 100000; i++) {
        counter++;
    }
}

int main() {

    std::thread first(increment);
    std::thread second(increment);

    first.join();
    second.join();

    std::cout << counter << std::endl;
}
```

This program contains a data race because both threads modify a non-atomic shared variable without synchronisation.

The behaviour is undefined.

A safer version:

```cpp
#include <iostream>
#include <thread>
#include <atomic>

std::atomic<int> counter = 0;

void increment() {

    for (int i = 0; i < 100000; i++) {
        counter++;
    }
}

int main() {

    std::thread first(increment);
    std::thread second(increment);

    first.join();
    second.join();

    std::cout << counter << std::endl;
}
```

Now the counter uses atomic operations.

This example introduces concurrency testing concepts. Real concurrent database operations involve more complex synchronisation and transactional semantics.

---

# 46. PROPERTY-BASED TESTING

Traditional tests check selected examples.

Property-based testing checks general properties across many generated inputs.

Example:

For any integer values `a` and `b`:

```text
add(a, b) == add(b, a)
```

This expresses commutativity.

A simple implementation:

```python
def add(a, b):
    return a + b


def test_addition_is_commutative():

    values = [
        (1, 2),
        (10, 20),
        (-5, 9),
        (0, 0)
    ]

    for a, b in values:
        assert add(a, b) == add(b, a)
```

With Hypothesis:

```python
from hypothesis import given
from hypothesis import strategies as st


@given(
    st.integers(),
    st.integers()
)
def test_addition_commutativity(a, b):

    assert add(a, b) == add(b, a)
```

Property-based testing is especially useful when the input space is too large to cover manually.

---

# 47. TEST COVERAGE

Coverage measures which parts of a program were exercised by tests.

Important forms:

- Statement coverage.
- Branch coverage.
- Function coverage.
- Line coverage.

Suppose:

```python
def classify_age(age):

    if age >= 18:
        return "adult"

    return "minor"
```

A test that checks only `age = 20` does not exercise the minor branch.

Coverage can identify unexecuted paths.

However:

**High code coverage does not guarantee correct software.**

A test can execute a line without meaningfully verifying its behaviour.

---

# 48. REGRESSION TEST SUITE DESIGN

A good regression suite should include:

- Original reproduction test.
- Related functionality tests.
- Boundary cases.
- Negative cases.
- Integration cases.
- Relevant concurrency cases.
- Performance checks where justified.

A test should verify the actual requirement, not merely reproduce the implementation's current behaviour.

---

# 49. PRACTICAL REGRESSION TEST MANAGER

Build a tool that:

- Registers tests.
- Associates tests with defects.
- Records test results.
- Tracks historical outcomes.
- Detects repeated failures.
- Generates reports.

### Example Data Model

```python
from dataclasses import dataclass, field
from datetime import datetime
from typing import List


@dataclass
class TestExecution:
    test_id: str
    passed: bool
    duration: float
    timestamp: str = field(
        default_factory=lambda:
        datetime.now().isoformat()
    )


@dataclass
class RegressionTest:
    test_id: str
    name: str
    defect_id: str
    executions: List[TestExecution] = field(
        default_factory=list
    )

    def record(self, result: TestExecution):
        if result.test_id != self.test_id:
            raise ValueError("Incorrect test ID")

        self.executions.append(result)

    def failure_count(self):
        return sum(
            not item.passed
            for item in self.executions
        )

    def pass_count(self):
        return sum(
            item.passed
            for item in self.executions
        )


test = RegressionTest(
    test_id="TEST-001",
    name="Student query regression",
    defect_id="DB-001"
)

test.record(
    TestExecution(
        test_id="TEST-001",
        passed=False,
        duration=0.12
    )
)

test.record(
    TestExecution(
        test_id="TEST-001",
        passed=True,
        duration=0.10
    )
)

print("Passes:", test.pass_count())
print("Failures:", test.failure_count())
```

This is a simple foundation. A complete implementation should persist records, validate schemas, track software versions and distinguish test failures from infrastructure failures.

---

# 📘 CHAPTER 05 — ADVANCED DEFECT ANALYSIS AND MONGODB INVESTIGATION

# 50. WHY ADVANCED DEFECTS ARE DIFFICULT

Some software failures are easy to understand.

Example:

```python
print(10 / 0)
```

The error is obvious.

But production systems contain much more complicated failures.

A defect may involve:

- Multiple threads.
- Multiple processes.
- Distributed nodes.
- Storage.
- Network communication.
- Transactions.
- Memory management.
- External services.

The challenge is not only identifying where a failure occurs.

The challenge is understanding how different components interacted to produce it.

---

# 51. RACE CONDITIONS

Imagine two people editing the same document simultaneously.

Both read the old version.

Both make changes.

One change overwrites the other.

A race condition occurs when the correctness of an operation depends on uncontrolled timing or ordering between concurrent activities.

### Example

```text
INITIAL COUNTER = 10

THREAD A READS 10
THREAD B READS 10

THREAD A CALCULATES 11
THREAD B CALCULATES 11

THREAD A WRITES 11
THREAD B WRITES 11

FINAL COUNTER = 11
```

Expected after two increments:

```text
12
```

Observed in this conceptual lost-update scenario:

```text
11
```

The underlying problem is not simply that two threads exist.

The problem is that the shared operation is not properly coordinated.

## 51.1 How to Investigate Race Conditions

- Identify shared state.
- Identify concurrent operations.
- Record execution order.
- Inspect synchronisation.
- Use ThreadSanitizer where applicable.
- Reproduce under controlled conditions.
- Add regression coverage.

---

# 52. DEADLOCKS

Imagine two people.

Person A holds a book and waits for a pen.

Person B holds the pen and waits for the book.

Neither can proceed.

That is a deadlock-like situation.

In concurrent software:

```text
THREAD A                 THREAD B
   |                        |
   v                        v
LOCK 1                   LOCK 2
   |                        |
   v                        v
WAIT FOR LOCK 2          WAIT FOR LOCK 1
   |                        |
   +-----------+------------+
               |
               v
            DEADLOCK
```

Four classic necessary conditions:

1. Mutual exclusion.
2. Hold and wait.
3. No preemption.
4. Circular wait.

These conditions are commonly associated with the Coffman deadlock conditions.

## 52.1 Debugging Deadlocks

Investigate:

- Lock ownership.
- Lock acquisition order.
- Waiting threads.
- Thread stacks.
- Synchronisation paths.
- Timeouts.
- Resource dependencies.

A stack trace can help identify where threads are blocked.

---

# 53. MEMORY CORRUPTION

Memory corruption happens when a program incorrectly modifies memory.

Possible causes:

- Out-of-bounds writes.
- Use-after-free.
- Double free.
- Invalid pointer access.
- Data races.
- Incorrect object lifetime management.

Symptoms may appear far away from the original defect.

For example:

A function writes beyond an array boundary.

The application continues running.

Much later, another function crashes.

This makes memory corruption difficult to investigate.

Use:

- Sanitizers.
- Debug symbols.
- Core dumps.
- Memory inspection.
- Controlled reproduction.

---

# 54. CORE DUMPS

A core dump is a snapshot of process state captured after certain crashes or signals, depending on system configuration.

It can preserve:

- Process memory.
- Thread states.
- Registers.
- Execution information.

On Linux, core-dump behaviour depends on system settings and resource limits.

Useful commands include:

```bash
ulimit -c
```

And, where systemd-coredump is used:

```bash
coredumpctl list
```

Inspect a core dump with GDB:

```bash
gdb ./program core
```

Actual commands and file locations depend on the operating system configuration.

---

# 55. DISTRIBUTED SYSTEM FAILURE ANALYSIS

A distributed database is composed of multiple communicating components.

A failure can occur at different locations.

```text
             CLIENT
                |
                v
              MONGOS
                |
        +-------+-------+
        |       |       |
        v       v       v
      SHARD A SHARD B SHARD C
```

Possible problems:

- Network interruption.
- Node failure.
- Replication lag.
- Election transitions.
- Unavailable shard.
- Metadata inconsistency.
- Resource exhaustion.

An important lesson:

**A distributed-system failure cannot always be understood by looking at one machine.**

You need evidence from relevant components.

---

# 56. REPLICATION FAILURE INVESTIGATION

MongoDB replica sets maintain multiple members.

Investigate:

- Member state.
- Primary availability.
- Secondary health.
- Replication lag.
- Oplog availability.
- Initial sync.
- Network connectivity.
- Election behaviour.

Useful command:

```javascript
rs.status();
```

Inspect:

```javascript
db.serverStatus();
```

These commands provide diagnostic information, but their outputs must be interpreted in the context of the deployment and version.

---

# 57. STORAGE ENGINE FAILURE INVESTIGATION

Potential areas:

- Cache pressure.
- Disk I/O.
- Checkpoint behaviour.
- Journal activity.
- Storage capacity.
- File permissions.
- Filesystem problems.
- Resource exhaustion.

Investigative evidence:

- MongoDB logs.
- Server diagnostics.
- Operating-system metrics.
- Storage metrics.
- Reproduction steps.
- Version information.

Do not delete database files or manipulate internal storage files during an investigation.

Always use supported administrative and recovery procedures.

---

# 58. QUERY EXECUTION DEFECT INVESTIGATION

Suppose:

A query returns unexpected results.

Investigation:

### Step 1 — Verify Input

Check the exact filter.

### Step 2 — Verify Dataset

Check documents and BSON types.

### Step 3 — Verify Environment

Check server and driver versions.

### Step 4 — Inspect Execution

Use:

```javascript
db.students.find({
    age: {
        $gt: 18
    }
}).explain("executionStats");
```

### Step 5 — Compare Expected Semantics

Use official documentation for operator behaviour.

### Step 6 — Reduce the Case

Remove unrelated documents and operations.

### Step 7 — Investigate Source Code

Locate relevant query processing implementation.

### Step 8 — Check Existing Tests and Issues

Search for related behaviour and previously reported defects.

### Step 9 — Prepare a Regression Test

Capture the verified failure.

### Step 10 — Validate a Proposed Fix

Run targeted and related tests.

---

# 59. ROOT-CAUSE INVESTIGATION CASE STUDY

## CampusFlow Student Database

We will use one continuing engineering scenario.

CampusFlow is a university application.

Its database stores:

```javascript
{
    studentId: 101,
    name: "Aman",
    department: "CSE",
    semester: 3,
    marks: 85
}
```

A defect report arrives.

```text
BUG ID: CF-001

TITLE:
Student search occasionally returns duplicate records.

EXPECTED:
One matching student record.

ACTUAL:
Multiple matching records displayed.

SEVERITY:
To be assessed.

ENVIRONMENT:
CampusFlow test environment.
```

## 59.1 Initial Hypotheses

Possible causes:

1. Duplicate documents exist.
2. Application joins or merges results incorrectly.
3. Pagination overlaps records.
4. Retry logic appends the same response twice.
5. Query logic is incorrect.
6. Data model permits duplicate identifiers.

Do not assume the database query engine is defective.

## 59.2 Investigation Plan

```text
BUG REPORT
    |
    v
VERIFY DATABASE DOCUMENTS
    |
    v
INSPECT APPLICATION QUERY
    |
    v
INSPECT RESPONSE HANDLING
    |
    v
CHECK RETRY LOGIC
    |
    v
CHECK PAGINATION
    |
    v
ISOLATE FAILURE
    |
    v
IDENTIFY ROOT CAUSE
```

## 59.3 Reproduction

Create a controlled dataset.

```javascript
db.students.insertMany([
    {
        studentId: 101,
        name: "Aman"
    },
    {
        studentId: 102,
        name: "Riya"
    }
]);
```

Query:

```javascript
db.students.find({
    studentId: 101
});
```

Verify the database result independently of the application.

If MongoDB returns one document but the application displays two, investigate application response processing.

If the database contains two matching documents, investigate data integrity and write paths.

## 59.4 Root-Cause Report

Document:

```text
BUG ID:
CF-001

OBSERVED SYMPTOM:

EXPECTED BEHAVIOUR:

ACTUAL BEHAVIOUR:

REPRODUCTION STEPS:

ENVIRONMENT:

EVIDENCE:

HYPOTHESES:

ELIMINATED HYPOTHESES:

ROOT CAUSE:

PROPOSED FIX:

REGRESSION TEST:

VALIDATION RESULT:

REMAINING RISKS:
```

This is how an investigation becomes useful engineering documentation.

---

# 60. AUTOMATED FAILURE EVIDENCE COLLECTOR

Build a utility that collects structured evidence from an investigation.

Required features:

- Investigation identifier.
- Environment information.
- Timestamp.
- Error description.
- Stack-trace reference.
- Relevant log references.
- Reproduction steps.
- Test results.
- Software version.
- Exportable report.

### Suggested Architecture

```text
                 INVESTIGATION
                       |
          +------------+------------+
          |            |            |
          v            v            v
      ENVIRONMENT     LOGS       STACK TRACE
          |            |            |
          +------------+------------+
                       |
                       v
                 EVIDENCE STORE
                       |
                       v
                 REPORT ENGINE
                       |
                       v
                ROOT-CAUSE REPORT
```

### Suggested Data Model

```python
from dataclasses import dataclass, field
from datetime import datetime
from typing import List


@dataclass
class EvidenceItem:
    evidence_id: str
    category: str
    description: str
    reference: str


@dataclass
class Investigation:
    investigation_id: str
    title: str
    component: str
    evidence: List[EvidenceItem] = field(
        default_factory=list
    )

    created_at: str = field(
        default_factory=lambda:
        datetime.now().isoformat()
    )

    def add_evidence(self, item: EvidenceItem):
        self.evidence.append(item)

    def report(self):

        return {
            "investigation_id": self.investigation_id,
            "title": self.title,
            "component": self.component,
            "created_at": self.created_at,
            "evidence": [
                {
                    "evidence_id": item.evidence_id,
                    "category": item.category,
                    "description": item.description,
                    "reference": item.reference
                }
                for item in self.evidence
            ]
        }
```

---

# 🏗️ 61. COMPLETE MODULE IMPLEMENTATION ROADMAP

The module has a mandatory target of **3,400+ meaningful practical implementation LOC**.

The code must solve real engineering problems.

It must not be padded to achieve a numerical target.

## Planned Allocation

| Domain | Meaningful LOC Target |
|---|---:|
| CH01 — Defect Classification and Failure Analysis | 600+ |
| CH02 — Reproduction and Experimental Isolation | 700+ |
| CH03 — Debugging and Root-Cause Toolkit | 750+ |
| CH04 — Testing and Regression Infrastructure | 700+ |
| CH05 — Advanced Investigation and Evidence Collection | 650+ |
| **TOTAL** | **3,400+** |

These are planned implementation targets, not completed code counts.

## 61.1 Required Practical Systems

### System A — Defect Registry

Features:

- Defect creation.
- Classification.
- Severity.
- Priority.
- Risk assessment.
- Status tracking.
- Search.
- Report generation.

### System B — Reproduction Manager

Features:

- Reproduction case creation.
- Environment metadata.
- Preconditions.
- Input capture.
- Step recording.
- Expected and actual output.
- Repeated execution.
- Failure frequency analysis.

### System C — Debugging Toolkit

Features:

- Stack-trace parsing.
- Error classification.
- Log analysis.
- Failure timeline.
- Evidence references.
- Investigation reports.

### System D — Regression Infrastructure

Features:

- Test registration.
- Test execution tracking.
- Historical results.
- Failure analysis.
- Regression detection.
- Test report generation.

### System E — Root-Cause Investigation System

Features:

- Hypothesis management.
- Evidence collection.
- Component mapping.
- Root-cause documentation.
- Fix validation.
- Final investigation report.

---

# 🧪 62. COMPLETE PRACTICAL LABORATORY ROADMAP

| Lab | Experiment |
|---|---|
| LAB-01 | Classify software defects |
| LAB-02 | Separate symptoms from root causes |
| LAB-03 | Create a defect registry |
| LAB-04 | Analyse defect severity |
| LAB-05 | Write a structured bug report |
| LAB-06 | Build an environment collector |
| LAB-07 | Create a minimal reproduction case |
| LAB-08 | Reduce a failing input |
| LAB-09 | Investigate deterministic failures |
| LAB-10 | Investigate intermittent failures |
| LAB-11 | Build a repeated execution runner |
| LAB-12 | Create an isolated MongoDB test database |
| LAB-13 | Compile a C++ program with debug symbols |
| LAB-14 | Use GDB breakpoints |
| LAB-15 | Inspect a call stack |
| LAB-16 | Investigate memory errors |
| LAB-17 | Use AddressSanitizer |
| LAB-18 | Investigate a data race |
| LAB-19 | Parse a stack trace |
| LAB-20 | Build a structured log analyser |
| LAB-21 | Write unit tests |
| LAB-22 | Write integration tests |
| LAB-23 | Design boundary tests |
| LAB-24 | Create a regression test |
| LAB-25 | Investigate a flaky test |
| LAB-26 | Analyse a concurrency failure |
| LAB-27 | Investigate MongoDB query behaviour |
| LAB-28 | Investigate replication diagnostics |
| LAB-29 | Build an evidence collector |
| LAB-30 | Produce a complete root-cause report |

---

# 🔬 63. ENGINEERING INVESTIGATION STANDARDS

Every investigation must follow these rules.

## Rule 1 — Never Guess the Root Cause

A hypothesis is not a conclusion.

## Rule 2 — Reproduce Before Fixing

Whenever possible, establish a repeatable failure first.

## Rule 3 — Change One Relevant Variable at a Time

This helps isolate cause and effect.

## Rule 4 — Preserve Evidence

Record logs, environment information, stack traces and test results.

## Rule 5 — Verify the Fix

A code change is not proof of correctness.

## Rule 6 — Check for Regressions

The fix must not break related functionality.

## Rule 7 — Prefer Minimal Reproduction

Smaller cases are easier to understand and communicate.

## Rule 8 — Distinguish Product Defects from Environment Problems

A failing application does not automatically imply a database-engine defect.

## Rule 9 — Record Exact Versions

Version differences can materially affect behaviour.

## Rule 10 — Protect Data

Perform destructive experiments only in disposable environments you own or are authorised to use.

---

# 📚 64. ENGINEERING RESEARCH NOTEBOOK

Every investigation must be documented.

Use this template:

```text
INVESTIGATION ID:

TITLE:

1. Problem Description

2. Expected Behaviour

3. Actual Behaviour

4. Affected Component

5. Environment

6. MongoDB Version

7. Reproduction Steps

8. Reproduction Frequency

9. Input Dataset

10. Logs and Evidence

11. Stack Trace

12. Initial Hypotheses

13. Investigation Experiments

14. Eliminated Hypotheses

15. Root Cause

16. Proposed Fix

17. Regression Test

18. Validation Results

19. Side Effects

20. Remaining Risks

21. Conclusion

22. Source References
```

This notebook becomes part of your engineering portfolio.

---

# 🎓 65. AKTU + GATE + CORE CSE CONNECTION

This module is closely connected with fundamental computer science.

| Subject | Connection |
|---|---|
| Data Structures | Stack and memory organisation |
| Algorithms | Input reduction and test design |
| Operating Systems | Threads, processes and deadlocks |
| Computer Architecture | Registers and execution |
| Compiler Design | Debug symbols and generated code |
| DBMS | Transactions and consistency |
| Computer Networks | Distributed failure investigation |
| Software Engineering | Testing and defect management |
| C++ Programming | Memory and concurrency |
| Discrete Mathematics | Logical conditions and correctness |

## Important Academic Concepts

### Stack

Used to understand function-call behaviour.

### Deadlock

Four necessary conditions:

- Mutual exclusion.
- Hold and wait.
- No preemption.
- Circular wait.

### Race Condition

Concurrent operations produce behaviour dependent on timing or ordering.

### Testing

Validation of software behaviour against expected requirements.

### Regression

Previously working functionality becomes incorrect after a change.

---

# 🧠 66. INDEPENDENT ENGINEERING CHALLENGES

Complete these without depending entirely on guided examples.

## Challenge 01 — Defect Detective

Create a structured defect classification system.

## Challenge 02 — Reproduction Scientist

Take an existing failing program and create a minimal reproduction.

## Challenge 03 — Debugging Engineer

Use GDB to investigate a controlled C++ defect.

## Challenge 04 — Memory Investigator

Use sanitizers to identify a memory-safety issue.

## Challenge 05 — Test Engineer

Create unit, integration, boundary and negative tests.

## Challenge 06 — Regression Specialist

Create a test that fails before a fix and passes after the fix.

## Challenge 07 — Database Investigator

Investigate a MongoDB query behaviour using explain output and controlled data.

## Challenge 08 — Distributed Systems Investigator

Study replica-set diagnostic output and identify a simulated unhealthy member.

## Challenge 09 — Root-Cause Analyst

Prepare a complete investigation report.

## Challenge 10 — Engineering Automation

Combine the investigation utilities into one command-line toolkit.

---

# 🏆 67. MODULE MASTERY ASSESSMENT

Reading alone does not complete this module.

You must demonstrate practical capability.

| Level | Mastery | Expected Capability |
|---|---|---|
| L1 | Observer | Recognise and classify defects |
| L2 | Reproducer | Create repeatable failure cases |
| L3 | Debugger | Investigate execution and memory |
| L4 | Test Engineer | Develop regression protection |
| L5 | Investigator | Produce evidence-backed root-cause analysis |

## Theoretical Questions

1. What is a software defect?
2. How is an error different from a failure?
3. What is regression?
4. What is an intermittent defect?
5. Why is reproduction important?
6. What is a minimal reproduction case?
7. What is test isolation?
8. What is deterministic execution?
9. What is a call stack?
10. What is a breakpoint?
11. What is a watchpoint?
12. What is the difference between step into and step over?
13. What is a memory leak?
14. What is use-after-free?
15. What is a race condition?
16. What is a deadlock?
17. What is root-cause analysis?
18. What is unit testing?
19. What is integration testing?
20. What is regression testing?
21. What is a flaky test?
22. What is property-based testing?
23. What does code coverage measure?
24. Why is high coverage not proof of correctness?
25. Why should a reproduction test be preserved after fixing a defect?

## Practical Final Assessment

You must produce:

- Defect registry.
- Reproduction manager.
- Environment collector.
- Stack-trace analyser.
- Debugging experiment.
- Regression test suite.
- Failure evidence collector.
- Root-cause investigation report.

---

# 🚀 68. FINAL MODULE CAPSTONE — CAMPUSFLOW DEFECT INVESTIGATION LAB

This capstone combines everything learned in Module 02.

## Scenario

CampusFlow is experiencing three reported problems:

### Incident A — Unexpected Query Results

Some student searches return unexpected results.

### Incident B — Intermittent Application Failure

Some requests fail inconsistently.

### Incident C — Performance Regression

A previously fast query becomes significantly slower after an application release.

All three are simulated investigation scenarios.

They are not claims about actual MongoDB defects.

## Your Mission

Investigate each scenario.

### Phase 1 — Defect Intake

- Record the report.
- Identify expected behaviour.
- Identify actual behaviour.
- Assign an investigation ID.

### Phase 2 — Reproduction

- Collect environment information.
- Create test inputs.
- Isolate the problem.
- Reproduce the failure.

### Phase 3 — Debugging

- Collect logs.
- Inspect execution.
- Analyse stack traces.
- Investigate relevant components.

### Phase 4 — Root-Cause Analysis

- Form hypotheses.
- Conduct experiments.
- Eliminate unsupported explanations.
- Document the root cause.

### Phase 5 — Fix Validation

- Prepare a proposed fix.
- Create regression tests.
- Run targeted tests.
- Run related tests.
- Compare behaviour before and after.

### Phase 6 — Final Reporting

Produce:

```text
CAMPUSFLOW INVESTIGATION REPORT

Incident A:
Status and findings.

Incident B:
Status and findings.

Incident C:
Status and findings.

Common Engineering Findings:

Root Causes:

Validated Fixes:

Regression Coverage:

Remaining Risks:

Final Conclusion:
```

## Capstone Acceptance Criteria

- All three scenarios investigated.
- Reproduction steps documented.
- Evidence collected.
- Root causes supported by evidence.
- Tests implemented.
- Fixes validated where applicable.
- Reports completed.
- No unsupported claims.

---

# 📖 69. OFFICIAL ENGINEERING REFERENCES

Use official resources as primary references.

### MongoDB

- Source repository: https://github.com/mongodb/mongo
- Contribution guidelines: https://github.com/mongodb/mongo/blob/master/CONTRIBUTING.md
- MongoDB manual: https://www.mongodb.com/docs/manual/
- MongoDB testing documentation and repository guidance: https://github.com/mongodb/mongo/tree/master/buildscripts
- MongoDB server parameters: https://www.mongodb.com/docs/manual/reference/parameters/

### C++ Debugging

- GDB documentation: https://sourceware.org/gdb/documentation/
- LLDB documentation: https://lldb.llvm.org/
- AddressSanitizer: https://clang.llvm.org/docs/AddressSanitizer.html
- ThreadSanitizer: https://clang.llvm.org/docs/ThreadSanitizer.html
- UndefinedBehaviorSanitizer: https://clang.llvm.org/docs/UndefinedBehaviorSanitizer.html

### Python Testing

- Pytest: https://docs.pytest.org/
- Hypothesis: https://hypothesis.readthedocs.io/

### MongoDB Python Driver

- PyMongo documentation: https://pymongo.readthedocs.io/

**Version rule:** Always check documentation and source code corresponding to the actual software version under investigation.

---

# ❤️ 70. FINAL MESSAGE — BECOME THE ENGINEER WHO FINDS THE WHY

Bhai, imagine karo tum ek huge software system ke saamne baithe ho.

Thousands of files.

Multiple components.

Complex execution paths.

Different threads.

Database operations.

Network communication.

Aur suddenly ek failure aa jaata hai.

A normal response hota hai:

"Restart kar do." 😂

Lekin engineering response hota hai:

"Let's reproduce it. Let's collect evidence. Let's trace the execution. Let's identify the root cause."

Yahi mindset hum develop kar rahe hain.

Remember these five principles:

```text
REPRODUCE
    |
    v
UNDERSTAND
    |
    v
INVESTIGATE
    |
    v
FIX
    |
    v
VALIDATE
```

A good engineer does not merely make a failure disappear.

A good engineer understands why it happened and makes the system more reliable.

A great engineer also ensures that the same problem is less likely to return.

**That is the real purpose of debugging and regression engineering.** 🧠🔬❤️

---

# 📌 MODULE 02 — COMPLETION STATUS

| Component | Status |
|---|---|
| Five-domain architecture | Defined |
| Complete explanatory content | Included in this README |
| Defect fundamentals | Covered |
| Bug reproduction | Covered |
| Debugging fundamentals | Covered |
| Root-cause investigation | Covered |
| Testing and regression | Covered |
| Advanced failure analysis | Covered |
| MongoDB investigation | Covered |
| Practical laboratories | Defined |
| Engineering challenges | Defined |
| Capstone | Defined |
| 3,400+ meaningful LOC target | Planned |
| Complete practical implementation | Pending |
| Experimental validation | Pending |

**MongoDB Level 06 — Module 02: Complete single-file learning specification established.**

**Next engineering milestone:** Build the Bug Reproduction, Debugging and Regression Research Toolkit.
