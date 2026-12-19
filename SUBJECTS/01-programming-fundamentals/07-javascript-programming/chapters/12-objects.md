# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🧩 CHAPTER 12 — Objects, Properties & Object Manipulation

> 🎯 **Internship Day 12:** Learning how to represent real-world entities, organize related data and manipulate objects using JavaScript.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand objects and their importance.
- Create objects using object literals.
- Understand properties and values.
- Access properties using dot notation.
- Access properties using bracket notation.
- Add, modify and delete properties.
- Understand property existence checks.
- Create nested objects.
- Understand object methods.
- Use the `this` keyword.
- Iterate through object properties.
- Understand object references.
- Copy and merge objects.
- Work with arrays of objects.
- Use built-in object methods.
- Build practical object-based applications.

💡 **Engineering objective:** Learn to model real-world entities using structured data instead of maintaining unrelated variables.

---

# 🧠 2. What Is an Object?

Imagine you're developing a student management application.

You need to store information about a student:

- Name.
- Age.
- Branch.
- Roll number.
- College.
- Email.

One approach is:

```javascript
let name = "Aman";

let age = 20;

let branch = "CSE";

let rollNumber = 101;

let college = "ABC University";
```

This works.

But all these variables represent one student.

It would be better to organize related information together.

That's where objects come in.

### 📖 Definition

An object is a collection of properties, where each property associates a key with a value.

In simple words:

🧠 An object stores related information using named properties.

### Example

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE",

    rollNumber: 101,

    college: "ABC University"

};

console.log(student);
```

Output:

```text
{
    name: 'Aman',
    age: 20,
    branch: 'CSE',
    rollNumber: 101,
    college: 'ABC University'
}
```

### Visual Understanding

```text
             student
                |
                v
       +------------------+
       | name: Aman       |
       | age: 20          |
       | branch: CSE      |
       | rollNumber: 101  |
       | college: ABC     |
       +------------------+
```

Each item inside an object is called a **Property**.

A property has:

- Key.
- Value.

Example:

```javascript
name: "Aman"
```

Here:

| Component | Value |
|---|---|
| Key | `name` |
| Value | `"Aman"` |
| Property | `name: "Aman"` |

---

# 🎯 3. Why Do We Need Objects?

Let's compare arrays and objects.

### Using an Array

```javascript
const student = ["Aman", 20, "CSE", 101];
```

Output:

```text
["Aman", 20, "CSE", 101]
```

But what does index `2` represent?

You must remember that index `2` contains the branch.

This becomes difficult when the dataset grows.

### Using an Object

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE",

    rollNumber: 101

};
```

Now:

```javascript
console.log(student.branch);
```

Output:

```text
CSE
```

The meaning is immediately clear.

### Arrays vs Objects

| Arrays | Objects |
|---|---|
| Store ordered collections | Store key-value properties |
| Access using indexes | Access using property keys |
| Example: `marks[0]` | Example: `student.name` |
| Useful for lists | Useful for representing entities |
| Numeric indexes are typical | Property keys are typically strings or symbols |

### Real-World Applications

Objects are used to represent:

- Students.
- Users.
- Products.
- Shopping carts.
- Smartphones.
- API responses.
- Configuration settings.
- Application state.
- Database records.

💡 In real software development, objects are everywhere.

---

# 🏗️ 4. Creating Objects

JavaScript provides several ways to create objects.

## 4.1 Object Literal

This is the most common approach.

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};
```

Syntax:

```javascript
const objectName = {

    key1: value1,

    key2: value2

};
```

Object literals are convenient for creating individual objects.

## 4.2 Empty Object

```javascript
const student = {};
```

We can add properties later.

```javascript
student.name = "Aman";

student.age = 20;

student.branch = "CSE";

console.log(student);
```

Output:

```text
{
    name: 'Aman',
    age: 20,
    branch: 'CSE'
}
```

## 4.3 Using Object Constructor

```javascript
const student = new Object();

student.name = "Aman";

student.age = 20;

console.log(student);
```

This creates an object using the built-in `Object` constructor.

For everyday object creation, object literals are generally preferred.

## 4.4 Using Object.create()

`Object.create()` creates an object with a specified prototype.

Example:

```javascript
const studentPrototype = {

    greet() {
        console.log("Hello Student");
    }

};

const student = Object.create(studentPrototype);

student.name = "Aman";

