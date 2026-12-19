# ⚡ Module 07 — JavaScript Programming Fundamentals

# 📘 Chapter 22 — Forms, Input Validation & Browser Storage

> 🎯 **Internship Day 22:** Building Reliable Forms and Browser-Side Data Storage  
> 🧑‍💻 **Focus:** HTML Forms, JavaScript Validation, Constraint Validation API, Local Storage, Session Storage, Cookies  
> 🏢 **Engineering Goal:** Collect user input, validate it correctly, and persist appropriate data safely.

---

# 🗺️ 1. Why Forms Matter in Web Development

Imagine building a university student management application.

Users need to:

- 🧑 Register their accounts.
- 📝 Enter personal information.
- 🔐 Log in.
- 📧 Update their email address.
- 🔎 Search student records.
- ⚙️ Change application preferences.

All these operations require collecting and processing user input.

The primary mechanism for collecting structured information on websites is the **HTML form**.

### Definition

An HTML form is a section of a webpage containing interactive controls that allow users to enter and submit information.

JavaScript can:

1. Read form values.
2. Validate the input.
3. Display error messages.
4. Prevent invalid submissions.
5. Process data.
6. Store appropriate information in browser storage.

### Basic Example

```html
<form id="studentForm">
    <input type="text" id="studentName">
    <button type="submit">Submit</button>
</form>
```

```javascript
const form = document.querySelector("#studentForm");

form.addEventListener("submit", (event) => {
    event.preventDefault();

    const name = document.querySelector("#studentName").value;

    console.log(name);
});
```

### Execution Flow

```text
User enters information
          |
          v
User submits form
          |
          v
Browser performs native validation
          |
          v
Submit event is dispatched
          |
          v
JavaScript receives form data
          |
          v
Application validation
          |
          v
Process valid information
          |
          v
Display result
```

💡 **Engineering principle:** Validation should happen before application logic processes untrusted input.

---

# 🧩 2. Understanding HTML Form Elements

HTML provides different elements for collecting information.

## 2.1 The `<form>` Element

The `<form>` element defines a form.

```html
<form id="registrationForm">
    <!-- Form controls -->
</form>
```

Important attributes:

| Attribute | Purpose |
|---|---|
| `action` | URL that receives submitted form data |
| `method` | HTTP method, commonly GET or POST |
| `enctype` | Encoding type for submitted data |
| `autocomplete` | Controls browser autofill behaviour |
| `novalidate` | Disables automatic constraint validation during submission |

Example:

```html
<form action="/register" method="POST">
    <input type="text" name="username">
    <button type="submit">Register</button>
</form>
```

Without JavaScript interception, the browser handles form submission according to the form's attributes.

## 2.2 Input Element

The `<input>` element supports different input types.

| Type | Purpose |
|---|---|
| `text` | General text |
| `email` | Email address |
| `password` | Password input |
| `number` | Numeric input |
| `tel` | Telephone number |
| `date` | Date selection |
| `checkbox` | Multiple independent selections |
| `radio` | One selection from a group |
| `file` | File selection |
| `range` | Numeric range |
| `search` | Search input |
| `url` | URL input |
| `hidden` | Hidden form value |

Example:

```html
<form>
    <input type="text" placeholder="Name">

    <input type="email" placeholder="Email">

    <input type="password" placeholder="Password">

    <input type="date">

    <input type="number" placeholder="Age">

    <button type="submit">Submit</button>
</form>
```

## 2.3 Label Element

A `<label>` provides an accessible description for a form control.

```html
<label for="username">Username:</label>

<input type="text" id="username">
```

The `for` attribute connects the label to the input's `id`.

Clicking the label can focus the associated input.

💡 Labels improve usability and accessibility, especially for users of assistive technologies.

## 2.4 Textarea

Used for multi-line text.

```html
<label for="description">Description:</label>

<textarea
    id="description"
    rows="4"
    cols="30"
></textarea>
```

## 2.5 Select and Option

Used to create dropdown menus.

```html
<label for="branch">Select Branch:</label>

<select id="branch">
    <option value="">Choose a branch</option>
    <option value="cse">Computer Science</option>
    <option value="it">Information Technology</option>
    <option value="ece">Electronics</option>
</select>
```

Read the selected value:

```javascript
const branch = document.querySelector("#branch");

console.log(branch.value);
```

## 2.6 Checkbox

Used when users can select multiple independent options.

```html
<label>
    <input type="checkbox" id="terms">
    Accept Terms and Conditions
</label>
```

Check its state:

```javascript
const terms = document.querySelector("#terms");

console.log(terms.checked);
```

The `.checked` property returns a Boolean.

## 2.7 Radio Buttons

Used when users should select one option from a group.

```html
<label>
    <input type="radio" name="gender" value="male">
    Male
</label>

<label>
    <input type="radio" name="gender" value="female">
    Female
</label>
```

Read the selected option:

```javascript
const selected = document.querySelector(
    'input[name="gender"]:checked'
);

console.log(selected?.value);
```

---

# 🎯 3. Reading Form Data in JavaScript

JavaScript can access form controls through DOM properties.

### Example

```html
<form id="studentForm">

    <input
        type="text"
        id="name"
        placeholder="Student Name"
    >

    <input
        type="email"
        id="email"
        placeholder="Email"
    >

    <button type="submit">Submit</button>

</form>
```

