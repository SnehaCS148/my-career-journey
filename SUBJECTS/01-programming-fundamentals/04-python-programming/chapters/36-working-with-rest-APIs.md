# Chapter 36 — Working with REST APIs 🌐🐍

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** 09 — Practical Engineering  
> **Level:** Beginner → Intermediate  
> **Primary Language:** Python 3  
> **Core Technologies:** REST, HTTP, JSON, Requests, API Authentication, API Integration

---

# 🎯 Chapter Mission — Python Ab External Services Use Karega!

Imagine karo tum ek application develop kar rahe ho jo students ko weather information, GitHub repositories aur news updates display karti hai. 🌦️💻

Kya tumhe weather service, GitHub aur news platform ka poora backend khud develop karna padega?

Bilkul nahi! 😂

Tum un services ke APIs use kar sakte ho.

**API (Application Programming Interface)** ek defined interface hai jiske through different software systems ek doosre ke saath communicate karte hain.

Is chapter ke end tak tum:

- API aur REST architecture samjhoge.
- RESTful resources aur endpoints identify karoge.
- HTTP methods ke through API operations perform karoge.
- Python se GET, POST, PUT, PATCH aur DELETE requests bhejoge.
- JSON responses parse aur validate karoge.
- API authentication samjhoge.
- Query parameters aur request headers use karoge.
- Pagination aur rate limiting handle karoge.
- Timeouts, retries aur API exceptions manage karoge.
- Ek practical API-powered Python application develop karoge.

**Mission: Python ko real-world web services ke saath integrate karna!** 🚀

---

# 1. What Is an API? 🧠

## 1.1 API Definition

API stands for **Application Programming Interface**.

An API is a defined set of rules, interfaces and operations through which one software component interacts with another.

Simple language mein:

**API ek communication interface hai jo ek application ko doosri application ki functionality ya data access karne deta hai.** 🤝

### Real-world example

Suppose tum restaurant mein gaye. 🍕

- Tum customer ho.
- Kitchen food prepare karti hai.
- Waiter tumhara order kitchen tak pahunchata hai.
- Kitchen prepared food waiter ko deti hai.
- Waiter tumhe food serve karta hai.

Software architecture mein:

| Restaurant | Software |
|---|---|
| Customer | Client application |
| Waiter | API interface |
| Kitchen | Backend service |
| Order | API request |
| Prepared food | API response |

API client aur backend ke beech defined communication interface provide karti hai.

**Important:** API necessarily web-based nahi hoti. APIs operating systems, libraries, databases aur software components ke beech bhi exist karti hain.

## 1.2 Why Do We Need APIs?

Without APIs, different software systems ko integrate karna difficult ho sakta hai.

APIs enable:

- Data exchange. 📊
- Service integration. 🔗
- Automation. ⚙️
- Third-party functionality.
- Distributed application development.
- Backend and mobile application communication.
- Reusable software components.

### Industry examples

| Application | API Usage |
|---|---|
| Weather application | Weather information |
| Payment application | Payment gateway |
| Android application | Backend communication |
| E-commerce website | Product and order services |
| GitHub integration | Repository and issue information |
| Maps application | Location and mapping services |

### Engineering perspective

Suppose tum ek Android application develop karte ho.

Instead of embedding the entire backend inside the Android application, you can create a separate backend service.

Android application HTTP API requests bhejegi, backend process karega aur response return karega.

```text
       ANDROID APPLICATION
                |
                |
                | HTTP REQUEST
                |
                v
             REST API
                |
                v
          PYTHON BACKEND
                |
                v
             DATABASE
                |
                v
          HTTP RESPONSE
                |
                v
       ANDROID APPLICATION
```

This separation allows frontend and backend to evolve independently, provided their API contracts remain compatible. 🔥

---

# 2. What Is a Web API? 🌐

A Web API is an API exposed over web communication protocols, commonly HTTP or HTTPS.

A client can communicate with the API using network requests.

Example:

```text
https://api.example.com/students
```

This URL may represent an endpoint that provides student information.

### API communication

```text
CLIENT
  |
  | Request
  v
WEB API
  |
  | Processing
  v
BACKEND
  |
  | Response
  v
CLIENT
```

Common web API styles include:

1. REST.
2. SOAP.
3. GraphQL.
4. gRPC.

This chapter primarily focuses on REST APIs.

---

# 3. Understanding REST Architecture 🚀

## 3.1 What Is REST?

REST stands for **Representational State Transfer**.

It is an architectural style for designing networked applications.

REST was described by Roy Fielding in his doctoral dissertation.

REST uses architectural constraints to guide the design of distributed systems.

### Important REST Constraints

REST defines six architectural constraints:

1. Client-server architecture.
2. Statelessness.
3. Cacheability.
4. Uniform interface.
5. Layered system.
6. Code on demand — optional.

Let's understand them one by one.

## 3.2 Client-Server Constraint

Client and server responsibilities remain separated.

The client handles user interaction and presentation.

The server handles business logic, data processing and resource management.

Example:

```text
React Frontend
      |
      v
Python REST API
      |
      v
Database
```

## 3.3 Statelessness

REST requires each request to contain the information necessary for the server to understand that request.

The server does not depend on stored client-session context to interpret a subsequent request.

For example:

```http
GET /students/101 HTTP/1.1
Host: api.example.com
Authorization: Bearer ACCESS_TOKEN
```

The request includes authentication information.

The server validates the credentials and processes the request.

### Important distinction

Statelessness does not mean the server cannot store data.

A server can store:

- User information.
- Orders.
- Student records.
- Database records.
- Application configuration.

Statelessness concerns client request context, not the absence of server-side data.

## 3.4 Cacheability

Responses should indicate whether they can be cached.

Caching can improve performance and reduce unnecessary requests.

Example:

```http
Cache-Control: max-age=300
```

This indicates that the response may be considered fresh for 300 seconds, subject to the caching rules and context.

## 3.5 Uniform Interface

REST uses a consistent interface for interacting with resources.

For example:

```text
GET    /students
GET    /students/101
POST   /students
PUT    /students/101
DELETE /students/101
```

The resource is identified by its URI, while the HTTP method describes the intended operation.

## 3.6 Layered System

A client does not necessarily communicate directly with the final application server.

Communication may pass through:

- Reverse proxies.
- Load balancers.
- API gateways.
- Security layers.
- Caching services.

```text
CLIENT
  |
  v
API GATEWAY
  |
  v
LOAD BALANCER
  |
  v
BACKEND SERVICE
  |
  v
DATABASE
```

## 3.7 Code on Demand

A server may optionally provide executable code to a client.

This constraint is optional in REST.

---

# 4. Understanding REST Resources and Endpoints 📦

REST APIs are commonly organised around resources.

A resource represents an entity or concept that an API exposes.

Examples:

- Students.
- Products.
- Orders.
- Users.
- Payments.
- Repositories.

## 4.1 Resource

A resource is the conceptual object or information exposed through an API.

Example:

```text
Student
```

## 4.2 Endpoint

An endpoint is a network-accessible API location through which a client interacts with a resource.

Example:

```text
https://api.example.com/students
```

## 4.3 Resource Identification

Consider these endpoints:

```text
/students
/students/101
/students/102
/students/101/courses
```

Their possible meanings:

| Endpoint | Purpose |
|---|---|
| `/students` | Student collection |
| `/students/101` | Specific student |
| `/students/102` | Another student |
| `/students/101/courses` | Courses associated with student 101 |

### Good REST API naming practices

Prefer nouns:

```text
/students
/products
/orders
```

Avoid action-based endpoint names when ordinary HTTP methods can express the operation:

```text
/getStudents
/createStudent
/deleteStudent
```

A well-designed API usually uses resource-oriented URLs.

---

# 5. HTTP Methods in REST APIs 🛠️

Chapter 35 mein HTTP methods discuss kiye the. Ab unhe API operations ke saath connect karte hain.

Suppose we have a student management API.

Base URL:

```text
https://api.example.com
```

## 5.1 GET — Retrieve Resources

Retrieve all students:

```http
GET /students
```

Retrieve a specific student:

```http
GET /students/101
```

Python:

```python
import requests

url = "https://api.example.com/students"

response = requests.get(
    url,
    timeout=10
)

print(response.status_code)
```

## 5.2 POST — Create a Resource

```http
POST /students
```

Request body:

```json
{
    "name": "Aman",
    "course": "CSE",
    "semester": 3
}
```

Python:

```python
import requests

url = "https://api.example.com/students"

student = {
    "name": "Aman",
    "course": "CSE",
    "semester": 3
}

response = requests.post(
    url,
    json=student,
    timeout=10
)

print(response.status_code)
```

## 5.3 PUT — Replace a Resource

```http
PUT /students/101
```

Python:

```python
import requests

url = "https://api.example.com/students/101"

updated_student = {
    "name": "Aman Singh",
    "course": "CSE",
    "semester": 4
}

response = requests.put(
    url,
    json=updated_student,
    timeout=10
)

print(response.status_code)
```

PUT generally represents replacement of the target resource state.

## 5.4 PATCH — Partially Update a Resource

```http
PATCH /students/101
```

Python:

```python
import requests

url = "https://api.example.com/students/101"

changes = {
    "semester": 4
}

response = requests.patch(
    url,
    json=changes,
    timeout=10
)

print(response.status_code)
```

## 5.5 DELETE — Remove a Resource

```http
DELETE /students/101
```

Python:

```python
import requests

url = "https://api.example.com/students/101"

response = requests.delete(
    url,
    timeout=10
)

print(response.status_code)
```

### Summary

| Method | REST Operation |
|---|---|
| GET | Retrieve |
| POST | Create or process |
| PUT | Replace |
| PATCH | Partially update |
| DELETE | Delete |

**Remember:** An HTTP method does not guarantee that an API follows REST correctly. REST is an architectural style, not simply a list of HTTP methods. 🧠

---

# 6. JSON — The Common API Data Format 📄

Most beginner-friendly REST APIs exchange data using JSON.

JSON stands for **JavaScript Object Notation**.

It is a lightweight, text-based data-interchange format.

Example:

```json
{
    "id": 101,
    "name": "Aman",
    "course": "CSE",
    "semester": 3,
    "active": true
}
```

## 6.1 JSON and Python Mapping

| JSON | Python |
|---|---|
| Object | dict |
| Array | list |
| String | str |
| Number | int or float |
| true | True |
| false | False |
| null | None |

Example:

```python
student = {
    "id": 101,
    "name": "Aman",
    "course": "CSE",
    "active": True
}
```

## 6.2 Parsing JSON Responses

Using `requests`:

```python
import requests

url = "https://httpbin.org/json"

response = requests.get(
    url,
    timeout=10
)

response.raise_for_status()

data = response.json()

print(data)
```

The `.json()` method converts a valid JSON response into Python data structures.

## 6.3 Accessing JSON Fields

```python
student = {
    "id": 101,
    "name": "Aman",
    "course": "CSE"
}

print(student["name"])
print(student["course"])
```

Output:

```text
Aman
CSE
```

## 6.4 Handling Missing Fields

External APIs may return optional or missing fields.

Avoid assuming every field always exists.

```python
student = {
    "id": 101,
    "name": "Aman"
}

semester = student.get(
    "semester",
    "Not available"
)

print(semester)
```

Output:

```text
Not available
```

## 6.5 Validating API Data

Never blindly trust external data.

```python
def validate_student(data):

    if not isinstance(data, dict):
        raise ValueError("Expected a JSON object")

    if not isinstance(data.get("name"), str):
        raise ValueError("Invalid student name")

    if not isinstance(data.get("semester"), int):
        raise ValueError("Invalid semester")

    if not 1 <= data["semester"] <= 8:
        raise ValueError("Semester out of range")

    return True
```

This is basic validation.

Production systems may require additional checks for:

- Required fields.
- String lengths.
- Numeric ranges.
- Allowed values.
- Nested structures.
- Business rules.
- Schema compatibility.

---

# 7. Query Parameters and Path Parameters 🔎

REST APIs commonly use path parameters and query parameters.

These serve different purposes.

## 7.1 Path Parameters

Path parameters identify a specific resource or resource hierarchy.

Example:

```text
/students/101
```

Here:

```text
101
```

identifies the student.

Python:

```python
import requests

student_id = 101

url = (
    f"https://api.example.com/"
    f"students/{student_id}"
)
```

## 7.2 Query Parameters

Query parameters provide additional filtering, sorting, searching or pagination information.

Example:

```text
/students?semester=3&department=CSE
```

Python:

```python
import requests

url = "https://api.example.com/students"

params = {
    "semester": 3,
    "department": "CSE"
}

response = requests.get(
    url,
    params=params,
    timeout=10
)

print(response.url)
```

The library handles URL encoding.

### Comparison

| Path Parameter | Query Parameter |
|---|---|
| Identifies a resource | Modifies or filters a request |
| Usually part of the path | Appears after `?` |
| Example: `/students/101` | Example: `/students?semester=3` |

---

# 8. Request Headers and Authentication 🔐

APIs often require additional information to process a request.

This information is commonly supplied through HTTP headers.

Example:

```http
GET /profile HTTP/1.1
Host: api.example.com
Authorization: Bearer ACCESS_TOKEN
Accept: application/json
```

## 8.1 Bearer Token Authentication

A bearer token is a credential that grants access to an API according to the server's security policy.

Example:

```python
import requests

token = "YOUR_ACCESS_TOKEN"

headers = {
    "Authorization": f"Bearer {token}",
    "Accept": "application/json"
}

response = requests.get(
    "https://api.example.com/profile",
    headers=headers,
    timeout=10
)

print(response.status_code)
```

This example uses a placeholder token.

Never publish a real access token in a repository.

## 8.2 Environment Variables for Secrets

A safer approach is to retrieve credentials from environment variables.

```python
import os
import requests

token = os.getenv("API_TOKEN")

if not token:
    raise RuntimeError(
        "API_TOKEN environment variable is missing"
    )

headers = {
    "Authorization": f"Bearer {token}"
}

response = requests.get(
    "https://api.example.com/profile",
    headers=headers,
    timeout=10
)

print(response.status_code)
```

Set an environment variable in PowerShell:

```powershell
$env:API_TOKEN="your-token"
```

On Linux or macOS:

```bash
export API_TOKEN="your-token"
```

### Important security rules

- Never hardcode production secrets.
- Never commit `.env` files containing credentials.
- Never print tokens in application logs.
- Use HTTPS.
- Apply least-privilege access.
- Rotate compromised credentials.

## 8.3 Other Authentication Mechanisms

APIs may use:

| Mechanism | Description |
|---|---|
| API Key | A key identifying or authorising an application |
| Bearer Token | A token presented in an Authorization header |
| Basic Authentication | Username and password encoded in Base64 |
| OAuth 2.0 | An authorisation framework |
| Session Authentication | Authentication using session credentials |

Base64 is encoding, not encryption.

Basic Authentication should be protected by HTTPS.

OAuth 2.0 is an authorisation framework; OpenID Connect adds an identity layer on top of it.

---

# 9. API Pagination 📚

Imagine an API contains 100,000 student records.

Should the server return all records in one response?

Usually, that would be inefficient.

Instead, APIs commonly use pagination.

Pagination divides a large collection into smaller portions.

## 9.1 Page-Based Pagination

Example:

```text
/students?page=1&limit=20
```

Meaning:

- Page 1.
- 20 records per page.

Python:

```python
import requests

url = "https://api.example.com/students"

params = {
    "page": 1,
    "limit": 20
}

response = requests.get(
    url,
    params=params,
    timeout=10
)

print(response.status_code)
```

