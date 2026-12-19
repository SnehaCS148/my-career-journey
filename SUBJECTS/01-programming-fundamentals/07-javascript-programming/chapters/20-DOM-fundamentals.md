# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🌐 CHAPTER 20 — DOM FUNDAMENTALS & DOM MANIPULATION

> 🎯 **Internship Day 20:** Learning how to access, modify, create, remove and dynamically manage HTML elements using JavaScript.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand the Document Object Model (DOM).
- Understand the DOM tree and node types.
- Understand how HTML becomes a DOM structure.
- Select HTML elements using JavaScript.
- Use `getElementById()`.
- Use `getElementsByClassName()`.
- Use `getElementsByTagName()`.
- Use `querySelector()`.
- Use `querySelectorAll()`.
- Read and modify text content.
- Understand `innerHTML`, `innerText` and `textContent`.
- Modify HTML attributes.
- Modify CSS styles using JavaScript.
- Add and remove CSS classes.
- Create new HTML elements.
- Append and insert elements.
- Remove and replace elements.
- Traverse the DOM tree.
- Understand DOM collections.
- Build a practical student management interface.
- Debug common DOM manipulation problems.

💡 **Engineering objective:** Learn how JavaScript interacts with browser document structures to build dynamic user interfaces.

---

# 🧠 PART 1 — UNDERSTANDING THE DOM

# 2. What Is DOM?

DOM stands for:

**Document Object Model**

### 📖 Definition

The DOM is a programming interface that represents an HTML or XML document as a structured tree of objects called nodes.

JavaScript can interact with this structure to read and modify webpage content.

In simple words:

HTML creates the webpage structure.

DOM represents that structure in a form that JavaScript can access.

JavaScript modifies the DOM to change what users see.

### Real-World Analogy 🏠

Imagine a house.

| House | DOM |
|---|---|
| Building structure | HTML document |
| Rooms | HTML elements |
| Furniture | Element content |
| Arrangement | DOM tree |
| Renovation | DOM manipulation |

HTML defines the structure.

DOM provides a programmable representation of that structure.

JavaScript can modify it.

---

# 3. HTML vs DOM

Consider this HTML:

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Website</title>
</head>
<body>
    <h1>Hello World</h1>
    <p>Learning JavaScript</p>
</body>
</html>
```

This is the HTML markup.

When the browser parses it, the browser constructs a DOM representation.

### Conceptual DOM Tree

```text
Document
   |
   v
  HTML
   |
   ├──────────────┐
   |              |
  HEAD           BODY
   |              |
  TITLE           ├─────────┐
   |              |         |
 Text             H1        P
 My Website       |         |
                  Text      Text
                  Hello     Learning
                  World     JavaScript
```

### Important Difference

| HTML | DOM |
|---|---|
| Markup language | Programming interface |
| Defines document structure | Represents document as objects |
| Written in HTML files | Created and maintained by browser |
| Contains tags and attributes | Contains nodes, properties and methods |
| Not itself a JavaScript object tree | Accessible through JavaScript APIs |

💡 The DOM can change while the original HTML source remains unchanged.

---

# 4. What Is a Node?

### 📖 Definition

A node is an individual object in the DOM tree.

Different types of nodes represent different parts of a document.

Common node types include:

| Node Type | Meaning |
|---|---|
| Document Node | Entire document |
| Element Node | HTML elements |
| Text Node | Text inside elements |
| Comment Node | HTML comments |
| Attribute | Attribute representation in DOM APIs |

### Example

```html
<body>

    <h1>Hello</h1>

    <!-- Welcome message -->

    <p>Learning DOM</p>

</body>
```

Here:

- `body` is an element node.
- `h1` is an element node.
- `Hello` is a text node.
- The comment is a comment node.
- `p` is an element node.
- `Learning DOM` is a text node.

### Important

Attributes are represented through DOM attribute interfaces and are not ordinary child nodes of elements.

---

# 5. Node Types in JavaScript

JavaScript provides constants through `Node`.

Example:

```javascript
console.log(Node.ELEMENT_NODE);

console.log(Node.TEXT_NODE);

console.log(Node.COMMENT_NODE);

console.log(Node.DOCUMENT_NODE);
```

Common values:

| Constant | Numeric Value |
|---|---:|
| `Node.ELEMENT_NODE` | 1 |
| `Node.ATTRIBUTE_NODE` | 2 |
| `Node.TEXT_NODE` | 3 |
| `Node.COMMENT_NODE` | 8 |
| `Node.DOCUMENT_NODE` | 9 |
| `Node.DOCUMENT_TYPE_NODE` | 10 |

### Practical Example

```html
<h1 id="heading">Hello Developer</h1>
```

```javascript
const heading = document.getElementById("heading");

console.log(heading.nodeType);
```

Output:

```text
1
```

Because the selected object is an element node.

---

# 🌳 PART 2 — DOM TREE RELATIONSHIPS

# 6. Understanding Parent, Child and Sibling Nodes

A DOM tree has hierarchical relationships.

Consider:

```html
<div id="container">

    <h1>Welcome</h1>

    <p>First paragraph</p>

    <p>Second paragraph</p>

</div>
```

Conceptual structure:

```text
          DIV
           |
    ┌──────┼──────┐
    |      |      |
   H1      P      P
