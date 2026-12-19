# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🌐 CHAPTER 19 — BROWSER ARCHITECTURE & JAVASCRIPT ENVIRONMENT

> 🎯 **Internship Day 19:** Understanding how browsers load webpages, execute JavaScript, render content and expose browser APIs to web applications.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand what a web browser is.
- Understand browser architecture.
- Differentiate between browser engine and JavaScript engine.
- Understand rendering engines.
- Understand browser processes and threads.
- Understand how browsers load webpages.
- Understand HTML parsing.
- Understand DOM and CSSOM.
- Understand the rendering pipeline.
- Understand the `window` and `document` objects.
- Understand browser APIs.
- Understand the browser JavaScript environment.
- Understand script loading behaviour.
- Understand same-origin policy.
- Understand browser security fundamentals.
- Understand how JavaScript interacts with browser features.

💡 **Engineering objective:** Understand the environment in which frontend JavaScript executes, rather than treating the browser as merely a place to display HTML.

---

# 🧠 PART 1 — WHAT IS A WEB BROWSER?

# 2. What Is a Web Browser?

Imagine opening a website:

```text
https://example.com
```

You see:

- Text.
- Images.
- Buttons.
- Navigation menus.
- Forms.
- Animations.
- Interactive elements.

But the browser does much more than simply display files.

### 📖 Definition

A web browser is a software application that retrieves, processes and displays web content, while providing an environment for users to interact with websites.

Examples:

- Google Chrome
- Mozilla Firefox
- Microsoft Edge
- Safari
- Brave
- Opera

### What Does a Browser Do?

A browser performs several important operations:

1. Receives a URL.
2. Resolves the domain name.
3. Establishes a network connection.
4. Requests web resources.
5. Receives HTML, CSS, JavaScript and other resources.
6. Parses HTML.
7. Processes CSS.
8. Executes JavaScript.
9. Calculates layout.
10. Paints visual content.
11. Displays the webpage.
12. Handles user interaction.

### Real-World Analogy

Think of a browser as a restaurant.

| Restaurant | Browser |
|---|---|
| Customer order | URL request |
| Kitchen | Browser processing |
| Recipe | HTML, CSS, JavaScript |
| Food preparation | Parsing and rendering |
| Final dish | Rendered webpage |
| Customer interaction | User interaction |

The browser coordinates multiple components to produce the final experience.

---

# 3. What Is a Webpage?

A webpage is a document that a browser loads and renders.

A typical webpage uses three major technologies:

### HTML — Structure

```html
<h1>Welcome</h1>

<p>Learning JavaScript.</p>
```

Defines content and document structure.

### CSS — Presentation

```css
h1 {
    color: blue;
}
```

Defines how content looks.

### JavaScript — Behaviour

```javascript
console.log("Welcome to JavaScript!");
```

Adds programming logic and interactivity.

### Combined Example

Create three files.

**index.html**

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Website</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <h1 id="heading">Welcome!</h1>

    <p>My first webpage.</p>

    <script src="script.js"></script>

</body>
</html>
```

**style.css**

```css
body {
    font-family: Arial, sans-serif;
}

h1 {
    color: purple;
}
```

**script.js**

```javascript
console.log("JavaScript is running!");
```

When the browser loads `index.html`, it processes the linked resources and renders the page.

---

# ⚙️ PART 2 — BROWSER ARCHITECTURE

# 4. What Is Browser Architecture?

Browser architecture describes the major components and subsystems responsible for loading, rendering and executing web content.

A modern browser is not a single simple program performing every task in one place.

It is generally composed of multiple coordinated components and processes.

### Major Browser Components

1. User Interface
2. Browser Engine
3. Rendering Engine
4. JavaScript Engine
5. Networking
6. UI Backend or Graphics System
7. Data Storage

### Conceptual Architecture Diagram

```text
             WEB BROWSER
                  |
     ┌────────────┼────────────┐
     |            |            |
     v            v            v
 User Interface  Browser     Networking
                 Engine
                    |
                    v
             Rendering Engine
                    |
          ┌─────────┴─────────┐
          |                   |
          v                   v
        HTML/CSS          JavaScript
         Parser              Engine
          |                   |
          v                   v
         DOM               Execution
         CSSOM              Environment
          |                   |
          └─────────┬─────────┘
                    |
                    v
             Rendered Page
```

💡 This is a simplified conceptual diagram. Real browser implementations distribute these responsibilities differently.

---

# 5. User Interface

The browser user interface is the part users directly interact with.

Examples:

- Address bar.
- Back button.
- Forward button.
- Refresh button.
- Tabs.
- Bookmarks.
- Browser menus.
- Download interface.

When you enter:

```text
https://example.com
```

the browser UI receives the URL and initiates navigation.

The browser then coordinates the processes needed to load the requested page.

---

# 6. Browser Engine

### 📖 Definition

The browser engine coordinates browser operations, including communication between the user interface and other browser subsystems.

It helps manage the browser's overall processing workflow.

### Important

The terms browser engine and rendering engine are sometimes used differently across technical explanations.

A browser's architecture is implementation-dependent. Avoid assuming every browser has one identical internal component layout.

---

# 7. Rendering Engine

### 📖 Definition

A rendering engine processes web document content and converts it into visual output.

It handles important tasks such as:

- HTML parsing.
- CSS processing.
- Layout calculation.
- Painting.
- Coordination with compositing systems.

### Examples

| Browser | Rendering Engine |
|---|---|
| Google Chrome | Blink |
| Microsoft Edge | Blink |
| Brave | Blink |
| Mozilla Firefox | Gecko |
| Apple Safari | WebKit |

### Important Distinction

Blink, Gecko and WebKit are rendering-engine technologies.

They are not JavaScript engines.

---

# 8. JavaScript Engine

### 📖 Definition

A JavaScript engine is software that parses and executes JavaScript code.

Examples:

| JavaScript Engine | Commonly Used In |
|---|---|
| V8 | Chrome, Node.js |
| SpiderMonkey | Firefox |
| JavaScriptCore | Safari |
| Hermes | React Native applications |

### Example

```javascript
const message = "Hello Browser";

