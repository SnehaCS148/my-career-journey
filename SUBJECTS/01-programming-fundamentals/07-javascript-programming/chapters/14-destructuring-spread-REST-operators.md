# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🧩 CHAPTER 14 — DESTRUCTURING, SPREAD & REST OPERATORS

> 🎯 **Internship Day 14:** Mastering modern JavaScript syntax for extracting, copying, merging and handling data efficiently.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand destructuring and why it is useful.
- Extract values from arrays.
- Extract properties from objects.
- Rename variables during destructuring.
- Use default values.
- Understand nested destructuring.
- Skip array elements.
- Use the rest pattern.
- Understand the spread operator.
- Copy arrays and objects.
- Merge arrays and objects.
- Understand shallow copying.
- Pass array elements as function arguments.
- Use rest parameters in functions.
- Understand the difference between spread and rest.
- Apply these features in practical applications.

💡 **Engineering objective:** Learn how modern JavaScript handles structured data without writing repetitive code.

---

# 🧠 PART 1 — UNDERSTANDING THE PROBLEM

# 2. Why Do We Need Destructuring?

Imagine you're developing a student management application.

You have this object:

```javascript
const student = {
    name: "Aman",
    age: 20,
    branch: "CSE",
    semester: 3
};
```

Suppose you want to access the student's name, age and branch.

You could write:

```javascript
const name = student.name;

const age = student.age;

const branch = student.branch;

console.log(name);
console.log(age);
console.log(branch);
```

Output:

```text
Aman
20
CSE
```

This works perfectly.

But imagine working with objects containing dozens of properties.

Repeatedly writing `student.propertyName` becomes unnecessarily verbose.

### 💡 Better Approach

JavaScript provides a feature called **Destructuring**.

```javascript
const {
    name,
    age,
    branch
} = student;

console.log(name);
console.log(age);
console.log(branch);
```

Output:

```text
Aman
20
CSE
```

Much cleaner! 😎

---

# 3. What Is Destructuring?

### 📖 Definition

Destructuring is a JavaScript syntax that allows us to extract values from arrays or properties from objects and assign them to variables.

In simple words:

🧠 Destructuring means taking data out of an array or object and storing it in separate variables.

JavaScript supports two major forms:

1. Array destructuring.
2. Object destructuring.

---

# 🔢 PART 2 — ARRAY DESTRUCTURING

# 4. Array Destructuring

Consider this array:

```javascript
const numbers = [10, 20, 30];
```

Normally, accessing individual elements requires indexes.

```javascript
const first = numbers[0];

const second = numbers[1];

const third = numbers[2];
```

With destructuring:

```javascript
const [first, second, third] = numbers;

console.log(first);
console.log(second);
console.log(third);
```

Output:

```text
10
20
30
```

### 🧠 How Does It Work?

JavaScript matches variables with array positions.

```text
Array:

Index:       0      1      2
           ┌────┬────┬────┐
           │ 10 │ 20 │ 30 │
           └────┴────┴────┘

Variables:

           ┌─────┬──────┬─────┐
           │ 10  │  20  │ 30  │
           └─────┴──────┴─────┘
             ↓      ↓     ↓
           first second third
```

The position determines which value gets assigned.

⚠️ Unlike object destructuring, array destructuring depends on position, not property names.

---

# 5. Skipping Array Elements

Suppose you only need the first and third elements.

You can skip the second element using an empty position.

```javascript
const numbers = [10, 20, 30];

const [first, , third] = numbers;

console.log(first);

console.log(third);
```

Output:

```text
10
30
```

### Understanding the Syntax

```javascript
const [first, , third] = numbers;
```

- First position → assigned to `first`.
- Second position → skipped.
- Third position → assigned to `third`.

💡 Empty commas allow us to skip unwanted positions.

---

# 6. Default Values in Array Destructuring

What happens when the array contains fewer elements than the number of variables?

Example:

```javascript
const numbers = [10, 20];

const [a, b, c] = numbers;

console.log(a);
console.log(b);
console.log(c);
```

Output:

```text
10
20
undefined
```

Why?

There is no third element.

JavaScript assigns `undefined`.

### Providing Default Values

```javascript
const numbers = [10, 20];

const [a, b, c = 100] = numbers;

console.log(a);
console.log(b);
console.log(c);
```

Output:

```text
10
20
100
```

The default value is used when the corresponding element is `undefined`.

### Important

If an array explicitly contains `undefined`, the default is also used.

```javascript
const values = [10, undefined];

const [a, b = 50] = values;

console.log(a);
console.log(b);
```

Output:

```text
10
50
```

But `null` does not trigger the default:

