# 🔬 Module 44 — Integration Testing, Debugging and Static Analysis

> **Stage VIII — Production Engineering | Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering**

**Module ID:** `STAGE-VIII-M44`  
**Training Level:** L2 → L3 — Independent Feature Development → Team-Level Engineering Simulation  
**Primary Focus:** Integration Testing, Debugging, Static Analysis and Root Cause Analysis  
**Languages:** C++20/23, Java, Python, C#, JavaScript, TypeScript, Kotlin, Go and Rust.

---

# 🎯 1. Module Introduction — Welcome to the Bug Investigation Department! 🕵️

Imagine that you have built five perfectly working components for a university management application:

- Student Service 👨‍🎓
- Course Service 📚
- Enrolment Service 📝
- Payment Service 💳
- Notification Service 🔔

You test every component individually, and all five pass their tests. 🎉

Then you connect them together.

Suddenly:

- Student enrolment fails. 😭
- Payment succeeds, but the enrolment record is missing. 💀
- Notifications arrive twice. 📩
- The database stores an incorrect student identifier. 🤨
- The API returns an error even though the backend operation succeeded. 🫠

What happened?

Your individual components were working, but their interactions were not. ⚠️

This is exactly the problem Module 44 teaches you to solve.

## 🧠 The central idea

**Integration Testing** checks whether different software components work correctly when connected.

**Debugging** is the systematic process of discovering and fixing the cause of incorrect behaviour.

**Static Analysis** examines source code or compiled representations to detect potential problems without requiring the program to execute in its normal operating environment.

Together, these disciplines help transform software from something that merely works in isolation into something dependable as a complete system. 🚀

## 🏆 Learning objectives

By completing this module, you should be able to:

1. Explain the differences between unit, integration, system and end-to-end testing.
2. Design integration tests for databases, APIs and services.
3. Understand contract testing and component compatibility.
4. Test asynchronous messaging and event-driven systems.
5. Reproduce, isolate and diagnose software failures.
6. Use debuggers, breakpoints, call stacks and runtime inspection.
7. Interpret logs, metrics and distributed traces.
8. Use static analysis, linters, type checkers and security scanners.
9. Detect memory errors, undefined behaviour and race conditions.
10. Perform root cause analysis and prepare professional defect reports.
11. Integrate quality checks into GitHub Actions and CI pipelines.
12. Submit reliable fixes through professional pull requests.

---

# 🧩 2. Prerequisites and Knowledge Connections

Before starting, revise these earlier modules:

| Previous module | Knowledge required |
|---|---|
| Module 36 | Software architecture and modular systems |
| Module 37 | SOLID design principles |
| Module 41 | Dependency Injection and modular design |
| Module 42 | Refactoring and maintainable architecture |
| Module 43 | Unit testing and Test-Driven Development |

You should also understand:

- Functions, classes and objects.
- Interfaces and dependencies.
- HTTP requests and responses.
- Basic database operations.
- Exceptions and error handling.
- Git branches and pull requests.
- Automated tests.

**Important:** You do not need to be an expert in every language before starting this module. Learn the testing and debugging concepts first, then apply them through language-specific tools. 🧠

---

# 🏗️ 3. Understanding the Software Testing Landscape

Imagine a car factory. 🚗

The factory does not test only whether the engine works.

It also tests whether:

- The engine connects to the transmission.
- The transmission communicates with the wheels.
- The brakes respond correctly.
- The complete vehicle performs safely.

Software engineering follows the same principle.

## 3.1 Four major testing levels

| Testing level | What is tested? | Example |
|---|---|---|
| Unit testing | Individual functions or components | Does `calculateFee()` calculate correctly? |
| Integration testing | Connected components | Does Enrolment Service correctly save data to the database? |
| System testing | The complete integrated system | Does the university platform satisfy its requirements? |
| End-to-end testing | A complete user journey | Can a student register, enrol and receive confirmation? |

### Visualise the testing levels

```text
             COMPLETE SOFTWARE SYSTEM
          ┌───────────────────────────────┐
          │       END-TO-END TESTS        │
          │  Complete user journeys       │
          │                               │
          │   ┌───────────────────────┐   │
          │   │     SYSTEM TESTS      │   │
          │   │ Complete application  │   │
          │   │                       │   │
          │   │  ┌─────────────────┐  │   │
          │   │  │ INTEGRATION     │  │   │
          │   │  │ Connected parts │  │   │
          │   │  │                 │  │   │
          │   │  │  UNIT TESTS     │  │   │
          │   │  │  Small units    │  │   │
          │   │  └─────────────────┘  │   │
          │   └───────────────────────┘   │
          └───────────────────────────────┘
```

This is a conceptual hierarchy, not a strict mathematical containment rule. Different testing strategies can overlap.

### 🧠 Remember

- Unit testing asks: Does this individual part work?
- Integration testing asks: Do these parts work together?
- System testing asks: Does the complete system satisfy its requirements?
- End-to-end testing asks: Can a real user complete the intended journey?

## 3.2 The testing pyramid

A common testing strategy is called the Testing Pyramid.

```text
                  /\
                 /  \
                / E2E\       Few
               /------\
              / SYSTEM \     Some
             /----------\
            /INTEGRATION \   More
           /--------------\
          /   UNIT TESTS    \ Many
         /__________________\
```

### Why this shape?

**Unit tests** are usually fast, focused and inexpensive. ⚡

**Integration tests** validate real boundaries and are generally more involved. 🔗

**End-to-end tests** exercise larger workflows and can be slower or more fragile. 🐢

The pyramid is a useful guideline, not a universal numerical requirement. A suitable testing balance depends on architecture, risk and product requirements.

---

# 🔗 4. What Exactly Is Integration Testing?

Let's say your application has three components:

```text
        STUDENT SERVICE
               |
               v
        ENROLMENT SERVICE
               |
               v
          DATABASE
```

Each component works individually.

But integration testing checks whether the communication between them works correctly.

For example:

1. Student Service supplies a student ID.
2. Enrolment Service receives the ID.
3. Enrolment Service validates the course.
4. Database receives an INSERT operation.
5. Database stores the record.
6. Enrolment Service receives the result.
7. The application returns a successful response.

An integration test verifies the important interactions in this chain.

## 4.1 What can integration testing discover?

| Problem | Explanation |
|---|---|
| Incorrect data mapping | One component sends the wrong field |
| Serialization error | JSON structure differs from expectations |
| Database mismatch | Application query does not match the schema |
| Authentication failure | Service credentials or tokens are incorrect |
| Interface incompatibility | Components expect different method contracts |
| Transaction failure | A multi-operation transaction behaves incorrectly |
| Event delivery failure | A message is lost or processed incorrectly |
| Configuration failure | Components use incompatible settings |

## 4.2 Types of integration testing

### A. Component integration testing

Checks communication between classes, modules or libraries.

Example:

```text
StudentService
      |
      v
EnrolmentService
      |
      v
CourseRepository
```

