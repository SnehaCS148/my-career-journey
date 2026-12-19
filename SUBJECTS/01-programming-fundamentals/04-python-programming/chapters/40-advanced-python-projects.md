# Chapter 40 — Advanced Python Engineering Projects 🚀🐍

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** 10 — Practical Engineering  
> **Level:** Intermediate → Advanced  
> **Primary Language:** Python 3  
> **Core Technologies:** FastAPI, SQLite, SQLAlchemy concepts, REST APIs, pytest, asyncio, Logging, Git, Configuration Management

---

# 🎯 Chapter Mission — Ab Applications Nahi, Systems Build Karenge! 🏗️

Bhai, ek important difference samjho.

Chapter 39 mein humne individual applications banayi thi:

- Task Manager. 📝
- Expense Tracker. 💰
- Notes Manager. 📚
- API Data Explorer. 🌐
- File Organiser. 📁

Ab socho ek real application mein ye sab capabilities combine karni hon.

For example, ek learning platform:

- Users register kar sakein.
- Authentication ho.
- Notes create kar sakein.
- Notes database mein save hon.
- REST API available ho.
- Background jobs execute hon.
- Logs maintain hon.
- Automated tests run hon.
- Application deploy ki ja sake.

Ab ye sirf ek Python script nahi hai.

Ye multiple interacting components se bana software system hai. 😎

## Chapter Objectives

Is chapter ke end tak tum:

1. Advanced project architecture understand karoge.
2. Layered architecture aur separation of concerns apply karoge.
3. REST API aur database integrate karoge.
4. Authentication aur authorisation ka difference samjhoge.
5. Configuration management implement karoge.
6. Background processing aur asynchronous programming samjhoge.
7. Advanced testing strategies apply karoge.
8. Logging aur observability improve karoge.
9. Performance bottlenecks identify karoge.
10. Application security fundamentals apply karoge.
11. Deployment-ready project structure design karoge.
12. End-to-end engineering projects plan aur implement karoge.

### Engineering Rule of the Day 😂

**Agar tumhara application sirf tumhare laptop par chal raha hai, toh iska matlab ye nahi ki woh automatically production-ready hai.**

Production readiness requires reliability, security, observability, maintainability and operational planning. 🔥

---

# 1. Advanced Software Architecture 🧱

## 1.1 What Is Software Architecture?

Software architecture describes the high-level structure of a software system.

It defines:

- Major components.
- Component responsibilities.
- Communication between components.
- Data flow.
- System boundaries.
- Important technical decisions.

Simple words mein:

Architecture batati hai ki application ke different parts milkar kaise kaam karenge.

## 1.2 Why Do We Need Advanced Architecture?

Suppose tumhari application mein 50 features hain.

Agar har feature ek hi file mein implement kar diya, toh:

- Code difficult to understand ho jayega.
- Testing difficult ho jayegi.
- Changes risky ho jayenge.
- Components tightly coupled ho sakte hain.
- Multiple developers ka collaboration difficult ho jayega.

Architecture complexity ko manageable banati hai.

## 1.3 Common Architecture Styles

| Architecture | Main Idea | Typical Use |
|---|---|---|
| Layered Architecture | Responsibilities ko layers mein divide karna | Business applications |
| Monolithic Architecture | Application ek deployable unit hoti hai | Small and medium systems |
| Microservices | Independent services communicate karti hain | Large distributed systems |
| Event-Driven Architecture | Events components ko trigger karte hain | Messaging and automation |
| Hexagonal Architecture | Core logic ko external systems se isolate karna | Maintainable domain applications |

### Layered Architecture

A common layered application:

```text
              CLIENT
                 |
                 v
          PRESENTATION
                 |
                 v
          APPLICATION
                 |
                 v
             DOMAIN
                 |
                 v
          DATA ACCESS
                 |
                 v
             DATABASE
```

### Layer Responsibilities

**Presentation Layer**

User requests receive karti hai aur responses return karti hai.

**Application Layer**

Use cases aur workflows coordinate karti hai.

**Domain Layer**

Core business rules represent karti hai.

**Data Access Layer**

Database operations handle karti hai.

### Important Principle

Higher-level business logic ko unnecessary infrastructure details se tightly couple nahi karna chahiye.

Example:

Business rule ko directly kisi particular database vendor par depend karne ki zaroorat nahi honi chahiye, agar abstraction se independence mil sakti hai.

---

# 2. Monolith vs Microservices 🏢

Office meeting ka classic question! 😂

Director: "Microservices use kar lete hain?"

Engineer: "Sir, pehle requirements dekh lete hain!" 😭

## 2.1 Monolithic Architecture

A monolithic application generally ek deployable application unit hoti hai.

```text
       APPLICATION
            |
     +------+------+
     |      |      |
     v      v      v
   USERS  NOTES  REPORTS
     |      |      |
     +------+------+
            |
            v
         DATABASE
```

### Advantages

- Simple deployment.
- Easier local development.
- Less distributed-system complexity.
- Straightforward debugging for small applications.

### Limitations

- Large codebase difficult to maintain ho sakta hai.
- Components tightly coupled ho sakte hain.
- Scaling individual features difficult ho sakti hai.
- Large teams mein coordination challenging ho sakta hai.

## 2.2 Microservices Architecture

Microservices architecture application ko independently deployable services mein divide karti hai.

```text
                 API GATEWAY
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       USER        NOTES       PAYMENT
      SERVICE      SERVICE     SERVICE
          |           |           |
          v           v           v
       DATABASE    DATABASE    DATABASE
```

### Advantages

- Independent deployment.
- Independent scaling.
- Clear service boundaries.
- Different teams can own different services.

### Limitations

- Network failures.
- Distributed tracing complexity.
- Service discovery.
- Data consistency challenges.
- More deployment and operational overhead.

### Engineering Decision

Microservices automatically better nahi hoti.

For a small student project, a modular monolith is often a better starting point.

**Architecture ka objective fashionable technology use karna nahi, actual problem solve karna hai.** 😂

---

# 3. Project Architecture — Advanced Folder Structure 📂

Ek advanced Python application ka example structure:

```text
advanced-platform/
│
├── app/
│   ├── __init__.py
│   ├── main.py
│   │
│   ├── api/
│   │   ├── __init__.py
│   │   ├── routes.py
│   │   └── schemas.py
│   │
│   ├── core/
│   │   ├── __init__.py
│   │   ├── config.py
│   │   └── logging_config.py
│   │
│   ├── services/
│   │   ├── __init__.py
│   │   └── worklog_service.py
│   │
│   ├── repositories/
│   │   ├── __init__.py
│   │   └── worklog_repository.py
│   │
│   ├── models/
│   │   ├── __init__.py
│   │   └── worklog.py
│   │
│   └── database/
│       ├── __init__.py
│       └── connection.py
│
├── tests/
│   ├── test_api.py
│   ├── test_services.py
│   └── test_repository.py
│
├── scripts/
│
├── .env.example
├── .gitignore
├── pyproject.toml
└── README.md
```

## Why This Structure?

