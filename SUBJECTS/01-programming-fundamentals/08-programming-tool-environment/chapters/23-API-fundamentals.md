# 🌐 Chapter 23 — API Fundamentals, REST Architecture, HTTP, JSON, API Testing & Backend Integration

**Module:** 08 — Programming Tools & Environment  
**Chapter:** 23  
**Level:** Beginner → Intermediate → Advanced Engineering Practice  
**Career Connection:** Backend Engineering, Android Development, Distributed Systems, Linux & Open Source

---

# 🎯 1. Learning Objectives

After completing this chapter, you should be able to:

- 🧠 Understand APIs and their purpose.
- 🔗 Understand client-server communication.
- 🌐 Understand HTTP and HTTPS.
- 📡 Understand HTTP request and response structures.
- 📦 Understand JSON data representation.
- 🏗️ Understand REST architectural principles.
- 🔍 Understand API endpoints and resources.
- ⚙️ Work with HTTP methods.
- 📊 Understand HTTP status codes.
- 🔐 Understand API authentication and authorization.
- 🛡️ Understand API security fundamentals.
- 🐍 Build REST APIs using Python FastAPI.
- 🧪 Test APIs using automated and manual tools.
- 📱 Understand Android-to-backend communication.
- 🔄 Understand API versioning and compatibility.
- 🚀 Understand API integration in real applications.

---

# 🧠 2. What Is an API?

Imagine you are developing an Android weather application.

The application needs weather information, but it does not contain a complete global weather database.

Instead, it communicates with a server that provides weather information.

How does the Android application request that information?

Through an API.

### Definition

API stands for **Application Programming Interface**.

An API is an interface that allows software components or applications to communicate through defined operations and contracts.

In simple words:

**An API defines how one software component can request functionality or data from another component.**

## 2.1 Real-World Analogy

Imagine a restaurant.

- You are the customer.
- The kitchen prepares food.
- The waiter accepts your order and returns the result.

The waiter acts as an intermediary.

Similarly:

- Client sends a request.
- API defines the communication interface.
- Server processes the request.
- Server returns a response.

## 2.2 Basic API Communication

```text id="s8p4fj"
             Client Application
                    |
                    | API Request
                    v
                 API Layer
                    |
                    v
               Backend Logic
                    |
                    v
                 Database
                    |
                    v
              Backend Logic
                    |
                    | API Response
                    v
             Client Application
```

## 2.3 Examples of APIs

| API | Purpose |
|---|---|
| Weather API | Provides weather information |
| Payment API | Processes payment operations |
| Maps API | Provides geographical services |
| Authentication API | Handles identity-related operations |
| Messaging API | Handles message operations |
| Operating System API | Exposes operating-system functionality |
| Database API | Provides database access |

APIs are not limited to web applications.

Operating systems, libraries, hardware interfaces and programming frameworks also expose APIs.

---

# 🧩 3. Types of APIs

APIs can be classified according to how they are exposed and used.

## 3.1 Web APIs

Web APIs allow applications to communicate over network protocols, commonly HTTP or HTTPS.

Examples:

- REST APIs.
- GraphQL APIs.
- SOAP APIs.
- RPC-based APIs.

## 3.2 Library APIs

A library exposes functions, classes or interfaces that other programs can use.

Example:

```python id="a7n2rx"
import math

print(math.sqrt(25))
```

The Python `math` module exposes an API.

## 3.3 Operating System APIs

Operating systems expose APIs for applications to access system functionality.

Examples:

- File operations.
- Process management.
- Memory management.
- Networking.
- Device interaction.

## 3.4 Hardware APIs

Hardware APIs expose functionality provided by hardware devices or their software interfaces.

Examples:

- Camera APIs.
- Bluetooth APIs.
- Graphics APIs.
- Audio APIs.

## 3.5 API Access Categories

Some APIs are:

- Public APIs.
- Partner APIs.
- Private or internal APIs.

Access policies depend on the API provider.

---

# 🖥️ 4. Client-Server Architecture

Web APIs commonly use a client-server architecture.

## 4.1 Client

The client initiates requests.

Examples:

- Android application.
- Web browser.
- Desktop application.
- Command-line tool.

## 4.2 Server

The server receives requests and provides services.

Examples:

- FastAPI backend.
- Node.js backend.
- Java Spring Boot application.
- Web server.

## 4.3 Communication Example

Suppose an Android application requests a user's profile.

```text id="n5e7kj"
       Android Application
               |
               | GET /users/101
               v
          Backend API
               |
               v
        Authentication Check
               |
               v
        Authorization Check
               |
               v
          User Service
               |
               v
           Database
               |
               v
          Backend API
               |
               | JSON Response
               v
       Android Application
```

The backend should verify that the requester is allowed to access the requested resource.

The client must not be trusted to enforce access control by itself.

---

# 🌐 5. Understanding HTTP

HTTP stands for **Hypertext Transfer Protocol**.

It is an application-layer protocol used for communication between HTTP clients and servers.

HTTP is widely used by web applications and REST APIs.

## 5.1 HTTP Communication

A client sends an HTTP request.

A server returns an HTTP response.

```text id="4h3nsv"
              HTTP Client
                  |
                  | Request
                  v
              HTTP Server
                  |
                  | Response
                  v
              HTTP Client
```

## 5.2 HTTP and HTTPS

HTTPS is HTTP communication protected using TLS.

TLS provides:

- Encryption.
- Server authentication.
- Message integrity protection.

Use HTTPS for production APIs.

Plain HTTP does not provide the same transport security.

## 5.3 HTTP Request Structure

