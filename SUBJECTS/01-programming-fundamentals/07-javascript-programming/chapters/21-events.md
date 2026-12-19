# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 21 — Events & Event Handling

> 🎯 **Internship Day 21:** Making Web Applications Interactive  
> 🧑‍💻 **Focus:** Browser Events, Event Listeners, Event Propagation, Event Delegation  
> 🏢 **Engineering Goal:** Build interactive interfaces that respond reliably to user actions.

---

# 🗺️ 1. What Are Events in JavaScript?

Imagine opening a student management dashboard.

You can:

- 🖱️ Click a button to add a student.
- ⌨️ Type a name into a search box.
- 📋 Submit a registration form.
- 🖱️ Move your mouse over a menu.
- ⌨️ Press Escape to close a dialog.
- 📱 Resize the browser window.

These actions generate **events**.

### Definition

An event is an action or occurrence detected by the browser that JavaScript can respond to.

JavaScript uses an event-driven programming model to execute code when particular events occur.

### Basic Example

```html
<button id="clickButton">Click Me</button>

<script>
    const button = document.getElementById("clickButton");

    button.addEventListener("click", function () {
        console.log("Button was clicked!");
    });
</script>
```

### What happens?

1. Browser loads the HTML.
2. JavaScript selects the button.
3. `addEventListener()` registers a listener.
4. User clicks the button.
5. Browser dispatches a click event.
6. JavaScript executes the registered callback.

💡 **Important:** Registering an event listener does not execute its callback immediately. It waits until the corresponding event occurs.

---

# 🎯 2. Event-Driven Programming

In traditional sequential programming, instructions generally execute in a predetermined sequence.

```javascript
console.log("Start");

console.log("Processing");

console.log("End");
```

Output:

```text
Start
Processing
End
```

In event-driven programming, execution can depend on external events.

```javascript
console.log("Application started");

button.addEventListener("click", () => {
    console.log("User clicked the button");
});

console.log("Application ready");
```

Output before clicking:

```text
Application started
Application ready
```

After clicking:

```text
User clicked the button
```

### 🧠 Key Concept

The browser manages event detection and dispatch. JavaScript supplies callback functions that execute when the appropriate events are dispatched.

### Where is event-driven programming used?

| Application | Event |
|---|---|
| Login page | Form submission |
| Search engine | Input event |
| Dropdown menu | Click event |
| Video player | Play/Pause event |
| Keyboard shortcuts | Keydown event |
| Shopping cart | Button click |
| Online editor | Keyboard and input events |
| Dashboard | Window resize |

---

# 🧩 3. Types of JavaScript Events

Browser events can be classified into different categories.

## 3.1 Mouse Events 🖱️

These events occur due to mouse interactions.

| Event | Description |
|---|---|
| `click` | Element is clicked |
| `dblclick` | Element is double-clicked |
| `mousedown` | Mouse button is pressed |
| `mouseup` | Mouse button is released |
| `mousemove` | Mouse moves over an element |
| `mouseover` | Pointer enters an element or its descendant |
| `mouseout` | Pointer leaves an element or its descendant |
| `mouseenter` | Pointer enters an element |
| `mouseleave` | Pointer leaves an element |
| `contextmenu` | Context menu is requested |

Example:

```javascript
const button = document.querySelector("#myButton");

button.addEventListener("mouseenter", () => {
    console.log("Mouse entered!");
});

button.addEventListener("mouseleave", () => {
    console.log("Mouse left!");
});
```

💡 `mouseenter` and `mouseleave` do not bubble, unlike `mouseover` and `mouseout`.

## 3.2 Keyboard Events ⌨️

These events occur when the user interacts with the keyboard.

| Event | Description |
|---|---|
| `keydown` | A key is pressed |
| `keyup` | A key is released |

Example:

```javascript
document.addEventListener("keydown", (event) => {
    console.log("Key pressed:", event.key);
});
```

Possible output:

```text
Key pressed: a
Key pressed: Enter
Key pressed: Escape
```

### `event.key` vs `event.code`

```javascript
document.addEventListener("keydown", (event) => {
    console.log("Key:", event.key);
    console.log("Physical key:", event.code);
});
```

| Property | Meaning |
|---|---|
| `event.key` | Character or key value produced |
| `event.code` | Physical keyboard key identifier |

For example:

- `event.key` might be `"a"` or `"A"` depending on the input state.
- `event.code` might be `"KeyA"`.

⚠️ Avoid using deprecated `keyCode`. Prefer `key` or `code`.

## 3.3 Form and Input Events 📝

| Event | Description |
|---|---|
| `input` | Value changes through user input |
| `change` | A value change is committed |
| `submit` | Form submission is requested |
| `reset` | Form reset is requested |
| `focus` | Element receives focus |
| `blur` | Element loses focus |

Example:

```html
<input type="text" id="username" placeholder="Enter username">
```