## 9.2 Offset-Based Pagination

Example:

```text
/students?offset=40&limit=20
```

This requests a portion of the collection beginning at offset 40.

## 9.3 Cursor-Based Pagination

Some APIs return a cursor representing the position from which the next page should be retrieved.

Example response:

```json
{
    "data": [
        {
            "id": 101,
            "name": "Aman"
        }
    ],
    "next_cursor": "abc123"
}
```

The next request may use:

```text
/students?cursor=abc123
```

Cursor-based pagination can work better for changing datasets, depending on how the API implements it.

### Engineering lesson

Always follow the pagination contract documented by the API.

Do not assume every API uses `page`, `offset` or `cursor` in the same way.

---

# 10. Rate Limiting 🚦

APIs may restrict how frequently a client can send requests.

This mechanism is called rate limiting.

Example:

```text
100 requests per minute
```

If the client exceeds the allowed limit, the API may return:

```http
HTTP/1.1 429 Too Many Requests
```

A response may also include:

```http
Retry-After: 30
```

This can indicate how long the client should wait before retrying.

### Why does rate limiting exist?

- Protect backend resources.
- Prevent excessive traffic.
- Reduce abuse.
- Maintain service availability.
- Provide fair resource allocation.

### Python example

```python
import requests

response = requests.get(
    "https://api.example.com/data",
    timeout=10
)

if response.status_code == 429:

    retry_after = response.headers.get(
        "Retry-After"
    )

    print("Rate limit reached.")

    if retry_after:
        print("Retry after:", retry_after)
```

Production retry handling should respect the server's rate-limit policy.

Avoid creating aggressive retry loops. They can make an overloaded service even less healthy.

---

# 11. API Error Handling in Python ⚠️

External APIs can fail for multiple reasons.

Examples:

- DNS resolution failure.
- Connection timeout.
- Authentication failure.
- Resource not found.
- Rate limiting.
- Invalid JSON.
- Server error.

A professional API client must handle these situations.

## 11.1 Basic Error Handling

```python
import requests

url = "https://api.example.com/students"

try:

    response = requests.get(
        url,
        timeout=10
    )

    response.raise_for_status()

    data = response.json()

    print(data)

except requests.exceptions.Timeout:

    print("Request timed out.")

except requests.exceptions.ConnectionError:

    print("Unable to connect.")

except requests.exceptions.HTTPError as error:

    print("HTTP error:", error)

except requests.exceptions.JSONDecodeError:

    print("Invalid JSON response.")

except requests.exceptions.RequestException as error:

    print("Request failed:", error)
```

### What does `raise_for_status()` do?

It raises an HTTP-related exception for unsuccessful HTTP responses, generally 4xx and 5xx.

Without it, a response with status code 404 may simply be returned as a normal response object.

## 11.2 Error Categories

| Error | Possible Cause |
|---|---|
| Timeout | Server too slow or network delay |
| ConnectionError | Connection could not be established |
| 400 | Invalid request |
| 401 | Authentication failure |
| 403 | Access denied |
| 404 | Resource not found |
| 429 | Rate limit exceeded |
| 500 | Server error |
| JSONDecodeError | Invalid JSON response |

### Important

An HTTP error and a network error are different.

A 404 response means the server successfully communicated an HTTP result.

A connection failure may mean the client never established communication with the server.

---

# 12. Building a Reusable API Client 🧩

Instead of repeating request code throughout a project, create reusable functions.

Let's build a small API client.

```python
import requests


class APIClient:

    def __init__(self, base_url):

        self.base_url = base_url.rstrip("/")

        self.session = requests.Session()

        self.session.headers.update({
            "Accept": "application/json"
        })

    def get(self, endpoint, params=None):

        url = f"{self.base_url}/{endpoint.lstrip('/')}"

        response = self.session.get(
            url,
            params=params,
            timeout=10
        )

        response.raise_for_status()

        return response.json()

    def post(self, endpoint, payload):

        url = f"{self.base_url}/{endpoint.lstrip('/')}"

        response = self.session.post(
            url,
            json=payload,
            timeout=10
        )

        response.raise_for_status()

        return response.json()

    def close(self):

        self.session.close()


client = APIClient("https://api.example.com")

try:

    students = client.get("/students")

    print(students)

finally:

    client.close()
```

### Understanding the architecture

#### `requests.Session()`

A Session object provides persistent configuration and can reuse connections where possible.

It can store:

- Common headers.
- Authentication configuration.
- Cookies.
- Connection pooling.

#### `base_url`

Avoids repeating the same API base URL.

#### `get()`

Provides reusable GET request functionality.

#### `post()`

Provides reusable POST request functionality.

#### `close()`

Closes the session and releases associated resources.

### Why is this better?

Without a reusable client, every function may implement its own:

- URL construction.
- Headers.
- Timeout configuration.
- Error handling.
- Authentication.

That creates duplication.

Reusable API clients improve consistency and maintainability.

**Industry connection:** Many backend and integration projects use dedicated client classes or service modules for external APIs.

---

# 13. API Testing and Documentation 🧪

API development is not complete just because one request succeeds.

You must verify the API contract and test different response scenarios.

## 13.1 What Is an API Contract?

An API contract defines how a client and server are expected to communicate.

It may specify:

- Endpoints.
- HTTP methods.
- Request parameters.
- Headers.
- Authentication.
- Request body structure.
- Response schema.
- Status codes.
- Error responses.

Example:

```text
Endpoint:
GET /students/{student_id}

Success:
200 OK

Not Found:
404 Not Found

Authentication:
Bearer Token

Response:
JSON
```

## 13.2 OpenAPI

OpenAPI is a specification for describing HTTP APIs.

It helps document:

- Endpoints.
- Methods.
- Parameters.
- Request bodies.
- Responses.
- Security schemes.

FastAPI can automatically generate OpenAPI documentation for an application.

Common documentation interfaces include:

```text
/docs
/redoc
```

Their availability depends on how the application is configured.

## 13.3 API Testing Tools

Common tools:

- Python `requests`.
- `pytest`.
- Postman.
- Insomnia.
- curl.
- OpenAPI-based tools.

Testing should cover:

1. Successful responses.
2. Invalid input.
3. Missing authentication.
4. Insufficient permissions.
5. Missing resources.
6. Rate limiting.
7. Server errors.
8. Timeout behaviour.

---

# 14. Industry Reality Check 🏢🔥

## Scenario: The Mobile Application Shows Old Student Information

**This is a hypothetical engineering simulation, not a claim about a real company incident.**

Imagine a college management application.

The backend has updated a student's semester from 3 to 4.

But the mobile application still displays semester 3.

The development team initially assumes that the backend update failed.

A professional engineer investigates the entire API flow.

## Step 1 — Verify the Backend Data

Check the database or backend service.

Is the student's semester actually updated?

If not, investigate the update operation.

## Step 2 — Inspect the API Request

Example:

```http
PATCH /students/101
Content-Type: application/json

{
    "semester": 4
}
```

Verify:

- Correct endpoint.
- Correct method.
- Correct request body.
- Correct content type.

## Step 3 — Inspect the Response

Possible response:

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
    "id": 101,
    "semester": 4
}
```

If the response contains semester 4, the backend may have processed the update successfully.

## Step 4 — Inspect the Mobile Client

Does the mobile application:

- Parse the correct JSON field?
- Update its local application state?
- Refresh cached information?
- Display the latest response?

A successful API request does not automatically guarantee that the frontend displays the updated information.

## Step 5 — Inspect Caching

The application or an intermediary cache may be serving an older representation.

Investigate:

- HTTP caching headers.
- Application-level caches.
- Local database state.
- Cache invalidation.
- Refresh behaviour.

## Step 6 — Verify the API Contract

Maybe the backend returns:

```json
{
    "semester": 4
}
```

But the frontend expects:

```json
{
    "current_semester": 4
}
```

This is a contract mismatch.

The client and server must agree on field names and data types.

## Root-Cause Analysis

| Layer | Possible Problem | Investigation |
|---|---|---|
| Database | Update not persisted | Database inspection |
| Backend | Update logic incorrect | Application logs |
| API request | Incorrect payload | Request inspection |
| API response | Wrong field or value | Response inspection |
| Client | Incorrect JSON parsing | Client debugging |
| Cache | Old representation | Cache investigation |
| UI | State not refreshed | Frontend debugging |

### Engineering Lesson

API integration requires more than successful HTTP communication.

It requires agreement between client and server about data formats, operations, authentication and behaviour.

**A successful status code is evidence of an HTTP result, not proof that the complete user workflow is correct.** 🧠

---

# 15. Practical Laboratory 🧪

Now let's convert the concepts into coding exercises.

## Lab 1 — Fetch JSON Data

Write a Python program that:

1. Sends a GET request.
2. Checks the HTTP status.
3. Parses the JSON response.
4. Prints selected fields.
5. Handles request exceptions.

Suggested public testing endpoint:

```text
https://httpbin.org/json
```

## Lab 2 — Query Parameters

Use:

```text
https://httpbin.org/get
```

Send:

```python
params = {
    "name": "Aman",
    "course": "CSE",
    "semester": 3
}
```

Print the final URL and JSON response.

## Lab 3 — POST JSON Data

Use:

```text
https://httpbin.org/post
```

Send a JSON object.

Verify that the response contains the submitted information.

## Lab 4 — Authentication Simulation

Create a Python function that:

- Reads an API token from an environment variable.
- Adds the token to an Authorization header.
- Sends an HTTP request.
- Handles missing credentials.

Do not use real credentials in the exercise.

## Lab 5 — Pagination

Create a function that:

- Requests one page.
- Reads the next-page information.
- Requests subsequent pages.
- Stops when no next page exists.

Use a mock response or an API whose pagination contract is documented.

---

# 16. Mini Project — GitHub Repository Explorer 🐙

Now let's create something practical!

We'll use the public GitHub REST API to retrieve repository information.

This project demonstrates how an actual developer tool can consume an external REST API.

## Project Objective

Create a Python command-line application that accepts a GitHub username and displays public repository information.

Public repository information can generally be accessed without an authentication token, subject to API rate limits and endpoint policies.

## Step 1 — Create Project

```text
github-explorer/
│
├── main.py
├── requirements.txt
└── README.md
```

## Step 2 — Install Dependency

```bash
python -m pip install requests
```

`requirements.txt`:

```text
requests
```

## Step 3 — Write Application

`main.py`:

```python
import requests