| Directory | Responsibility |
|---|---|
| `api/` | HTTP endpoints and request schemas |
| `core/` | Configuration and shared infrastructure |
| `services/` | Application use cases |
| `repositories/` | Data access operations |
| `models/` | Domain entities |
| `database/` | Database connections |
| `tests/` | Automated tests |
| `scripts/` | Maintenance and utility scripts |

Remember: This is one possible structure, not a universal rule.

Project size aur complexity ke according structure adjust hota hai.

---

# 4. Project 01 — Engineering Worklog REST API 🌐

Ab ek advanced project implement karte hain.

## 4.1 Problem Statement

Developers aur students apne engineering tasks, experiments aur development progress record karna chahte hain.

We will build an API that supports:

- Creating worklog entries.
- Listing entries.
- Retrieving an individual entry.
- Updating entries.
- Deleting entries.
- Health checks.
- API-key-based access control.

## 4.2 Technology Stack

| Technology | Purpose |
|---|---|
| Python | Main programming language |
| FastAPI | REST API framework |
| SQLite | Persistent storage |
| Pydantic | Request validation |
| pytest | Automated testing |
| HTTPX | Test HTTP client |

## 4.3 Architecture

```text
            HTTP CLIENT
                 |
                 v
             FASTAPI
                 |
                 v
          REQUEST VALIDATION
                 |
                 v
            API ROUTES
                 |
                 v
           SERVICE LAYER
                 |
                 v
         REPOSITORY LAYER
                 |
                 v
              SQLITE
```

### Request Flow

Suppose client sends:

```http
POST /worklogs
```

The request passes through:

1. API endpoint.
2. Request validation.
3. Authentication check.
4. Service logic.
5. Repository.
6. Database.

Response travels back to the client.

---

## 4.4 Project Setup

Create a directory:

```bash
mkdir engineering-worklog-api
cd engineering-worklog-api
```

Create virtual environment:

```bash
python -m venv .venv
```

Activate on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Activate on Linux:

```bash
source .venv/bin/activate
```

Install dependencies:

```bash
python -m pip install fastapi uvicorn pytest httpx
```

Project structure:

```text
engineering-worklog-api/
│
├── app/
│   ├── __init__.py
│   ├── main.py
│   ├── config.py
│   ├── database.py
│   ├── schemas.py
│   ├── repository.py
│   └── service.py
│
├── tests/
│   └── test_api.py
│
└── requirements.txt
```

---

## 4.5 Step 1 — Configuration Management

Create `app/config.py`.

```python
import os
from pathlib import Path


BASE_DIR = Path(__file__).resolve().parent.parent

DATABASE_PATH = Path(
    os.getenv(
        "DATABASE_PATH",
        str(BASE_DIR / "worklogs.db")
    )
)

API_KEY = os.getenv(
    "WORKLOG_API_KEY",
    ""
)
```

### Why Configuration Management?

Hardcoding configuration values throughout the application creates maintenance problems.

Configuration should be centralised.

Examples:

- Database path.
- API credentials.
- Service URLs.
- Logging levels.
- Environment-specific settings.

### Security Warning

Never commit real API keys or passwords to GitHub.

Use environment variables or a secure secret-management system.

`.env.example` may contain placeholder values, but real `.env` files should normally be excluded from version control.

---

## 4.6 Step 2 — Database Layer

Create `app/database.py`.

```python
import sqlite3

from contextlib import contextmanager

from app.config import DATABASE_PATH


@contextmanager
def get_connection():

    connection = sqlite3.connect(
        DATABASE_PATH,
        timeout=10
    )

    connection.row_factory = sqlite3.Row

    try:

        yield connection

        connection.commit()

    except Exception:

        connection.rollback()

        raise

    finally:

        connection.close()


def initialize_database():

    with get_connection() as connection:

        connection.execute("""
            CREATE TABLE IF NOT EXISTS worklogs (

                id INTEGER PRIMARY KEY AUTOINCREMENT,

                title TEXT NOT NULL,

                description TEXT NOT NULL DEFAULT '',

                status TEXT NOT NULL DEFAULT 'pending'
                    CHECK(status IN ('pending', 'completed')),

                created_at TEXT NOT NULL

            )
        """)
```

### Understanding

`get_connection()` is a context manager.

It ensures:

- Connection creation.
- Transaction commit on success.
- Rollback on failure.
- Connection closure.

`sqlite3.Row` allows accessing results by column name.

Example:

```python
row["title"]
```

rather than only numeric indexes.

---

## 4.7 Step 3 — Request Schemas

Create `app/schemas.py`.

```python
from pydantic import BaseModel, Field


class WorklogCreate(BaseModel):

    title: str = Field(
        min_length=1,
        max_length=120
    )

    description: str = Field(
        default="",
        max_length=2000
    )


class WorklogUpdate(BaseModel):

    title: str | None = Field(
        default=None,
        min_length=1,
        max_length=120
    )

    description: str | None = Field(
        default=None,
        max_length=2000
    )

    status: str | None = Field(
        default=None,
        pattern="^(pending|completed)$"
    )
```

### What Is Pydantic?

Pydantic is a Python library for data validation and parsing.

FastAPI integrates with Pydantic models to validate request bodies and generate API documentation.

Example:

```json
{
    "title": "Implement API",
    "description": "Build the worklog service"
}
```

Invalid values can be rejected before business logic executes.

### Important

`str | None` uses Python's union type syntax, available from Python 3.10.

---

## 4.8 Step 4 — Repository Layer

Create `app/repository.py`.

```python
from datetime import datetime, timezone

from app.database import get_connection


def create_worklog(title, description):

    created_at = datetime.now(
        timezone.utc
    ).isoformat()

    with get_connection() as connection:

        cursor = connection.execute("""
            INSERT INTO worklogs (
                title,
                description,
                created_at
            )
            VALUES (?, ?, ?)
        """, (
            title,
            description,
            created_at
        ))

        return cursor.lastrowid


def list_worklogs():

    with get_connection() as connection:

        rows = connection.execute("""
            SELECT *
            FROM worklogs
            ORDER BY id DESC
        """).fetchall()

        return [
            dict(row)
            for row in rows
        ]


def get_worklog(worklog_id):

    with get_connection() as connection:

        row = connection.execute("""
            SELECT *
            FROM worklogs
            WHERE id = ?
        """, (worklog_id,)).fetchone()

        return dict(row) if row else None


def update_worklog(worklog_id, fields):

    if not fields:

        return False

    allowed_fields = {
        "title",
        "description",
        "status"
    }

    if not set(fields).issubset(allowed_fields):

        raise ValueError(
            "Unsupported update field."
        )

    assignments = ", ".join(
        f"{field} = ?"
        for field in fields
    )

    values = list(fields.values())

    values.append(worklog_id)

    query = f"""
        UPDATE worklogs
        SET {assignments}
        WHERE id = ?
    """

    with get_connection() as connection:

        cursor = connection.execute(
            query,
            values
        )

        return cursor.rowcount > 0


def delete_worklog(worklog_id):

    with get_connection() as connection:

        cursor = connection.execute("""
            DELETE FROM worklogs
            WHERE id = ?
        """, (worklog_id,))

        return cursor.rowcount > 0
```