```javascript
const username = document.querySelector("#username");

username.addEventListener("input", (event) => {
    console.log(event.target.value);
});
```

The callback executes as the user changes the input.

### `input` vs `change`

- `input`: generally fires as the user modifies the value.
- `change`: fires when the value change is committed according to that control's behaviour.

For a text input, `change` commonly fires when the user leaves the field after modifying it.

## 3.4 Window and Document Events 🌐

| Event | Description |
|---|---|
| `DOMContentLoaded` | HTML document has been parsed |
| `load` | Page and dependent resources have finished loading |
| `resize` | Browser viewport size changes |
| `scroll` | Document or element scrolls |
| `online` | Browser detects network connectivity |
| `offline` | Browser detects loss of network connectivity |

Example:

```javascript
window.addEventListener("resize", () => {
    console.log("Window resized");
});
```

## 3.5 Other Event Categories

| Category | Examples |
|---|---|
| Clipboard | `copy`, `cut`, `paste` |
| Drag and Drop | `dragstart`, `dragover`, `drop` |
| Touch | `touchstart`, `touchend` |
| Pointer | `pointerdown`, `pointerup`, `pointermove` |
| Media | `play`, `pause`, `ended` |
| Animation | `animationstart`, `animationend` |

📌 Modern applications often use Pointer Events to handle mouse, pen, and touch interactions through a common event model.

---

# 🔔 4. Event Handlers and Event Listeners

JavaScript provides different ways to respond to events.

## 4.1 Inline Event Handler

HTML:

```html
<button onclick="showMessage()">Click Me</button>
```

JavaScript:

```javascript
function showMessage() {
    alert("Hello!");
}
```

⚠️ Problems:

- Mixes HTML and JavaScript.
- Difficult to maintain in large applications.
- Can create security and Content Security Policy complications.
- One inline event-handler property is associated with the element.

Avoid this approach in modern application development.

## 4.2 DOM Event Property

```html
<button id="myButton">Click Me</button>
```

```javascript
const button = document.querySelector("#myButton");

button.onclick = function () {
    console.log("Button clicked");
};
```

This approach assigns a function to the element's `onclick` property.

### Problem: Overwriting

```javascript
button.onclick = function () {
    console.log("First handler");
};

button.onclick = function () {
    console.log("Second handler");
};
```

Only the second handler remains assigned.

The first handler gets replaced.

## 4.3 `addEventListener()` — Recommended Method

Syntax:

```javascript
element.addEventListener(eventType, callback, options);
```

Example:

```javascript
const button = document.querySelector("#myButton");

button.addEventListener("click", function () {
    console.log("First handler");
});

button.addEventListener("click", function () {
    console.log("Second handler");
});
```

Output after one click:

```text
First handler
Second handler
```

Multiple listeners can be registered for the same event.

### Arrow Function Example

```javascript
button.addEventListener("click", () => {
    console.log("Button clicked");
});
```

### Comparison

| Feature | Inline Handler | DOM Property | addEventListener |
|---|---|---|---|
| HTML and JS separation | ❌ | ✅ | ✅ |
| Multiple listeners | ❌ | ❌ | ✅ |
| Remove individual listener | Limited | Property replacement | ✅ |
| Event options | ❌ | ❌ | ✅ |
| Recommended | No | Limited cases | Yes |

---

# 🧠 5. Understanding the Event Object

Whenever an event listener executes, the browser provides an event object to its callback.

It contains information about the event.

Example:

```html
<button id="submitButton">Submit</button>
```

```javascript
const button = document.querySelector("#submitButton");

button.addEventListener("click", (event) => {
    console.log(event);
});
```

The `event` parameter contains details about the event that occurred.

## 5.1 Important Event Properties

| Property | Meaning |
|---|---|
| `event.type` | Event type |
| `event.target` | Original target of the event |
| `event.currentTarget` | Element whose listener is currently executing |
| `event.bubbles` | Whether the event bubbles |
| `event.cancelable` | Whether its default action can be canceled |
| `event.defaultPrevented` | Whether its default action was prevented |
| `event.eventPhase` | Current propagation phase |
| `event.timeStamp` | Event timestamp |

Example:

```javascript
button.addEventListener("click", (event) => {
    console.log("Type:", event.type);

    console.log("Target:", event.target);

    console.log("Current Target:", event.currentTarget);
});
```

### `target` vs `currentTarget`

This distinction is extremely important.

HTML:

```html
<div id="container">
    <button id="childButton">
        Click Here
    </button>
</div>
```

JavaScript:

```javascript
const container = document.querySelector("#container");

container.addEventListener("click", (event) => {
    console.log("Target:", event.target);
    console.log("Current Target:", event.currentTarget);
});
```

When the button is clicked:

```text
Target: button#childButton
Current Target: div#container
```

Why?

- `target` identifies the original event target.
- `currentTarget` identifies the element whose listener is currently running.