```

### Parent

The element that directly contains another element.

Here:

```text
DIV = Parent of H1 and both P elements
```

### Child

An element directly contained inside another element.

Here:

```text
H1, P, P = Children of DIV
```

### Siblings

Nodes that share the same parent.

Here:

```text
H1, First P, Second P
```

are sibling elements.

### Important

A DOM tree also contains text and comment nodes.

Therefore, the node-level tree can contain more nodes than the simplified element-only diagram.

---

# 7. DOM Relationship Properties

JavaScript provides useful properties for navigating relationships.

| Property | Purpose |
|---|---|
| `parentNode` | Returns parent node |
| `parentElement` | Returns parent element or null |
| `childNodes` | Returns all child nodes |
| `children` | Returns child elements |
| `firstChild` | Returns first child node |
| `lastChild` | Returns last child node |
| `firstElementChild` | Returns first child element |
| `lastElementChild` | Returns last child element |
| `nextSibling` | Returns next sibling node |
| `previousSibling` | Returns previous sibling node |
| `nextElementSibling` | Returns next sibling element |
| `previousElementSibling` | Returns previous sibling element |

### Example

```html
<div id="box">

    <h1>Heading</h1>

    <p>Paragraph</p>

</div>
```

```javascript
const box = document.getElementById("box");

console.log(box.children);

console.log(box.firstElementChild);

console.log(box.lastElementChild);
```

Output conceptually:

```text
HTMLCollection(2)

<h1>Heading</h1>

<p>Paragraph</p>
```

---

# ⚠️ 8. childNodes vs children

This is a common beginner confusion.

Consider:

```html
<div id="box">

    <h1>Hello</h1>

    <p>Welcome</p>

</div>
```

JavaScript:

```javascript
const box = document.getElementById("box");

console.log(box.childNodes);

console.log(box.children);
```

### childNodes

Returns all child nodes, including:

- Text nodes.
- Element nodes.
- Comment nodes.

Whitespace between elements may also become text nodes.

### children

Returns only child elements.

### Comparison

| Feature | childNodes | children |
|---|---|---|
| Returns | All child nodes | Element children |
| Text nodes | Included | Excluded |
| Comment nodes | Included | Excluded |
| Collection | NodeList | HTMLCollection |

💡 When you only need HTML elements, `children` is often the more appropriate property.

---

# 🔍 PART 3 — SELECTING DOM ELEMENTS

# 9. Why Do We Need DOM Selection?

Imagine a webpage contains:

```html
<h1 id="title">Welcome</h1>
```

You want JavaScript to change the heading.

But how will JavaScript identify the exact element?

It needs to select the element first.

DOM selection means finding elements inside a document using JavaScript.

---

# 10. getElementById()

Selects an element using its unique ID.

### Syntax

```javascript
document.getElementById("id");
```

### HTML

```html
<h1 id="heading">Hello World</h1>
```

### JavaScript

```javascript
const heading = document.getElementById("heading");

console.log(heading);
```

Output:

```html
<h1 id="heading">Hello World</h1>
```

### Modify the Element

```javascript
heading.textContent = "Hello JavaScript";
```

The heading changes on the webpage.

### Important

If no matching ID exists, the method returns:

```javascript
null
```

Example:

```javascript
const element = document.getElementById("unknown");

console.log(element);
```

Output:

```text
null
```

---

# 11. getElementsByClassName()

Selects elements using their class name.

### HTML

```html
<p class="message">Hello</p>

<p class="message">Welcome</p>

<p class="message">Learning DOM</p>
```

### JavaScript

```javascript
const messages = document.getElementsByClassName("message");

console.log(messages);
```

Returns an `HTMLCollection`.

### Access Elements

```javascript
console.log(messages[0]);

console.log(messages[1]);

console.log(messages[2]);
```

### Modify All Elements

```javascript
for (let i = 0; i < messages.length; i++) {

    messages[i].style.color = "blue";

}
```

All selected paragraphs become blue.

### Important

`getElementsByClassName()` returns a live `HTMLCollection`.

That means it can automatically reflect changes in the document.

---

# 12. getElementsByTagName()

Selects elements using their tag name.

### HTML

```html
<p>First paragraph</p>

<p>Second paragraph</p>

<p>Third paragraph</p>
```

### JavaScript

```javascript
const paragraphs = document.getElementsByTagName("p");

console.log(paragraphs.length);
```

Output:

```text
3
```

### Modify All Paragraphs

```javascript
for (let i = 0; i < paragraphs.length; i++) {

    paragraphs[i].style.fontSize = "20px";

}
```

All paragraphs receive a larger font size.

---

# 13. querySelector()

`querySelector()` selects the first element matching a CSS selector.

### Syntax

```javascript
document.querySelector("CSS_SELECTOR");
```

### Selecting by ID

```javascript
const heading = document.querySelector("#heading");
```

### Selecting by Class

```javascript
const message = document.querySelector(".message");
```

### Selecting by Tag

```javascript
const paragraph = document.querySelector("p");
```

### Selecting Nested Elements

```javascript
const item = document.querySelector(".container p");
```

Selects the first paragraph inside an element with class `container`.

### HTML

```html
<div class="container">

    <p>First paragraph</p>

    <p>Second paragraph</p>

</div>
```

```javascript
const paragraph = document.querySelector(".container p");

console.log(paragraph.textContent);
```

Output:

```text
First paragraph
```

### Important

`querySelector()` returns only the first matching element.

If nothing matches, it returns `null`.

---

# 14. querySelectorAll()

Selects all elements matching a CSS selector.

### HTML

```html
<p class="message">One</p>

<p class="message">Two</p>

<p class="message">Three</p>
```

### JavaScript

```javascript
const messages = document.querySelectorAll(".message");