student.greet();
```

Output:

```text
Hello Student
```

We'll explore prototypes and inheritance more deeply in Chapter 17.

---

# 🔑 5. Object Properties

A property is a named piece of data associated with an object.

Example:

```javascript
const smartphone = {

    brand: "Xiaomi",

    model: "Redmi Note 14 Pro",

    ram: "8GB",

    storage: "128GB",

    price: 25000

};
```

Here:

- `brand` is a property.
- `model` is a property.
- `ram` is a property.
- `storage` is a property.
- `price` is a property.

### Different Data Types as Values

JavaScript objects can contain different value types.

```javascript
const user = {

    name: "Aman",

    age: 20,

    isStudent: true,

    email: "aman@example.com",

    marks: [85, 90, 95],

    address: {

        city: "Kanpur",

        state: "Uttar Pradesh"

    }

};
```

An object can contain:

- Strings.
- Numbers.
- Booleans.
- Arrays.
- Other objects.
- Functions.
- `null`.
- `undefined`.

This flexibility makes objects extremely useful.

---

# 📥 6. Accessing Object Properties

JavaScript provides two common ways to access object properties.

1. Dot notation.
2. Bracket notation.

## 6.1 Dot Notation

Syntax:

```javascript
objectName.propertyName
```

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

console.log(student.name);

console.log(student.age);

console.log(student.branch);
```

Output:

```text
Aman
20
CSE
```

Dot notation is simple and commonly used.

## 6.2 Bracket Notation

Syntax:

```javascript
objectName["propertyName"]
```

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

console.log(student["name"]);

console.log(student["age"]);
```

Output:

```text
Aman
20
```

### Dot vs Bracket Notation

| Dot Notation | Bracket Notation |
|---|---|
| `student.name` | `student["name"]` |
| Uses a property identifier | Uses an expression |
| Simple and readable | More flexible |
| Cannot directly use a variable as a dynamic key | Can use dynamic keys |

### Example: Dynamic Property Access

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

const key = "name";

console.log(student[key]);
```

Output:

```text
Aman
```

Why does this work?

Because `key` contains the string `"name"`.

JavaScript evaluates the expression inside the brackets.

Compare:

```javascript
console.log(student.key);
```

Output:

```text
undefined
```

This searches for a property literally named `key`.

It does not use the value stored in the variable.

💡 Remember: Dynamic property access requires bracket notation.

---

# ✏️ 7. Adding Properties

We can add new properties after creating an object.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20

};

student.branch = "CSE";

student.college = "ABC University";

console.log(student);
```

Output:

```text
{
    name: 'Aman',
    age: 20,
    branch: 'CSE',
    college: 'ABC University'
}
```

### Using Bracket Notation

```javascript
student["email"] = "aman@example.com";
```

Now the object contains an additional property.

### Dynamic Property Addition

```javascript
const key = "city";

student[key] = "Kanpur";

console.log(student.city);
```

Output:

```text
Kanpur
```

---

# 🔄 8. Modifying Properties

Existing properties can be updated.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

student.age = 21;

student.branch = "Information Technology";

console.log(student);
```

Output:

```text
{
    name: 'Aman',
    age: 21,
    branch: 'Information Technology'
}
```

### Important: const and Objects

Consider:

```javascript
const student = {

    name: "Aman",

    age: 20

};

student.age = 21;

console.log(student.age);
```

Output:

```text
21
```

This works.

Why?

`const` prevents reassignment of the variable binding, not mutation of the object.

But:

```javascript
student = {
    name: "Rahul"
};
```

This produces a `TypeError`.

💡 This is the same reference behaviour you learned with arrays in Chapter 11.

---

# 🗑️ 9. Deleting Properties

JavaScript provides the `delete` operator.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

delete student.age;

console.log(student);
```

Output:

```text
{
    name: 'Aman',
    branch: 'CSE'
}
```

The `age` property has been removed.

### Syntax

```javascript
delete objectName.propertyName;
```

Or:

```javascript
delete objectName["propertyName"];
```

### Checking After Deletion

```javascript
console.log(student.age);
```

Output:

```text
undefined
```

The property no longer exists.

⚠️ `delete` removes an object property. It does not delete the variable that references the object.

---

# 🔍 10. Checking Whether a Property Exists

Sometimes we need to check whether an object contains a particular property.

JavaScript provides multiple approaches.

## 10.1 The in Operator

```javascript
const student = {

    name: "Aman",

    age: 20

};

console.log("name" in student);

console.log("branch" in student);
```

Output:

```text
true
false
```

The `in` operator checks whether the property exists on the object or its prototype chain.

## 10.2 Object.hasOwn()

```javascript
console.log(Object.hasOwn(student, "name"));

console.log(Object.hasOwn(student, "branch"));
```

Output:

```text
true
false
```

`Object.hasOwn()` checks whether the object itself owns the property.

It does not count inherited properties.

## 10.3 Comparing with undefined

```javascript
console.log(student.name !== undefined);
```

This can work for simple cases, but it is not a reliable property-existence check if a property exists with the value `undefined`.

Example:

```javascript
const user = {

    name: undefined

};

console.log("name" in user);