```javascript
const values = [10, null];

const [a, b = 50] = values;

console.log(b);
```

Output:

```text
null
```

---

# 7. Nested Array Destructuring

An array can contain other arrays.

Example:

```javascript
const numbers = [10, [20, 30]];
```

Suppose you want all three numbers separately.

```javascript
const [a, [b, c]] = numbers;

console.log(a);
console.log(b);
console.log(c);
```

Output:

```text
10
20
30
```

### Visual Understanding

```text
numbers
   |
   ├── 10
   |
   └── [20, 30]
          |
          ├── 20
          |
          └── 30
```

The destructuring pattern follows the nested structure.

### Practical Example

```javascript
const studentMarks = [
    "Aman",
    [85, 90, 95]
];

const [name, [maths, science, computer]] = studentMarks;

console.log(name);

console.log(maths);

console.log(science);

console.log(computer);
```

Output:

```text
Aman
85
90
95
```

---

# 8. Swapping Variables Using Destructuring

Normally, swapping two variables requires a temporary variable.

```javascript
let a = 10;

let b = 20;

let temp = a;

a = b;

b = temp;

console.log(a, b);
```

Output:

```text
20 10
```

JavaScript provides a shorter approach.

```javascript
let a = 10;

let b = 20;

[a, b] = [b, a];

console.log(a, b);
```

Output:

```text
20 10
```

### 🧠 How Does It Work?

The right side creates an array containing the values in reversed order.

```javascript
[b, a]
```

Conceptually:

```text
Original:
a = 10
b = 20

Right side:
[20, 10]

Assignment:
a = 20
b = 10
```

🔥 This is a common JavaScript interview question.

---

# 🧱 PART 3 — OBJECT DESTRUCTURING

# 9. Object Destructuring

Consider:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE",

    semester: 3

};
```

Without destructuring:

```javascript
const name = student.name;

const age = student.age;

const branch = student.branch;
```

With object destructuring:

```javascript
const {
    name,
    age,
    branch
} = student;

console.log(name);

console.log(age);

console.log(branch);
```

Output:

```text
Aman
20
CSE
```

### 🧠 Important Difference

Array destructuring uses positions.

Object destructuring uses property names.

```javascript
const [a, b] = [10, 20];
```

```javascript
const {name, age} = student;
```

The property names determine which values are extracted.

---

# 10. Renaming Variables During Object Destructuring

Suppose the object contains:

```javascript
const student = {
    name: "Aman",
    age: 20
};
```

But you want to store `name` in a variable called `studentName`.

You can use renaming syntax.

```javascript
const {
    name: studentName,
    age: studentAge
} = student;

console.log(studentName);

console.log(studentAge);
```

Output:

```text
Aman
20
```

### Syntax

```javascript
const {
    originalProperty: newVariableName
} = object;
```

### Important

The syntax does not rename the original object property.

It only gives the extracted value a different variable name.

```javascript
console.log(student.name);
```

Output:

```text
Aman
```

The original property remains `name`.

---

# 11. Default Values in Object Destructuring

Consider:

```javascript
const student = {
    name: "Aman"
};
```

You want to extract `name`, `age` and `branch`.

```javascript
const {
    name,
    age = 20,
    branch = "CSE"
} = student;

console.log(name);

console.log(age);

console.log(branch);
```

Output:

```text
Aman
20
CSE
```

Missing properties produce `undefined`, so the defaults are used.

### Important: Default Values and null

```javascript
const student = {
    name: "Aman",
    age: null
};

const {
    name,
    age = 20
} = student;

console.log(age);
```

Output:

```text
null
```

Default values apply when the extracted value is `undefined`, not when it is `null`.

---

# 12. Nested Object Destructuring

Consider this object:

```javascript
const student = {

    name: "Aman",

    address: {

        city: "Kanpur",

        state: "Uttar Pradesh"

    }

};
```

You want the city and state directly.

```javascript
const {
    name,
    address: {
        city,
        state
    }
} = student;

console.log(name);

console.log(city);

console.log(state);
```

Output:

```text
Aman
Kanpur
Uttar Pradesh
```

### Visual Understanding

```text
student
   |
   ├── name
   |      └── Aman
   |
   └── address
          |
          ├── city
          |     └── Kanpur
          |
          └── state
                └── Uttar Pradesh
```

### Important

The nested destructuring pattern above does not automatically create an `address` variable.

If you also need the complete address object:

```javascript
const {
    name,
    address,
    address: {
        city,
        state
    }
} = student;

console.log(address);