console.log(messages);
```

Returns a static `NodeList`.

### Iterate Using forEach()

```javascript
messages.forEach(message => {

    console.log(message.textContent);

});
```

Output:

```text
One
Two
Three
```

### Modify All Elements

```javascript
messages.forEach(message => {

    message.style.color = "purple";

});
```

---

# 15. querySelector vs querySelectorAll

| Feature | querySelector | querySelectorAll |
|---|---|---|
| Result | First matching element | All matching elements |
| Return type | Element or null | Static NodeList |
| Multiple results | No | Yes |
| Supports CSS selectors | Yes | Yes |
| Supports forEach | Not applicable to single element | Yes, on returned NodeList |

### Important Comparison

| Method | Return Type |
|---|---|
| `getElementById()` | Element or null |
| `getElementsByClassName()` | Live HTMLCollection |
| `getElementsByTagName()` | Live HTMLCollection |
| `querySelector()` | Element or null |
| `querySelectorAll()` | Static NodeList |

### Engineering Advice

For most modern DOM selection tasks, `querySelector()` and `querySelectorAll()` provide a flexible CSS-selector-based interface.

---

# 🧪 PART 4 — READING AND MODIFYING CONTENT

# 16. What Is DOM Manipulation?

DOM manipulation means reading or modifying the document structure, content or properties using DOM APIs.

Examples:

- Change heading text.
- Change paragraph content.
- Add a button.
- Remove a list item.
- Change styles.
- Modify attributes.

Let's explore these operations.

---

# 17. textContent

`textContent` gets or sets the text content of an element.

### HTML

```html
<h1 id="heading">Hello World</h1>
```

### Read Text

```javascript
const heading = document.getElementById("heading");

console.log(heading.textContent);
```

Output:

```text
Hello World
```

### Change Text

```javascript
heading.textContent = "Welcome to JavaScript";
```

The heading changes.

### Important

`textContent` treats assigned content as text.

Example:

```javascript
heading.textContent = "<b>Hello</b>";
```

The browser displays the literal text:

```text
<b>Hello</b>
```

It does not create a bold element.

This makes `textContent` useful for safely displaying untrusted plain text.

---

# 18. innerHTML

`innerHTML` reads or sets the HTML markup inside an element.

### HTML

```html
<div id="container">

    <h1>Hello</h1>

</div>
```

### Read HTML

```javascript
const container = document.getElementById("container");

console.log(container.innerHTML);
```

Output:

```html
<h1>Hello</h1>
```

### Change HTML

```javascript
container.innerHTML = "<h2>Welcome</h2>";
```

The browser parses the assigned markup and updates the element's contents.

### Insert Multiple Elements

```javascript
container.innerHTML = `

    <h2>Student Profile</h2>

    <p>Name: Aman</p>

    <p>Branch: CSE</p>

`;
```

### ⚠️ Security Warning

Never insert untrusted user input directly into `innerHTML`.

Dangerous example:

```javascript
container.innerHTML = userInput;
```

If the input contains malicious HTML or script-capable content, it can introduce an XSS vulnerability.

Prefer:

```javascript
container.textContent = userInput;
```

when you only need to display text.

---

# 19. innerText

`innerText` represents rendered text.

Example:

```html
<div id="container">

    <h1>Hello World</h1>

    <p>Learning DOM</p>

</div>
```

```javascript
const container = document.getElementById("container");

console.log(container.innerText);
```

It returns the visible rendered text, with whitespace and line-break behaviour influenced by layout and CSS.

### Comparison

| Property | Purpose |
|---|---|
| `textContent` | Gets or sets descendant text content |
| `innerText` | Gets or sets rendered text |
| `innerHTML` | Gets or sets HTML markup |

### Important

`innerText` may require layout-aware processing.

Use `textContent` when you need straightforward text access.

Use `innerHTML` only when HTML parsing is intentionally required and the content is safely handled.

---

# 20. Changing Text and HTML — Practical Example

**HTML**

```html
<div id="profile">

    <h1 id="name">Unknown Student</h1>

    <p id="branch">Unknown Branch</p>

</div>
```

**JavaScript**

```javascript
const name = document.getElementById("name");

const branch = document.getElementById("branch");

name.textContent = "Aman Singh";

branch.textContent = "Computer Science";
```

Result:

```text
Aman Singh

Computer Science
```

---

# 🎨 PART 5 — MODIFYING CSS THROUGH JAVASCRIPT

# 21. Accessing the style Property

Every HTML element exposes a `style` property representing its inline CSS declarations.

Example:

```html
<h1 id="heading">Hello</h1>
```

```javascript
const heading = document.getElementById("heading");

heading.style.color = "red";

heading.style.backgroundColor = "yellow";

heading.style.fontSize = "30px";
```

### Important

JavaScript CSS property names use camelCase.

| CSS Property | JavaScript Property |
|---|---|
| `background-color` | `backgroundColor` |
| `font-size` | `fontSize` |
| `border-radius` | `borderRadius` |
| `margin-top` | `marginTop` |
| `text-align` | `textAlign` |

---

# 22. Reading Computed Styles

Sometimes an element's visual style comes from an external stylesheet rather than inline CSS.

Example:

```css
h1 {
    color: purple;
}
```

Reading:

```javascript
heading.style.color;
```

may return an empty string because no inline colour was assigned.

To inspect the resolved style, use:

```javascript
const styles = getComputedStyle(heading);

console.log(styles.color);

console.log(styles.fontSize);
```

### Difference

| `element.style` | `getComputedStyle()` |
|---|---|
| Reads inline styles | Reads resolved computed styles |
| Can modify inline styles | Read-only style declaration |
| Does not represent every stylesheet rule directly | Includes the resolved styling result |

---

# 23. Adding and Removing CSS Classes

Modern applications commonly use CSS classes instead of directly assigning many inline styles.

HTML:

```html
<h1 id="heading">Welcome</h1>
```

CSS:

```css
.active {
    color: green;
    font-size: 32px;
}

.hidden {
    display: none;
}
```

JavaScript:

```javascript
const heading = document.getElementById("heading");