```javascript
const nameInput = document.querySelector("#name");

const emailInput = document.querySelector("#email");

console.log(nameInput.value);

console.log(emailInput.value);
```

### Important Form Properties

| Property | Description |
|---|---|
| `.value` | Current value of a control |
| `.checked` | Checkbox or radio selection state |
| `.disabled` | Whether the control is disabled |
| `.required` | Whether the control is required |
| `.name` | Control's name |
| `.type` | Control type |

### Reading Values on Submission

```javascript
const form = document.querySelector("#studentForm");

form.addEventListener("submit", (event) => {

    event.preventDefault();

    const name = nameInput.value.trim();

    const email = emailInput.value.trim();

    console.log({
        name,
        email
    });

});
```

### Why `.trim()`?

Consider:

```javascript
const name = "    Aman    ";

console.log(name.trim());
```

Output:

```text
Aman
```

It removes whitespace from the beginning and end of a string.

This helps prevent inputs containing only spaces from being treated as meaningful values.

---

# 🛡️ 4. HTML5 Built-in Form Validation

Modern HTML provides native validation features.

These features reduce the amount of validation code developers need to write.

## 4.1 `required`

Makes a control mandatory.

```html
<input type="text" required>
```

The browser prevents normal form submission if the required field is empty.

## 4.2 `minlength` and `maxlength`

Control text length.

```html
<input
    type="text"
    minlength="3"
    maxlength="20"
    required
>
```

## 4.3 `min` and `max`

Control permitted numeric or date ranges.

```html
<input
    type="number"
    min="18"
    max="60"
>
```

## 4.4 `step`

Defines valid increments for numeric inputs.

```html
<input
    type="number"
    min="0"
    max="100"
    step="5"
>
```

Valid values include:

```text
0, 5, 10, 15, 20, ...
```

## 4.5 `pattern`

Specifies a regular expression pattern for supported text-like input types.

```html
<input
    type="text"
    pattern="[A-Za-z]{3,20}"
    title="Enter 3 to 20 letters"
>
```

This accepts alphabetic names between 3 and 20 characters.

## 4.6 Email Validation

```html
<input
    type="email"
    required
>
```

The browser checks whether the entered value has a valid email-like format.

⚠️ This does not prove that an email address exists or belongs to the user.

### Complete Example

```html
<form id="registrationForm">

    <label for="username">Username</label>

    <input
        type="text"
        id="username"
        minlength="3"
        maxlength="20"
        required
    >

    <label for="email">Email</label>

    <input
        type="email"
        id="email"
        required
    >

    <label for="age">Age</label>

    <input
        type="number"
        id="age"
        min="16"
        max="100"
        required
    >

    <button type="submit">Register</button>

</form>
```

The browser automatically applies the relevant constraints during normal form submission.

---

# 🧠 5. Constraint Validation API

HTML validation is useful, but JavaScript sometimes needs more control.

The browser provides the **Constraint Validation API**.

It allows JavaScript to inspect and control validation states.

## 5.1 `checkValidity()`

Returns `true` if the element satisfies its validation constraints.

```javascript
const input = document.querySelector("#username");

console.log(input.checkValidity());
```

## 5.2 `reportValidity()`

Checks validity and asks the browser to display its validation feedback when invalid.

```javascript
input.reportValidity();
```

## 5.3 `validity`

The `validity` property exposes detailed validation information.

```javascript
console.log(input.validity);
```

Important properties:

| Property | Meaning |
|---|---|
| `valid` | All constraints are satisfied |
| `valueMissing` | Required value is missing |
| `typeMismatch` | Value does not match the expected type |
| `patternMismatch` | Value does not match the pattern |
| `tooShort` | Value is shorter than required |
| `tooLong` | Value is longer than allowed |
| `rangeUnderflow` | Value is below minimum |
| `rangeOverflow` | Value exceeds maximum |
| `stepMismatch` | Value does not match the required step |
| `customError` | Custom validation error exists |

Example:

```javascript
const email = document.querySelector("#email");

if (!email.validity.valid) {

    console.log("Email is invalid");

    console.log(email.validity.typeMismatch);

}
```

## 5.4 `setCustomValidity()`

Allows developers to define custom validation messages.

```javascript
const password = document.querySelector("#password");

password.addEventListener("input", () => {

    if (password.value.length < 8) {

        password.setCustomValidity(
            "Password must contain at least 8 characters."
        );

    } else {

        password.setCustomValidity("");

    }

});
```

Important:

Calling `setCustomValidity()` with an empty string clears the custom error.

### Complete Validation Example

```html
<form id="signupForm">

    <input
        type="password"
        id="password"
        placeholder="Enter password"
        required
    >

    <button type="submit">Sign Up</button>

</form>
```

```javascript
const signupForm = document.querySelector("#signupForm");

const password = document.querySelector("#password");

password.addEventListener("input", () => {

    if (password.value.length < 8) {

        password.setCustomValidity(
            "Password must have at least 8 characters."
        );

    } else {

        password.setCustomValidity("");

    }

});

signupForm.addEventListener("submit", (event) => {

    event.preventDefault();

    if (!signupForm.checkValidity()) {

        signupForm.reportValidity();

        return;

    }

    console.log("Form is valid");

});
```