console.log(message);
```

The JavaScript engine processes and executes this code.

### Important

A JavaScript engine alone does not automatically provide every browser feature.

For example:

- `document`
- `window`
- `localStorage`
- `fetch`

These are provided by the browser environment through browser APIs.

This distinction is extremely important.

---

# 9. Browser Engine vs Rendering Engine vs JavaScript Engine

| Component | Main Responsibility |
|---|---|
| Browser Engine | Coordinates browser operations |
| Rendering Engine | Processes documents and produces visual output |
| JavaScript Engine | Executes JavaScript code |

### Example

When you click a button:

1. Browser receives the user interaction.
2. Browser event mechanisms identify the relevant event.
3. JavaScript event-handling code may execute.
4. JavaScript may modify the DOM.
5. The rendering system updates the visual page.

Different subsystems cooperate to complete the operation.

---

# 🧵 PART 3 — BROWSER PROCESSES AND THREADS

# 10. What Is a Process?

A process is an instance of a running program with its own execution environment and operating-system-managed resources.

A browser may use multiple processes for isolation, stability and performance.

For example:

- Browser process.
- Renderer processes.
- GPU process.
- Network-related processes.
- Utility processes.

The exact architecture differs across browsers and operating systems.

### Why Multiple Processes?

Imagine opening three websites.

If one website causes a renderer failure, process isolation can help prevent that failure from taking down the entire browser.

Benefits include:

- Better fault isolation.
- Security boundaries.
- Resource management.
- Parallel work.
- Stability.

### Important

A browser does not necessarily create one process per tab in every situation.

Modern browsers may use different process models depending on site isolation, memory constraints and implementation.

---

# 11. What Is a Thread?

A thread is an execution path within a process.

A process can contain multiple threads.

Threads allow different tasks to be performed concurrently.

Examples of browser-related work:

- JavaScript execution.
- Rendering-related work.
- Compositing.
- Networking.
- Input handling.

### Process vs Thread

| Process | Thread |
|---|---|
| Running program instance | Execution path inside a process |
| Has its own address space | Shares process memory with other threads |
| Provides isolation boundary | Provides concurrent execution |
| More heavyweight | Generally lighter than a process |

### Important

Do not assume that every browser uses exactly one main thread or exactly the same thread arrangement.

The architecture varies by browser engine and platform.

---

# 12. What Is the Main Thread?

In a typical browser renderer, the main thread handles important tasks such as:

- Running page JavaScript.
- Processing many DOM operations.
- Processing style calculations.
- Coordinating layout and rendering work.
- Handling many user-interface events.

Some work can be performed on other threads or processes.

### Why Is It Important?

Imagine a JavaScript program performs a huge calculation on the main thread.

```javascript
let total = 0;

for (let i = 0; i < 1000000000; i++) {

    total += i;

}
```

This can block the main thread for a significant amount of time.

Consequences may include:

- Buttons not responding.
- Animations appearing frozen.
- Scrolling becoming unresponsive.
- Delayed event handling.

### Engineering Lesson

Long-running work should be designed carefully.

Possible solutions include:

- Breaking work into smaller tasks.
- Using Web Workers for suitable background computations.
- Optimizing algorithms.
- Avoiding unnecessary DOM operations.

We will explore asynchronous JavaScript and event-loop behaviour in later chapters.

---

# 🌐 PART 4 — HOW A BROWSER LOADS A WEBSITE

# 13. What Happens When You Enter a URL?

Suppose you enter:

```text
https://example.com
```

What happens internally?

Let's understand the process.

### Step 1 — URL Processing

The browser interprets the URL.

A URL may contain:

```text
https://example.com/products?id=101
```

Components:

| Component | Value |
|---|---|
| Scheme | `https` |
| Host | `example.com` |
| Path | `/products` |
| Query | `id=101` |

### Step 2 — DNS Resolution

The browser or operating system resolves the hostname into an IP address using DNS mechanisms.

For example:

```text
example.com
      |
      v
 DNS Resolution
      |
      v
 IP Address