console.log(city);
```

Now you have both the complete nested object and its individual properties.

---

# 13. Destructuring Function Parameters

This is extremely important in modern JavaScript development.

Imagine a function that receives a student object.

Without destructuring:

```javascript
function displayStudent(student) {

    console.log(student.name);

    console.log(student.age);

    console.log(student.branch);

}

const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

displayStudent(student);
```

With parameter destructuring:

```javascript
function displayStudent({name, age, branch}) {

    console.log(name);

    console.log(age);

    console.log(branch);

}

const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

displayStudent(student);
```

Output:

```text
Aman
20
CSE
```

### Why Is This Useful?

Modern frameworks and libraries frequently pass objects containing configuration and data.

Destructuring makes it easier to access only the properties needed by a function.

### Example — React-Style Component

```javascript
function StudentCard({name, branch, semester}) {

    console.log(name);

    console.log(branch);

    console.log(semester);

}
```

This syntax is widely used in React components.

---

# 🧩 PART 4 — SPREAD OPERATOR

# 14. What Is the Spread Operator?

### 📖 Definition

The spread operator expands an iterable or object into individual elements or properties in a context that accepts them.

It uses three dots:

```javascript
...
```

Example:

```javascript
const numbers = [10, 20, 30];

console.log(...numbers);
```

Output:

```text
10 20 30
```

### Understanding the Difference

Without spread:

```javascript
console.log(numbers);
```

Output:

```text
[10, 20, 30]
```

With spread:

```javascript
console.log(...numbers);
```

Output:

```text
10 20 30
```

Spread expands the array's elements.

---

# 15. Spread Operator with Arrays

Consider:

```javascript
const first = [10, 20, 30];
```

You want to create another array containing the same values.

### Using Spread

```javascript
const second = [...first];

console.log(second);
```

Output:

```text
[10, 20, 30]
```

### Why Is This Useful?

It creates a shallow copy of the array.

Now:

```javascript
const first = [10, 20, 30];

const second = [...first];

second.push(40);

console.log(first);

console.log(second);
```

Output:

```text
[10, 20, 30]

[10, 20, 30, 40]
```

The arrays are separate.

Adding an element to the second array does not change the first.

---

# 16. Merging Arrays Using Spread

Suppose:

```javascript
const frontend = ["HTML", "CSS", "JavaScript"];

const backend = ["Node.js", "Python"];
```

You want to combine them.

```javascript
const technologies = [...frontend, ...backend];

console.log(technologies);
```

Output:

```text
["HTML", "CSS", "JavaScript", "Node.js", "Python"]
```

### Adding Elements While Merging

```javascript
const first = [10, 20];

const second = [40, 50];

const result = [5, ...first, 30, ...second, 60];

console.log(result);
```

Output:

```text
[5, 10, 20, 30, 40, 50, 60]
```

💡 Spread allows you to combine existing arrays with new elements.

---

# 17. Spread Operator with Function Arguments

Suppose a function accepts three arguments.

```javascript
function add(a, b, c) {

    return a + b + c;

}
```

You have an array:

```javascript
const numbers = [10, 20, 30];
```

You can pass its elements as separate arguments.

```javascript
console.log(add(...numbers));
```

Output:

```text
60
```

### Without Spread

```javascript
add(numbers);
```

This passes one argument: the complete array.

### With Spread

```javascript
add(...numbers);
```

This passes three separate arguments.

```text
add(10, 20, 30)
```

This distinction is extremely important.

---

# 18. Finding Maximum and Minimum Values

Remember the Math methods from Chapter 13?

```javascript
Math.max(10, 20, 30);
```

But what if the numbers are stored in an array?

```javascript
const numbers = [10, 50, 30, 90, 20];
```

You can use spread:

```javascript
console.log(Math.max(...numbers));

console.log(Math.min(...numbers));
```

Output:

```text
90
10
```

### Why?

`Math.max()` expects individual numeric arguments.

Spread expands the array into individual arguments.

⚠️ For very large arrays, spreading every element into a function call may exceed argument limits. Use an iterative approach or another suitable algorithm for large datasets.

---

# 19. Spread Operator with Objects

Spread also works with objects.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};
```

Create a copy:

```javascript
const studentCopy = {...student};

console.log(studentCopy);
```

Output:

```text
{
    name: "Aman",
    age: 20,
    branch: "CSE"
}
```

### Testing Independence

```javascript
const student = {

    name: "Aman",

    age: 20

};

const studentCopy = {...student};

studentCopy.name = "Rahul";

console.log(student.name);

console.log(studentCopy.name);
```

Output:

```text
Aman

Rahul
```

The top-level properties are copied into a new object.

---

# 20. Merging Objects Using Spread

Consider two objects:

```javascript
const personalInfo = {

    name: "Aman",

    age: 20

};

const academicInfo = {

    branch: "CSE",

    semester: 3

};
```

Merge them:

```javascript
const student = {

    ...personalInfo,

    ...academicInfo

};

console.log(student);
```

Output:

```javascript
{
    name: "Aman",
    age: 20,
    branch: "CSE",
    semester: 3
}
```

### Adding or Overriding Properties

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

const updatedStudent = {

    ...student,

    age: 21,

    semester: 4

};

console.log(updatedStudent);
```

Output:

```javascript
{
    name: "Aman",
    age: 21,
    branch: "CSE",
    semester: 4
}
```

### Important Rule: Later Properties Win

```javascript
const first = {

    name: "Aman",

    age: 20

};

const second = {

    name: "Rahul",

    branch: "ECE"

};

const result = {

    ...first,

    ...second

};

console.log(result);
```

Output:

```javascript
{
    name: "Rahul",
    age: 20,
    branch: "ECE"
}
```

Why?

Both objects contain a `name` property.

The later property overwrites the earlier value.

---

# ⚠️ PART 5 — SHALLOW COPYING

# 21. Understanding Shallow Copy

This is one of the most important concepts in this chapter.

Consider:

```javascript
const student = {

    name: "Aman",

    address: {

        city: "Kanpur"

    }

};
```

Create a copy:

```javascript
const copy = {...student};
```

Now change:

```javascript
copy.name = "Rahul";

copy.address.city = "Lucknow";
```

Print both:

```javascript
console.log(student);

console.log(copy);
```

What happens?

The top-level `name` property is independent.

But the nested `address` object is shared.

### Why?

Spread creates a shallow copy.

It copies top-level property values.

When a property contains an object reference, the reference is copied—not a complete independent copy of the nested object.

### Visual Representation

```text
             student
                |
        ┌───────┴────────┐
        |                |
      name            address
        |                |
       Aman              |
                         |
                         v
                    ┌─────────┐
                    |  city   |
                    | Kanpur  |
                    └─────────┘


             copy
               |
        ┌──────┴─────────┐
        |                |
      name            address
        |                |
      Rahul              |
                         |
                         v
                    SAME OBJECT
                    ┌─────────┐
                    |  city   |
                    | Lucknow |
                    └─────────┘
```

Both objects point to the same nested address object.

Therefore, changing `copy.address.city` also affects `student.address.city`.

---

# 22. Deep Copy Using structuredClone()

When you need an independent copy of supported nested data, JavaScript provides:

```javascript
structuredClone()
```

Example:

```javascript
const student = {

    name: "Aman",

    address: {

        city: "Kanpur"

    }

};

const copy = structuredClone(student);

copy.address.city = "Lucknow";

console.log(student.address.city);

console.log(copy.address.city);
```

Output:

```text
Kanpur

Lucknow
```

Now the nested address objects are independent.

### Important Limitations

`structuredClone()` supports many built-in data types, including:

- Objects.
- Arrays.
- Date objects.
- Maps.
- Sets.
- Circular references.

But it does not support cloning functions and some other values.

It also does not preserve every JavaScript object characteristic, such as arbitrary custom prototypes.

💡 Choose the cloning technique based on the actual data structure.

---

# 🧩 PART 6 — REST OPERATOR

# 23. What Is the Rest Operator?

### 📖 Definition

The rest syntax collects multiple remaining elements or properties into a single array or object.

It also uses three dots:

```javascript
...
```

But its purpose is different from spread.

Example:

```javascript
const [first, ...remaining] = [10, 20, 30, 40];

console.log(first);

console.log(remaining);
```

Output:

```text
10

[20, 30, 40]
```

The first element is assigned to `first`.

All remaining elements are collected into `remaining`.

---

# 24. Rest with Array Destructuring

Example:

```javascript
const numbers = [10, 20, 30, 40, 50];

const [first, second, ...others] = numbers;

console.log(first);

console.log(second);

console.log(others);
```

Output:

```text
10

20

[30, 40, 50]
```

### Important Rule

Rest must be the last element in its destructuring pattern.

Incorrect:

```javascript
const [first, ...others, last] = numbers;
```

This produces a SyntaxError.

Correct:

```javascript
const [first, ...others] = numbers;
```

---

# 25. Rest with Object Destructuring

Consider:

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE",

    semester: 3

};
```

Suppose you want to extract `name` and collect the remaining properties.

```javascript
const {

    name,

    ...otherDetails

} = student;

console.log(name);

console.log(otherDetails);
```

Output:

```javascript
Aman

{
    age: 20,
    branch: "CSE",
    semester: 3
}
```