💡 This distinction becomes especially useful when implementing event delegation.

---

# 🌊 6. Event Propagation

Event propagation describes how an event travels through the DOM tree.

Consider:

```html
<div id="grandparent">
    <div id="parent">
        <button id="child">
            Click Me
        </button>
    </div>
</div>
```

The DOM relationship is:

```text
Grandparent
    |
    Parent
        |
        Child (Button)
```

When the button is clicked, the event can travel through three phases.

## 6.1 Three Phases of Event Propagation

### Phase 1: Capturing Phase

The event travels from the outer ancestors toward the target.

```text
Grandparent
    ↓
Parent
    ↓
Child
```

### Phase 2: Target Phase

The event reaches the target element.

```text
Child (Button)
```

### Phase 3: Bubbling Phase

The event travels back through the ancestors.

```text
Child
    ↑
Parent
    ↑
Grandparent
```

### Visual Summary

```text
       CAPTURING
            ↓

      Grandparent
            ↓
         Parent
            ↓
          Child

        TARGET
            ↓

       BUBBLING
            ↑

          Child
            ↑
         Parent
            ↑
      Grandparent
```

📌 Not every event bubbles. Check the event's `bubbles` property when necessary.

## 6.2 Demonstrating Event Propagation

HTML:

```html
<div id="grandparent">
    Grandparent

    <div id="parent">
        Parent

        <button id="child">
            Click Me
        </button>
    </div>
</div>
```

JavaScript:

```javascript
const grandparent = document.querySelector("#grandparent");

const parent = document.querySelector("#parent");

const child = document.querySelector("#child");

grandparent.addEventListener("click", () => {
    console.log("Grandparent");
});

parent.addEventListener("click", () => {
    console.log("Parent");
});

child.addEventListener("click", () => {
    console.log("Child");
});
```

Clicking the button produces:

```text
Child
Parent
Grandparent
```

Why?

Because the default listener configuration uses the bubbling phase.

## 6.3 Capturing Example

The third argument of `addEventListener()` can enable capturing.

```javascript
grandparent.addEventListener(
    "click",
    () => {
        console.log("Grandparent");
    },
    true
);
```

The equivalent options form is:

```javascript
grandparent.addEventListener(
    "click",
    () => {
        console.log("Grandparent");
    },
    { capture: true }
);
```

Now the listener executes during the capturing phase.

### Complete Demonstration

```javascript
grandparent.addEventListener(
    "click",
    () => console.log("Grandparent Capture"),
    true
);

parent.addEventListener(
    "click",
    () => console.log("Parent Capture"),
    true
);

child.addEventListener(
    "click",
    () => console.log("Child Target")
);

parent.addEventListener(
    "click",
    () => console.log("Parent Bubble")
);

grandparent.addEventListener(
    "click",
    () => console.log("Grandparent Bubble")
);
```

Expected output:

```text
Grandparent Capture
Parent Capture
Child Target
Parent Bubble
Grandparent Bubble
```

---

# 🛑 7. Controlling Event Propagation

JavaScript provides methods to control how events behave.

## 7.1 `stopPropagation()`

This prevents the event from continuing through the remaining propagation path.

Example:

```javascript
parent.addEventListener("click", (event) => {
    console.log("Parent clicked");

    event.stopPropagation();
});
```

If the child button is clicked, the parent listener runs, but the event does not continue bubbling to the grandparent.

⚠️ It does not cancel the browser's default action.

## 7.2 `stopImmediatePropagation()`

This method prevents:

1. Further propagation.
2. Other listeners for the same event on the same element from executing.

Example:

```javascript
button.addEventListener("click", (event) => {
    console.log("First listener");

    event.stopImmediatePropagation();
});

button.addEventListener("click", () => {
    console.log("Second listener");
});
```

Output:

```text
First listener
```

The second listener does not execute.

## 7.3 `preventDefault()`

Some events have default browser actions.

Examples:

- Clicking a link navigates to another page.
- Submitting a form can trigger navigation.
- Clicking a checkbox changes its checked state.

`preventDefault()` cancels a cancelable event's default action.

Example:

```html
<a href="https://example.com" id="myLink">
    Open Website
</a>
```

```javascript
const link = document.querySelector("#myLink");

link.addEventListener("click", (event) => {
    event.preventDefault();

    console.log("Navigation prevented");
});
```

The browser does not perform the link's default navigation.

### Important Comparison

| Method | Purpose |
|---|---|
| `stopPropagation()` | Stops further event propagation |
| `stopImmediatePropagation()` | Stops propagation and remaining listeners on the same target |
| `preventDefault()` | Cancels a cancelable default browser action |

🧠 **Interview Trap:** `preventDefault()` and `stopPropagation()` are not interchangeable.

---

# 🚀 8. Event Delegation

This is one of the most important concepts in practical JavaScript development.