📌 **Engineering principle:** Native constraints and custom JavaScript validation can work together.

---

# 🔍 6. JavaScript Validation Techniques

Not every validation requirement can be expressed conveniently using HTML attributes.

JavaScript can implement application-specific rules.

## 6.1 Required Field Validation

```javascript
function validateName(name) {

    if (name.trim() === "") {
        return false;
    }

    return true;

}
```

## 6.2 Minimum Length Validation

```javascript
function validatePassword(password) {

    return password.length >= 8;

}
```

## 6.3 Email Format Check

A basic educational example:

```javascript
function validateEmail(email) {

    const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    return pattern.test(email);

}
```

This checks a common email-like structure, but it is not a complete implementation of every valid email-address format.

For real applications, combine reasonable client-side checks with server-side validation and, when needed, email verification.

## 6.4 Confirm Password Validation

```javascript
function validatePasswords(password, confirmPassword) {

    return password === confirmPassword;

}
```

## 6.5 Multiple Validation Rules

```javascript
function validateStudent(name, email, age) {

    const errors = [];

    if (name.trim().length < 3) {
        errors.push("Name must have at least 3 characters.");
    }

    if (!validateEmail(email)) {
        errors.push("Invalid email format.");
    }

    if (age < 16 || age > 100) {
        errors.push("Age must be between 16 and 100.");
    }

    return errors;

}
```

Example:

```javascript
const errors = validateStudent(
    "Aman",
    "aman@example.com",
    20
);

if (errors.length > 0) {

    console.log(errors);

} else {

    console.log("Student data is valid");

}
```

### Why return an error array?

It allows the application to display multiple validation errors instead of forcing the user to correct one field at a time.

---

# 🧰 7. FormData API

The browser provides a convenient API called `FormData`.

It collects form values into a structured form-data object.

### HTML

```html
<form id="studentForm">

    <input
        type="text"
        name="name"
        value="Aman"
    >

    <input
        type="email"
        name="email"
        value="aman@example.com"
    >

    <button type="submit">Submit</button>

</form>
```

### JavaScript

```javascript
const form = document.querySelector("#studentForm");

form.addEventListener("submit", (event) => {

    event.preventDefault();

    const formData = new FormData(form);

    console.log(formData.get("name"));

    console.log(formData.get("email"));

});
```

Output:

```text
Aman
aman@example.com
```

### Important FormData Methods

| Method | Purpose |
|---|---|
| `get(name)` | Gets the first value |
| `getAll(name)` | Gets all values with that name |
| `set(name, value)` | Sets or replaces a value |
| `append(name, value)` | Adds a value |
| `delete(name)` | Removes a value |
| `has(name)` | Checks whether a field exists |
| `entries()` | Returns key-value entries |

Convert it into a plain object:

```javascript
const data = Object.fromEntries(formData.entries());

console.log(data);
```

Possible output:

```javascript
{
    name: "Aman",
    email: "aman@example.com"
}
```

⚠️ Important:

- Form controls need appropriate `name` attributes to be included.
- Disabled controls are not included.
- Unchecked checkboxes and radio buttons are not submitted as successful controls.
- Multiple values with the same name may require `getAll()`.

---

# 💾 8. Introduction to Browser Storage

Imagine building a notes application.

The user writes a note, refreshes the page, and expects the note to remain available.

If the application only stores the note in a JavaScript variable, refreshing the page destroys that in-memory state.

Example:

```javascript
let note = "Study JavaScript";
```

The variable exists only while the current JavaScript execution environment maintains it.

To persist data beyond the current page execution, browsers provide storage mechanisms.

### Major Browser Storage Mechanisms

1. Local Storage.
2. Session Storage.
3. Cookies.
4. IndexedDB.

This chapter focuses on the first three.

---

# 📦 9. Local Storage

Local Storage is a browser storage mechanism that allows websites to store key-value data persistently.

The data normally remains available across page reloads and browser restarts, subject to browser policies, user actions, and storage restrictions.

### Accessing Local Storage

```javascript
localStorage;
```

It exposes the browser's Storage interface for the current origin.

## 9.1 `setItem()`

Stores a value.

```javascript
localStorage.setItem("username", "Aman");
```

Syntax:

```javascript
localStorage.setItem(key, value);
```

## 9.2 `getItem()`

Retrieves a stored value.

```javascript
const username = localStorage.getItem("username");

console.log(username);
```

Output:

```text
Aman
```

If the key does not exist, `getItem()` returns `null`.

## 9.3 `removeItem()`

Removes one key.

```javascript
localStorage.removeItem("username");
```

## 9.4 `clear()`

Removes all entries from the current origin's local storage.

```javascript
localStorage.clear();
```

⚠️ Be careful: `clear()` removes every local-storage entry belonging to that origin, not just the entries belonging to your feature.

## 9.5 `key()`

Retrieves a key by its index.

```javascript
localStorage.setItem("name", "Aman");

localStorage.setItem("branch", "CSE");

console.log(localStorage.key(0));
```

Storage key order should not be treated as a reliable application-level sorting mechanism.

## 9.6 `length`

Returns the number of stored entries.

```javascript
console.log(localStorage.length);
```

### Local Storage Methods Summary