### Security Detail

The dynamic SQL statement uses a whitelist for column names.

Values are still passed using SQL parameters.

SQL parameters protect values, but SQL identifiers such as column names cannot generally be supplied as ordinary value placeholders.

Therefore, dynamic identifiers must come from trusted, explicitly allowed values.

---

## 4.9 Step 5 — Service Layer

Create `app/service.py`.

```python
from app import repository


def create_entry(title, description):

    title = title.strip()

    description = description.strip()

    if not title:

        raise ValueError(
            "Title cannot be empty."
        )

    return repository.create_worklog(
        title,
        description
    )


def get_entries():

    return repository.list_worklogs()


def get_entry(worklog_id):

    return repository.get_worklog(
        worklog_id
    )


def update_entry(worklog_id, fields):

    if "title" in fields:

        title = fields["title"]

        if title is not None:

            title = title.strip()

            if not title:

                raise ValueError(
                    "Title cannot be empty."
                )

            fields["title"] = title

    if "description" in fields:

        description = fields["description"]

        if description is not None:

            fields["description"] = description.strip()

    return repository.update_worklog(
        worklog_id,
        fields
    )


def delete_entry(worklog_id):

    return repository.delete_worklog(
        worklog_id
    )
```

### Why a Service Layer?

Repository handles data access.

Service layer handles application rules.

API routes should not need to know every database implementation detail.

This separation improves testing and maintainability.

---

## 4.10 Step 6 — API Layer and Authentication

Create `app/main.py`.

```python
import secrets

from contextlib import asynccontextmanager

from fastapi import (
    FastAPI,
    HTTPException,
    Header,
    status
)

from app.config import API_KEY

from app.database import initialize_database

from app.schemas import (
    WorklogCreate,
    WorklogUpdate
)

from app import service


@asynccontextmanager
async def lifespan(app: FastAPI):

    initialize_database()

    yield


app = FastAPI(
    title="Engineering Worklog API",
    version="1.0.0",
    lifespan=lifespan
)


def verify_api_key(
    x_api_key: str | None
):

    if not API_KEY:

        raise HTTPException(
            status_code=503,
            detail="API authentication is not configured."
        )

    if not x_api_key or not secrets.compare_digest(
        x_api_key,
        API_KEY
    ):

        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid API key."
        )


@app.get("/health")
def health():

    return {
        "status": "healthy"
    }


@app.post("/worklogs", status_code=201)
def create_worklog(
    payload: WorklogCreate,
    x_api_key: str | None = Header(default=None)
):

    verify_api_key(x_api_key)

    try:

        worklog_id = service.create_entry(
            payload.title,
            payload.description
        )

        return {
            "id": worklog_id,
            "message": "Worklog created."
        }

    except ValueError as error:

        raise HTTPException(
            status_code=400,
            detail=str(error)
        ) from error


@app.get("/worklogs")
def list_worklogs(
    x_api_key: str | None = Header(default=None)
):

    verify_api_key(x_api_key)

    return service.get_entries()


@app.get("/worklogs/{worklog_id}")
def get_worklog(
    worklog_id: int,
    x_api_key: str | None = Header(default=None)
):

    verify_api_key(x_api_key)

    result = service.get_entry(worklog_id)

    if result is None:

        raise HTTPException(
            status_code=404,
            detail="Worklog not found."
        )

    return result


@app.patch("/worklogs/{worklog_id}")
def update_worklog(
    worklog_id: int,
    payload: WorklogUpdate,
    x_api_key: str | None = Header(default=None)
):

    verify_api_key(x_api_key)

    fields = payload.model_dump(
        exclude_unset=True
    )

    try:

        updated = service.update_entry(
            worklog_id,
            fields
        )

    except ValueError as error:

        raise HTTPException(
            status_code=400,
            detail=str(error)
        ) from error

    if not updated:

        raise HTTPException(
            status_code=404,
            detail="Worklog not found or no fields supplied."
        )

    return {
        "message": "Worklog updated."
    }


@app.delete("/worklogs/{worklog_id}")
def delete_worklog(
    worklog_id: int,
    x_api_key: str | None = Header(default=None)
):

    verify_api_key(x_api_key)

    deleted = service.delete_entry(
        worklog_id
    )

    if not deleted:

        raise HTTPException(
            status_code=404,
            detail="Worklog not found."
        )

    return {
        "message": "Worklog deleted."
    }
```

### Important API Concepts

**GET:** Retrieve information.

**POST:** Create a resource.

**PATCH:** Partially update a resource.

**DELETE:** Delete a resource.

**HTTP 201:** Resource created.

**HTTP 400:** Invalid request or application input.

**HTTP 401:** Authentication missing or invalid.

**HTTP 404:** Resource not found.

**HTTP 503:** Service unavailable or not configured.

### Authentication vs Authorisation

Authentication asks:

"Who are you, and can you prove it?"

Authorisation asks:

"What are you allowed to access?"

This project implements a simple shared API-key check.

It is an educational access-control example, not a complete user identity system.

A production system generally needs identity management, key rotation, scoped permissions, secure secret storage, HTTPS and auditing.

---

## 4.11 Step 7 — Run the API

Set API key.

Windows PowerShell:

```powershell
$env:WORKLOG_API_KEY="replace-with-a-long-random-secret"
```

Linux:

```bash
export WORKLOG_API_KEY="replace-with-a-long-random-secret"
```

Run server:

```bash
python -m uvicorn app.main:app --reload
```

Open the API documentation at:

```text
http://127.0.0.1:8000/docs
```

Health endpoint:

```text
http://127.0.0.1:8000/health
```

### Example Request

```http
POST /worklogs
Content-Type: application/json
X-API-Key: your-secret
```

Body:

```json
{
    "title": "Build Python API",
    "description": "Implement authentication and database integration"
}
```

Example response:

```json
{
    "id": 1,
    "message": "Worklog created."
}
```

---

# 5. Advanced Testing — API Ko Properly Test Karo! 🧪

Ek endpoint manually browser mein open kar lena sufficient testing nahi hai.

We need automated tests.

## 5.1 Testing Requirements

Test:

- Health endpoint.
- Authentication.
- Invalid request data.
- Resource creation.
- Resource retrieval.
- Resource update.
- Resource deletion.
- Missing resources.

## 5.2 Test Configuration

Create `tests/test_api.py`.

