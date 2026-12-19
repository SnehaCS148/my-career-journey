# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 28 — Fetch API, HTTP & REST API Integration

> 🎯 **Internship Day 28:** Connecting JavaScript Applications to Real Backend Services  
> 🧑‍💻 **Focus:** APIs, HTTP, REST, Fetch API, Request/Response, JSON, HTTP Methods, Status Codes, Headers, Error Handling  
> 🏢 **Engineering Goal:** Build JavaScript applications that communicate reliably with backend servers.

---

# 🗺️ 1. Why Do We Need APIs?

Imagine building a student management application.

The application needs to display:

- 👤 Student profiles.
- 📚 Course information.
- 📊 Attendance records.
- 📝 Examination results.
- 🔐 Login information.

Where does this information come from?

A frontend application usually cannot directly access the university's private database.

Instead, it communicates with a backend server.

### Basic Architecture

```text
        USER
         |
         v
   FRONTEND APPLICATION
      HTML/CSS/JS
         |
         | HTTP Request
         v
     BACKEND SERVER
         |
         v
      DATABASE
         |
         v
     BACKEND SERVER
         |
         | HTTP Response
         v
   FRONTEND APPLICATION
         |
         v
   DISPLAY INFORMATION
```

### Example

A student opens the dashboard.

The frontend sends a request:

```text
GET /api/students/101
```

The backend retrieves the student information and returns:

```json
{
    "id": 101,
    "name": "Aman",
    "branch": "CSE",
    "semester": 3
}
```

The frontend processes this response and displays the information.

### Important Concept

An **API (Application Programming Interface)** defines how different software components communicate.

In web development, APIs commonly allow frontend applications to communicate with backend services over HTTP.

---

# 🌐 2. What Is HTTP?

HTTP stands for:

**Hypertext Transfer Protocol.**

It is an application-layer protocol used for communication between clients and servers.

Examples of HTTP communication:

- Loading a webpage.
- Retrieving student information.
- Sending login credentials.
- Uploading a document.
- Updating a profile.

### Client-Server Model

```text
       CLIENT
    Browser / App
         |
         | HTTP Request
         |
         v
       SERVER
    Backend System
         |
         | HTTP Response
         |
         v
       CLIENT
```

### Components of HTTP Communication

An HTTP request generally contains:

1. Request method.
2. URL.
3. Headers.
4. Optional body.

An HTTP response generally contains:

1. Status code.
2. Headers.
3. Optional body.

### Example HTTP Request

```http
GET /api/students/101 HTTP/1.1
Host: example.com
Accept: application/json
```

### Example HTTP Response

```http
HTTP/1.1 200 OK
Content-Type: application/json

{
    "id": 101,
    "name": "Aman"
}
```

### Important

HTTP is a stateless protocol.

Each request is interpreted independently at the protocol level.

Applications can maintain user sessions using mechanisms such as cookies, tokens, and server-side session storage.

---

# 🔐 3. Understanding HTTPS

HTTPS stands for:

**Hypertext Transfer Protocol Secure.**

It uses HTTP over a secure TLS connection.

### HTTP vs HTTPS

| HTTP | HTTPS |
|---|---|
| Does not provide TLS protection | Uses TLS |
| Data is not protected by TLS encryption | Protects data in transit using TLS |
| Vulnerable to network interception and modification | Provides confidentiality and integrity protections |
| Uses `http://` | Uses `https://` |

### Example

HTTP:

```text
http://example.com/api/students
```

HTTPS:

```text
https://example.com/api/students
```

### Why Is HTTPS Important?

Imagine a student logging into a university portal.

The application sends authentication information to the server.

Without a secure transport connection, sensitive information could be exposed or modified by an attacker on the network.

HTTPS helps protect communication between the client and server.

### Engineering Rule

Use HTTPS for production APIs, especially when transmitting authentication credentials or personal information.

---

# 🧩 4. What Is a REST API?

REST stands for:

**Representational State Transfer.**

REST is an architectural style for designing networked applications.

A REST-style API commonly exposes resources through URLs and uses HTTP methods to operate on those resources.

### Example: Student Resource

```text
/api/students
```

This endpoint represents the student collection.

Individual student:

```text
/api/students/101
```

### Common REST Operations

| Operation | HTTP Method | Endpoint |
|---|---|---|
| Retrieve all students | GET | `/api/students` |
| Retrieve one student | GET | `/api/students/101` |
| Create student | POST | `/api/students` |
| Replace student | PUT | `/api/students/101` |
| Partially update student | PATCH | `/api/students/101` |
| Delete student | DELETE | `/api/students/101` |

### Visual Representation

```text
              STUDENT API
                   |
          ┌────────┴────────┐
          |                 |
          v                 v
      COLLECTION         RESOURCE
     /students         /students/101
          |                 |
          v                 v
       GET/POST       GET/PUT/PATCH/DELETE
```

### Important REST Principles