```

DNS caching may avoid a fresh lookup.

### Step 3 — Connection Establishment

For HTTPS, the browser establishes a secure connection.

Depending on the protocol, this may involve:

- TCP and TLS.
- QUIC and TLS.

The browser negotiates the required communication parameters.

### Step 4 — HTTP Request

The browser sends an HTTP request.

Conceptually:

```http
GET / HTTP/1.1
Host: example.com
```

The actual request format and protocol depend on HTTP version.

### Step 5 — Server Response

The server returns an HTTP response.

Example:

```http
HTTP/1.1 200 OK
Content-Type: text/html
```

The response body may contain HTML.

### Step 6 — HTML Parsing

The browser processes the HTML document and builds a DOM tree.

### Step 7 — CSS Processing

The browser loads stylesheets and processes CSS rules.

It builds CSS-related structures, commonly represented through the CSSOM.

### Step 8 — JavaScript Execution

The browser loads and executes JavaScript according to script-loading and module rules.

### Step 9 — Rendering

The browser calculates layout, paints visual content and composites the page.

### Complete Flow

```text
           Enter URL
               |
               v
          Parse URL
               |
               v
          DNS Lookup
               |
               v
       Establish Connection
               |
               v
         Send HTTP Request
               |
               v
        Receive HTML Response
               |
               v
          Parse HTML
               |
               v
             DOM
               |
               v
          Parse CSS
               |
               v
            CSSOM
               |
               v
       Style and Layout
               |
               v
             Paint
               |
               v
           Composite
               |
               v
        Display Webpage
```

💡 This is a simplified model. Browsers can parse, fetch and execute resources incrementally rather than waiting for every resource to finish before doing any work.

---

# 🧱 PART 5 — HTML PARSING AND DOM

# 14. What Is HTML Parsing?

HTML parsing is the process of reading HTML markup and converting it into a structured document representation.

Consider:

```html
<!DOCTYPE html>

<html>

<head>

    <title>My Website</title>

</head>

<body>

    <h1>Hello World</h1>

    <p>Learning JavaScript.</p>

</body>

</html>
```

The browser reads this markup and constructs a document tree.

That tree is represented through the Document Object Model.

---

# 15. What Is DOM?

### 📖 Definition

DOM stands for Document Object Model.

It is a programming interface that represents a document as a tree of objects.

JavaScript can use the DOM to:

- Read document elements.
- Modify text.
- Change attributes.
- Add elements.
- Remove elements.
- Handle user interaction.

### Example HTML

```html
<body>

    <h1>Welcome</h1>

    <p>Learning JavaScript</p>

</body>
```

### Conceptual DOM Tree

```text
Document
   |
   v
  HTML
   |
   ├────────────┐
   |            |
  HEAD         BODY
   |            |
  TITLE        H1
                |
                v
              Text
                |
                v
              P
                |
                v
              Text
```

### Important

The DOM is not simply the original HTML text.

It is a structured object model created by the browser.

JavaScript can interact with this model through browser APIs.

We will study DOM manipulation in detail in Chapter 20.

---

# 16. What Is CSSOM?

CSSOM stands for CSS Object Model.

It represents the browser's structured model of CSS rules and stylesheets.

Consider:

```css
body {
    background: white;
}

h1 {
    color: purple;
}
```

The browser parses CSS and constructs style-related structures.

These structures help determine how document elements should appear.

### DOM vs CSSOM

| DOM | CSSOM |
|---|---|
| Represents document structure | Represents CSS style rules |
| Built from HTML | Built from CSS |
| Contains document nodes | Contains stylesheet rules and style information |
| Used for document manipulation | Used for style processing |

Both contribute to rendering.

---

# 🎨 PART 6 — BROWSER RENDERING PIPELINE

# 17. What Is the Rendering Pipeline?

The rendering pipeline describes how browsers transform document and style information into pixels displayed on the screen.

A simplified pipeline contains:

1. DOM construction.
2. CSSOM construction.
3. Style calculation.
4. Layout.
5. Paint.
6. Compositing.

### Pipeline Diagram

```text
        HTML
          |
          v
         DOM

        CSS
          |
          v
        CSSOM

          |
          v
     Style Calculation
          |
          v
        Layout
          |
          v
         Paint
          |
          v
       Composite
          |
          v
       Screen Pixels
```

---

# 18. Style Calculation

The browser determines which CSS declarations apply to elements.

Example:

```html
<h1 class="title">Hello</h1>
```

```css
.title {
    color: blue;
    font-size: 30px;
}
```

The browser calculates the styles applicable to the heading.

The resulting style information is used by later rendering stages.

---

# 19. Layout

Layout determines the size and position of elements.

Example:

```css
.container {
    width: 500px;
    padding: 20px;
}