### B. Database integration testing

Checks whether application code interacts correctly with an actual database engine.

Example:

```text
Application
     |
     v
Repository
     |
     v
Database Driver
     |
     v
Test Database
```

### C. API integration testing

Checks communication between application services through an API.

Example:

```text
Frontend
   |
   | HTTP POST
   v
Backend API
   |
   v
Student Service
   |
   v
Database
```

### D. Message integration testing

Checks whether producers and consumers exchange messages correctly.

Example:

```text
Payment Service
       |
       | PaymentCompleted
       v
    Message Queue
       |
       v
Notification Service
```

### E. External service integration testing

Checks interactions with third-party systems such as payment gateways, email providers or cloud storage.

For automated tests, prefer provider sandboxes, controlled fakes or test environments rather than real production services.

---

# 🧭 5. Integration Strategies

How should we connect components while testing them?

There are several traditional strategies.

## 5.1 Big-Bang Integration

All components are developed independently and connected together near the end.

```text
       A       B       C
       |       |       |
       +-------+-------+
               |
               v
        COMPLETE SYSTEM
```

**Advantages:**
- Simple to understand.
- Can work for very small systems.

**Disadvantages:**
- Problems appear late.
- Difficult to identify the source of failures.
- Many dependencies become involved simultaneously.

**Verdict:** Avoid using it as the default strategy for large applications. ⚠️

## 5.2 Top-Down Integration

Begin with higher-level components and gradually integrate lower-level dependencies.

```text
         APPLICATION
               |
               v
        BUSINESS SERVICE
               |
               v
          REPOSITORY
               |
               v
           DATABASE
```

When a lower-level component is unavailable, a test double may temporarily simulate it.

**Useful when:** The main workflow and high-level architecture are already available.

## 5.3 Bottom-Up Integration

Start with lower-level components and progressively connect higher-level components.

```text
          DATABASE
               |
               v
          REPOSITORY
               |
               v
        BUSINESS SERVICE
               |
               v
         APPLICATION
```

**Useful when:** Infrastructure, libraries and foundational components are developed first.

## 5.4 Sandwich or Hybrid Integration

Combines top-down and bottom-up approaches.

```text
          TOP LAYER
              |
              v
        BUSINESS LAYER
              ^
              |
        DATA LAYER
```

**Useful when:** Different teams are developing separate architectural layers.

## 5.5 Continuous integration

Modern development generally favours incremental integration.

Instead of waiting until everything is complete:

1. Develop a small feature.
2. Run its tests.
3. Integrate it with the existing codebase.
4. Run integration and regression tests.
5. Resolve failures immediately.
6. Repeat.

This reduces the amount of unverified change introduced at once.

---

# 🗄️ 6. Database Integration Testing

Databases are among the most important integration boundaries.

A repository method may work perfectly with mocked data but fail when connected to a real database.

Why?

Because a mock cannot fully reproduce database behaviour.

Potential problems include:

- SQL syntax errors.
- Incorrect column names.
- Constraint violations.
- Transaction failures.
- Migration errors.
- Incorrect data types.
- Connection-pool exhaustion.
- Unexpected isolation behaviour.

## 6.1 Example: Student Repository

Suppose we have:

```python
class StudentRepository:

    def __init__(self, database):
        self.database = database

    def save(self, student):
        self.database.execute(
            "INSERT INTO students(name) VALUES (?)",
            (student.name,)
        )
```

A unit test could replace `database` with a fake object.

But an integration test should verify the interaction with a real compatible database engine.

### Integration test concept

```python
def test_student_is_saved_to_database(test_database):
    repository = StudentRepository(test_database)

    student = Student("Aman")

    repository.save(student)

    result = test_database.execute(
        "SELECT name FROM students WHERE name = ?",
        ("Aman",)
    ).fetchone()

    assert result["name"] == "Aman"
```

This example assumes that `Student`, the database fixture and the database adapter have already been implemented.

## 6.2 Test database isolation

Never let automated tests casually modify production data. 🚨

Common approaches:

| Strategy | How it works | Important consideration |
|---|---|---|
| Disposable database | Create a separate test database | Strong environment isolation |
| Containerised database | Start a database container for testing | Requires container tooling |
| Transaction rollback | Roll back changes after a test | Not every side effect or DDL operation is rollback-safe |
| Test schema | Use a dedicated database schema | Schema isolation must be configured correctly |
| Fresh database per suite | Recreate the database for a test run | Can increase execution time |

### Recommended database testing workflow

```text
       START TEST SUITE
              |
              v
       CREATE TEST DB
              |
              v
       APPLY MIGRATIONS
              |
              v
       INSERT TEST DATA
              |
              v
        EXECUTE TESTS
              |
              v
       VERIFY RESULTS
              |
              v
        CLEAN UP DATA
              |
              v
        DESTROY TEST DB
```

### Important engineering rules

1. Test against the database engine and version you actually support.
2. Apply migrations as part of the test setup.
3. Use deterministic test data.
4. Isolate tests from one another.
5. Avoid depending on test execution order.
6. Verify constraints and transaction behaviour.
7. Clean up external resources.

**Professional note:** Testcontainers is one approach to launching disposable infrastructure for integration tests. It is not mandatory for every project.

---

# 🌐 7. API Integration Testing

An API is a communication contract between software components.

Consider this request:

```http
POST /api/students
Content-Type: application/json
Authorization: Bearer <test-token>
```

Request body:

```json
{
  "name": "Aman",
  "email": "aman@example.com"
}
```

Expected response:

```http
201 Created
```

```json
{
  "id": 101,
  "name": "Aman",
  "email": "aman@example.com"
}
```

An API integration test should examine more than the HTTP status code.

It should verify:

- Request validation.
- Authentication.
- Authorisation.
- Correct response structure.
- Database persistence.
- Error responses.
- Content types.
- Serialization and deserialization.
- Relevant side effects.

## 7.1 Common HTTP status codes

| Status | Meaning |
|---|---|
| 200 | Successful request |
| 201 | Resource created |
| 202 | Request accepted for processing |
| 204 | Successful request with no response body |
| 400 | Invalid request |
| 401 | Authentication required or invalid |
| 403 | Authenticated but not permitted |
| 404 | Resource not found |
| 409 | Conflict |
| 422 | Semantically invalid input, where used |
| 429 | Too many requests |
| 500 | Internal server error |
| 503 | Service unavailable |

The exact API contract should define which status codes are used for each situation.

## 7.2 Example: API integration test with Python

```python
def test_create_student(client, test_database):
    response = client.post(
        "/api/students",
        json={
            "name": "Aman",
            "email": "aman@example.com"
        }
    )

    assert response.status_code == 201

    body = response.json()

    assert body["name"] == "Aman"
    assert body["email"] == "aman@example.com"

    student = test_database.get_student(body["id"])

    assert student is not None
```

Here, `client` represents a test HTTP client configured to communicate with the application, and `test_database` represents the test database fixture.

This test validates the API and persistence boundary together.