A REST-style architecture commonly follows these principles:

1. Client-server separation.
2. Stateless communication.
3. Cacheability where appropriate.
4. Uniform interface.
5. Layered system.
6. Code-on-demand as an optional constraint.

### Important Distinction

Not every HTTP API is RESTful.

An API can use HTTP without strictly following REST architectural constraints.

---

# 📦 5. Understanding JSON in API Communication

In Chapter 23, we studied JSON.

JSON is commonly used to exchange structured information between frontend and backend systems.

### Example JSON

```json
{
    "id": 101,
    "name": "Aman",
    "branch": "CSE",
    "semester": 3,
    "subjects": [
        "DSA",
        "OS",
        "JavaScript"
    ]
}
```

### Why JSON?

- Lightweight.
- Human-readable.
- Language-independent.
- Supported by JavaScript and many backend languages.
- Suitable for structured data exchange.

### JSON vs JavaScript Object

JavaScript object:

```javascript
const student = {
    name: "Aman",
    semester: 3
};
```

JSON:

```json
{
    "name": "Aman",
    "semester": 3
}
```

JSON is a text format, not a JavaScript object.

To convert JSON text into a JavaScript value:

```javascript
const student = JSON.parse(jsonText);
```

To convert a JavaScript value into JSON text:

```javascript
const jsonText = JSON.stringify(student);
```

---

# ⚙️ 6. Understanding HTTP Methods

HTTP methods indicate the intended operation for a resource.

The most commonly used methods in REST-style APIs are:

- GET
- POST
- PUT
- PATCH
- DELETE

## 6.1 GET

Used to retrieve information.

Example:

```http
GET /api/students/101
```

JavaScript example:

```javascript
fetch("https://example.com/api/students/101");
```

GET requests should not be used to perform ordinary resource modifications.

## 6.2 POST

Used to submit data, commonly to create a resource or initiate an operation.

Example:

```http
POST /api/students
```

Request body:

```json
{
    "name": "Aman",
    "branch": "CSE"
}
```

## 6.3 PUT

Used to create or replace the state of a resource at a specified URI, depending on the API design.

Example:

```http
PUT /api/students/101
```

Request body:

```json
{
    "name": "Aman Singh",
    "branch": "CSE",
    "semester": 4
}
```

## 6.4 PATCH

Used for partial modification of a resource.

Example:

```http
PATCH /api/students/101
```

Request body:

```json
{
    "semester": 4
}
```

## 6.5 DELETE

Used to request deletion of a resource.

Example:

```http
DELETE /api/students/101
```

### Complete Comparison

| Method | Purpose | Request Body Commonly Used? |
|---|---|---|
| GET | Retrieve data | Usually no |
| POST | Create or submit data | Yes |
| PUT | Replace resource | Yes |
| PATCH | Partially update resource | Yes |
| DELETE | Delete resource | Usually no, though protocol and API implementations may support one |

### Important HTTP Properties

| Method | Safe? | Idempotent? |
|---|---|---|
| GET | Yes | Yes |
| POST | No | Not generally |
| PUT | No | Yes |
| PATCH | Not necessarily | Not necessarily |
| DELETE | No | Yes |

**Safe** means the method is intended not to modify the target resource's state.

**Idempotent** means repeating the same request has the same intended effect on server state as making it once.

For example, deleting an already deleted resource should not produce an additional deletion effect, even if the response differs.

---

# 📡 7. What Is the Fetch API?

The Fetch API provides an interface for making HTTP requests from JavaScript.

It is commonly used in browsers to communicate with web servers.

### Basic Syntax

```javascript
fetch(url);
```

The `fetch()` function returns a Promise that fulfils with a `Response` object when a response becomes available.

### Example

```javascript
fetch("https://jsonplaceholder.typicode.com/users")

    .then((response) => {

        console.log(response);

    });
```

The response contains information about the HTTP response.

But there is an important detail.

The response body has not necessarily been parsed into JSON.

For that, we use:

```javascript
response.json();
```

### Complete Example

```javascript
fetch("https://jsonplaceholder.typicode.com/users")

    .then((response) => {

        return response.json();

    })

    .then((users) => {

        console.log(users);

    })

    .catch((error) => {

        console.error(error);

    });
```

### Execution Flow

```text
fetch(url)
    |
    v
HTTP Request Sent
    |
    v
Server Processes Request
    |
    v
Response Received
    |
    v
response.json()
    |
    v
JSON Parsed
    |
    v
JavaScript Data
```

### Important

`response.json()` is asynchronous and returns a Promise.

Therefore, it must be awaited or handled using Promise methods.

---

# 🧠 8. Understanding the Response Object

The Fetch API returns a Response object.

Important properties and methods include:

| Property / Method | Purpose |
|---|---|
| `response.status` | HTTP status code |
| `response.statusText` | Status text where available |
| `response.ok` | Indicates status in the 200–299 range |
| `response.headers` | Response headers |
| `response.url` | Response URL |
| `response.json()` | Reads and parses JSON |
| `response.text()` | Reads response body as text |
| `response.blob()` | Reads response body as a Blob |
| `response.arrayBuffer()` | Reads response body as an ArrayBuffer |

### Example

```javascript
async function getUsers() {

    const response = await fetch(
        "https://jsonplaceholder.typicode.com/users"
    );

    console.log(response.status);

    console.log(response.ok);

    console.log(response.headers);

}

getUsers();
```

### Understanding response.ok

If the server returns:

```text
200 OK
```

Then:

```javascript
response.ok === true
```

If the server returns:

```text
404 Not Found
```

Then:

```javascript
response.ok === false
```

### Critical Concept

Fetch normally does not reject its Promise just because the server returns an HTTP error status such as 404 or 500.

It usually fulfils with a Response object.

You must check `response.ok` or the status code yourself.

---

# 🚨 9. Understanding HTTP Status Codes

HTTP status codes communicate the outcome of a request.

They are grouped into five categories.

| Category | Range | Meaning |
|---|---|---|
| 1xx | 100–199 | Informational |
| 2xx | 200–299 | Successful |
| 3xx | 300–399 | Redirection |
| 4xx | 400–499 | Client error |
| 5xx | 500–599 | Server error |

### Important Status Codes

| Code | Name | Meaning |
|---|---|---|
| 200 | OK | Request succeeded |
| 201 | Created | Resource created |
| 202 | Accepted | Request accepted for processing |
| 204 | No Content | Request succeeded without response content |
| 301 | Moved Permanently | Permanent redirection |
| 302 | Found | Temporary redirection |
| 304 | Not Modified | Cached representation can be reused |
| 400 | Bad Request | Invalid request |
| 401 | Unauthorized | Authentication is required or invalid |
| 403 | Forbidden | Server refuses the request |
| 404 | Not Found | Resource not found |
| 405 | Method Not Allowed | HTTP method not supported for the resource |
| 409 | Conflict | Request conflicts with current resource state |
| 422 | Unprocessable Content | Request content cannot be processed |
| 429 | Too Many Requests | Rate limit exceeded |
| 500 | Internal Server Error | Server encountered an error |
| 502 | Bad Gateway | Invalid response from upstream server |
| 503 | Service Unavailable | Server temporarily unavailable |
| 504 | Gateway Timeout | Upstream server did not respond in time |

### Important Distinction

401 and 403 are not the same.

- **401:** Authentication is missing or invalid.
- **403:** The server understands the request but refuses authorization.

### Engineering Example

A student tries to access an administrator-only endpoint.

The server may return:

```http
HTTP/1.1 403 Forbidden
```

The user may be authenticated but lacks the required permission.

---

# 🧪 10. Practical Lab — Fetch Your First API

We'll use JSONPlaceholder, a public fake REST API designed for learning and testing.

### API Endpoint

```text
https://jsonplaceholder.typicode.com/users
```

### JavaScript

```javascript
async function loadUsers() {

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const users = await response.json();

        console.log(users);

    } catch (error) {

        console.error("Request failed:", error.message);

    }

}

loadUsers();
```

### Explanation

**Step 1 — Send Request**

```javascript
const response = await fetch(url);
```

Sends an HTTP request.

**Step 2 — Check HTTP Status**

```javascript
if (!response.ok) {
    throw new Error(`HTTP Error: ${response.status}`);
}
```

Handles HTTP error responses explicitly.

**Step 3 — Parse JSON**

```javascript
const users = await response.json();
```

Converts the response body into JavaScript data.

**Step 4 — Display Data**

```javascript
console.log(users);
```

Displays the result.

### What Should You Observe?

The API returns an array of user objects.

Each object contains information such as:

- ID.
- Name.
- Username.
- Email.
- Address.
- Phone.
- Website.
- Company.

---

# 🖥️ 11. Display API Data in the DOM

Fetching information is only part of frontend development.

We also need to display it.

### HTML

```html
<h1>Student Directory</h1>

<p id="status">Loading students...</p>

<div id="studentList"></div>
```

### JavaScript

```javascript
const status = document.querySelector("#status");

const studentList = document.querySelector("#studentList");

async function loadStudents() {

    status.textContent = "Loading...";

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const students = await response.json();

        studentList.replaceChildren();

        students.forEach((student) => {

            const card = document.createElement("article");

            const heading = document.createElement("h2");

            const email = document.createElement("p");

            heading.textContent = student.name;

            email.textContent = student.email;

            card.append(heading, email);

            studentList.appendChild(card);

        });

        status.textContent = "Students loaded successfully";

    } catch (error) {

        status.textContent = "Unable to load students";

        console.error(error);

    }

}

loadStudents();
```

### Important Engineering Practices

- Use `textContent` for untrusted text.
- Handle network errors.
- Check HTTP status.
- Show loading feedback.
- Avoid unnecessary DOM updates.
- Keep API logic separate from presentation logic as the application grows.