.box {
    width: 200px;
    height: 100px;
}
```

The browser calculates:

- Element dimensions.
- Positioning.
- Spacing.
- Relationships between elements.

Layout is also commonly called reflow in browser-development discussions.

### Example

If an element's width changes, the browser may need to recalculate layout.

---

# 20. Paint

Painting converts visual information into drawing operations.

Examples:

- Text.
- Background colours.
- Borders.
- Shadows.
- Images.

The browser prepares the visual output for display.

---

# 21. Compositing

Compositing combines visual layers into the final displayed image.

Modern browsers may use GPU acceleration for suitable compositing operations.

For example, some animations can be handled efficiently through compositor-supported properties.

### Important Engineering Note

Not every CSS property has the same rendering cost.

Changes that trigger layout or extensive painting may be more expensive than compositor-friendly changes.

For example:

```css
transform: translateX(20px);
```

can often be handled more efficiently than repeatedly changing layout properties such as width or position.

However, actual performance depends on the browser, element and rendering context.

---

# 22. Reflow vs Repaint

These concepts are important in frontend performance.

### Reflow

Reflow means recalculating layout because an element's geometry or related layout information changes.

Examples:

- Width changes.
- Height changes.
- Font size changes.
- Element insertion affecting layout.

### Repaint

Repaint means redrawing visual appearance without necessarily recalculating layout.

Example:

```javascript
element.style.backgroundColor = "red";
```

If the change does not affect geometry, it may require repainting without a full layout recalculation.

### Comparison

| Reflow | Repaint |
|---|---|
| Recalculates layout | Redraws visual appearance |
| Often more expensive | Often less expensive |
| May cause repaint | Does not necessarily cause reflow |
| Can affect element geometry | Usually concerns appearance |

💡 Avoid unnecessary DOM reads and writes that repeatedly force layout calculations.

---

# 🪟 PART 7 — WINDOW OBJECT

# 23. What Is the Window Object?

In a typical browser window or tab, `window` represents the global window object.

It exposes many browser-related APIs and properties.

Example:

```javascript
console.log(window);
```

The browser provides this object to page JavaScript.

### Important Properties

```javascript
window.innerWidth;
```

Returns the layout viewport's width in CSS pixels.

```javascript
window.innerHeight;
```

Returns the layout viewport's height in CSS pixels.

```javascript
window.location;
```

Provides information about the current URL and navigation.

```javascript
window.navigator;
```

Provides information about the browser and its environment.

```javascript
window.localStorage;
```

Provides access to local storage when available.

### Example

```javascript
console.log(window.innerWidth);

console.log(window.innerHeight);

console.log(window.location.href);
```

---

# 24. Window as the Global Object

In classic browser scripts, top-level `var` and function declarations can become properties of the global object under certain conditions.

Example:

```html
<script>

    var studentName = "Aman";

    function greet() {

        console.log("Hello");

    }

    console.log(window.studentName);

    console.log(window.greet);

</script>
```

Output:

```text
Aman

ƒ greet()
```

### Important Difference: Modules

Top-level declarations inside JavaScript modules do not automatically become properties of `window`.

Example:

```html
<script type="module">

    const name = "Aman";

    console.log(window.name);

</script>
```

The module's top-level `name` binding is not automatically attached to `window`.

This is an important difference between classic scripts and modules.

---

# 25. Common Window Methods

### alert()

Displays a browser dialog.

```javascript
window.alert("Welcome!");
```

### confirm()

Displays a confirmation dialog.

```javascript
const answer = window.confirm("Are you sure?");

console.log(answer);
```

Returns a boolean.

### prompt()

Requests input from the user.

```javascript
const name = window.prompt("Enter your name:");

console.log(name);
```

Returns a string or `null` when cancelled.

### setTimeout()

Schedules a callback to run after a specified delay.

```javascript
setTimeout(() => {

    console.log("Hello after 2 seconds");

}, 2000);
```

### setInterval()

Schedules repeated callback execution.

```javascript
setInterval(() => {

    console.log("Running...");

}, 1000);
```

These methods are browser APIs, not core ECMAScript language features.

---

# 📄 PART 8 — DOCUMENT OBJECT

# 26. What Is the Document Object?

The `document` object represents the currently loaded HTML document.

It provides access to the DOM.

Example:

```javascript
console.log(document);
```

The document is available in a typical browser page context.

### Important Properties

```javascript
document.title;
```

Returns the document title.

```javascript
document.URL;
```

Returns the document URL.

```javascript
document.body;
```

Returns the body element.

```javascript
document.head;
```

Returns the head element.

### Example

```javascript
console.log(document.title);

console.log(document.body);

console.log(document.head);
```

### Window vs Document

| Window | Document |
|---|---|
| Represents browser window/global environment | Represents loaded document |
| Provides browser APIs | Provides document and DOM APIs |
| Contains `document` property | Accessed through `window.document` |
| Provides location and timers | Provides elements and document structure |

### Relationship

```text
Window
  |
  v
Document
  |
  v
DOM Tree
  |
  v
HTML Elements
```

---

# 🌐 PART 9 — BROWSER APIs

# 27. What Are Browser APIs?

Browser APIs are interfaces provided by the browser environment that allow JavaScript to interact with browser capabilities.

JavaScript itself is a language.

The browser adds capabilities around that language.

### Examples

| API | Purpose |
|---|---|
| DOM API | Work with webpage structure |
| Fetch API | Make network requests |
| Storage API | Store browser data |
| Geolocation API | Request location information |
| Canvas API | Draw graphics |
| Web Audio API | Process audio |
| Web Workers API | Run suitable background JavaScript |
| History API | Work with session history |
| Clipboard API | Access clipboard under required permissions |
| Notifications API | Display notifications subject to permission |

### Example — Fetch API

```javascript
fetch("https://example.com/data")
    .then(response => {

        console.log(response.status);

    })
    .catch(error => {

        console.error(error);

    });
```

`fetch()` is provided by modern browser environments.

It is not a core JavaScript language function.

### Important

Browser APIs have their own specifications and support requirements.

Some APIs require:

- Secure contexts.
- User permissions.
- Specific browser capabilities.
- Appropriate user activation.

---

# 28. JavaScript vs Browser APIs

Consider:

```javascript
const numbers = [10, 20, 30];

