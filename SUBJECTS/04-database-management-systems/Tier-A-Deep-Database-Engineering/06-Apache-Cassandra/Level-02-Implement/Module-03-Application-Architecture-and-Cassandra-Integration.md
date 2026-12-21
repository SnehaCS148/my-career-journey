# 🚀 APACHE CASSANDRA
# LEVEL 02 — IMPLEMENT 🛠️
## MODULE 03 — APPLICATION ARCHITECTURE AND CASSANDRA INTEGRATION

> 🧠 From individual database queries to a complete, maintainable, production-oriented application architecture.

**Difficulty:** Beginner → Intermediate → Advanced  
**Primary focus:** Backend architecture, application design, Cassandra integration, API development, connection management, testing and reliability.  
**Database:** Apache Cassandra  
**Backend:** Python + FastAPI  
**Database Driver:** Cassandra Python Driver  
**Additional technologies:** Pydantic, Pytest, HTTPX, Docker, TypeScript.

---

# 🌟 00. WELCOME TO MODULE 03!

Imagine karo tum ek application bana rahe ho:

# StudentHub 🎓

Ek platform jahan students:

- Account create kar sakte hain.
- Apni profile manage kar sakte hain.
- Courses explore kar sakte hain.
- Courses mein enrol ho sakte hain.
- Learning activities track kar sakte hain.
- Notifications receive kar sakte hain.
- Apni learning history dekh sakte hain.

Ab imagine karo ki tumne Cassandra mein tables bana li hain aur CQL queries bhi likh li hain.

Lekin ek problem hai...

**Frontend ko Cassandra se directly connect karna chahiye kya?**

Nahi! 😭

Frontend aur database ke beech ek backend layer honi chahiye.

```text
       👨‍🎓 STUDENT
             |
             v
       🌐 FRONTEND
             |
             | HTTP REQUEST
             v
       ⚙️ BACKEND API
             |
             v
       🧠 BUSINESS LOGIC
             |
             v
       🗂️ DATABASE ACCESS
             |
             v
       🗄️ CASSANDRA
```

Yahi application architecture ka starting point hai.

## 🎯 Module mission

By the end of this module, you should be able to:

1. Understand backend application architecture.
2. Understand layered architecture.
3. Implement separation of concerns.
4. Understand repository and service patterns.
5. Integrate Cassandra with FastAPI.
6. Manage Cassandra connections and sessions.
7. Use prepared statements in backend applications.
8. Design REST APIs around Cassandra access patterns.
9. Implement CRUD operations.
10. Handle validation and exceptions.
11. Understand consistency and timeout behaviour.
12. Implement safe retry strategies.
13. Manage configuration and secrets.
14. Write unit and integration tests.
15. Monitor application and database health.
16. Containerise the application.
17. Build a complete Cassandra-backed backend.

---

# 🧭 01. COMPLETE MODULE LEARNING MAP

```text
                 MODULE 03
        APPLICATION ARCHITECTURE
             AND CASSANDRA
               INTEGRATION
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
  ARCHITECTURE     FASTAPI        DATABASE
       |              |          CONNECTION
       v              v              |
  Layered Design   REST APIs         v
  Service Layer    Validation     Session
  Repository       Endpoints      Lifecycle
       |              |              |
       +--------------+--------------+
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       QUERIES      SECURITY     TESTING
          |           |           |
          v           v           v
       Prepared     Secrets     Unit Tests
       Statements   Auth        Integration
       CRUD         Validation  Tests
          |           |           |
          +-----------+-----------+
                      |
                      v
                 RELIABILITY
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
        Retry       Timeout    Monitoring
          |           |           |
          +-----------+-----------+
                      |
                      v
               FINAL PROJECT
                      |
                      v
              STUDENTHUB API
```

## Chapter roadmap

| Chapter | Topic |
|---|---|
| 01 | Understanding Application Architecture |
| 02 | Client-Server Architecture |
| 03 | Layered Architecture and Separation of Concerns |
| 04 | Repository Pattern |
| 05 | Service Layer and Business Logic |
| 06 | Dependency Injection |
| 07 | Introduction to FastAPI |
| 08 | REST API Fundamentals |
| 09 | Integrating Cassandra with Python |
| 10 | Cassandra Connection and Session Management |
| 11 | Application Lifecycle Management |
| 12 | Prepared Statements in Backend Applications |
| 13 | CRUD API Development |
| 14 | Pydantic and Data Validation |
| 15 | Error Handling and Exception Architecture |
| 16 | Consistency, Timeouts and Retry Engineering |
| 17 | Configuration and Environment Management |
| 18 | Authentication and Database Security |
| 19 | Unit Testing and Integration Testing |
| 20 | Logging, Monitoring and Health Checks |
| 21 | Docker and Deployment Architecture |
| 22 | Production-Oriented Application Design |
| 23 | Industry Engineering Challenges |
| 24 | Final Project — StudentHub Cassandra Backend |

---

# 🧩 CHAPTER 01 — UNDERSTANDING APPLICATION ARCHITECTURE

## 1.1 What is application architecture?

Imagine tum ek house build kar rahe ho.

Kya tum randomly bricks, wires, doors aur windows rakh doge?

Of course not! 😂

Ek house ka structure hota hai:

```text
             🏠 HOUSE
                |
       +--------+--------+
       |        |        |
       v        v        v
   FOUNDATION  WALLS    ROOF
       |        |        |
       +--------+--------+
                |
                v
          COMPLETE HOUSE
```

Similarly, software applications have a structure.

Application architecture defines:

- Application ke components kya hain.
- Components ek dusre se kaise communicate karte hain.
- Responsibilities kaise divide hoti hain.
- Data kaise flow karta hai.
- Errors kaise handle hote hain.
- System ko kaise test aur maintain kiya jayega.

## 1.2 Why does architecture matter?

Suppose tumne ek backend banaya.

Initially:

```text
main.py
```

Aur usi file mein:

- API endpoints.
- Database connections.
- SQL/CQL queries.
- Authentication.
- Validation.
- Business logic.
- Logging.

Sab kuch ek jagah. 😭

Initially application work kar sakti hai.

But jaise-jaise project grows:

- Code difficult to understand hota hai.
- Bugs locate karna difficult hota hai.
- Testing complicated hoti hai.
- Changes ek dusre ko affect karte hain.
- Multiple developers ke liye collaboration difficult hota hai.

Is problem ko solve karne ke liye architecture use hoti hai.

## 1.3 Architecture vs implementation

| Architecture | Implementation |
|---|---|
| Defines system structure | Builds actual components |
| Defines responsibilities | Writes code |
| Defines communication | Implements APIs |
| Defines boundaries | Implements database queries |
| Defines design decisions | Executes those decisions |

Example:

Architecture decision:

> Database queries repository layer mein rahengi.

Implementation:

```python
class StudentRepository:
    def find_by_id(self, student_id):
        ...
```

## 1.4 Important architecture principles

### Separation of Concerns

Har component ki clearly defined responsibility honi chahiye.

### Single Responsibility Principle

Ek class ya module ka ek focused reason to change hona chahiye.

### Dependency Inversion

High-level business logic ko directly low-level implementation details par depend nahi karna chahiye.

### Maintainability

Application ko future mein modify karna reasonably easy hona chahiye.

### Testability

Components ko independently test kiya ja sake.

### Scalability

Architecture future workload growth ko accommodate kar sake.

---

# 🧩 CHAPTER 02 — CLIENT-SERVER ARCHITECTURE

## 2.1 What is a client?

Client woh component hota hai jo server se service request karta hai.

Examples:

- Browser.
- Android application.
- Desktop application.
- Another backend service.

## 2.2 What is a server?

Server requests receive karta hai, processing karta hai aur response return karta hai.

StudentHub example:

```text
             CLIENT
          React Frontend
                |
                |
             REQUEST
                |
                v
             SERVER
           FastAPI API
                |
                |
           PROCESSING
                |
                v
             DATABASE
            Cassandra
```

## 2.3 Request-response cycle

Suppose student profile dekhna chahta hai.

Frontend request:

```http
GET /students/11111111-1111-1111-1111-111111111111
```

Backend:

1. Request receive karta hai.
2. Student ID validate karta hai.
3. Service layer call karta hai.
4. Repository Cassandra query execute karta hai.
5. Result receive hota hai.
6. Response format hota hai.
7. Frontend ko return hota hai.

```text
FRONTEND
   |
   | GET /students/{id}
   v
FASTAPI
   |
   v
VALIDATION
   |
   v
SERVICE
   |
   v
REPOSITORY
   |
   v
CASSANDRA
   |
   v
RESULT
   |
   v
JSON RESPONSE
```

## 2.4 What is an API?

API stands for Application Programming Interface.

An API defines how two software components communicate.

For example:

```http
GET /students/{student_id}
POST /students
PUT /students/{student_id}
DELETE /students/{student_id}
```

These endpoints represent operations available to the client.

## 2.5 HTTP methods

| Method | Purpose | Example |
|---|---|---|
| GET | Retrieve information | Get student |
| POST | Create a resource or initiate an operation | Register student |
| PUT | Replace or update a resource representation | Update profile |
| PATCH | Partially update a resource | Change name |
| DELETE | Remove a resource | Delete profile |

Important: HTTP method semantics should be reflected correctly in application behaviour. A `GET` request should not unexpectedly modify data.

---

# 🧩 CHAPTER 03 — LAYERED ARCHITECTURE