---

# 📤 12. Sending Data Using POST

So far, we have retrieved data.

Now let's send data to a backend server.

The POST method is commonly used to create a resource.

### Basic Fetch Syntax

```javascript
fetch(url, {

    method: "POST",

    headers: {
        "Content-Type": "application/json"
    },

    body: JSON.stringify(data)

});
```

### Example

```javascript
async function createStudent() {

    const student = {

        name: "Aman",

        branch: "CSE",

        semester: 3

    };

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users",
            {

                method: "POST",

                headers: {

                    "Content-Type": "application/json"

                },

                body: JSON.stringify(student)

            }
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const result = await response.json();

        console.log("Created:", result);

    } catch (error) {

        console.error(error);

    }

}

createStudent();
```

### Understanding the Request

**Method:**

```javascript
method: "POST"
```

Specifies the HTTP method.

**Content-Type:**

```javascript
"Content-Type": "application/json"
```

Tells the server that the request body contains JSON.

**Body:**

```javascript
body: JSON.stringify(student)
```

Converts the JavaScript object into JSON text.

### Important

JSONPlaceholder simulates creation and returns a representative response.

It is a testing service, not a persistent student database. Do not expect created records to be permanently stored.

---

# 🔄 13. Updating Data Using PUT

PUT is generally used to replace the state of a resource.

### Example

```javascript
async function updateStudent() {

    const updatedStudent = {

        name: "Aman Singh",

        branch: "CSE",

        semester: 4

    };

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users/1",
            {

                method: "PUT",

                headers: {

                    "Content-Type": "application/json"

                },

                body: JSON.stringify(updatedStudent)

            }
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const result = await response.json();

        console.log(result);

    } catch (error) {

        console.error(error);

    }

}

updateStudent();
```

### Key Idea

PUT generally represents replacement of the target resource's state.

The exact behaviour depends on the API contract.

---

# 🩹 14. Updating Data Using PATCH

PATCH is used for partial modification.

Suppose we only need to change a student's semester.

### Example

```javascript
async function updateSemester() {

    const update = {

        semester: 4

    };

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users/1",
            {

                method: "PATCH",

                headers: {

                    "Content-Type": "application/json"

                },

                body: JSON.stringify(update)

            }
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const result = await response.json();

        console.log(result);

    } catch (error) {

        console.error(error);

    }

}

updateSemester();
```

### PUT vs PATCH

| PUT | PATCH |
|---|---|
| Generally replaces resource state | Applies partial modifications |
| Often sends complete representation | Often sends only changed fields |
| Idempotent by HTTP semantics | Not necessarily idempotent |

---

# 🗑️ 15. Deleting Data Using DELETE

DELETE requests deletion of a resource.

### Example

```javascript
async function deleteStudent() {

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users/1",
            {

                method: "DELETE"

            }
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        console.log("Delete request completed");

    } catch (error) {

        console.error(error);

    }

}

deleteStudent();
```

### Important

A successful DELETE request may return:

```text
204 No Content
```

When the response has no body, do not call `response.json()` unnecessarily.

Doing so can cause a parsing error.

---

# 🧠 16. Understanding Request Headers

HTTP headers provide additional information about requests and responses.

Examples:

- Content type.
- Accepted response format.
- Authentication information.
- Cache directives.
- Request metadata.

### Common Headers

| Header | Purpose |
|---|---|
| `Content-Type` | Describes request body format |
| `Accept` | Indicates acceptable response formats |
| `Authorization` | Carries authentication credentials |
| `Cache-Control` | Controls caching behaviour |
| `User-Agent` | Identifies the requesting software in applicable environments |

### Example

```javascript
const response = await fetch(url, {

    headers: {

        "Accept": "application/json",

        "Authorization": "Bearer YOUR_ACCESS_TOKEN"

    }

});
```

### Important Security Rule

Never hardcode private API secrets or privileged credentials into frontend JavaScript.

Frontend code is visible to users.

Use a backend to protect confidential credentials and perform privileged operations.

---

# 🔐 17. Authentication and Bearer Tokens

Many APIs require authentication.

One commonly used mechanism is a bearer token.

### Example

```javascript
async function getProfile(token) {

    const response = await fetch(
        "https://example.com/api/profile",
        {

            headers: {

                "Authorization": `Bearer ${token}`,

                "Accept": "application/json"

            }

        }
    );

    if (!response.ok) {

        throw new Error(
            `Request failed: ${response.status}`
        );

    }

    return response.json();

}
```

### How Does It Work?

1. The application obtains an access token through an authentication process.
2. It sends the token in the Authorization header.
3. The server validates the token.
4. The server checks permissions.
5. The server returns an appropriate response.

### Security Considerations

- Never expose server-side secrets.
- Use HTTPS.
- Validate permissions on the server.
- Handle expired tokens.
- Avoid logging access tokens.
- Do not assume that hiding a button provides authorization.