BASE_URL = "https://api.github.com"


def fetch_repositories(username):

    url = f"{BASE_URL}/users/{username}/repos"

    params = {
        "per_page": 100,
        "sort": "updated"
    }

    headers = {
        "Accept": "application/vnd.github+json"
    }

    try:

        response = requests.get(
            url,
            params=params,
            headers=headers,
            timeout=10
        )

        response.raise_for_status()

        repositories = response.json()

        if not isinstance(repositories, list):
            raise ValueError(
                "Unexpected API response format"
            )

        return repositories

    except requests.exceptions.Timeout:

        print("Request timed out.")

    except requests.exceptions.HTTPError as error:

        print("HTTP error:", error)

    except requests.exceptions.RequestException as error:

        print("Network error:", error)

    except ValueError as error:

        print("Data error:", error)

    return None


def display_repositories(repositories):

    if not repositories:

        print("No public repositories found.")

        return

    print("\nGitHub Repository Explorer")
    print("=" * 40)

    for repository in repositories:

        name = repository.get("name", "Unknown")

        description = (
            repository.get("description")
            or "No description"
        )

        stars = repository.get("stargazers_count", 0)

        language = (
            repository.get("language")
            or "Not specified"
        )

        url = repository.get("html_url", "")

        print(f"\nRepository: {name}")
        print(f"Description: {description}")
        print(f"Language: {language}")
        print(f"Stars: {stars}")
        print(f"URL: {url}")


def main():

    username = input(
        "Enter GitHub username: "
    ).strip()

    if not username:

        print("Username cannot be empty.")

        return

    repositories = fetch_repositories(username)

    if repositories is not None:

        display_repositories(repositories)


if __name__ == "__main__":

    main()