console.log(user.name !== undefined);
```

Output:

```text
true
false
```

The property exists, even though its value is `undefined`.

💡 Engineering practice: Prefer `Object.hasOwn()` when checking whether an object directly owns a property.

---

# 📦 11. Nested Objects

An object can contain another object as a property value.

This is called a nested object.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    address: {

        city: "Kanpur",

        state: "Uttar Pradesh",

        country: "India"

    }

};
```

Here, `address` is itself an object.

### Accessing Nested Properties

```javascript
console.log(student.address.city);

console.log(student.address.state);

console.log(student.address.country);
```

Output:

```text
Kanpur
Uttar Pradesh
India
```

### Visual Understanding

```text
student
   |
   +---- name: Aman
   |
   +---- age: 20
   |
   +---- address
              |
              +---- city: Kanpur
              |
              +---- state: Uttar Pradesh
              |
              +---- country: India
```

### Modifying Nested Properties

```javascript
student.address.city = "Lucknow";

console.log(student.address.city);
```

Output:

```text
Lucknow
```

### Accessing Deeply Nested Properties

```javascript
const company = {

    name: "Tech Company",

    office: {

        location: {

            city: "Bengaluru",

            country: "India"

        }

    }

};

console.log(company.office.location.city);
```

Output:

```text
Bengaluru
```

### Optional Chaining

What happens if an intermediate property does not exist?

```javascript
console.log(company.employee.address.city);
```

This produces a `TypeError` because `employee` is undefined.

We can use optional chaining:

```javascript
console.log(company.employee?.address?.city);
```

Output:

```text
undefined
```

Optional chaining stops property access when the value before `?.` is `null` or `undefined`.

It is particularly useful when working with API responses where some fields may be missing.

---

# ⚙️ 12. Object Methods

An object can contain functions as properties.

A function stored in an object is commonly called a **Method**.

Example:

```javascript
const student = {

    name: "Aman",

    greet: function () {

        console.log("Hello Student");

    }

};

student.greet();
```

Output:

```text
Hello Student
```

Here:

- `name` is a data property.
- `greet` is a method.

### Modern Method Syntax

JavaScript allows a shorter method syntax.

```javascript
const student = {

    name: "Aman",

    greet() {

        console.log("Hello Student");

    }

};

student.greet();
```

Output:

```text
Hello Student
```

### Method with Parameters

```javascript
const calculator = {

    add(a, b) {

        return a + b;

    },

    multiply(a, b) {

        return a * b;

    }

};

console.log(calculator.add(10, 20));

console.log(calculator.multiply(5, 4));
```

Output:

```text
30
20
```

### Why Use Methods?

Methods allow an object to group related behaviour with its data.

Example:

A smartphone object may contain:

- Brand.
- Model.
- Storage.
- `makeCall()`.
- `takePhoto()`.
- `restart()`.

This makes objects useful for representing real-world entities.

---

# 🎯 13. The this Keyword

One of the most important concepts in JavaScript objects is `this`.

Consider:

```javascript
const student = {

    name: "Aman",

    greet() {

        console.log("Hello", this.name);

    }

};

student.greet();
```

Output:

```text
Hello Aman
```

What does `this` mean?

In this method call:

```javascript
student.greet();
```

`this` refers to the object used as the method receiver: `student`.

Therefore:

```javascript
this.name
```

accesses:

```javascript
student.name
```

### Another Example

```javascript
const smartphone = {

    brand: "Xiaomi",

    model: "Redmi Note 14 Pro",

    displayDetails() {

        console.log(this.brand);

        console.log(this.model);

    }

};

smartphone.displayDetails();
```

Output:

```text
Xiaomi
Redmi Note 14 Pro
```

### Important: this Depends on How a Function Is Called

Consider:

```javascript
const user = {

    name: "Aman",

    greet() {

        console.log(this.name);

    }

};

user.greet();
```

Here, `this` refers to `user`.

But if we extract the method:

```javascript
const greetFunction = user.greet;

greetFunction();
```

The receiver is no longer `user`.

In a strict-mode function call, `this` is `undefined`.

Therefore, accessing `this.name` throws a `TypeError`.

### Arrow Functions and this

Arrow functions do not create their own `this`.

They inherit `this` from their surrounding lexical environment.

This is why using an arrow function as an object method can produce unexpected behaviour.

Avoid:

```javascript
const student = {

    name: "Aman",

    greet: () => {

        console.log(this.name);

    }

};

student.greet();
```

For ordinary object methods, prefer method syntax:

```javascript
const student = {

    name: "Aman",

    greet() {

        console.log(this.name);

    }

};
```

💡 We'll study `this`, prototypes and object-oriented programming more deeply in later chapters.

---

# 🔁 14. Iterating Through Object Properties

Sometimes we need to process every property of an object.

JavaScript provides several useful methods.

## 14.1 for...in Loop