```python
import pytest

from fastapi.testclient import TestClient

from app.config import BASE_DIR

from app import config

from app.main import app


@pytest.fixture
def client(tmp_path, monkeypatch):

    database_path = tmp_path / "test.db"

    monkeypatch.setattr(
        config,
        "DATABASE_PATH",
        database_path
    )

    monkeypatch.setattr(
        config,
        "API_KEY",
        "test-secret"
    )

    with TestClient(app) as test_client:

        yield test_client


def headers():

    return {
        "X-API-Key": "test-secret"
    }


def test_health(client):

    response = client.get("/health")

    assert response.status_code == 200

    assert response.json()["status"] == "healthy"


def test_authentication_required(client):

    response = client.get("/worklogs")

    assert response.status_code == 401


def test_create_worklog(client):

    response = client.post(
        "/worklogs",
        headers=headers(),
        json={
            "title": "Learn Python",
            "description": "Advanced project"
        }
    )

    assert response.status_code == 201

    assert response.json()["id"] > 0


def test_create_invalid_worklog(client):

    response = client.post(
        "/worklogs",
        headers=headers(),
        json={
            "title": "",
            "description": "Invalid title"
        }
    )

    assert response.status_code == 422


def test_worklog_lifecycle(client):

    created = client.post(
        "/worklogs",
        headers=headers(),
        json={
            "title": "Build API",
            "description": "Testing lifecycle"
        }
    )

    worklog_id = created.json()["id"]

    fetched = client.get(
        f"/worklogs/{worklog_id}",
        headers=headers()
    )

    assert fetched.status_code == 200

    updated = client.patch(
        f"/worklogs/{worklog_id}",
        headers=headers(),
        json={
            "status": "completed"
        }
    )

    assert updated.status_code == 200

    deleted = client.delete(
        f"/worklogs/{worklog_id}",
        headers=headers()
    )

    assert deleted.status_code == 200

    missing = client.get(
        f"/worklogs/{worklog_id}",
        headers=headers()
    )

    assert missing.status_code == 404
```

Run:

```bash
python -m pytest -v
```

### What Did We Test?

We tested the entire resource lifecycle:

```text
CREATE
  |
  v
READ
  |
  v
UPDATE
  |
  v
DELETE
```

We also tested authentication and invalid input.

### Important Testing Detail

`tmp_path` creates an isolated temporary directory for a test.

`monkeypatch` temporarily changes configuration and restores it after the test.

The API uses a fresh test database, so tests do not modify the developer's normal database.

---

# 6. Configuration Management and Environments ⚙️

An application generally runs in different environments.

## 6.1 Development Environment

Used while writing and debugging code.

Typical configuration:

- Debug-friendly logging.
- Local database.
- Development server.
- Test credentials.

## 6.2 Testing Environment

Used for automated and manual verification.

Typical configuration:

- Isolated test database.
- Test API credentials.
- Controlled test data.
- Automated test execution.

## 6.3 Production Environment

Used by actual users.

Typical requirements:

- Secure credentials.
- Production database.
- HTTPS.
- Monitoring.
- Backup strategy.
- Controlled logging.
- Error reporting.
- Resource limits.

## 6.4 Example Environment Variables

```text
APP_ENV=development
DATABASE_URL=sqlite:///worklogs.db
LOG_LEVEL=INFO
```

These are illustrative settings.

Do not assume every Python framework automatically loads `.env` files.

Use an appropriate configuration loader or operating-system environment variables.

### Why Not Hardcode Secrets?

Consider:

```python
API_KEY = "my-secret-key"
```

If committed publicly, the secret becomes exposed.

Better:

```python
import os

API_KEY = os.environ["API_KEY"]
```

For optional configuration:

```python
API_KEY = os.getenv("API_KEY")
```

Remember that environment variables are configuration inputs, not a complete secret-management system.

---

# 7. Background Processing and Task Queues 🔄

Suppose a user uploads a large file.

Your application needs to:

1. Validate the file.
2. Process its contents.
3. Generate a report.
4. Store the report.
5. Notify the user.

Should the HTTP request wait for every operation to finish?

Not necessarily.

This is where background processing becomes useful.

## 7.1 What Is Background Processing?

Background processing means executing work outside the immediate request-response path.

Examples:

- Sending notifications.
- Generating reports.
- Processing large files.
- Scheduled maintenance.
- Data imports.
- Image processing.

## 7.2 Synchronous vs Asynchronous Execution

Synchronous execution:

```text
REQUEST
   |
   v
TASK EXECUTION
   |
   v
RESPONSE
```

The request waits for the operation.

Background execution:

```text
REQUEST
   |
   v
TASK SCHEDULED
   |
   v
RESPONSE
   |
   |
   v
BACKGROUND TASK
   |
   v
RESULT STORED
```

The user can receive an acknowledgement before longer work finishes.

## 7.3 FastAPI BackgroundTasks Example

```python
from fastapi import FastAPI, BackgroundTasks


app = FastAPI()


def generate_report(report_id):

    print(
        f"Generating report {report_id}"
    )


@app.post("/reports/{report_id}")
def create_report(
    report_id: int,
    background_tasks: BackgroundTasks
):

    background_tasks.add_task(
        generate_report,
        report_id
    )

    return {
        "message": "Report processing scheduled."
    }
```

### Important Limitation

FastAPI `BackgroundTasks` is suitable for lightweight tasks that can run within the application process.

It is not a durable distributed job queue.

If the application process crashes, an in-process task may be lost.

For durable, distributed or resource-intensive processing, consider a dedicated worker and queue architecture.

Examples include:

- Celery.
- RQ.
- Dramatiq.

---

# 8. Asynchronous Programming — Beyond Basic async/await ⚡

Chapter 38 mein humne `asyncio` ka introduction dekha tha.

Ab deeper understanding build karte hain.

## 8.1 What Is Asynchronous Programming?

Asynchronous programming allows an application to suspend a waiting operation and run other eligible work.

It is especially useful for I/O-bound workloads.

Examples:

- HTTP requests.
- Database network operations.
- Socket communication.
- File transfer.
- Multiple external services.

## 8.2 Basic Example

```python
import asyncio


async def download_file(name):

    print(f"Starting {name}")

    await asyncio.sleep(2)

    print(f"Completed {name}")


async def main():

    await asyncio.gather(
        download_file("file1"),
        download_file("file2"),
        download_file("file3")
    )


asyncio.run(main())
```

The tasks can overlap while awaiting asynchronous operations.

### Important Difference

`asyncio.sleep()` suspends the coroutine.

`time.sleep()` blocks the current thread.

## 8.3 Async HTTP Requests

Install:

```bash
python -m pip install httpx
```

Example:

```python
import asyncio
import httpx


async def fetch_post(client, post_id):

    response = await client.get(
        f"https://jsonplaceholder.typicode.com/posts/{post_id}"
    )

    response.raise_for_status()

    return response.json()


async def main():

    async with httpx.AsyncClient(
        timeout=10
    ) as client:

        results = await asyncio.gather(

            fetch_post(client, 1),

            fetch_post(client, 2),

            fetch_post(client, 3)

        )

        for result in results:

            print(result["title"])


asyncio.run(main())
```

### Engineering Notes

- `AsyncClient` supports asynchronous HTTP requests.
- `await` allows the coroutine to suspend.
- `asyncio.gather()` runs awaitables concurrently.
- Timeout configuration prevents indefinite waiting.
- `raise_for_status()` raises an exception for unsuccessful HTTP status codes.

### When Should You Use Async?

| Workload | Common Approach |
|---|---|
| I/O-bound concurrent tasks | Asyncio or threads |
| CPU-heavy Python computation | Multiprocessing or specialised native libraries |
| Simple sequential operations | Ordinary synchronous code |
| Network services with many concurrent clients | Async-capable architecture |

