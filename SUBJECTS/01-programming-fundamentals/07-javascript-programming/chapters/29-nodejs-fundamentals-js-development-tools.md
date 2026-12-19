# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 29 — Node.js Fundamentals & JavaScript Development Tools

> 🎯 **Internship Day 29:** Running JavaScript Outside the Browser  
> 🧑‍💻 **Focus:** Node.js, V8 Engine, Runtime Architecture, REPL, npm, package.json, Modules, File System, Environment Variables, Debugging  
> 🏢 **Engineering Goal:** Build and manage JavaScript applications that run directly on a computer or server.

---

# 🗺️ 1. Why Do We Need Node.js?

Until now, most of our JavaScript programs have run inside a browser.

For example:

```javascript
console.log("Hello from browser");
```

We execute JavaScript using browser Developer Tools or an HTML file.

But JavaScript is not limited to browsers.

Imagine building:

- 🖥️ A command-line application.
- 🌐 A backend server.
- 📁 A file-management utility.
- 🤖 An automation script.
- 📦 A development tool.
- 🔄 A real-time application.
- 🧪 An automated testing system.

Can JavaScript handle these tasks without a browser?

**Yes. Node.js makes this possible.**

### What Is Node.js?

Node.js is an open-source, cross-platform JavaScript runtime environment that allows JavaScript code to execute outside a web browser.

It uses the V8 JavaScript engine and provides additional APIs for interacting with the operating system and performing server-side operations.

### Browser JavaScript vs Node.js

| Browser JavaScript | Node.js |
|---|---|
| Executes inside a browser environment | Executes inside Node.js |
| Provides DOM APIs | Provides server-side APIs |
| Has `window` and `document` | Does not provide browser globals by default |
| Can manipulate webpages | Can access filesystem APIs |
| Uses browser networking APIs | Provides networking and server APIs |
| Suitable for frontend development | Suitable for backend and tooling |

### Important Concept

JavaScript is the programming language.

Node.js is one runtime environment that executes JavaScript.

They are not the same thing.

---

# 🧠 2. History and Origin of Node.js

Node.js was created by **Ryan Dahl** and introduced in 2009.

Its development was motivated by the need for an efficient approach to handling many concurrent connections.

Traditional server architectures often used a thread-per-connection model.

Node.js introduced an event-driven, non-blocking I/O programming model that made it practical to handle many I/O operations without creating a separate JavaScript thread for every connection.

### Important Technologies

Node.js is built around several important technologies:

- V8 JavaScript engine.
- libuv.
- Event-driven architecture.
- Non-blocking I/O.
- JavaScript APIs.

### Simplified Architecture

```text
             NODE.JS
                |
       ┌────────┴────────┐
       |                 |
       v                 v
   V8 ENGINE          NODE.JS APIs
       |                 |
       v                 v
 JavaScript         File System
 Execution          Networking
       |             Timers
       |             Streams
       |                 |
       └────────┬────────┘
                |
                v
              libuv
                |
                v
        Operating System
```

This is a simplified conceptual architecture.

---

# ⚙️ 3. Understanding the V8 JavaScript Engine

V8 is Google's open-source JavaScript and WebAssembly engine.

It is used by:

- Google Chrome.
- Node.js.
- Other applications that embed V8.

### What Does V8 Do?

V8 executes JavaScript code.

Its responsibilities include:

1. Parsing JavaScript.
2. Generating internal representations.
3. Compiling and optimizing code.
4. Executing machine code.
5. Managing JavaScript memory.
6. Garbage collection.

### Simplified Execution Pipeline

```text
JavaScript Source Code
          |
          v
       Parsing
          |
          v
    Internal Representation
          |
          v
     Bytecode Generation
          |
          v
       Execution
          |
          v
    Runtime Optimization
          |
          v
     Optimized Machine Code
```

Actual V8 internals are more sophisticated and may use different compilation paths.

### V8 vs Node.js

| V8 | Node.js |
|---|---|
| JavaScript engine | JavaScript runtime |
| Executes JavaScript | Provides a complete runtime environment |
| Manages JavaScript execution and memory | Provides filesystem, networking, and other APIs |
| Does not itself provide Node's full APIs | Uses V8 as its JavaScript engine |

💡 Remember:

**V8 executes JavaScript. Node.js provides the environment in which JavaScript applications run.**

---

# 🧩 4. Understanding Node.js Architecture

Node.js combines JavaScript execution with runtime APIs and operating-system capabilities.

### Important Components

| Component | Responsibility |
|---|---|
| V8 | JavaScript execution |
| libuv | Event loop and asynchronous I/O coordination |
| Node.js APIs | Filesystem, networking, streams, etc. |
| Operating System | Processes, files, sockets, and other resources |
| Event Loop | Coordinates scheduled callbacks |

### What Is libuv?

libuv is a multi-platform C library used by Node.js for asynchronous I/O and event-loop functionality.

It provides:

- Event-loop implementation.
- Asynchronous networking support.
- Thread pool.
- Filesystem operations.
- Timers and related scheduling support.

### Important: Is Node.js Single-Threaded?

JavaScript execution in a typical Node.js application runs on one main JavaScript thread.

However, Node.js is not limited to one thread internally.

It can use:

- The operating system's asynchronous facilities.
- libuv's worker thread pool for supported operations.
- Worker Threads for parallel JavaScript execution.

### Conceptual Diagram

```text
             NODE.JS PROCESS
                    |
          ┌─────────┴─────────┐
          |                   |
          v                   v
   MAIN JAVASCRIPT       BACKGROUND WORK
        THREAD                  |
          |                    |
          v                    v
       V8 ENGINE           libuv Thread Pool
          |                    |
          └─────────┬──────────┘
                    |
                    v
               EVENT LOOP
                    |
                    v
            Callback Execution
```