---

# 📜 8. Contract Testing

Now imagine two teams.

Team A develops a Payment Service.

Team B develops an Enrolment Service.

Team B expects a payment response like:

```json
{
  "payment_id": "PAY-101",
  "status": "SUCCESS"
}
```

But Team A changes its response to:

```json
{
  "transaction": "PAY-101",
  "payment_state": "COMPLETED"
}
```

Both services might work independently.

But their communication contract has changed.

This is a compatibility problem.

## 8.1 What is contract testing?

Contract testing verifies that interacting components follow an agreed communication contract.

A contract can define:

- Request format.
- Response format.
- Field names and data types.
- Required and optional fields.
- Authentication requirements.
- Error responses.
- Compatibility expectations.
- Message schemas.

## 8.2 Consumer-driven contract testing

The consumer describes what it needs from a provider.

```text
        CONSUMER
   Enrolment Service
          |
          | Defines expectations
          v
      API CONTRACT
          |
          | Provider verifies
          v
        PROVIDER
     Payment Service
```

A consumer-driven contract is especially useful when multiple teams independently develop services.

## 8.3 Contract testing vs integration testing

| Integration testing | Contract testing |
|---|---|
| Checks components working together | Checks compatibility with an agreed contract |
| Often executes actual component interactions | May verify expectations without deploying the entire system |
| Can include database and infrastructure | Focuses on communication agreements |
| Detects wiring and runtime failures | Detects interface compatibility failures |

A contract test does not replace integration testing.

Both provide different evidence.

**Tool to explore:** Pact is a well-known contract-testing ecosystem.

---

# 📨 9. Event-Driven and Message-Based Integration

Modern systems often communicate asynchronously.

Instead of calling another service directly, one service publishes an event.

Example:

```text
       PAYMENT SERVICE
              |
              | PaymentCompleted
              v
        MESSAGE BROKER
              |
              v
     NOTIFICATION SERVICE
              |
              v
       SEND CONFIRMATION
```

This architecture is useful for systems involving queues, event streams and background processing.

## 9.1 What can go wrong?

Imagine that a payment event is delivered twice.

The Notification Service sends two confirmation messages.

Or worse, the Payment Service receives a duplicate command and charges a customer twice.

Potential failures include:

- Duplicate delivery.
- Delayed delivery.
- Incorrect message ordering.
- Consumer crashes.
- Broker unavailability.
- Invalid payloads.
- Lost acknowledgements.
- Retry loops.
- Poison messages.

## 9.2 Idempotency

An operation is idempotent when repeating the same operation under the defined conditions produces the same intended result as performing it once.

Mathematically:

```text
              f(f(x)) = f(x)
```

For example, setting an enrolment status to `CONFIRMED` repeatedly should not create additional enrolments.

A practical system may use an idempotency key:

```json
{
  "event_id": "EVT-1001",
  "payment_id": "PAY-101",
  "status": "SUCCESS"
}
```

Before processing the event, the consumer checks whether `event_id` has already been handled.

## 9.3 Retry and dead-letter queues

```text
        MESSAGE
           |
           v
       PROCESS IT
           |
       +---+---+
       |       |
     SUCCESS  FAILURE
       |       |
       v       v
    ACKNOWLEDGE RETRY
               |
          +----+----+
          |         |
       SUCCESS    FAILED
          |         |
          v         v
         ACK     DEAD-LETTER
                  QUEUE
```

Retries should use bounded attempts and an appropriate backoff strategy.

A message that repeatedly fails may need investigation in a dead-letter queue.

### Critical production rule

Many message systems provide at-least-once delivery.

That means consumers should be prepared to receive duplicates.

Do not assume that message delivery is exactly once merely because the broker offers acknowledgements or deduplication features.

---

# 🌍 10. Testing External Services

Suppose your application connects to:

- Payment Gateway.
- Email Provider.
- Cloud Storage.
- Authentication Provider.
- AI Model API.

Testing against live external services can be expensive and unreliable.

External services may experience:

- Network failures.
- Rate limits.
- Downtime.
- API changes.
- Slow responses.
- Account restrictions.

Use appropriate testing boundaries.

| Approach | Purpose |
|---|---|
| Fake | A lightweight working replacement |
| Stub | Returns controlled responses |
| Mock | Verifies expected interactions |
| Sandbox | Provider's dedicated testing environment |
| Contract test | Checks compatibility with the provider's interface |
| Integration test | Verifies actual application integration |

Remember that a fake or mock cannot prove that the real provider behaves correctly.

Use sandbox or controlled provider integration tests when real compatibility evidence is required.

Never put production credentials into ordinary test code or public repositories.

---

# 🐛 11. Understanding Debugging

Now we enter the detective department. 🕵️

Suppose the application displays:

```text
ERROR: Student enrolment failed.
```

A beginner might immediately change random lines of code.

A professional engineer does something different.

They investigate the failure systematically.

## 11.1 Bug, defect, error and failure

These terms are related but have distinct meanings.

| Term | Meaning |
|---|---|
| Error | A human mistake or an incorrect internal state, depending on context |
| Defect/Bug | A flaw in software or its specification |
| Failure | Observable behaviour that does not meet expectations |
| Root cause | The underlying reason the defect or failure occurred |

Example:

- Developer writes the wrong database column name: defect.
- Application attempts an invalid SQL query: runtime error.
- Student enrolment fails: observed failure.
- Incorrect database mapping was introduced during refactoring: possible root cause.

## 11.2 The debugging cycle

```text
       OBSERVE FAILURE
              |
              v
       REPRODUCE BUG
              |
              v
       COLLECT EVIDENCE
              |
              v
       FORM HYPOTHESIS
              |
              v
       TEST HYPOTHESIS
              |
              v
       IDENTIFY ROOT CAUSE
              |
              v
         APPLY FIX
              |
              v
       RUN REGRESSION TEST
              |
              v
       VERIFY THE FIX
```

Do not skip directly from failure to code modification.

Random edits create new defects and hide the original problem.

---

# 🔍 12. Professional Debugging Techniques

## 12.1 Reproduce the bug

A bug that cannot be reproduced is difficult to investigate.

Record:

- Input values.
- Application version.
- Environment.
- Configuration.
- Expected behaviour.
- Actual behaviour.
- Relevant logs.
- Steps that trigger the failure.

Try to create the smallest reproducible example.

## 12.2 Use breakpoints

A breakpoint pauses execution at a selected line.

Example:

```cpp
int calculateTotal(int price, int quantity) {
    int total = price * quantity;  // Breakpoint here
    return total;
}
```

When execution pauses, inspect:

- `price`
- `quantity`
- `total`
- Call stack
- Current execution location

## 12.3 Stepping operations

| Debugger command | Purpose |
|---|---|
| Continue | Resume execution |
| Step Over | Execute current line without entering a called function |
| Step Into | Enter the called function |
| Step Out | Finish the current function and return to its caller |
| Restart | Restart the debugging session |
| Stop | Terminate the session |