### What Happened?

- `name` extracted the name property.
- `...otherDetails` collected all remaining own enumerable properties.

The original object remains unchanged.

---

# 26. Rest Parameters in Functions

Rest syntax is also useful when a function accepts an unknown number of arguments.

Suppose you want a function that adds any number of values.

Without rest, you might write:

```javascript
function add(a, b, c) {

    return a + b + c;

}
```

But this function is designed around three parameters.

### Using Rest Parameters

```javascript
function add(...numbers) {

    let total = 0;

    for (const number of numbers) {

        total += number;

    }

    return total;

}

console.log(add(10, 20));

console.log(add(10, 20, 30));

console.log(add(10, 20, 30, 40, 50));
```

Output:

```text
30

60

150
```

### Understanding the Function

```javascript
function add(...numbers)
```

The rest parameter collects all arguments into an array.

For example:

```javascript
add(10, 20, 30);
```

Inside the function:

```javascript
numbers = [10, 20, 30];
```

You can now use normal array operations.

---

# 27. Rest Parameters with Normal Parameters

Rest parameters can be combined with ordinary parameters.

```javascript
function calculateTotal(tax, ...prices) {

    let total = 0;

    for (const price of prices) {

        total += price;

    }

    return total + (total * tax / 100);

}

console.log(calculateTotal(10, 100, 200, 300));
```

Output:

```text
660
```

### Dry Run

```text
tax = 10

prices = [100, 200, 300]

total = 100 + 200 + 300

total = 600

tax amount = 600 × 10 / 100

tax amount = 60

final total = 660
```

### Important Rule

A rest parameter must be the final parameter.

Incorrect:

```javascript
function example(...values, last) {

}
```

Correct:

```javascript
function example(first, ...values) {

}
```

---

# ⚖️ PART 7 — SPREAD VS REST

# 28. Difference Between Spread and Rest

Both use three dots:

```javascript
...
```

But their purposes are different.

| Feature | Spread | Rest |
|---|---|---|
| Main purpose | Expands values | Collects values |
| Common usage | Arrays, objects, function calls | Destructuring, function parameters |
| Direction | One collection → individual values/properties | Multiple values/properties → one collection |
| Example | `[...numbers]` | `[first, ...remaining]` |
| Function example | `add(...numbers)` | `function add(...numbers)` |

### Spread Example

```javascript
const numbers = [10, 20, 30];

console.log(...numbers);
```

Spread expands the array.

### Rest Example

```javascript
const [first, ...remaining] = [10, 20, 30];

console.log(remaining);
```

Rest collects the remaining elements.

### Easy Memory Trick

🧠 **Spread = Expand**

🧠 **Rest = Collect**

The same syntax performs different jobs depending on where it appears.

---

# 🏢 PART 8 — REAL-WORLD APPLICATIONS

# 29. Practical Lab 1 — Student Profile Updater

### Scenario

A student management system receives an existing student object.

You need to update the semester without modifying the original object.

### Implementation

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE",

    semester: 3

};

function updateSemester(student, newSemester) {

    return {

        ...student,

        semester: newSemester

    };

}

const updatedStudent = updateSemester(student, 4);

console.log(student);

console.log(updatedStudent);
```

Output:

```javascript
{
    name: "Aman",
    age: 20,
    branch: "CSE",
    semester: 3
}

{
    name: "Aman",
    age: 20,
    branch: "CSE",
    semester: 4
}
```

### Engineering Concepts

- Object copying.
- Immutability-oriented updates.
- Spread operator.
- Function-based design.

---

# 30. Practical Lab 2 — Student Marks Processor

### Scenario

A function receives multiple marks and calculates the average.

```javascript
function calculateAverage(...marks) {

    if (marks.length === 0) {

        return 0;

    }

    let total = 0;

    for (const mark of marks) {

        total += mark;

    }

    return total / marks.length;

}

console.log(calculateAverage(80, 90, 85));

console.log(calculateAverage(70, 75, 80, 95));
```

Output:

```text
85

80
```

### Why Use Rest?

We don't know how many marks the function will receive.

Rest makes the function flexible.

---

# 31. Practical Lab 3 — API Response Processing

### Scenario

Imagine a backend API returns:

```javascript
const response = {

    id: 101,

    name: "Aman",

    email: "aman@example.com",

    role: "student",

    semester: 3

};
```

Your application only needs `name` and `email`.

```javascript
const {

    name,

    email,

    ...additionalDetails

} = response;

console.log(name);

console.log(email);

console.log(additionalDetails);
```

Output:

```javascript
Aman

aman@example.com