This is one of the most important chapters in this module.

## 3.1 What is layered architecture?

Layered architecture divides an application into logical layers.

Each layer performs a particular responsibility.

Imagine a restaurant.

```text
             CUSTOMER
                |
                v
             WAITER
                |
                v
              CHEF
                |
                v
             KITCHEN
```

Customer kitchen mein directly cooking nahi karta.

Waiter order receive karta hai.

Chef food prepare karta hai.

Kitchen ingredients aur equipment provide karta hai.

Software architecture mein bhi similar separation hota hai.

## 3.2 Backend layered architecture

```text
            🌐 API LAYER
                 |
                 v
          🧠 SERVICE LAYER
                 |
                 v
        🗂️ REPOSITORY LAYER
                 |
                 v
         🔌 DATABASE DRIVER
                 |
                 v
            🗄️ CASSANDRA
```

### Layer 1 — API Layer

Responsibilities:

- HTTP requests receive karna.
- Request validation trigger karna.
- Service call karna.
- HTTP response return karna.

### Layer 2 — Service Layer

Responsibilities:

- Business logic.
- Application rules.
- Multiple repositories coordinate karna.
- Business-level error decisions.

### Layer 3 — Repository Layer

Responsibilities:

- Database queries.
- Data retrieval.
- Data insertion.
- Data updates.
- Data deletion.
- Database result mapping.

### Layer 4 — Database Infrastructure

Responsibilities:

- Cassandra connection.
- Session management.
- Driver configuration.
- Prepared statements.
- Database lifecycle.

## 3.3 Why not place everything inside API routes?

Bad architecture:

```python
@app.get("/students/{student_id}")
def get_student(student_id):

    # Validate request
    # Connect to Cassandra
    # Prepare query
    # Execute query
    # Apply business rules
    # Format response
    # Handle database exceptions

    ...
```

This endpoint is doing too many things.

Better architecture:

```python
@app.get("/students/{student_id}")
def get_student(student_id):

    return student_service.get_student(
        student_id
    )
```

The endpoint delegates work to the service.

## 3.4 Layer communication

Recommended dependency direction:

```text
API
 |
 v
SERVICE
 |
 v
REPOSITORY INTERFACE
 |
 v
CASSANDRA IMPLEMENTATION
```

The service should ideally depend on an abstraction rather than being tightly coupled to a specific database driver.

For a small application, direct repository injection is acceptable. For larger systems, interfaces and dependency inversion make database implementations easier to replace or mock.

---

# 🧩 CHAPTER 04 — REPOSITORY PATTERN

## 4.1 What is the repository pattern?

A repository acts as a boundary between application logic and data storage.

Think of it as a librarian.

You ask:

"Find this book."

The librarian knows where and how to find it.

You do not need to understand the complete library storage system.

Similarly:

```text
SERVICE
   |
   | find_student()
   v
REPOSITORY
   |
   | Execute CQL
   v
CASSANDRA
```

## 4.2 Why use repositories?

Without repositories:

- Queries spread across the application.
- Database logic becomes difficult to maintain.
- Testing becomes complicated.
- Changing query implementation becomes expensive.

With repositories:

- Database access is centralised.
- Queries are easier to inspect.
- Prepared statements can be reused.
- Database logic can be tested independently.

## 4.3 Repository example

```python
class StudentRepository:

    def __init__(self, session):
        self.session = session

        self.find_query = session.prepare("""
            SELECT student_id, name, email
            FROM students_by_id
            WHERE student_id = ?
        """)

    def find_by_id(self, student_id):

        result = self.session.execute(
            self.find_query,
            [student_id]
        )

        return result.one()
```

## 4.4 Repository responsibilities

A repository should answer questions such as:

- How do we retrieve a student?
- How do we insert a student?
- How do we update a student's name?
- How do we retrieve courses?
- How do we retrieve recent activity?

It should not contain unrelated HTTP response handling.

For example, repository code should not normally return:

```python
HTTPException(
    status_code=404,
    detail="Student not found"
)
```

That is an HTTP/API concern.

The repository should communicate the database result or raise a database-related exception.

## 4.5 Cassandra-specific repository design

Remember Module 02?

Cassandra is query-first.

Therefore, repository methods should represent actual access patterns.

Example:

```python
class ActivityRepository:

    def get_by_student_and_month(
        self,
        student_id,
        activity_month
    ):
        ...

    def get_recent_by_student(
        self,
        student_id,
        activity_month
    ):
        ...
```

Avoid designing generic methods that pretend Cassandra supports arbitrary relational queries.

---

# 🧩 CHAPTER 05 — SERVICE LAYER AND BUSINESS LOGIC

## 5.1 What is business logic?

Business logic means the rules that define how your application should behave.

Example:

A student cannot enrol in the same course twice.

This is a business rule.

Another example:

Only an authenticated student can access their private activity history.

This is also a business rule.

## 5.2 API vs service vs repository

Consider a student registration request.

```text
API LAYER
   |
   | Receives request
   v
SERVICE LAYER
   |
   | Applies business rules
   v
REPOSITORY
   |
   | Executes CQL
   v
CASSANDRA
```

### API

Receives and validates HTTP input.

### Service

Checks business rules and coordinates operations.

### Repository

Executes database operations.

## 5.3 Service example

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository

    def get_student(self, student_id):

        student = self.repository.find_by_id(
            student_id
        )

        if student is None:
            raise StudentNotFoundError(
                "Student does not exist"
            )

        return student
```

## 5.4 Why separate service and repository?

Imagine tomorrow the application needs a new rule:

> A student profile should only be visible if the requester has permission.

You can implement that rule in the service layer without rewriting the underlying CQL query.

This is maintainability.

## 5.5 Multi-repository coordination

Suppose course enrolment requires:

1. Updating the student's course list.
2. Updating the course's enrolled-student view.

The service may coordinate both repository operations.

But remember:

Cassandra does not automatically provide a general multi-table transaction for arbitrary operations.

You must design for partial failures and consistency between denormalised tables.

Possible strategies include:

- Idempotent operations.
- Retryable workflows.
- Event-driven updates.
- Reconciliation jobs.
- Outbox patterns where appropriate.
- Explicit operation status tracking.

Do not assume two repository calls become atomic simply because they are inside one service method.

---

# 🧩 CHAPTER 06 — DEPENDENCY INJECTION

## 6.1 What is dependency injection?

Imagine a mobile phone.

You do not manufacture a charger every time you want to charge the phone.

You provide a charger to the phone.

Software components also depend on other components.

Dependency injection means providing those dependencies from outside rather than constructing everything internally.

## 6.2 Without dependency injection

```python
class StudentService:

    def __init__(self):
        self.repository = StudentRepository(
            create_cassandra_session()
        )
```

Problems:

- Service creates database resources itself.
- Testing becomes harder.
- Multiple services may create unnecessary sessions.
- Resource lifecycle becomes unclear.

## 6.3 With dependency injection

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository
```

Now the repository is provided externally.

```text
          APPLICATION
               |
               v
        CREATE REPOSITORY
               |
               v
         CREATE SERVICE
               |
               v
        INJECT INTO API
```

## 6.4 FastAPI dependency system

FastAPI provides `Depends()`.

Example:

```python
from fastapi import Depends

def get_student_service():
    return student_service


@app.get("/students/{student_id}")
def read_student(
    student_id: UUID,
    service=Depends(get_student_service)
):
    return service.get_student(student_id)
```

In a complete application, the dependency should retrieve the service from the application's managed state or a dependency container.

Do not create a new Cassandra cluster/session for every HTTP request.

## 6.5 Dependency injection benefits

- Better testability.
- Reduced coupling.
- Clear resource ownership.
- Easier configuration.
- Easier replacement of implementations.
- More predictable application lifecycle.

---

# 🧩 CHAPTER 07 — INTRODUCTION TO FASTAPI

## 7.1 What is FastAPI?

FastAPI is a Python framework used to build APIs.

It provides:

- HTTP routing.
- Request validation.
- Response validation.
- Automatic API documentation.
- Dependency injection.
- Async endpoint support.
- Type-hint-based development.

## 7.2 Install FastAPI

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install packages:

```bash
pip install fastapi uvicorn cassandra-driver pydantic
```

Testing packages:

```bash
pip install pytest httpx
```

## 7.3 First application

Create:

`app/main.py`

```python
from fastapi import FastAPI

app = FastAPI(
    title="StudentHub API",
    version="1.0.0"
)


@app.get("/")
def root():
    return {
        "message": "Welcome to StudentHub"
    }
```

Run:

```bash
uvicorn app.main:app --reload
```

## 7.4 Automatic documentation

FastAPI normally provides:

```text
/docs
```

for interactive Swagger documentation.

And:

```text
/redoc
```

for ReDoc documentation.

These help developers inspect and test API endpoints.

## 7.5 First endpoint

```python
@app.get("/health")
def health():
    return {
        "status": "healthy"
    }
```

Request:

```http
GET /health
```

Response:

```json
{
  "status": "healthy"
}
```

This is an application health response, not proof that Cassandra is reachable.

We will distinguish health checks later.

---

# 🧩 CHAPTER 08 — REST API FUNDAMENTALS

## 8.1 What is REST?

REST stands for Representational State Transfer.

It is an architectural style for designing networked applications.

REST APIs commonly expose resources through HTTP.

Example resource:

```text
students
```

Possible endpoints:

```http
GET    /students
GET    /students/{id}
POST   /students
PATCH  /students/{id}
DELETE /students/{id}
```

## 8.2 Resource-oriented thinking

Instead of thinking:

```text
/getStudent
/createStudent
/deleteStudent
```

Think in terms of resources:

```text
/students
/students/{student_id}
```

Then HTTP methods describe the operation.

## 8.3 HTTP status codes

| Status | Meaning |
|---|---|
| 200 | Successful request |
| 201 | Resource created |
| 202 | Request accepted for processing |
| 204 | Successful request with no response body |
| 400 | Bad request |
| 401 | Authentication required or invalid |
| 403 | Permission denied |
| 404 | Resource not found |
| 409 | Conflict |
| 422 | Validation error |
| 429 | Too many requests |
| 500 | Internal server error |
| 503 | Service unavailable |
| 504 | Gateway timeout |

## 8.4 Example API contract

Request:

```http
POST /students
Content-Type: application/json
```

Body:

```json
{
  "name": "Aman",
  "email": "aman@example.com",
  "course": "CSE"
}
```

Response:

```http
201 Created
```

```json
{
  "student_id": "11111111-1111-1111-1111-111111111111",
  "name": "Aman",
  "email": "aman@example.com",
  "course": "CSE"
}
```

The API contract defines what clients send and what the server returns.

---

# 🧩 CHAPTER 09 — INTEGRATING CASSANDRA WITH PYTHON

Now the real database integration begins. 🔥

## 9.1 What is a database driver?

A database driver is a software library that allows an application to communicate with a database.

Your Python application cannot directly understand Cassandra's internal network protocol just by importing Python.

The driver handles communication.

```text
        PYTHON APPLICATION
                 |
                 v
          CASSANDRA DRIVER
                 |
                 v
          NATIVE PROTOCOL
                 |
                 v
             CASSANDRA
```

## 9.2 Install the driver

```bash
pip install cassandra-driver
```

The Python driver provides:

- Cluster configuration.
- Session management.
- Query execution.
- Prepared statements.
- Connection pooling.
- Load balancing.
- Consistency configuration.
- Error handling.

## 9.3 Create a cluster connection

```python
from cassandra.cluster import Cluster

cluster = Cluster(
    contact_points=["127.0.0.1"],
    port=9042
)

session = cluster.connect()
```

Here:

`Cluster` represents the driver-side cluster configuration and connection manager.

`session` is the object used to execute CQL.

Important:

The Python driver cluster object is not the same thing as a Cassandra server-side cluster.

## 9.4 Connect to a keyspace

```python
session = cluster.connect("studenthub")
```

Alternatively:

```python
session = cluster.connect()

session.set_keyspace("studenthub")
```

The first approach is usually clearer when the application uses one primary keyspace.

## 9.5 Test the connection

```python
result = session.execute("""
    SELECT release_version
    FROM system.local
""")

row = result.one()

print(row.release_version)
```

This verifies that the driver can execute a query against the connected cluster.

For production systems, use a carefully designed readiness check rather than querying system tables on every incoming HTTP request.

## 9.6 Important connection configuration

Real deployments may require:

- Multiple contact points.
- Authentication.
- TLS.
- Load-balancing configuration.
- Local data-centre configuration.
- Timeouts.
- Appropriate connection pooling.
- DNS or service discovery.

Example:

```python
from cassandra.cluster import Cluster
from cassandra.auth import PlainTextAuthProvider

auth = PlainTextAuthProvider(
    username="app_user",
    password="secure-password"
)

cluster = Cluster(
    contact_points=[
        "127.0.0.1"
    ],
    port=9042,
    auth_provider=auth
)
```

Never hardcode production credentials in source code.

---

# 🧩 CHAPTER 10 — CASSANDRA CONNECTION AND SESSION MANAGEMENT

This chapter is extremely important.

## 10.1 What is a session?

A session is the driver object through which application queries are executed.

Example:

```python
session.execute(
    "SELECT * FROM students_by_id"
)
```

The session uses the driver's managed connections to communicate with Cassandra.

## 10.2 Should we create a session for every request?

No.

Bad approach:

```python
@app.get("/students")
def get_students():

    cluster = Cluster(["127.0.0.1"])
    session = cluster.connect("studenthub")

    result = session.execute(
        "SELECT * FROM students_by_id"
    )

    return list(result)
```

Imagine 1,000 users send requests.

You may create unnecessary cluster and session resources repeatedly.

This increases:

- Connection overhead.
- Resource consumption.
- Latency.
- Lifecycle complexity.

## 10.3 Better approach

Create the cluster and session during application startup.

Reuse them while the application is running.

Close them during application shutdown.

```text
         APPLICATION START
                 |
                 v
          CREATE CLUSTER
                 |
                 v
          CREATE SESSION
                 |
                 v
           HANDLE REQUESTS
                 |
                 v
          REUSE CONNECTIONS
                 |
                 v
         APPLICATION SHUTDOWN
                 |
                 v
          CLOSE RESOURCES
```

## 10.4 Session lifecycle

A session should generally be shared by application components that use the same driver configuration.

The driver manages connections internally.

Do not confuse:

- One application session.
- Individual network connections.
- Individual HTTP requests.

They are different things.

## 10.5 Connection pooling

Connection pooling means reusing established network connections rather than creating a fresh connection for every operation.

Conceptually:

```text
            APPLICATION
                 |
                 v
              SESSION
                 |
       +---------+---------+
       |         |         |
       v         v         v
   CONNECTION CONNECTION CONNECTION
       |         |         |
       +---------+---------+
                 |
                 v
             CASSANDRA
```

The exact pool behaviour depends on driver configuration and cluster topology.

Avoid manually creating enormous numbers of connections.

## 10.6 Shutdown

```python
session.shutdown()
cluster.shutdown()
```

The session should be closed before the cluster object is shut down.

---

# 🧩 CHAPTER 11 — APPLICATION LIFECYCLE MANAGEMENT

FastAPI provides a lifespan mechanism for managing startup and shutdown resources.

We will use it to initialise Cassandra.

## 11.1 Why lifespan matters

Application resources have a lifecycle:

- Create.
- Use.
- Release.

Examples:

- Cassandra connections.
- Database sessions.
- HTTP clients.
- Background workers.
- Cache clients.

These should not be created randomly inside individual endpoint functions.

## 11.2 Application lifespan example

```python
from contextlib import asynccontextmanager

from fastapi import FastAPI

from cassandra.cluster import Cluster


@asynccontextmanager
async def lifespan(app: FastAPI):

    cluster = Cluster(
        contact_points=["127.0.0.1"],
        port=9042
    )

    session = cluster.connect("studenthub")

    app.state.cassandra_cluster = cluster
    app.state.cassandra_session = session

    try:
        yield

    finally:
        session.shutdown()
        cluster.shutdown()


app = FastAPI(
    title="StudentHub API",
    lifespan=lifespan
)
```

## 11.3 Important async detail

The Cassandra Python driver's traditional `session.execute()` is synchronous.

Calling it directly inside an `async def` endpoint can block the event loop.

That is dangerous for application responsiveness.

There are two broad approaches:

**Approach A — Use a synchronous endpoint**

FastAPI runs normal synchronous endpoints in a thread pool.

**Approach B — Offload blocking driver calls**

Use a thread pool from an asynchronous endpoint.

Example:

```python
from starlette.concurrency import run_in_threadpool


@app.get("/students/{student_id}")
async def get_student(student_id: str):

    result = await run_in_threadpool(
        student_service.get_student,
        student_id
    )

    return result
```

Another option is using a compatible asynchronous Cassandra client/driver when its maturity and capabilities meet the application's requirements.

Do not assume that declaring a FastAPI route with `async def` automatically makes synchronous database operations asynchronous.

## 11.4 Multiple application workers

Suppose your application runs four worker processes.

Each worker may create its own driver cluster/session resources.

```text
             API SERVER
                 |
       +---------+---------+
       |         |         |
       v         v         v
    WORKER 1  WORKER 2  WORKER 3
       |         |         |
       v         v         v
    SESSION    SESSION   SESSION
       |         |         |
       +---------+---------+
                 |
                 v
              CASSANDRA
```

This is expected in many process-based deployments.

However, calculate total connections across all workers and replicas.

Do not accidentally overload Cassandra with excessive application-side connection pools.

---

# 🧩 CHAPTER 12 — PREPARED STATEMENTS IN BACKEND APPLICATIONS

Module 02 mein prepared statements seekhe the.

Ab unhe proper application architecture mein implement karenge.

## 12.1 Why prepare statements once?

Bad:

```python
def find_student(student_id):

    query = session.prepare("""
        SELECT *
        FROM students_by_id
        WHERE student_id = ?
    """)

    return session.execute(
        query,
        [student_id]
    )
```

Every call prepares the statement again.

Better:

```python
class StudentRepository:

    def __init__(self, session):

        self.session = session

        self.find_query = session.prepare("""
            SELECT student_id, name, email
            FROM students_by_id
            WHERE student_id = ?
        """)

    def find_by_id(self, student_id):

        return self.session.execute(
            self.find_query,
            [student_id]
        ).one()
```

The query is prepared once when the repository is initialised.

## 12.2 Prepared statement benefits

- Reusable query definitions.
- Parameter binding.
- Less repeated query preparation.
- Driver-level prepared statement caching.
- Better separation of query structure and values.

## 12.3 Avoid unbounded query variations