An HTTP request contains components such as:

1. Request method.
2. Request target.
3. HTTP version.
4. Headers.
5. Optional message body.

Example:

```http
POST /users HTTP/1.1
Host: api.example.com
Content-Type: application/json
Accept: application/json

{
  "username": "aman",
  "email": "aman@example.com"
}
```

### Explanation

| Component | Meaning |
|---|---|
| POST | HTTP method |
| /users | Request target |
| HTTP/1.1 | HTTP version |
| Host | Target host |
| Content-Type | Request body format |
| Accept | Preferred response format |
| JSON body | Submitted information |

## 5.4 HTTP Response Structure

Example:

```http
HTTP/1.1 201 Created
Content-Type: application/json

{
  "id": 101,
  "username": "aman"
}
```

The response contains:

- HTTP version.
- Status code.
- Optional reason phrase.
- Headers.
- Optional response body.

---

# ⚙️ 6. HTTP Methods

HTTP methods describe the intended operation.

Important methods include:

## 6.1 GET

Retrieves a resource.

Example:

```http
GET /users/101
```

Purpose:

Retrieve information about user 101.

GET requests should not be used to perform state-changing operations.

## 6.2 POST

Submits data, commonly to create a resource or trigger an operation.

Example:

```http
POST /users
```

Request body:

```json
{
  "username": "aman",
  "email": "aman@example.com"
}
```

## 6.3 PUT

Creates or replaces the state of a resource at a known target URI, depending on the API contract.

Example:

```http
PUT /users/101
```

Request:

```json
{
  "username": "aman_updated",
  "email": "aman@example.com"
}
```

PUT is defined as an idempotent method.

## 6.4 PATCH

Applies a partial modification to a resource.

Example:

```http
PATCH /users/101
```

Request:

```json
{
  "username": "aman_new"
}
```

PATCH is not automatically idempotent; its behavior depends on the patch operation.

## 6.5 DELETE

Requests removal of a resource.

Example:

```http
DELETE /users/101
```

## 6.6 Other HTTP Methods

### HEAD

Similar to GET but requests response headers without the normal response body.

### OPTIONS

Requests communication options supported by a resource or server.

## 6.7 HTTP Method Comparison

| Method | Common Purpose | Safe | Idempotent |
|---|---|---|---|
| GET | Retrieve resource | Yes | Yes |
| HEAD | Retrieve headers | Yes | Yes |
| POST | Create or process | No | Not generally |
| PUT | Replace resource | No | Yes |
| PATCH | Partial modification | No | Not necessarily |
| DELETE | Remove resource | No | Yes |
| OPTIONS | Discover communication options | Yes | Yes |

**Important:** Idempotency means that repeating the same request has the same intended effect on server state as performing it once.

For example, repeating a request to set a user's display name to the same value should not create additional changes each time.

---

# 📦 7. Understanding JSON

JSON stands for **JavaScript Object Notation**.

It is a lightweight text-based data interchange format.

JSON is commonly used by REST APIs.

## 7.1 JSON Example

```json
{
  "id": 101,
  "username": "aman",
  "email": "aman@example.com",
  "active": true
}
```

## 7.2 JSON Data Types

JSON supports:

1. String.
2. Number.
3. Boolean.
4. Null.
5. Object.
6. Array.

Example:

```json
{
  "name": "Aman",
  "age": 20,
  "active": true,
  "score": 85.5,
  "address": null,
  "skills": [
    "Python",
    "C++",
    "Linux"
  ],
  "education": {
    "degree": "B.Tech",
    "branch": "CSE"
  }
}
```

## 7.3 JSON Rules

- Property names must be strings.
- Strings use double quotes.
- Objects use `{}`.
- Arrays use `[]`.
- Boolean values are lowercase.
- `null` is lowercase.
- Standard JSON does not support comments.
- Trailing commas are not permitted.

## 7.4 JSON in Python

Python provides the built-in `json` module.

```python
import json

user = {
    "username": "aman",
    "age": 20
}

json_data = json.dumps(user)

print(json_data)
```

Output:

```json
{"username": "aman", "age": 20}
```

Convert JSON back to Python:

```python
decoded = json.loads(json_data)

print(decoded["username"])
```

## 7.5 JSON in JavaScript

```javascript
const user = {
    username: "aman",
    age: 20
};

const jsonData = JSON.stringify(user);

console.log(jsonData);

const decoded = JSON.parse(jsonData);

console.log(decoded.username);
```

---

# 🏗️ 8. REST Architecture

REST stands for **Representational State Transfer**.

It is an architectural style for distributed systems.

REST was introduced by Roy Fielding in his doctoral dissertation.

REST is not simply another name for HTTP.

HTTP is a protocol; REST is an architectural style that can be implemented using HTTP.

## 8.1 REST Principles

REST is commonly described through six architectural constraints.

### 1. Client-Server

Separates user-interface concerns from data-storage and processing concerns.

### 2. Statelessness

Each request contains the information necessary for the server to understand and process it.

The server should not depend on stored client session context between requests to understand a request.

Statelessness does not mean the server cannot store application data.

### 3. Cacheability

Responses should define whether they can be cached.

Proper caching can improve performance and reduce unnecessary network requests.

### 4. Uniform Interface

Resources should be accessed through a consistent interface.

This includes resource identification, representations and standardized interactions.

### 5. Layered System

A client may communicate through intermediary components such as proxies, gateways or load balancers without needing to know the internal structure.

### 6. Code on Demand

REST optionally permits servers to transfer executable code to clients.

This constraint is optional.

## 8.2 REST Architecture Diagram