{
    id: 101,
    role: "student",
    semester: 3
}
```

### Why Is This Useful?

API responses frequently contain more information than a particular component needs.

Destructuring allows you to extract the relevant properties.

---

# 32. Practical Lab 4 — Combining User Data

### Scenario

An application receives profile information and academic information separately.

```javascript
const profile = {

    name: "Aman",

    age: 20

};

const academics = {

    branch: "CSE",

    semester: 3,

    cgpa: 8.5

};
```

Combine them:

```javascript
const completeProfile = {

    ...profile,

    ...academics

};

console.log(completeProfile);
```

Output:

```javascript
{
    name: "Aman",
    age: 20,
    branch: "CSE",
    semester: 3,
    cgpa: 8.5
}
```

### Engineering Concepts

- Data aggregation.
- Object merging.
- Spread syntax.
- API data transformation.

---

# 🧪 PART 9 — DEBUGGING AND TESTING

# 33. Common Mistakes

## Mistake 1 — Confusing Array and Object Destructuring

Incorrect:

```javascript
const student = {

    name: "Aman",

    age: 20

};

const [name, age] = student;
```

This produces a TypeError because an ordinary object is not iterable.

Correct:

```javascript
const {name, age} = student;
```

## Mistake 2 — Wrong Property Name

```javascript
const student = {

    name: "Aman"

};

const {username} = student;

console.log(username);
```

Output:

```text
undefined
```

The object contains `name`, not `username`.

Correct:

```javascript
const {name} = student;
```

## Mistake 3 — Forgetting Shallow Copy

```javascript
const original = {

    address: {

        city: "Kanpur"

    }

};

const copy = {...original};

copy.address.city = "Lucknow";

console.log(original.address.city);
```

Output:

```text
Lucknow
```

The nested object is shared.

## Mistake 4 — Incorrect Rest Placement

Incorrect:

```javascript
const [first, ...others, last] = [10, 20, 30];
```

Correct:

```javascript
const [first, ...others] = [10, 20, 30];
```

Rest must appear last in the pattern.

## Mistake 5 — Treating Spread as Deep Copy

```javascript
const original = {

    marks: [80, 90, 100]

};

const copy = {...original};

copy.marks.push(95);

console.log(original.marks);
```

Output:

```text
[80, 90, 100, 95]
```

Spread does not recursively clone nested objects or arrays.

## Mistake 6 — Passing an Array Without Spread

```javascript
function add(a, b) {

    return a + b;

}

const numbers = [10, 20];

console.log(add(numbers));
```

The array is passed as one argument, not two.

Correct:

```javascript
console.log(add(...numbers));
```

---

# 🏢 34. Hypothetical Industry Reality Check

## Scenario: Frontend Dashboard Performance and State Management

Imagine a development team is building a dashboard that displays student information.

The API returns:

```javascript
const student = {

    id: 101,

    name: "Aman",

    branch: "CSE",

    semester: 3,

    address: {

        city: "Kanpur",

        state: "Uttar Pradesh"

    },

    marks: [85, 90, 95]

};
```

### 🚨 Production Problem

A developer creates a new student object using:

```javascript
const updatedStudent = {...student};
```

Then updates:

```javascript
updatedStudent.address.city = "Lucknow";
```

Unexpectedly, the original student object's address also changes.

### 🔍 Root Cause

The developer assumed spread creates a deep copy.

But spread performs a shallow copy.

The nested address object is shared.

### 🛠️ Better Implementation

If the goal is to update only the city while preserving the original object:

```javascript
const updatedStudent = {

    ...student,

    address: {

        ...student.address,

        city: "Lucknow"

    }

};

console.log(student.address.city);

console.log(updatedStudent.address.city);
```

Output:

```text
Kanpur