Do not generate hundreds of slightly different query strings unnecessarily.

Prepared statements work best when query structure is stable and values are supplied through bind markers.

## 12.4 Query idempotence

Idempotence means that repeating an operation has the same intended effect as performing it once.

This matters when designing retries.

For example, setting a student's course field to a fixed value is generally idempotent.

But incrementing a counter is not naturally idempotent.

If a timeout occurs, the application may not know whether the operation was applied.

Blindly retrying a non-idempotent operation can produce duplicate effects.

---

# 🧩 CHAPTER 13 — CRUD API DEVELOPMENT

Now we will build real API endpoints.

CRUD means:

```text
C — CREATE
R — READ
U — UPDATE
D — DELETE
```

## 13.1 Database schema

Create a keyspace:

```sql
CREATE KEYSPACE IF NOT EXISTS studenthub
WITH replication = {
    'class': 'SimpleStrategy',
    'replication_factor': 1
};
```

This is suitable for a local single-node development example.

For production multi-DC systems, use an appropriate `NetworkTopologyStrategy` configuration.

Create table:

```sql
CREATE TABLE IF NOT EXISTS students_by_id (
    student_id UUID PRIMARY KEY,
    name TEXT,
    email TEXT,
    course TEXT,
    created_at TIMESTAMP
);
```

## 13.2 Create student repository

```python
from uuid import UUID, uuid4
from datetime import datetime, timezone


class StudentRepository:

    def __init__(self, session):

        self.session = session

        self.insert_query = session.prepare("""
            INSERT INTO students_by_id (
                student_id,
                name,
                email,
                course,
                created_at
            )
            VALUES (?, ?, ?, ?, ?)
        """)

        self.find_query = session.prepare("""
            SELECT
                student_id,
                name,
                email,
                course,
                created_at
            FROM students_by_id
            WHERE student_id = ?
        """)

        self.update_query = session.prepare("""
            UPDATE students_by_id
            SET name = ?, email = ?, course = ?
            WHERE student_id = ?
        """)

        self.delete_query = session.prepare("""
            DELETE FROM students_by_id
            WHERE student_id = ?
        """)

    def create(
        self,
        name,
        email,
        course
    ):

        student_id = uuid4()

        created_at = datetime.now(timezone.utc)

        self.session.execute(
            self.insert_query,
            [
                student_id,
                name,
                email,
                course,
                created_at
            ]
        )

        return self.find_by_id(student_id)

    def find_by_id(self, student_id):

        result = self.session.execute(
            self.find_query,
            [student_id]
        )

        return result.one()

    def update(
        self,
        student_id,
        name,
        email,
        course
    ):

        self.session.execute(
            self.update_query,
            [
                name,
                email,
                course,
                student_id
            ]
        )

        return self.find_by_id(student_id)

    def delete(self, student_id):

        self.session.execute(
            self.delete_query,
            [student_id]
        )
```

Important:

The example uses ordinary Cassandra writes.

The `update()` operation may create a row if the primary key does not already exist.

If the business rule requires that a student must already exist, enforce that requirement explicitly using a suitable conditional operation or application workflow.

## 13.3 Pydantic schemas

Create:

`app/schemas/student.py`

```python
from uuid import UUID

from pydantic import BaseModel, EmailStr


class StudentCreate(BaseModel):

    name: str

    email: EmailStr

    course: str


class StudentUpdate(BaseModel):

    name: str

    email: EmailStr

    course: str


class StudentResponse(BaseModel):

    student_id: UUID

    name: str

    email: str

    course: str
```

Install email validation support:

```bash
pip install "pydantic[email]"
```

## 13.4 Create student API

```python
from fastapi import APIRouter, Depends, status

router = APIRouter(
    prefix="/students",
    tags=["Students"]
)


@router.post(
    "",
    status_code=status.HTTP_201_CREATED
)
def create_student(
    payload: StudentCreate,
    service=Depends(get_student_service)
):

    return service.create_student(payload)
```

## 13.5 Read student API

```python
@router.get("/{student_id}")
def read_student(
    student_id: UUID,
    service=Depends(get_student_service)
):

    return service.get_student(student_id)
```

## 13.6 Update student API

```python
@router.put("/{student_id}")
def update_student(
    student_id: UUID,
    payload: StudentUpdate,
    service=Depends(get_student_service)
):

    return service.update_student(
        student_id,
        payload
    )
```

## 13.7 Delete student API

```python
@router.delete(
    "/{student_id}",
    status_code=204
)
def delete_student(
    student_id: UUID,
    service=Depends(get_student_service)
):

    service.delete_student(student_id)

    return None
```

## 13.8 Important production correction

The repository and endpoint examples demonstrate the architecture.

A production implementation must additionally handle:

- Missing records.
- Invalid input.
- Duplicate creation.
- Database timeouts.
- Authentication.
- Authorisation.
- Partial failures.
- Response serialisation.
- Retry safety.
- API contract consistency.

Do not assume a successful HTTP response automatically proves every database replica has received the mutation. Cassandra consistency levels determine the acknowledgement requirements.

---

# 🧩 CHAPTER 14 — PYDANTIC AND DATA VALIDATION

## 14.1 What is validation?

Validation means checking whether input data follows expected rules.

Suppose the API receives:

```json
{
  "name": 123,
  "email": "not-an-email",
  "course": ""
}
```

Should the application accept it?

No.

Validation protects application boundaries.

## 14.2 Why validate at the API boundary?

```text
       USER INPUT
            |
            v
        VALIDATION
            |
      +-----+-----+
      |           |
      v           v
    VALID       INVALID
      |           |
      v           v
  PROCESS      REJECT
```

## 14.3 Pydantic field constraints

```python
from pydantic import BaseModel, Field, EmailStr


class StudentCreate(BaseModel):

    name: str = Field(
        min_length=2,
        max_length=100
    )

    email: EmailStr

    course: str = Field(
        min_length=2,
        max_length=50
    )
```

## 14.4 UUID validation

FastAPI supports UUID path parameters.

```python
from uuid import UUID

@app.get("/students/{student_id}")
def read_student(student_id: UUID):
    ...
```

Invalid UUID input is rejected by FastAPI validation.

## 14.5 Validation is not authorisation

A valid student ID does not mean the requester is allowed to access that student.

Remember:

```text
VALIDATION
"Is the input correctly formed?"

AUTHENTICATION
"Who is making the request?"

AUTHORISATION
"What is this requester allowed to do?"
```

All three solve different problems.

---

# 🧩 CHAPTER 15 — ERROR HANDLING AND EXCEPTION ARCHITECTURE

## 15.1 What is an exception?

An exception represents an abnormal condition during program execution.

Examples:

- Database unavailable.
- Invalid input.
- Record missing.
- Authentication failure.
- Query timeout.

## 15.2 Why centralised error handling?

Imagine every endpoint returns a different error format.

Frontend developers will have a difficult time handling responses.

Instead, establish a consistent API error structure.

Example:

```json
{
  "error": {
    "code": "STUDENT_NOT_FOUND",
    "message": "Student does not exist"
  }
}
```

## 15.3 Define business exceptions

```python
class StudentNotFoundError(Exception):
    pass


class StudentAlreadyExistsError(Exception):
    pass


class DatabaseUnavailableError(Exception):
    pass
```

## 15.4 Service-level exception

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository

    def get_student(self, student_id):

        student = self.repository.find_by_id(
            student_id
        )

        if student is None:
            raise StudentNotFoundError()

        return student
```

## 15.5 FastAPI exception handler

```python
from fastapi import Request
from fastapi.responses import JSONResponse


@app.exception_handler(StudentNotFoundError)
async def student_not_found_handler(
    request: Request,
    exc: StudentNotFoundError
):

    return JSONResponse(
        status_code=404,
        content={
            "error": {
                "code": "STUDENT_NOT_FOUND",
                "message": "Student does not exist"
            }
        }
    )
```

## 15.6 Database exceptions

The Cassandra driver may raise different exception types.

Examples include:

- `NoHostAvailable`
- `OperationTimedOut`
- `ReadTimeout`
- `WriteTimeout`
- `Unavailable`
- `InvalidRequest`

Exact exception behaviour depends on the operation and driver version.

Never expose raw database error messages or internal infrastructure details to external API clients.

## 15.7 Error mapping

| Database/application condition | Possible HTTP response |
|---|---|
| Missing student | 404 |
| Invalid request | 422 |
| Duplicate resource | 409 |
| Database unavailable | 503 |
| Unexpected server error | 500 |
| Upstream timeout | 504, depending on API architecture |

The mapping must reflect the actual condition.

A database timeout does not automatically mean the write failed.

The operation may have been applied even though the acknowledgement did not reach the application.

---

# 🧩 CHAPTER 16 — CONSISTENCY, TIMEOUTS AND RETRY ENGINEERING

This chapter connects application architecture to Cassandra's distributed behaviour.

## 16.1 What is consistency level?

Cassandra stores replicated data across multiple nodes.

When an application performs a read or write, consistency level determines how many replica responses are required for the operation to succeed.

Examples:

- ONE
- TWO
- THREE
- QUORUM
- ALL
- LOCAL_ONE
- LOCAL_QUORUM
- EACH_QUORUM
- SERIAL
- LOCAL_SERIAL

Not every consistency level applies to every operation in the same way.

## 16.2 Application consistency configuration

Example:

```python
from cassandra import ConsistencyLevel