console.log(numbers.map(number => number * 2));
```

This uses JavaScript language features and built-in objects.

Now:

```javascript
document.title = "My Application";
```

This uses the browser's Document API.

Another example:

```javascript
fetch("/api/students");
```

This uses the browser's Fetch API.

### Comparison

| Feature | Provided By |
|---|---|
| Variables | ECMAScript |
| Functions | ECMAScript |
| Arrays | ECMAScript |
| Objects | ECMAScript |
| Promises | ECMAScript |
| DOM | Browser environment |
| `window` | Browser environment |
| `document` | Browser environment |
| `fetch()` | Browser API |
| `localStorage` | Browser API |

This distinction helps developers understand why JavaScript behaves differently in browsers and Node.js.

---

# 🧩 PART 10 — SCRIPT LOADING BEHAVIOUR

# 29. How Does the Browser Load JavaScript?

Consider:

```html
<!DOCTYPE html>
<html>
<head>

    <script src="script.js"></script>

</head>

<body>

    <h1>Hello World</h1>

</body>
</html>
```

A classic external script without `async` or `defer` can block HTML parsing while it is fetched and executed.

This means the browser may not have parsed the `<h1>` when the script runs.

If the script attempts to access it immediately, the element may not exist yet in the DOM.

### Example

```javascript
const heading = document.querySelector("h1");

console.log(heading);
```

If executed before the browser parses the heading, the result may be:

```text
null
```

---

# 30. Using defer

```html
<script src="script.js" defer></script>
```

The browser can fetch the script while continuing to parse HTML.

A deferred classic script executes after HTML parsing has completed and before the `DOMContentLoaded` event.

### Visual Flow

```text
HTML Parsing ───────────────────────>
       |
       | Script Download
       |
       v
Script Ready
       |
       v
HTML Parsing Completed
       |
       v
Execute Deferred Script
       |
       v
DOMContentLoaded
```

Deferred classic scripts execute in document order.

---

# 31. Using async

```html
<script src="script.js" async></script>
```

An asynchronous classic script downloads without blocking HTML parsing.

When the script becomes available, the browser can execute it, interrupting parsing if necessary.

### Important

- Execution order is not guaranteed between multiple independent async scripts.
- Async scripts are suitable when execution order and dependency relationships are not important.

### Comparison

| Feature | Normal Script | defer | async |
|---|---|---|---|
| Download | Can block parsing | Parallel with parsing | Parallel with parsing |
| Execution | Immediately when reached after loading | After HTML parsing | As soon as ready |
| Preserves order between scripts | Yes, for parser-inserted classic scripts | Yes | No guarantee |
| Typical Use | Small dependent scripts | DOM-dependent scripts | Independent scripts |

---

# 32. JavaScript Modules

Modern JavaScript supports modules.

Example:

```html
<script type="module" src="app.js"></script>
```

Module scripts:

- Are deferred by default.
- Use module scope.
- Support `import` and `export`.
- Execute in strict mode.
- Have their own module-loading behaviour.

Example:

**math.js**

```javascript
export function add(a, b) {

    return a + b;

}
```

**app.js**

```javascript
import { add } from "./math.js";

console.log(add(10, 20));
```

### Important

Modules loaded through a browser generally need to be served through an appropriate web server rather than opened using arbitrary `file://` URLs, because module loading follows browser security and origin rules.

---

# 🔐 PART 11 — BROWSER SECURITY FUNDAMENTALS

# 33. Why Does Browser Security Matter?

A browser executes code from many different websites.

Imagine opening:

- Your university portal.
- Your email account.
- A shopping website.
- A random external webpage.

One website should not automatically be able to read another website's private data.

Browser security mechanisms help enforce these boundaries.

---

# 34. Same-Origin Policy

### 📖 Definition

The Same-Origin Policy is a browser security mechanism that restricts how documents and scripts from one origin can interact with resources from another origin.

An origin is defined by:

1. Scheme.
2. Host.
3. Port.

### Example

Consider:

```text
https://example.com
```

Its origin components are:

```text
Scheme: https
Host: example.com
Port: 443 (default HTTPS port)
```

Now compare:

| URL | Same Origin? |
|---|---|
| `https://example.com/about` | Yes |
| `https://example.com/contact` | Yes |
| `http://example.com` | No |
| `https://api.example.com` | No |
| `https://example.com:8443` | No |

Paths do not change the origin.

Scheme, host and port differences do.

### Important

Same-Origin Policy does not mean cross-origin requests are always impossible.

The browser has controlled mechanisms such as CORS for permitting certain cross-origin interactions.

---

# 35. What Is CORS?

CORS stands for Cross-Origin Resource Sharing.

It is a browser security mechanism based on HTTP headers that allows servers to specify which cross-origin requests are permitted to access their responses.

### Example

Frontend:

```text
https://frontend.example
```

Backend:

```text
https://api.example
```

These are different origins.

The backend may return a response header such as:

```http
Access-Control-Allow-Origin: https://frontend.example
```

This indicates that the specified origin is allowed to access the response under the applicable CORS rules.

### Important

CORS is primarily enforced by browsers.

It is not a replacement for server-side authentication or authorization.

A server must still validate requests and enforce access controls.

---

# 36. Secure Contexts

Some browser APIs require a secure context.

For example, many powerful web platform APIs are restricted to secure origins.

HTTPS is generally required.

Local development origins such as `localhost` receive special treatment for many secure-context features.

### Why?

Secure contexts help protect users from certain network-level attacks and unsafe environments.

---