### Visualise execution

```text
main()
  |
  v
createStudent()
  |
  v
validateStudent()
  |
  v
saveStudent()
  |
  v
database.execute()
```

If the database operation fails, inspect the call stack to understand how execution reached that point.

## 12.4 Watches and conditional breakpoints

A watch allows you to inspect variable values while the program runs.

A conditional breakpoint pauses only when a specified condition is true.

Example:

```cpp
if (studentId < 0) {
    // Investigate invalid identifier
}
```

A debugger could pause whenever:

```text
studentId < 0
```

This is useful when a function executes hundreds of times.

## 12.5 Common debugging mistakes

- Changing several things simultaneously.
- Ignoring the complete stack trace.
- Assuming the first visible error is the root cause.
- Testing only the successful path.
- Ignoring environment differences.
- Leaving temporary debugging code in production.
- Logging passwords, tokens or personal information.

---

# 🧰 13. Debugging Tools Across Programming Languages

Different languages use different debugging ecosystems.

| Language | Debugging tools | Additional diagnostic tools |
|---|---|---|
| C++ | GDB, LLDB, Visual Studio Debugger | AddressSanitizer, UBSan, TSan |
| Java | IntelliJ IDEA, Eclipse, VS Code | jstack, jcmd, Java Flight Recorder |
| Python | pdb, debugpy, IDE debuggers | traceback, faulthandler |
| C# | Visual Studio, Rider, VS Code | dotnet-dump, dotnet-trace |
| JavaScript | Chrome DevTools, Node Inspector | Browser performance tools |
| TypeScript | Chrome DevTools, VS Code | Source maps, TypeScript compiler |
| Kotlin | IntelliJ IDEA, Android Studio | JVM diagnostic tools |
| Go | Delve | go test -race, pprof |
| Rust | rust-gdb, rust-lldb | Sanitizers, compiler diagnostics |

### C++ sanitizers

Sanitizers help identify classes of runtime defects.

**AddressSanitizer (ASan)** can detect issues such as:

- Heap buffer overflows.
- Stack buffer overflows.
- Use-after-free.
- Some memory leaks, depending on platform and configuration.

**UndefinedBehaviorSanitizer (UBSan)** detects many forms of undefined behaviour.

**ThreadSanitizer (TSan)** detects data races in supported configurations.

Illustrative GCC/Clang command:

```bash
g++ -std=c++20 -g \
    -fsanitize=address,undefined \
    -fno-omit-frame-pointer \
    main.cpp -o app
```

Run:

```bash
./app
```

Sanitizer support and compatibility depend on the compiler, operating system and build configuration.

---

# 📜 14. Reading Stack Traces

A stack trace shows the sequence of active function calls associated with an error.

Example:

```text
Traceback (most recent call last):

File "main.py", line 20, in main
    create_enrolment()

File "enrolment.py", line 14, in create_enrolment
    save_student(student)

File "repository.py", line 31, in save_student
    database.insert(student)

ValueError: Invalid student identifier
```

How should you read it?

1. Find the exception type.
2. Read the error message.
3. Identify the failing statement.
4. Follow the calling sequence.
5. Inspect relevant variables.
6. Find the earliest point where the state became incorrect.

The last displayed frame is often the immediate failure location, but the underlying cause may be earlier in execution.

### Stack trace vs call stack

- **Call stack:** Runtime structure of active function calls.
- **Stack trace:** A recorded representation of those calls.

A debugger can inspect a live call stack, while an exception report may contain a captured stack trace.

---

# 📊 15. Logging, Metrics and Distributed Tracing

Imagine that your application has three services:

```text
Frontend → API → Payment Service → Database
```

A user reports that payment took too long.

Which component caused the delay?

Logs, metrics and traces help answer different questions.

## 15.1 Logging

Logs record events that happened.

Example:

```text
INFO  Student registration started
INFO  Student validation completed
WARN  Payment gateway response delayed
ERROR Payment request timed out
```

Common log levels:

| Level | Purpose |
|---|---|
| TRACE | Very detailed diagnostic information |
| DEBUG | Developer-focused diagnostic information |
| INFO | Normal application events |
| WARN | Unexpected situation that may need attention |
| ERROR | Operation failed |
| FATAL | Critical failure, where supported |

The exact levels and their behaviour depend on the logging framework.

## 15.2 Metrics

Metrics are numerical measurements collected over time.

Examples:

- Requests per second.
- Error rate.
- Average response time.
- CPU usage.
- Memory consumption.
- Database connection count.
- Queue depth.

Metrics help answer:

**How often is something happening, and how is the system performing?**

## 15.3 Distributed tracing

Tracing follows a request as it travels through multiple services.

```text
REQUEST: REQ-101
       |
       v
  API SERVICE
  10 ms
       |
       v
 PAYMENT SERVICE
  80 ms
       |
       v
   DATABASE
  15 ms
       |
       v
    RESPONSE
```

A trace contains spans representing operations and their relationships.

It helps identify where time is being spent.

## 15.4 Correlation IDs

A correlation ID connects related log entries across services.

Example:

```text
request_id = REQ-101
```

The same identifier can appear in:

- API logs.
- Payment logs.
- Database operation logs.
- Notification logs.

This makes distributed debugging much easier.

### Remember the three pillars

| Observability tool | Main question |
|---|---|
| Logs | What happened? |
| Metrics | How much or how often? |
| Traces | Where did the request travel, and where did time go? |

**Security rule:** Never log passwords, access tokens, private keys or unnecessary personal information. Redact sensitive data before it enters logs.

---

# 🧪 16. Static Analysis vs Dynamic Analysis

Now let's understand two important approaches to detecting defects.

## 16.1 Static analysis

Static analysis examines code without executing the application in its normal runtime environment.

Example:

```cpp
int calculate(int x) {
    int result;
    return result;
}
```

A suitable analysis tool may identify that `result` is used without initialisation.

Static analysis can identify:

- Uninitialised variables.
- Suspicious control flow.
- Unreachable code.
- Potential null dereferences.
- Type errors.
- Unused variables.
- Certain security vulnerabilities.
- Coding-standard violations.

## 16.2 Dynamic analysis

Dynamic analysis examines program behaviour while it executes.

Examples:

- Running unit tests.
- Running integration tests.
- Using memory sanitizers.
- Profiling CPU usage.
- Detecting runtime data races.
- Measuring memory consumption.

## 16.3 Comparison

| Static analysis | Dynamic analysis |
|---|---|
| Examines code or representations without normal execution | Examines behaviour during execution |
| Can identify suspicious source patterns | Can identify failures occurring in executed paths |
| Often runs before tests | Often runs during tests or application execution |
| Examples: linters, type checkers, SAST | Examples: debuggers, sanitizers, profilers |

Neither approach can prove that a program is completely free of defects.

They provide complementary evidence.

---

# 🧹 17. Language-Specific Static Analysis Ecosystem

Professional software teams use different tools depending on the language.