The backend must enforce access control.

---

# 🚧 18. Understanding CORS

CORS stands for:

**Cross-Origin Resource Sharing.**

Browsers use the same-origin policy to restrict certain cross-origin interactions.

An origin consists of:

- Scheme.
- Host.
- Port.

Example:

```text
Frontend:
http://localhost:5173

Backend:
http://localhost:8000
```

These are different origins because their ports differ.

### What Is CORS?

CORS is a browser-enforced mechanism that allows a server to specify which cross-origin requests browsers may permit.

### Example

A backend may return:

```http
Access-Control-Allow-Origin: http://localhost:5173
```

This indicates that the specified origin is permitted under the server's CORS policy.

### CORS Error Example

```text
Access to fetch at ...
has been blocked by CORS policy
```

### Why Does It Happen?

The browser checks the server's CORS response headers.

If the response does not satisfy the relevant CORS rules, JavaScript may be prevented from accessing the response.

### Preflight Request

Some cross-origin requests require a preflight request.

The browser sends an OPTIONS request to check whether the intended method and headers are permitted.

### Important

CORS is not an authentication system.

It does not replace backend authorization.

Also, disabling browser security is not a valid production solution to CORS problems.

### Engineering Solution

Configure the backend to permit only the appropriate origins, methods, and headers.

---

# 🚨 19. Understanding Network Errors vs HTTP Errors

These are different failure categories.

### HTTP Error

The server returns an HTTP response, but its status indicates failure.

Example:

```text
404 Not Found
```

Fetch normally fulfils with a Response object.

You must check:

```javascript
if (!response.ok) {
    throw new Error("HTTP request failed");
}
```

### Network-Level Error

The request cannot be completed or exposed successfully because of a network or browser-level failure.

Examples:

- Network disconnected.
- DNS resolution failure.
- Connection failure.
- Certain CORS failures.

Fetch generally rejects its Promise in these situations.

### Comparison

| HTTP Error | Network-Level Error |
|---|---|
| HTTP response received | No usable response available |
| Examples: 404, 500 | Examples: connection failure |
| Check `response.ok` | Handle rejected Promise |
| Response object normally available | Response object may be unavailable |

### Example

```javascript
async function loadData() {

    try {

        const response = await fetch(url);

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const data = await response.json();

        console.log(data);

    } catch (error) {

        console.error("Request failed:", error.message);

    }

}
```

This handles both Fetch rejections and explicitly thrown HTTP errors.

---

# 🧪 20. Practical Lab — Student Management API Client

Let's combine the concepts into one reusable API client.

### Suggested Folder Structure

```text
student-api-client/
│
├── index.html
├── style.css
│
└── js/
    ├── api.js
    └── main.js
```

### api.js

```javascript
const BASE_URL =
    "https://jsonplaceholder.typicode.com";

async function request(endpoint, options = {}) {

    const response = await fetch(
        `${BASE_URL}${endpoint}`,
        {

            ...options,

            headers: {

                "Accept": "application/json",

                ...options.headers

            }

        }
    );

    if (!response.ok) {

        throw new Error(
            `HTTP Error: ${response.status}`
        );

    }

    if (response.status === 204) {

        return null;

    }

    return response.json();

}

export async function getStudents() {

    return request("/users");

}

export async function getStudent(id) {

    return request(`/users/${id}`);

}

export async function createStudent(student) {

    return request("/users", {

        method: "POST",

        headers: {

            "Content-Type": "application/json"

        },

        body: JSON.stringify(student)

    });

}

export async function updateStudent(id, student) {

    return request(`/users/${id}`, {

        method: "PATCH",

        headers: {

            "Content-Type": "application/json"

        },

        body: JSON.stringify(student)

    });

}

export async function deleteStudent(id) {

    return request(`/users/${id}`, {

        method: "DELETE"

    });

}
```

### main.js

```javascript
import {
    getStudents,
    getStudent,
    createStudent,
    updateStudent,
    deleteStudent
} from "./api.js";

async function main() {

    try {

        const students = await getStudents();

        console.log("All Students:", students);

        const student = await getStudent(1);

        console.log("Single Student:", student);

        const created = await createStudent({

            name: "Aman",

            email: "aman@example.com"

        });

        console.log("Created:", created);

        const updated = await updateStudent(1, {

            name: "Aman Singh"

        });

        console.log("Updated:", updated);

        await deleteStudent(1);

        console.log("Delete request completed");

    } catch (error) {

        console.error("API Error:", error.message);

    }

}

main();
```

### HTML

```html
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student API Client</title>

</head>

<body>

    <h1>Student API Client</h1>

    <p>Open the browser console to inspect API responses.</p>

    <script type="module" src="./js/main.js"></script>

</body>

</html>
```

### Engineering Observation

This architecture separates:

- API communication.
- Application logic.
- User interface.

This separation becomes increasingly important as applications grow.

