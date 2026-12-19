# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# ⚙️ CHAPTER 17 — PROTOTYPES, INHERITANCE & PROTOTYPE CHAIN

> 🎯 **Internship Day 17:** Understanding JavaScript's internal object model, prototype-based inheritance and how JavaScript resolves object properties and methods.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand what prototypes are.
- Understand prototype-based inheritance.
- Understand the difference between `prototype` and `[[Prototype]]`.
- Use `Object.getPrototypeOf()`.
- Understand `Object.setPrototypeOf()`.
- Understand constructor functions.
- Understand prototype properties and methods.
- Understand the prototype chain.
- Understand property lookup.
- Understand inherited properties.
- Use `Object.create()`.
- Understand `Object.hasOwn()`.
- Understand `instanceof`.
- Understand how JavaScript classes use prototypes.
- Compare class syntax with prototype-based inheritance.
- Debug prototype-related problems.
- Build a practical prototype-based application.

💡 **Engineering objective:** Understand how JavaScript objects inherit functionality and how the language resolves properties through prototype chains.

---

# 🧠 PART 1 — WHY DO PROTOTYPES EXIST?

# 2. The Problem: Repeated Methods

Imagine you're developing a student management application.

You create three students:

```javascript
const student1 = {

    name: "Aman",

    display() {

        console.log(this.name);

    }

};

const student2 = {

    name: "Rahul",

    display() {

        console.log(this.name);

    }

};

const student3 = {

    name: "Sneha",

    display() {

        console.log(this.name);

    }

};
```

All three objects have:

- A name.
- A display method.

But notice something.

We have written the same method three times.

```javascript
display() {

    console.log(this.name);

}
```

Imagine creating 10,000 student objects this way.

Repeating method definitions is unnecessary.

We need a mechanism through which multiple objects can share common behaviour.

JavaScript provides that mechanism through **prototypes**.

---

# 3. What Is a Prototype?

### 📖 Definition

A prototype is an object that another object can delegate property and method lookups to.

In simple words:

🧠 When an object does not have a requested property itself, JavaScript can look for that property in another object connected to it through its prototype.

That connected object is called its prototype.

### Real-World Analogy

Imagine a student has their own information:

```text
Student:
    Name: Aman
    Roll Number: 101
```

But students also need common functionality:

```text
Common Behaviour:
    Display Information
    Check Eligibility
    Generate Profile
```

Instead of defining these methods separately for every student, multiple student objects can share them through a prototype.

### Visual Understanding

```text
           Student Prototype
           ┌───────────────┐
           │ display()     │
           │ introduce()   │
           └───────┬───────┘
                   |
          ┌────────┼────────┐
          |        |        |
          v        v        v
       Student1 Student2 Student3
          |        |        |
         Aman     Rahul    Sneha
```

Each student object can use methods defined on the shared prototype.

---

# ⚙️ PART 2 — UNDERSTANDING THE INTERNAL OBJECT MODEL

# 4. What Is [[Prototype]]?

JavaScript objects have an internal mechanism called `[[Prototype]]`.

### 📖 Definition

`[[Prototype]]` is an internal object reference used by JavaScript to establish the prototype relationship between objects.

Important:

`[[Prototype]]` is an internal specification-level property. It is not an ordinary JavaScript property that you should access directly using dot notation.

We can inspect it using:

```javascript
Object.getPrototypeOf(object);
```

### Example

```javascript
const student = {

    name: "Aman"

};

const prototype = Object.getPrototypeOf(student);

console.log(prototype);
```

This returns the object's prototype.

For an ordinary object created using `{}`, that prototype is generally `Object.prototype`.

### Checking the Relationship

```javascript
const student = {

    name: "Aman"

};

console.log(
    Object.getPrototypeOf(student) === Object.prototype
);
```

Output:

```text
true
```

This confirms the prototype relationship.

---

# 5. Understanding `__proto__`

You may encounter this syntax:

```javascript
object.__proto__
```

Historically, JavaScript exposed the prototype through this accessor.

Example:

```javascript
const student = {

    name: "Aman"

};

console.log(student.__proto__ === Object.prototype);
```

Output:

```text
true
```

### Important Engineering Note

`__proto__` is a legacy accessor.

Prefer:

```javascript
Object.getPrototypeOf(student);
```

and:

```javascript
Object.setPrototypeOf(student, prototype);
```

Avoid relying on `__proto__` in new code.

---

# 6. Understanding `prototype` vs `[[Prototype]]`

This is one of the most important concepts in this chapter.

Many beginners confuse these two terms.

They are related, but they are not identical.

### A. `[[Prototype]]`

- Internal prototype reference of an object.
- Used for property lookup.
- Can be inspected using `Object.getPrototypeOf()`.

### B. `prototype`

- An ordinary property associated with constructor functions.
- Its value is an object.
- Objects created using `new` from that constructor normally have this object as their prototype.

### Example

```javascript
function Student(name) {

    this.name = name;

}

const student1 = new Student("Aman");

console.log(Student.prototype);

console.log(
    Object.getPrototypeOf(student1) === Student.prototype
);
```

Output:

```text
{ constructor: Student }

true
```

### Visual Representation

```text
             Student
                |
                | prototype
                v
        Student.prototype
                |
                | becomes prototype of
                v
             student1
                |
                | [[Prototype]]
                └───────────────>
```

### Remember

```text
Constructor.prototype
        |
        v
Object's [[Prototype]]
```

For objects created with `new Student()`, the constructor's `prototype` object is normally used as the new object's prototype.

---

# 🏗️ PART 3 — CONSTRUCTOR FUNCTIONS

# 7. What Is a Constructor Function?

Before modern JavaScript classes became available, developers commonly used constructor functions to create objects.

A constructor function is an ordinary function intended to initialize objects when invoked using `new`.

Example:

```javascript
function Student(name, age) {

    this.name = name;

    this.age = age;

}

const student1 = new Student("Aman", 20);

console.log(student1);
```

Output:

```text
Student { name: 'Aman', age: 20 }
```

### Understanding the Code

```javascript
function Student(name, age)
```

Defines a function.

```javascript
this.name = name;
```

Initializes the new object's name property.

```javascript
new Student("Aman", 20);
```

Creates a new instance using the constructor function.

### Important

JavaScript does not require constructor functions to begin with capital letters, but using PascalCase is a widely followed convention.

Examples:

```javascript
Student
BankAccount
Car
Employee
```

---

# 8. What Happens When We Use `new`?

Consider:

```javascript
function Student(name) {

    this.name = name;

}

const student1 = new Student("Aman");
```

Conceptually, the `new` operation performs these steps:

1. Creates a new object.
2. Connects the object's prototype to `Student.prototype`.
3. Calls the constructor with the new object as `this`.
4. Returns the new object, unless the constructor explicitly returns another object.

### Visual Flow

```text
new Student("Aman")
         |
         v
  Create new object
         |
         v
Connect to Student.prototype
         |
         v
Execute constructor
         |
         v
Assign this.name = "Aman"
         |
         v
Return new object
```

### Important Exception

If a constructor explicitly returns another object, that object becomes the result of the `new` expression.

A primitive return value is ignored when constructing with `new`.

Example:

```javascript
function Student(name) {

    this.name = name;

    return {

        name: "Rahul"

    };

}

const student = new Student("Aman");

console.log(student.name);
```

Output:

```text
Rahul
```

The explicitly returned object replaces the normally constructed instance.

---

# 9. Adding Methods to Constructor Prototypes

Now let's solve the repeated-method problem.

Instead of defining methods inside the constructor, add them to its prototype.

```javascript
function Student(name) {

    this.name = name;

}

Student.prototype.display = function () {

    console.log(this.name);

};

const student1 = new Student("Aman");

const student2 = new Student("Rahul");

student1.display();

student2.display();
```

Output:

```text
Aman
Rahul
```

### What Happened?

Both objects share the same method definition.

```javascript
Student.prototype.display
```

The method exists on the prototype, not as a separate own property on each student.

### Verify It

```javascript
console.log(student1.hasOwnProperty("display"));

console.log(student2.hasOwnProperty("display"));
```

Output:

```text
false
false
```

Now:

```javascript
console.log(
    Object.getPrototypeOf(student1) === Student.prototype
);
```

Output:

```text
true
```

### Why Is This Useful?

Instead of creating a new method function for every instance, the instances can share one prototype method.

This can reduce unnecessary function duplication.

---

# 10. Constructor Property

Every ordinary constructor prototype object normally has a `constructor` property referring back to the constructor function.

Example:

```javascript
function Student(name) {

    this.name = name;

}

console.log(Student.prototype.constructor === Student);
```

Output:

```text
true
```

An instance can access the inherited constructor property:

```javascript
const student = new Student("Aman");

console.log(student.constructor === Student);
```

Output:

```text
true
```

### Important

The `constructor` property is not a reliable way to verify an object's actual origin.

It can be modified or shadowed.

For more reliable prototype checks, use:

```javascript
Student.prototype.isPrototypeOf(student);
```

or:

```javascript
student instanceof Student;
```

---

# 🔗 PART 4 — PROTOTYPE CHAIN

# 11. What Is the Prototype Chain?

JavaScript uses a prototype chain to resolve properties and methods.

### 📖 Definition

The prototype chain is the sequence of prototype-linked objects JavaScript searches when resolving a property that is not found directly on the current object.

In simple words:

🧠 If JavaScript cannot find a property in the object itself, it searches its prototype, then that prototype's prototype, and continues until it finds the property or reaches `null`.

### Example

```javascript
const student = {

    name: "Aman"

};

console.log(student.toString());
```

But wait!

We never defined `toString()` inside `student`.

Then how does it work?

Because `student` inherits access to `toString()` from `Object.prototype`.

### Visual Representation

```text
student
   |
   | [[Prototype]]
   v
Object.prototype
   |
   | [[Prototype]]
   v
null
```

The lookup follows this chain.

---

# 12. Understanding Property Lookup

Consider:

```javascript
const person = {

    name: "Aman"

};

console.log(person.name);
```

JavaScript follows this process:

1. Check whether `name` exists on `person`.
2. It exists.
3. Return its value.

Now consider:

```javascript
console.log(person.toString());
```

Lookup process:

1. Check `person` for `toString`.
2. Not found.
3. Check `Object.prototype`.
4. Find `toString`.
5. Invoke the method.

### Important

JavaScript does not automatically copy inherited methods into the object.

It accesses them through the prototype chain.

---

# 13. Multi-Level Prototype Chain

Let's create a three-level inheritance chain.

```javascript
const animal = {

    eat() {

        console.log("Animal eats.");

    }

};

const dog = Object.create(animal);

dog.bark = function () {

    console.log("Dog barks.");

};

const puppy = Object.create(dog);

puppy.play = function () {

    console.log("Puppy plays.");

};
```

Now:

```javascript
puppy.play();

puppy.bark();

puppy.eat();
```

Output:

```text
Puppy plays.

Dog barks.

Animal eats.
```

### Visual Representation

```text
          puppy
             |
             v
           dog
             |
             v
          animal
             |
             v
        Object.prototype
             |
             v
            null
```

Property lookup follows the chain.

- `play()` is found on `puppy`.
- `bark()` is found on `dog`.
- `eat()` is found on `animal`.

This is prototype-based inheritance.

---

# 14. What Happens When a Property Is Not Found?

Example:

```javascript
const student = {

    name: "Aman"

};

console.log(student.department);
```

Output:

```text
undefined
```

JavaScript:

1. Checks `student`.
2. Checks its prototype.
3. Continues through the prototype chain.
4. Reaches `null`.
5. Does not find `department`.
6. Returns `undefined`.

### Important

The absence of a property does not automatically produce an error.

But attempting to call a missing method does:

```javascript
student.display();
```

This produces a TypeError because `display` is `undefined` and therefore cannot be called.

---

# 🧬 PART 5 — OBJECT.CREATE()

# 15. What Is Object.create()?

JavaScript provides:

```javascript
Object.create()
```

It creates a new object with a specified prototype.

### Syntax

```javascript
const object = Object.create(prototype);
```

### Example

```javascript
const person = {

    greet() {

        console.log("Hello!");

    }

};

const student = Object.create(person);

student.name = "Aman";

student.greet();
```

Output:

```text
Hello!
```

### Understanding

```javascript
Object.create(person);
```

Creates a new object whose prototype is `person`.

Therefore:

```javascript
student.greet();
```

works through the prototype chain.

### Verify the Relationship

```javascript
console.log(
    Object.getPrototypeOf(student) === person
);
```

Output:

```text
true
```

---

# 16. Object.create(null)

An interesting feature:

```javascript
const dictionary = Object.create(null);
```

This creates an object with no prototype.

Example:

```javascript
const dictionary = Object.create(null);

dictionary.name = "Aman";

console.log(dictionary.name);

console.log(Object.getPrototypeOf(dictionary));
```

Output:

```text
Aman

null
```

### Why Is This Useful?

Such objects do not inherit properties from `Object.prototype`.

They can be useful for specialized dictionary-like data structures.

However, they also lack inherited methods such as:

```javascript
toString()
hasOwnProperty()
```

Use:

```javascript
Object.hasOwn(dictionary, "name");
```

instead.

### Important Engineering Note

For most ordinary dictionaries, `Map` is often a better choice than a prototype-less object.

`Map` provides dedicated key-value collection behaviour.

---

# 17. Object.create() with Property Descriptors

`Object.create()` also accepts property descriptors.

Example:

```javascript
const person = {

    greet() {

        console.log("Hello!");

    }

};

const student = Object.create(person, {

    name: {

        value: "Aman",

        writable: true,

        enumerable: true,

        configurable: true

    }

});

console.log(student.name);

student.greet();
```

Output:

```text
Aman

Hello!
```

### Understanding Descriptors

| Descriptor | Meaning |
|---|---|
| `value` | Property value |
| `writable` | Whether value can be changed |
| `enumerable` | Whether it appears in common enumeration operations |
| `configurable` | Whether it can be deleted or reconfigured |

If omitted, these descriptor flags default to `false` for properties created using `Object.create()` descriptors.

This differs from ordinary assignment:

```javascript
student.name = "Aman";
```

where the property is normally writable, enumerable and configurable.

---

# 🔍 PART 6 — OWN AND INHERITED PROPERTIES

# 18. What Is an Own Property?

An own property is a property directly present on an object itself.

Example:

```javascript
const person = {

    name: "Aman"

};

console.log(Object.hasOwn(person, "name"));
```

Output:

```text
true
```

The property belongs directly to `person`.

### Inherited Property

```javascript
console.log(Object.hasOwn(person, "toString"));
```

Output:

```text
false
```

But:

```javascript
console.log("toString" in person);
```

Output:

```text
true
```

Why?

Because `toString` is inherited from `Object.prototype`.

---

# 19. Difference Between in and Object.hasOwn()

This distinction is extremely important.

### `in` Operator

Checks whether a property exists on the object or anywhere in its prototype chain.

```javascript
const person = {

    name: "Aman"

};

console.log("name" in person);

console.log("toString" in person);
```

Output:

```text
true

true
```

### Object.hasOwn()

Checks only properties directly owned by the object.

```javascript
console.log(Object.hasOwn(person, "name"));

console.log(Object.hasOwn(person, "toString"));
```

Output:

```text
true

false
```

### Comparison

| Feature | `in` | `Object.hasOwn()` |
|---|---|---|
| Checks own properties | Yes | Yes |
| Checks inherited properties | Yes | No |
| Returns boolean | Yes | Yes |
| Recommended for own-property checking | Not specifically | Yes |

### Important Engineering Practice

Prefer:

```javascript
Object.hasOwn(object, property);
```

when you specifically need to check whether a property belongs directly to an object.

It also works with objects that do not inherit from `Object.prototype`.

---

# 20. Property Shadowing

Suppose a prototype contains a property.

An object can define its own property with the same name.

This is called property shadowing.

Example:

```javascript
const person = {

    role: "Human"

};

const student = Object.create(person);

student.role = "Student";

console.log(student.role);
```

Output:

```text
Student
```

Why?

JavaScript finds `role` directly on `student`.

It does not continue searching for the same property on the prototype.

### Verify

```javascript
console.log(Object.hasOwn(student, "role"));
```

Output:

```text
true
```

### Remove the Own Property

```javascript
delete student.role;

console.log(student.role);
```

Output:

```text
Human
```

After deleting the own property, lookup reaches the prototype and finds its `role`.

### Visual Representation

Before deletion:

```text
student.role = "Student"
        |
        v
Own property found
        |
        v
Return "Student"
```

After deletion:

```text
student
   |
   | No own role
   v
person
   |
   v
role = "Human"
```

---

# 🧪 PART 7 — PROTOTYPE INHERITANCE USING CONSTRUCTOR FUNCTIONS

# 21. Creating Parent and Child Constructor Functions

Let's implement inheritance without modern class syntax.

```javascript
function Person(name) {

    this.name = name;

}

Person.prototype.introduce = function () {

    console.log(`I am ${this.name}`);

};

function Student(name, branch) {

    Person.call(this, name);

    this.branch = branch;

}

Student.prototype = Object.create(Person.prototype);

Student.prototype.constructor = Student;

Student.prototype.displayBranch = function () {

    console.log(this.branch);

};

const student = new Student("Aman", "CSE");

student.introduce();

student.displayBranch();
```