| Language | Static analysis and quality tools |
|---|---|
| C++ | clang-tidy, Clang Static Analyzer, Cppcheck |
| Java | SpotBugs, Checkstyle, PMD, Error Prone |
| Python | Ruff, mypy, Pyright, Bandit |
| C# | Roslyn Analyzers, .NET analyzers, StyleCop |
| JavaScript | ESLint |
| TypeScript | ESLint, TypeScript Compiler |
| Kotlin | Detekt, ktlint |
| Go | go vet, Staticcheck, golangci-lint |
| Rust | Clippy, compiler lints |

## 17.1 C++ example

Run:

```bash
clang-tidy main.cpp
```

This performs static analysis and style-oriented checks according to the enabled configuration and compilation database.

## 17.2 Python example

Install:

```bash
python -m pip install ruff mypy
```

Run:

```bash
ruff check .
```

```bash
mypy .
```

Ruff provides linting and other code-quality capabilities.

Mypy performs optional static type checking based on annotations and inferred types.

## 17.3 Java example

Popular tools include:

- SpotBugs for potential bug patterns.
- Checkstyle for coding conventions.
- PMD for source-code analysis.
- Error Prone for compile-time bug detection.

## 17.4 Go example

```bash
go vet ./...
```

This examines suspicious code patterns.

Another useful tool:

```bash
staticcheck ./...
```

## 17.5 Rust example

```bash
cargo clippy
```

Clippy provides additional compiler-backed lint checks.

### Important distinction

A formatter, linter, type checker and security scanner are not interchangeable.

| Tool category | Main responsibility |
|---|---|
| Formatter | Consistent source formatting |
| Linter | Suspicious patterns and style issues |
| Type checker | Type compatibility and type-related errors |
| SAST | Security-related source analysis |
| Dependency scanner | Vulnerable or risky dependencies |
| Compiler | Translation and language-level diagnostics |

---

# 🔐 18. Security Analysis and Reliability

Testing is also a security activity.

Imagine an API accepts:

```json
{
  "student_id": 101,
  "role": "ADMIN"
}
```

If the server blindly trusts the client's `role` field, a user might attempt to grant themselves administrator privileges.

This is a security defect.

Security testing should examine:

- Authentication.
- Authorisation.
- Input validation.
- Injection risks.
- Sensitive-data exposure.
- Access-control boundaries.
- Dependency vulnerabilities.
- Incorrect error handling.
- Rate limiting.
- Session and token handling.

## 18.1 Static Application Security Testing

SAST analyses source code or other supported program representations for security-related patterns.

Examples include:

- SQL injection risks.
- Unsafe deserialisation patterns.
- Hardcoded credentials.
- Dangerous API usage.
- Certain insecure cryptographic practices.

SAST findings need validation because tools can produce false positives and may miss vulnerabilities.

## 18.2 Dependency scanning

Applications depend on external packages.

A vulnerable dependency can introduce risk even if your own code is correct.

Dependency scanning checks known vulnerabilities and related package risks.

## 18.3 Reliability testing

Test what happens when:

- The database becomes unavailable.
- A network request times out.
- An external provider returns an error.
- A message is delivered twice.
- A service restarts during processing.
- A dependency returns malformed data.

A reliable application must handle expected failure conditions deliberately.

---

# 🧠 19. Root Cause Analysis

Finding a bug is not enough.

You must understand why it happened.

Suppose a student receives two enrolment confirmation messages.

A superficial fix might be to hide the second notification.

But what if the actual cause is duplicate event delivery?

The correct solution should address the underlying processing behaviour.

## 19.1 The Five Whys technique

Example problem:

**Problem:** A student receives duplicate confirmation messages.

| Question | Answer |
|---|---|
| Why 1? | Notification Service processed the event twice. |
| Why 2? | The message broker redelivered the event. |
| Why 3? | The consumer did not acknowledge the first delivery successfully. |
| Why 4? | The process crashed after sending the notification but before acknowledging the event. |
| Why 5? | Notification processing was not idempotent. |

Potential root cause: the consumer's processing workflow does not safely handle duplicate delivery.

A suitable improvement may involve event deduplication, idempotent processing and a reliable acknowledgement strategy.

The Five Whys is a reasoning aid, not proof that every incident has exactly five causes.

## 19.2 Fishbone analysis

Fishbone analysis groups possible causes.

```text
 PEOPLE --------\
 PROCESS --------\
 CODE ------------\
 CONFIGURATION ----- > FAILURE
 DATABASE --------/
 NETWORK --------/
 ENVIRONMENT ----/
```

Useful categories include:

- People.
- Process.
- Code.
- Configuration.
- Infrastructure.
- Data.
- External dependencies.

## 19.3 Professional defect report

A useful bug report should contain:

```text
BUG ID:
TITLE:
SEVERITY:
PRIORITY:

ENVIRONMENT:
APPLICATION VERSION:

PRECONDITIONS:

REPRODUCTION STEPS:

EXPECTED RESULT:

ACTUAL RESULT:

ERROR LOGS:

EVIDENCE:

ROOT CAUSE:

PROPOSED FIX:

REGRESSION TEST:

STATUS:
```

### Severity vs priority

- **Severity:** How serious is the defect's impact?
- **Priority:** How urgently should the team address it?

A minor visual issue may have low severity and low priority.

A payment security vulnerability may have high severity and high priority.

---

# ⚙️ 20. Integration Testing in Multiple Languages

Now let's connect the theory with real engineering ecosystems.

## 20.1 C++

Useful tools:

- GoogleTest.
- Catch2.
- CTest.
- CMake.
- GDB and LLDB.
- AddressSanitizer.
- UBSan.
- TSan.
- clang-tidy.

Example CMake testing structure:

```text
project/
├── CMakeLists.txt
├── src/
│   ├── student.cpp
│   └── enrolment.cpp
├── include/
│   ├── student.hpp
│   └── enrolment.hpp
└── tests/
    ├── unit/
    └── integration/
```

A production test suite should distinguish unit tests from tests that require databases, filesystems or other external resources.

## 20.2 Java

Useful tools:

- JUnit 5.
- Mockito.
- Testcontainers.
- Maven.
- Gradle.
- IntelliJ Debugger.
- Java Flight Recorder.

Example:

```java
@Test
void shouldPersistStudent() {
    Student student = new Student(
        "Aman",
        "aman@example.com"
    );

    studentRepository.save(student);

    Student result = studentRepository
        .findByEmail("aman@example.com")
        .orElseThrow();

    assertEquals("Aman", result.getName());
}
```

For a genuine database integration test, configure the repository against a test database rather than relying only on a mocked repository.

## 20.3 Python

Useful tools:

- pytest.
- unittest.
- pytest fixtures.
- HTTPX.
- Testcontainers.
- pdb.
- debugpy.
- Ruff.
- mypy.
- Bandit.

Example:

```python
def test_repository_persists_student(test_database):
    repository = StudentRepository(test_database)

    repository.save(
        Student("Aman", "aman@example.com")
    )

    result = repository.find_by_email(
        "aman@example.com"
    )

    assert result.name == "Aman"
```

## 20.4 C#

Useful tools:

- xUnit.
- NUnit.
- MSTest.
- ASP.NET Core integration-testing utilities.
- WebApplicationFactory.
- Testcontainers.
- Roslyn analyzers.
- Visual Studio Debugger.

Example:

```csharp
[Fact]
public async Task GetStudents_ReturnsSuccess()
{
    var response = await _client.GetAsync("/api/students");

    response.EnsureSuccessStatusCode();
}
```

## 20.5 JavaScript and TypeScript

Useful tools:

- Vitest.
- Jest.
- Supertest.
- Playwright.
- Chrome DevTools.
- Node Inspector.
- ESLint.
- TypeScript Compiler.

Example:

```typescript
import { describe, it, expect } from "vitest";

describe("Student API", () => {
  it("returns student information", async () => {
    const response = await fetch(
      "http://localhost:3000/api/students"
    );

    expect(response.status).toBe(200);
  });
});
```

This example assumes that the API is running in a controlled test environment.

## 20.6 Kotlin

Useful tools:

- JUnit 5.
- Kotest.
- MockK.
- Gradle.
- Testcontainers.
- IntelliJ IDEA.

## 20.7 Go

Useful tools:

- Built-in testing package.
- httptest.
- Testcontainers.
- Delve.
- go vet.
- Staticcheck.
- Race detector.

Example:

```go
func TestStudentCreation(t *testing.T) {
    student := Student{
        Name:  "Aman",
        Email: "aman@example.com",
    }

    if student.Name == "" {
        t.Fatal("student name must not be empty")
    }
}
```

For real integration testing, combine HTTP handlers, repository implementations and a controlled test database.

## 20.8 Rust

Useful tools:

- Built-in test framework.
- Integration test files.
- cargo test.
- cargo clippy.
- rust-gdb.
- rust-lldb.
- Sanitizers where supported.

Example:

```rust
#[test]
fn student_requires_name() {
    let student = Student::new(
        "Aman".to_string()
    );

    assert!(student.is_valid());
}
```

The exact integration approach depends on the database driver, runtime and service architecture.

---

# 🔄 21. Professional Debugging and Testing Workflow

Here is how a real engineering team should approach an integration defect.

```text
          RECEIVE BUG REPORT
                  |
                  v
          CREATE GIT ISSUE
                  |
                  v
          REPRODUCE FAILURE
                  |
                  v
          CREATE TEST CASE
                  |
                  v
          DEBUG THE SYSTEM
                  |
                  v
          IDENTIFY ROOT CAUSE
                  |
                  v
             APPLY FIX
                  |
                  v
       RUN UNIT + INTEGRATION
                  |
                  v
         RUN STATIC ANALYSIS
                  |
                  v
          REVIEW PULL REQUEST
                  |
                  v
          RUN CI QUALITY GATES
                  |
                  v
              MERGE
                  |
                  v
          DOCUMENT RESOLUTION
```

## 21.1 Git branch example

```bash
git switch -c fix/student-enrolment-integration
```

After implementing and testing:

```bash
git add .
git commit -m "fix: correct student enrolment persistence"
```

Push:

```bash
git push -u origin fix/student-enrolment-integration
```

Create a pull request containing:

- Problem description.
- Root cause.
- Implementation changes.
- Tests added.
- Test execution evidence.
- Known limitations.

## 21.2 Code review checklist

Before approval, verify:

- Does the fix address the actual root cause?
- Is there a regression test?
- Are database operations safe?
- Are error conditions handled?
- Are retries safe?
- Are duplicate messages handled?
- Are secrets excluded from logs?
- Does static analysis pass?
- Are existing tests still passing?
- Is documentation updated?

---

# 🚀 22. CI Quality Gates

A CI pipeline should automatically run important checks whenever code changes.

Example:

```text
             CODE PUSH
                 |
                 v
           BUILD PROJECT
                 |
                 v
           UNIT TESTS
                 |
                 v
        INTEGRATION TESTS
                 |
                 v
          STATIC ANALYSIS
                 |
                 v
       SECURITY DEPENDENCY SCAN
                 |
                 v
          QUALITY DECISION
             /       \
            /         \
         PASS         FAIL
          |             |
          v             v
       CONTINUE      REPORT FAILURE
```

## 22.1 Example GitHub Actions workflow

```yaml
name: Software Quality Pipeline

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  quality:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout source
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install -r requirements.txt
          pip install pytest ruff mypy

      - name: Static analysis
        run: |
          ruff check .
          mypy .

      - name: Unit tests
        run: |
          pytest tests/unit -v

      - name: Integration tests
        run: |
          pytest tests/integration -v
```

This is an illustrative Python pipeline.

A real project may require:

- A test database service.
- Database migrations.
- Environment configuration.
- Secrets supplied through protected CI settings.
- Container startup.
- Test reports.
- Coverage thresholds.
- Additional security scans.

Do not copy this workflow blindly into a project without checking its actual test structure and dependencies.

---

# 🏢 23. Industry Applications

These techniques are used across many engineering domains.

| Industry | Example |
|---|---|
| Banking | Payment integration and transaction consistency |
| Healthcare | Medical-record system integration |
| E-commerce | Order, inventory and payment integration |
| Cloud computing | Distributed-service debugging |
| Android | API and local database integration |
| AI platforms | Model, memory, retrieval and tool integration |
| Operating systems | System-call and resource diagnostics |
| Automotive | Embedded system integration and diagnostics |
| Gaming | Physics, rendering and network integration |
| Enterprise software | Cross-service contract validation |

The same principles apply whether the system is a small desktop application or a distributed cloud platform.

---

# 🧪 24. Practical Coding Laboratory

Complete these exercises in order.

## Lab 01 — Understand Testing Boundaries

Create a small application with:

- Student.
- Course.
- Enrolment.

Write one unit test for each component and one integration test connecting them.

**Expected learning:** Difference between isolated and connected behaviour.

## Lab 02 — Repository and Database Integration

Create a Student Repository connected to a test database.

Test:

- Insert.
- Retrieve.
- Update.
- Delete.
- Duplicate email handling.
- Invalid identifier handling.

**Expected learning:** Database integration and persistence validation.

## Lab 03 — API Integration Testing

Create a student registration endpoint.

Verify:

- Successful registration.
- Invalid request.
- Duplicate email.
- Missing authentication.
- Unauthorised access.
- Database persistence.

**Expected learning:** API contracts and application integration.

## Lab 04 — Transaction Testing

Create an enrolment operation that performs multiple database writes.

Simulate a failure during the operation.

Verify that the transaction follows the intended consistency policy.

**Expected learning:** Transaction boundaries and failure handling.

## Lab 05 — Contract Testing

Create a Payment Service contract.

Verify that its consumer and provider agree on:

- Request fields.
- Response fields.
- Status values.
- Error behaviour.

**Expected learning:** Cross-team API compatibility.

## Lab 06 — Event-Driven Integration

Create a PaymentCompleted event.

Connect a producer and consumer.

Test:

- Successful delivery.
- Duplicate delivery.
- Consumer failure.
- Retry.
- Invalid payload.

**Expected learning:** Asynchronous reliability.

## Lab 07 — External Service Simulation

Create a Notification Service with a controlled email-provider fake.

Test successful and failed delivery.

**Expected learning:** External dependency isolation.

## Lab 08 — Debugging with Breakpoints

Create a program containing an intentional logical defect.

Use a debugger to inspect:

- Input values.
- Local variables.
- Call stack.
- Function execution.

Document the root cause.

**Expected learning:** Evidence-driven debugging.

## Lab 09 — C++ Memory Diagnostics

Write a small C++ application.

Build it with AddressSanitizer and UndefinedBehaviorSanitizer.

Investigate a controlled memory-safety defect in a disposable exercise.

**Expected learning:** Runtime memory diagnostics.

## Lab 10 — Python Static Analysis

Install Ruff and mypy.

Introduce:

- Unused variables.
- Incorrect type annotations.
- Suspicious code.
- Formatting inconsistencies.

Run the tools and correct the findings.

**Expected learning:** Static quality analysis.

## Lab 11 — Root Cause Analysis

Take a simulated production failure.

Create:

- Defect report.
- Reproduction steps.
- Five Whys analysis.
- Proposed fix.
- Regression test.

**Expected learning:** Professional incident investigation.

## Lab 12 — CI Quality Gate

Configure a GitHub Actions workflow.

Run:

- Build.
- Unit tests.
- Integration tests.
- Static analysis.

Make the workflow fail when a required quality check fails.

**Expected learning:** Automated quality enforcement.

## Lab 13 — Distributed Request Tracing

Create two connected services.

Generate a request ID and propagate it across both services.

Inspect logs and trace timing.

**Expected learning:** Distributed observability.

## Lab 14 — Full Integration Investigation

Create a deliberately faulty Student Enrolment workflow involving:

- API.
- Student Service.
- Course Service.
- Database.
- Notification Service.

Identify the failure, reproduce it, diagnose the cause and submit a tested fix.

**Expected learning:** Complete integration and debugging workflow.

---

# 🎓 25. Internship-Style Assignment

## Assignment ID: `STAGE-VIII-M44-A01`

### 🏛️ University Management Integration and Debugging Framework

**Scenario:** You are working as a junior software engineer on a University Management Platform.

Your team has completed several modules, but the system is experiencing integration failures.

Your task is to build a testing and diagnostics framework that validates the interactions between these modules.

## Required components

1. Student Service.
2. Course Service.
3. Enrolment Service.
4. Payment Service.
5. Notification Service.
6. Database.
7. REST API.

## Functional requirements

Your system must support:

- Student registration.
- Course creation.
- Student enrolment.
- Payment processing simulation.
- Enrolment confirmation.
- Notification delivery.

## Engineering requirements

You must implement:

- Unit tests.
- Database integration tests.
- API integration tests.
- Contract tests.
- Event-processing tests.
- Failure handling.
- Regression tests.
- Static analysis.
- Structured logging.
- Root cause documentation.
- CI quality checks.

## Required deliverables

```text
STAGE-VIII-M44-A01/
│
├── README.md
├── PROJECT_REQUIREMENTS.md
├── TEST_STRATEGY.md
├── INTEGRATION_ARCHITECTURE.md
├── API_CONTRACTS.md
├── DATABASE_TEST_PLAN.md
├── EVENT_TEST_PLAN.md
├── DEBUGGING_GUIDE.md
├── STATIC_ANALYSIS_REPORT.md
├── ROOT_CAUSE_ANALYSIS.md
├── SECURITY_TEST_REPORT.md
├── CI_QUALITY_GATE.md
├── TEST_EXECUTION_REPORT.md
└── PROJECT_REVIEW.md
```

These are required project artefacts to create in your repository, not files generated by this module.

## Language requirements

**Primary implementation:**

- Python or Java.

**Comparative implementation:**

- C++20/23 or C#.

**Additional comparison:**

- TypeScript, Go or Rust.

You do not need to duplicate the entire application in every language.

Instead, implement selected components and compare their testing and debugging approaches.

## Acceptance criteria

The project is complete when:

- All defined unit tests pass.
- Integration tests validate real component boundaries.
- Database operations behave correctly.
- API contracts are verified.
- Duplicate event delivery is handled safely.
- Known defects have regression tests.
- Static analysis is executed.
- Sensitive information is excluded from logs.
- CI automatically executes the required checks.
- Technical documentation explains the testing architecture.

---

# 🧠 26. Advanced Engineering Challenge

## Challenge ID: `STAGE-VIII-M44-C01`

### DHritii Companion OS — Integration Reliability and Diagnostics Framework

Design a comprehensive integration-testing and diagnostic strategy for a modular AI operating system.

The architecture may contain:

```text
               DHritii Companion OS
                         |
        +----------------+----------------+
        |                |                |
        v                v                v
    AI MODEL          MEMORY          RETRIEVAL
    SERVICE           SERVICE         SERVICE
        |                |                |
        +----------------+----------------+
                         |
                         v
                  ORCHESTRATION
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
       STORAGE        AUTHENTICATION   TOOLS
          |              |              |
          +--------------+--------------+
                         |
                         v
                  USER INTERFACE
```

## Investigation scenarios

1. AI response generation succeeds, but conversation history is not saved.
2. Memory retrieval returns incorrect results.
3. A tool execution event is processed twice.
4. Authentication succeeds, but a downstream service rejects the identity.
5. A database migration causes an older component to fail.
6. An external AI provider becomes unavailable.
7. A background task crashes without reporting a useful error.
8. Two services disagree about a request or response schema.

## Required engineering capabilities

- Cross-service integration tests.
- API contract tests.
- Database migration tests.
- Event deduplication tests.
- Authentication and authorisation tests.
- Fault injection.
- Structured logging.
- Correlation IDs.
- Distributed tracing.
- Static analysis.
- Dependency vulnerability scanning.
- Automated regression testing.
- CI quality gates.

## Required deliverables

```text
DHritii-Integration-Reliability/
│
├── README.md
├── SYSTEM_INTEGRATION_MAP.md
├── SERVICE_CONTRACTS.md
├── TEST_ARCHITECTURE.md
├── DATABASE_COMPATIBILITY.md
├── EVENT_RELIABILITY.md
├── FAULT_INJECTION_PLAN.md
├── DEBUGGING_PLAYBOOK.md
├── OBSERVABILITY_DESIGN.md
├── STATIC_ANALYSIS_POLICY.md
├── SECURITY_DIAGNOSTICS.md
├── ROOT_CAUSE_REPORTS/
├── CI_QUALITY_POLICY.md
└── FINAL_ENGINEERING_REVIEW.md
```