```text id="v9x6pq"
              API Client
                  |
                  v
             API Gateway
                  |
                  v
              REST API
                  |
          +-------+-------+
          |               |
          v               v
       Services        Cache
          |
          v
       Database
```

## 8.3 REST Resource

A resource is an identifiable piece of information or functionality.

Examples:

- User.
- Message.
- Product.
- Order.
- Student.

A resource is commonly identified through a URI.

Example:

```text
/users/101
```

This identifies a particular user resource according to the API's resource model.

## 8.4 RESTful Endpoint Examples

| Method | Endpoint | Purpose |
|---|---|---|
| GET | /users | List users |
| GET | /users/101 | Retrieve one user |
| POST | /users | Create user |
| PUT | /users/101 | Replace user |
| PATCH | /users/101 | Update part of user |
| DELETE | /users/101 | Delete user |

An endpoint combines a request method and a resource location.

---

# 📊 9. HTTP Status Codes

HTTP status codes indicate the result of an HTTP request.

They are divided into five major classes.

## 9.1 1xx — Informational

Indicates that the request has been received and processing continues.

Example:

- `100 Continue`

## 9.2 2xx — Successful

Indicates successful processing.

Important codes:

| Code | Meaning |
|---|---|
| 200 | OK |
| 201 | Created |
| 202 | Accepted |
| 204 | No Content |

Examples:

- `200 OK`: Resource retrieved successfully.
- `201 Created`: Resource successfully created.
- `202 Accepted`: Request accepted for processing, but processing may not be complete.
- `204 No Content`: Request succeeded without a response body.

## 9.3 3xx — Redirection

Indicates that additional action is required.

Examples:

- `301 Moved Permanently`
- `302 Found`
- `304 Not Modified`

## 9.4 4xx — Client Errors

Indicates a problem with the request or its authorization.

| Code | Meaning |
|---|---|
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 405 | Method Not Allowed |
| 409 | Conflict |
| 422 | Unprocessable Content |
| 429 | Too Many Requests |

### 401 vs 403

**401 Unauthorized:** The request lacks valid authentication credentials.

**403 Forbidden:** The server understood the request but refuses to authorize it.

A validly authenticated user can still receive `403 Forbidden`.

## 9.5 5xx — Server Errors

Indicates that the server failed to fulfil an apparently valid request.

| Code | Meaning |
|---|---|
| 500 | Internal Server Error |
| 501 | Not Implemented |
| 502 | Bad Gateway |
| 503 | Service Unavailable |
| 504 | Gateway Timeout |

---

# 🔐 10. API Authentication and Authorization

API security requires identifying users and controlling what they can access.

## 10.1 Authentication

Authentication verifies identity.

Question:

**Who are you?**

Examples:

- Username and password.
- API key.
- Access token.
- Client certificate.

## 10.2 Authorization

Authorization determines what an authenticated identity is allowed to do.

Question:

**What are you permitted to access?**

Example:

A student may view their own attendance but cannot modify another student's attendance.

## 10.3 API Key Authentication

An API key is a credential used to identify or authorize API clients.

Example header:

```http
X-API-Key: YOUR_API_KEY
```

API keys should be protected and should not be exposed in public source code or browser-delivered frontend bundles.

## 10.4 Bearer Token

A bearer token is a credential that grants access to whoever possesses it, subject to the server's validation rules.

Example:

```http
Authorization: Bearer YOUR_ACCESS_TOKEN
```

Protect bearer tokens carefully.

## 10.5 JWT

JWT stands for JSON Web Token.

A JWT can carry claims in a signed token.

A typical JWT has three encoded parts:

```text
HEADER.PAYLOAD.SIGNATURE
```

### Header

Describes the token type and signing algorithm.

### Payload

Contains claims.

### Signature

Allows the receiver to verify token integrity and authenticity according to the configured algorithm and key.

**Important:** A signed JWT is not necessarily encrypted. Its payload may be readable by anyone who obtains the token.

## 10.6 Token Security

- Use HTTPS.
- Validate token signatures.
- Validate issuer and audience where applicable.
- Check expiration.
- Use appropriate signing algorithms.
- Protect signing keys.
- Keep access-token lifetimes appropriate.
- Implement secure refresh-token handling.
- Avoid logging credentials.

---

# 🛡️ 11. API Security Fundamentals

Public APIs are exposed to network traffic and must be designed with security in mind.

## 11.1 Input Validation

Validate incoming data.

Example:

```python
def validate_age(age):
    if not isinstance(age, int):
        raise ValueError("Age must be an integer")

    if age < 0 or age > 120:
        raise ValueError("Invalid age")

    return True
```

Validation should be based on explicit requirements.

## 11.2 Authentication Enforcement

Protected endpoints must verify credentials.

## 11.3 Authorization Enforcement

Do not assume that authentication automatically grants access to every resource.

## 11.4 Rate Limiting

Rate limiting restricts how frequently clients can make requests.

It can help protect against:

- Resource exhaustion.
- Abuse.
- Automated credential attacks.
- Excessive requests.

## 11.5 CORS

CORS stands for Cross-Origin Resource Sharing.

It is a browser security mechanism that controls whether browser-based applications from one origin can access resources from another origin.

CORS is not a replacement for authentication or authorization.

## 11.6 HTTPS

Use TLS-protected HTTPS communication.

## 11.7 Error Handling

Do not expose:

- Database credentials.
- Internal filesystem paths.
- Stack traces.
- Secret tokens.
- Internal implementation details.

Return useful but controlled error responses.

## 11.8 OWASP API Security