# 37. Cross-Site Scripting (XSS) Introduction

XSS stands for Cross-Site Scripting.

It is a security vulnerability in which untrusted content is interpreted as executable script in a webpage.

Example of dangerous code:

```javascript
element.innerHTML = userInput;
```

If `userInput` contains malicious HTML or script-capable content, it may introduce an XSS vulnerability.

### Safer Approach for Plain Text

```javascript
element.textContent = userInput;
```

`textContent` treats the supplied value as text rather than parsing it as HTML.

### Important Engineering Rules

- Treat external input as untrusted.
- Avoid inserting untrusted strings into `innerHTML`.
- Use appropriate output encoding.
- Validate data on the server.
- Use Content Security Policy where appropriate.
- Use trusted sanitization libraries when HTML insertion is genuinely required.

We will explore DOM manipulation and secure frontend coding in Chapter 20.

---

# 🧪 PART 12 — PRACTICAL INTERNSHIP LABS

# 38. Practical Lab 1 — Inspect Browser Environment

Create:

```text
browser-lab/
    index.html
    script.js
```

**index.html**

```html
<!DOCTYPE html>
<html>
<head>

    <title>Browser Inspection Lab</title>

</head>

<body>

    <h1>Browser Environment</h1>

    <script src="script.js"></script>

</body>
</html>
```

**script.js**

```javascript
console.log("Window:", window);

console.log("Document:", document);

console.log("Title:", document.title);

console.log("URL:", window.location.href);

console.log("Width:", window.innerWidth);

console.log("Height:", window.innerHeight);

console.log("User Agent:", navigator.userAgent);
```

### Tasks

1. Open the page in your browser.
2. Open Developer Tools.
3. Open Console.
4. Inspect every output.
5. Resize the browser.
6. Observe changes in viewport dimensions.

### Concepts Tested

- Window.
- Document.
- Navigator.
- Console.
- Browser environment.

---

# 39. Practical Lab 2 — Understand DOM Structure

Use:

```html
<!DOCTYPE html>
<html>
<body>

    <h1 id="title">Hello Developer</h1>

    <p>Understanding browser architecture.</p>

</body>
</html>
```

Open the browser's Developer Tools.

Go to the Elements panel.

Inspect:

- `html`
- `head`
- `body`
- `h1`
- `p`

Observe how the browser represents the document as a tree.

### Challenge

Find the heading in the DOM and inspect its attributes.

Do not modify it yet.

We will perform DOM manipulation in Chapter 20.

---

# 40. Practical Lab 3 — Observe Script Loading

Create three HTML files.

### normal.html

```html
<!DOCTYPE html>
<html>
<head>

    <script src="normal.js"></script>

</head>

<body>

    <h1>Hello Browser</h1>

</body>
</html>
```

**normal.js**

```javascript
const heading = document.querySelector("h1");

console.log(heading);
```

### deferred.html

```html
<!DOCTYPE html>
<html>
<head>

    <script src="deferred.js" defer></script>

</head>

<body>

    <h1>Hello Browser</h1>

</body>
</html>
```

**deferred.js**

```javascript
const heading = document.querySelector("h1");

console.log(heading);
```

### Tasks

1. Run both pages through a local development server.
2. Inspect the console.
3. Compare the results.
4. Explain why script-loading behaviour changes the result.

---

# 41. Practical Lab 4 — Inspect the Rendering Pipeline

Create:

```html
<!DOCTYPE html>
<html>
<head>

    <style>

        .box {

            width: 200px;

            height: 100px;

            background: purple;

        }

    </style>

</head>

<body>

    <div class="box"></div>

</body>
</html>
```

Open browser DevTools.

Inspect the element.

Observe:

- Computed styles.
- Width.
- Height.
- Background.
- Layout information.

Now modify the width through the Styles panel.

Observe how the element's layout changes.

### Concepts Tested

- DOM.
- CSSOM.
- Computed styles.
- Layout.
- Painting.

---

# 🏢 PART 13 — HYPOTHETICAL INDUSTRY REALITY CHECK

# 42. Scenario: Frontend Application Is Slow

Imagine a company operates an online university portal.

Students report:

- Buttons respond slowly.
- Scrolling feels stuck.
- Animations freeze.
- The page takes too long to update.

### 🚨 Production Problem

The frontend performs a very large synchronous JavaScript calculation on the browser's main thread.

Example:

```javascript
function processStudents(students) {

    let total = 0;

    for (let i = 0; i < students.length; i++) {

        for (let j = 0; j < 100000; j++) {

            total += students[i].marks;

        }

    }

    return total;

}
```

This code performs unnecessary repeated work.

### 🔍 Root Cause

The application blocks the main thread with expensive synchronous computation.

### Step 1 — Inspect

Use browser performance tools to record the interaction.

Look for:

- Long tasks.
- Expensive JavaScript functions.
- Repeated layout work.
- Excessive rendering.

### Step 2 — Improve the Algorithm

If the goal is to calculate the total marks:

```javascript
function processStudents(students) {

    let total = 0;

    for (let i = 0; i < students.length; i++) {

        total += students[i].marks;

    }

    return total;

}
```

The original version performs work proportional to approximately:

```text
O(n × 100000)
```

The improved version performs:

```text
O(n)
```

### Step 3 — Consider Background Processing

For genuinely expensive independent calculations, a Web Worker may help move work away from the main thread.