statement.consistency_level = (
    ConsistencyLevel.LOCAL_QUORUM
)
```

The selected consistency level must match the application's availability, latency and correctness requirements.

## 16.3 QUORUM example

For a replication factor of 3:

```text
RF = 3

QUORUM = floor(3 / 2) + 1

QUORUM = 2
```

Two replica acknowledgements are required for the relevant operation.

But remember:

Read/write consistency guarantees depend on the chosen consistency levels and replication scope.

Do not blindly use QUORUM everywhere.

## 16.4 What is a timeout?

A timeout means the application did not receive the required response within the allowed time.

It does not necessarily prove that the database did not execute the operation.

```text
APPLICATION
    |
    | WRITE REQUEST
    v
CASSANDRA
    |
    | WRITE MAY BE APPLIED
    |
    v
RESPONSE DELAYED
    |
    v
APPLICATION TIMEOUT
```

This is an important distributed-systems concept.

## 16.5 Why retries are dangerous

Imagine a payment or counter update.

The application sends a write.

It times out.

It retries.

If the first operation succeeded, the second may cause duplicate effects.

Therefore:

**Retries must be designed around operation semantics.**

## 16.6 Idempotent operations

An operation is idempotent if repeating it produces the same intended state.

Example:

```sql
UPDATE students_by_id
SET course = 'CSE'
WHERE student_id = ?;
```

Repeating the same assignment generally produces the same final cell value, assuming no conflicting concurrent writes.

But:

```sql
UPDATE counters
SET total = total + 1
WHERE counter_id = ?;
```

Repeating it increments the value again.

These are different retry scenarios.

## 16.7 Retry engineering

Before retrying, evaluate:

1. Is the operation idempotent?
2. Is the failure transient?
3. Is the request still within its deadline?
4. Has the driver already retried?
5. Could retrying increase overload?
6. Is the operation outcome uncertain?
7. Is there an idempotency key or operation identifier?

Avoid infinite retries.

Use bounded retry policies, backoff and jitter where appropriate.

## 16.8 Backoff example

Conceptually:

```text
ATTEMPT 1
    |
    v
WAIT 100 ms
    |
    v
ATTEMPT 2
    |
    v
WAIT 200 ms
    |
    v
ATTEMPT 3
    |
    v
WAIT 400 ms
    |
    v
STOP AFTER LIMIT
```

Random jitter helps prevent many clients from retrying simultaneously.

---

# 🧩 CHAPTER 17 — CONFIGURATION AND ENVIRONMENT MANAGEMENT

## 17.1 What is configuration?

Applications require environment-specific settings.

Examples:

- Cassandra contact points.
- Port.
- Keyspace.
- Username.
- Password.
- TLS configuration.
- API environment.
- Logging level.

## 17.2 Why not hardcode configuration?

Bad:

```python
cluster = Cluster(
    contact_points=["192.168.1.100"]
)
```

The development, staging and production environments may use different addresses.

Instead, use environment variables.

## 17.3 Example `.env`

```env
APP_NAME=StudentHub
APP_ENV=development

CASSANDRA_HOSTS=127.0.0.1
CASSANDRA_PORT=9042
CASSANDRA_KEYSPACE=studenthub

CASSANDRA_USERNAME=
CASSANDRA_PASSWORD=
```

Never commit real production secrets.

## 17.4 Configuration module

Install:

```bash
pip install pydantic-settings
```

Create:

`app/core/config.py`

```python
from pydantic_settings import BaseSettings


class Settings(BaseSettings):

    app_name: str = "StudentHub"

    app_env: str = "development"

    cassandra_hosts: str = "127.0.0.1"

    cassandra_port: int = 9042

    cassandra_keyspace: str = "studenthub"

    cassandra_username: str | None = None

    cassandra_password: str | None = None

    class Config:
        env_file = ".env"


settings = Settings()
```

## 17.5 Why separate environments?

```text
        APPLICATION CODE
                |
       +--------+--------+
       |        |        |
       v        v        v
     LOCAL   STAGING  PRODUCTION
       |        |        |
       v        v        v
    LOCAL    TEST      LIVE
    DB       DB        CLUSTER
```

The same application code can run with different configuration.

## 17.6 Secrets management

Sensitive values include:

- Passwords.
- API keys.
- Private keys.
- Database credentials.
- TLS certificates.

Production secrets should be supplied through an appropriate secrets manager or secure deployment environment.

Avoid:

- Committing `.env` files with credentials.
- Printing passwords in logs.
- Exposing credentials in error responses.
- Storing secrets in frontend code.

---

# 🧩 CHAPTER 18 — AUTHENTICATION AND DATABASE SECURITY

## 18.1 Authentication

Authentication answers:

**Who are you?**

Examples:

- Username/password.
- Access token.
- Session-based authentication.
- OAuth2-based flows.

## 18.2 Authorisation

Authorisation answers:

**What are you allowed to do?**

Example:

A student may read their own profile but should not automatically modify another student's profile.

## 18.3 Request security flow

```text
        HTTP REQUEST
              |
              v
       AUTHENTICATION
              |
              v
        IDENTIFY USER
              |
              v
       AUTHORISATION
              |
       +------+------+
       |             |
       v             v
     ALLOWED       DENIED
       |             |
       v             v
    SERVICE        403
       |
       v
    DATABASE
```

## 18.4 Cassandra authentication

Cassandra supports authentication and authorisation mechanisms.

Application users should not automatically receive unrestricted database permissions.

Use:

- Dedicated application database identity.
- Least-privilege permissions.
- Secure password storage.
- TLS where required.
- Network restrictions.
- Credential rotation.

## 18.5 Least privilege

Imagine your application only needs to read and write student records.

Should it receive permission to administer the entire cluster?

No.

Grant only the permissions needed for its responsibilities.

## 18.6 Never expose Cassandra directly to frontend

```text
BAD ARCHITECTURE

BROWSER
   |
   v
CASSANDRA
```

Problems:

- Database credentials exposed.
- Database access rules bypassed.
- No central business logic.
- Increased security risk.

Correct:

```text
BROWSER
   |
   v
BACKEND API
   |
   v
AUTHENTICATION
   |
   v
BUSINESS LOGIC
   |
   v
CASSANDRA
```

---

# 🧩 CHAPTER 19 — UNIT TESTING AND INTEGRATION TESTING

A backend that works once is not necessarily reliable.

We need automated tests.

## 19.1 What is testing?

Testing checks whether software behaves as expected.

Two important categories:

### Unit testing

Tests a small component independently.

Example:

Testing student service logic using a fake repository.

### Integration testing

Tests multiple components working together.

Example:

FastAPI endpoint + repository + real Cassandra instance.

## 19.2 Unit testing repository-independent service logic

Suppose:

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository

    def get_student(self, student_id):

        student = self.repository.find_by_id(
            student_id
        )

        if student is None:
            raise StudentNotFoundError()

        return student
```

Test using a fake repository:

```python
class FakeStudentRepository:

    def find_by_id(self, student_id):

        return {
            "student_id": student_id,
            "name": "Aman"
        }
```

Test:

```python
def test_get_student():

    repository = FakeStudentRepository()

    service = StudentService(repository)

    student = service.get_student("101")

    assert student["name"] == "Aman"
```

This test does not require Cassandra.

## 19.3 Test missing records

```python
class EmptyStudentRepository:

    def find_by_id(self, student_id):
        return None


def test_student_not_found():

    service = StudentService(
        EmptyStudentRepository()
    )

    try:
        service.get_student("101")

        assert False, "Expected exception"

    except StudentNotFoundError:
        assert True
```

In a real test suite, use `pytest.raises()`:

```python
import pytest


def test_student_not_found():

    service = StudentService(
        EmptyStudentRepository()
    )

    with pytest.raises(StudentNotFoundError):
        service.get_student("101")
```

## 19.4 Integration testing

Integration tests verify real component interactions.

Example architecture:

```text
       TEST CLIENT
            |
            v
        FASTAPI APP
            |
            v
       SERVICE LAYER
            |
            v
       REPOSITORY
            |
            v
       TEST CASSANDRA
```

Use a dedicated test keyspace or isolated Cassandra instance.

Never run destructive integration tests against production data.

## 19.5 HTTPX testing

```python
from fastapi.testclient import TestClient


def test_health_endpoint():

    with TestClient(app) as client:

        response = client.get("/health")

        assert response.status_code == 200

        assert response.json() == {
            "status": "healthy"
        }
```

## 19.6 Test categories

| Test | What it verifies |
|---|---|
| Unit test | Individual component |
| Integration test | Components working together |
| API test | HTTP contract |
| Contract test | API expectations |
| Load test | Behaviour under traffic |
| Resilience test | Behaviour during failures |
| Regression test | Existing behaviour remains correct |

## 19.7 Testing goals

Do not only test successful requests.

Test:

- Invalid UUID.
- Missing record.
- Database unavailable.
- Timeout.
- Duplicate registration.
- Permission denied.
- Malformed JSON.
- Partial update.
- Concurrent requests.

---

# 🧩 CHAPTER 20 — LOGGING, MONITORING AND HEALTH CHECKS

## 20.1 What is logging?

Logging means recording important application events.

Examples:

- Application started.
- Database connection established.
- Request received.
- Query failed.
- Authentication rejected.
- Application shutdown.

## 20.2 Why use structured logging?

Unstructured:

```text
Something went wrong
```

Structured:

```json
{
  "level": "ERROR",
  "event": "student_lookup_failed",
  "request_id": "req-123",
  "student_id": "11111111-1111-1111-1111-111111111111"
}
```

Structured logs are easier to search and analyse.

Avoid recording passwords, tokens or sensitive personal data.

## 20.3 Python logging

```python
import logging

logger = logging.getLogger(__name__)

logger.info(
    "Student lookup started"
)

logger.error(
    "Student lookup failed"
)
```

## 20.4 Health checks

Two important health-check concepts:

### Liveness

Is the application process alive?

### Readiness

Is the application ready to receive traffic?

Example:

```text
LIVENESS
    |
    v
Is application running?

READINESS
    |
    v
Can application currently
serve its required requests?
```

A simple application health endpoint:

```python
@app.get("/health/live")
def liveness():
    return {"status": "alive"}
```

A readiness endpoint should evaluate the resources and dependencies needed to serve requests.

For example, it may use a bounded database connectivity check.

Avoid making expensive database queries on every health probe.

## 20.5 Metrics

Important metrics:

- Request count.
- Request latency.
- Error rate.
- Database operation latency.
- Connection failures.
- Timeout count.
- Retry count.
- Cassandra availability.
- CPU and memory utilisation.

## 20.6 Distributed tracing

Imagine one API request passes through:

```text
FRONTEND
   |
   v
API
   |
   v
SERVICE
   |
   v
REPOSITORY
   |
   v
CASSANDRA
```

Tracing helps understand how long each stage takes.

A trace ID or request ID helps correlate logs across components.

---

# 🧩 CHAPTER 21 — DOCKER AND DEPLOYMENT ARCHITECTURE

## 21.1 What is Docker?

Docker allows applications and their dependencies to run in containers.

Think of a container as a packaged environment for running an application.

## 21.2 Why use Docker?

Without containerisation:

- Different developers may have different environments.
- Dependencies may differ.
- Setup may be difficult.
- Deployment can become inconsistent.

With Docker:

```text
       APPLICATION
            |
            v
       DEPENDENCIES
            |
            v
         CONTAINER
            |
            v
      CONSISTENT RUNTIME
```

## 21.3 Example Dockerfile

```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir \
    -r requirements.txt

COPY app ./app

EXPOSE 8000

CMD [
  "uvicorn",
  "app.main:app",
  "--host",
  "0.0.0.0",
  "--port",
  "8000"
]
```

## 21.4 Requirements file

```text
fastapi
uvicorn
cassandra-driver
pydantic
pydantic-settings
email-validator
```

For reproducible deployments, pin and regularly update tested dependency versions.

## 21.5 Docker Compose concept

A local development environment may contain:

```text
        DOCKER COMPOSE
              |
       +------+------+
       |             |
       v             v
    FASTAPI       CASSANDRA
       |             |
       +------+------+
              |
              v
         APPLICATION
```

Important:

One Cassandra container is sufficient for basic development and integration exercises.

It is not a distributed cluster and cannot demonstrate real replication resilience.

For multi-node experiments, configure a genuine Cassandra cluster with correct node discovery and topology.

## 21.6 Production deployment architecture

```text
              INTERNET
                  |
                  v
             LOAD BALANCER
                  |
          +-------+-------+
          |       |       |
          v       v       v
        API 1   API 2   API 3
          |       |       |
          +-------+-------+
                  |
                  v
            CASSANDRA
              CLUSTER
                  |
          +-------+-------+
          |       |       |
          v       v       v
        NODE 1  NODE 2  NODE 3
```

The actual deployment topology should consider:

- Failure domains.
- Data-centre topology.
- Replication.
- Application capacity.
- Network latency.
- Security.
- Monitoring.
- Backup and recovery.

---

# 🧩 CHAPTER 22 — PRODUCTION-ORIENTED APPLICATION DESIGN

A development application and a production application have different requirements.

Let's understand the differences.

## 22.1 Development vs production

| Area | Development | Production |
|---|---|---|
| Database | Local instance | Managed or production cluster |
| Credentials | Test credentials | Secure secrets |
| Logging | Basic logs | Structured centralised logs |
| Monitoring | Manual | Automated monitoring |
| Testing | Local tests | CI and integration tests |
| Deployment | Local command | Automated deployment |
| Security | Basic setup | Hardened configuration |
| Availability | Best effort | Defined SLOs |

## 22.2 Connection management

Production considerations:

- Reuse sessions.
- Configure contact points appropriately.
- Use correct local data-centre information.
- Monitor connection failures.
- Avoid excessive connections.
- Handle shutdown cleanly.

## 22.3 Request deadlines

A request should not wait forever.

Consider:

```text
HTTP REQUEST
     |
     v
API DEADLINE
     |
     v
DATABASE TIMEOUT
     |
     v
ERROR RESPONSE
```

Coordinate timeouts across:

- Frontend.
- Load balancer.
- API server.
- Database driver.
- Cassandra operation.

A database timeout longer than the API deadline may create wasted work and poor client experience.

## 22.4 Graceful shutdown

When a server stops:

1. Stop accepting new work.
2. Allow suitable in-flight requests to finish.
3. Release database resources.
4. Close connections.
5. Exit cleanly.

## 22.5 Scalability

There are two major approaches.

### Vertical scaling

Increase resources of one machine.

```text
SMALL SERVER
     |
     v
MORE CPU / RAM
     |
     v
LARGER SERVER
```

### Horizontal scaling

Add more application instances.

```text
      API 1
        |
      API 2
        |
      API 3
        |
      API 4
```

Stateless API instances are easier to scale horizontally.

Do not store important user session state only inside one API worker's memory if requests may reach another worker.

## 22.6 Application-level caching

Caching can reduce repeated database reads.

But cache design introduces additional questions:

- How long should values remain cached?
- How are updates invalidated?
- Can stale data be accepted?
- What happens when cache is unavailable?
- Is the cache key designed correctly?

Caching should be introduced based on measured workload, not simply because it sounds fast.

---

# 🧪 23. PRACTICAL LABS

Now actual hands-on work. 😎

## LAB 01 — Build First FastAPI Application

Tasks:

1. Create a Python virtual environment.
2. Install FastAPI.
3. Install Uvicorn.
4. Create `main.py`.
5. Create a health endpoint.
6. Run the server.
7. Open `/docs`.
8. Test endpoints.

Deliverable:

`fastapi-basics/`

## LAB 02 — Cassandra Driver Integration

Tasks:

1. Start local Cassandra.
2. Install Python driver.
3. Create a cluster object.
4. Connect to keyspace.
5. Execute a query.
6. Read a result.
7. Close resources correctly.

Deliverable:

`cassandra-connection-lab/`

## LAB 03 — Repository Pattern

Tasks:

1. Create StudentRepository.
2. Prepare SELECT query.
3. Prepare INSERT query.
4. Implement find-by-ID.
5. Implement create.
6. Implement update.
7. Implement delete.

Deliverable:

`repository-lab/`

## LAB 04 — Service Layer

Tasks:

1. Create StudentService.
2. Inject repository.
3. Implement business rules.
4. Create custom exceptions.
5. Test missing records.
6. Test valid operations.

Deliverable:

`service-layer-lab/`

## LAB 05 — Dependency Injection

Tasks:

1. Create database dependency.
2. Create repository dependency.
3. Create service dependency.
4. Inject service into API.
5. Test dependency overrides.

Deliverable:

`dependency-injection-lab/`

## LAB 06 — CRUD API

Tasks:

1. Create student.
2. Retrieve student.
3. Update student.
4. Delete student.
5. Validate input.
6. Return suitable HTTP codes.
7. Test all endpoints.

Deliverable:

`student-crud-api/`

## LAB 07 — Error Handling

Tasks:

1. Create custom exceptions.
2. Create exception handlers.
3. Simulate missing records.
4. Simulate database failure.
5. Return consistent JSON errors.
6. Avoid exposing internal details.

Deliverable:

`error-handling-lab/`

## LAB 08 — Connection Lifecycle

Tasks:

1. Create session during lifespan startup.
2. Reuse session.
3. Implement readiness checks.
4. Close session on shutdown.
5. Test application restart.
6. Investigate multiple worker behaviour.

Deliverable:

`connection-lifecycle-lab/`

## LAB 09 — Testing

Tasks:

1. Write service unit tests.
2. Mock repositories.
3. Write API tests.
4. Start test Cassandra.
5. Write integration tests.
6. Test database-unavailable behaviour.

Deliverable:

`testing-lab/`

## LAB 10 — Observability

Tasks:

1. Add structured logging.
2. Add request IDs.
3. Measure endpoint latency.
4. Record database operation latency.
5. Implement liveness endpoint.
6. Implement readiness endpoint.

Deliverable:

`observability-lab/`

## LAB 11 — Docker

Tasks:

1. Write Dockerfile.
2. Build API image.
3. Run API container.
4. Configure Cassandra connection.
5. Add environment variables.
6. Test application communication.

Deliverable:

`docker-integration-lab/`

---

# 🏆 24. FINAL PROJECT — STUDENTHUB CASSANDRA BACKEND

## Project mission

Build a complete backend for a student learning platform using FastAPI and Apache Cassandra.

This project must demonstrate actual application architecture, not just a collection of endpoints.

## 24.1 Core features

### Student Management

- Register student.
- Retrieve profile.
- Update profile.
- Delete profile.
- Validate input.

### Course Management

- Create course.
- Retrieve course.
- Update course details.
- List courses using designed access patterns.