```

## Step 4 — Run

```bash
python main.py
```

Enter a public GitHub username.

The application fetches repository information and displays:

- Repository name.
- Description.
- Programming language.
- Star count.
- Repository URL.

### Engineering observations

This project uses:

- REST API.
- HTTP GET.
- Query parameters.
- Request headers.
- JSON parsing.
- Exception handling.
- Functions.
- API response validation.
- External service integration.

### Limitations

This example fetches only one page of results.

A production repository explorer should implement pagination, more detailed validation and appropriate rate-limit handling.

If the application requires higher API limits or private repository access, it must use the appropriate GitHub authentication mechanism and permissions.

---

# 17. API Design Best Practices 🏗️

When building or consuming APIs, follow these principles.

## 17.1 Use Consistent Resource Naming

Prefer:

```text
/users
/users/101
/orders
/orders/501
```

## 17.2 Use Appropriate HTTP Methods

Use GET for retrieval, POST for creation or processing, PUT for replacement, PATCH for partial updates and DELETE for deletion.

## 17.3 Use Meaningful Status Codes

Do not return `200 OK` for every situation.

Use appropriate status codes to communicate the result.

## 17.4 Validate Inputs

Validate data received from external clients.

Never assume request data is correct.

## 17.5 Implement Authentication and Authorisation

Authentication answers:

**Who is making the request?**

Authorisation answers:

**What is that requester allowed to do?**

They are related but different security concerns.

## 17.6 Document the API

Document endpoints, request formats, response formats and errors.

## 17.7 Version APIs When Needed

Example:

```text
/api/v1/students
/api/v2/students
```

Versioning can help maintain compatibility when an API undergoes breaking changes.

## 17.8 Handle Failures Gracefully

Use:

- Timeouts.
- Bounded retries.
- Error handling.
- Rate-limit awareness.
- Logging.
- Monitoring.

## 17.9 Avoid Exposing Internal Errors

Do not expose database credentials, stack traces or internal infrastructure details in public API responses.

## 17.10 Maintain Backward Compatibility

When changing an API contract, consider existing clients.

A change that breaks an older mobile application can create serious production problems.

---

# 18. Performance and Engineering Trade-offs ⚖️

| Design Choice | Advantage | Trade-off |
|---|---|---|
| JSON | Human-readable and widely supported | Can be larger than compact binary formats |
| Pagination | Reduces response size | Requires multiple requests |
| Connection pooling | Reduces repeated connection setup | Requires lifecycle management |
| Caching | Reduces latency and server load | Requires cache invalidation strategy |
| Retries | Handles temporary failures | Can duplicate effects or increase load |
| API versioning | Supports compatibility | Increases maintenance |
| Authentication | Controls access | Adds credential and token management |
| Rate limiting | Protects services | Can restrict high-volume clients |

### Professional lesson

There is no universally perfect API design.

Engineering requires balancing:

- Reliability.
- Security.
- Performance.
- Maintainability.
- Compatibility.
- Operational cost.

---

# 19. AKTU Examination Preparation 🎓

## 19.1 Important Definitions

**API:** An interface that allows software components to interact through defined operations and rules.

**Web API:** An API exposed over web communication protocols, commonly HTTP or HTTPS.

**REST:** An architectural style for designing distributed networked applications.

**REST Resource:** A conceptual entity or information object exposed by an API.

**Endpoint:** A network-accessible location through which an API operation is performed.

**JSON:** A lightweight text-based data-interchange format.

**API Authentication:** A process used to verify or establish the identity of a client.

**Pagination:** A technique for dividing large result sets into smaller portions.

**Rate Limiting:** A mechanism that restricts the frequency or volume of requests.

**API Contract:** A description of the expected request and response behaviour of an API.

## 19.2 Important AKTU Questions

### Short Answer Questions

1. Define API.
2. What is a Web API?
3. Define REST.
4. What is a REST resource?
5. Differentiate between an endpoint and a resource.
6. What is JSON?
7. Define API authentication.
8. What is pagination?
9. What is rate limiting?
10. What is OpenAPI?

### Long Answer Questions

1. Explain REST architecture and its constraints.
2. Explain the working of a REST API with a diagram.
3. Explain HTTP methods used in REST APIs.
4. Explain JSON data exchange between Python and REST APIs.
5. Explain API authentication mechanisms.
6. Explain pagination and rate limiting.
7. Describe API error handling in Python.
8. Explain the importance of API contracts and documentation.

### Programming Questions

1. Write a Python program to consume a REST API.
2. Write a Python program to send a GET request.
3. Write a program to send JSON data using POST.
4. Write a Python program to parse a JSON response.
5. Write a program to handle API exceptions.
6. Develop a simple API-based repository explorer.

---

# 20. Interview Preparation 💼

### Q1. What is an API?

An API defines how software components interact through a set of operations, interfaces and rules.

### Q2. What is REST?

REST is an architectural style for designing distributed systems using constraints such as statelessness, client-server separation and a uniform interface.

### Q3. What is the difference between REST and HTTP?

REST is an architectural style.

HTTP is a network application protocol.

REST APIs commonly use HTTP, but REST and HTTP are not interchangeable terms.

### Q4. What is the difference between PUT and PATCH?

PUT generally replaces the target resource state.

PATCH applies partial modifications.

### Q5. What is JSON parsing?

JSON parsing converts JSON text into corresponding programming-language data structures.

In Python, `response.json()` parses a JSON response using the Requests library.

### Q6. Why should API requests use timeouts?

Timeouts prevent applications from waiting indefinitely and help manage network resource usage.

### Q7. What is an API token?

An API token is a credential used to identify or authorise a client according to the API's security model.

### Q8. What is pagination?

Pagination divides a large collection of results into smaller portions that can be retrieved separately.

### Q9. What is rate limiting?

Rate limiting restricts request frequency or volume to protect service availability and resources.

### Q10. What is an API contract?

An API contract specifies expected endpoints, methods, parameters, request formats, response formats and error behaviour.

### Q11. What is the difference between authentication and authorisation?

Authentication establishes identity.

Authorisation determines permitted actions.

### Q12. Why is `requests.Session()` useful?

It provides persistent request configuration and can reuse connections through connection pooling.

---

# 21. Multiple Choice Questions 📝

**Q1. What does API stand for?**

A. Application Programming Interface  
B. Application Processing Internet  
C. Advanced Programming Integration  
D. Automated Program Instruction  

**Answer:** A

**Q2. What does REST stand for?**

A. Remote Execution System Technology  
B. Representational State Transfer  
C. Resource Exchange Software Technology  
D. Reliable External Service Transfer  

**Answer:** B

**Q3. Which format is commonly used for REST API data exchange?**

A. EXE  
B. JSON  
C. DLL  
D. MP3  

**Answer:** B

**Q4. Which HTTP method is generally used to retrieve a resource?**

A. POST  
B. DELETE  
C. GET  
D. PATCH  

**Answer:** C

**Q5. Which Requests method parses JSON response data?**

A. `response.text()`  
B. `response.json()`  
C. `response.parse()`  
D. `response.convert()`  

**Answer:** B

**Q6. Which status code indicates that a request was not authenticated successfully?**

A. 200  
B. 201  
C. 401  
D. 500  

**Answer:** C

**Q7. Which status code commonly indicates rate limiting?**

A. 301  
B. 404  
C. 429  
D. 503  

**Answer:** C

**Q8. Which REST constraint requires each request to contain the necessary context?**

A. Layered system  
B. Statelessness  
C. Code on demand  
D. Cacheability  

**Answer:** B

**Q9. Which Python object can reuse HTTP connections?**

A. `requests.Session()`  
B. `json.Session()`  
C. `socket.Session()`  
D. `urllib.Session()`  

**Answer:** A

**Q10. What does OpenAPI describe?**

A. Python syntax  
B. HTTP API structure and operations  
C. Operating system scheduling  
D. Database indexing  

**Answer:** B

---

# 22. Engineering Challenges 🧩

## Beginner

1. Explain API with a real-world example.
2. Fetch JSON data using Python.
3. Display selected fields from an API response.
4. Send query parameters using Requests.
5. Explain the difference between a resource and an endpoint.

## Intermediate

1. Build a Python REST API client.
2. Implement token-based authentication.
3. Handle HTTP errors and invalid JSON.
4. Implement page-based pagination.
5. Build an API-based weather or repository explorer.

## Advanced

1. Design a reusable API client with session management.
2. Implement retry handling with exponential backoff.
3. Build a client that handles rate limits.
4. Design a versioned REST API contract.
5. Write automated tests for successful and failed API responses.

---

# 23. Career Connection — REST APIs in Real Engineering 🚀

REST APIs are central to modern software engineering.

| Engineering Domain | API Usage |
|---|---|
| Android Development | Mobile-to-backend communication |
| Backend Development | Service interfaces |
| Cloud Engineering | Cloud service integration |
| DevOps | Deployment and monitoring APIs |
| Cybersecurity | Authentication and access control |
| AI Engineering | Model inference APIs |
| Data Engineering | External data ingestion |
| Distributed Systems | Service-to-service communication |

### Connection to Android and Linux Systems

Consider an Android application.

The frontend communicates with a backend through HTTP APIs.

The backend may communicate with:

- Authentication services.
- Databases.
- Cloud storage.
- Notification services.
- Other backend services.

Understanding APIs allows you to investigate the complete communication path.

Later, when exploring Android architecture and AOSP, these concepts will help you understand network-dependent application behaviour and service integration.

### Your Learning Progression

```text
Python Fundamentals
        |
        v