### Step 4 — Test

Verify:

- Correct total.
- Faster interaction.
- No UI freezing.
- No regression in other functionality.

### Engineering Trade-Off

Web Workers have communication and data-transfer costs.

They are not required for every calculation.

Optimize the algorithm first, then move suitable heavy work off the main thread when justified.

### Career Connection

Understanding browser architecture is valuable for:

- Frontend performance engineering.
- React and other framework development.
- Browser debugging.
- Web application security.
- Web platform development.

**This is a hypothetical engineering scenario.**

---

# 🎓 PART 14 — AKTU EXAMINATION PREPARATION

# 43. Important 2-Mark Questions

1. Define a web browser.
2. What is browser architecture?
3. What is a rendering engine?
4. What is a JavaScript engine?
5. Name three JavaScript engines.
6. What is DOM?
7. What is CSSOM?
8. Define the rendering pipeline.
9. What is the window object?
10. What is the document object?
11. What are browser APIs?
12. What is the Same-Origin Policy?
13. What is CORS?
14. What is a browser process?
15. Differentiate between process and thread.
16. What is the purpose of `defer`?
17. What is the purpose of `async`?

# 44. Important 5-Mark Questions

1. Explain browser architecture with a diagram.
2. Differentiate between browser engine, rendering engine and JavaScript engine.
3. Explain the process of loading a webpage.
4. Explain DOM and CSSOM.
5. Explain the browser rendering pipeline.
6. Explain the window and document objects.
7. Explain browser APIs with examples.
8. Differentiate between `async` and `defer`.
9. Explain the Same-Origin Policy.
10. Explain the role of the main thread.

# 45. Important 10-Mark Questions

1. Explain modern browser architecture with a suitable diagram.
2. Describe how a browser loads and renders a webpage.
3. Explain DOM, CSSOM and the browser rendering pipeline.
4. Explain the role of JavaScript engines and rendering engines.
5. Explain the browser JavaScript execution environment.
6. Explain Same-Origin Policy and CORS with examples.
7. Explain the differences between normal, async, defer and module scripts.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark browser architecture question:

1. Define browser architecture.
2. Draw the architecture diagram.
3. Explain user interface.
4. Explain browser engine.
5. Explain rendering engine.
6. Explain JavaScript engine.
7. Explain networking.
8. Explain DOM and CSSOM.
9. Explain rendering stages.
10. Write a short conclusion.

---

# 💼 PART 15 — INTERVIEW PREPARATION

# 46. Important Interview Questions

### Q1. What happens when you enter a URL in the browser?

The browser processes the URL, resolves the hostname, establishes the required connection, sends HTTP requests, receives resources, parses documents, executes scripts and renders the page.

### Q2. What is a rendering engine?

A component responsible for processing web document content and producing visual output.

### Q3. What is a JavaScript engine?

A runtime component that parses and executes JavaScript code.

### Q4. What is the difference between V8 and Blink?

V8 is a JavaScript engine. Blink is a rendering engine.

### Q5. What is DOM?

DOM is a programming interface representing a document as a tree of objects.

### Q6. What is CSSOM?

CSSOM represents CSS stylesheets and their rules in a structured object model.

### Q7. What is the rendering pipeline?

The process of transforming document and style information into pixels through style calculation, layout, painting and compositing.

### Q8. What is the difference between window and document?

`window` represents the browser window/global environment, while `document` represents the loaded document.

### Q9. What is the main thread?

An important execution thread in the browser renderer responsible for JavaScript and many document-related operations.

### Q10. What is a Web Worker?

A browser API that allows suitable JavaScript tasks to execute in a background worker context.

### Q11. What is the difference between async and defer?

Both allow script downloading without blocking HTML parsing during the download. Async scripts execute as soon as ready, while deferred classic scripts execute after HTML parsing and preserve document order.

### Q12. What is Same-Origin Policy?

A browser security mechanism that restricts interactions between resources from different origins.

### Q13. What is CORS?

A mechanism that uses HTTP headers to permit controlled cross-origin access.

### Q14. Is DOM part of JavaScript?

No. DOM is a web platform API that browsers expose to JavaScript.

### Q15. Does Node.js have a document object?

Not by default. Node.js does not provide a browser DOM environment automatically.

---

# 🧠 PART 16 — KNOWLEDGE CHECK

# 47. Test Your Understanding

Try to answer without searching.

## Challenge 1 — Browser Components

Match each component with its responsibility.

| Component | Responsibility |
|---|---|
| V8 | ? |
| Blink | ? |
| DOM | ? |
| CSSOM | ? |
| Browser UI | ? |

## Challenge 2 — URL Loading

Arrange these stages in the correct order:

- HTML parsing.
- DNS resolution.
- HTTP request.
- URL processing.
- Response received.
- Rendering.
- Connection establishment.

Explain why this is a simplified sequence rather than a complete description of every browser navigation.

## Challenge 3 — Window vs Document

Predict what each statement represents:

```javascript
console.log(window);

console.log(document);

console.log(window.document === document);

console.log(document.title);
```

Explain the relationship between the first three expressions.

## Challenge 4 — Script Loading

Consider:

```html
<head>

    <script src="app.js"></script>

</head>

<body>

    <h1>Hello</h1>

</body>
```

Why might `document.querySelector("h1")` return `null` inside `app.js`?