| Method / Property | Description |
|---|---|
| `setItem()` | Stores data |
| `getItem()` | Retrieves data |
| `removeItem()` | Removes one key |
| `clear()` | Removes all keys for the origin |
| `key()` | Gets a key by index |
| `length` | Number of entries |

---

# 🔢 10. Storing Numbers and Booleans

Local Storage stores string values.

Consider:

```javascript
localStorage.setItem("age", 20);
```

The value is converted to a string.

Retrieve it:

```javascript
const age = localStorage.getItem("age");

console.log(age);

console.log(typeof age);
```

Output:

```text
20
string
```

Convert it back:

```javascript
const age = Number(localStorage.getItem("age"));
```

### Boolean Example

```javascript
localStorage.setItem("darkMode", true);

const darkMode = localStorage.getItem("darkMode") === "true";

console.log(darkMode);
```

Output:

```text
true
```

💡 Always remember that browser Storage values are strings.

---

# 📚 11. Storing Objects and Arrays Using JSON

One of the most important limitations of Local Storage is that it stores strings.

You cannot directly store a JavaScript object while preserving its object structure.

Example:

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3
};

localStorage.setItem("student", student);
```

This does not preserve the object.

The value is converted to a string representation such as:

```text
[object Object]
```

### Solution: JSON Serialization

Use `JSON.stringify()`.

```javascript
const student = {
    name: "Aman",
    branch: "CSE",
    semester: 3
};

localStorage.setItem(
    "student",
    JSON.stringify(student)
);
```

### Retrieving the Object

Use `JSON.parse()`.

```javascript
const storedStudent = localStorage.getItem("student");

const studentData = JSON.parse(storedStudent);

console.log(studentData.name);

console.log(studentData.branch);
```

Output:

```text
Aman
CSE
```

### Serialization Flow

```text
JavaScript Object
       |
       v
JSON.stringify()
       |
       v
JSON String
       |
       v
localStorage
       |
       v
Stored JSON String
       |
       v
JSON.parse()
       |
       v
JavaScript Object
```

### Array Example

```javascript
const subjects = [
    "DSA",
    "JavaScript",
    "COA",
    "Operating Systems"
];

localStorage.setItem(
    "subjects",
    JSON.stringify(subjects)
);
```

Retrieve:

```javascript
const storedSubjects = JSON.parse(
    localStorage.getItem("subjects")
);

console.log(storedSubjects);
```

### Important JSON Limitations

JSON does not preserve every JavaScript value or object feature.

For example:

- Functions are not serialized.
- `undefined` object properties are omitted.
- Symbols are not serialized as ordinary JSON values.
- `Date` objects are converted to strings.
- Circular references cause `JSON.stringify()` to throw an error.
- Special numeric values such as `NaN` and `Infinity` are serialized as `null`.

You may need custom conversion logic when storing more complex data.

---

# ⏳ 12. Session Storage

Session Storage is similar to Local Storage, but its lifetime is associated with a page session.

Example:

```javascript
sessionStorage.setItem("username", "Aman");
```

Retrieve:

```javascript
console.log(
    sessionStorage.getItem("username")
);
```

Remove:

```javascript
sessionStorage.removeItem("username");
```

Clear:

```javascript
sessionStorage.clear();
```

### What is a Page Session?

A page session generally lasts while the browser tab or window remains open.

Reloading the page normally preserves its Session Storage.

Closing the tab ends the page session.

A duplicated tab may initially receive a copy of the original tab's Session Storage, after which the two sessions operate independently.

### Local Storage vs Session Storage

| Feature | Local Storage | Session Storage |
|---|---|---|
| Persistence | Across sessions | Current page session |
| Page reload | Preserved | Preserved |
| Browser restart | Normally preserved | Not normally preserved |
| Tab isolation | Shared by same origin | Separate page sessions |
| Storage API | `localStorage` | `sessionStorage` |
| Data format | Strings | Strings |

### Practical Use Cases

**Local Storage:**

- Theme preference.
- Non-sensitive user settings.
- Draft content.
- Recently viewed items.

**Session Storage:**

- Temporary multi-step form state.
- Temporary interface state.
- Short-lived tab-specific information.

⚠️ Neither Local Storage nor Session Storage should be treated as secure storage for passwords, authentication tokens, or sensitive personal information.

---

# 🍪 13. Cookies

Cookies are small pieces of data associated with a website.

They are commonly used for:

- Session management.
- Authentication-related session identifiers.
- Preferences.
- Server-side state management.
- Certain tracking mechanisms.

Unlike Local Storage, cookies can be automatically included in matching HTTP requests, depending on their attributes.

### Creating a Cookie

```javascript
document.cookie = "username=Aman";
```

### Reading Cookies

```javascript
console.log(document.cookie);
```

### Setting an Expiration Date

```javascript
document.cookie =
    "username=Aman; max-age=3600; path=/";
```

This creates a cookie with a maximum age of 3,600 seconds.

### Deleting a Cookie

```javascript
document.cookie =
    "username=; max-age=0; path=/";