heading.classList.add("active");
```

The class is added.

### Remove a Class

```javascript
heading.classList.remove("active");
```

### Toggle a Class

```javascript
heading.classList.toggle("active");
```

If the class exists, it is removed.

If it does not exist, it is added.

### Check a Class

```javascript
console.log(heading.classList.contains("active"));
```

Returns a boolean.

### Replace a Class

```javascript
heading.classList.replace("active", "hidden");
```

Replaces the class if the old class exists.

### Engineering Advice

Prefer CSS classes for reusable visual states.

Use inline style manipulation for genuinely dynamic style values.

---

# 🧩 PART 6 — MODIFYING HTML ATTRIBUTES

# 24. What Are HTML Attributes?

Attributes provide additional information or configuration for HTML elements.

Example:

```html
<img
    id="profileImage"
    src="profile.jpg"
    alt="Student profile"
>
```

Attributes:

- `id`
- `src`
- `alt`

JavaScript can inspect and modify them.

---

# 25. getAttribute()

Reads an attribute value.

```javascript
const image = document.getElementById("profileImage");

console.log(image.getAttribute("src"));
```

Output:

```text
profile.jpg
```

---

# 26. setAttribute()

Adds or changes an attribute.

```javascript
image.setAttribute("alt", "Updated profile image");
```

Change image source:

```javascript
image.setAttribute("src", "student.jpg");
```

---

# 27. removeAttribute()

Removes an attribute.

```javascript
image.removeAttribute("alt");
```

### Check Attribute

```javascript
console.log(image.hasAttribute("src"));
```

Returns:

```text
true
```

---

# 28. Attributes vs Properties

HTML attributes and DOM properties are related but not always identical.

Example:

```html
<input id="username" value="Aman">
```

JavaScript:

```javascript
const input = document.getElementById("username");

console.log(input.getAttribute("value"));

console.log(input.value);
```

Initially, both may contain:

```text
Aman
```

Now:

```javascript
input.value = "Rahul";
```

The current input value changes.

But:

```javascript
input.getAttribute("value");
```

may still return the original HTML attribute value.

### Important

- HTML attributes describe markup/default configuration.
- DOM properties represent the current state or behaviour exposed by the object.
- Some attributes reflect corresponding DOM properties, but their behaviour depends on the particular element and property.

---

# 🏗️ PART 7 — CREATING DOM ELEMENTS

# 29. Why Create Elements Dynamically?

Imagine a student management application.

A student registers.

The application should immediately display their profile without reloading the entire page.

We can create DOM elements dynamically.

JavaScript provides:

```javascript
document.createElement();
```

### Syntax

```javascript
const element = document.createElement("tagName");
```

### Example

```javascript
const heading = document.createElement("h1");

heading.textContent = "Hello Developer";

console.log(heading);
```

This creates an element object.

However, it is not yet displayed because it has not been inserted into the document.

---

# 30. appendChild()

Adds a node as the last child of another node.

HTML:

```html
<div id="container"></div>
```

JavaScript:

```javascript
const container = document.getElementById("container");

const heading = document.createElement("h1");

heading.textContent = "Welcome";

container.appendChild(heading);
```

Now the heading appears inside the container.

### Visual Representation

Before:

```text
DIV
```

After:

```text
DIV
 |
 H1
 |
 Text: Welcome
```

---

# 31. append()

`append()` adds one or more nodes or strings to the end of an element.

```javascript
const container = document.getElementById("container");

const heading = document.createElement("h1");

heading.textContent = "Welcome";

container.append(heading, " Additional text");
```

### appendChild() vs append()

| appendChild() | append() |
|---|---|
| Appends one Node | Appends multiple nodes or strings |
| Returns appended node | Returns undefined |
| Accepts Node | Accepts Nodes and strings |

---

# 32. prepend()

Adds content at the beginning of an element.

```javascript
const message = document.createElement("p");

message.textContent = "Important announcement";

container.prepend(message);
```

The paragraph is inserted before existing children.

---

# 33. insertBefore()

Inserts a node before a specified reference child.

Syntax:

```javascript
parent.insertBefore(newNode, referenceNode);
```

Example:

```html
<div id="container">

    <h1>First</h1>

    <p>Second</p>

</div>
```

JavaScript:

```javascript
const container = document.getElementById("container");

const newElement = document.createElement("h2");

newElement.textContent = "Inserted Heading";

const reference = container.querySelector("p");

container.insertBefore(newElement, reference);
```

Result:

```html
<div id="container">

    <h1>First</h1>

    <h2>Inserted Heading</h2>

    <p>Second</p>

</div>
```

---

# 34. insertAdjacentHTML()

Inserts HTML at a specified position relative to an element.

Syntax:

```javascript
element.insertAdjacentHTML(position, htmlString);
```

Available positions:

| Position | Meaning |
|---|---|
| `beforebegin` | Before the element |
| `afterbegin` | Inside the element, before its first child |
| `beforeend` | Inside the element, after its last child |
| `afterend` | After the element |

Example:

```html
<div id="container">

    <p>Existing content</p>

</div>
```

```javascript
const container = document.getElementById("container");

container.insertAdjacentHTML(
    "beforeend",
    "<p>New content</p>"
);
```

### Security Warning

`insertAdjacentHTML()` parses the supplied string as HTML.

Do not pass untrusted user-controlled content directly into it.

---

# 🗑️ PART 8 — REMOVING AND REPLACING ELEMENTS

# 35. remove()

Removes an element from the DOM.

HTML:

```html
<p id="message">Hello World</p>
```

JavaScript:

```javascript
const message = document.getElementById("message");

message.remove();
```

The paragraph is removed from the document.

---

# 36. removeChild()

Removes a specified child from its parent.

```html
<div id="container">

    <p id="message">Hello</p>

</div>
```

```javascript
const container = document.getElementById("container");

const message = document.getElementById("message");