Asynchronous programming does not automatically make CPU-heavy Python code faster.

---

# 9. Thread Pools and Process Pools 🧵

Python provides `concurrent.futures` for managing concurrent execution.

## 9.1 ThreadPoolExecutor

Useful for many I/O-bound tasks.

```python
from concurrent.futures import ThreadPoolExecutor

import time


def process_file(file_number):

    time.sleep(1)

    return f"Processed file {file_number}"


def main():

    with ThreadPoolExecutor(
        max_workers=4
    ) as executor:

        results = executor.map(
            process_file,
            range(1, 9)
        )

        for result in results:

            print(result)


if __name__ == "__main__":

    main()
```

## 9.2 ProcessPoolExecutor

Useful for CPU-intensive workloads that can be divided into independent processes.

```python
from concurrent.futures import ProcessPoolExecutor


def calculate_square(number):

    return number * number


def main():

    with ProcessPoolExecutor() as executor:

        results = executor.map(
            calculate_square,
            range(1, 11)
        )

        print(list(results))


if __name__ == "__main__":

    main()
```

### Why the Main Guard?

```python
if __name__ == "__main__":
```

It protects process creation from accidentally repeating during module imports.

This is particularly important on platforms using spawn-based multiprocessing, including Windows.

### GIL Reality Check

Traditional GIL-enabled CPython builds generally allow only one thread at a time to execute Python bytecode within an interpreter.

However:

- Threads can overlap during I/O waits.
- Native extensions may release the GIL.
- Free-threaded CPython builds are available as an optional configuration.

Never select concurrency architecture based on a slogan.

Measure the actual workload. 📊

---

# 10. Security Engineering Fundamentals 🔐

A working application is not automatically a secure application.

Security must be considered during design and implementation.

## 10.1 Authentication

Authentication verifies identity.

Examples:

- Password-based login.
- API keys.
- Session tokens.
- OAuth-based identity flows.

## 10.2 Authorisation

Authorisation determines what an authenticated identity can do.

Example:

A normal user may read their own records.

An administrator may manage multiple users' records.

## 10.3 Password Storage

Never store passwords in plain text.

Use established password-hashing algorithms designed for passwords, such as:

- Argon2id.
- bcrypt.
- scrypt.

Do not use ordinary SHA-256 as a substitute for password hashing.

## 10.4 SQL Injection

Unsafe example:

```python
query = (
    "SELECT * FROM users WHERE username = '"
    + username
    + "'"
)
```

Safer:

```python
cursor.execute(
    "SELECT * FROM users WHERE username = ?",
    (username,)
)
```

## 10.5 Secret Management

Never expose:

- API keys.
- Database passwords.
- Private keys.
- Access tokens.
- Session secrets.

Use protected environment configuration or dedicated secret-management services.

## 10.6 Input Validation

Validate external input.

Do not assume that API clients always send valid data.

## 10.7 Rate Limiting

Rate limiting controls how frequently clients can make requests.

It can help reduce:

- Excessive traffic.
- Accidental request storms.
- Some forms of abuse.
- Resource exhaustion.

Rate limiting is not a complete security solution.

## 10.8 HTTPS

HTTPS protects communication between clients and servers using TLS.

It provides confidentiality and integrity in transit and supports server authentication through certificates.

However, HTTPS cannot protect against every application-level vulnerability.

### Security Checklist

- [ ] Validate input.
- [ ] Use parameterised SQL.
- [ ] Protect secrets.
- [ ] Use HTTPS in production.
- [ ] Apply authentication.
- [ ] Apply authorisation.
- [ ] Avoid logging sensitive data.
- [ ] Configure timeouts.
- [ ] Handle errors safely.
- [ ] Keep dependencies updated.

---

# 11. Observability — Logs, Metrics and Traces 📈

Imagine production application slow ho gayi.

User complaint karta hai:

"Application kaam nahi kar rahi!"

Ab engineer ko root cause identify karna hai.

Yahin observability important hoti hai.

## 11.1 Logging

Logging records events that happen inside an application.

Example:

```python
import logging


logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)


logging.info(
    "Application started"
)

logging.warning(
    "API response is slow"
)

logging.error(
    "Database operation failed"
)
```

## 11.2 Metrics

Metrics are numerical measurements of system behaviour.

Examples:

- Request count.
- Error rate.
- Response latency.
- CPU usage.
- Memory consumption.
- Database connection usage.

## 11.3 Distributed Tracing

Tracing follows a request as it moves through multiple components.

Example:

```text
CLIENT REQUEST
      |
      v
API GATEWAY
      |
      v
USER SERVICE
      |
      v
DATABASE
      |
      v
RESPONSE
```

A trace helps identify which component introduced latency or failure.

## 11.4 Three Observability Pillars

| Pillar | Purpose |
|---|---|
| Logs | Record events |
| Metrics | Measure system behaviour |
| Traces | Follow request execution |

### Industry Connection

In larger systems, engineers often use observability platforms to investigate production incidents.

Logging alone is not sufficient for understanding every distributed-system failure.

---

# 12. Performance Engineering ⚡

Ek application correct output de rahi hai.

Lekin 10,000 records process karne mein bahut time lag raha hai.

Now performance engineering becomes important.

## 12.1 Identify the Bottleneck

Do not optimise randomly.

First measure.

Possible bottlenecks:

- Slow SQL queries.
- Repeated network requests.
- Inefficient algorithms.
- Excessive memory allocation.
- Blocking operations.
- Unnecessary object creation.

## 12.2 Time Complexity

Consider:

```python
def find_item(items, target):

    for item in items:

        if item == target:

            return True

    return False
```

Worst-case time complexity:

`O(n)`

For a large dataset, a set may provide faster average membership checks.

```python
items = {10, 20, 30, 40}

print(30 in items)
```

Average membership complexity is approximately `O(1)` under normal hashing assumptions.

## 12.3 Profiling

Python includes `cProfile`.

Example:

```bash
python -m cProfile -s cumulative main.py
```

This helps identify functions consuming significant execution time.

## 12.4 Benchmarking

Use `timeit` for small performance comparisons.

```python
import timeit


list_time = timeit.timeit(
    "999 in values",
    setup="values = list(range(1000))",
    number=10000
)


set_time = timeit.timeit(
    "999 in values",
    setup="values = set(range(1000))",
    number=10000
)


print("List:", list_time)

print("Set:", set_time)
```

### Important

Benchmark results depend on:

- Hardware.
- Python version.
- Dataset size.
- Runtime conditions.
- Memory behaviour.

One benchmark is not a universal performance law.

### Performance Engineering Rule

**Measure → Identify Bottleneck → Optimise → Measure Again.**

---

# 13. Database Engineering — Beyond Basic CRUD 🗄️

Chapter 37 mein humne SQLite fundamentals seekhe the.

Now understand advanced database considerations.

## 13.1 Database Indexing

Indexes improve data retrieval for suitable queries.

Example:

```sql
CREATE INDEX idx_worklogs_status
ON worklogs(status);
```

A query filtering by status may benefit from this index.

However, indexes consume storage and introduce write-maintenance overhead.

## 13.2 Transactions

A transaction groups operations into a logical unit.

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE account_id = 2;

COMMIT;
```

If an operation fails, a rollback may be required.

## 13.3 ACID Properties

| Property | Meaning |
|---|---|
| Atomicity | All-or-nothing transaction behaviour |
| Consistency | Valid database constraints are preserved |
| Isolation | Concurrent transactions are controlled |
| Durability | Committed data survives supported failures |

## 13.4 Database Migration

Suppose version 1 has:

```text
worklogs
    id
    title
```

Version 2 requires:

```text
worklogs
    id
    title
    status
    created_at
```

Changing database structure safely is called schema migration.

Tools such as Alembic help manage database schema changes, particularly with SQLAlchemy.

### Why Migrations Matter

Manually changing production databases can cause:

- Data loss.
- Inconsistent schemas.
- Deployment failures.
- Compatibility problems.

Migrations make schema evolution more controlled and reviewable.

---

# 14. CI — Continuous Integration 🤖

Suppose tumne code change kiya.

Ab automatically:

- Dependencies install hon.
- Tests execute hon.
- Code quality checks run hon.
- Build verification ho.

This is a common CI workflow.

## 14.1 What Is Continuous Integration?

Continuous Integration is the practice of frequently integrating code changes and automatically validating them.

## 14.2 Example GitHub Actions Workflow

Create:

`.github/workflows/python-ci.yml`

```yaml
name: Python CI

on:
  push:
  pull_request:

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: "3.12"

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          python -m pip install fastapi uvicorn pytest httpx

      - name: Run tests
        run: |
          python -m pytest -v
```

This is a basic educational CI workflow.

For a real repository, pin or constrain dependency versions and consider dependency caching, linting, security checks and a broader supported Python-version matrix.

## 14.3 CI Workflow

```text
        CODE PUSH
            |
            v
        GITHUB ACTIONS
            |
            v
       INSTALL DEPENDENCIES
            |
            v
        RUN AUTOMATED TESTS
            |
       +----+----+
       |         |
       v         v
     PASS      FAIL
       |         |
       v         v
   VALIDATE    INVESTIGATE
   CHANGE      FAILURE
```

### Why CI Is Useful

- Early bug detection.
- Repeatable test execution.
- Faster feedback.
- Better collaboration.
- Reduced integration risk.

---

# 15. Deployment Architecture 🚀

Development environment mein application run karna aur deployment karna different responsibilities hain.

## 15.1 Deployment Components

A typical web application may involve:

```text
            INTERNET
                |
                v
          REVERSE PROXY
                |
                v
          PYTHON API SERVER
                |
                v
          APPLICATION LOGIC
                |
                v
             DATABASE
```

## 15.2 Deployment Considerations

- Environment variables.
- HTTPS configuration.
- Database configuration.
- Application server.
- Logging.
- Health checks.
- Monitoring.
- Backups.
- Resource limits.
- Dependency management.

## 15.3 Development vs Production

| Development | Production |
|---|---|
| Debug mode | Debug disabled |
| Local credentials | Secure secrets |
| Test database | Production database |
| Development server | Production deployment setup |
| Verbose debugging | Controlled logging |
| Experimental changes | Reviewed releases |

### Important

A successful local run does not prove deployment readiness.

Production deployment also requires operational validation.

---

# 16. Industry Reality Check — The Slow API Incident 🏢🔥

**This is a hypothetical engineering simulation. It is not a documented incident at a real company.**

Imagine ek learning platform ka API suddenly slow ho gaya.

Users complain:

"Dashboard load hone mein bahut time lag raha hai!" 😭

The engineering team starts investigating.

## Step 1 — Observe

Metrics show:

- Increased response latency.
- Normal request volume.
- Higher database query duration.

## Step 2 — Investigate

Logs show that a dashboard endpoint executes several repeated database queries.

## Step 3 — Identify Root Cause

The application retrieves records one at a time instead of using an efficient batch query.

This can create an N+1 query problem.

## Step 4 — Design the Solution

- Inspect query patterns.
- Add appropriate database indexes.
- Replace repeated queries with efficient queries.
- Consider pagination.
- Measure response latency.

## Step 5 — Implement

Refactor repository methods and add tests.

## Step 6 — Verify

Compare performance before and after the change.

Verify that the returned data remains correct.

## Root-Cause Matrix

| Observation | Possible Cause | Investigation |
|---|---|---|
| High DB latency | Slow SQL queries | Query profiling |
| High CPU usage | Expensive computation | CPU profiling |
| Slow external calls | Network latency | Request tracing |
| Memory growth | Memory retention | Memory profiling |
| Repeated DB calls | N+1 query problem | Query logging |

### Engineering Lesson

Production engineering is not simply about making code run.

It is about understanding system behaviour under realistic conditions.

---

# 17. Advanced Project Laboratory 🧪

Now let's plan larger projects that combine multiple Python concepts.

## Project A — Personal Knowledge Management Platform 📚

### Problem

Users need a central platform to organise notes, documents and learning resources.

### Features

- User accounts.
- Authentication.
- Note creation.
- Note categories.
- Full-text search.
- Database persistence.
- Export to JSON.
- REST API.
- Automated tests.

### Architecture

```text
           CLIENT
              |
              v
           FASTAPI
              |
       +------+------+
       |             |
       v             v
   AUTH SERVICE   NOTE SERVICE
       |             |
       +------+------+
              |
              v
           DATABASE
```

### Advanced Improvements

- Pagination.
- Search indexing.
- Background export jobs.
- Audit logs.
- Role-based access control.
- API rate limiting.

---

## Project B — System Health Monitoring Platform 🖥️

### Problem

Developers need to monitor application and service availability.

### Features

- Website health checks.
- Response-time tracking.
- Error logging.
- Scheduled monitoring.
- Historical reports.
- REST API.
- Dashboard.

### Architecture

```text
        SCHEDULER
             |
             v
       MONITOR WORKER
             |
       +-----+-----+
       |           |
       v           v
    HTTP CHECK   METRICS
       |           |
       +-----+-----+
             |
             v
          DATABASE
             |
             v
         DASHBOARD
```

### Advanced Improvements

- Concurrent health checks.
- Alert notifications.
- Retry with exponential backoff.
- Monitoring history.
- Service status reports.

---

## Project C — Distributed File Processing System 📂

### Problem

Large files need to be processed without blocking the main application.

### Features

- File upload.
- Input validation.
- Background processing.
- Task status tracking.
- Result storage.
- Error reporting.
- Downloadable output.

### Architecture

```text
         CLIENT
            |
            v
         API SERVER
            |
            v
        JOB QUEUE
            |
            v
       WORKER PROCESS
            |
            v
       FILE PROCESSING
            |
            v
         STORAGE