```

The cookie's identifying attributes, particularly its path and domain where applicable, must match when deleting it.

## 13.1 Important Cookie Attributes

| Attribute | Purpose |
|---|---|
| `Expires` | Specifies an expiration date |
| `Max-Age` | Specifies lifetime in seconds |
| `Path` | Restricts applicable URL paths |
| `Domain` | Controls applicable domain scope |
| `Secure` | Sends the cookie only over secure connections |
| `HttpOnly` | Prevents JavaScript access to the cookie |
| `SameSite` | Controls cross-site cookie behaviour |

### Secure Cookie Example

A server might issue:

```http
Set-Cookie: sessionId=abc123; HttpOnly; Secure; SameSite=Lax; Path=/
```

This is a server-side HTTP response header, not a JavaScript statement.

### Important Security Concepts

**HttpOnly**

JavaScript cannot read an HttpOnly cookie through `document.cookie`.

This helps protect session cookies from direct access by injected JavaScript.

**Secure**

The cookie is restricted to secure connections.

**SameSite**

Helps control when cookies are sent with cross-site requests and provides an important layer of defence against certain CSRF scenarios.

⚠️ JavaScript cannot create an HttpOnly cookie. The server must set that attribute.

---

# ⚖️ 14. Comparing Browser Storage Mechanisms

| Feature | Local Storage | Session Storage | Cookies |
|---|---|---|---|
| Storage type | Key-value | Key-value | Name-value |
| JavaScript access | Yes | Yes | Usually, unless HttpOnly |
| Persistence | Persistent by default | Page session | Depends on expiry |
| Sent automatically with HTTP requests | No | No | Yes, when applicable |
| Typical capacity | Usually larger than cookies | Usually larger than cookies | Limited |
| Scope | Origin | Origin and page session | Domain/path and cookie rules |
| Common use | Preferences | Temporary tab state | Server-managed sessions |

### Choosing the Right Mechanism

Use Local Storage when:

- Data should remain after a reload.
- The data is non-sensitive.
- The information is suitable for client-side persistence.

Use Session Storage when:

- Data is temporary.
- State should be isolated to a page session.
- Reload persistence is useful but long-term persistence is unnecessary.

Use Cookies when:

- Data needs to participate in HTTP requests.
- Server-side session management is required.
- Cookie attributes such as HttpOnly and SameSite are important.

Use IndexedDB when:

- You need structured client-side storage.
- You need to store larger datasets.
- You need indexed queries or transactional operations.
- You need to store blobs or other complex values.

---

# 🔐 15. Browser Storage Security

Browser storage is convenient, but it introduces security considerations.

## 15.1 Never Store Passwords in Local Storage

❌ Bad practice:

```javascript
localStorage.setItem("password", "myPassword123");
```

Anyone with access to the relevant browser profile or an execution context on the origin may be able to access the value.

## 15.2 Authentication Token Risks

Consider:

```javascript
localStorage.setItem("token", "example-token");
```

If malicious JavaScript executes within your application origin, it may be able to read this token.

This is one reason Cross-Site Scripting (XSS) is especially dangerous.

For many traditional web applications, an appropriately configured server-managed session cookie using `HttpOnly`, `Secure`, and suitable `SameSite` settings can reduce direct JavaScript access to session credentials.

However, cookie-based authentication also requires proper CSRF protection and secure server-side session management.

There is no single authentication design suitable for every architecture.

## 15.3 Never Trust Browser Storage

Users can modify Local Storage through browser developer tools.

Example:

```javascript
localStorage.setItem("isAdmin", "true");
```

Therefore, never implement authorization based only on a browser-storage value.

❌ Unsafe:

```javascript
if (localStorage.getItem("isAdmin") === "true") {
    showAdminPanel();
}
```

This may be used for interface presentation, but it must not grant actual administrative access.

✅ Correct security principle:

The server must enforce authentication and authorization independently.

## 15.4 Validate Data Retrieved from Storage

Stored data may be:

- Missing.
- Malformed.
- Outdated.
- Modified manually.
- Created by an older application version.

Example:

```javascript
const rawData = localStorage.getItem("student");

try {

    const student = rawData ? JSON.parse(rawData) : null;

    console.log(student);

} catch (error) {

    console.error("Stored data is invalid:", error);

}
```

Production applications should also validate the parsed object's structure before using it.

---

# 🧪 16. Practical Lab 1 — Persistent Theme Switcher

### Objective

Build a light/dark mode switcher that remembers the user's preference.

HTML:

```html
<button id="themeButton">
    Toggle Theme
</button>
```

CSS:

```css
body {
    background: white;
    color: black;
}

body.dark {
    background: #171717;
    color: white;
}
```

JavaScript:

```javascript
const themeButton = document.querySelector("#themeButton");

const savedTheme = localStorage.getItem("theme");

if (savedTheme === "dark") {
    document.body.classList.add("dark");
}

themeButton.addEventListener("click", () => {

    document.body.classList.toggle("dark");

    const currentTheme = document.body.classList.contains("dark")
        ? "dark"
        : "light";

    localStorage.setItem("theme", currentTheme);

});
```

### Expected Behaviour

1. User clicks Toggle Theme.
2. The page changes appearance.
3. JavaScript saves the selected theme.
4. User reloads the page.
5. The previously selected theme is restored.

### Concepts Practiced

- Event handling.
- DOM manipulation.
- `classList`.
- Local Storage.
- Conditional logic.

---

# 🧪 17. Practical Lab 2 — Student Registration with Local Storage

### Objective

Create a student registration form and persist registered students.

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
        Add Student
    </button>

</form>

<ul id="studentList"></ul>
```

JavaScript:

```javascript
const studentForm = document.querySelector("#studentForm");

const studentList = document.querySelector("#studentList");

function loadStudents() {

    try {

        const rawData = localStorage.getItem("students");

        const students = rawData ? JSON.parse(rawData) : [];

        if (!Array.isArray(students)) {
            throw new Error("Invalid student data format");
        }

        return students;

    } catch (error) {

        console.error("Unable to load students:", error);

        return [];

    }

}

function saveStudents(students) {

    localStorage.setItem(
        "students",
        JSON.stringify(students)
    );

}

function renderStudents() {

    const students = loadStudents();

    studentList.replaceChildren();

    students.forEach((student) => {

        const li = document.createElement("li");

        li.textContent = `${student.name} - ${student.email}`;

        studentList.appendChild(li);

    });

}

studentForm.addEventListener("submit", (event) => {

    event.preventDefault();

    const name = document.querySelector("#name").value.trim();

    const email = document.querySelector("#email").value.trim();

    if (name.length < 3) {
        alert("Name must contain at least 3 characters.");
        return;
    }

    if (!studentForm.checkValidity()) {
        studentForm.reportValidity();
        return;
    }

    const students = loadStudents();

    students.push({
        id: crypto.randomUUID(),
        name,
        email
    });

    saveStudents(students);

    renderStudents();

    studentForm.reset();

});

renderStudents();
```

### What is `crypto.randomUUID()`?

It generates a UUID (Universally Unique Identifier) using the browser's cryptographic random-number facilities in supported secure contexts.

Example:

```text
a2c4e6f8-1234-4567-8901-abcdef123456
```

It is useful for generating identifiers in small client-side applications.

It is not a substitute for server-issued identifiers or database constraints in a production system.

### Important Engineering Observations

- Student records are stored as JSON.
- Data is loaded when the page initializes.
- Rendering uses DOM methods.
- User-provided text is assigned through `textContent`.
- Invalid stored JSON is handled.
- The form is reset after successful registration.

---

# 🧪 18. Practical Lab 3 — Session-Based Multi-Step Form

### Objective

Preserve temporary form information while the user navigates through a multi-step registration process.

Step 1:

```html
<input
    id="studentName"
    placeholder="Enter name"
>

<button id="nextButton">
    Next
</button>
```

JavaScript:

```javascript
const studentName = document.querySelector("#studentName");

const nextButton = document.querySelector("#nextButton");

studentName.value = sessionStorage.getItem("studentName") || "";

studentName.addEventListener("input", () => {

    sessionStorage.setItem(
        "studentName",
        studentName.value
    );

});

nextButton.addEventListener("click", () => {

    window.location.href = "step2.html";

});
```

Step 2:

```html
<h2 id="welcome"></h2>
```

```javascript
const name = sessionStorage.getItem("studentName");

document.querySelector("#welcome").textContent =
    `Welcome, ${name || "Student"}!`;
```

### Expected Behaviour

1. User enters a name.
2. JavaScript stores it in Session Storage.
3. User navigates to another page in the same tab.
4. The second page retrieves the stored value.

The information remains available during that page session, including ordinary reloads.

---

# 🏢 19. Hypothetical Industry Reality Check

## Scenario: A University Dashboard Loses Form Data After a Page Refresh

**Context:** Imagine a university portal where students fill out a long registration form.

The form contains:

- Name.
- Email.
- Phone number.
- Branch.
- Semester.
- Address.

### 🔴 Production Problem

A student accidentally refreshes the page before submitting.

All entered information disappears.

The student must enter everything again.

### 🔍 Root Cause

The application stores form values only in DOM controls and JavaScript variables.

It does not persist the draft anywhere.

### 🟢 Engineering Solution

Use appropriate browser storage for non-sensitive draft data.

For a simple same-origin form, Local Storage can preserve a draft.

Example:

```javascript
const form = document.querySelector("#studentForm");

const nameInput = document.querySelector("#name");

const emailInput = document.querySelector("#email");

function saveDraft() {

    const draft = {
        name: nameInput.value,
        email: emailInput.value
    };

    localStorage.setItem(
        "studentDraft",
        JSON.stringify(draft)
    );

}

function restoreDraft() {

    try {

        const rawDraft = localStorage.getItem("studentDraft");

        if (!rawDraft) {
            return;
        }

        const draft = JSON.parse(rawDraft);

        if (
            typeof draft.name === "string" &&
            typeof draft.email === "string"
        ) {

            nameInput.value = draft.name;

            emailInput.value = draft.email;

        }

    } catch (error) {

        console.error("Unable to restore draft:", error);

    }

}

form.addEventListener("input", saveDraft);

restoreDraft();
```

### 🧪 Testing Strategy

Test these cases:

1. Enter a name.
2. Enter an email.
3. Reload the page.
4. Confirm the draft is restored.
5. Clear the stored draft.
6. Enter malformed JSON into Local Storage.
7. Confirm the application handles the invalid data.
8. Submit the completed form.
9. Clear the draft after successful server-side processing.

### ⚖️ Engineering Trade-Offs

| Storage | Advantage | Limitation |
|---|---|---|
| Local Storage | Simple and persistent | Synchronous; not suitable for large datasets |
| Session Storage | Temporary and tab-specific | Lost when the page session ends |
| IndexedDB | Supports larger structured data | More complex API |
| Server-side draft | Can synchronize across devices | Requires backend infrastructure |