The challenge is to design and validate a reliable testing architecture, not merely create a collection of passing tests.

---

# 📊 27. Technical Assessment

Evaluate your understanding through the following sections.

## T1 — Conceptual Understanding

Explain:

1. What is integration testing?
2. How is it different from unit testing?
3. What is the testing pyramid?
4. What is contract testing?
5. What is idempotency?
6. What is static analysis?
7. What is dynamic analysis?
8. What is root cause analysis?

## T2 — Integration Engineering

Demonstrate:

- Database integration.
- API integration.
- Transaction validation.
- Event processing.
- External-service simulation.
- Contract compatibility.

## T3 — Debugging

Demonstrate:

- Reproducing a failure.
- Using breakpoints.
- Reading stack traces.
- Inspecting variables.
- Finding root causes.
- Verifying fixes.

## T4 — Diagnostics and Quality

Demonstrate:

- Static analysis.
- Runtime diagnostics.
- Structured logging.
- Correlation IDs.
- Regression testing.
- Security checks.

## T5 — Engineering Delivery

Deliver:

- Integration architecture.
- Test strategy.
- Defect reports.
- Root cause analysis.
- Test execution evidence.
- CI quality pipeline.

---

# 🧑‍💻 28. Professional Assessment

Your professional skills will be assessed separately from your technical knowledge.

| Assessment | Expected evidence |
|---|---|
| P1 — Investigation | Clear defect reproduction |
| P2 — Communication | Professional bug report |
| P3 — Analysis | Evidence-based root cause |
| P4 — Quality | Regression and integration tests |
| P5 — Collaboration | Useful pull request and review |
| P6 — Delivery | Working CI quality gates |

A good engineer does not merely say:

> "It works on my machine." 😭

A good engineer provides reproducible evidence that the solution works in the intended environment.

---

# 🏅 29. Module Mastery Tracker

Use the following progression.

| Level | Description | Evidence |
|---|---|---|
| L0 | Not Started | No practical work |
| L1 | Concepts Understood | Can explain testing and debugging |
| L2 | Implementation Completed | Can build integration tests |
| L3 | Independent Problem Solving | Can investigate unfamiliar failures |
| L4 | Advanced Engineering | Can design diagnostics and quality pipelines |
| L5 | Mastery Demonstrated | Can deliver a complete reliable testing framework |

Track these five dimensions independently:

- Conceptual mastery.
- Integration-testing mastery.
- Debugging mastery.
- Static-analysis mastery.
- Professional-engineering mastery.

Do not mark the module complete simply because you have read the document.

Mastery requires practical evidence.

---

# ✅ 30. Module Completion Criteria

Before proceeding to Module 45, you should be able to:

- [ ] Explain all four testing levels.
- [ ] Design database integration tests.
- [ ] Validate REST API interactions.
- [ ] Understand contract testing.
- [ ] Handle duplicate message delivery.
- [ ] Explain idempotency and retries.
- [ ] Use a debugger effectively.
- [ ] Read and analyse stack traces.
- [ ] Distinguish logs, metrics and traces.
- [ ] Run static analysis tools.
- [ ] Understand sanitizers and runtime diagnostics.
- [ ] Perform root cause analysis.
- [ ] Write regression tests.
- [ ] Configure CI quality gates.
- [ ] Complete assignment `STAGE-VIII-M44-A01`.
- [ ] Demonstrate the engineering challenge or an equivalent project.

---

# 📚 31. Recommended Official Learning Resources

Use official documentation to verify commands, supported features and version-specific behaviour.

### Testing and CI

- Python Testing — https://docs.pytest.org/
- GoogleTest — https://google.github.io/googletest/
- JUnit — https://junit.org/junit5/
- xUnit — https://xunit.net/
- Vitest — https://vitest.dev/
- Go Testing — https://pkg.go.dev/testing
- Rust Testing — https://doc.rust-lang.org/book/ch11-00-testing.html
- GitHub Actions — https://docs.github.com/actions

### Debugging and Diagnostics

- GDB — https://sourceware.org/gdb/documentation/
- LLDB — https://lldb.llvm.org/
- Python pdb — https://docs.python.org/3/library/pdb.html
- Chrome DevTools — https://developer.chrome.com/docs/devtools/
- Delve — https://github.com/go-delve/delve
- .NET Diagnostics — https://learn.microsoft.com/dotnet/core/diagnostics/

### Static Analysis

- clang-tidy — https://clang.llvm.org/extra/clang-tidy/
- Ruff — https://docs.astral.sh/ruff/
- mypy — https://mypy.readthedocs.io/
- SpotBugs — https://spotbugs.github.io/
- ESLint — https://eslint.org/
- Staticcheck — https://staticcheck.dev/
- Clippy — https://doc.rust-lang.org/clippy/

### Integration and Contracts

- Testcontainers — https://testcontainers.com/
- Pact — https://docs.pact.io/
- OpenTelemetry — https://opentelemetry.io/docs/

---

# 🧠 32. Final Mental Model

Let's summarise the entire module using one engineering model.

```text
                 SOFTWARE SYSTEM
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       COMPONENT A   COMPONENT B   COMPONENT C
          |             |             |
          +-------------+-------------+
                        |
                        v
                INTEGRATION TESTING
                        |
                        v
                SYSTEM OBSERVATION
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
         LOGS         METRICS        TRACES
          |             |             |
          +-------------+-------------+
                        |
                        v
                    DEBUGGING
                        |
                        v
                ROOT CAUSE ANALYSIS
                        |
                        v
                    CORRECTION
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       REGRESSION   STATIC ANALYSIS  SECURITY
         TESTS                        CHECKS
          |             |             |
          +-------------+-------------+
                        |
                        v
                   CI QUALITY GATE
                        |
                        v
                 RELIABLE SOFTWARE
```

## The six rules to remember

1. **Test the connections, not only the components.** 🔗
2. **Reproduce a failure before trying to fix it.** 🔍
3. **Find the root cause instead of hiding the symptom.** 🧠
4. **Use static and dynamic analysis together.** ⚙️
5. **Make every important fix prove itself through regression tests.** 🧪
6. **Automate quality checks so defects are caught before delivery.** 🚀

---

# 🎯 33. Module Status and Next Step

| Component | Status |
|---|---|
| Conceptual learning | Document delivered |
| Integration testing | Theory and practical labs defined |
| Debugging | Theory and practical labs defined |
| Static analysis | Tool ecosystem introduced |
| Root cause analysis | Workflow and exercises defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## 🔜 Next Module — Module 45

**Git, GitHub, Code Reviews and Collaborative Development**

We will move from testing and debugging individual changes to working like an actual engineering team. 👨‍💻

You will learn professional branching strategies, pull requests, merge conflicts, code reviews, contribution workflows, repository governance and open-source collaboration.

**Final thought:** Writing code makes you a programmer; being able to test, investigate, explain and safely improve it is what makes you a dependable software engineer. 🚀