### Enrolment Management

- Enrol student.
- Retrieve courses by student.
- Retrieve students by course.
- Prevent duplicate enrolments where the business rule requires it.

### Activity Management

- Record activity.
- Retrieve activity by student.
- Retrieve activity by time bucket.
- Implement pagination.

### Notification Management

- Create notifications.
- Retrieve notifications.
- Support suitable retention and TTL policies.

## 24.2 Architecture

```text
                  STUDENTHUB
                      |
               +------+------+
               |             |
               v             v
            FRONTEND       API CLIENT
               |             |
               +------+------+
                      |
                      v
                 FASTAPI API
                      |
           +----------+----------+
           |          |          |
           v          v          v
        STUDENT    COURSE    ACTIVITY
        ROUTER     ROUTER     ROUTER
           |          |          |
           +----------+----------+
                      |
                      v
                 SERVICE LAYER
                      |
           +----------+----------+
           |          |          |
           v          v          v
        STUDENT    COURSE    ACTIVITY
       REPOSITORY REPOSITORY REPOSITORY
           |          |          |
           +----------+----------+
                      |
                      v
               CASSANDRA DRIVER
                      |
                      v
               CASSANDRA CLUSTER
```

## 24.3 Suggested repository structure

```text
studenthub-cassandra-backend/
│
├── app/
│   │
│   ├── main.py
│   │
│   ├── api/
│   │   ├── routes/
│   │   │   ├── students.py
│   │   │   ├── courses.py
│   │   │   ├── enrolments.py
│   │   │   └── activities.py
│   │   │
│   │   └── dependencies.py
│   │
│   ├── core/
│   │   ├── config.py
│   │   ├── logging.py
│   │   └── exceptions.py
│   │
│   ├── database/
│   │   ├── cassandra.py
│   │   ├── session.py
│   │   └── statements.py
│   │
│   ├── repositories/
│   │   ├── student_repository.py
│   │   ├── course_repository.py
│   │   ├── enrolment_repository.py
│   │   └── activity_repository.py
│   │
│   ├── services/
│   │   ├── student_service.py
│   │   ├── course_service.py
│   │   ├── enrolment_service.py
│   │   └── activity_service.py
│   │
│   ├── schemas/
│   │   ├── student.py
│   │   ├── course.py
│   │   └── activity.py
│   │
│   └── tests/
│       ├── unit/
│       ├── integration/
│       └── api/
│
├── database/
│   ├── schema/
│   ├── queries/
│   └── seed/
│
├── docs/
│   ├── architecture.md
│   ├── api-contract.md
│   ├── database-design.md
│   ├── access-patterns.md
│   ├── security.md
│   └── deployment.md
│
├── infrastructure/
│   ├── Dockerfile
│   └── compose.yaml
│
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## 24.4 Required documentation

### Architecture document

Explain:

- Application layers.
- Component responsibilities.
- Dependency direction.
- Database integration.
- Error-handling strategy.

### API contract

Document:

- Endpoint.
- HTTP method.
- Request body.
- Response body.
- Status codes.
- Validation rules.

### Database design

Document:

- Keyspaces.
- Tables.
- Primary keys.
- Partition keys.
- Clustering columns.
- Replication strategy.

### Access-pattern document

Explain why each table exists and which queries use it.

### Testing report

Document:

- Unit tests.
- Integration tests.
- API tests.
- Failure scenarios.
- Test coverage.

## 24.5 Engineering quality targets

The project should include:

- Clean layered architecture.
- Reusable prepared statements.
- Proper Cassandra lifecycle management.
- Input validation.
- Consistent error responses.
- Secure configuration.
- Automated testing.
- Logging and health checks.
- Docker support.
- Documented database access patterns.

Target approximately 3,000+ meaningful implementation lines where justified by the project scope.

Do not artificially inflate LOC.

Code quality, tests, correctness and architectural clarity matter more than the raw number of lines.

---

# 🔬 25. INDUSTRY ENGINEERING CHALLENGES

These scenarios develop production engineering judgement.

## Challenge 01 — Connection Explosion

Your backend is deployed with 10 replicas and multiple workers per replica.

Each worker creates its own Cassandra session.

Suddenly Cassandra has many more client connections than expected.

Investigate:

- Process-level resource ownership.
- Connection pooling.
- Worker count.
- Replica count.
- Driver configuration.
- Total connection budget.

Expected outcome:

Design connection management around the actual deployment topology.

## Challenge 02 — The Blocking Event Loop

Your FastAPI endpoints use `async def`.

But they call synchronous Cassandra operations directly.

Under load, API responsiveness becomes poor.

Investigate:

- Event loop blocking.
- Synchronous vs asynchronous execution.
- Thread pools.
- Driver capabilities.
- Request concurrency.

Expected outcome:

Choose an execution model that does not block the event loop unnecessarily.

## Challenge 03 — The Unknown Write Outcome

A write times out.

Your application retries.

Some records are duplicated.

Investigate:

- Write timeout semantics.
- Idempotence.
- Retry policies.
- Operation identifiers.
- Conditional writes.
- Application-level deduplication.

Expected outcome:

Design safe retry behaviour.

## Challenge 04 — The Giant Main.py

Your application contains 4,000 lines inside one file.

A tiny change breaks unrelated endpoints.

Investigate:

- Separation of concerns.
- Modular architecture.
- Service boundaries.
- Repository pattern.
- Dependency injection.

Expected outcome:

Refactor into maintainable modules.

## Challenge 05 — Database Failure

Cassandra becomes unavailable.

Your application keeps accepting requests and accumulating failures.

Investigate:

- Readiness.
- Liveness.
- Timeouts.
- Circuit-breaker concepts.
- Bounded retries.
- Load shedding.
- Graceful degradation.

Expected outcome:

Design a controlled failure strategy.

## Challenge 06 — Inconsistent Enrolment Data

A student enrolment writes to two denormalised tables.

The first write succeeds.

The second fails.

Investigate:

- Partial failures.
- Retryable operations.
- Idempotent writes.
- Reconciliation.
- Event-driven workflows.
- Outbox patterns.

Expected outcome:

Design a strategy that restores consistency without pretending arbitrary multi-table writes are transactional.

## Challenge 07 — The Leaking Database Password

A developer accidentally pushes a `.env` file to GitHub.

Investigate:

- Credential revocation.
- Secret rotation.
- Git history.
- Repository access.
- Secret scanning.
- Deployment configuration.

Expected outcome:

Create a secure incident-response process.

---

# 🧠 26. ADVANCED TOPICS FOR FURTHER ENGINEERING

After mastering the main module, explore:

1. Hexagonal architecture.
2. Clean architecture.
3. Domain-driven design fundamentals.
4. Repository interfaces.
5. Unit of Work concepts and their limitations with Cassandra.
6. Dependency injection containers.
7. Async application design.
8. Cassandra driver load-balancing policies.
9. Token-aware routing.
10. Speculative execution.
11. Retry policies.
12. Request deadlines.
13. Idempotency keys.
14. Circuit breakers.
15. Bulkheads.
16. Backpressure.
17. Graceful shutdown.
18. Distributed tracing.
19. OpenTelemetry.
20. SLOs and SLIs.
21. API versioning.
22. Database migration strategies.
23. Blue-green deployment.
24. Rolling deployment.
25. Horizontal scaling.
26. Rate limiting.
27. Cache invalidation.
28. Multi-table consistency workflows.
29. Chaos engineering.
30. Production incident response.

---

# 🎤 27. INTERVIEW QUESTIONS

## Beginner 🟢

1. What is application architecture?
2. What is client-server architecture?
3. What is an API?
4. What is REST?
5. What is FastAPI?
6. What is a database driver?
7. What is a Cassandra session?
8. What is a repository?
9. What is a service layer?
10. What is dependency injection?

## Intermediate 🟡

11. Why should database queries not be placed in every API route?
12. What is separation of concerns?
13. What is the repository pattern?
14. What is the purpose of application lifespan?
15. Why should Cassandra sessions be reused?
16. What is connection pooling?
17. What is the difference between unit and integration testing?
18. What is Pydantic validation?
19. What is the difference between authentication and authorisation?
20. What is the purpose of prepared statements in an API?

## Advanced 🔴

21. Why can synchronous database calls block an async endpoint?
22. How should Cassandra resources be managed across multiple workers?
23. What happens when a write times out?
24. Why are blind retries dangerous?
25. What makes an operation idempotent?
26. How do consistency levels affect application behaviour?
27. How should readiness differ from liveness?
28. How do you handle partial failures across denormalised tables?
29. How would you design a backend for horizontal scaling?
30. How would you investigate increasing database connection counts?

---

# 💻 28. CODING CHALLENGES

## Challenge 01 — Build Student API

Create:

```text
POST /students
GET /students/{student_id}
PUT /students/{student_id}
DELETE /students/{student_id}
```

Requirements:

- FastAPI.
- Pydantic.
- Cassandra.
- Prepared statements.
- Proper HTTP responses.

## Challenge 02 — Implement Repository Pattern

Create:

```python
StudentRepository
CourseRepository
ActivityRepository
```

Requirements:

- Keep database queries inside repositories.
- Prepare frequently used queries.
- Avoid creating sessions per request.

## Challenge 03 — Implement Service Layer

Create:

```python
StudentService
CourseService
ActivityService
```

Requirements:

- Business validation.
- Repository coordination.
- Custom exceptions.
- Unit tests.

## Challenge 04 — Handle Database Failure

Simulate:

- Cassandra unavailable.
- Query timeout.
- Invalid query.
- Connection failure.

Requirements:

- Safe logging.
- Appropriate API response.
- No sensitive internal details.
- Bounded retry policy where appropriate.

## Challenge 05 — Add Observability

Measure:

- Request latency.
- Database operation latency.
- Error rate.
- Timeout count.
- Retry count.

Generate a simple performance report.

## Challenge 06 — Multi-worker Deployment

Run multiple API workers.

Investigate:

- Number of Cassandra sessions.
- Number of connections.
- Application memory.
- Request throughput.

Document your findings.

---

# 🧪 29. KNOWLEDGE CHECKPOINT

Try answering without looking at the chapter content.

1. What is application architecture?
2. Why is layered architecture useful?
3. What is separation of concerns?
4. What is the repository pattern?
5. What belongs in a service layer?
6. What is dependency injection?
7. What is FastAPI?
8. What is REST?
9. What is a database driver?
10. What is a Cassandra session?
11. Why should sessions be reused?
12. What is connection pooling?
13. Why is application lifespan important?
14. Why can synchronous calls block an async endpoint?
15. What is a prepared statement?
16. What is Pydantic?
17. What is an HTTP status code?
18. Why should database exceptions be mapped to API errors?
19. What is a consistency level?
20. What does a timeout mean?
21. Why can retrying a write be dangerous?
22. What is idempotence?
23. What is environment configuration?
24. What is least privilege?
25. What is unit testing?
26. What is integration testing?
27. What is structured logging?
28. What is readiness?
29. What is liveness?
30. How would you design a Cassandra-backed REST API?

## Self-assessment

| Correct answers | Understanding |
|---|---|
| 0–6 | Revisit fundamentals |
| 7–12 | Basic understanding |
| 13–18 | Developing understanding |
| 19–24 | Strong understanding |
| 25–30 | Ready for advanced implementation |

---

# 📚 30. OFFICIAL LEARNING RESOURCES

Use official documentation and verify version-specific APIs before implementation.

### Apache Cassandra

- [Apache Cassandra Documentation](https://cassandra.apache.org/doc/latest/)
- [Cassandra Python Driver Documentation](https://docs.datastax.com/en/developer/python-driver/)
- [Cassandra CQL Reference](https://cassandra.apache.org/doc/latest/cassandra/developing/cql/)

### Python

- [Python Documentation](https://docs.python.org/3/)
- [Python Virtual Environments](https://docs.python.org/3/library/venv.html)

### FastAPI

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [FastAPI Dependencies](https://fastapi.tiangolo.com/tutorial/dependencies/)
- [FastAPI Lifespan](https://fastapi.tiangolo.com/advanced/events/)

### Testing

- [Pytest Documentation](https://docs.pytest.org/)
- [HTTPX Documentation](https://www.python-httpx.org/)

### Containerisation

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

### Observability

- [OpenTelemetry Documentation](https://opentelemetry.io/docs/)

---

# 📖 31. GLOSSARY

| Term | Meaning |
|---|---|
| Application Architecture | Structure of an application |
| Client | Component requesting a service |
| Server | Component processing requests |
| API | Interface for software communication |
| REST | Architectural style for networked applications |
| FastAPI | Python API framework |
| Layered Architecture | Architecture divided into responsibility-based layers |
| Separation of Concerns | Keeping unrelated responsibilities separate |
| Repository | Component responsible for data access |
| Service Layer | Component responsible for business logic |
| Dependency Injection | Providing dependencies externally |
| Driver | Library that communicates with a database |
| Session | Driver object used for query execution |
| Connection Pool | Reusable network connections |
| Lifespan | Application startup and shutdown management |
| Prepared Statement | Reusable query template |
| Pydantic | Python data validation library |
| Authentication | Establishing identity |
| Authorisation | Determining permissions |
| Idempotence | Repeating an operation without changing its intended effect |
| Consistency Level | Replica acknowledgement requirement |
| Timeout | Response not received within allowed time |
| Retry | Attempting an operation again |
| Unit Test | Test of an isolated component |
| Integration Test | Test of interacting components |
| Structured Logging | Logs represented in a consistent structured format |
| Liveness | Whether the process is alive |
| Readiness | Whether the service is ready to handle requests |
| Observability | Understanding system behaviour through telemetry |
| SLO | Service Level Objective |
| SLI | Service Level Indicator |
| Container | Isolated application runtime environment |

---

# 🏁 32. MODULE 03 COMPLETION CHECKLIST

## Architecture

- [ ] I understand client-server architecture.
- [ ] I understand layered architecture.
- [ ] I can explain separation of concerns.
- [ ] I understand repository pattern.
- [ ] I understand service layer.
- [ ] I can implement dependency injection.

## FastAPI

- [ ] I can create a FastAPI application.
- [ ] I can create REST endpoints.
- [ ] I understand HTTP methods.
- [ ] I understand HTTP status codes.
- [ ] I can validate request data.
- [ ] I can generate API documentation.

## Cassandra Integration

- [ ] I can install the Cassandra Python driver.
- [ ] I can connect to Cassandra.
- [ ] I understand cluster and session objects.
- [ ] I can reuse sessions.
- [ ] I can manage connection lifecycle.
- [ ] I can use prepared statements.
- [ ] I understand driver exceptions.

## Application Engineering

- [ ] I can implement CRUD operations.
- [ ] I can separate API and database logic.
- [ ] I can implement business rules.
- [ ] I can handle errors consistently.
- [ ] I can manage application configuration.
- [ ] I understand authentication and authorisation.

## Reliability

- [ ] I understand consistency levels.
- [ ] I understand timeout behaviour.
- [ ] I understand retry risks.
- [ ] I understand idempotence.
- [ ] I can implement bounded retries.
- [ ] I understand graceful shutdown.

## Testing and Observability

- [ ] I can write unit tests.
- [ ] I can write API tests.
- [ ] I can write integration tests.
- [ ] I can implement health checks.
- [ ] I can use structured logging.
- [ ] I can measure request latency.

## Deployment

- [ ] I can create a Dockerfile.
- [ ] I can configure environment variables.
- [ ] I can run a containerised API.
- [ ] I understand multiple application workers.
- [ ] I understand production deployment concerns.

## Final project

- [ ] StudentHub backend implemented.
- [ ] API documentation completed.
- [ ] Database schema documented.
- [ ] Access patterns documented.
- [ ] Automated tests passing.
- [ ] Security configuration documented.
- [ ] Observability implemented.
- [ ] Deployment instructions completed.

---

# 🌌 33. FINAL ARCHITECTURE MAP

```text
                  USER
                   |
                   v
               FRONTEND
                   |
                   v
               HTTP API
                   |
                   v
              FASTAPI ROUTER
                   |
                   v
             REQUEST VALIDATION
                   |
                   v
              SERVICE LAYER
                   |
          +--------+--------+
          |        |        |
          v        v        v
       BUSINESS  BUSINESS  BUSINESS
        RULES     RULES     RULES
          |        |        |
          +--------+--------+
                   |
                   v
             REPOSITORY LAYER
                   |
                   v
            PREPARED STATEMENTS
                   |
                   v
            CASSANDRA DRIVER
                   |
                   v
              CASSANDRA
                   |
                   v
              REPLICATION
                   |
                   v
             RESULT RETURNED
                   |
                   v
               HTTP RESPONSE
                   |
                   v
                FRONTEND