The `for...in` loop iterates over enumerable string-keyed properties, including inherited enumerable properties.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

for (const key in student) {

    console.log(key);

}
```

Output:

```text
name
age
branch
```

### Accessing Values

```javascript
for (const key in student) {

    console.log(key, student[key]);

}
```

Output:

```text
name Aman
age 20
branch CSE
```

Notice that we use:

```javascript
student[key]
```

because `key` is a variable.

### Avoiding Inherited Properties

If you only want the object's own properties:

```javascript
for (const key in student) {

    if (Object.hasOwn(student, key)) {

        console.log(key, student[key]);

    }

}
```

## 14.2 Object.keys()

Returns an array of an object's own enumerable string-keyed property names.

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

console.log(Object.keys(student));
```

Output:

```text
["name", "age", "branch"]
```

## 14.3 Object.values()

Returns an array of property values.

```javascript
console.log(Object.values(student));
```

Output:

```text
["Aman", 20, "CSE"]
```

## 14.4 Object.entries()

Returns an array containing key-value pairs.

```javascript
console.log(Object.entries(student));
```

Output:

```text
[
    ["name", "Aman"],
    ["age", 20],
    ["branch", "CSE"]
]
```

### Comparison

| Method | Returns |
|---|---|
| `Object.keys()` | Property names |
| `Object.values()` | Property values |
| `Object.entries()` | Key-value pairs |

### Practical Example

```javascript
const product = {

    name: "Laptop",

    price: 50000,

    brand: "Lenovo"

};

for (const [key, value] of Object.entries(product)) {

    console.log(key, ":", value);

}
```

Output:

```text
name : Laptop
price : 50000
brand : Lenovo
```

---

# 🧬 15. Object References

This concept is closely related to arrays.

Consider:

```javascript
const student1 = {

    name: "Aman",

    age: 20

};

const student2 = student1;

student2.age = 21;

console.log(student1.age);

console.log(student2.age);
```

Output:

```text
21
21
```

Why did both values change?

Because `student1` and `student2` reference the same object.

### Visual Understanding

```text
student1 --------+
                 |
                 v
          +-------------+
          | name: Aman  |
          | age: 21     |
          +-------------+
                 ^
                 |
student2 --------+
```

### Important

Objects are reference types.

Assigning an object to another variable copies the reference, not the object itself.

---

# 📋 16. Copying Objects

Sometimes we need a separate object.

JavaScript provides several ways to create copies.

## 16.1 Object.assign()

Syntax:

```javascript
Object.assign(target, source);
```

Example:

```javascript
const student1 = {

    name: "Aman",

    age: 20

};

const student2 = Object.assign({}, student1);

student2.age = 21;

console.log(student1.age);

console.log(student2.age);
```

Output:

```text
20
21
```

The top-level properties are copied into a new object.

## 16.2 Spread Operator

A common modern approach:

```javascript
const student1 = {

    name: "Aman",

    age: 20

};

const student2 = { ...student1 };

student2.age = 21;

console.log(student1.age);

console.log(student2.age);
```

Output:

```text
20
21
```

### Important: Shallow Copy

Both `Object.assign()` and object spread create shallow copies.

Consider:

```javascript
const student1 = {

    name: "Aman",

    address: {

        city: "Kanpur"

    }

};

const student2 = { ...student1 };

student2.address.city = "Lucknow";

console.log(student1.address.city);
```

Output:

```text
Lucknow
```

Why?

The nested `address` object is still shared.

### Deep Copy Introduction

For structured-cloneable data, JavaScript provides:

```javascript
const student2 = structuredClone(student1);
```

This creates a deep copy of supported data structures.

However, `structuredClone()` does not clone every possible JavaScript value. For example, functions and certain other values are not supported.

We'll study object copying and spread operations further in Chapter 14.

---

# 🔗 17. Merging Objects

Sometimes we need to combine multiple objects.

Example:

```javascript
const personal = {

    name: "Aman",

    age: 20

};

const academic = {

    branch: "CSE",

    semester: 3

};

const student = {

    ...personal,

    ...academic

};

console.log(student);
```

Output:

```text
{
    name: 'Aman',
    age: 20,
    branch: 'CSE',
    semester: 3
}
```

### What Happens with Duplicate Keys?

```javascript
const first = {

    name: "Aman",

    age: 20

};

const second = {

    name: "Rahul",

    branch: "CSE"

};

const result = {

    ...first,

    ...second

};

console.log(result);
```

Output:

```text
{
    name: 'Rahul',
    age: 20,
    branch: 'CSE'
}
```

The later spread overwrites earlier properties with the same key.

💡 Property order matters when merging objects.

---

# 📚 18. Arrays of Objects

This is one of the most important patterns in practical JavaScript development.

Suppose we need to store multiple students.