The OWASP API Security Top 10 highlights important API risks.

Examples include:

- Broken Object Level Authorization.
- Broken Authentication.
- Broken Object Property Level Authorization.
- Unrestricted Resource Consumption.
- Security Misconfiguration.
- Improper Inventory Management.

A particularly important problem is Broken Object Level Authorization (BOLA).

Example:

A user changes:

```text
/users/101
```

to:

```text
/users/102
```

If the backend returns another user's private information without checking permissions, the API has an authorization vulnerability.

---

# 🐍 12. Building REST APIs with Python FastAPI

Now we will build a practical API.

FastAPI is a Python framework used to build APIs with type hints and automatic API documentation.

## 12.1 Installation

Create a project:

```bash
mkdir fastapi-lab
cd fastapi-lab
```

Create a virtual environment:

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
python -m pip install fastapi uvicorn
```

## 12.2 Create Project Structure

```text
fastapi-lab/
│
├── app/
│   ├── __init__.py
│   └── main.py
│
└── requirements.txt
```

## 12.3 Create requirements.txt

```text
fastapi
uvicorn
```

For reproducible development, use an appropriate dependency-locking strategy.

## 12.4 Create main.py

```python
from fastapi import FastAPI

app = FastAPI(
    title="Student API",
    version="1.0.0"
)


@app.get("/")
def root():
    return {
        "message": "Student API is running"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy"
    }
```

## 12.5 Run the Server

From the project root:

```bash
python -m uvicorn app.main:app --reload
```

Expected terminal message:

```text
Uvicorn running on http://127.0.0.1:8000
```

Open:

```text
http://127.0.0.1:8000
```

## 12.6 Automatic API Documentation

FastAPI automatically provides interactive documentation.

Swagger UI:

```text
http://127.0.0.1:8000/docs
```

ReDoc:

```text
http://127.0.0.1:8000/redoc
```

These tools help developers inspect and test API endpoints.

---

# 📦 13. Building CRUD APIs

CRUD stands for:

- Create.
- Read.
- Update.
- Delete.

These operations represent common data-management functionality.

## 13.1 Create a Student API

Replace `main.py` with:

```python
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field


app = FastAPI(
    title="Student Management API",
    version="1.0.0"
)


class StudentCreate(BaseModel):
    name: str = Field(min_length=1, max_length=100)
    email: str = Field(min_length=5, max_length=254)
    age: int = Field(ge=16, le=100)


class Student(StudentCreate):
    id: int


students: dict[int, Student] = {}
next_id = 1


@app.get("/")
def root():
    return {"message": "Student API is running"}


@app.post("/students", status_code=201)
def create_student(student: StudentCreate):
    global next_id

    new_student = Student(
        id=next_id,
        **student.model_dump()
    )

    students[next_id] = new_student

    next_id += 1

    return new_student


@app.get("/students")
def get_students():
    return list(students.values())


@app.get("/students/{student_id}")
def get_student(student_id: int):
    student = students.get(student_id)

    if student is None:
        raise HTTPException(
            status_code=404,
            detail="Student not found"
        )

    return student


@app.put("/students/{student_id}")
def update_student(
    student_id: int,
    student_data: StudentCreate
):
    if student_id not in students:
        raise HTTPException(
            status_code=404,
            detail="Student not found"
        )

    updated_student = Student(
        id=student_id,
        **student_data.model_dump()
    )

    students[student_id] = updated_student

    return updated_student


@app.delete("/students/{student_id}", status_code=204)
def delete_student(student_id: int):
    if student_id not in students:
        raise HTTPException(
            status_code=404,
            detail="Student not found"
        )

    del students[student_id]

    return None
```

### Important Limitation

This example stores data in memory.

When the server restarts, the records disappear.

It is intended for learning CRUD operations, not production data storage.

Also, the example does not yet implement authentication, authorization, persistent storage or duplicate-email handling.

## 13.2 Test the API

Run:

```bash
python -m uvicorn app.main:app --reload
```

Open:

```text
http://127.0.0.1:8000/docs
```

Try the endpoints.

### Create Student

```http
POST /students
```

Request:

```json
{
  "name": "Aman",
  "email": "aman@example.com",
  "age": 20
}
```

Expected response:

```json
{
  "name": "Aman",
  "email": "aman@example.com",
  "age": 20,
  "id": 1
}
```

### Get Students

```http
GET /students
```

### Get One Student

```http
GET /students/1
```

### Update Student

```http
PUT /students/1
```

### Delete Student

```http
DELETE /students/1
```

---

# 🧪 14. API Testing

API testing verifies that an API behaves correctly under different request conditions.

It checks:

- HTTP methods.
- Status codes.
- Response bodies.
- Headers.
- Authentication.
- Authorization.
- Input validation.
- Error handling.
- Performance.

## 14.1 Manual API Testing Tools

Common tools include:

- Postman.
- Insomnia.
- Bruno.
- curl.
- HTTPie.
- Swagger UI.

## 14.2 Testing with curl

GET request:

```bash
curl http://127.0.0.1:8000/students
```

POST request:

```bash
curl -X POST http://127.0.0.1:8000/students \
  -H "Content-Type: application/json" \
  -d '{"name":"Aman","email":"aman@example.com","age":20}'
```

GET a specific student:

```bash
curl http://127.0.0.1:8000/students/1
```

## 14.3 Automated API Testing with pytest

Install:

```bash
python -m pip install pytest httpx
```

Create:

```text
tests/test_api.py
```

Example:

```python
from fastapi.testclient import TestClient

from app.main import app


client = TestClient(app)