```

### Advanced Improvements

- Multiple workers.
- Job retry policies.
- Processing status.
- Failure recovery.
- Resource limits.
- Monitoring.

---

## Project D — Open-Source Repository Analyzer 🐙

### Problem

Developers want to analyse repository metadata and development activity.

### Features

- GitHub API integration.
- Repository information.
- Commit metadata.
- Contributor statistics.
- Language distribution.
- Local caching.
- Exportable reports.

### Technologies

- Python.
- REST APIs.
- HTTPX.
- SQLite.
- Pydantic.
- pytest.
- Logging.

### Advanced Improvements

- Pagination.
- Rate-limit handling.
- Asynchronous API requests.
- Cached responses.
- Token-based authentication.
- Scheduled refresh.

**This project is especially useful for learning how developer tools interact with external services.** 🚀

---

# 18. Advanced Engineering Design Principles 🧠

## 18.1 DRY — Don't Repeat Yourself

Avoid unnecessary duplication.

Bad:

```python
def calculate_tax_a(amount):
    return amount * 0.18


def calculate_tax_b(amount):
    return amount * 0.18
```

Better:

```python
def calculate_tax(amount, rate=0.18):

    return amount * rate
```

However, avoid creating abstractions for every repeated line.

The objective is meaningful reuse.

## 18.2 KISS — Keep It Simple

Prefer the simplest design that satisfies the requirements.

Do not introduce microservices, message queues or complex abstractions without a clear need.

## 18.3 SOLID Principles

SOLID is a collection of five object-oriented design principles.

| Principle | Meaning |
|---|---|
| S | Single Responsibility Principle |
| O | Open/Closed Principle |
| L | Liskov Substitution Principle |
| I | Interface Segregation Principle |
| D | Dependency Inversion Principle |

### Single Responsibility Principle

A module or class should have one clear responsibility.

### Open/Closed Principle

Software entities should be designed to support extension without unnecessary modification of stable existing behaviour.

### Liskov Substitution Principle

Subtypes should be usable wherever their base types are expected without breaking correctness.

### Interface Segregation Principle

Prefer focused interfaces over unnecessarily large interfaces.

### Dependency Inversion Principle

High-level policy should not depend directly on low-level implementation details.

These principles are design guidelines, not rules requiring a specific class structure in every Python project.

---

# 19. Advanced Project Quality Checklist ✅

Before declaring an advanced project complete, review these areas.

## Architecture

- [ ] Components have clear responsibilities.
- [ ] Business logic is separated from infrastructure.
- [ ] Dependencies are understandable.
- [ ] Database access is organised.
- [ ] Project structure is maintainable.

## Security

- [ ] External input is validated.
- [ ] Secrets are protected.
- [ ] SQL uses parameterised queries.
- [ ] Authentication is implemented where needed.
- [ ] Authorisation rules are enforced.
- [ ] Sensitive information is not logged.

## Reliability

- [ ] Network requests have timeouts.
- [ ] Errors are handled.
- [ ] Background jobs have failure handling.
- [ ] Database transactions are considered.
- [ ] Backup strategy exists where necessary.

## Testing

- [ ] Unit tests exist.
- [ ] Integration tests exist.
- [ ] Negative cases are tested.
- [ ] Regression tests exist.
- [ ] Test data is isolated.
- [ ] CI runs automatically.

## Operations

- [ ] Logs are meaningful.
- [ ] Health checks exist.
- [ ] Metrics are considered.
- [ ] Configuration is externalised.
- [ ] Deployment steps are documented.

## Documentation

- [ ] README exists.
- [ ] Architecture is explained.
- [ ] Installation is documented.
- [ ] API usage is documented.
- [ ] Limitations are mentioned.
- [ ] Future improvements are listed.

---

# 20. AKTU Examination Preparation 🎓

## Important Definitions

**Software Architecture:** The high-level organisation of a software system and its components.

**Microservices:** An architectural approach where a system is divided into independently deployable services.

**Authentication:** Verification of an identity.

**Authorisation:** Determination of permitted actions or resource access.

**Asynchronous Programming:** A programming approach that allows operations to suspend while other work proceeds.

**Background Processing:** Executing tasks outside the immediate request-response workflow.

**Observability:** The ability to understand internal system behaviour using outputs such as logs, metrics and traces.

**Continuous Integration:** Automated validation of integrated code changes.

**Database Migration:** A controlled change to database schema over time.

**Profiling:** Measuring application execution to identify performance bottlenecks.

## Important Questions

### Short Answer Questions

1. Define software architecture.
2. What is layered architecture?
3. Differentiate monolithic and microservices architecture.
4. Define authentication.
5. What is authorisation?
6. What is background processing?
7. Define asynchronous programming.
8. What is observability?
9. What is continuous integration?
10. What is database migration?

### Long Answer Questions

1. Explain layered software architecture with a diagram.
2. Compare monolithic and microservices architectures.
3. Explain authentication and authorisation.
4. Explain asynchronous programming in Python.
5. Explain background task processing.
6. Explain logging, metrics and distributed tracing.
7. Explain the role of CI in software development.
8. Explain performance profiling and optimisation.
9. Discuss database indexing and migrations.
10. Explain the importance of secure configuration management.

---

# 21. Interview Preparation 💼

### Q1. What is the difference between a monolith and microservices?

A monolith is generally deployed as one application unit.

Microservices divide functionality into independently deployable services that communicate through defined interfaces.

### Q2. What is layered architecture?

It organises software into layers with different responsibilities, such as presentation, application, domain and data access.

### Q3. What is dependency injection?

Dependency injection is a technique in which a component receives its dependencies from outside rather than constructing them internally.

### Q4. What is the difference between authentication and authorisation?

Authentication verifies identity.

Authorisation determines permissions.

### Q5. What is asynchronous programming?

It allows operations to suspend while waiting for I/O or other asynchronous events, enabling other eligible tasks to proceed.

### Q6. Does async automatically make Python faster?

No. It is especially useful for I/O-bound concurrency. CPU-heavy workloads usually need different optimisation strategies.

### Q7. What is a background worker?

A worker is a process or service that executes queued or scheduled tasks independently of the immediate request handler.

### Q8. What is an N+1 query problem?

It occurs when an application executes one query to retrieve a collection and then executes additional queries for individual records, creating unnecessary database operations.

### Q9. What is observability?

It is the ability to understand system behaviour using logs, metrics, traces and other diagnostic signals.

### Q10. What is CI?

Continuous Integration automatically validates code changes through repeatable workflows such as builds, tests and quality checks.

### Q11. What is a database migration?

A migration describes and applies a controlled database schema change.

### Q12. Why should performance be measured before optimisation?

Because assumptions about bottlenecks can be wrong. Measurement identifies the actual areas consuming resources.

### Q13. What is rate limiting?

Rate limiting restricts how frequently clients can make requests within a defined period.

### Q14. What is the purpose of a health endpoint?

It provides information about an application's availability or operational state. A basic health endpoint does not necessarily prove that every dependency is healthy.

### Q15. What is the difference between logging and tracing?

Logging records individual events.

Tracing follows the execution path of a request across components.

---

# 22. Multiple Choice Questions 📝

**Q1. Which architecture separates an application into presentation, application and data layers?**

A. Layered architecture  
B. Flat architecture  
C. Random architecture  
D. Procedural-only architecture  

**Answer:** A

**Q2. Which HTTP method is commonly used to create a resource?**

A. GET  
B. POST  
C. HEAD  
D. OPTIONS  

**Answer:** B

**Q3. Authentication verifies:**

A. Identity  
B. Database size  
C. CPU frequency  
D. File extension  

**Answer:** A

**Q4. Which Python library provides asynchronous programming primitives?**

A. asyncio  
B. csv  
C. pathlib  
D. pickle  

**Answer:** A

**Q5. Which tool can execute automated tests in a GitHub Actions workflow?**

A. pytest  
B. Photoshop  
C. Calculator  
D. Notepad  

**Answer:** A

**Q6. What does profiling help identify?**

A. Performance bottlenecks  
B. GitHub username  
C. File colour  
D. Network password  

**Answer:** A

**Q7. Which is an observability signal?**

A. Metrics  
B. Keyboard layout  
C. Screen brightness  
D. Wallpaper  

**Answer:** A

**Q8. What is a database migration used for?**

A. Controlled schema changes  
B. Changing Python syntax  
C. Formatting source code  
D. Deleting Git history  

**Answer:** A

**Q9. Which principle recommends avoiding unnecessary duplication?**

A. DRY  
B. DNS  
C. HTTP  
D. ACID  

**Answer:** A

**Q10. Which approach is commonly suitable for CPU-intensive parallel workloads?**

A. Multiprocessing  
B. `time.sleep()`  
C. JSON parsing only  
D. String concatenation  

**Answer:** A

---

# 23. Final Engineering Assignment 🏆

Now comes the main challenge!

Build one complete advanced Python project independently.

Choose one:

1. Personal Knowledge Management Platform.
2. System Health Monitoring Platform.
3. Distributed File Processing System.
4. Open-Source Repository Analyzer.

## Mandatory Requirements

Your project must include:

- Clear problem statement.
- Functional requirements.
- Non-functional requirements.
- Architecture diagram.
- Modular Python structure.
- Persistent storage.
- Input validation.
- Exception handling.
- Logging.
- Automated tests.
- README documentation.
- Git version history.

## Advanced Requirements

Try to implement:

- REST API.
- Authentication.
- Pagination.
- Background processing.
- Configuration management.
- CI workflow.
- Performance profiling.
- Security review.

## Submission Structure

```text
advanced-python-project/
│
├── app/
│
├── tests/
│
├── docs/
│
├── scripts/
│
├── .github/
│   └── workflows/
│
├── README.md
├── pyproject.toml
├── .gitignore
└── .env.example
```

## Evaluation Rubric

| Category | Marks |
|---|---:|
| Problem Analysis | 10 |
| Architecture | 15 |
| Core Functionality | 15 |
| Database/API Integration | 15 |
| Security and Validation | 10 |
| Automated Testing | 10 |
| Logging and Reliability | 10 |
| Code Quality | 5 |
| Documentation | 5 |
| GitHub Presentation | 5 |
| **Total** | **100** |

This is a suggested learning rubric, not an official AKTU marking scheme.

---

# 24. Career Connection — Python to Systems Engineering 🚀

Now let's connect Python with your broader CSE journey.

Python is useful in many engineering domains.

| Domain | Python Application |
|---|---|
| Backend Development | REST APIs and services |
| DevOps | Automation and deployment scripts |
| Testing | Test automation |
| Data Engineering | ETL and data pipelines |
| Cybersecurity | Security tooling and analysis |
| Systems Administration | System scripts |
| Networking | Network automation |
| AI/ML | Model development and integration |
| Open Source | Build tools and developer utilities |

## Connection to Android and Systems Engineering

Python can support Android and systems work through:

- Build automation.
- Test automation.
- Repository analysis.
- Device log processing.
- ADB-based tooling.
- CI workflows.
- Release scripts.
- Development utilities.

However, Android platform development also requires deeper knowledge of:

- C and C++.
- Java and Kotlin.
- Linux internals.
- Android architecture.
- AOSP.
- Build systems.
- HAL and device integration.

Python is an important engineering tool, but it does not replace those technologies.

### Recommended Learning Progression

```text
PYTHON FUNDAMENTALS
        |
        v