---

# 🧪 21. Practical Lab — Search Students from an API

### HTML

```html
<h1>Student Search</h1>

<input
    type="text"
    id="searchInput"
    placeholder="Enter student name"
>

<button id="searchButton">Search</button>

<p id="status"></p>

<div id="results"></div>
```

### JavaScript

```javascript
const searchInput = document.querySelector("#searchInput");

const searchButton = document.querySelector("#searchButton");

const status = document.querySelector("#status");

const results = document.querySelector("#results");

async function searchStudents() {

    const query = searchInput.value.trim().toLowerCase();

    if (!query) {

        status.textContent = "Enter a name";

        return;

    }

    status.textContent = "Searching...";

    results.replaceChildren();

    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

        if (!response.ok) {

            throw new Error(
                `HTTP Error: ${response.status}`
            );

        }

        const students = await response.json();

        const filteredStudents = students.filter((student) => {

            return student.name.toLowerCase().includes(query);

        });

        if (filteredStudents.length === 0) {

            status.textContent = "No students found";

            return;

        }

        filteredStudents.forEach((student) => {

            const item = document.createElement("p");

            item.textContent = student.name;

            results.appendChild(item);

        });

        status.textContent =
            `${filteredStudents.length} student(s) found`;

    } catch (error) {

        status.textContent = "Search failed";

        console.error(error);

    }

}

searchButton.addEventListener("click", searchStudents);
```

### What Did We Learn?

- Reading user input.
- Fetching API data.
- Parsing JSON.
- Filtering arrays.
- Displaying dynamic content.
- Handling errors.

### Improvement Challenge

The current implementation downloads the entire dataset before searching.

A more scalable backend API could support query parameters:

```text
/api/students?name=aman
```

This allows the server to perform filtering.

---

# 🏢 22. Hypothetical Industry Reality Check

## Scenario: A Student Dashboard Shows an Empty Screen

**Context:** Imagine a university frontend that retrieves attendance information from a backend service.

### 🔴 Production Problem

Users report that attendance information is not appearing.

The frontend developer checks the browser console and finds that the request returned:

```http
HTTP/1.1 500 Internal Server Error
```

However, the frontend displays:

```text
No attendance records found
```

This message is misleading.

### 🔍 Root Cause

The frontend is treating every unsuccessful or empty response as if the student simply has no attendance records.

It does not distinguish between:

- Successful response with empty data.
- Authentication failure.
- Permission failure.
- Server failure.
- Network failure.

### 🟢 Engineering Solution

Use explicit status checking and meaningful error handling.

```javascript
async function loadAttendance() {

    const status = document.querySelector("#status");

    const result = document.querySelector("#result");

    status.textContent = "Loading attendance...";

    try {

        const response = await fetch(
            "/api/attendance"
        );

        if (response.status === 401) {

            throw new Error(
                "Authentication required"
            );

        }

        if (response.status === 403) {

            throw new Error(
                "You do not have permission"
            );

        }

        if (!response.ok) {

            throw new Error(
                `Server error: ${response.status}`
            );

        }

        const attendance = await response.json();

        if (attendance.length === 0) {

            result.textContent =
                "No attendance records available";

        } else {

            result.textContent =
                `${attendance.length} records loaded`;

        }

        status.textContent = "Request completed";

    } catch (error) {

        status.textContent = "Unable to load attendance";

        result.textContent = error.message;

        console.error(error);

    }

}
```

### 🧪 Testing Strategy

Test these cases independently:

| Scenario | Expected Behaviour |
|---|---|
| Valid data | Display attendance |
| Empty array | Display no records |
| 401 response | Show authentication message |
| 403 response | Show permission message |
| 404 response | Show resource-not-found message |
| 500 response | Show server-error message |
| Network failure | Show connection failure |

### ⚖️ Engineering Trade-Offs

| Approach | Advantage | Limitation |
|---|---|---|
| Generic error message | Simple | Poor diagnosis |
| Status-specific handling | Better user experience | More implementation work |
| Central API client | Reusable logic | Requires consistent design |
| Automatic retries | Can recover from temporary failures | May duplicate unsafe operations |

### 💼 Career Connection

This knowledge is essential for:

- Frontend engineering.
- Full-stack development.
- Backend integration.
- Android application development.
- API testing.
- Distributed application debugging.

**Engineering lesson:** A successful HTTP integration must handle more than successful responses. Reliable applications distinguish empty data, authorization problems, server failures, and network errors.

---

# ⚠️ 23. Common Fetch API Mistakes

## Mistake 1 — Forgetting to Parse JSON

Incorrect:

```javascript
const response = await fetch(url);

console.log(response);
```

This displays a Response object, not the parsed JSON data.

Correct:

```javascript
const response = await fetch(url);

const data = await response.json();

console.log(data);
```

## Mistake 2 — Not Checking response.ok

Risky:

```javascript
const response = await fetch(url);

const data = await response.json();

console.log(data);
```