Output:

```text
I am Aman

CSE
```

### Let's Understand Every Important Line

#### Step 1 — Parent Constructor

```javascript
function Person(name) {

    this.name = name;

}
```

Creates the common parent constructor.

#### Step 2 — Parent Method

```javascript
Person.prototype.introduce = function () {

    console.log(`I am ${this.name}`);

};
```

Adds a shared method to the parent prototype.

#### Step 3 — Child Constructor

```javascript
function Student(name, branch) {

    Person.call(this, name);

    this.branch = branch;

}
```

`Person.call(this, name)` invokes the parent constructor with the current new student object as `this`.

It initializes the inherited instance data.

#### Step 4 — Link Prototype Chains

```javascript
Student.prototype = Object.create(Person.prototype);
```

Creates a new object whose prototype is `Person.prototype`.

Then:

```javascript
Student.prototype.constructor = Student;
```

Restores the conventional constructor reference.

#### Step 5 — Create Child Instance

```javascript
const student = new Student("Aman", "CSE");
```

Now the student can access methods from both prototype levels.

### Visual Representation

```text
student
   |
   v
Student.prototype
   |
   v
Person.prototype
   |
   v
Object.prototype
   |
   v
null
```

This is how constructor-function inheritance can be implemented using prototypes.

---

# 22. Why Is Person.call() Used?

Consider:

```javascript
Person.call(this, name);
```

The `call()` method invokes a function with a specified `this` value and individual arguments.

Syntax:

```javascript
functionName.call(thisValue, argument1, argument2);
```

Example:

```javascript
function greet(message) {

    console.log(message + " " + this.name);

}

const person = {

    name: "Aman"

};

greet.call(person, "Hello");
```

Output:

```text
Hello Aman
```

In the constructor inheritance example, `call()` allows the parent constructor to initialize properties on the new child object.

### Important Distinction

`call()` does not establish prototype inheritance.

It only invokes the function with a specified `this` value.

Prototype inheritance is established separately using:

```javascript
Object.create(Person.prototype);
```

---

# ⚡ PART 8 — CLASS SYNTAX VS PROTOTYPE INHERITANCE

# 23. Are JavaScript Classes Different Internally?

JavaScript introduced class syntax in ECMAScript 2015 (ES6).

Before that, constructor functions and prototypes were commonly used directly.

Modern classes provide cleaner syntax for working with JavaScript's prototype-based object model.

### Class Example

```javascript
class Student {

    constructor(name) {

        this.name = name;

    }

    display() {

        console.log(this.name);

    }

}

const student = new Student("Aman");

student.display();
```

### Constructor Function Equivalent

```javascript
function Student(name) {

    this.name = name;

}

Student.prototype.display = function () {

    console.log(this.name);

};

const student = new Student("Aman");

student.display();
```

Both examples use prototype-based method sharing.

### Inspect the Class Prototype

```javascript
class Student {

    display() {

        console.log("Student");

    }

}

console.log(
    typeof Student.prototype.display
);
```

Output:

```text
function
```

### Verify Instance Prototype

```javascript
const student = new Student();

console.log(
    Object.getPrototypeOf(student) === Student.prototype
);
```

Output:

```text
true
```

### Important Differences

JavaScript classes are not merely identical syntax replacements for constructor functions.

They have additional language semantics.

| Feature | Constructor Functions | Classes |
|---|---|---|
| Creation | Function declaration/expression | `class` keyword |
| Invocation | Can be called as ordinary functions | Must use `new` |
| Methods | Commonly added to prototype manually | Defined on prototype automatically |
| Strict mode | Depends on surrounding code | Class bodies always strict |
| Constructor | Ordinary function body | Special `constructor()` method |
| Inheritance | Manually establish prototype chain | `extends` and `super()` |
| Hoisting | Function declarations are hoisted | Classes are not usable before declaration |

### Key Takeaway

Classes provide a structured syntax over JavaScript's prototype-based inheritance model.

Understanding prototypes helps explain what classes are doing underneath.

---

# 24. Where Do Class Methods Actually Exist?

Consider:

```javascript
class Student {

    constructor(name) {

        this.name = name;

    }

    display() {

        console.log(this.name);

    }

}

const student1 = new Student("Aman");

const student2 = new Student("Rahul");
```

Check:

```javascript
console.log(Object.hasOwn(student1, "display"));

console.log(Object.hasOwn(student2, "display"));

console.log(
    Object.hasOwn(Student.prototype, "display")
);
```

Output:

```text
false

false

true
```

The `display()` method is stored on the class prototype.

Both instances can access it through their prototype relationship.

### What About Instance Fields?

```javascript
class Student {

    name = "Aman";

}
```

The `name` field is created on each instance.

Therefore:

```javascript
const student = new Student();

console.log(Object.hasOwn(student, "name"));
```

Output:

```text
true
```

### Important Distinction

```text
Instance Properties:
    Stored directly on instances.

Class Methods:
    Normally stored on the class prototype.
```

Static methods are stored on the class constructor itself, not on the instance prototype.

---

# 🔬 PART 9 — INSPECTING PROTOTYPES

# 25. Object.getPrototypeOf()

Returns the prototype of an object.

```javascript
const person = {

    name: "Aman"

};

console.log(
    Object.getPrototypeOf(person) === Object.prototype
);
```

Output:

```text
true
```

### Checking Prototype Relationships

```javascript
function Student(name) {

    this.name = name;

}

const student = new Student("Aman");

console.log(
    Object.getPrototypeOf(student) === Student.prototype
);
```

Output:

```text
true
```

---

# 26. Object.setPrototypeOf()