DATA STRUCTURES & ALGORITHMS
        |
        v
OPERATING SYSTEMS
        |
        v
COMPUTER NETWORKS
        |
        v
LINUX INTERNALS
        |
        v
ANDROID ARCHITECTURE
        |
        v
AOSP DEVELOPMENT
        |
        v
OPEN-SOURCE CONTRIBUTIONS
```

**The bigger objective is to become an engineer who understands systems, not someone who only knows how to use a programming language.** 💻🔥

---

# 25. Chapter Completion Checklist 🎯

- [ ] Understand advanced software architecture.
- [ ] Compare monolithic and microservices architecture.
- [ ] Apply layered architecture.
- [ ] Organise multi-module Python projects.
- [ ] Build a REST API using FastAPI.
- [ ] Integrate SQLite.
- [ ] Implement API-key authentication.
- [ ] Validate request data.
- [ ] Write API integration tests.
- [ ] Understand background processing.
- [ ] Implement asynchronous HTTP requests.
- [ ] Compare threads and processes.
- [ ] Understand security fundamentals.
- [ ] Apply logging and observability concepts.
- [ ] Profile Python applications.
- [ ] Understand database indexing and migrations.
- [ ] Configure a basic CI workflow.
- [ ] Understand deployment requirements.
- [ ] Complete one advanced project.

---

# 🎉 CHAPTER 40 COMPLETED!

BHAIIII! 😂🔥 Ye chapter Python journey ka ek major milestone hai.

We started with basic variables and expressions.

Then we moved through:

- Data structures.
- Functions.
- OOP.
- File handling.
- Exceptions.
- Modules.
- Iterators.
- Generators.
- Decorators.
- Type hints.
- Testing.
- Packaging.
- Networking.
- REST APIs.
- Databases.
- Automation.
- Concurrency.

And now we have reached:

**Advanced Software Architecture + API Engineering + Security + Testing + Observability + CI.** 🚀

Ab ek important baat yaad rakhna:

> A good programmer can implement a feature.  
> A good software engineer can design, test, maintain and operate the complete system.

Aur director ka final review? 😂

"Code toh likh liya beta... ab batao agar server crash ho gaya, database unavailable ho gaya aur API slow ho gayi, toh investigate kaise karoge?" 😭

Yahi engineering mindset develop karna hai!

## NEXT CHAPTER — CHAPTER 41: Industry Simulation & Engineering Challenge 🏢⚡

Next chapter mein hum ek realistic engineering scenario solve karenge:

- Problem investigation.
- Requirements and constraints.
- Architecture decisions.
- Implementation planning.
- Root-cause analysis.
- Testing strategy.
- Security review.
- Performance analysis.
- Engineering trade-offs.
- Final technical review.

**Ab tutorial mode se engineering problem-solving mode mein transition hone wala hai!** 🧠🔥