Imagine a student dashboard containing 1,000 student records.

Every record has a Delete button.

One approach is to attach a separate listener to every button.

```javascript
const deleteButtons = document.querySelectorAll(".delete");

deleteButtons.forEach((button) => {
    button.addEventListener("click", () => {
        console.log("Delete student");
    });
});
```

This works, but it creates a listener for every button.

It also introduces a problem: dynamically added buttons do not automatically receive these listeners.

### Solution: Event Delegation

Event delegation means attaching one event listener to a common ancestor and handling events from its descendants.

It relies on event bubbling.

### HTML

```html
<div id="studentList">

    <button class="delete" data-id="101">
        Delete Aman
    </button>

    <button class="delete" data-id="102">
        Delete Rahul
    </button>

    <button class="delete" data-id="103">
        Delete Sneha
    </button>

</div>
```

### JavaScript

```javascript
const studentList = document.querySelector("#studentList");

studentList.addEventListener("click", (event) => {

    const deleteButton = event.target.closest(".delete");

    if (!deleteButton || !studentList.contains(deleteButton)) {
        return;
    }

    const studentId = deleteButton.dataset.id;

    console.log("Deleting student:", studentId);

});
```

### How does it work?

1. User clicks a Delete button.
2. The click event occurs on the button.
3. The event bubbles to `studentList`.
4. The parent's listener executes.
5. `event.target.closest(".delete")` identifies the relevant button.
6. JavaScript retrieves its student ID.
7. The appropriate operation executes.

### Why use `closest()`?

Suppose the button contains an icon:

```html
<button class="delete" data-id="101">
    <span>🗑️</span>
    Delete
</button>
```

If the user clicks the `<span>`, `event.target` is the span, not the button.

Using:

```javascript
event.target.closest(".delete");
```

finds the nearest matching button or returns `null`.

### Advantages

- Fewer event listeners.
- Supports dynamically inserted elements.
- Centralized event handling.
- Easier maintenance for repeated components.

### Limitations

- Depends on appropriate event propagation.
- Requires careful target identification.
- A large shared handler can become difficult to maintain.
- Not every event bubbles by default.

📌 Event delegation is especially useful for lists, tables, menus, and dynamic dashboards.

---

# ⚙️ 9. Event Listener Options

The third argument of `addEventListener()` can be a Boolean or an options object.

Syntax:

```javascript
element.addEventListener("click", handler, {
    capture: false,
    once: false,
    passive: false,
    signal: undefined
});
```

## 9.1 `once`

Runs the listener at most once and then removes it automatically.

```javascript
button.addEventListener("click", () => {
    console.log("This runs only once");
}, {
    once: true
});
```

Useful for:

- One-time welcome messages.
- Initial setup interactions.
- Single-use confirmation actions.

## 9.2 `capture`

Determines whether the listener participates in the capturing phase.

```javascript
element.addEventListener("click", handler, {
    capture: true
});
```

Default:

```javascript
capture: false
```

## 9.3 `passive`

Indicates that the listener will not call `preventDefault()`.

```javascript
window.addEventListener("scroll", () => {
    console.log("Scrolling...");
}, {
    passive: true
});
```

This can help browsers optimize certain input-related events, particularly touch and wheel interactions.

⚠️ Calling `preventDefault()` from a passive listener has no effect and may produce a browser warning.

## 9.4 `signal`

Allows listener removal through an `AbortController`.

```javascript
const controller = new AbortController();

button.addEventListener("click", () => {
    console.log("Button clicked");
}, {
    signal: controller.signal
});
```

Remove the listener:

```javascript
controller.abort();
```

This is useful when managing multiple listeners associated with one component or lifecycle.

---

# 🧹 10. Removing Event Listeners

JavaScript provides:

```javascript
element.removeEventListener(eventType, callback);
```

Example:

```javascript
function handleClick() {
    console.log("Button clicked");
}

button.addEventListener("click", handleClick);

// Later
button.removeEventListener("click", handleClick);
```

### Important Rule

The callback reference must match the registered function.

❌ Incorrect:

```javascript
button.addEventListener("click", () => {
    console.log("Clicked");
});

button.removeEventListener("click", () => {
    console.log("Clicked");
});
```

These are two different function objects.

The second function cannot remove the first listener.

✅ Correct:

```javascript
const handler = () => {
    console.log("Clicked");
};

button.addEventListener("click", handler);

button.removeEventListener("click", handler);
```

### When should listeners be removed?

- When a component is destroyed.
- When a modal closes.
- When a temporary interface is removed.
- When a subscription is no longer needed.
- When an event listener is no longer relevant.

Good event-listener lifecycle management reduces unnecessary work and helps prevent memory-related problems.

---

# 🎭 11. Understanding `this` in Event Handlers

The value of `this` depends on how the callback is invoked.

### Regular Function