Changes the prototype of an existing object.

Syntax:

```javascript
Object.setPrototypeOf(object, prototype);
```

Example:

```javascript
const animal = {

    eat() {

        console.log("Eating");

    }

};

const dog = {

    bark() {

        console.log("Barking");

    }

};

Object.setPrototypeOf(dog, animal);

dog.bark();

dog.eat();
```

Output:

```text
Barking

Eating
```

### Important Performance Warning

Changing an object's prototype after creation can interfere with JavaScript engine optimizations.

Repeated use of `Object.setPrototypeOf()` in performance-sensitive code should generally be avoided.

Prefer establishing the prototype when creating the object.

For example:

```javascript
const dog = Object.create(animal);
```

Or use classes where appropriate.

---

# 27. Object.getOwnPropertyNames()

Returns an array containing an object's own property names, including non-enumerable string-keyed properties.

Example:

```javascript
const student = {

    name: "Aman",

    age: 20

};

console.log(
    Object.getOwnPropertyNames(student)
);
```

Output:

```javascript
["name", "age"]
```

### Compare with Object.keys()

```javascript
console.log(Object.keys(student));
```

Both return:

```javascript
["name", "age"]
```

But their behaviour differs for non-enumerable properties.

---

# 28. Object.getOwnPropertyDescriptors()

Returns property descriptors for an object's own properties.

Example:

```javascript
const student = {

    name: "Aman"

};

console.log(
    Object.getOwnPropertyDescriptors(student)
);
```

The `name` property has descriptors similar to:

```javascript
{
    value: "Aman",
    writable: true,
    enumerable: true,
    configurable: true
}
```

Understanding descriptors is useful when building advanced JavaScript libraries and APIs.

---

# 🔍 PART 10 — instanceof OPERATOR

# 29. What Is instanceof?

The `instanceof` operator checks whether a constructor's prototype appears in an object's prototype chain.

### Syntax

```javascript
object instanceof Constructor;
```

Example:

```javascript
function Student(name) {

    this.name = name;

}

const student = new Student("Aman");

console.log(student instanceof Student);
```

Output:

```text
true
```

### Another Example

```javascript
console.log(student instanceof Object);
```

Output:

```text
true
```

Why?

Because the prototype chain eventually reaches `Object.prototype`.

### Inheritance Example

```javascript
class Person {}

class Student extends Person {}

const student = new Student();

console.log(student instanceof Student);

console.log(student instanceof Person);

console.log(student instanceof Object);
```

Output:

```text
true

true

true
```

### Important

`instanceof` checks the prototype chain, not simply whether an object contains a property named `constructor`.

It can also produce unexpected results across different JavaScript realms, such as separate browser frames.

---

# 🧪 PART 11 — PRACTICAL ENGINEERING LABS

# 30. Practical Lab 1 — Shared Behaviour Using Prototypes

### Scenario

You need to create multiple employee objects.

Each employee has:

- Name.
- Department.
- Salary.

All employees need a common method to display their profile.

### Implementation

```javascript
function Employee(name, department, salary) {

    this.name = name;

    this.department = department;

    this.salary = salary;

}

Employee.prototype.displayProfile = function () {

    console.log(`Name: ${this.name}`);

    console.log(`Department: ${this.department}`);

    console.log(`Salary: ₹${this.salary}`);

};

const employee1 = new Employee(
    "Aman",
    "Engineering",
    50000
);

const employee2 = new Employee(
    "Rahul",
    "Testing",
    40000
);

employee1.displayProfile();

employee2.displayProfile();
```

### What Did We Achieve?

- Created objects using a constructor function.
- Stored individual data on instances.
- Shared behaviour using a prototype.
- Avoided defining a separate method for each employee.

---

# 31. Practical Lab 2 — Prototype-Based Inheritance

### Scenario

A software application manages different employee categories.

Create:

- Person.
- Developer.
- Designer.

### Implementation

```javascript
function Person(name, age) {

    this.name = name;

    this.age = age;

}

Person.prototype.displayInfo = function () {

    console.log(`Name: ${this.name}`);

    console.log(`Age: ${this.age}`);

};

function Developer(name, age, language) {

    Person.call(this, name, age);

    this.language = language;

}

Developer.prototype = Object.create(Person.prototype);

Developer.prototype.constructor = Developer;

Developer.prototype.writeCode = function () {

    console.log(`Writing ${this.language} code.`);

};

const developer = new Developer(
    "Aman",
    20,
    "JavaScript"
);

developer.displayInfo();

developer.writeCode();
```

Output:

```text
Name: Aman

Age: 20

Writing JavaScript code.
```

### Concepts Used

- Constructor functions.
- Prototype methods.
- `call()`.
- `Object.create()`.
- Prototype chain.
- Inheritance.

---

# 32. Practical Lab 3 — Property Lookup Experiment

### Scenario

Understand how JavaScript finds properties.

```javascript
const grandparent = {

    role: "Grandparent",

    greet() {

        console.log("Hello from grandparent.");

    }

};

const parent = Object.create(grandparent);

parent.department = "Engineering";

const child = Object.create(parent);

child.name = "Aman";
```

Now execute:

```javascript
console.log(child.name);

console.log(child.department);

console.log(child.role);

child.greet();
```

Output:

```text
Aman

Engineering

Grandparent

Hello from grandparent.
```

### Explanation

| Property | Found On |
|---|---|
| `name` | child |
| `department` | parent |
| `role` | grandparent |
| `greet()` | grandparent |

This is property lookup through the prototype chain.

---

# 33. Practical Lab 4 — Understanding Shared Prototype Methods

```javascript
function Student(name) {

    this.name = name;

}

Student.prototype.display = function () {

    console.log(this.name);

};

const student1 = new Student("Aman");

const student2 = new Student("Rahul");
```

Check:

```javascript
console.log(student1.display === student2.display);
```

Output:

```text
true
```

Both instances access the same function through their shared prototype.

Now:

```javascript
console.log(
    Object.hasOwn(student1, "display")
);
```

Output:

```text
false
```

This confirms that the method is inherited rather than owned directly by the instance.

---

# 🐛 PART 12 — DEBUGGING AND COMMON MISTAKES

# 34. Common Prototype Mistakes

## Mistake 1 — Confusing prototype and [[Prototype]]

Incorrect understanding:

```text
Student.prototype is the same property as student.[[Prototype]]
```

Correct:

```text
Student.prototype
        |
        v
The object used as student1's [[Prototype]]
```

They are related but different concepts.

## Mistake 2 — Replacing Prototype Without Restoring constructor

Consider:

```javascript
function Person() {}

function Student() {}

Student.prototype = Object.create(Person.prototype);
```

After replacement:

```javascript
console.log(Student.prototype.constructor === Student);
```

Output:

```text
false
```

The new prototype object inherits its `constructor` property from `Person.prototype`.

Correct:

```javascript
Student.prototype.constructor = Student;
```

## Mistake 3 — Confusing call() with Inheritance

```javascript
Person.call(this, name);
```

This initializes parent properties.

It does not establish the prototype chain.

You still need:

```javascript
Student.prototype = Object.create(Person.prototype);
```

## Mistake 4 — Using Object.setPrototypeOf() Everywhere

Repeatedly changing prototypes can affect engine optimizations.

Establish prototype relationships during object creation where possible.

## Mistake 5 — Assuming Inherited Methods Are Own Properties

```javascript
Object.hasOwn(student, "display");
```

May return `false` even when:

```javascript
student.display();
```

works successfully.

Why?

The method exists on the prototype.

## Mistake 6 — Incorrectly Enumerating Inherited Properties

`for...in` can include inherited enumerable string-keyed properties.

Example:

```javascript
const parent = {

    department: "CSE"

};

const child = Object.create(parent);

child.name = "Aman";

for (const key in child) {

    console.log(key);

}
```

Output:

```text
name

department
```

To restrict processing to own properties:

```javascript
for (const key in child) {

    if (Object.hasOwn(child, key)) {

        console.log(key);

    }

}
```

## Mistake 7 — Assuming instanceof Always Proves Origin

```javascript
object instanceof Constructor
```

checks the prototype chain.

It does not prove that the constructor directly created the object.

An object can have a matching prototype relationship established through other means.

---

# 🏢 PART 13 — HYPOTHETICAL INDUSTRY REALITY CHECK

# 35. Scenario: Shared Methods in a Large Application

Imagine a company develops a university management platform.

The system creates thousands of user objects:

- Students.
- Teachers.
- Administrators.
- Support staff.

Every user needs common methods:

- Display profile.
- Update contact details.
- Check account status.

### 🚨 Engineering Problem

Developers initially define the same methods separately on every object.

As the system grows:

- Duplicate implementations increase.
- Fixes must be repeated.
- Behaviour becomes inconsistent.
- Maintenance becomes harder.

### 🔍 Root Cause

Common functionality is being duplicated rather than shared.

### 🛠️ Improved Implementation

```javascript
function User(name, email) {

    this.name = name;

    this.email = email;

}

User.prototype.displayProfile = function () {

    console.log(`Name: ${this.name}`);

    console.log(`Email: ${this.email}`);

};

User.prototype.updateEmail = function (newEmail) {

    this.email = newEmail;

};

const user1 = new User(
    "Aman",
    "aman@example.com"
);

const user2 = new User(
    "Rahul",
    "rahul@example.com"
);

user1.displayProfile();

user2.displayProfile();
```

Both users share the same prototype methods.

### 🧪 Testing Strategy

| Test | Expected Behaviour |
|---|---|
| Create multiple users | Separate instances |
| Compare displayProfile references | Same shared function |
| Update one user's email | Other user's email unchanged |
| Check own displayProfile property | False |
| Check prototype relationship | True |
| Access inherited method | Works |

### Engineering Trade-Offs

Prototype sharing is useful, but not every method should automatically be placed on a prototype.

Consider:

- Whether behaviour is shared.
- Whether methods depend on instance state.
- Whether the design benefits from composition.
- Whether class syntax improves readability.
- Whether an object should expose a particular method.

### Career Connection

Prototype knowledge is useful when:

- Debugging JavaScript frameworks.
- Understanding class behaviour.
- Working with Node.js libraries.
- Building reusable components.
- Inspecting third-party APIs.
- Understanding JavaScript engine object behaviour.

**This is a hypothetical engineering scenario.**

---

# 📈 PART 14 — PERFORMANCE AND ENGINEERING CONSIDERATIONS

# 36. Why Prototype Sharing Matters

Consider two approaches.

### Approach A — Method Inside Constructor

```javascript
function Student(name) {

    this.name = name;

    this.display = function () {

        console.log(this.name);

    };

}
```

Each instance receives its own function property.

### Approach B — Method on Prototype

```javascript
function Student(name) {

    this.name = name;

}

Student.prototype.display = function () {

    console.log(this.name);

};
```

Instances share access to one prototype method.

### Comparison

| Constructor Method | Prototype Method |
|---|---|
| Function created per instance | Shared prototype function |
| Own property | Inherited property |
| Can be replaced per instance | Shared by default |
| More repeated function objects | Less method duplication |

### Important

Prototype methods are not automatically faster in every situation.

JavaScript engines use sophisticated optimizations.

Actual performance depends on:

- Object shapes.
- Access patterns.
- Engine implementation.
- Application workload.

Choose prototypes primarily for correct object modelling and maintainability, not based on an assumption that they always improve speed.

---

# 🎓 PART 15 — AKTU EXAMINATION PREPARATION

# 37. Important 2-Mark Questions