We could create:

```javascript
const student1 = {

    name: "Aman",

    marks: 85

};

const student2 = {

    name: "Rahul",

    marks: 72

};

const student3 = {

    name: "Sneha",

    marks: 95

};
```

But managing many separate variables is difficult.

Instead, use an array of objects.

```javascript
const students = [

    {

        name: "Aman",

        marks: 85

    },

    {

        name: "Rahul",

        marks: 72

    },

    {

        name: "Sneha",

        marks: 95

    }

];
```

### Accessing Elements

```javascript
console.log(students[0].name);

console.log(students[1].marks);

console.log(students[2].name);
```

Output:

```text
Aman
72
Sneha
```

### Iterating Through Students

```javascript
for (const student of students) {

    console.log(student.name, student.marks);

}
```

Output:

```text
Aman 85
Rahul 72
Sneha 95
```

### Modifying Student Data

```javascript
students[0].marks = 90;

console.log(students[0]);
```

Output:

```text
{ name: 'Aman', marks: 90 }
```

### Adding a Student

```javascript
students.push({

    name: "Priya",

    marks: 88

});
```

### Searching for a Student

```javascript
const student = students.find(student => student.name === "Sneha");

console.log(student);
```

`find()` returns the first matching element or `undefined` if no element matches.

We'll explore `find()`, `filter()` and other array methods in Chapter 15.

---

# 🧰 19. Useful Built-in Object Methods

JavaScript provides built-in methods for working with objects.

## Object.keys()

```javascript
const user = {

    name: "Aman",

    age: 20

};

console.log(Object.keys(user));
```

Returns:

```text
["name", "age"]
```

## Object.values()

```javascript
console.log(Object.values(user));
```

Returns:

```text
["Aman", 20]
```

## Object.entries()

```javascript
console.log(Object.entries(user));
```

Returns key-value pairs.

## Object.hasOwn()

```javascript
console.log(Object.hasOwn(user, "name"));
```

Returns:

```text
true
```

## Object.freeze()

Prevents extensions and makes existing own properties non-writable and non-configurable.

Example:

```javascript
const user = {

    name: "Aman",

    age: 20

};

Object.freeze(user);

user.age = 21;

console.log(user.age);
```

The value remains:

```text
20
```

In strict mode, attempting to modify a frozen property throws a `TypeError`.

### Important: Object.freeze() Is Shallow

```javascript
const user = {

    name: "Aman",

    address: {

        city: "Kanpur"

    }

};

Object.freeze(user);

user.address.city = "Lucknow";

console.log(user.address.city);
```

Output:

```text
Lucknow
```

The nested object was not frozen.

## Object.seal()

Prevents adding or deleting properties, but existing writable properties can still be modified.

```javascript
const user = {

    name: "Aman",

    age: 20

};

Object.seal(user);

user.age = 21;

console.log(user.age);
```

Output:

```text
21
```

Adding or deleting properties is not permitted.

### freeze() vs seal()

| Feature | Object.freeze() | Object.seal() |
|---|---|---|
| Add properties | No | No |
| Delete properties | No | No |
| Modify existing writable properties | No | Yes |
| Prevent extensions | Yes | Yes |
| Deep protection | No | No |

---

# 🧪 20. Practical Lab 01 — Student Profile

Let's create a student profile.

```javascript
"use strict";

const student = {

    name: "Aman",

    age: 20,

    branch: "CSE",

    semester: 3,

    college: "ABC University",

    displayProfile() {

        console.log("===== STUDENT PROFILE =====");

        console.log("Name:", this.name);

        console.log("Age:", this.age);

        console.log("Branch:", this.branch);

        console.log("Semester:", this.semester);

        console.log("College:", this.college);

    }

};

student.displayProfile();
```

Expected output:

```text
===== STUDENT PROFILE =====
Name: Aman
Age: 20
Branch: CSE
Semester: 3
College: ABC University
```

### Concepts Practised

- Object creation.
- Properties.
- Methods.
- `this`.
- Property access.

---

# 🧪 21. Practical Lab 02 — Product Management

Let's create a product object.

```javascript
"use strict";

const product = {

    name: "Laptop",

    brand: "Lenovo",

    price: 50000,

    stock: 10,

    displayProduct() {

        console.log("Product:", this.name);

        console.log("Brand:", this.brand);

        console.log("Price:", this.price);

        console.log("Available Stock:", this.stock);

    },

    updatePrice(newPrice) {

        if (!Number.isFinite(newPrice) || newPrice < 0) {

            return false;

        }

        this.price = newPrice;

        return true;

    },

    sell(quantity) {

        if (
            !Number.isInteger(quantity) ||
            quantity <= 0 ||
            quantity > this.stock
        ) {

            return false;

        }

        this.stock -= quantity;

        return true;

    }

};

product.displayProduct();

console.log(product.updatePrice(45000));

console.log(product.sell(2));

product.displayProduct();
```