### Security Consideration

Do not persist passwords, authentication credentials, or sensitive personal information in Local Storage merely to support draft restoration.

A production application must classify data before deciding where it should be stored.

### 💼 Career Connection

This problem-solving approach is relevant to:

- Frontend engineering.
- Form-heavy enterprise applications.
- Offline-first web applications.
- Progressive Web Apps.
- Browser-based productivity tools.
- Full-stack application development.

**Industry lesson:** Data persistence is not just about saving information. It is about selecting the right storage mechanism, validating restored data, and understanding the security consequences.

---

# ⚠️ 20. Common Mistakes and Debugging

## Mistake 1 — Forgetting `preventDefault()`

```javascript
form.addEventListener("submit", (event) => {

    const name = input.value;

    console.log(name);

});
```

The browser may perform its normal submission behaviour after the callback.

If JavaScript is handling submission manually, use:

```javascript
event.preventDefault();
```

## Mistake 2 — Forgetting JSON Serialization

❌ Incorrect:

```javascript
localStorage.setItem("student", {
    name: "Aman"
});
```

✅ Correct:

```javascript
localStorage.setItem(
    "student",
    JSON.stringify({
        name: "Aman"
    })
);
```

## Mistake 3 — Forgetting JSON Parsing

```javascript
const student = localStorage.getItem("student");
```

This returns a string, not an object.

Use:

```javascript
const student = JSON.parse(
    localStorage.getItem("student")
);
```

## Mistake 4 — Parsing Missing Data Without Checking

```javascript
const student = JSON.parse(
    localStorage.getItem("student")
);
```

When the key is missing, `getItem()` returns `null`. `JSON.parse(null)` produces `null`, but application code may then fail when accessing properties.

Safer:

```javascript
const raw = localStorage.getItem("student");

const student = raw ? JSON.parse(raw) : null;
```

Also handle malformed JSON using `try...catch`.

## Mistake 5 — Assuming Local Storage Is Secure

Browser storage is accessible to JavaScript running in the same origin.

Do not use it as a protected credential vault.

## Mistake 6 — Trusting Client-Side Validation

A malicious user can bypass frontend validation.

Always validate important input on the server.

## Mistake 7 — Forgetting the `name` Attribute in FormData

❌ Example:

```html
<input id="username">
```

This control has no `name`, so it is not included in the normal FormData entry collection.

✅ Correct:

```html
<input id="username" name="username">
```

## Mistake 8 — Confusing `checked` and `value`

For a checkbox:

```javascript
checkbox.checked
```

tells whether it is selected.

Its `.value` property represents the checkbox's submitted value.

These properties serve different purposes.

---

# 🎓 21. AKTU Examination Preparation

## Important Definitions

### Q1. What is an HTML form?

An HTML form is a section of a webpage containing controls that allow users to enter and submit data.

### Q2. What is form validation?

Form validation is the process of checking user-entered information against specified rules before processing or submitting it.

### Q3. What is Local Storage?

Local Storage is a browser-based key-value storage mechanism that stores string data persistently for a website origin.

### Q4. What is Session Storage?

Session Storage is a browser-based key-value storage mechanism whose data is associated with a page session.

### Q5. What are cookies?

Cookies are small pieces of data stored by the browser and associated with a website. They can be used for session management and other web application purposes.

### Q6. What is JSON serialization?

JSON serialization is the process of converting a JavaScript value into a JSON string using `JSON.stringify()`.

### Q7. What is the Constraint Validation API?

It is a browser API that allows developers to inspect and control form validation constraints.

## Important Long-Answer Questions

1. Explain HTML forms and their important input elements.
2. Explain form validation in JavaScript with examples.
3. Explain HTML5 form validation attributes.
4. Explain the Constraint Validation API.
5. Explain Local Storage and its methods.
6. Differentiate between Local Storage and Session Storage.
7. Explain browser cookies and their attributes.
8. Explain JSON serialization and deserialization.
9. Compare Local Storage, Session Storage, and Cookies.
10. Discuss security considerations of browser storage.

### Suggested Exam Table

| Local Storage | Session Storage |
|---|---|
| Persists across browser sessions by default | Associated with current page session |
| Shared by same-origin documents | Isolated by page session |
| Survives ordinary reloads | Survives ordinary reloads |
| Stores strings | Stores strings |

---

# 💼 22. Technical Interview Questions

### Q1. What is the difference between `localStorage` and `sessionStorage`?

Local Storage persists across browser sessions by default, while Session Storage is associated with a page session.

### Q2. Can Local Storage store JavaScript objects directly?

No. Storage values are strings. Use `JSON.stringify()` to serialize objects and `JSON.parse()` to restore them.

### Q3. What happens if `getItem()` cannot find a key?

It returns `null`.

### Q4. What is the difference between `setItem()` and `getItem()`?

`setItem()` stores a value, whereas `getItem()` retrieves a stored value.

### Q5. What is the difference between Cookies and Local Storage?

Cookies can be sent automatically with matching HTTP requests. Local Storage is not automatically included in HTTP requests.

### Q6. What is an HttpOnly cookie?

It is a cookie that JavaScript cannot access through APIs such as `document.cookie`.