Correct:

```javascript
const response = await fetch(url);

if (!response.ok) {

    throw new Error(`HTTP Error: ${response.status}`);

}

const data = await response.json();
```

## Mistake 3 — Forgetting JSON.stringify()

Incorrect:

```javascript
fetch(url, {

    method: "POST",

    body: student

});
```

Correct:

```javascript
fetch(url, {

    method: "POST",

    headers: {

        "Content-Type": "application/json"

    },

    body: JSON.stringify(student)

});
```

## Mistake 4 — Parsing a Body That Does Not Exist

Incorrect:

```javascript
const response = await fetch(url, {

    method: "DELETE"

});

const data = await response.json();
```

If the server returns `204 No Content`, there is no response body to parse.

Correct:

```javascript
if (response.status === 204) {

    return null;

}

const data = await response.json();
```

## Mistake 5 — Exposing API Secrets

Never place privileged secret keys directly in frontend JavaScript.

A user can inspect the code and network requests.

Keep confidential credentials on the backend.

## Mistake 6 — Treating CORS as an API Authentication Error

CORS is a browser-enforced cross-origin access mechanism.

Authentication and authorization are separate server-side concerns.

## Mistake 7 — Ignoring Request Cancellation

Sometimes a user starts a request and then navigates away or starts another search.

The old request may no longer be needed.

The Fetch API supports `AbortController`.

Example:

```javascript
const controller = new AbortController();

async function loadData() {

    try {

        const response = await fetch(url, {

            signal: controller.signal

        });

        const data = await response.json();

        console.log(data);

    } catch (error) {

        if (error.name === "AbortError") {

            console.log("Request cancelled");

        } else {

            console.error(error);

        }

    }

}

loadData();

// Cancel the request when needed:
controller.abort();
```

This is useful for canceling requests that are no longer relevant.

---

# 🎓 24. AKTU Examination Preparation

## Important Definitions

### Q1. What is an API?

An API is an interface that defines how software components communicate and interact with one another.

### Q2. What is HTTP?

HTTP is an application-layer protocol used for communication between clients and servers.

### Q3. What is HTTPS?

HTTPS is HTTP communication protected by TLS.

### Q4. What is REST?

REST is an architectural style for designing networked applications using principles such as client-server separation, statelessness, and a uniform interface.

### Q5. What is Fetch API?

The Fetch API provides JavaScript interfaces for making HTTP requests and processing responses.

### Q6. What is JSON?

JSON is a lightweight, text-based data-interchange format.

### Q7. What is CORS?

CORS is a browser-enforced mechanism that allows servers to specify which cross-origin requests browsers may permit.

### Q8. What is an HTTP status code?

An HTTP status code is a three-digit code that indicates the outcome of an HTTP request.

## Important Long-Answer Questions

1. Explain HTTP request and response structure.
2. Differentiate between HTTP and HTTPS.
3. Explain REST API architecture.
4. Explain HTTP methods with examples.
5. Explain Fetch API with a suitable program.
6. Explain Request and Response objects.
7. Explain HTTP status-code categories.
8. Explain GET and POST methods.
9. Differentiate between PUT and PATCH.
10. Explain CORS and its importance.
11. Explain JSON communication between frontend and backend.
12. Explain error handling in Fetch API.

---

# 💼 25. Technical Interview Questions

### Q1. What is an API?

An interface that allows software components to communicate through defined operations and data formats.

### Q2. What is the difference between HTTP and HTTPS?

HTTPS uses TLS to protect HTTP communication.

### Q3. What does fetch() return?

A Promise that fulfils with a Response object when a response becomes available.

### Q4. Does fetch() reject on a 404 response?

Normally no. It fulfils with a Response object, so the application must check `response.ok` or the status code.

### Q5. What does response.json() do?

It reads the response body and parses it as JSON, returning a Promise.

### Q6. What is the difference between PUT and PATCH?

PUT generally replaces a resource representation, while PATCH applies partial modifications.

### Q7. What is CORS?

A browser-enforced mechanism controlling permitted cross-origin access.

### Q8. What is the difference between 401 and 403?

401 indicates missing or invalid authentication. 403 indicates that the server refuses the request due to authorization restrictions or another access policy.

### Q9. What is the purpose of Content-Type?

It describes the media type of the message body.

### Q10. Why should API secrets not be placed in frontend JavaScript?

Frontend code is accessible to users, so embedded secrets can be extracted and misused.

### Q11. What is AbortController?

An interface that allows certain asynchronous operations, including Fetch requests, to be canceled.

### Q12. What is a stateless API?

An API design in which each request contains the information required to process it, rather than relying on stored conversational request context on the server.

---

# 🧪 26. Knowledge Check — Predict Before Executing

## Challenge 1 — Fetch Response

```javascript
async function test() {

    const response = await fetch(
        "https://jsonplaceholder.typicode.com/users"
    );

    console.log(response.status);

    console.log(response.ok);

}

test();
```