### Expected Behaviour

Initially:

```text
Product: Laptop
Brand: Lenovo
Price: 50000
Available Stock: 10
```

After updating and selling:

```text
true
true
Product: Laptop
Brand: Lenovo
Price: 45000
Available Stock: 8
```

### Engineering Concepts

- Data encapsulation through methods.
- Input validation.
- State modification.
- Boolean return values.
- Object behaviour.

---

# 🧪 22. Practical Lab 03 — Array of Student Objects

Let's build a student record processor.

```javascript
"use strict";

const students = [

    {
        name: "Aman",
        marks: 85
    },

    {
        name: "Rahul",
        marks: 72
    },

    {
        name: "Sneha",
        marks: 95
    },

    {
        name: "Priya",
        marks: 38
    }

];

function displayStudents(students) {

    for (const student of students) {

        console.log(student.name, student.marks);

    }

}

function findTopper(students) {

    if (students.length === 0) {

        return null;

    }

    let topper = students[0];

    for (const student of students) {

        if (student.marks > topper.marks) {

            topper = student;

        }

    }

    return topper;

}

function countPassedStudents(students) {

    let count = 0;

    for (const student of students) {

        if (student.marks >= 40) {

            count++;

        }

    }

    return count;

}

displayStudents(students);

console.log("Topper:", findTopper(students));

console.log("Passed:", countPassedStudents(students));
```

Expected results:

```text
Aman 85
Rahul 72
Sneha 95
Priya 38

Topper: { name: 'Sneha', marks: 95 }

Passed: 3
```

This is a realistic data-processing pattern.

---

# 🐛 23. Common Object Mistakes and Debugging

## Mistake 1: Using the Wrong Property Name

```javascript
const student = {

    name: "Aman"

};

console.log(student.Name);
```

Output:

```text
undefined
```

JavaScript property names are case-sensitive.

`name` and `Name` are different properties.

## Mistake 2: Confusing Dot and Bracket Notation

```javascript
const student = {

    name: "Aman"

};

const key = "name";

console.log(student.key);

console.log(student[key]);
```

Output:

```text
undefined
Aman
```

The first accesses the literal property `key`.

The second accesses the property specified by the variable.

## Mistake 3: Accessing a Missing Nested Property

```javascript
const user = {};

console.log(user.address.city);
```

This produces a `TypeError`.

Safer:

```javascript
console.log(user.address?.city);
```

## Mistake 4: Accidentally Sharing an Object Reference

```javascript
const a = {

    age: 20

};

const b = a;

b.age = 25;

console.log(a.age);
```

Output:

```text
25
```

Both variables reference the same object.

## Mistake 5: Assuming Spread Creates a Deep Copy

```javascript
const a = {

    address: {

        city: "Kanpur"

    }

};

const b = { ...a };

b.address.city = "Lucknow";

console.log(a.address.city);
```

Output:

```text
Lucknow
```

Nested objects are shared.

## Mistake 6: Using Arrow Functions as Ordinary Object Methods

```javascript
const user = {

    name: "Aman",

    greet: () => {

        console.log(this.name);

    }

};
```

An arrow function does not receive its own `this`.

Prefer:

```javascript
const user = {

    name: "Aman",

    greet() {

        console.log(this.name);

    }

};
```

---

# 🏢 24. Hypothetical Industry Reality Check

## Scenario: Building a Product Inventory Module

Imagine you're working on an e-commerce application.

The backend provides product information.

The frontend must display:

- Product name.
- Brand.
- Price.
- Available stock.
- Product category.

### 🚨 Problem

The developer stores information in unrelated variables:

```javascript
let productName = "Laptop";

let productBrand = "Lenovo";

let productPrice = 50000;

let productStock = 10;
```

As the application grows, handling multiple products becomes difficult.

### 🔍 Root Cause

Related information is not organized into structured entities.

### 🛠️ Improved Implementation

```javascript
const inventory = [

    {
        id: 101,
        name: "Laptop",
        brand: "Lenovo",
        price: 50000,
        stock: 10
    },

    {
        id: 102,
        name: "Mouse",
        brand: "Logitech",
        price: 800,
        stock: 50
    },

    {
        id: 103,
        name: "Keyboard",
        brand: "Redragon",
        price: 1500,
        stock: 20
    }

];

function findProductById(products, id) {

    for (const product of products) {

        if (product.id === id) {

            return product;

        }

    }

    return null;

}

function calculateInventoryValue(products) {

    let total = 0;

    for (const product of products) {

        total += product.price * product.stock;

    }

    return total;

}

console.log(findProductById(inventory, 102));

console.log(calculateInventoryValue(inventory));
```

### Testing