```javascript
button.addEventListener("click", function () {
    console.log(this);
});
```

For a normal event listener callback, `this` refers to the element on which the listener was registered.

It is equivalent to:

```javascript
event.currentTarget
```

### Arrow Function

```javascript
button.addEventListener("click", (event) => {
    console.log(this);
});
```

Arrow functions do not create their own `this`.

They inherit it from the surrounding lexical scope.

Therefore, `this` in an arrow-function event handler is not automatically the clicked element.

### Recommended Approach

Use:

```javascript
button.addEventListener("click", (event) => {
    console.log(event.currentTarget);
});
```

This explicitly identifies the element whose listener is executing.

---

# ⌨️ 12. Practical Keyboard Event Handling

Keyboard events are useful for shortcuts and interactive controls.

Example: Detect Escape.

```javascript
document.addEventListener("keydown", (event) => {

    if (event.key === "Escape") {
        console.log("Escape pressed");
    }

});
```

### Keyboard Shortcut: Ctrl + S

```javascript
document.addEventListener("keydown", (event) => {

    if (event.ctrlKey && event.key.toLowerCase() === "s") {

        event.preventDefault();

        console.log("Custom save operation");

    }

});
```

Other modifier properties include:

| Property | Meaning |
|---|---|
| `ctrlKey` | Ctrl key is pressed |
| `shiftKey` | Shift key is pressed |
| `altKey` | Alt key is pressed |
| `metaKey` | Meta key is pressed, commonly Command on macOS |

⚠️ Avoid overriding common browser shortcuts without a clear reason. Always consider accessibility and expected browser behaviour.

---

# 📝 13. Form Events and Submission Handling

Forms are a major use case for event handling.

Example:

```html
<form id="registrationForm">

    <input
        type="text"
        id="studentName"
        placeholder="Enter your name"
        required
    >

    <button type="submit">
        Register
    </button>

</form>
```

JavaScript:

```javascript
const form = document.querySelector("#registrationForm");

form.addEventListener("submit", (event) => {

    event.preventDefault();

    const name = document.querySelector("#studentName").value;

    console.log("Registered:", name);

});
```

### Why use `preventDefault()`?

Normally, submitting a form can trigger a browser navigation or form submission.

In this example, we prevent that default action and handle the data using JavaScript.

### Important: Browser Validation

The `required` attribute enables native HTML form validation.

If the field is empty, the browser normally blocks submission and displays a validation message.

The `submit` event is dispatched when a valid submission is attempted.

### Input Validation Example

```javascript
form.addEventListener("submit", (event) => {

    event.preventDefault();

    const name = document.querySelector("#studentName").value.trim();

    if (name.length < 3) {
        console.log("Name must contain at least 3 characters");
        return;
    }

    console.log("Registration successful:", name);

});
```

💡 Client-side validation improves user experience, but server-side validation is still necessary. Never trust browser input as the sole security boundary.

---

# 🧪 14. Practical Lab 1 — Interactive Click Counter

### Objective

Create a counter that increases when the user clicks a button.

HTML:

```html
<h2 id="count">0</h2>

<button id="increase">Increase</button>
<button id="decrease">Decrease</button>
<button id="reset">Reset</button>
```

JavaScript:

```javascript
let counter = 0;

const countDisplay = document.querySelector("#count");

const increaseButton = document.querySelector("#increase");

const decreaseButton = document.querySelector("#decrease");

const resetButton = document.querySelector("#reset");

function updateDisplay() {
    countDisplay.textContent = counter;
}

increaseButton.addEventListener("click", () => {

    counter++;

    updateDisplay();

});

decreaseButton.addEventListener("click", () => {

    counter--;

    updateDisplay();

});

resetButton.addEventListener("click", () => {

    counter = 0;

    updateDisplay();

});
```

### Expected Behaviour

| Action | Counter |
|---|---:|
| Initial | 0 |
| Increase | 1 |
| Increase | 2 |
| Decrease | 1 |
| Reset | 0 |

### Engineering Concepts Practiced

- DOM selection.
- Event listeners.
- Callback functions.
- State management.
- DOM updates.

---

# 🧪 15. Practical Lab 2 — Keyboard Interaction

### Objective

Create a page that displays the last pressed key.

HTML:

```html
<h2>Keyboard Tester</h2>

<p id="keyDisplay">Press any key...</p>

<p id="codeDisplay"></p>
```

JavaScript:

```javascript
const keyDisplay = document.querySelector("#keyDisplay");

const codeDisplay = document.querySelector("#codeDisplay");

document.addEventListener("keydown", (event) => {

    keyDisplay.textContent = `Key: ${event.key}`;

    codeDisplay.textContent = `Code: ${event.code}`;

});
```

### Try These Keys

- A
- Enter
- Escape
- Space
- ArrowUp
- Shift

Observe the difference between `key` and `code`.

---

# 🧪 16. Practical Lab 3 — Registration Form