container.removeChild(message);
```

### remove() vs removeChild()

| remove() | removeChild() |
|---|---|
| Called on the element itself | Called on the parent |
| Removes itself | Removes specified child |
| Returns undefined | Returns removed node |

---

# 37. replaceChild()

Replaces an existing child node with another node.

Syntax:

```javascript
parent.replaceChild(newNode, oldNode);
```

Example:

```html
<div id="container">

    <p id="old">Old message</p>

</div>
```

```javascript
const container = document.getElementById("container");

const oldElement = document.getElementById("old");

const newElement = document.createElement("h2");

newElement.textContent = "New message";

container.replaceChild(newElement, oldElement);
```

The paragraph is replaced with a heading.

---

# 38. replaceWith()

Replaces an element with another node or string.

```javascript
const oldElement = document.getElementById("old");

const newElement = document.createElement("h2");

newElement.textContent = "Updated content";

oldElement.replaceWith(newElement);
```

---

# 🔄 PART 9 — DOM TRAVERSAL

# 39. What Is DOM Traversal?

DOM traversal means moving through the DOM tree to locate related nodes and elements.

Example:

```html
<div id="container">

    <h1>Heading</h1>

    <p>First paragraph</p>

    <p>Second paragraph</p>

</div>
```

JavaScript may need to:

- Find the parent.
- Find the first child.
- Find the next sibling.
- Find all child elements.

This is called DOM traversal.

---

# 40. Parent Traversal

```javascript
const heading = document.querySelector("h1");

console.log(heading.parentElement);
```

Returns the parent element.

---

# 41. Child Traversal

```javascript
const container = document.getElementById("container");

console.log(container.children);

console.log(container.firstElementChild);

console.log(container.lastElementChild);
```

---

# 42. Sibling Traversal

```javascript
const heading = document.querySelector("h1");

console.log(heading.nextElementSibling);
```

Returns the next sibling element.

Previous sibling:

```javascript
console.log(heading.previousElementSibling);
```

### Important

Use element-specific traversal properties when you want to skip whitespace text nodes and comments.

---

# 43. closest()

`closest()` searches the element itself and then its ancestors for the nearest element matching a CSS selector.

Example:

```html
<div class="card">

    <div class="content">

        <button id="action">Click</button>

    </div>

</div>
```

JavaScript:

```javascript
const button = document.getElementById("action");

const card = button.closest(".card");

console.log(card);
```

Returns the nearest matching `.card` element.

This method is especially useful in nested interfaces.

---

# 🧠 PART 10 — NODELIST AND HTMLCOLLECTION

# 44. What Is HTMLCollection?

`HTMLCollection` is a collection of HTML elements.

Example:

```javascript
const elements = document.getElementsByClassName("item");
```

This returns an `HTMLCollection`.

### Characteristics

- Contains element objects.
- Usually live.
- Supports indexed access.
- Has a `length` property.
- Does not directly provide the same full array API as an Array.

---

# 45. What Is NodeList?

A `NodeList` is a collection of DOM nodes.

Example:

```javascript
const elements = document.querySelectorAll(".item");
```

This returns a static `NodeList`.

### Characteristics

- Contains matching nodes.
- Supports indexed access.
- Has a `length` property.
- Supports `forEach()` on modern browsers.
- `querySelectorAll()` returns a static collection.

### Live vs Static Collections

Consider:

```html
<div id="container">

    <p class="item">One</p>

</div>
```

```javascript
const liveCollection = document.getElementsByClassName("item");

const staticCollection = document.querySelectorAll(".item");

const newParagraph = document.createElement("p");

newParagraph.className = "item";

newParagraph.textContent = "Two";

document.getElementById("container").append(newParagraph);

console.log(liveCollection.length);

console.log(staticCollection.length);
```

Output:

```text
2
1
```

Why?

- The HTMLCollection is live and reflects the new matching element.
- The NodeList returned by `querySelectorAll()` is static and preserves its original matching set.

### Engineering Warning

Be careful when modifying the DOM while iterating over a live collection.

Removing elements can change indexes and collection length.

A static collection or an array snapshot can make iteration easier to reason about.

---

# 🧪 PART 11 — PRACTICAL INTERNSHIP LABS

# 46. Practical Lab 1 — Dynamic Profile Card

### Objective

Create a profile card and update its content using JavaScript.

**index.html**

```html
<!DOCTYPE html>
<html>
<head>

    <title>Profile Card</title>

</head>

<body>

    <div id="profile">

        <h1 id="name">Unknown</h1>

        <p id="branch">Unknown</p>

    </div>

    <script src="script.js"></script>

</body>
</html>
```

**script.js**

```javascript
const name = document.getElementById("name");

const branch = document.getElementById("branch");

name.textContent = "Aman Singh";

branch.textContent = "Computer Science and Engineering";
```

### Tasks

1. Change the name.
2. Change the branch.
3. Add a semester paragraph.
4. Change the heading colour.
5. Add a CSS class.

### Skills Tested

- Element selection.
- Text manipulation.
- Style manipulation.
- Class manipulation.

---

# 47. Practical Lab 2 — Dynamic To-Do List

### Objective

Create a basic to-do list.

**index.html**

```html
<!DOCTYPE html>
<html>
<head>

    <title>To-Do List</title>

</head>

<body>

    <h1>My Tasks</h1>

    <input id="taskInput" type="text" placeholder="Enter task">

    <button id="addButton">Add Task</button>

    <ul id="taskList"></ul>

    <script src="script.js"></script>

</body>
</html>
```

**script.js**

```javascript
const taskInput = document.getElementById("taskInput");

const addButton = document.getElementById("addButton");

const taskList = document.getElementById("taskList");