Lucknow
```

### Why Does This Work?

First:

```javascript
...student
```

Copies the top-level properties.

Then:

```javascript
address: {
    ...student.address,
    city: "Lucknow"
}
```

Creates a new address object and overrides its city.

Now both levels are independent where required.

### 🧪 Testing

| Test | Expected Result |
|---|---|
| Original name | Aman |
| Updated name | Aman |
| Original city | Kanpur |
| Updated city | Lucknow |
| Original marks | Unchanged |
| Updated marks | Same referenced array unless separately copied |

### Engineering Trade-Off

Creating copies can help make state updates predictable, but copying very large nested structures repeatedly can be expensive.

Use the smallest necessary immutable update, and consider appropriate state-management or data-structure strategies for complex applications.

### Career Connection

These concepts are especially useful in:

- React applications.
- Frontend state management.
- API response handling.
- Node.js backend development.
- Configuration management.
- Data transformation.
- Android-related JavaScript tooling.

**This is a hypothetical engineering scenario.**

---

# 📈 35. Performance and Complexity

| Operation | Typical Complexity |
|---|---|
| Array destructuring | O(k), for k extracted positions |
| Object destructuring | Depends on accessed properties |
| Array spread | O(n) |
| Array copying using spread | O(n) |
| Object spread | O(p), for p copied properties |
| Rest array collection | O(k), for collected elements |
| Rest object collection | Depends on remaining properties |

These are practical approximations, not strict performance guarantees.

### Important

Spread and rest improve readability, but they do not automatically make an algorithm faster.

A clean solution should still consider:

- Memory usage.
- Copying costs.
- Data size.
- Nested references.
- Application requirements.

---

# 🎓 36. AKTU Examination Preparation

## 2-Mark Questions

1. Define destructuring in JavaScript.
2. What is array destructuring?
3. What is object destructuring?
4. Define spread operator.
5. Define rest operator.
6. What is the purpose of default values in destructuring?
7. What is nested destructuring?
8. What is a shallow copy?
9. What is the difference between spread and rest?
10. What is the purpose of structuredClone()?

## 5-Mark Questions

1. Explain array destructuring with examples.
2. Explain object destructuring with examples.
3. Explain nested destructuring.
4. Explain default values and variable renaming.
5. Explain the spread operator with arrays.
6. Explain the spread operator with objects.
7. Explain rest parameters with examples.
8. Differentiate between spread and rest operators.

## 10-Mark Questions

1. Explain destructuring in JavaScript. Discuss array and object destructuring with suitable programs.
2. Explain spread and rest operators with examples.
3. Explain shallow copying and demonstrate the limitations of spread syntax.
4. Explain how arrays and objects can be copied and merged using the spread operator.
5. Discuss destructuring, default values and nested destructuring with suitable examples.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark question:

1. Write the definition.
2. Explain the syntax.
3. Explain the working.
4. Provide a program.
5. Show output.
6. Explain practical applications.
7. Mention important limitations.

---

# 💼 37. Interview Preparation

### Q1. What is destructuring?

Destructuring is syntax for extracting values from arrays or properties from objects into variables.

### Q2. What is the difference between array and object destructuring?

Array destructuring uses position. Object destructuring uses property names.

### Q3. What is the spread operator?

Spread expands iterable elements or object properties in an appropriate expression context.

### Q4. What is the rest operator?

Rest collects remaining elements or properties into an array or object. In function parameters, it collects remaining arguments into an array.

### Q5. Can spread create a deep copy?

No. Spread creates a shallow copy.

### Q6. What is the difference between spread and rest?

Spread expands a collection. Rest collects remaining values.

### Q7. Can we use default values in destructuring?

Yes. Default values are used when the corresponding extracted value is `undefined`.

### Q8. Can we rename variables during object destructuring?

Yes.

```javascript
const {name: studentName} = student;
```

### Q9. Can we use rest parameters with ordinary parameters?

Yes, but the rest parameter must be last.

### Q10. What does this do?

```javascript
const [first, ...remaining] = [10, 20, 30];
```

It assigns `10` to `first` and collects `[20, 30]` into `remaining`.

### Q11. What is structuredClone()?

It creates a deep copy of supported structured-cloneable values.

### Q12. Why is spread useful in React?

It is commonly used to create new arrays and objects during state updates instead of directly mutating existing state.

---

# 🧠 38. Knowledge Check — Your Turn!

Do not execute these programs immediately.

First predict the output.

## Challenge 1 — Array Destructuring

```javascript
const numbers = [10, 20, 30, 40];

const [a, , b, c] = numbers;

console.log(a);

console.log(b);

console.log(c);
```

Predict all outputs.

## Challenge 2 — Default Values

```javascript
const values = [10, undefined, null];

const [a, b = 50, c = 100] = values;

console.log(a);

console.log(b);

console.log(c);
```

Why is `b` different from `c`?

## Challenge 3 — Object Destructuring

```javascript
const student = {

    name: "Aman",

    age: 20,

    branch: "CSE"

};

const {

    name: studentName,

    age,

    semester = 3

} = student;

console.log(studentName);

console.log(age);

console.log(semester);
```

Explain the renaming and default value.

## Challenge 4 — Spread Operator

```javascript
const first = [10, 20];

const second = [30, 40];

const result = [...first, 25, ...second];

console.log(result);
```

Explain the final array.

## Challenge 5 — Object Merging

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

Why does the final name become Rahul?

## Challenge 6 — Rest Operator

```javascript
const numbers = [10, 20, 30, 40, 50];