Computer Networking
        |
        v
HTTP & REST APIs
        |
        v
API Integration
        |
        v
Backend Development
        |
        v
Android Application Architecture
        |
        v
Distributed Systems
```

This is how programming fundamentals connect with real software engineering. 🔥

---

# 24. Chapter Completion Checklist ✅

## Concepts

- [ ] Define an API.
- [ ] Explain Web APIs.
- [ ] Explain REST architecture.
- [ ] Understand REST constraints.
- [ ] Differentiate resources and endpoints.
- [ ] Understand HTTP methods in API design.
- [ ] Understand JSON data exchange.
- [ ] Differentiate path and query parameters.
- [ ] Understand authentication and authorisation.
- [ ] Understand pagination.
- [ ] Understand rate limiting.
- [ ] Understand API contracts.
- [ ] Understand OpenAPI documentation.

## Python Implementation

- [ ] Send GET requests.
- [ ] Send POST requests.
- [ ] Send PUT and PATCH requests.
- [ ] Send DELETE requests.
- [ ] Parse JSON responses.
- [ ] Send request headers.
- [ ] Use environment variables for credentials.
- [ ] Handle API errors.
- [ ] Configure timeouts.
- [ ] Implement a reusable API client.
- [ ] Build the GitHub Repository Explorer.

---

# 25. Final Revision — The Complete API Communication Flow 🧠

Let's connect everything.

Suppose a Python application wants to retrieve a student's information.

```text
       PYTHON APPLICATION
                |
                v
          API CLIENT
                |
                v
        HTTP GET REQUEST
                |
                v
       AUTHENTICATION DATA
                |
                v
           REST API
                |
                v
        REQUEST VALIDATION
                |
                v
        BACKEND PROCESSING
                |
                v
            DATABASE
                |
                v
          JSON RESPONSE
                |
                v
        PYTHON JSON PARSER
                |
                v
        APPLICATION DATA
```

Every component has a specific responsibility.

- API defines the interface.
- REST provides architectural constraints.
- HTTP transports requests and responses.
- Authentication establishes client identity or credentials.
- JSON represents exchanged data.
- Python processes the response.
- Error handling makes the integration resilient.

**This is the foundation of API-driven software development.** 🌐

---

# 26. References & Further Learning 📚

1. Python Requests Documentation:  
   https://requests.readthedocs.io/

2. Python JSON Documentation:  
   https://docs.python.org/3/library/json.html

3. MDN HTTP Documentation:  
   https://developer.mozilla.org/en-US/docs/Web/HTTP

4. REST Architectural Style — Roy Fielding:  
   https://ics.uci.edu/~fielding/pubs/dissertation/top.htm

5. OpenAPI Specification:  
   https://spec.openapis.org/oas/latest.html

6. GitHub REST API Documentation:  
   https://docs.github.com/en/rest

7. HTTP Semantics — RFC 9110:  
   https://www.rfc-editor.org/rfc/rfc9110

8. HTTP Caching — RFC 9111:  
   https://www.rfc-editor.org/rfc/rfc9111

9. OAuth 2.0 — RFC 6749:  
   https://www.rfc-editor.org/rfc/rfc6749

---

# 🎉 CHAPTER 36 COMPLETED!

Yaar, ab ek important milestone achieve ho gaya! 😎🔥

Chapter 35 mein humne samjha ki computers network par communicate kaise karte hain.

Chapter 36 mein humne seekha ki Python applications external services ke saath APIs ke through kaise interact karti hain.

Ab tum:

- External API se data fetch kar sakte ho. 🌐
- JSON responses process kar sakte ho. 📄
- Authentication headers use kar sakte ho. 🔐
- API errors diagnose kar sakte ho. 🕵️
- Reusable API clients develop kar sakte ho. 🐍
- GitHub API se real repository information retrieve kar sakte ho. 🐙

Aur sabse important baat:

**Ab tum sirf isolated Python programs nahi bana rahe. Tum interconnected software systems develop karne ki direction mein move kar rahe ho!** 🚀

## NEXT UP — CHAPTER 37: DATABASE PROGRAMMING 🗄️

Agla chapter aur bhi interesting hoga!

Python applications ko persistent data store karna hoga. Hum seekhenge:

- Database fundamentals.
- Relational databases.
- SQL integration.
- SQLite with Python.
- CRUD operations.
- Database connections.
- Transactions.
- SQL injection prevention.
- Database-backed applications.

**Meeting adjourned! API response aa gaya, JSON parse ho gaya, aur application successful!** 😂💻🔥