addButton.addEventListener("click", () => {

    const taskText = taskInput.value.trim();

    if (taskText === "") {

        return;

    }

    const listItem = document.createElement("li");

    listItem.textContent = taskText;

    taskList.appendChild(listItem);

    taskInput.value = "";

});
```

### Concepts Used

- DOM selection.
- Input value.
- Element creation.
- Text manipulation.
- appendChild.
- Basic event handling.

💡 `addEventListener()` belongs to event handling, which we will study deeply in Chapter 21. Here it is used only to make the DOM lab interactive.

---

# 48. Practical Lab 3 — Remove List Items

Extend the previous application.

Add a remove button to every task.

Example:

```javascript
const removeButton = document.createElement("button");

removeButton.textContent = "Remove";

removeButton.addEventListener("click", () => {

    listItem.remove();

});
```

Insert the button into the list item:

```javascript
listItem.appendChild(removeButton);
```

Now each task can be removed independently.

### Challenge

Add another button that marks a task as completed by adding a CSS class.

---

# 49. Practical Lab 4 — DOM-Based Student Profile

### Objective

Create a student profile dynamically.

```javascript
const students = [

    {
        name: "Aman",
        branch: "CSE",
        semester: 3
    },

    {
        name: "Rahul",
        branch: "IT",
        semester: 3
    },

    {
        name: "Sneha",
        branch: "ECE",
        semester: 3
    }

];

const container = document.createElement("div");

document.body.appendChild(container);

students.forEach(student => {

    const card = document.createElement("div");

    const heading = document.createElement("h2");

    const branch = document.createElement("p");

    const semester = document.createElement("p");

    heading.textContent = student.name;

    branch.textContent = `Branch: ${student.branch}`;

    semester.textContent = `Semester: ${student.semester}`;

    card.append(heading, branch, semester);

    container.appendChild(card);

});
```

### Tasks

1. Add student roll numbers.
2. Add student marks.
3. Display only CSE students.
4. Add a remove button to every card.
5. Add a class to highlight students scoring above 80.

### Skills Tested

- Arrays of objects.
- forEach.
- DOM creation.
- DOM insertion.
- Conditional rendering.
- Dynamic content generation.

---

# 🏢 PART 12 — HYPOTHETICAL INDUSTRY REALITY CHECK

# 50. Scenario: University Dashboard

Imagine a company develops an online university dashboard.

Students can view:

- Their profile.
- Examination results.
- Attendance.
- Course information.
- Announcements.

### 🚨 Production Problem

The dashboard initially loads student information correctly.

But when students update their profile, the page displays outdated information.

### Possible Root Cause

The application updates its internal data but does not update the DOM.

Example:

```javascript
const student = {

    name: "Aman"

};

function updateName(newName) {

    student.name = newName;

}
```

This changes the JavaScript object.

It does not automatically change the HTML.

### Step 1 — Identify the Missing Operation

The application needs to update both:

- Application data.
- Visible DOM content.

### Step 2 — Implement DOM Synchronization

```html
<h1 id="studentName">Unknown</h1>
```

```javascript
const studentName = document.getElementById("studentName");

const student = {

    name: "Aman"

};

function updateName(newName) {

    student.name = newName;

    studentName.textContent = student.name;

}

updateName("Rahul");
```

The visible heading now updates.

### Step 3 — Avoid Unsafe HTML Injection

Bad:

```javascript
studentName.innerHTML = userInput;
```

Better:

```javascript
studentName.textContent = userInput;
```

### Step 4 — Test

| Test | Expected Result |
|---|---|
| Update student name | Heading updates |
| Empty input | Validation handles it |
| Special characters | Displayed as text |
| Multiple updates | Latest name appears |
| Missing element | Error is detected |
| Reload page | Behaviour follows the application's persistence design |

### Root Cause

The data and rendered interface were not synchronized.

### Engineering Lesson

DOM manipulation is not just changing HTML.

It is coordinating application data with the visible user interface.

### Trade-Off

Direct DOM manipulation works well for small applications.

For larger applications, manually updating many elements can become difficult to maintain.

Frontend frameworks often introduce structured rendering systems and state management to manage this complexity.

**This is a hypothetical engineering scenario.**

---

# ⚡ PART 13 — PERFORMANCE AND SECURITY

# 51. DOM Manipulation Performance

DOM operations can involve browser rendering work.

Repeatedly changing the DOM without a good strategy can create performance problems.

### Example

Potentially inefficient pattern:

```javascript
const list = document.getElementById("list");

for (let i = 0; i < 1000; i++) {

    const item = document.createElement("li");

    item.textContent = `Item ${i}`;

    list.appendChild(item);

}
```

This may still be acceptable for many workloads, but large or complex updates deserve consideration.

### Alternative — DocumentFragment

A `DocumentFragment` is a lightweight container for DOM nodes.

It can help prepare a group of nodes before inserting them into the document.

```javascript
const list = document.getElementById("list");

const fragment = document.createDocumentFragment();

for (let i = 0; i < 1000; i++) {

    const item = document.createElement("li");

    item.textContent = `Item ${i}`;

    fragment.appendChild(item);

}