1. Define prototype in JavaScript.
2. What is `[[Prototype]]`?
3. What is the purpose of `Object.getPrototypeOf()`?
4. What is a constructor function?
5. What is the prototype property?
6. Define prototype chain.
7. What is `Object.create()`?
8. What is property shadowing?
9. Differentiate between own and inherited properties.
10. What is the purpose of `instanceof`?
11. What is `Object.hasOwn()`?
12. What is the purpose of `Object.setPrototypeOf()`?
13. What is prototype-based inheritance?
14. What is the constructor property?

# 38. Important 5-Mark Questions

1. Explain prototypes in JavaScript.
2. Explain constructor functions with examples.
3. Explain prototype-based inheritance.
4. Explain the prototype chain with a diagram.
5. Differentiate between `prototype` and `[[Prototype]]`.
6. Explain `Object.create()` with an example.
7. Explain property lookup through the prototype chain.
8. Differentiate between own and inherited properties.
9. Explain property shadowing.
10. Explain `instanceof` with an example.

# 39. Important 10-Mark Questions

1. Explain the JavaScript prototype system and prototype chain with suitable diagrams.
2. Explain prototype-based inheritance using constructor functions.
3. Explain the difference between class-based syntax and prototype-based inheritance in JavaScript.
4. Explain how JavaScript resolves object properties through the prototype chain.
5. Explain `Object.create()`, `Object.getPrototypeOf()` and `Object.setPrototypeOf()` with suitable examples.
6. Develop a JavaScript program demonstrating inheritance using constructor functions and prototypes.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark answer:

1. Write the definition.
2. Explain the prototype concept.
3. Draw the prototype chain diagram.
4. Explain constructor functions.
5. Demonstrate inheritance.
6. Write the program.
7. Show expected output.
8. Explain property lookup.

---

# 💼 PART 16 — INTERVIEW PREPARATION

# 40. Important Interview Questions

### Q1. What is a prototype in JavaScript?

An object that another object can delegate property and method lookups to.

### Q2. What is the prototype chain?

The sequence of prototype-linked objects JavaScript searches when resolving properties.

### Q3. What is the difference between prototype and [[Prototype]]?

`prototype` is an ordinary property on constructor functions, while `[[Prototype]]` is an object's internal prototype reference.

### Q4. What happens when we use new?

JavaScript creates an object, establishes its prototype relationship, executes the constructor with the new object as `this`, and returns the constructed object unless an object is explicitly returned.

### Q5. Why do we add methods to constructor prototypes?

To allow multiple instances to share method definitions rather than creating a separate method function for every instance.

### Q6. What is Object.create()?

It creates a new object with a specified prototype.

### Q7. What is property shadowing?

When an object defines its own property with the same name as an inherited property.

### Q8. What happens if a property is not found?

JavaScript searches the prototype chain until it finds the property or reaches `null`.

### Q9. What is the difference between in and Object.hasOwn()?

`in` checks own and inherited properties. `Object.hasOwn()` checks only own properties.

### Q10. What is instanceof?

An operator that checks whether a constructor's prototype appears in an object's prototype chain.

### Q11. Are JavaScript classes prototype-based?

Yes. Class methods are generally stored on the class prototype, and class inheritance uses prototype relationships.

### Q12. Does Object.setPrototypeOf() affect performance?

Changing prototypes dynamically can interfere with engine optimizations, so it should generally be avoided in performance-sensitive code.

### Q13. What is the purpose of Person.call(this, name)?

It invokes the parent constructor with the current object as `this`, initializing parent instance properties.

### Q14. Does call() establish inheritance?

No. It invokes a function with a specified `this` value. Prototype inheritance must be established separately.

### Q15. Why is the prototype chain terminated by null?

`null` indicates that there is no further prototype object to search.

---

# 🧠 PART 17 — KNOWLEDGE CHECK

# 41. Predict the Output

Do not execute these programs immediately.

Dry-run them first.

## Challenge 1 — Prototype Relationship

```javascript
const person = {

    greet() {

        console.log("Hello");

    }

};

const student = Object.create(person);

student.name = "Aman";

student.greet();

console.log(
    Object.getPrototypeOf(student) === person
);
```

Predict both outputs.

## Challenge 2 — Prototype Method Sharing

```javascript
function Student(name) {

    this.name = name;

}

Student.prototype.display = function () {

    console.log(this.name);

};

const s1 = new Student("Aman");

const s2 = new Student("Rahul");

console.log(s1.display === s2.display);

console.log(Object.hasOwn(s1, "display"));
```

Why are the two results different?

## Challenge 3 — Property Shadowing

```javascript
const parent = {

    role: "Human"

};

const child = Object.create(parent);

child.role = "Student";

console.log(child.role);

delete child.role;

console.log(child.role);
```

Explain the lookup process before and after deletion.

## Challenge 4 — Prototype Chain

```javascript
const first = {

    a: 10

};

const second = Object.create(first);

second.b = 20;

const third = Object.create(second);

third.c = 30;

console.log(third.a);

console.log(third.b);

console.log(third.c);
```

Identify where each property is stored.

## Challenge 5 — Constructor Inheritance

```javascript
function Person(name) {

    this.name = name;

}

Person.prototype.greet = function () {

    console.log("Hello " + this.name);

};

function Student(name, branch) {

    Person.call(this, name);

    this.branch = branch;

}

Student.prototype = Object.create(Person.prototype);

Student.prototype.constructor = Student;

const student = new Student("Aman", "CSE");

student.greet();

console.log(student.branch);
```

Explain:

1. What `Person.call()` does.
2. What `Object.create()` does.
3. Why `student.greet()` works.
4. Why the constructor property is restored.

## Challenge 6 — instanceof

```javascript
class Person {}

class Student extends Person {}

const student = new Student();

console.log(student instanceof Student);

console.log(student instanceof Person);

console.log(student instanceof Object);
```