### Objective

Create a basic student registration form with JavaScript validation.

HTML:

```html
<form id="studentForm">

    <input
        type="text"
        id="name"
        placeholder="Student Name"
        required
    >

    <input
        type="email"
        id="email"
        placeholder="Email"
        required
    >

    <button type="submit">
        Register Student
    </button>

</form>

<p id="message"></p>
```

JavaScript:

```javascript
const studentForm = document.querySelector("#studentForm");

const message = document.querySelector("#message");

studentForm.addEventListener("submit", (event) => {

    event.preventDefault();

    const name = document.querySelector("#name").value.trim();

    const email = document.querySelector("#email").value.trim();

    if (name.length < 3) {

        message.textContent = "Name must have at least 3 characters.";

        return;

    }

    if (!email.includes("@")) {

        message.textContent = "Enter a valid email address.";

        return;

    }

    message.textContent = `Welcome, ${name}! Registration successful.`;

    studentForm.reset();

});
```

### What did we learn?

1. `submit` event.
2. `preventDefault()`.
3. Reading input values.
4. Input validation.
5. Updating the DOM.
6. Resetting form values.

⚠️ This is a learning example, not production-grade email validation or server-side registration.

---

# 🧪 17. Practical Lab 4 — To-Do List with Event Delegation

### Objective

Build a simple to-do list where tasks can be removed using one event listener.

HTML:

```html
<input id="taskInput" placeholder="Enter a task">

<button id="addTask">Add Task</button>

<ul id="taskList"></ul>
```

JavaScript:

```javascript
const taskInput = document.querySelector("#taskInput");

const addTaskButton = document.querySelector("#addTask");

const taskList = document.querySelector("#taskList");

addTaskButton.addEventListener("click", () => {

    const taskName = taskInput.value.trim();

    if (taskName === "") {
        return;
    }

    const li = document.createElement("li");

    const span = document.createElement("span");

    const deleteButton = document.createElement("button");

    span.textContent = taskName;

    deleteButton.textContent = "Delete";

    deleteButton.className = "delete-task";

    li.append(span, deleteButton);

    taskList.appendChild(li);

    taskInput.value = "";

});

taskList.addEventListener("click", (event) => {

    const deleteButton = event.target.closest(".delete-task");

    if (!deleteButton || !taskList.contains(deleteButton)) {
        return;
    }

    deleteButton.closest("li").remove();

});
```

### Why is this implementation useful?

Notice that we did not attach a new listener to every Delete button.

Instead, one listener handles all delete-button clicks through event delegation.

Even buttons created after the initial page load work correctly.

### Engineering Practice

We used `textContent` to display user-entered task text instead of injecting it through `innerHTML`.

This is a safer default for untrusted text.

---

# 🏢 18. Hypothetical Industry Reality Check

## Scenario: A Student Management Dashboard Becomes Slow and Difficult to Maintain

**Context:** Imagine a web application used by a university to manage thousands of student records.

Each student record contains:

- Name.
- Roll number.
- Department.
- Attendance.
- Edit button.
- Delete button.

### 🔴 Production Problem

The frontend team initially attaches separate click listeners to every Edit and Delete button.

```javascript
document.querySelectorAll(".delete").forEach((button) => {

    button.addEventListener("click", handleDelete);

});
```

Later, the dashboard starts dynamically adding student records.

The newly created buttons do not have the previously registered listeners.

Developers begin adding more listener-registration code whenever records are inserted.

This makes the interface increasingly difficult to maintain.

### 🔍 Root Cause

The implementation assumes that all interactive elements exist when listeners are registered.

It also duplicates event-handling logic across many elements.

### 🟢 Engineering Solution

Use event delegation.

Attach one listener to the student-list container.

```javascript
const studentContainer = document.querySelector("#students");

studentContainer.addEventListener("click", (event) => {

    const button = event.target.closest("button[data-action]");

    if (!button || !studentContainer.contains(button)) {
        return;
    }

    const action = button.dataset.action;

    const studentId = button.dataset.id;

    if (action === "delete") {

        deleteStudent(studentId);

    }

    if (action === "edit") {

        editStudent(studentId);

    }

});
```

### Example HTML

```html
<div id="students">

    <button data-action="edit" data-id="101">
        Edit
    </button>

    <button data-action="delete" data-id="101">
        Delete
    </button>

</div>
```

### 🧪 Testing Strategy

Test these cases:

1. Click an existing Edit button.
2. Click an existing Delete button.
3. Add a new student dynamically.
4. Click the newly created Delete button.
5. Click an unrelated element inside the container.
6. Click a nested icon inside an action button.
7. Confirm that the correct student ID is used.

### ⚖️ Engineering Trade-Offs

| Approach | Advantages | Limitations |
|---|---|---|
| Individual listeners | Direct and simple | More listeners to manage |
| Event delegation | Supports dynamic children | Requires target filtering |
| Capturing listeners | Useful for special propagation needs | More complex event flow |