list.appendChild(fragment);
```

The fragment's children are moved into the document when appended.

### Important

DocumentFragment can make batch DOM construction clearer and may reduce repeated document updates, but browsers already optimize many DOM operations.

Do not assume it always guarantees a measurable performance improvement.

Measure actual performance.

---

# 52. DOM Security Best Practices

### Rule 1 — Prefer textContent for Plain Text

```javascript
element.textContent = userInput;
```

### Rule 2 — Avoid Unsafe innerHTML

```javascript
element.innerHTML = userInput;
```

This can introduce XSS vulnerabilities.

### Rule 3 — Validate External Data

Never assume API responses or user input have the expected structure.

### Rule 4 — Use Trusted Sanitization When HTML Is Required

If user-generated HTML must be displayed, use a reputable HTML sanitization solution with an appropriate security policy.

### Rule 5 — Avoid Inline Event Handler Strings

Prefer:

```javascript
button.addEventListener("click", handleClick);
```

instead of:

```html
<button onclick="handleClick()">Click</button>
```

This also helps separate application logic from markup.

---

# 🎓 PART 14 — AKTU EXAMINATION PREPARATION

# 53. Important 2-Mark Questions

1. Define DOM.
2. What is a DOM node?
3. What is a DOM tree?
4. What is the difference between HTML and DOM?
5. What is `getElementById()`?
6. What is `querySelector()`?
7. What is `querySelectorAll()`?
8. Define `textContent`.
9. What is `innerHTML`?
10. What is `innerText`?
11. What is `classList`?
12. What is `appendChild()`?
13. What is `removeChild()`?
14. What is DOM traversal?
15. What is HTMLCollection?
16. What is NodeList?
17. What is `DocumentFragment`?

# 54. Important 5-Mark Questions

1. Explain the DOM tree with a suitable diagram.
2. Explain different methods of selecting DOM elements.
3. Differentiate between `querySelector()` and `querySelectorAll()`.
4. Differentiate between `innerHTML`, `innerText` and `textContent`.
5. Explain DOM manipulation with examples.
6. Explain how to create and remove DOM elements.
7. Explain parent-child-sibling relationships.
8. Differentiate between HTMLCollection and NodeList.
9. Explain attribute manipulation.
10. Explain DOM traversal methods.

# 55. Important 10-Mark Questions

1. Explain the Document Object Model with a suitable diagram and example.
2. Explain different DOM selection methods with suitable JavaScript programs.
3. Explain how JavaScript dynamically creates, modifies and removes HTML elements.
4. Explain DOM traversal with suitable examples.
5. Explain different methods of modifying element content and attributes.
6. Develop a JavaScript program to dynamically create a student list.
7. Explain the difference between live and static DOM collections.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark DOM question:

1. Define DOM.
2. Explain the DOM tree.
3. Draw a suitable diagram.
4. Explain node types.
5. Explain element selection.
6. Explain content manipulation.
7. Explain element creation and deletion.
8. Write a complete program.
9. Show expected output.

---

# 💼 PART 15 — INTERVIEW PREPARATION

# 56. Important Interview Questions

### Q1. What is DOM?

DOM is a programming interface representing a document as a tree of objects.

### Q2. Is DOM part of JavaScript?

No. DOM is a browser web-platform API exposed to JavaScript.

### Q3. What is the difference between HTML and DOM?

HTML is markup, while DOM is the structured object representation of a document.

### Q4. What is the difference between querySelector and querySelectorAll?

`querySelector()` returns the first matching element. `querySelectorAll()` returns a static NodeList containing all matching elements.

### Q5. What is the difference between textContent and innerHTML?

`textContent` handles text, while `innerHTML` reads or parses HTML markup.

### Q6. Why is innerHTML potentially dangerous?

Inserting untrusted content into `innerHTML` can introduce cross-site scripting vulnerabilities.

### Q7. What is classList?

It is a DOM interface for managing an element's CSS classes.

### Q8. What is appendChild?

It inserts a node as the last child of another node.

### Q9. What is the difference between append and appendChild?

`append()` accepts multiple nodes and strings and returns undefined. `appendChild()` accepts one node and returns that node.

### Q10. What is DOM traversal?

Moving through the DOM tree to access related nodes or elements.

### Q11. What is a live HTMLCollection?

A collection that automatically reflects matching changes in the document.

### Q12. Is querySelectorAll live?

No. It returns a static NodeList.

### Q13. What is closest()?

It finds the nearest matching element by checking the element itself and then its ancestors.

### Q14. What is DocumentFragment?

A lightweight container for DOM nodes that can be used to prepare and insert groups of nodes.

### Q15. What is the difference between attributes and properties?

Attributes are associated with markup, while DOM properties represent object state and behaviour. Their relationship varies by element and property.

---

# 🧠 PART 16 — KNOWLEDGE CHECK

# 57. Predict the Output

Do not execute immediately.

Dry-run the code first.

## Challenge 1 — Element Selection

```html
<h1 id="title">Hello</h1>

<p class="message">One</p>

<p class="message">Two</p>
```

```javascript
const title = document.getElementById("title");

const firstMessage = document.querySelector(".message");

const allMessages = document.querySelectorAll(".message");

console.log(title.textContent);

console.log(firstMessage.textContent);

console.log(allMessages.length);
```

Predict all outputs.

## Challenge 2 — textContent vs innerHTML

```html
<div id="box"></div>
```

```javascript
const box = document.getElementById("box");

box.textContent = "<h1>Hello</h1>";

console.log(box.textContent);

console.log(box.children.length);
```

Questions:

1. Is an H1 element created?
2. What does `children.length` return?
3. Why?

## Challenge 3 — DOM Traversal

```html
<div id="container">

    <h1>Heading</h1>

    <p>Paragraph</p>

</div>
```

```javascript
const container = document.getElementById("container");

console.log(container.children.length);

console.log(container.firstElementChild.tagName);

console.log(container.lastElementChild.tagName);
```

Predict the outputs.

## Challenge 4 — Dynamic Creation

```javascript
const container = document.createElement("div");

const paragraph = document.createElement("p");

paragraph.textContent = "Hello";

container.appendChild(paragraph);

console.log(container.children.length);

console.log(container.textContent);
```

Explain why the container does not need to be attached to the document for these two values to be available.

## Challenge 5 — Live vs Static

```html
<div id="container">

    <p class="item">One</p>

</div>
```

```javascript
const container = document.getElementById("container");