Predict all outputs and explain the prototype chain.

## Challenge 7 — Missing Property

```javascript
const parent = {

    department: "CSE"

};

const child = Object.create(parent);

console.log("department" in child);

console.log(Object.hasOwn(child, "department"));
```

Why do these expressions produce different results?

---

# 🔴 PART 18 — ENGINEERING CHALLENGE

# 42. Build a Prototype-Based Employee Management System

Now implement an application without using JavaScript classes.

Use constructor functions and prototypes.

### Initial Requirement

Create a constructor:

```javascript
function Employee(name, department, salary) {

    // Your implementation

}
```

### Required Features

**1. Employee Creation**

Create multiple employee instances.

**2. Shared Methods**

Add these methods to `Employee.prototype`:

- `displayProfile()`
- `updateDepartment()`
- `calculateAnnualSalary()`

**3. Manager Inheritance**

Create:

```javascript
function Manager(name, department, salary, teamSize) {

    // Your implementation

}
```

Make `Manager` inherit from `Employee`.

**4. Manager-Specific Method**

Add:

```javascript
displayTeamInfo()
```

**5. Prototype Chain**

Verify:

```javascript
manager instanceof Manager;

manager instanceof Employee;
```

**6. Own Property Validation**

Check whether `displayProfile` exists directly on the manager instance.

**7. Shared Method Verification**

Verify that multiple employees access the same `displayProfile` function.

### Expected Architecture

```text
             Employee
                 |
          Employee.prototype
                 |
                 v
              Manager
                 |
          Manager.prototype
                 |
                 v
             manager1
```

More precisely, the instance-to-prototype chain should be:

```text
manager1
   |
   v
Manager.prototype
   |
   v
Employee.prototype
   |
   v
Object.prototype
   |
   v
null
```

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Create constructor function | Object creation |
| 🟡 Intermediate | Add prototype methods | Method sharing |
| 🟠 Advanced | Implement inheritance | Prototype chain |
| 🔴 Engineering | Complete employee system | Object modelling and debugging |

---

# 🧪 PART 19 — TESTING STRATEGY

# 43. Test Your Application

A professional implementation should verify:

| Test Case | Expected Behaviour |
|---|---|
| Create employee | Valid instance |
| Create manager | Valid derived instance |
| Access inherited method | Works |
| Access manager-specific method | Works |
| Update one employee | Other employee remains unchanged |
| Check shared method reference | Same function |
| Check own property | Prototype method is not own |
| Check instanceof Manager | True |
| Check instanceof Employee | True |
| Missing property | Undefined |
| Missing method invocation | TypeError |
| Delete shadowing property | Prototype property becomes visible |

### Debugging Tools

Use:

```javascript
Object.getPrototypeOf(object);
```

```javascript
Object.hasOwn(object, "property");
```

```javascript
Object.getOwnPropertyNames(object);
```

```javascript
object instanceof Constructor;
```

These help inspect object relationships.

---

# 📚 PART 20 — CHAPTER COMPLETION CHECKLIST

# 44. Completion Checklist

- [ ] I understand prototypes.
- [ ] I understand `[[Prototype]]`.
- [ ] I understand `prototype`.
- [ ] I can use `Object.getPrototypeOf()`.
- [ ] I understand `__proto__` is legacy.
- [ ] I can create constructor functions.
- [ ] I understand the `new` operator.
- [ ] I can add methods to prototypes.
- [ ] I understand constructor properties.
- [ ] I understand prototype chains.
- [ ] I understand property lookup.
- [ ] I can use `Object.create()`.
- [ ] I understand `Object.create(null)`.
- [ ] I understand own properties.
- [ ] I understand inherited properties.
- [ ] I understand property shadowing.
- [ ] I can use `Object.hasOwn()`.
- [ ] I understand `instanceof`.
- [ ] I can implement constructor-function inheritance.
- [ ] I understand `call()` in inheritance.
- [ ] I understand class syntax and prototypes.
- [ ] I can inspect prototype relationships.
- [ ] I completed practical labs.
- [ ] I attempted the knowledge check.
- [ ] I attempted the engineering challenge.

---

# 🚀 PART 21 — WHAT'S NEXT?

# CHAPTER 18 — ERROR HANDLING & DEBUGGING

We've now explored:

- JavaScript objects.
- Classes.
- Encapsulation.
- Inheritance.
- Polymorphism.
- Prototypes.
- Prototype chains.

But real software does not always execute successfully.

Applications encounter:

- Invalid user input.
- Network failures.
- Missing files.
- Unexpected values.
- Programming mistakes.
- Runtime exceptions.

A professional developer must know how to detect, understand and handle these situations.

### Upcoming Topics

1. Understanding JavaScript errors.
2. Syntax errors.
3. Runtime errors.
4. Logical errors.
5. Error objects.
6. `try` and `catch`.
7. `finally`.
8. `throw`.
9. Custom errors.
10. Error propagation.
11. Stack traces.
12. Browser debugging.
13. Node.js debugging.
14. Breakpoints.
15. Practical error-handling architecture.

🔥 **Internship Day 18:** Learning to diagnose failures, handle exceptions and debug JavaScript applications professionally.

---

> 💡 **Final Engineering Advice**
>
> Objects contain properties.
>
> Prototypes provide shared behaviour and delegation.
>
> `[[Prototype]]` establishes the internal prototype relationship.
>
> Constructor functions initialize instances.
>
> `Object.create()` creates objects with a specified prototype.
>
> The prototype chain enables inherited property lookup.
>
> `Object.hasOwn()` distinguishes own properties from inherited ones.
>
> JavaScript classes use the prototype system for instance-method inheritance.
>
> **Don't just learn how to use classes. Understand how JavaScript objects actually work.** 🚀