### Engineering Lesson

Non-blocking I/O allows Node.js applications to manage many I/O operations without synchronously waiting for each operation to complete.

However, CPU-intensive JavaScript can still block the main JavaScript thread.

---

# 💻 5. Installing Node.js

To execute Node.js programs, you need Node.js installed on your computer.

Since development environments differ, let's understand the common installation methods.

## Windows

Download Node.js from its official website:

**Official website:** [Node.js Downloads](https://nodejs.org/en/download?utm_source=chatgpt.com)

After installation, open PowerShell or Windows Terminal.

Verify:

```powershell
node --version
```

Check npm:

```powershell
npm --version
```

Check the executable location:

```powershell
where.exe node
```

## Arch Linux

On Arch-based distributions, you can install Node.js and npm through pacman.

```bash
sudo pacman -S nodejs npm
```

Verify:

```bash
node --version
npm --version
```

If you use an AUR-based installation or a Node version manager, the exact version and installation path may differ.

### Important

Node.js versions change over time.

Use an actively supported LTS release for most stable development projects unless a project requires a specific version.

---

# 🖥️ 6. Running Your First Node.js Program

Let's create a basic JavaScript program.

### Step 1 — Create a Folder

```text
node-learning/
```

### Step 2 — Create a File

```text
node-learning/
└── app.js
```

### Step 3 — Write JavaScript

Inside `app.js`:

```javascript
console.log("Hello from Node.js!");

console.log("JavaScript is running outside the browser.");
```

### Step 4 — Open Terminal

Navigate to the project directory.

```bash
cd node-learning
```

### Step 5 — Execute the Program

```bash
node app.js
```

Output:

```text
Hello from Node.js!
JavaScript is running outside the browser.
```

Congratulations! 🎉

You have executed JavaScript without a browser.

### Important

In Node.js, you do not need an HTML file to execute an ordinary JavaScript program.

---

# ⚡ 7. Understanding the Node.js REPL

REPL stands for:

**Read, Evaluate, Print, Loop.**

It is an interactive environment that allows you to execute JavaScript expressions directly.

### Starting REPL

Open your terminal:

```bash
node
```

You will see a prompt similar to:

```text
Welcome to Node.js
>
```

Now execute:

```javascript
> 10 + 20
30
```

Another example:

```javascript
> const name = "Aman"
undefined
```

```javascript
> console.log(name)
Aman
undefined
```

The REPL allows you to experiment without creating a JavaScript file.

### Common REPL Operations

```javascript
> 5 * 5
25
```

```javascript
> "JavaScript".toUpperCase()
'JAVASCRIPT'
```

```javascript
> [1, 2, 3].map(n => n * 2)
[ 2, 4, 6 ]
```

### Exiting REPL

Use:

```text
.exit
```

Alternatively, press `Ctrl + C` twice or `Ctrl + D`, depending on your terminal.

### When Is REPL Useful?

- Testing expressions.
- Understanding JavaScript behaviour.
- Debugging small problems.
- Experimenting with Node.js APIs.
- Learning new language features.

---

# 🌍 8. Understanding Global Objects in Node.js

The browser and Node.js environments provide different global objects.

### Browser Globals

Examples:

```javascript
window
document
navigator
localStorage
```

### Node.js Globals

Examples:

```javascript
global
process
Buffer
console
setTimeout
```

Modern Node.js also provides several web-compatible APIs.

However, browser-specific objects such as `window` and `document` are not available by default in ordinary Node.js programs.

### Example

```javascript
console.log(typeof window);

console.log(typeof document);

console.log(typeof process);
```

Typical Node.js output:

```text
undefined
undefined
object
```

### What Is `global`?

`global` is the global object in Node.js.

Example:

```javascript
global.appName = "Student Management System";

console.log(global.appName);
```

Output:

```text
Student Management System
```

### What Is `globalThis`?

`globalThis` provides a standardized way to access the global object across JavaScript environments.

```javascript
console.log(globalThis);
```

Unlike `window`, `globalThis` works in both browsers and Node.js.

💡 Avoid unnecessarily adding application variables to the global object. Use modules and explicit imports instead.

---

# 📦 9. Understanding npm

npm stands for:

**Node Package Manager.**

It is the default package-management ecosystem commonly used with Node.js.

npm allows developers to:

- Install packages.
- Manage dependencies.
- Run project scripts.
- Share JavaScript packages.
- Maintain project metadata.
- Manage dependency versions.

### Example

Imagine you need a library for creating an HTTP server.

Instead of implementing everything yourself, you can install an existing package.

```bash
npm install express
```

npm downloads the package and its required dependencies.

### Common npm Commands

| Command | Purpose |
|---|---|
| `npm --version` | Display npm version |
| `npm init` | Create package configuration interactively |
| `npm init -y` | Generate default package.json |
| `npm install` | Install project dependencies |
| `npm install package-name` | Install a package |
| `npm install -D package-name` | Install a development dependency |
| `npm uninstall package-name` | Remove a package |
| `npm update` | Update dependencies within allowed version ranges |
| `npm list` | Display installed dependencies |
| `npm run script-name` | Execute a custom script |
| `npm audit` | Inspect dependency vulnerabilities |

### Important

npm is not Node.js itself.

Node.js is the runtime.

npm is a package-management tool distributed with standard Node.js installations.

---

# 📄 10. Understanding package.json

`package.json` is an important configuration file in a Node.js project.

It contains project metadata, scripts, dependency declarations, and other configuration information.

### Creating package.json

Navigate to your project directory:

```bash
npm init -y
```

This generates a default `package.json`.

### Example

```json
{
    "name": "student-management",
    "version": "1.0.0",
    "description": "Student management application",
    "main": "index.js",
    "scripts": {
        "start": "node index.js",
        "dev": "node --watch index.js",
        "test": "node --test"
    },
    "keywords": [],
    "author": "",
    "license": "ISC"
}
```

### Understanding Important Fields

| Field | Purpose |
|---|---|
| `name` | Package name |
| `version` | Project version |
| `description` | Project description |
| `main` | Traditional package entry point metadata |
| `scripts` | Custom executable commands |
| `dependencies` | Runtime dependencies |
| `devDependencies` | Development dependencies |
| `type` | Controls interpretation of `.js` files for module loading |
| `engines` | Declares supported runtime versions |

### Important: The type Field

Node.js supports two major module systems:

1. CommonJS.
2. ECMAScript Modules (ESM).

The `type` field helps determine how `.js` files are interpreted.

Example:

```json
{
    "type": "module"
}
```

With this configuration, `.js` files are interpreted as ECMAScript modules.

Without `"type": "module"`, `.js` files are normally interpreted as CommonJS in a standard Node.js package scope.

The `.mjs` and `.cjs` extensions can explicitly identify module formats.

---

# 🔧 11. Understanding npm Scripts

npm scripts allow developers to define reusable commands.

Example:

```json
{
    "scripts": {
        "start": "node app.js",
        "dev": "node --watch app.js",
        "test": "node --test"
    }
}
```

### Running Scripts

Start application:

```bash
npm start
```

Development mode:

```bash
npm run dev
```

Run tests:

```bash
npm test
```

### Why Are Scripts Useful?

Instead of remembering long commands, developers can create standard project commands.

For example:

```bash
npm run build
npm run lint
npm run test
```

This is especially useful in collaborative projects and automated CI pipelines.

### Important

Some commands have npm shortcuts:

- `npm start`
- `npm test`
- `npm stop`
- `npm restart`

Most other custom scripts require:

```bash
npm run script-name
```

---

# 📚 12. Understanding node_modules

When you install a package:

```bash
npm install express
```

npm creates or updates the project's dependency installation.

A common project structure looks like this:

```text
student-management/
│
├── node_modules/
│
├── package.json
│
├── package-lock.json
│
└── index.js
```

### What Is node_modules?

`node_modules` is the directory where npm installs packages and their dependencies.

It may contain hundreds or thousands of files.

### Should You Commit node_modules?

Normally, no.

Projects generally use `.gitignore`:

```gitignore
node_modules/
.env
```

The dependency declarations and lockfile should normally be committed instead.

### Why?

Another developer can install the required dependencies using:

```bash
npm install
```

npm uses the package metadata and lockfile to reconstruct the dependency installation.

### Important

Do not delete `package-lock.json` casually.

It helps maintain reproducible dependency installation.

---

# 🔒 13. Understanding package-lock.json

`package-lock.json` records the dependency tree and resolved package information for an npm project.

It helps ensure that installations use consistent dependency versions.

### Example

```text
student-management/
│
├── package.json
├── package-lock.json
└── node_modules/
```

### package.json vs package-lock.json

| package.json | package-lock.json |
|---|---|
| Declares project dependencies and metadata | Records resolved dependency tree |
| Contains version ranges in many cases | Records specific resolved package versions |
| Defines scripts | Does not define npm scripts |
| Edited by developers | Normally maintained by npm |

### Useful Commands

Install dependencies using the lockfile:

```bash
npm ci
```

Install or update dependencies according to package metadata:

```bash
npm install
```

### When Is npm ci Useful?

It is particularly useful in:

- Continuous integration.
- Automated testing.
- Reproducible builds.
- Clean deployment environments.

`npm ci` expects a compatible lockfile and removes the existing `node_modules` before installation.

---

# 🧩 14. JavaScript Modules in Node.js

In Chapter 23, we studied JavaScript modules.

Node.js supports two major module systems:

1. CommonJS.
2. ECMAScript Modules.

Let's understand both.

## 14.1 CommonJS

CommonJS traditionally uses:

```javascript
require()
```

and:

```javascript
module.exports
```

### Example

Create:

`math.js`

```javascript
function add(a, b) {

    return a + b;

}

function multiply(a, b) {

    return a * b;

}

module.exports = {

    add,

    multiply

};
```

Create:

`app.js`

```javascript
const math = require("./math.js");

console.log(math.add(10, 20));

console.log(math.multiply(5, 4));
```

Output:

```text
30
20
```

### Understanding CommonJS

Export:

```javascript
module.exports = math;
```

Import:

```javascript
const math = require("./math.js");
```

CommonJS is widely used in existing Node.js projects.

---

## 14.2 ECMAScript Modules (ESM)

ESM is the standard JavaScript module system.

It uses:

```javascript
export
```

and:

```javascript
import
```

### Example

`math.js`

```javascript
export function add(a, b) {

    return a + b;

}

export function multiply(a, b) {

    return a * b;

}
```

`app.js`

```javascript
import {
    add,
    multiply
} from "./math.js";

console.log(add(10, 20));

console.log(multiply(5, 4));
```

Add this to `package.json`:

```json
{
    "type": "module"
}
```

Then run:

```bash
node app.js
```

### CommonJS vs ESM

| CommonJS | ESM |
|---|---|
| `require()` | `import` |
| `module.exports` | `export` |
| Traditionally synchronous module loading | Static imports are resolved by the module system |
| Common in older Node.js projects | Standard JavaScript module system |
| `.cjs` explicitly identifies format | `.mjs` explicitly identifies format |

### Important

Do not casually mix CommonJS and ESM syntax.

Node.js supports interoperability, but the rules are more complex than simply replacing `require()` with `import`.

---

# 📁 15. Understanding Built-in Node.js Modules

Node.js provides built-in modules that perform common system and application tasks.

You do not need to install these modules separately.

Important examples:

| Module | Purpose |
|---|---|
| `fs` | File system operations |
| `path` | File and directory path handling |
| `os` | Operating system information |
| `http` | HTTP server and client functionality |
| `crypto` | Cryptographic functionality |
| `events` | Event-driven programming |
| `url` | URL handling |
| `util` | Utility functions |
| `stream` | Stream processing |
| `child_process` | Creating subprocesses |
| `worker_threads` | Parallel JavaScript execution using workers |

### Importing a Built-in Module

ESM:

```javascript
import os from "node:os";
```

CommonJS:

```javascript
const os = require("node:os");
```

The `node:` prefix explicitly identifies a built-in Node.js module.

---

# 📂 16. File System Module — fs

The File System module allows Node.js applications to interact with files and directories.

It is commonly imported using:

```javascript
import fs from "node:fs";
```

Node.js provides synchronous and asynchronous filesystem APIs.

### 1. Reading a File Synchronously

```javascript
import fs from "node:fs";

const data = fs.readFileSync(
    "student.txt",
    "utf8"
);

console.log(data);
```

The operation blocks the JavaScript thread until it completes.

### 2. Reading a File Asynchronously

```javascript
import fs from "node:fs";

fs.readFile("student.txt", "utf8", (error, data) => {

    if (error) {

        console.error(error);

        return;

    }

    console.log(data);

});
```

This uses a callback-based asynchronous API.

### 3. Reading a File Using Promises

Modern Node.js also provides a Promise-based filesystem API.

```javascript
import fs from "node:fs/promises";

async function readStudent() {

    try {

        const data = await fs.readFile(
            "student.txt",
            "utf8"
        );

        console.log(data);

    } catch (error) {

        console.error(error);

    }

}

readStudent();
```

This is particularly useful because it integrates naturally with Async/Await.

### Important Comparison

| Method | Behaviour |
|---|---|
| `readFileSync()` | Synchronous and blocking |
| `readFile()` | Callback-based asynchronous |
| `fs/promises.readFile()` | Promise-based asynchronous |

### Engineering Rule

Avoid unnecessary synchronous filesystem operations in request-handling paths of production servers.

They can block the main JavaScript thread.

---

# ✍️ 17. Writing Files Using fs

Let's create a student record.

### Example

```javascript
import fs from "node:fs/promises";

async function saveStudent() {

    const student = {

        id: 101,

        name: "Aman",

        branch: "CSE"

    };

    try {

        await fs.writeFile(
            "student.json",
            JSON.stringify(student, null, 4),
            "utf8"
        );

        console.log("Student saved successfully");

    } catch (error) {

        console.error(error);

    }

}

saveStudent();
```

### Resulting File

`student.json`

```json
{
    "id": 101,
    "name": "Aman",
    "branch": "CSE"
}
```

### Reading the JSON File

```javascript
import fs from "node:fs/promises";

async function loadStudent() {

    try {

        const data = await fs.readFile(
            "student.json",
            "utf8"
        );

        const student = JSON.parse(data);

        console.log(student);

    } catch (error) {

        console.error(error);

    }

}

loadStudent();
```

### Important

`writeFile()` replaces the contents of an existing file by default.

If you want to append content instead, use:

```javascript
await fs.appendFile(
    "student.txt",
    "\nNew student added"
);
```

---

# 📍 18. Understanding the path Module

Different operating systems use different path separators.

Windows commonly uses:

```text
C:\Users\Aman\project\app.js
```

Linux commonly uses:

```text
/home/aman/project/app.js
```

The `path` module helps write cross-platform path-handling code.

### Import

```javascript
import path from "node:path";
```

### Important Methods

| Method | Purpose |
|---|---|
| `path.join()` | Joins path segments |
| `path.resolve()` | Resolves an absolute path |
| `path.basename()` | Returns final path component |
| `path.dirname()` | Returns directory name |
| `path.extname()` | Returns file extension |
| `path.parse()` | Parses path components |

### Example

```javascript
import path from "node:path";

const filePath = path.join(
    "students",
    "records",
    "student.json"
);

console.log(filePath);
```

The resulting path uses the platform's appropriate separators.

### Example: Extracting Information

```javascript
import path from "node:path";

const filePath = "/home/aman/project/app.js";

console.log(path.basename(filePath));

console.log(path.dirname(filePath));

console.log(path.extname(filePath));
```

Output:

```text
app.js
/home/aman/project
.js
```

### Important: __dirname in ESM

In CommonJS, `__dirname` is available automatically.

In ESM, it is not available by default.

A common approach is:

```javascript
import path from "node:path";
import { fileURLToPath } from "node:url";

const __filename = fileURLToPath(import.meta.url);

const __dirname = path.dirname(__filename);

console.log(__dirname);
```

This helps when working with file paths relative to the current module.

---

# 🖥️ 19. Understanding the os Module

The `os` module provides operating-system-related information.

### Example

```javascript
import os from "node:os";

console.log("Platform:", os.platform());

console.log("Architecture:", os.arch());

console.log("CPU Information:", os.cpus());

console.log("Free Memory:", os.freemem());

console.log("Total Memory:", os.totalmem());

console.log("Home Directory:", os.homedir());
```

### Important Methods

| Method | Purpose |
|---|---|
| `os.platform()` | Returns platform identifier |
| `os.arch()` | Returns CPU architecture |
| `os.cpus()` | Returns CPU information |
| `os.freemem()` | Returns free system memory |
| `os.totalmem()` | Returns total system memory |
| `os.homedir()` | Returns home directory |
| `os.hostname()` | Returns system hostname |
| `os.uptime()` | Returns system uptime |

### Practical Use

A system-monitoring application may use these APIs to collect basic system information.

---

# 🔐 20. Understanding Environment Variables

Environment variables store configuration values outside the application's source code.

Examples:

- Application port.
- Database connection URL.
- Runtime environment.
- External service configuration.

### Why Are They Useful?

Imagine your application uses different backend servers for development and production.

Hardcoding the URLs in source code makes configuration management difficult.

Environment variables provide a more flexible approach.

### Reading Environment Variables

Node.js provides:

```javascript
process.env
```

Example:

```javascript
console.log(process.env.NODE_ENV);

console.log(process.env.PORT);
```

### Setting Variables in PowerShell

```powershell
$env:PORT = "3000"

node app.js
```

### Setting Variables in Linux

```bash
PORT=3000 node app.js
```

### Using the Value

```javascript
const port = process.env.PORT || 3000;

console.log(`Application port: ${port}`);
```

### Important Security Rule

Never commit secret values to GitHub.

Example `.env` file:

```env
PORT=3000
DATABASE_URL=your_database_url
API_SECRET=your_secret_value
```

Add it to `.gitignore`:

```gitignore
.env
node_modules/
```

### Important

Environment variables are configuration inputs, not a complete secret-management system.

Production systems should use appropriate secret-management facilities.

Also, do not assume every variable beginning with `NODE_` is available for arbitrary application configuration.

---

# 🧰 21. Understanding process

The `process` object provides information about and control over the current Node.js process.

### Example

```javascript
console.log("Node Version:", process.version);

console.log("Platform:", process.platform);

console.log("Architecture:", process.arch);

console.log("Process ID:", process.pid);

console.log("Current Directory:", process.cwd());
```

### Important Properties and Methods

| Property / Method | Purpose |
|---|---|
| `process.version` | Node.js version |
| `process.platform` | Operating system identifier |
| `process.arch` | CPU architecture |
| `process.pid` | Process ID |
| `process.cwd()` | Current working directory |
| `process.env` | Environment variables |
| `process.argv` | Command-line arguments |
| `process.exit()` | Terminates the process |

### Understanding process.argv

`process.argv` contains command-line arguments.

Create:

`app.js`

```javascript
console.log(process.argv);
```

Execute:

```bash
node app.js Aman CSE
```

The array includes:

1. Node.js executable path.
2. Script path.
3. `"Aman"`.
4. `"CSE"`.

### Practical Example

```javascript
const name = process.argv[2];

const branch = process.argv[3];

console.log(`Name: ${name}`);

console.log(`Branch: ${branch}`);
```

Execute:

```bash
node app.js Aman CSE
```

Output:

```text
Name: Aman
Branch: CSE
```

This is the foundation of command-line application development.

---

# 🌐 22. Creating a Basic HTTP Server

One of the most important Node.js capabilities is creating a server.

Node.js includes a built-in HTTP module.

### Step 1 — Import HTTP

```javascript
import http from "node:http";
```

### Step 2 — Create Server

```javascript
const server = http.createServer((request, response) => {

    response.end("Hello from Node.js Server");

});
```

### Step 3 — Start Listening

```javascript
server.listen(3000, () => {

    console.log("Server running on port 3000");

});
```

### Complete Code

```javascript
import http from "node:http";

const server = http.createServer((request, response) => {

    response.end("Hello from Node.js Server");

});

server.listen(3000, () => {

    console.log("Server running at http://localhost:3000");

});
```

Save as:

`server.js`

Run:

```bash
node server.js
```

Open:

```text
http://localhost:3000
```

You should see:

```text
Hello from Node.js Server
```

### Understanding createServer()

```javascript
http.createServer((request, response) => {

});
```

The callback receives:

| Parameter | Meaning |
|---|---|
| `request` | Information about incoming HTTP request |
| `response` | Object used to send HTTP response |

### Sending JSON

```javascript
import http from "node:http";

const server = http.createServer((request, response) => {

    response.writeHead(200, {

        "Content-Type": "application/json"

    });

    response.end(JSON.stringify({

        message: "Welcome to Student API",

        status: "success"

    }));

});

server.listen(3000);
```

This is a basic HTTP server, not a complete production-ready API.

---

# 📦 23. Understanding npm Packages and Dependencies

Modern JavaScript projects rarely contain only handwritten code.

They often use third-party libraries.

Examples:

- Express.
- React.
- TypeScript.
- Vite.
- ESLint.
- Testing libraries.

### Installing a Runtime Dependency

```bash
npm install express
```

The package is added to `dependencies`.

### Installing a Development Dependency

```bash
npm install -D eslint
```

The package is added to `devDependencies`.

### dependencies vs devDependencies

| dependencies | devDependencies |
|---|---|
| Needed by the application at runtime | Mainly needed during development, testing, or building |
| Examples: Express for an Express server | Examples: ESLint, test tools |
| Installed for production application use | May be omitted from production-only installations |

### Important

The distinction depends on how the application is deployed.

A build tool may be a development dependency, even though the generated application depends on its output.

---

# 🔢 24. Understanding Semantic Versioning

npm packages commonly use Semantic Versioning.

The format is:

```text
MAJOR.MINOR.PATCH
```

Example:

```text
2.5.3
```

| Component | Meaning |
|---|---|
| Major | Incompatible API changes |
| Minor | Backward-compatible functionality |
| Patch | Backward-compatible bug fixes |

### Example

```json
{
    "dependencies": {
        "express": "^5.0.0"
    }
}
```

The caret (`^`) generally permits compatible updates that do not change the major version.

For a version beginning with `0`, the permitted range is more restrictive.

### Common Version Prefixes

| Prefix | General Meaning |
|---|---|
| `^` | Compatible updates within the allowed major-version range |
| `~` | Patch-level updates within the specified minor version |
| No prefix | Exact version |

### Important

The exact version-selection behaviour is defined by npm's semver rules.

The lockfile records the resolved versions used by the installation.

---

# 🛠️ 25. Node.js Development Tools

Professional JavaScript development involves more than writing code.

Developers use tools to inspect, debug, test, format, and maintain applications.

### Important Tools

| Tool | Purpose |
|---|---|
| VS Code | Code editor |
| Node.js | JavaScript runtime |
| npm | Package manager |
| Git | Version control |
| ESLint | Static code analysis |
| Prettier | Code formatting |
| Node.js Inspector | Debugging |
| Node.js Test Runner | Built-in testing |
| npm scripts | Project command automation |

### Running a Node.js Debug Session

Node.js supports the Inspector protocol.

You can start an application with:

```bash
node --inspect app.js
```

This enables the debugger interface.

For debugging with a breakpoint on the first line:

```bash
node --inspect-brk app.js
```

You can connect using supported debugging tools, including VS Code.

### Debugging Tips

- Add breakpoints.
- Inspect variables.
- Step through execution.
- Inspect the Call Stack.
- Check asynchronous failures.
- Examine error stack traces.

### Important

Avoid leaving unnecessary debugging interfaces exposed in production environments.

---

# 🧪 26. Practical Lab — Build a Command-Line Student Manager

Now let's combine Node.js concepts.

### Objective

Create a command-line program that:

1. Accepts student information.
2. Saves it to a JSON file.
3. Reads existing student records.
4. Displays the saved information.

### Suggested Structure

```text
student-manager/
│
├── package.json
├── app.js
│
└── data/
    └── students.json
```

### Step 1 — Initialize Project

```bash
mkdir student-manager

cd student-manager

npm init -y
```

### Step 2 — Configure package.json

Add:

```json
{
    "name": "student-manager",
    "version": "1.0.0",
    "type": "module",
    "scripts": {
        "start": "node app.js"
    }
}
```

### Step 3 — Create app.js

```javascript
import fs from "node:fs/promises";
import path from "node:path";

const dataDirectory = path.join(
    process.cwd(),
    "data"
);

const filePath = path.join(
    dataDirectory,
    "students.json"
);

async function ensureDataFile() {

    await fs.mkdir(dataDirectory, {
        recursive: true
    });

    try {

        await fs.access(filePath);

    } catch {

        await fs.writeFile(
            filePath,
            JSON.stringify([], null, 4)
        );

    }

}

async function addStudent(name, branch) {

    await ensureDataFile();

    const data = await fs.readFile(
        filePath,
        "utf8"
    );

    const students = JSON.parse(data);

    const student = {

        id: Date.now(),

        name,

        branch

    };

    students.push(student);

    await fs.writeFile(
        filePath,
        JSON.stringify(students, null, 4)
    );

    console.log("Student added successfully");

}

async function listStudents() {

    await ensureDataFile();

    const data = await fs.readFile(
        filePath,
        "utf8"
    );

    const students = JSON.parse(data);

    console.log(students);

}

async function main() {

    const command = process.argv[2];

    try {

        if (command === "add") {

            const name = process.argv[3];

            const branch = process.argv[4];

            if (!name || !branch) {

                throw new Error(
                    "Usage: node app.js add <name> <branch>"
                );

            }

            await addStudent(name, branch);

        } else if (command === "list") {

            await listStudents();

        } else {

            console.log("Available commands:");

            console.log("add <name> <branch>");

            console.log("list");

        }

    } catch (error) {

        console.error("Error:", error.message);

        process.exitCode = 1;

    }

}

main();
```

### Step 4 — Add a Student

```bash
npm start -- add Aman CSE
```

Expected output:

```text
Student added successfully
```

### Step 5 — View Students

```bash
npm start -- list
```

Example output:

```text
[
  {
    id: 1790000000000,
    name: 'Aman',
    branch: 'CSE'
  }
]
```

The ID is generated dynamically, so the actual value will differ.

### What Did We Learn?

- Node.js execution.
- npm scripts.
- Command-line arguments.
- File system operations.
- JSON serialization.
- Path handling.
- Async/Await.
- Error handling.
- Application structure.

### Engineering Limitation

This is a learning project, not a production database.

For a production application, consider:

- Input validation.
- Unique ID generation.
- Atomic file updates.
- Concurrent write handling.
- Database transactions.
- Authentication and authorization.
- Proper logging.

---

# 🏢 27. Hypothetical Industry Reality Check

## Scenario: A Backend Server Becomes Unresponsive

**Context:** Imagine a Node.js application handling student registration requests.

The application reads a large file synchronously for every request.

### 🔴 Production Problem

Users report:

- Slow API responses.
- Requests waiting unnecessarily.
- Poor performance when multiple users connect.
- Server responsiveness decreasing during heavy file operations.

### 🔍 Root Cause

The developer uses:

```javascript
import fs from "node:fs";

function loadStudents() {

    const data = fs.readFileSync(
        "students.json",
        "utf8"
    );

    return JSON.parse(data);

}
```

`readFileSync()` blocks the main JavaScript thread while the filesystem operation completes.

This prevents the thread from processing other JavaScript callbacks during that time.

### 🟢 Engineering Solution

Use the asynchronous filesystem API.

```javascript
import fs from "node:fs/promises";

async function loadStudents() {

    const data = await fs.readFile(
        "students.json",
        "utf8"
    );

    return JSON.parse(data);

}
```

### Why Is This Better?

The asynchronous operation allows Node.js to continue processing other work while the filesystem operation is pending.

The JavaScript function resumes when the Promise fulfils or rejects.

### 🧪 Testing Strategy

1. Test with a small file.
2. Test with a large file.
3. Measure response time.
4. Send multiple requests.
5. Inspect event-loop responsiveness.
6. Test file-read failures.
7. Verify data integrity.

### ⚖️ Engineering Trade-Offs

| Approach | Advantage | Limitation |
|---|---|---|
| Synchronous filesystem API | Simple control flow | Blocks JavaScript execution |
| Callback-based asynchronous API | Non-blocking execution | Callback-based error handling |
| Promise-based filesystem API | Integrates with Async/Await | Requires asynchronous error handling |
| Database storage | Better for structured concurrent application data | Requires database setup and management |

### 💼 Career Connection

Understanding this behaviour is important for:

- Node.js backend development.
- Runtime engineering.
- Server performance.
- Systems programming.
- Developer tooling.
- Automation engineering.

**Engineering lesson:** Non-blocking I/O improves application responsiveness, but it does not automatically make CPU-intensive JavaScript parallel.

---

# ⚠️ 28. Common Node.js Mistakes

## Mistake 1 — Trying to Use Browser Globals

Incorrect:

```javascript
console.log(document.title);
```

In a normal Node.js environment, `document` is unavailable.

Use browser APIs in a browser environment.

## Mistake 2 — Forgetting to Await Filesystem Operations

Risky:

```javascript
async function readData() {

    const data = fs.readFile(
        "data.txt",
        "utf8"
    );

    console.log(data);

}
```

Here, `data` is a Promise when using `fs/promises`.

Correct:

```javascript
const data = await fs.readFile(
    "data.txt",
    "utf8"
);
```

## Mistake 3 — Confusing CommonJS and ESM

Incorrect in a standard ESM file:

```javascript
const fs = require("fs");
```

Use:

```javascript
import fs from "node:fs";
```

Or configure the project appropriately for CommonJS.

## Mistake 4 — Committing node_modules

Do not normally commit the `node_modules` directory.

Use `.gitignore`.

## Mistake 5 — Committing .env Files

Environment files may contain secrets.

Add them to `.gitignore`.

## Mistake 6 — Using Sync APIs in Server Request Paths

Synchronous filesystem operations can block the main JavaScript thread.

Prefer asynchronous APIs when appropriate.

## Mistake 7 — Assuming Node.js Is Only for Backend Servers

Node.js is also widely used for:

- Build tools.
- Package managers.
- Command-line tools.
- Testing frameworks.
- Automation.
- Development servers.

## Mistake 8 — Ignoring Dependency Security

Third-party packages can introduce vulnerabilities.

Use:

```bash
npm audit
```

Review reported issues rather than blindly applying every suggested fix.

---

# 🎓 29. AKTU Examination Preparation

## Important Definitions

### Q1. What is Node.js?

Node.js is an open-source, cross-platform JavaScript runtime environment that allows JavaScript to execute outside web browsers.

### Q2. What is V8?

V8 is Google's open-source JavaScript and WebAssembly engine used by Node.js to execute JavaScript.

### Q3. What is npm?

npm is a package-management tool and ecosystem used to install and manage JavaScript packages.

### Q4. What is REPL?

REPL stands for Read, Evaluate, Print, Loop. It provides an interactive environment for executing JavaScript expressions.

### Q5. What is package.json?

`package.json` is a project configuration file containing metadata, scripts, dependencies, and other package information.

### Q6. What is node_modules?

It is the directory where npm installs project dependencies.

### Q7. What is the fs module?

The File System module provides APIs for reading, writing, and managing files and directories.

### Q8. What is the path module?

The path module provides utilities for working with filesystem paths across operating systems.

### Q9. What is the process object?

The process object provides information about and control over the currently running Node.js process.

### Q10. What is libuv?

libuv is a cross-platform C library used by Node.js for event-loop functionality and asynchronous I/O support.

## Important Long-Answer Questions

1. Define Node.js and explain its architecture.
2. Explain the role of the V8 engine in Node.js.
3. Differentiate between JavaScript and Node.js.
4. Explain the Node.js REPL.
5. Explain npm and its important commands.
6. Explain package.json and package-lock.json.
7. Differentiate between CommonJS and ES Modules.
8. Explain the File System module with examples.
9. Explain the path and os modules.
10. Explain environment variables in Node.js.
11. Explain the process object.
12. Write a Node.js program to create an HTTP server.

---

# 💼 30. Technical Interview Questions

### Q1. Is Node.js a programming language?

No. It is a JavaScript runtime environment.

### Q2. Which JavaScript engine does Node.js use?

V8.

### Q3. What is libuv?

A cross-platform library providing event-loop and asynchronous I/O functionality used by Node.js.

### Q4. Is Node.js single-threaded?

JavaScript execution normally occurs on a main thread, but Node.js can use background threads, operating-system facilities, and Worker Threads.

### Q5. What is npm?

The package manager and package ecosystem commonly used with Node.js.

### Q6. What is package.json?

The main project metadata and configuration file in an npm package.

### Q7. Why is package-lock.json important?

It records resolved dependency information to support reproducible installations.

### Q8. What is the difference between require() and import?

`require()` is associated with CommonJS, whereas `import` is used by ECMAScript Modules.

### Q9. What is the difference between readFile() and readFileSync()?

`readFile()` is asynchronous, while `readFileSync()` blocks execution until the operation completes.

### Q10. What is process.argv?

An array containing the command-line arguments used to start the Node.js process.

### Q11. What is process.env?

An object containing environment variables available to the Node.js process.

### Q12. Why should node_modules not normally be committed?

It contains installed dependencies that can be reconstructed from package metadata and the lockfile.

### Q13. Can Node.js create an HTTP server?

Yes. Node.js provides a built-in HTTP module.

### Q14. What is the purpose of Worker Threads?

They allow JavaScript code to execute in separate threads, making them useful for suitable CPU-intensive workloads.

---

# 🧪 31. Knowledge Check — Predict Before Executing

## Challenge 1 — Node.js Environment

```javascript
console.log(typeof window);

console.log(typeof document);

console.log(typeof process);

console.log(typeof globalThis);
```

❓ What is the output in a normal Node.js environment?

## Challenge 2 — Command-Line Arguments

```javascript
console.log(process.argv.slice(2));
```

Execute:

```bash
node app.js Aman CSE 3
```

❓ What will be printed?

## Challenge 3 — Async File Reading

```javascript
import fs from "node:fs/promises";

async function test() {

    const data = await fs.readFile(
        "student.txt",
        "utf8"
    );

    console.log(data);

}

test();
```

❓ Why do we use `await`?

## Challenge 4 — CommonJS vs ESM

Identify the module system:

```javascript
const fs = require("fs");
```

And:

```javascript
import fs from "node:fs";
```

## Challenge 5 — package.json

❓ Explain the purpose of:

- `dependencies`
- `devDependencies`
- `scripts`
- `type`
- `version`

## Challenge 6 — Blocking vs Non-Blocking

Which operation blocks the JavaScript thread?

```javascript
fs.readFileSync("data.txt", "utf8");
```

or:

```javascript
await fs.readFile("data.txt", "utf8");
```

Explain.

## Challenge 7 — Environment Variables

```javascript
const port = process.env.PORT || 3000;

console.log(port);
```

❓ What happens if `PORT` is not defined?

## Challenge 8 — Engineering Question

A Node.js server receives many requests.

One request performs a CPU-intensive synchronous loop for ten seconds.

❓ What effect can this have on other requests handled by the same JavaScript thread?

---

# 🏗️ 32. Internship Engineering Assignment

## Project: Node.js Student Management CLI

Build a command-line student management application.

### Required Features

| Feature | Node.js Concept |
|---|---|
| Add student | Command-line arguments |
| List students | File System |
| Save records | `fs/promises` |
| Read records | `fs/promises` |
| Build file paths | `path` |
| Read system information | `os` |
| Read configuration | `process.env` |
| Organize code | ES Modules |
| Manage commands | npm scripts |

### Suggested Folder Structure

```text
node-student-manager/
│
├── package.json
├── package-lock.json
├── .gitignore
│
├── src/
│   ├── app.js
│   ├── student.js
│   └── storage.js
│
└── data/
    └── students.json
```

### Suggested Commands

```bash
npm start -- add Aman CSE
```

```bash
npm start -- list
```

```bash
npm start -- info
```

### Engineering Requirements

1. Use ES Modules.
2. Create reusable functions.
3. Store records in JSON.
4. Handle missing files.
5. Validate command-line arguments.
6. Handle invalid JSON.
7. Use asynchronous filesystem operations.
8. Separate storage logic from application logic.
9. Avoid committing generated dependencies or secrets.
10. Document the project in a README.

### Testing Checklist

- [ ] Application starts.
- [ ] Student records can be created.
- [ ] Existing records can be read.
- [ ] Invalid arguments are handled.
- [ ] Missing files are handled.
- [ ] Invalid JSON is handled.
- [ ] File paths work across operating systems.
- [ ] npm scripts execute correctly.
- [ ] Project structure is understandable.

---

# 📋 33. Chapter 29 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain Node.js.
- [ ] Differentiate Node.js and JavaScript.
- [ ] Explain V8.
- [ ] Explain libuv.
- [ ] Understand Node.js architecture.
- [ ] Install and verify Node.js.
- [ ] Execute JavaScript files.
- [ ] Use Node.js REPL.
- [ ] Understand Node.js global objects.
- [ ] Explain npm.
- [ ] Create package.json.
- [ ] Understand npm scripts.
- [ ] Explain node_modules.
- [ ] Understand package-lock.json.
- [ ] Differentiate CommonJS and ESM.
- [ ] Import built-in modules.
- [ ] Read and write files using fs.
- [ ] Work with filesystem paths.
- [ ] Retrieve operating-system information.
- [ ] Use environment variables.
- [ ] Understand process.argv.
- [ ] Create a basic HTTP server.
- [ ] Understand development tools.
- [ ] Build a command-line application.

---

# 🎯 34. Final Learning Outcome

After completing Chapter 29, you should understand how JavaScript applications execute outside the browser.

You should be able to:

- Run JavaScript using Node.js.
- Understand the Node.js runtime architecture.
- Use npm to manage dependencies.
- Organize projects using package.json.
- Work with CommonJS and ESM.
- Read and write files.
- Work with operating-system information.
- Use environment variables.
- Process command-line arguments.
- Create a basic HTTP server.
- Debug and test Node.js applications.

### Connection to the Next Chapter

# 📘 Chapter 30 — JavaScript Engineering Project: Interactive Student Management System

This is the final chapter of Module 07.

We will combine the major concepts from all previous chapters into one practical project.

### Planned Project Components

- 🖥️ Frontend interface.
- 📚 Student registration.
- 🔎 Student search.
- ✏️ Student information updates.
- 🗑️ Student deletion.
- 📊 Student statistics.
- 🌐 API communication.
- ⚡ Asynchronous JavaScript.
- 📦 Modular architecture.
- 🛠️ Node.js backend.
- 🧪 Testing and debugging.
- 📁 Professional project structure.
- 📖 Documentation.

🚀 **Today's engineering lesson:**

> JavaScript is not limited to browser interactions. With Node.js, the same language can power backend services, command-line applications, automation tools, and development infrastructure.