def test_root():
    response = client.get("/")

    assert response.status_code == 200

    assert response.json() == {
        "message": "Student API is running"
    }


def test_create_student():
    response = client.post(
        "/students",
        json={
            "name": "Aman",
            "email": "aman@example.com",
            "age": 20
        }
    )

    assert response.status_code == 201

    data = response.json()

    assert data["name"] == "Aman"
    assert data["age"] == 20


def test_student_not_found():
    response = client.get("/students/99999")

    assert response.status_code == 404
```

Run:

```bash
python -m pytest -v
```

### Testing Consideration

Because the example uses global in-memory storage, tests can affect each other if they share state.

For a more robust test suite, introduce isolated application state, fixtures or a test database and reset state between tests.

---

# 🔄 15. API Request and Response Headers

HTTP headers provide metadata about requests and responses.

## 15.1 Common Request Headers

| Header | Purpose |
|---|---|
| Host | Identifies target host |
| Accept | Indicates preferred response format |
| Content-Type | Describes request body format |
| Authorization | Carries authentication credentials |
| User-Agent | Identifies client software |
| Cache-Control | Specifies caching directives |

## 15.2 Common Response Headers

| Header | Purpose |
|---|---|
| Content-Type | Response body format |
| Content-Length | Message body length, when applicable |
| Cache-Control | Caching instructions |
| ETag | Representation validator |
| Location | Identifies a resource or redirect target |
| Set-Cookie | Provides cookie information |

## 15.3 Content-Type

Example:

```http
Content-Type: application/json
```

This indicates JSON content.

## 15.4 Accept

Example:

```http
Accept: application/json
```

This tells the server that the client prefers JSON responses.

---

# 📚 16. API Documentation and OpenAPI

API documentation describes how clients should interact with an API.

A good API specification should explain:

- Available endpoints.
- HTTP methods.
- Request parameters.
- Request bodies.
- Response schemas.
- Status codes.
- Authentication.
- Error responses.

## 16.1 OpenAPI

OpenAPI is a specification for describing HTTP APIs in a machine-readable format.

It allows tools to generate:

- Interactive documentation.
- Client SDKs.
- Server stubs.
- Validation tools.
- API testing integrations.

FastAPI automatically generates an OpenAPI specification.

## 16.2 Example Conceptual API Specification

```yaml
openapi: 3.1.0

info:
  title: Student API
  version: 1.0.0

paths:
  /students:
    get:
      summary: Retrieve students
      responses:
        "200":
          description: Successful response
```

This is a simplified example.

---

# 🔢 17. API Versioning

APIs evolve over time.

Suppose version 1 returns:

```json
{
  "name": "Aman"
}
```

Later, version 2 changes the structure:

```json
{
  "first_name": "Aman",
  "last_name": "Singh"
}
```

Existing clients may break if the API changes incompatibly.

API versioning helps manage compatibility.

## 17.1 URL Versioning

```text
/api/v1/users
/api/v2/users
```

## 17.2 Header Versioning

Clients can specify a version through request headers according to the API contract.

## 17.3 Query Parameter Versioning

Example:

```text
/api/users?version=2
```

## 17.4 Versioning Considerations

- Maintain backward compatibility when possible.
- Document breaking changes.
- Define deprecation policies.
- Monitor old-client usage.
- Communicate migration requirements.

Not every small change requires a new major API version.

---

# 🔄 18. Pagination, Filtering and Sorting

Large APIs should avoid returning enormous datasets in one response.

Pagination divides results into manageable portions.

## 18.1 Offset-Based Pagination

Example:

```text
GET /students?limit=20&offset=40
```

Meaning:

- `limit=20`: Return up to 20 records.
- `offset=40`: Skip the first 40 records.

## 18.2 Page-Based Pagination

Example:

```text
GET /students?page=3&size=20
```

## 18.3 Cursor-Based Pagination

Cursor pagination uses a position marker to continue retrieving records.

It can be more stable than offset pagination when datasets change frequently.

## 18.4 Filtering

Example:

```text
GET /students?department=CSE
```

## 18.5 Sorting

Example:

```text
GET /students?sort=name&order=asc
```

The API should document supported filters and sorting behavior.

---

# 🔁 19. API Reliability and Error Handling

APIs operate across networks, where failures are normal possibilities.

Possible problems:

- Network interruption.
- Server overload.
- Database unavailability.
- Request timeout.
- Invalid credentials.
- Duplicate requests.
- Dependency failures.

## 19.1 Timeout

A client should define appropriate timeouts.

Without timeouts, a request may remain pending longer than expected.

## 19.2 Retry

Retries can help recover from temporary failures.

However, retrying every request blindly can create additional problems.

For example, retrying a payment operation may accidentally trigger duplicate processing if the server has already completed the original request.

## 19.3 Exponential Backoff

Exponential backoff increases the delay between retry attempts.

Example:

```text
Attempt 1 → 1 second
Attempt 2 → 2 seconds
Attempt 3 → 4 seconds
Attempt 4 → 8 seconds
```

Real systems commonly add jitter to reduce synchronized retry spikes.

## 19.4 Idempotency Keys

An idempotency key allows a server to recognize repeated submissions of the same logical operation.

Example:

```http
POST /payments
Idempotency-Key: unique-operation-key
```

The server must implement appropriate storage and replay behavior for this to work.

This is particularly important for operations such as payments and order creation.

## 19.5 Error Response Design

Example:

```json
{
  "error": {
    "code": "STUDENT_NOT_FOUND",
    "message": "The requested student does not exist"
  }
}
```

A consistent error structure makes client handling easier.

Do not return internal exception traces to untrusted clients.

---

# 📱 20. Android Application and Backend API Integration

Android applications frequently communicate with backend APIs.

A typical architecture:

```text
              Android Application
                       |
                       v
                    ViewModel
                       |
                       v
                    Repository
                       |
                       v
                   API Client
                       |
                       | HTTPS
                       v
                  Backend API
                       |
             +---------+---------+
             |                   |
             v                   v
          Services            Database