❓ What does `response.ok` represent?

## Challenge 2 — JSON Parsing

```javascript
const response = await fetch(url);

const data = await response.json();
```

❓ Why do we use `await` twice in this pattern?

## Challenge 3 — HTTP Error

Suppose the server returns:

```http
HTTP/1.1 404 Not Found
```

❓ Will the Fetch Promise automatically reject?

Explain.

## Challenge 4 — POST Request

```javascript
fetch(url, {

    method: "POST",

    headers: {

        "Content-Type": "application/json"

    },

    body: JSON.stringify({

        name: "Aman"

    })

});
```

❓ Why do we use `JSON.stringify()`?

## Challenge 5 — HTTP Methods

Choose the appropriate method:

1. Retrieve all students.
2. Create a student.
3. Replace student information.
4. Update only the semester.
5. Delete a student.

## Challenge 6 — Status Codes

Explain the meaning of:

- 200
- 201
- 204
- 400
- 401
- 403
- 404
- 429
- 500
- 503

## Challenge 7 — Error Handling

Identify the problem:

```javascript
async function loadData() {

    const response = await fetch(url);

    const data = await response.json();

    console.log(data);

}
```

What important error-handling step is missing?

## Challenge 8 — CORS

❓ Why might a browser block a frontend application running on one port from reading an API response from another port?

Explain the role of the backend's CORS configuration.

---

# 🏗️ 27. Internship Engineering Assignment

## Project: Student Management REST API Frontend

Build a frontend application that communicates with a REST API.

### Required Features

| Feature | Concept |
|---|---|
| Display students | GET |
| Display individual student | GET with ID |
| Create student | POST |
| Replace student | PUT |
| Partially update student | PATCH |
| Delete student | DELETE |
| Handle HTTP errors | Status checking |
| Handle network errors | try...catch |
| Display loading state | Async/Await |
| Cancel unnecessary requests | AbortController |

### Suggested Folder Structure

```text
student-management-client/
│
├── index.html
├── style.css
│
└── js/
    ├── main.js
    ├── api.js
    ├── students.js
    └── ui.js
```

### Engineering Requirements

1. Use Fetch API for communication.
2. Create reusable API functions.
3. Handle all HTTP methods.
4. Check `response.ok`.
5. Handle 204 responses.
6. Parse JSON safely.
7. Display loading indicators.
8. Display meaningful error messages.
9. Use `textContent` for untrusted text.
10. Keep API logic separate from UI logic.

### Testing Checklist

- [ ] GET requests work.
- [ ] POST requests send JSON.
- [ ] PUT requests update resource representations.
- [ ] PATCH requests send partial updates.
- [ ] DELETE requests are handled.
- [ ] HTTP errors are detected.
- [ ] Network errors are handled.
- [ ] Empty responses do not cause JSON parsing errors.
- [ ] Loading indicators work.
- [ ] Unnecessary requests can be canceled.

---

# 📋 28. Chapter 28 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain APIs.
- [ ] Explain HTTP.
- [ ] Explain HTTPS.
- [ ] Explain REST.
- [ ] Understand client-server communication.
- [ ] Understand JSON in API communication.
- [ ] Use GET.
- [ ] Use POST.
- [ ] Use PUT.
- [ ] Use PATCH.
- [ ] Use DELETE.
- [ ] Use Fetch API.
- [ ] Understand Request and Response objects.
- [ ] Parse JSON responses.
- [ ] Check `response.ok`.
- [ ] Understand HTTP status codes.
- [ ] Configure request headers.
- [ ] Understand bearer-token authentication.
- [ ] Understand CORS.
- [ ] Differentiate HTTP errors and network errors.
- [ ] Use AbortController.
- [ ] Build a reusable API client.

---

# 🎯 29. Final Learning Outcome

After completing Chapter 28, you should understand how a JavaScript frontend communicates with backend services.

You should be able to:

- Send HTTP requests.
- Receive server responses.
- Parse JSON.
- Create, retrieve, update, and delete resources.
- Handle HTTP and network errors.
- Understand authentication headers.
- Understand CORS.
- Organize API communication into reusable modules.

### Connection to the Next Chapter

# 📘 Chapter 29 — Node.js Fundamentals & JavaScript Development Tools

Now we move beyond browser-based JavaScript.

Topics:

- What is Node.js?
- JavaScript outside the browser.
- V8 Engine and Node.js runtime.
- Node.js architecture.
- Node.js installation.
- Node.js REPL.
- Running JavaScript files.
- npm and package management.
- `package.json`.
- Node.js modules.
- Built-in modules.
- File system operations.
- Environment variables.
- Development tools.
- Debugging Node.js applications.

🚀 **Today's engineering lesson:**

> A frontend application becomes useful when it can communicate reliably with backend services. Understanding HTTP, REST, and Fetch API is the foundation of real-world application integration.