| Test | Expected Result |
|---|---|
| Search ID 101 | Laptop |
| Search ID 102 | Mouse |
| Search ID 999 | `null` |
| Calculate inventory value | 83000 |

### Engineering Improvements

A production implementation should:

1. Validate incoming product data.
2. Enforce unique product IDs.
3. Separate data storage from business logic.
4. Handle missing properties.
5. Avoid accidental shared-state modification.
6. Write unit tests.
7. Use a backend database for persistent inventory.

### Career Connection

Object modelling is fundamental in:

- Backend API development.
- Frontend application architecture.
- Android application development.
- Database integration.
- Software engineering.
- Open-source libraries.

**This is a hypothetical engineering scenario.**

---

# 📈 25. Object Performance and Time Complexity

Some object operations have different performance characteristics.

| Operation | Typical Complexity |
|---|---|
| Access property by key | O(1) average |
| Add property | O(1) average |
| Update property | O(1) average |
| Delete property | O(1) average |
| Search through all properties | O(n) |
| Object.keys() | O(n) |
| Object.values() | O(n) |
| Object.entries() | O(n) |

These are typical average-case descriptions, not strict guarantees for every JavaScript engine or object structure.

### Example

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

console.log(student.name);
```

Direct property access is typically efficient.

But:

```javascript
for (const key of Object.keys(student)) {

    console.log(key);

}
```

requires processing the object's properties.

---

# 🎓 26. AKTU Examination Preparation

## 2-Mark Questions

1. Define an object in JavaScript.
2. What is a property?
3. What is an object method?
4. Define dot notation.
5. What is bracket notation?
6. What is the `this` keyword?
7. What is a nested object?
8. What is object iteration?
9. What is Object.keys()?
10. What is the difference between an object and an array?

## 5-Mark Questions

1. Explain object creation with suitable examples.
2. Explain accessing and modifying object properties.
3. Differentiate between dot notation and bracket notation.
4. Explain nested objects.
5. Explain object methods with examples.
6. Explain the `this` keyword.
7. Explain Object.keys(), Object.values() and Object.entries().
8. Explain object copying and references.
9. Explain arrays of objects.
10. Differentiate between Object.freeze() and Object.seal().

## 10-Mark Questions

1. Explain JavaScript objects, their creation, properties and manipulation with suitable examples.
2. Explain different methods of accessing and modifying object properties.
3. Explain object methods and the `this` keyword with suitable programs.
4. Explain nested objects and arrays of objects.
5. Explain object iteration using `for...in`, Object.keys(), Object.values() and Object.entries().
6. Explain object references, shallow copying and object merging.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark object question:

1. Write the definition.
2. Explain object structure.
3. Show object literal syntax.
4. Explain properties and methods.
5. Demonstrate property access.
6. Explain modification and deletion.
7. Write a complete example.
8. Show output.

---

# 💼 27. Interview Preparation

### Q1. What is an object in JavaScript?

An object is a collection of properties represented as key-value associations.

### Q2. What is the difference between an array and an object?

Arrays represent ordered collections accessed through indexes. Objects represent properties accessed through keys.

### Q3. What is the difference between dot notation and bracket notation?

Dot notation accesses a statically written property name. Bracket notation evaluates an expression to determine the property key.

### Q4. What is a method?

A function stored as an object property is commonly called a method.

### Q5. What does `this` refer to?

Its value depends on the function's calling context. In a normal method call such as `student.greet()`, `this` refers to the object used as the receiver.

### Q6. What is optional chaining?

Optional chaining (`?.`) safely accesses nested properties without throwing an error when an intermediate value is `null` or `undefined`.

### Q7. What is the difference between Object.keys() and Object.values()?

`Object.keys()` returns property names, while `Object.values()` returns property values.

### Q8. What is object destructuring?

It is a syntax for extracting properties into variables. We will study it in Chapter 14.

### Q9. What is the difference between Object.assign() and object spread?

Both can create shallow copies or merge enumerable own properties. Object spread uses literal syntax, while `Object.assign()` copies properties into a target object.

### Q10. What is a shallow copy?

A shallow copy creates a new outer object while retaining references to nested objects.

### Q11. Can an object contain another object?

Yes. This is called a nested object.

### Q12. What is the difference between Object.freeze() and Object.seal()?

`Object.freeze()` prevents changes to existing own properties and prevents adding or deleting properties. `Object.seal()` prevents adding or deleting properties but permits modifying existing writable properties.

---

# 🧠 28. Knowledge Check — Your Turn!

Don't execute the code immediately.

Predict the output and explain your reasoning.

## Challenge 1 — Property Access

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

console.log(student.name);

console.log(student["age"]);
```

Predict both outputs.

## Challenge 2 — Dynamic Property Access