const [first, second, ...remaining] = numbers;

console.log(first);

console.log(second);

console.log(remaining);
```

Explain how the remaining array is created.

## Challenge 7 — Shallow Copy

```javascript
const student = {

    name: "Aman",

    address: {

        city: "Kanpur"

    }

};

const copy = {...student};

copy.name = "Rahul";

copy.address.city = "Lucknow";

console.log(student.name);

console.log(student.address.city);
```

Why do the two properties behave differently?

---

# 🔴 39. Engineering Challenge — Build a Student Profile Management System

Now it's your turn to build something.

### Initial Dataset

```javascript
const student = {

    id: 101,

    name: "Aman Singh",

    age: 20,

    branch: "CSE",

    semester: 3,

    marks: [85, 90, 95],

    address: {

        city: "Kanpur",

        state: "Uttar Pradesh"

    }

};
```

### Requirements

**1. Extract Student Information**

Use object destructuring to extract:

- Name.
- Age.
- Branch.
- Semester.

**2. Extract Marks**

Use array destructuring to extract:

- First subject.
- Second subject.
- Third subject.

**3. Create Updated Student**

Use spread to create a new student object with semester 4.

Do not modify the original object.

**4. Update Address**

Use nested spread to change the city to Lucknow without changing the original address.

**5. Calculate Average**

Create a function using rest parameters:

```javascript
function calculateAverage(...marks) {

    // Your implementation

}
```

**6. Generate Student Summary**

Use destructuring and template literals to generate:

```text
STUDENT REPORT

Name: Aman Singh
Branch: CSE
Semester: 4
Average: 90
```

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Array destructuring | Position-based extraction |
| 🟡 Intermediate | Object destructuring | Property extraction |
| 🟠 Advanced | Nested spread updates | Shallow-copy understanding |
| 🔴 Engineering | Complete profile system | Data transformation |

---

# 🧪 40. Unit Testing Mindset

A good developer does not only write code.

They verify that it behaves correctly.

For your profile management system, consider these test cases:

| Test Case | Expected Result |
|---|---|
| Extract student name | Aman Singh |
| Extract first mark | 85 |
| Updated semester | 4 |
| Original semester | 3 |
| Updated city | Lucknow |
| Original city | Kanpur |
| Average of 85, 90, 95 | 90 |
| Average with no marks | Defined according to your function's policy |

### Important Testing Principle

Always test both:

1. The new data.
2. The original data.

This is especially important when working with object references and shallow copies.

---

# 📚 41. Chapter Completion Checklist

- [ ] I understand destructuring.
- [ ] I can destructure arrays.
- [ ] I can skip array elements.
- [ ] I can assign default values.
- [ ] I can perform nested array destructuring.
- [ ] I can swap variables using destructuring.
- [ ] I can destructure objects.
- [ ] I can rename extracted properties.
- [ ] I can use default values in object destructuring.
- [ ] I understand nested object destructuring.
- [ ] I can destructure function parameters.
- [ ] I understand spread syntax.
- [ ] I can copy arrays using spread.
- [ ] I can merge arrays.
- [ ] I can pass array elements as arguments.
- [ ] I can copy objects using spread.
- [ ] I can merge objects.
- [ ] I understand shallow copying.
- [ ] I understand structuredClone().
- [ ] I understand rest syntax.
- [ ] I can use rest with arrays.
- [ ] I can use rest with objects.
- [ ] I can use rest parameters.
- [ ] I understand spread vs rest.
- [ ] I completed the practical exercises.
- [ ] I attempted the knowledge check.

---

# 🚀 42. What's Next?

## CHAPTER 15 — Array Methods & Functional Programming

We already understand arrays, loops and functions.

Now we'll explore powerful array-processing methods used extensively in modern JavaScript development.

### Upcoming Topics

- `forEach()`
- `map()`
- `filter()`
- `reduce()`
- `find()`
- `findIndex()`
- `some()`
- `every()`
- `sort()`
- `flat()`
- `flatMap()`
- Method chaining.
- Functional programming fundamentals.
- Pure functions.
- Immutability.
- Data transformation pipelines.

🔥 **Internship Day 15:** Learning to process real-world datasets using modern JavaScript array methods.

---

> 💡 **Final Engineering Advice**
>
> Destructuring helps you extract data.
>
> Spread helps you expand data.
>
> Rest helps you collect data.
>
> Understanding shallow copying helps you avoid unexpected shared-reference bugs.
>
> These features are not merely shortcuts. They are fundamental tools for writing maintainable modern JavaScript.
>
> Master them before moving forward. 🚀