```

## 20.1 API Client

The API client handles network communication.

Common Android networking technologies include:

- Retrofit.
- OkHttp.
- Ktor Client.

## 20.2 Repository

The repository provides a clean data-access interface to the rest of the application.

It may coordinate:

- Remote API.
- Local database.
- Cache.
- Offline data.

## 20.3 ViewModel

The ViewModel manages UI-related state and exposes data to the UI.

It should not need to know the low-level HTTP details of every API request.

## 20.4 Example Workflow

When a user opens their profile:

1. UI requests profile information.
2. ViewModel invokes repository functionality.
3. Repository requests remote information.
4. API client sends an HTTP request.
5. Backend authenticates the request.
6. Backend checks authorization.
7. Backend retrieves data.
8. Backend returns JSON.
9. Repository maps the response.
10. ViewModel updates UI state.

## 20.5 Error States

The Android application should handle:

- Loading.
- Success.
- Empty data.
- Authentication failure.
- Authorization failure.
- Network failure.
- Server failure.

A network request should not freeze the main UI thread.

---

# 🏢 21. Hypothetical Industry Reality Check

## Scenario: An Android Application Cannot Display User Profiles

**Context:** A development team builds an Android companion application connected to a FastAPI backend.

The profile screen works during local testing but fails after deployment.

Users report:

- Profile requests return errors.
- Some users see unauthorized responses.
- Others experience long loading times.
- The application sometimes displays stale information.

## 🔍 Step 1 — Identify the Symptoms

The team collects:

- HTTP status codes.
- Request identifiers.
- API logs.
- Application logs.
- Backend response times.
- Client version information.

## 🧠 Step 2 — Root Cause Analysis

The investigation identifies three separate problems:

1. The mobile client sometimes sends an expired access token.
2. The backend has an inconsistent authorization check.
3. The client does not use appropriate request timeouts.

The problem is not simply a broken profile screen.

It is an API integration and reliability problem.

## ⚙️ Step 3 — Correct Authentication Handling

The application must:

- Detect expired authentication.
- Use a secure token-refresh mechanism where supported.
- Clear invalid credentials when appropriate.
- Avoid exposing tokens in logs.

## 🔐 Step 4 — Correct Authorization

The backend verifies that a user can access the requested profile.

Changing a resource identifier must not grant access to another user's private information.

## 🔄 Step 5 — Improve Network Handling

The client introduces:

- Connection timeout.
- Read timeout.
- Controlled retry behavior.
- Appropriate error states.
- Request cancellation where appropriate.

## 🧪 Step 6 — Add Tests

The team tests:

- Valid credentials.
- Expired tokens.
- Missing tokens.
- Unauthorized resource access.
- Slow server responses.
- Network disconnection.
- Malformed responses.

## 📊 Step 7 — Evaluate Results

The improved system has:

- More predictable authentication.
- Correct resource authorization.
- Better network error handling.
- Clearer user-facing errors.
- Stronger regression protection.

### Engineering Trade-offs

| Decision | Benefit | Cost |
|---|---|---|
| Token refresh | Better session continuity | More authentication complexity |
| Authorization checks | Better data protection | Additional backend logic |
| Request timeouts | Prevents indefinite waiting | Requires timeout tuning |
| Retry policy | Better temporary-failure recovery | Duplicate-operation risk |
| API integration tests | Earlier defect detection | Test infrastructure |

### 🚀 Engineering Lesson

An API is not merely an endpoint returning JSON.

It is a contract involving data formats, security, error behavior, compatibility and reliability.

---

# 🧪 22. Practical Lab — Build and Test a Student REST API

Now extend the FastAPI application.

## Step 1 — Create the Project

```bash
mkdir student-api
cd student-api
```

## Step 2 — Create the Structure

```text
student-api/
│
├── app/
│   ├── __init__.py
│   └── main.py
│
├── tests/
│   └── test_api.py
│
└── requirements.txt
```

## Step 3 — Install Dependencies

```text
fastapi
uvicorn
pytest
httpx
```

Install:

```bash
python -m pip install -r requirements.txt
```

## Step 4 — Implement the API

Use the CRUD implementation from Section 13.

## Step 5 — Start the Server

```bash
python -m uvicorn app.main:app --reload
```

## Step 6 — Test Endpoints

Open:

```text
http://127.0.0.1:8000/docs
```

Perform:

- Create student.
- Retrieve all students.
- Retrieve one student.
- Update student.
- Delete student.

## Step 7 — Test Error Conditions

Try:

- Requesting a nonexistent student.
- Sending invalid age.
- Sending an empty name.
- Sending malformed JSON.
- Using an unsupported HTTP method.

Observe the returned status codes and response structures.

## Step 8 — Add Automated Tests

Write tests for:

- Successful creation.
- Successful retrieval.
- Invalid input.
- Missing resource.
- Update.
- Deletion.

## Step 9 — Improve the Application

Try adding:

- Persistent database storage.
- Duplicate-email validation.
- Authentication.
- Authorization.
- Pagination.
- Structured error responses.
- API versioning.

### Lab Completion Criteria

- [ ] Create a FastAPI project.
- [ ] Install dependencies.
- [ ] Create API endpoints.
- [ ] Understand HTTP methods.
- [ ] Return JSON responses.
- [ ] Use appropriate status codes.
- [ ] Test endpoints through Swagger UI.
- [ ] Test endpoints through curl.
- [ ] Write automated API tests.
- [ ] Test invalid requests.
- [ ] Explain API security requirements.
- [ ] Identify production limitations.

---

# 🧩 23. Engineering Challenge — Design an API for a Messaging Application

Design a REST API for a messaging application.

Required functionality:

- User registration.
- Authentication.
- User profile.
- Conversation creation.
- Sending messages.
- Retrieving messages.
- File attachments.

## Challenge A — Resource Design

Identify resources such as:

```text
/users
/conversations
/messages
/attachments
```

## Challenge B — HTTP Methods

Choose suitable methods for:

- Creating a conversation.
- Retrieving messages.
- Updating a profile.
- Deleting a message.
- Uploading an attachment.

## Challenge C — Response Design

Define JSON responses for:

- Successful login.
- New message.
- Missing conversation.
- Invalid authentication.
- Unauthorized resource access.

## Challenge D — Security

Consider:

- Authentication.
- Authorization.
- Token expiration.
- Resource ownership.
- Input validation.
- Rate limiting.
- File upload validation.

## Challenge E — Reliability

Consider:

- Network interruption.
- Request timeout.
- Duplicate submissions.
- Message ordering.
- Retry behavior.
- Offline synchronization.

## Challenge F — Testing

Write tests for:

- Valid requests.
- Invalid requests.
- Unauthorized access.
- Missing resources.
- Duplicate operations.
- Server errors.

### Advanced Challenge

Explain how the API architecture would evolve if the application later introduced:

- Real-time messaging.
- Voice communication.
- Semantic search.
- AI-assisted conversations.
- Multi-device synchronization.

Consider whether REST alone is sufficient for every communication requirement.

For example, WebSockets may be more appropriate for bidirectional real-time communication.

---

# 📝 24. AKTU Examination Preparation

## Important Short Questions

**Q1. Define API.**

An API is an interface that allows software components or applications to communicate through defined operations and contracts.

**Q2. What is HTTP?**

HTTP is an application-layer protocol used for communication between HTTP clients and servers.

**Q3. What is HTTPS?**

HTTPS is HTTP communication protected by TLS.

**Q4. Define REST.**

REST is an architectural style for designing distributed systems using constraints such as client-server separation, statelessness and a uniform interface.

**Q5. What is JSON?**

JSON is a lightweight text-based data interchange format.

**Q6. What is an API endpoint?**

An API endpoint is an address and operation through which a client accesses an API resource or functionality.

**Q7. What is an HTTP status code?**

An HTTP status code indicates the result of an HTTP request.

**Q8. Differentiate authentication and authorization.**

Authentication verifies identity, while authorization determines permitted access.

**Q9. What is API versioning?**

API versioning manages changes to an API while supporting compatibility between different client versions.

**Q10. What is pagination?**

Pagination divides large result sets into smaller portions for retrieval.

## Important Long-Answer Questions

1. Explain API and its importance.
2. Describe client-server architecture.
3. Explain HTTP request and response structures.
4. Discuss HTTP methods with examples.
5. Explain JSON and its data types.
6. Describe REST architectural principles.
7. Explain HTTP status-code categories.
8. Differentiate authentication and authorization.
9. Discuss API security.
10. Explain API testing.
11. Describe API versioning.
12. Explain pagination, filtering and sorting.
13. Discuss API integration in Android applications.
14. Explain API reliability and error handling.

## Interview Questions

1. What is an API?
2. What is the difference between REST and HTTP?
3. What is the difference between PUT and PATCH?
4. Explain HTTP idempotency.
5. What is the difference between 401 and 403?
6. What is the difference between 200 and 201?
7. What is JSON serialization?
8. What is a bearer token?
9. Is a signed JWT encrypted?
10. What is CORS?
11. What is rate limiting?
12. What is BOLA?
13. What is API versioning?
14. How do you test a REST API?
15. How would you handle API timeouts in Android?
16. Why should retries be designed carefully?

---

# 🧠 25. Interactive Knowledge Check

Try solving these independently before checking your answers. 😄

### Challenge 1 🌐

What does API stand for?

A. Application Programming Interface.  
B. Application Process Integration.  
C. Advanced Programming Internet.  
D. Automated Protocol Interface.

### Challenge 2 📡

Which protocol is commonly used for REST APIs?

A. HTTP.  
B. SMTP only.  
C. FTP only.  
D. Bluetooth only.

### Challenge 3 📦

Which format is commonly used for exchanging structured data in REST APIs?

A. JSON.  
B. EXE.  
C. PNG.  
D. MP3.

### Challenge 4 ⚙️

Which HTTP method is commonly used to retrieve a resource?

A. GET.  
B. POST.  
C. DELETE.  
D. PATCH.

### Challenge 5 🔄

Which HTTP method is commonly used for partial resource modification?

A. GET.  
B. PATCH.  
C. HEAD.  
D. OPTIONS.

### Challenge 6 📊

What does HTTP status code 201 represent?

A. Created.  
B. Not Found.  
C. Forbidden.  
D. Internal Server Error.

### Challenge 7 🔐

What does authentication verify?

A. User identity.  
B. Database size.  
C. Network speed.  
D. API response format.

### Challenge 8 🛡️

What does authorization determine?

A. What a user is allowed to access.  
B. The user's operating system.  
C. The HTTP version.  
D. The JSON encoding.

### Challenge 9 🐍

Which Python framework is used in this chapter to build REST APIs?

A. FastAPI.  
B. Matplotlib.  
C. NumPy.  
D. Pillow.

### Challenge 10 🚀

Why is API versioning useful?

A. To manage API changes and compatibility.  
B. To delete all old endpoints immediately.  
C. To increase JSON file size.  
D. To disable authentication.

---

# 📚 26. Important Terminology

| Term | Meaning |
|---|---|
| API | Application Programming Interface |
| Client | Application requesting a service |
| Server | Application providing a service |
| HTTP | Hypertext Transfer Protocol |
| HTTPS | HTTP protected using TLS |
| REST | Representational State Transfer |
| Endpoint | API access location and operation |
| Resource | Identifiable data or functionality |
| JSON | JavaScript Object Notation |
| GET | Retrieve a resource |
| POST | Submit data or trigger an operation |
| PUT | Replace resource state |
| PATCH | Partially modify a resource |
| DELETE | Request resource removal |
| Status Code | Indicates request result |
| Authentication | Identity verification |
| Authorization | Access permission verification |
| JWT | JSON Web Token |
| CORS | Cross-Origin Resource Sharing |
| API Versioning | Managing API evolution |
| Pagination | Dividing large result sets |
| Rate Limiting | Restricting request frequency |
| Idempotency | Repeated operation has the same intended effect |
| OpenAPI | Specification for HTTP APIs |
| FastAPI | Python API development framework |
| CRUD | Create, Read, Update, Delete |
| BOLA | Broken Object Level Authorization |

---

# 🛤️ 27. Career Connection — Android, Linux & Backend Engineering

## 🐧 Linux Systems Engineering

APIs are important throughout Linux development.

You should understand:

- System calls.
- Library APIs.
- IPC interfaces.
- Networking APIs.
- Device interfaces.
- Kernel-user space boundaries.

A system call is an interface through which a user-space program requests services from the operating-system kernel.

It is not the same thing as a REST API.

## 💻 C/C++ Development

C and C++ projects often expose APIs through:

- Header files.
- Public classes.
- Libraries.
- Shared objects.
- Native interfaces.

A well-designed library API should have clear contracts and predictable error behavior.

## 📱 Android Development

Android applications frequently integrate with backend APIs.

You should become comfortable with:

- HTTP.
- JSON.
- Retrofit.
- OkHttp.
- Authentication.
- Repository patterns.
- Error handling.
- Offline synchronization.

## 🌍 Open-Source Development

When contributing to an API-based project:

1. Inspect the API specification.
2. Understand endpoint behavior.
3. Check request and response schemas.
4. Verify authentication requirements.
5. Inspect existing API tests.
6. Add compatibility-aware changes.
7. Document new endpoints.
8. Test failure scenarios.

## 🎓 GSoC Preparation

API knowledge is valuable in projects involving:

- Backend services.
- Developer tooling.
- Android applications.
- Cloud infrastructure.
- Distributed systems.
- Open-source platforms.

Understanding the API contract is essential before modifying either side of a client-server integration.

---

# 🏁 28. Chapter Completion Checklist

Before moving forward, verify that you can:

- [ ] Define API.
- [ ] Explain client-server architecture.
- [ ] Understand different API categories.
- [ ] Explain HTTP.
- [ ] Differentiate HTTP and HTTPS.
- [ ] Understand request and response structures.
- [ ] Explain HTTP methods.
- [ ] Understand JSON.
- [ ] Explain REST.
- [ ] Understand REST architectural constraints.
- [ ] Identify API resources and endpoints.
- [ ] Understand HTTP status codes.
- [ ] Differentiate authentication and authorization.
- [ ] Understand JWT.
- [ ] Explain API security.
- [ ] Build a FastAPI application.
- [ ] Implement CRUD endpoints.
- [ ] Test APIs using curl.
- [ ] Write automated API tests.
- [ ] Understand OpenAPI.
- [ ] Explain API versioning.
- [ ] Understand pagination.
- [ ] Handle API errors and timeouts.
- [ ] Understand Android backend integration.
- [ ] Design a basic messaging API.

---

# 🎓 Final Engineering Takeaway

Modern software systems rarely operate in complete isolation.

An Android application communicates with backend services.

A backend communicates with databases.

Services communicate with other services.

Libraries expose functionality through APIs.

Operating systems expose system functionality through interfaces.

Understanding APIs means understanding how software components interact.

Remember:

```text id="g5x8mv"
               Client Application
                       |
                       v
                  API Request
                       |
                       v
                    HTTP
                       |
                       v
                  Backend API
                       |
                       v
                Business Logic
                       |
                       v
                   Database
                       |
                       v
                 API Response
                       |
                       v
               Client Application
```

**A good API is more than a working endpoint. It is a clearly defined, secure, predictable and maintainable contract between software components.** 🌐💻🚀

---

## 📌 Module 08 Progress

**Chapter 23 completed.**

You have covered:

- API fundamentals.
- API categories.
- Client-server architecture.
- HTTP and HTTPS.
- HTTP request and response structures.
- HTTP methods.
- JSON.
- REST architectural principles.
- HTTP status codes.
- Authentication and authorization.
- API security.
- FastAPI development.
- CRUD operations.
- API testing.
- OpenAPI documentation.
- API versioning.
- Pagination and filtering.
- API reliability.
- Android backend integration.

**Next Chapter: Chapter 24 — Networking Fundamentals for Developers, TCP/IP, DNS, Ports, Sockets, TLS & Network Debugging.**