```

---

# 💙 34. FINAL MESSAGE — THINK LIKE AN ENGINEER

Ek important baat yaad rakhna.

Ek beginner developer sochta hai:

> "Mera endpoint response return kar raha hai. Kaam complete!"

Lekin ek backend engineer aur questions poochta hai:

- Agar Cassandra unavailable ho toh?
- Agar request timeout ho toh?
- Agar user duplicate request bheje toh?
- Agar 1,000 users simultaneously request karein toh?
- Agar database session close ho jaye toh?
- Agar application restart ho toh?
- Agar do database writes mein se ek fail ho jaye toh?
- Agar ek worker crash ho jaye toh?
- Agar credentials leak ho jayein toh?

Yahi questions software ko real-world ready banate hain.

```text
MODULE 01
I CAN BUILD A DEVELOPMENT ENVIRONMENT. 🔧

MODULE 02
I CAN ENGINEER DATA ACCESS. 🧠

MODULE 03
I CAN BUILD A MAINTAINABLE BACKEND. 🏗️

MODULE 04
I WILL BUILD A COMPLETE DISTRIBUTED APPLICATION. 🌐

MODULE 05
I WILL SOLVE REAL-WORLD ENGINEERING PROBLEMS. 🚀
```

**Remember:** Working code is the beginning. Reliable, testable, secure and maintainable code is engineering. 💙

---

# 🚀 NEXT MISSION

## LEVEL 02 — MODULE 04
# FULL-STACK DISTRIBUTED APPLICATION DEVELOPMENT

Next module will connect the backend to a real frontend and turn the StudentHub backend into a complete application.

Expected topics:

- Frontend and backend integration.
- React + TypeScript architecture.
- API client design.
- Authentication flows.
- State management.
- Error and loading states.
- Pagination in the frontend.
- Real-time application considerations.
- End-to-end testing.
- Full-stack deployment.

**Ab tak backend banana seekha. Next, frontend aur backend ko ek complete working product mein convert karenge.** 😎🔥