### 💼 Career Connection

Understanding event propagation and delegation is useful when working with:

- Frontend engineering.
- Android WebView interfaces.
- JavaScript-based desktop applications.
- Browser-based development tools.
- Interactive dashboards.
- Component-based UI frameworks.

**Industry lesson:** Good event handling is not just about making a button work. It is about designing predictable, maintainable interactions.

---

# 🧠 19. Common Mistakes and Debugging

## Mistake 1 — Calling the Function Instead of Passing It

❌ Incorrect:

```javascript
button.addEventListener("click", handleClick());
```

This executes the function immediately and passes its return value.

✅ Correct:

```javascript
button.addEventListener("click", handleClick);
```

Pass the function reference.

## Mistake 2 — Using the Wrong Event Name

❌ Incorrect:

```javascript
button.addEventListener("onclick", handleClick);
```

✅ Correct:

```javascript
button.addEventListener("click", handleClick);
```

`onclick` is a DOM event-handler property. The event type for `addEventListener()` is `"click"`.

## Mistake 3 — Expecting `target` and `currentTarget` to Be Identical

They may differ when an event originates from a nested child element.

Use the appropriate property for the operation.

## Mistake 4 — Using `stopPropagation()` to Prevent Navigation

❌ Incorrect:

```javascript
link.addEventListener("click", (event) => {
    event.stopPropagation();
});
```

This does not cancel default link navigation.

✅ Correct:

```javascript
link.addEventListener("click", (event) => {
    event.preventDefault();
});
```

## Mistake 5 — Registering Listeners Before Elements Exist

If JavaScript executes before the required HTML elements have been parsed, selection can return `null`.

Possible solutions:

- Load the script using `defer`.
- Place the script after the relevant HTML.
- Register initialization after `DOMContentLoaded`.

Example:

```javascript
document.addEventListener("DOMContentLoaded", () => {

    const button = document.querySelector("#myButton");

    button.addEventListener("click", () => {
        console.log("Ready!");
    });

});
```

## Mistake 6 — Removing an Anonymous Listener with Another Anonymous Function

Remember that function references must match.

Store the callback in a variable when you need to remove it later.

---

# 🎓 20. AKTU Examination Preparation

## Important Definitions

### Q1. What is an event in JavaScript?

An event is an action or occurrence detected by the browser, such as a mouse click, keyboard press, or form submission, to which JavaScript can respond.

### Q2. What is an event listener?

An event listener is a callback registered on an object to execute when a specified event occurs.

### Q3. What is event bubbling?

Event bubbling is the process in which an event propagates from its target element toward its ancestor elements.

### Q4. What is event capturing?

Event capturing is the propagation phase in which an event travels from outer ancestors toward the target element.

### Q5. What is event delegation?

Event delegation is a technique in which a listener is attached to a common ancestor to handle events originating from its descendants.

## Important Long-Answer Questions

1. Explain JavaScript event handling with suitable examples.
2. Explain event propagation and its three phases.
3. Differentiate between event bubbling and event capturing.
4. Explain `addEventListener()` and `removeEventListener()`.
5. Explain event delegation with a suitable program.
6. Differentiate between `preventDefault()` and `stopPropagation()`.
7. Explain the event object and its important properties.

### Suggested Diagram for Examination

Draw the DOM hierarchy:

```text
        Parent
          |
        Child
          |
        Button
```

Then explain:

1. Capturing: Parent → Child → Button.
2. Target: Button.
3. Bubbling: Button → Child → Parent.

Label each phase clearly.

---

# 💼 21. Technical Interview Questions

### Q1. What is the difference between `onclick` and `addEventListener()`?

`onclick` is a single event-handler property, whereas `addEventListener()` supports multiple listeners and event options.

### Q2. What is the difference between `target` and `currentTarget`?

`target` identifies the original event target, while `currentTarget` identifies the element whose listener is executing.

### Q3. Does every event bubble?

No. Some events do not bubble. For example, `mouseenter`, `mouseleave`, `focus`, and `blur` do not bubble.

### Q4. What is event delegation?

Event delegation uses event propagation to handle events from multiple descendant elements through a common ancestor listener.

### Q5. Why does `removeEventListener()` sometimes fail?

Common reasons include:

- Different callback function references.
- Mismatched event types.
- Incorrect capture configuration.
- Listener was already removed.

### Q6. What is the difference between `preventDefault()` and `stopPropagation()`?

`preventDefault()` cancels a cancelable default browser action. `stopPropagation()` stops further propagation through the DOM.

### Q7. Why are arrow functions different in event handlers?

Arrow functions inherit `this` lexically and do not create their own `this` binding.

### Q8. What is the purpose of the `once` option?

It automatically removes the event listener after its first invocation.

---