How does adding `defer` change the behaviour?

## Challenge 5 — JavaScript vs Browser APIs

Classify the following:

```javascript
const numbers = [1, 2, 3];

console.log(numbers.map(number => number * 2));

document.title = "My Website";

fetch("/api/students");

Promise.resolve("Done");
```

Which features belong to ECMAScript and which are browser APIs?

## Challenge 6 — Main Thread

Why can a long-running JavaScript loop make a webpage unresponsive?

Explain one suitable solution.

## Challenge 7 — Same-Origin Policy

Compare:

```text
https://example.com/page1
https://example.com/page2
http://example.com/page1
https://api.example.com/page1
https://example.com:8080/page1
```

Identify which URLs share an origin with the first URL.

Explain your answer using scheme, host and port.

---

# 🔴 PART 17 — ENGINEERING CHALLENGE

# 48. Build a Browser Environment Inspector

Create a small browser-based project.

### Project Structure

```text
browser-inspector/
│
├── index.html
├── style.css
└── script.js
```

### Requirement 1 — Browser Information

Display:

- Current page URL.
- Document title.
- Viewport width.
- Viewport height.
- Language preference.

### Requirement 2 — Document Information

Display:

- Number of elements in the document.
- Number of images.
- Number of links.
- Number of headings.

### Requirement 3 — Responsive Viewport

Update viewport information when the browser is resized.

### Requirement 4 — Debugging

Use:

- `console.log()`
- `console.table()`
- Browser DevTools
- Breakpoints

### Requirement 5 — Security

Do not insert untrusted strings using `innerHTML`.

Use safe DOM APIs for displaying text.

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Display URL and title | Browser APIs |
| 🟡 Intermediate | Inspect DOM elements | DOM understanding |
| 🟠 Advanced | Track viewport changes | Events and browser environment |
| 🔴 Engineering | Complete inspector | Integration and debugging |

---

# 🧪 PART 18 — TESTING STRATEGY

# 49. Test Your Browser Inspector

| Test | Expected Behaviour |
|---|---|
| Open page | Browser information displayed |
| Resize browser | Viewport dimensions update |
| Change page title | Updated title can be inspected |
| Add an image | Image count increases |
| Add a link | Link count increases |
| Add a heading | Heading count increases |
| Reload page | Inspector initializes correctly |
| Inspect console | No unexpected errors |

### Professional Testing Principle

Test the application under different browser conditions.

Do not assume that all browsers expose identical APIs or behave identically in every environment.

Check compatibility and feature availability when using newer browser capabilities.

---

# 📚 PART 19 — CHAPTER COMPLETION CHECKLIST

# 50. Completion Checklist

- [ ] I understand what a web browser is.
- [ ] I understand browser architecture.
- [ ] I understand browser engines.
- [ ] I understand rendering engines.
- [ ] I understand JavaScript engines.
- [ ] I can differentiate Blink, Gecko and WebKit.
- [ ] I understand browser processes.
- [ ] I understand threads.
- [ ] I understand the main thread.
- [ ] I understand URL processing.
- [ ] I understand DNS resolution.
- [ ] I understand HTTP requests.
- [ ] I understand HTML parsing.
- [ ] I understand DOM.
- [ ] I understand CSSOM.
- [ ] I understand the rendering pipeline.
- [ ] I understand layout and paint.
- [ ] I understand compositing.
- [ ] I understand reflow and repaint.
- [ ] I understand window.
- [ ] I understand document.
- [ ] I understand browser APIs.
- [ ] I understand script loading.
- [ ] I understand async and defer.
- [ ] I understand JavaScript modules.
- [ ] I understand Same-Origin Policy.
- [ ] I understand CORS.
- [ ] I understand basic browser security.
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.
- [ ] I attempted the engineering challenge.

---

# 🚀 PART 20 — WHAT'S NEXT?

# CHAPTER 20 — DOM FUNDAMENTALS & DOM MANIPULATION

Now that we understand how browsers construct and expose the document, it is time to interact with webpage elements using JavaScript.

### Upcoming Topics

1. DOM introduction.
2. DOM tree.
3. Selecting elements.
4. `getElementById()`.
5. `querySelector()`.
6. `querySelectorAll()`.
7. Reading and modifying text.
8. HTML manipulation.
9. CSS manipulation.
10. Attributes.
11. Creating elements.
12. Appending elements.
13. Removing elements.
14. Traversing the DOM.
15. Practical DOM projects.

### Internship Day 20

We will build interactive webpages by controlling HTML elements using JavaScript.

🔥 This is where frontend JavaScript becomes much more visual and practical.

---

# 💡 FINAL ENGINEERING ADVICE

Remember:

- Browser is an application that loads and renders web content.
- Rendering engines process HTML and CSS into visual output.
- JavaScript engines execute JavaScript.
- DOM represents document structure.
- CSSOM represents CSS-related structures.
- Browser APIs provide capabilities beyond core JavaScript.
- `window` represents the browser window/global environment.
- `document` represents the loaded document.
- The rendering pipeline transforms document and style information into pixels.
- The main thread handles JavaScript and many document-related tasks.
- `async`, `defer` and module scripts have different loading semantics.
- Same-Origin Policy helps isolate websites.
- CORS enables controlled cross-origin access.

**A frontend developer should understand not only what JavaScript does, but also how the browser makes it happen.** 🌐