### Q7. Can JavaScript create an HttpOnly cookie?

No. The server must set the HttpOnly attribute through an HTTP response header.

### Q8. Why is Local Storage vulnerable to XSS?

JavaScript executing in the same origin can generally read Local Storage. Injected malicious JavaScript may therefore steal sensitive stored values.

### Q9. Is client-side validation enough?

No. Important validation must also be performed on the server because client-side controls can be bypassed.

### Q10. What is the difference between `checkValidity()` and `reportValidity()`?

`checkValidity()` returns whether the control or form satisfies its constraints. `reportValidity()` also asks the browser to display validation feedback when invalid.

---

# 🧪 23. Knowledge Check — Predict Before Executing

Do not immediately execute these examples. First, predict the results.

## Challenge 1 — Local Storage

```javascript
localStorage.setItem("age", 20);

const age = localStorage.getItem("age");

console.log(typeof age);
```

❓ What is the output?

## Challenge 2 — JSON

```javascript
const student = {
    name: "Aman",
    branch: "CSE"
};

localStorage.setItem(
    "student",
    JSON.stringify(student)
);

const data = JSON.parse(
    localStorage.getItem("student")
);

console.log(data.name);
```

❓ What is the output?

## Challenge 3 — Session Storage

```javascript
sessionStorage.setItem("theme", "dark");

console.log(sessionStorage.getItem("theme"));
```

❓ What does this return?

## Challenge 4 — Checkbox

```html
<input type="checkbox" id="terms">
```

```javascript
const terms = document.querySelector("#terms");

console.log(terms.checked);
```

❓ What is the initial output if the checkbox is not selected?

## Challenge 5 — Missing Storage Key

```javascript
const result = localStorage.getItem("unknown");

console.log(result);
```

❓ What is the output?

## Challenge 6 — JSON Type Conversion

```javascript
const data = JSON.stringify({
    name: "Aman",
    age: 20
});

console.log(typeof data);
```

❓ Is `data` an object or a string?

---

# 🏗️ 24. Internship Engineering Assignment

## Project: Student Registration and Persistence System

Build a registration system with browser-side data persistence.

### Required Features

| Feature | Concept |
|---|---|
| Student name | Text input |
| Student email | Email validation |
| Student age | Number validation |
| Branch selection | Select element |
| Terms acceptance | Checkbox |
| Form submission | Submit event |
| Input validation | Constraint Validation API |
| Student persistence | Local Storage |
| Temporary registration state | Session Storage |
| Display student records | DOM manipulation |
| Clear registration data | `removeItem()` |

### Suggested Folder Structure

```text
student-registration/
│
├── index.html
├── style.css
└── script.js
```

### Required Engineering Practices

1. Use semantic HTML form controls.
2. Associate every form control with a label.
3. Use suitable input types.
4. Validate required fields.
5. Trim user-entered text.
6. Serialize student records using JSON.
7. Handle malformed stored data.
8. Display user data using safe DOM methods.
9. Do not store passwords or sensitive credentials in browser storage.
10. Test the application after reloading the page.

### Testing Checklist

- [ ] Empty form submission.
- [ ] Invalid email.
- [ ] Missing checkbox acceptance.
- [ ] Valid student registration.
- [ ] Multiple student records.
- [ ] Page reload.
- [ ] Malformed Local Storage data.
- [ ] Clear stored data.
- [ ] Browser developer tools inspection.

---

# 📋 25. Chapter 22 Completion Checklist

Before marking this chapter complete, verify that you can:

- [ ] Explain HTML forms.
- [ ] Identify different input types.
- [ ] Read form values using JavaScript.
- [ ] Understand `.value` and `.checked`.
- [ ] Explain native HTML validation.
- [ ] Use `required`, `minlength`, `maxlength`, `min`, and `max`.
- [ ] Use the Constraint Validation API.
- [ ] Implement custom validation.
- [ ] Collect form data using `FormData`.
- [ ] Explain Local Storage.
- [ ] Use `setItem()`, `getItem()`, `removeItem()`, and `clear()`.
- [ ] Serialize objects using `JSON.stringify()`.
- [ ] Deserialize using `JSON.parse()`.
- [ ] Explain Session Storage.
- [ ] Explain Cookies and their attributes.
- [ ] Understand browser-storage security risks.
- [ ] Build a persistent student registration application.

---

# 🎯 26. Final Learning Outcome

After completing Chapter 22, you should understand how to collect user information, validate it, and persist appropriate application data using browser storage.

You should be able to work with:

- HTML Forms.
- Form Controls.
- Native HTML Validation.
- JavaScript Validation.
- Constraint Validation API.
- FormData API.
- Local Storage.
- Session Storage.
- Cookies.
- JSON Serialization.
- Browser Storage Security.

### Connection to the Next Chapter

**Chapter 23 — JSON, Modules & Code Organization**

Next, we will learn how professional JavaScript applications organize code into reusable modules and exchange structured data using JSON.

Topics include:

- JSON syntax and data types.
- JSON parsing and serialization.
- ES Modules.
- `export` and `import`.
- Named and default exports.
- Module scope.
- Dynamic imports.
- Code organization and reusable architecture.

🚀 **Today's engineering lesson:**

> Collecting data is easy. Collecting valid data, preserving it correctly, and protecting it from misuse is what makes an application reliable.