# 🧪 22. Knowledge Check — Predict Before Executing

Do not immediately run the code. First, predict its output.

## Challenge 1 — Event Bubbling

HTML:

```html
<div id="parent">
    <button id="child">Click Me</button>
</div>
```

JavaScript:

```javascript
const parent = document.querySelector("#parent");

const child = document.querySelector("#child");

parent.addEventListener("click", () => {
    console.log("Parent");
});

child.addEventListener("click", () => {
    console.log("Child");
});
```

❓ Question:

When the button is clicked, what is the output order?

## Challenge 2 — Event Object

```javascript
parent.addEventListener("click", (event) => {

    console.log(event.target.id);

    console.log(event.currentTarget.id);

});
```

❓ If the child button is clicked, what are the two outputs?

## Challenge 3 — Prevent Default

```javascript
const link = document.querySelector("a");

link.addEventListener("click", (event) => {

    event.preventDefault();

    console.log("Clicked");

});
```

❓ What happens when the user clicks the link?

## Challenge 4 — Event Delegation

HTML:

```html
<ul id="list">
    <li>JavaScript</li>
    <li>Python</li>
    <li>C++</li>
</ul>
```

JavaScript:

```javascript
const list = document.querySelector("#list");

list.addEventListener("click", (event) => {
    console.log(event.target.textContent);
});
```

❓ What happens when the user clicks Python?

❓ Will the listener also work for an `<li>` added dynamically later?

## Challenge 5 — Listener Registration

```javascript
function sayHello() {
    console.log("Hello");
}

button.addEventListener("click", sayHello);

button.removeEventListener("click", sayHello);
```

❓ What happens when the button is clicked after the removal?

---

# 🏗️ 23. Internship Engineering Assignment

## Project: Interactive Student Dashboard

Build a small student dashboard using HTML, CSS, and JavaScript.

### Required Features

| Feature | Required Concept |
|---|---|
| Add student | Click event |
| Delete student | Event delegation |
| Search student | Input event |
| Submit student form | Submit event |
| Keyboard shortcut | Keyboard event |
| Close modal with Escape | Keyboard event |
| Cancel normal form submission | `preventDefault()` |
| Handle nested buttons/icons | `closest()` |
| Clean up temporary listeners | `removeEventListener()` or `AbortController` |

### Suggested HTML Structure

```text
Student Dashboard
│
├── Header
│   └── Add Student Button
│
├── Search Section
│   └── Search Input
│
├── Student Form
│   ├── Name Input
│   ├── Roll Number Input
│   └── Submit Button
│
└── Student List
    ├── Student Record
    │   ├── Edit Button
    │   └── Delete Button
    │
    └── Student Record
        ├── Edit Button
        └── Delete Button
```

### Engineering Requirements

1. Use `addEventListener()` rather than inline handlers.
2. Use event delegation for student actions.
3. Use `textContent` for untrusted plain-text content.
4. Validate form inputs.
5. Use `preventDefault()` where necessary.
6. Handle empty input.
7. Test dynamically added records.
8. Keep event-handling logic organized into functions.

### Deliverable

```text
student-dashboard/
│
├── index.html
├── style.css
└── script.js
```

Do not move to the next chapter just because the interface works. Verify each event and its edge cases.

---

# 📋 24. Chapter 21 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain browser events.
- [ ] Explain event-driven programming.
- [ ] Identify mouse, keyboard, form, and window events.
- [ ] Register listeners using `addEventListener()`.
- [ ] Remove listeners using `removeEventListener()`.
- [ ] Explain the event object.
- [ ] Differentiate `target` and `currentTarget`.
- [ ] Explain capturing, target, and bubbling phases.
- [ ] Use `preventDefault()`.
- [ ] Use `stopPropagation()`.
- [ ] Explain `stopImmediatePropagation()`.
- [ ] Implement event delegation.
- [ ] Use `closest()` to identify nested event targets.
- [ ] Understand listener options.
- [ ] Handle keyboard interactions.
- [ ] Handle form submission.
- [ ] Build the interactive student dashboard.

---

# 🎯 25. Final Learning Outcome

After completing Chapter 21, you should understand how JavaScript responds to user interactions and how browsers propagate events through the DOM.

You should be able to build interactive interfaces using:

- Event listeners.
- Event objects.
- Event propagation.
- Event delegation.
- Keyboard and form events.
- Listener lifecycle management.

### Connection to the Next Chapter

**Chapter 22 — Forms, Input Validation & Browser Storage**

In the next chapter, we will go deeper into handling user input, validating form data, and storing information in the browser using:

- HTML forms.
- JavaScript validation.
- Constraint Validation API.
- Local Storage.
- Session Storage.
- Cookies.
- Browser storage security considerations.

🚀 **Today's engineering lesson:**

> A good frontend does not merely display information. It responds to user actions predictably, handles edge cases, and manages interactions cleanly.