const live = container.getElementsByClassName("item");

const staticList = container.querySelectorAll(".item");

const paragraph = document.createElement("p");

paragraph.className = "item";

container.appendChild(paragraph);

console.log(live.length);

console.log(staticList.length);
```

Predict both outputs and explain why they differ.

## Challenge 6 — Class Manipulation

```html
<h1 id="heading" class="active">Welcome</h1>
```

```javascript
const heading = document.getElementById("heading");

heading.classList.toggle("active");

console.log(heading.classList.contains("active"));
```

What is the output?

---

# 🔴 PART 17 — ENGINEERING CHALLENGE

# 58. Build a Student Management Dashboard

Now combine the concepts from this chapter.

### Project Structure

```text
student-dashboard/
│
├── index.html
├── style.css
└── script.js
```

### Requirement 1 — Student Data

Create an array:

```javascript
const students = [

    {
        id: 1,
        name: "Aman",
        branch: "CSE",
        marks: 90
    },

    {
        id: 2,
        name: "Rahul",
        branch: "IT",
        marks: 75
    },

    {
        id: 3,
        name: "Sneha",
        branch: "ECE",
        marks: 95
    }

];
```

### Requirement 2 — Dynamic Rendering

Display every student as a card.

Each card should contain:

- Student name.
- Branch.
- Marks.
- Result status.

### Requirement 3 — Conditional Styling

Students scoring 80 or above should receive a highlight class.

### Requirement 4 — Add Student

Create an input form that allows adding new students.

### Requirement 5 — Remove Student

Every card should have a remove button.

### Requirement 6 — DOM Traversal

Use suitable DOM traversal methods to identify and remove the corresponding card.

### Requirement 7 — Security

Use `textContent` for displaying user-provided text.

Avoid unsafe HTML insertion.

### Requirement 8 — Testing

Test:

- Empty student name.
- Invalid marks.
- Duplicate IDs.
- Multiple students.
- Removing a student.
- Adding students dynamically.

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Select and modify elements | DOM basics |
| 🟡 Intermediate | Create student cards | DOM creation |
| 🟠 Advanced | Add and remove records | DOM manipulation |
| 🔴 Engineering | Complete dashboard | Data and UI coordination |

---

# 🧪 PART 18 — TESTING STRATEGY

# 59. Test Your Dashboard

| Test Case | Expected Behaviour |
|---|---|
| Initial page load | Existing students displayed |
| Add valid student | New card appears |
| Add empty name | Validation prevents registration |
| Add invalid marks | Validation prevents registration |
| Remove student | Correct card disappears |
| High marks | Highlight class applied |
| Special characters in name | Displayed safely |
| Remove all students | Empty-state message displayed |
| Add another student | Dashboard updates |

### Important Engineering Principle

The application data and DOM should remain consistent.

If you remove a student from the DOM, also update the underlying data array.

Otherwise, a later re-render may bring the removed student back.

---

# 📚 PART 19 — CHAPTER COMPLETION CHECKLIST

# 60. Completion Checklist

- [ ] I understand DOM.
- [ ] I understand the DOM tree.
- [ ] I understand node types.
- [ ] I understand parent-child relationships.
- [ ] I understand siblings.
- [ ] I can use getElementById().
- [ ] I can use getElementsByClassName().
- [ ] I can use getElementsByTagName().
- [ ] I can use querySelector().
- [ ] I can use querySelectorAll().
- [ ] I understand textContent.
- [ ] I understand innerHTML.
- [ ] I understand innerText.
- [ ] I can modify CSS styles.
- [ ] I can manage CSS classes.
- [ ] I can modify HTML attributes.
- [ ] I can create elements.
- [ ] I can append elements.
- [ ] I can insert elements.
- [ ] I can remove elements.
- [ ] I can replace elements.
- [ ] I understand DOM traversal.
- [ ] I understand HTMLCollection.
- [ ] I understand NodeList.
- [ ] I understand live vs static collections.
- [ ] I understand DOM security basics.
- [ ] I completed practical labs.
- [ ] I attempted the knowledge check.
- [ ] I attempted the engineering challenge.

---

# 🚀 PART 20 — WHAT'S NEXT?

# CHAPTER 21 — EVENTS & EVENT HANDLING

We now know how to select and modify webpage elements.

But how does a webpage respond when a user:

- Clicks a button?
- Types in an input?
- Submits a form?
- Moves the mouse?
- Presses a keyboard key?
- Resizes the browser?

The answer is **Events**.

### Upcoming Topics

1. What are browser events?
2. Event listeners.
3. addEventListener().
4. Mouse events.
5. Keyboard events.
6. Input events.
7. Form events.
8. Event object.
9. Event bubbling.
10. Event capturing.
11. Event propagation.
12. Event delegation.
13. preventDefault().
14. stopPropagation().
15. Practical interactive applications.

### Internship Day 21

We will make webpages respond intelligently to user actions.

🔥 This is where DOM manipulation becomes a truly interactive frontend application.

---

# 💡 FINAL ENGINEERING ADVICE

Remember:

- HTML defines document structure.
- DOM represents the document as objects.
- JavaScript can read and modify the DOM.
- `querySelector()` selects the first matching element.
- `querySelectorAll()` returns a static NodeList.
- `textContent` is useful for plain text.
- `innerHTML` parses markup and requires security care.
- `classList` manages CSS classes.
- `createElement()` creates new elements.
- `append()` and `appendChild()` insert nodes.
- `remove()` removes an element.
- DOM traversal helps navigate relationships.
- HTMLCollection and NodeList have different behaviours.

**HTML gives a webpage its structure. CSS gives it appearance. JavaScript gives it dynamic behaviour. The DOM connects JavaScript with the webpage.** 🚀