```javascript
const student = {

    name: "Aman",

    age: 20

};

const key = "name";

console.log(student.key);

console.log(student[key]);
```

Why are the results different?

## Challenge 3 — Modification

```javascript
const user = {

    name: "Aman",

    age: 20

};

user.age = 21;

user.city = "Kanpur";

delete user.name;

console.log(user);
```

What properties remain?

## Challenge 4 — Nested Objects

```javascript
const user = {

    name: "Aman",

    address: {

        city: "Kanpur",

        state: "UP"

    }

};

console.log(user.address.city);
```

Explain the property-access chain.

## Challenge 5 — Object References

```javascript
const first = {

    age: 20

};

const second = first;

second.age = 25;

console.log(first.age);

console.log(second.age);
```

Why do both outputs match?

## Challenge 6 — Object Copying

```javascript
const first = {

    name: "Aman",

    age: 20

};

const second = { ...first };

second.age = 30;

console.log(first.age);

console.log(second.age);
```

Why are these outputs different?

## Challenge 7 — this Keyword

```javascript
const student = {

    name: "Aman",

    greet() {

        console.log("Hello", this.name);

    }

};

student.greet();
```

What does `this` refer to?

## Challenge 8 — Object Iteration

```javascript
const product = {

    name: "Laptop",

    price: 50000,

    stock: 10

};

for (const key of Object.keys(product)) {

    console.log(key);

}
```

Predict the output.

---

# 🔴 29. Engineering Challenge — Build a Student Management Module

Build a complete student management module using objects and arrays.

### Dataset

```javascript
const students = [

    {
        id: 101,
        name: "Aman",
        branch: "CSE",
        marks: [85, 90, 95]
    },

    {
        id: 102,
        name: "Rahul",
        branch: "IT",
        marks: [70, 75, 80]
    },

    {
        id: 103,
        name: "Sneha",
        branch: "CSE",
        marks: [95, 92, 98]
    }

];
```

### Requirements

Create these functions:

**1. `displayStudents(students)`**

Display all student details.

**2. `findStudentById(students, id)`**

Find a student using their ID.

**3. `calculateAverage(student)`**

Calculate the average of a student's marks.

**4. `findTopper(students)`**

Return the student with the highest average.

**5. `updateStudentBranch(students, id, newBranch)`**

Update the branch of a student.

**6. `addStudent(students, student)`**

Add a new student.

**7. `deleteStudent(students, id)`**

Remove a student using their ID.

### Additional Requirements

- Use objects.
- Use arrays.
- Use functions.
- Use loops.
- Validate IDs.
- Handle missing students.
- Handle empty marks.
- Avoid unnecessary data duplication.

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Create and display a student object | Object fundamentals |
| 🟡 Intermediate | Search and update student details | Property manipulation |
| 🔴 Advanced | Calculate averages and find topper | Object-array processing |
| 🏢 Engineering | Complete management module | Modular design and validation |

---

# ✅ 30. Chapter Completion Checklist

- [ ] I understand JavaScript objects.
- [ ] I can create objects using literals.
- [ ] I understand properties and values.
- [ ] I can access properties using dot notation.
- [ ] I can access properties using bracket notation.
- [ ] I can add properties.
- [ ] I can modify properties.
- [ ] I can delete properties.
- [ ] I can check whether properties exist.
- [ ] I understand nested objects.
- [ ] I understand object methods.
- [ ] I understand the `this` keyword.
- [ ] I can iterate through objects.
- [ ] I understand Object.keys().
- [ ] I understand Object.values().
- [ ] I understand Object.entries().
- [ ] I understand object references.
- [ ] I can create shallow copies.
- [ ] I understand object merging.
- [ ] I can work with arrays of objects.
- [ ] I understand Object.freeze() and Object.seal().
- [ ] I completed the practical labs.
- [ ] I attempted the knowledge check.

---

# 🚀 31. What's Next?

## CHAPTER 13 — Strings, Numbers, Math & Date

Objects and arrays help us organize data.

But applications also need to process different types of values.

For example:

- Format user names.
- Validate email addresses.
- Calculate prices.
- Perform mathematical operations.
- Generate dates.
- Format timestamps.

### Upcoming Topics

- String fundamentals.
- String properties and methods.
- String searching.
- String extraction.
- String replacement.
- Template literals.
- Number handling.
- Number conversion.
- Floating-point precision.
- Math object.
- Date object.
- Date creation and manipulation.
- Practical formatting tasks.

🔥 **Internship Day 13:** Learning to process text, numerical values and dates in real applications.

---

> 💡 **Final Engineering Advice**
>
> Arrays help organize collections.
>
> Objects help represent entities.
>
> Functions define behaviour.
>
> Combining all three allows you to build the foundation of real software applications.
>
> Don't just memorize object syntax. Learn to model real-world data correctly. 🚀
