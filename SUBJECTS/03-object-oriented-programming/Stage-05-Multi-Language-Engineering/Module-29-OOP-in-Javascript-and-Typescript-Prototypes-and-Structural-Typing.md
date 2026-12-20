# Module 29 — OOP in JavaScript and TypeScript: Prototypes and Structural Typing

> **Stage V — Multi-Language Engineering** 🧠  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module:** 29 of 48  
> **Technical Track:** JavaScript Object Model, Prototypes, Classes and TypeScript  
> **Professional Track:** Modern JavaScript/TypeScript Software Engineering  
> **Training Level:** L2 — Independent Feature Development  
> **Primary Languages:** JavaScript (ES2022+) and TypeScript  
> **Recommended Runtime:** Current Node.js LTS  
> **Recommended TypeScript:** Current stable TypeScript release  

---

# 1. Module Introduction 🎯

Imagine that you are building a university management application. 🏫

Your application needs to represent:

- Students.
- Teachers.
- Departments.
- Courses.
- Payments.
- Notifications.
- Authentication.
- Administrative services.

You could represent every student using separate variables:

```javascript
const student1Name = "Aman";
const student1Age = 20;
const student1Course = "Computer Science";

const student2Name = "Riya";
const student2Age = 19;
const student2Course = "Information Technology";
```

But imagine maintaining 10,000 students this way. 😵

You would have thousands of disconnected variables and duplicated logic.

Instead, we can represent each student as an object:

```javascript
const student = {
    name: "Aman",
    age: 20,
    course: "Computer Science",

    introduce() {
        console.log(`I am ${this.name}.`);
    }
};

student.introduce();
```

Output:

```text
I am Aman.
```

Now we have a meaningful entity that groups related information and behaviour. 🎉

But JavaScript has something particularly interesting about objects.

Unlike C++ and Java, JavaScript's traditional object model is fundamentally based on **prototypes**.

And TypeScript introduces another powerful idea: **structural typing**.

These two concepts are central to this module.

## What will you learn?

By completing this module, you should be able to:

1. Understand JavaScript's object model.
2. Explain how objects store properties and reference other objects.
3. Understand prototypes and prototype chains.
4. Create objects using object literals, constructors and classes.
5. Understand `this`, `new`, `constructor` and `super`.
6. Implement inheritance and polymorphism in JavaScript.
7. Use private fields, getters, setters and static members.
8. Understand property descriptors and object reflection.
9. Understand TypeScript's static type system.
10. Apply structural typing, interfaces and type aliases.
11. Use generics, unions, intersections and type narrowing.
12. Understand the differences between JavaScript and TypeScript.
13. Build maintainable applications using professional engineering workflows.

---

# 2. Prerequisites and Knowledge Connections 🔗

Before beginning, revise these earlier concepts.

| Earlier Module | Knowledge Required |
|---|---|
| Module 03 | Objects, identity, state and behaviour |
| Module 04 | Four pillars of OOP |
| Module 07 | Classes and objects |
| Module 08 | Encapsulation and access control |
| Module 19 | Inheritance |
| Module 20 | Interfaces and mixins |
| Module 21 | Composition and relationships |
| Module 22 | Compile-time and runtime polymorphism |
| Module 24 | Abstraction and interface-based design |

You should also understand:

- Variables and functions.
- Arrays and objects.
- Conditional statements.
- Loops.
- Basic HTML and web concepts.
- Basic programming in C++ or Java.

**Important:** You do not need to be an expert in JavaScript before starting this module. We will construct the concepts from the ground up. 🌱

---

# 3. JavaScript and TypeScript: Understanding the Ecosystem 🌐

First, we need to distinguish two technologies that are frequently used together.

## 3.1 What is JavaScript?

JavaScript is a high-level, dynamically typed, multi-paradigm programming language.

It supports:

- Object-oriented programming.
- Functional programming.
- Procedural programming.
- Event-driven programming.
- Asynchronous programming.

JavaScript is widely used for:

- Frontend web development.
- Backend development.
- Desktop applications.
- Mobile applications.
- Browser extensions.
- Serverless applications.
- Developer tooling.

Examples of technologies built around JavaScript include:

- React.
- Node.js.
- Express.
- Vue.
- Angular.
- Electron.
- Next.js.

## 3.2 What is TypeScript?

TypeScript is a programming language built on JavaScript that adds a static type system.

Consider this JavaScript function:

```javascript
function add(a, b) {
    return a + b;
}

console.log(add(10, 20));
console.log(add("Hello ", "World"));
```

JavaScript permits both operations.

But what if our function is intended to add numbers only?

TypeScript allows us to express that requirement:

```typescript
function add(a: number, b: number): number {
    return a + b;
}

console.log(add(10, 20));
```

Now this call produces a type-checking error:

```typescript
add("Hello", "World");
```

The compiler identifies that the supplied arguments do not match the declared types.

## 3.3 JavaScript versus TypeScript

| Feature | JavaScript | TypeScript |
|---|---|---|
| Type system | Dynamic | Static type checking |
| Compilation | Usually executed by runtime engines | Transpiled or compiled into JavaScript |
| Type annotations | No built-in TypeScript-style annotations | Supported |
| Interfaces | No native TypeScript-style interfaces | Supported |
| Type aliases | No | Yes |
| Runtime | JavaScript engine | JavaScript engine |
| Prototypes | Yes | Yes, through JavaScript |
| Classes | Yes | Yes |
| Generics | No native static generics | Supported |
| Runtime type checking | JavaScript operations | JavaScript operations |
| Browser execution | Directly supported | Compiled output executes |

### The most important distinction

TypeScript does not replace JavaScript's runtime object model.

TypeScript adds a compile-time type system, but the resulting program still runs as JavaScript.

```text
       TypeScript Source
              |
              v
       Type Checking
              |
              v
       TypeScript Compiler
              |
              v
        JavaScript Output
              |
              v
       JavaScript Runtime
              |
              v
       Program Execution
```

For example:

```typescript
interface Student {
    name: string;
    age: number;
}

const student: Student = {
    name: "Aman",
    age: 20
};
```

The interface describes the expected structure during type checking.

It is not automatically converted into a runtime class or object constructor.

**Remember:** TypeScript types are primarily compile-time information, not automatic runtime validation. 🧠

---

# 4. Understanding the JavaScript Object Model 🧩

Before understanding classes, we must understand what an object actually is.

## 4.1 What is an object?

An object is a collection of properties associated with a particular identity.

A property can contain:

- A primitive value.
- A reference to another object.
- A function.
- An accessor.
- Other property-related metadata.

Example:

```javascript
const student = {
    name: "Aman",
    age: 20,
    isEnrolled: true
};
```

Conceptual representation:

```text
               STUDENT OBJECT
          +----------------------+
          | name       "Aman"    |
          | age        20        |
          | isEnrolled true      |
          +----------------------+
```

The object groups related data together.

## 4.2 Properties and methods

Consider:

```javascript
const car = {
    brand: "Toyota",
    speed: 120,

    accelerate() {
        this.speed += 20;
    }
};
```

Here:

- `brand` is a data property.
- `speed` is a data property.
- `accelerate` is a method.

A method is a function stored as an object property.

```javascript
car.accelerate();

console.log(car.speed);
```

Output:

```text
140
```

## 4.3 Objects are reference values

Consider:

```javascript
const studentA = {
    name: "Aman"
};

const studentB = studentA;

studentB.name = "Riya";

console.log(studentA.name);
```

Output:

```text
Riya
```

Why?

Because both variables refer to the same object.

```text
 studentA --------+
                  |
                  v
            +-----------+
            |  OBJECT   |
            | name:Riya |
            +-----------+
                  ^
                  |
 studentB --------+
```

Assigning an object to another variable does not automatically create an independent copy.

It copies the reference value.

## 4.4 Object identity

Two objects may contain identical data but still be different objects.

```javascript
const a = {
    name: "Aman"
};

const b = {
    name: "Aman"
};

console.log(a === b);
```

Output:

```text
false
```

Why?

Because they are two distinct object identities.

```text
       OBJECT A              OBJECT B
    +-------------+       +-------------+
    | name: Aman  |       | name: Aman  |
    +-------------+       +-------------+
           ^                     ^
           |                     |
           a                     b
```

They have equal-looking properties, but they are not the same object.

## 4.5 Primitive values versus objects

JavaScript has seven primitive types:

1. String.
2. Number.
3. BigInt.
4. Boolean.
5. Undefined.
6. Symbol.
7. Null.

Objects are non-primitive values.

Example:

```javascript
const age = 20;
const student = {
    name: "Aman"
};
```

The variable `age` holds a primitive number value.

The variable `student` holds a reference to an object.

**Important distinction:** JavaScript's primitive values and object references have different assignment and equality behaviour.

---

# 5. The Big Concept: Prototypes 🧬

This is the heart of Module 29.

JavaScript uses prototype-based inheritance.

Let's understand this with an analogy.

## 5.1 The inheritance library analogy

Imagine a university has a central library of common facilities.

Every department can access the library rather than creating a separate copy of every shared resource. 📚

For example:

```text
             UNIVERSITY LIBRARY
             +----------------+
             | issueBook()    |
             | returnBook()   |
             | searchBook()   |
             +----------------+
                     ^
                     |
          +----------+----------+
          |                     |
          v                     v
    COMPUTER SCIENCE       MATHEMATICS
    +-------------+        +-------------+
    | department  |        | department  |
    +-------------+        +-------------+
```

JavaScript prototypes work through a related mechanism.

An object can have an internal link to another object.

That linked object is called its **prototype**.

If a property is not found directly on the original object, JavaScript can look for it on the prototype.

## 5.2 What is a prototype?

A prototype is an object from which another object can inherit properties and methods through its prototype chain.

Example:

```javascript
const personPrototype = {
    introduce() {
        console.log("Hello, I am a person.");
    }
};

const student = Object.create(personPrototype);

student.name = "Aman";

student.introduce();
```

Output:

```text
Hello, I am a person.
```

Notice something interesting:

We never defined `introduce()` directly inside `student`.

JavaScript found it through the prototype relationship.

## 5.3 Visualising the prototype relationship

```text
           personPrototype
          +------------------+
          | introduce()      |
          +------------------+
                   ^
                   |
             [[Prototype]]
                   |
                   |
               student
          +------------------+
          | name = "Aman"    |
          +------------------+
```

The arrow represents a conceptual prototype link.

The internal mechanism is called `[[Prototype]]`.

It is an internal object property, not an ordinary property that you normally assign directly.

## 5.4 Accessing a prototype

Use:

```javascript
Object.getPrototypeOf(student);
```

To create an object with a specific prototype:

```javascript
const child = Object.create(personPrototype);
```

Avoid using the legacy `__proto__` accessor in new code.

Prefer:

- `Object.getPrototypeOf()`.
- `Object.setPrototypeOf()` when truly necessary.
- `Object.create()`.

Changing an object's prototype dynamically can have performance implications, so prototype relationships should generally be established during object creation.

---

# 6. The Prototype Chain 🔗

A prototype chain is a sequence of prototype links followed during property lookup.

Let's understand it using a three-level hierarchy.

```text
           Object.prototype
                  |
                  |
             Animal.prototype
                  |
                  |
              dog object
```

Suppose:

```javascript
const animal = {
    eat() {
        console.log("Eating...");
    }
};

const dog = Object.create(animal);

dog.bark = function () {
    console.log("Woof!");
};

dog.bark();
dog.eat();
```

Output:

```text
Woof!
Eating...
```

How did `dog.eat()` work?

JavaScript performed a property lookup.

### Property lookup process

When JavaScript evaluates:

```javascript
dog.eat();
```

It follows these steps:

1. Search for `eat` directly on `dog`.
2. If absent, search the prototype of `dog`.
3. Find `eat` on `animal`.
4. Retrieve the function.
5. Call the function with `dog` as the method receiver.

Conceptual visualisation:

```text
       PROPERTY LOOKUP: eat()

       +-------------------+
       |     dog object    |
       |                   |
       | bark()            |
       +-------------------+
                |
                | Not found
                v
       +-------------------+
       | animal prototype  |
       |                   |
       | eat()  FOUND!     |
       +-------------------+
                |
                v
             Execute
```

If the property is not found anywhere in the chain, the result is `undefined`.

The chain eventually reaches `null`.

## 6.1 Prototype chain example

```javascript
const animal = {
    alive: true
};

const mammal = Object.create(animal);

mammal.hasFur = true;

const dog = Object.create(mammal);

dog.name = "Bruno";

console.log(dog.name);
console.log(dog.hasFur);
console.log(dog.alive);
```

Output:

```text
Bruno
true
true
```

The lookup chain is:

```text
dog
 |
 v
mammal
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

## 6.2 Shadowing inherited properties

Suppose a prototype contains a property called `name`.

An object can define its own property with the same name.

```javascript
const parent = {
    name: "Parent"
};

const child = Object.create(parent);

child.name = "Child";

console.log(child.name);
console.log(parent.name);
```

Output:

```text
Child
Parent
```

The child's own property takes precedence.

This is called **property shadowing**.

## 6.3 `in` versus `Object.hasOwn()`

Consider:

```javascript
const parent = {
    role: "Administrator"
};

const user = Object.create(parent);

user.name = "Aman";
```

Check:

```javascript
console.log("name" in user);
console.log("role" in user);

console.log(Object.hasOwn(user, "name"));
console.log(Object.hasOwn(user, "role"));
```

Output:

```text
true
true
true
false
```

Explanation:

| Operation | Checks |
|---|---|
| `"property" in object` | Own properties and inherited properties |
| `Object.hasOwn(object, "property")` | Only own properties |

This distinction matters when working with configuration objects, dictionaries and user-supplied data.

---

# 7. Constructor Functions: OOP Before Modern Classes 🏗️

JavaScript supported constructor functions before the modern `class` syntax was introduced.

A constructor function is an ordinary function intended to create and initialise objects when called with `new`.

Example:

```javascript
function Student(name, age) {
    this.name = name;
    this.age = age;
}

const student1 = new Student("Aman", 20);
const student2 = new Student("Riya", 19);

console.log(student1.name);
console.log(student2.name);
```

Output:

```text
Aman
Riya
```

## 7.1 Understanding `new`

When JavaScript executes:

```javascript
const student = new Student("Aman", 20);
```

The conceptual process is:

1. Create a new object.
2. Connect its prototype to `Student.prototype`.
3. Call `Student` with the new object as `this`.
4. Use the returned object if the constructor explicitly returns an object; otherwise use the newly created object.

Visualisation:

```text
           new Student()
                 |
                 v
        Create a new object
                 |
                 v
      Link to Student.prototype
                 |
                 v
       Execute constructor with
          this = new object
                 |
                 v
        Return the new object
```

This is a conceptual model of the ordinary `new` operation; constructor return behaviour has additional rules.

## 7.2 Constructor function versus prototype methods

Consider:

```javascript
function Student(name) {
    this.name = name;

    this.introduce = function () {
        console.log(`I am ${this.name}`);
    };
}
```

Every instance receives its own `introduce` function property.

That can be unnecessary duplication.

A better approach is:

```javascript
function Student(name) {
    this.name = name;
}

Student.prototype.introduce = function () {
    console.log(`I am ${this.name}`);
};
```

Now instances can share the method through their prototype.

```javascript
const s1 = new Student("Aman");
const s2 = new Student("Riya");

s1.introduce();
s2.introduce();
```

Conceptual structure:

```text
            Student.prototype
          +---------------------+
          | introduce()         |
          +---------------------+
                ^       ^
                |       |
                |       |
             Student  Student
             object   object
```

This is a fundamental JavaScript object-model pattern.

---

# 8. JavaScript Classes: Modern OOP Syntax 🧱

Modern JavaScript introduced class syntax in ECMAScript 2015.

A class provides a clearer syntax for defining objects and prototype-based relationships.

Example:

```javascript
class Student {
    constructor(name, age) {
        this.name = name;
        this.age = age;
    }

    introduce() {
        console.log(`I am ${this.name}.`);
    }
}

const student = new Student("Aman", 20);

student.introduce();
```

Output:

```text
I am Aman.
```

## 8.1 Understanding class components

```javascript
class Student {

    // Constructor
    constructor(name, age) {
        this.name = name;
        this.age = age;
    }

    // Instance method
    introduce() {
        console.log(this.name);
    }
}
```

| Component | Purpose |
|---|---|
| `class` | Declares a class |
| `Student` | Class name |
| `constructor()` | Initialises a newly created instance |
| `this.name` | Instance property |
| `introduce()` | Instance method |
| `new` | Creates a new instance |

## 8.2 Classes are built on prototypes

This is one of the most important JavaScript facts.

JavaScript classes are not a completely separate classical object system.

They are built on JavaScript's prototype-based object model.

Consider:

```javascript
class Student {
    introduce() {
        console.log("Hello!");
    }
}

const student = new Student();

console.log(
    Object.getPrototypeOf(student) === Student.prototype
);
```

Output:

```text
true
```

The instance's prototype is `Student.prototype`.

A class method is normally defined on the class's prototype, rather than copied as a separate own method onto every instance.

## 8.3 Class methods versus instance properties

```javascript
class Student {
    university = "AKTU";

    constructor(name) {
        this.name = name;
    }

    introduce() {
        console.log(this.name);
    }
}

const s1 = new Student("Aman");
const s2 = new Student("Riya");

console.log(s1.university);
console.log(s2.university);

console.log(s1.introduce === s2.introduce);
```

Output:

```text
AKTU
AKTU
true
```

Here:

- `university` is an instance field.
- `introduce()` is a shared prototype method.

The two instances have separate field values but share the same method function.

---

# 9. The `this` Keyword: The Most Misunderstood JavaScript Concept 🎭

In JavaScript, `this` generally depends on how a function is called.

It is not simply determined by where the function was written.

Let's understand.

## 9.1 `this` inside an object method

```javascript
const student = {
    name: "Aman",

    introduce() {
        console.log(this.name);
    }
};

student.introduce();
```

Output:

```text
Aman
```

Here, `this` refers to the object used as the method receiver.

## 9.2 Losing the method receiver

```javascript
const student = {
    name: "Aman",

    introduce() {
        console.log(this.name);
    }
};

const fn = student.introduce;

fn();
```

In strict mode, a plain function call has `this` equal to `undefined`.

Therefore, accessing `this.name` throws a `TypeError`.

This is a common bug when passing object methods as callbacks.

## 9.3 Using `call()`

```javascript
function introduce() {
    console.log(this.name);
}

const student = {
    name: "Aman"
};

introduce.call(student);
```

Output:

```text
Aman
```

`call()` invokes the function with a specified `this` value.

## 9.4 `apply()`

```javascript
function introduce(course, year) {
    console.log(
        `${this.name} studies ${course} in year ${year}.`
    );
}

const student = {
    name: "Aman"
};

introduce.apply(student, ["CSE", 2]);
```

Output:

```text
Aman studies CSE in year 2.
```

`apply()` accepts arguments as an array-like collection.

## 9.5 `bind()`

```javascript
function introduce() {
    console.log(this.name);
}

const student = {
    name: "Aman"
};

const boundFunction = introduce.bind(student);

boundFunction();
```

Output:

```text
Aman
```

`bind()` creates a new function with a predetermined `this` value.

## 9.6 Arrow functions and lexical `this`

Arrow functions do not create their own `this`.

Instead, they capture `this` from their surrounding lexical environment.

Example:

```javascript
const student = {
    name: "Aman",

    introduceLater() {
        const callback = () => {
            console.log(this.name);
        };

        callback();
    }
};

student.introduceLater();
```

Output:

```text
Aman
```

The arrow function uses the surrounding method's `this`.

### Important comparison

| Function | `this` behaviour |
|---|---|
| Ordinary function | Determined by invocation |
| Object method | Usually the receiver object |
| Constructor called with `new` | New instance |
| Arrow function | Captured from surrounding scope |
| Bound function | Bound according to `bind()` |
| Class method | Dynamic receiver, like an ordinary method |

**Golden rule:** Do not use arrow functions as ordinary prototype methods when you need a dynamically determined `this`. 🚨

---

# 10. Encapsulation and Access Control in JavaScript 🔐

Encapsulation means keeping related state and behaviour together while controlling how the internal state can be accessed or changed.

JavaScript offers several mechanisms.

## 10.1 Public properties

```javascript
class Student {
    constructor(name) {
        this.name = name;
    }
}

const student = new Student("Aman");

console.log(student.name);
```

The property is publicly accessible.

## 10.2 Private fields

Modern JavaScript supports private class elements using `#`.

```javascript
class BankAccount {
    #balance = 0;

    deposit(amount) {
        if (amount <= 0) {
            throw new Error("Amount must be positive.");
        }

        this.#balance += amount;
    }

    getBalance() {
        return this.#balance;
    }
}

const account = new BankAccount();

account.deposit(500);

console.log(account.getBalance());
```

Output:

```text
500
```

This will fail:

```javascript
console.log(account.#balance);
```

Private fields are restricted by JavaScript's language-level private-field rules.

They are not merely naming conventions.

## 10.3 Private versus underscore properties

A common convention is:

```javascript
class Student {
    constructor(name) {
        this._name = name;
    }
}
```

The underscore suggests that a property is intended for internal use.

However, `_name` is still publicly accessible.

Compare:

| Mechanism | Actual privacy |
|---|---|
| `name` | Public |
| `_name` | Convention only |
| `#name` | Language-enforced private field |

## 10.4 Getters and setters

Getters and setters allow controlled property access.

```javascript
class Student {
    #age;

    constructor(age) {
        this.age = age;
    }

    get age() {
        return this.#age;
    }

    set age(value) {
        if (value < 0) {
            throw new Error("Age cannot be negative.");
        }

        this.#age = value;
    }
}

const student = new Student(20);

console.log(student.age);

student.age = 21;

console.log(student.age);
```

Output:

```text
20
21
```

Notice that:

```javascript
student.age
```

looks like a property access, but the getter executes.

### Why are getters and setters useful?

They allow us to:

- Validate incoming values.
- Protect invariants.
- Compute values dynamically.
- Control access to internal state.
- Change implementation without changing the public API.

However, do not create getters and setters automatically for every field.

A good API exposes only the operations that callers genuinely need.

---

# 11. Static Members and Class-Level Behaviour ⚙️

Sometimes a property or method belongs to the class itself rather than an individual instance.

These are called static members.

Example:

```javascript
class Student {
    static university = "AKTU";

    constructor(name) {
        this.name = name;
    }

    static getUniversity() {
        return Student.university;
    }
}

console.log(Student.university);
console.log(Student.getUniversity());
```

Output:

```text
AKTU
AKTU
```

A static method is called on the class:

```javascript
Student.getUniversity();
```

Not normally on an instance:

```javascript
const student = new Student("Aman");

student.getUniversity(); // TypeError
```

## 11.1 Static versus instance members

| Feature | Static | Instance |
|---|---|---|
| Belongs to | Class constructor | Individual object |
| Accessed through | Class name | Instance |
| `this` | Depends on static call receiver | Depends on instance call receiver |
| Typical purpose | Shared class-level operations | Object-specific behaviour |

## 11.2 Static blocks

JavaScript also supports static initialization blocks.

```javascript
class Configuration {
    static version;

    static {
        Configuration.version = "1.0.0";
    }
}

console.log(Configuration.version);
```

Static blocks are useful when static initialization requires multiple statements or controlled logic.

---

# 12. Inheritance in JavaScript 🧬

Inheritance allows one class to extend another class.

Example:

```javascript
class Animal {
    eat() {
        console.log("Animal is eating.");
    }
}

class Dog extends Animal {
    bark() {
        console.log("Dog is barking.");
    }
}

const dog = new Dog();

dog.eat();
dog.bark();
```

Output:

```text
Animal is eating.
Dog is barking.
```

The `Dog` class inherits accessible behaviour from `Animal`.

## 12.1 Visualising class inheritance

```text
             Animal
          +------------+
          | eat()      |
          +------------+
                ^
                |
              extends
                |
                |
               Dog
          +------------+
          | bark()     |
          +------------+
```

The relationship is:

```text
Dog IS AN Animal
```

This is an IS-A relationship.

## 12.2 Constructor inheritance

```javascript
class Animal {
    constructor(name) {
        this.name = name;
    }
}

class Dog extends Animal {
    constructor(name, breed) {
        super(name);
        this.breed = breed;
    }
}

const dog = new Dog("Bruno", "Labrador");

console.log(dog.name);
console.log(dog.breed);
```

Output:

```text
Bruno
Labrador
```

## 12.3 Understanding `super()`

`super()` calls the parent class constructor.

In a derived class constructor, `super()` must be called before accessing `this`.

Incorrect:

```javascript
class Dog extends Animal {
    constructor(name) {
        this.name = name;
        super(name);
    }
}
```

Correct:

```javascript
class Dog extends Animal {
    constructor(name) {
        super(name);
    }
}
```

## 12.4 Method overriding

A child class can provide its own implementation of an inherited method.

```javascript
class Animal {
    speak() {
        console.log("Animal makes a sound.");
    }
}

class Dog extends Animal {
    speak() {
        console.log("Woof!");
    }
}

const dog = new Dog();

dog.speak();
```

Output:

```text
Woof!
```

The child method overrides the inherited method.

## 12.5 Calling the parent implementation

```javascript
class Animal {
    speak() {
        console.log("Generic animal sound.");
    }
}

class Dog extends Animal {
    speak() {
        super.speak();

        console.log("Woof!");
    }
}

new Dog().speak();
```

Output:

```text
Generic animal sound.
Woof!
```

## 12.6 JavaScript inheritance is prototype-based

With:

```javascript
class Dog extends Animal {
}
```

JavaScript establishes two important prototype relationships:

1. `Dog.prototype` inherits from `Animal.prototype`.
2. The `Dog` constructor function inherits from the `Animal` constructor function.

Conceptually:

```text
        Animal Constructor
                ^
                |
                |
         Dog Constructor


        Animal.prototype
                ^
                |
                |
          Dog.prototype
                ^
                |
                |
             dog object
```

The first relationship supports inherited static members.

The second supports inherited instance methods.

---

# 13. Polymorphism in JavaScript 🎭

Polymorphism means that a common operation can produce different behaviour depending on the actual object involved.

Example:

```javascript
class Animal {
    speak() {
        console.log("Some sound");
    }
}

class Dog extends Animal {
    speak() {
        console.log("Woof!");
    }
}

class Cat extends Animal {
    speak() {
        console.log("Meow!");
    }
}

function makeSound(animal) {
    animal.speak();
}

makeSound(new Dog());
makeSound(new Cat());
```

Output:

```text
Woof!
Meow!
```

The function does not need to know the exact class of the supplied object.

It only needs an object that provides the expected behaviour.

## 13.1 Duck typing

JavaScript is dynamically typed and commonly uses duck typing.

The idea:

> If an object behaves like the thing we need, we can use it without requiring it to belong to a particular class.

Example:

```javascript
const printer = {
    print() {
        console.log("Printing document...");
    }
};

const pdfPrinter = {
    print() {
        console.log("Printing PDF...");
    }
};

function executePrinting(device) {
    device.print();
}

executePrinting(printer);
executePrinting(pdfPrinter);
```

Both objects work because they provide a `print()` method.

No shared base class is required.

## 13.2 Runtime polymorphism versus duck typing

These ideas are related but not identical.

- Runtime polymorphism describes selecting behaviour at runtime based on the actual object or dispatch mechanism.
- Duck typing describes accepting an object based on the operations it supports rather than its declared nominal type.

JavaScript frequently combines both.

---

# 14. Composition over Inheritance 🧱

Inheritance is powerful, but it should not be used for every relationship.

Imagine a car.

A car:

- Has an engine.
- Has wheels.
- Has a transmission.
- Has a navigation system.

A car is not an engine.

It has an engine.

This is a HAS-A relationship.

```javascript
class Engine {
    start() {
        console.log("Engine started.");
    }
}

class Car {
    constructor(engine) {
        this.engine = engine;
    }

    startCar() {
        this.engine.start();

        console.log("Car is ready.");
    }
}

const engine = new Engine();
const car = new Car(engine);

car.startCar();
```

Output:

```text
Engine started.
Car is ready.
```

Visualisation:

```text
             CAR
       +-------------+
       | startCar()  |
       +-------------+
              |
              | has
              v
           ENGINE
       +-------------+
       | start()     |
       +-------------+
```

Composition allows components to be combined without creating deep inheritance hierarchies.

### When to use inheritance

Use inheritance when:

- There is a genuine IS-A relationship.
- The subtype can safely substitute for the parent.
- The hierarchy represents stable domain concepts.
- Shared behaviour is genuinely appropriate.

### When to use composition

Use composition when:

- A class needs another component's behaviour.
- Components should be independently replaceable.
- The relationship is HAS-A.
- Different combinations of behaviour are needed.
- Inheritance would create unnecessary coupling.

**Professional rule:** Prefer composition when it provides a simpler and more flexible design. 🚀

---

# 15. JavaScript Property Descriptors 🔍

JavaScript properties contain more information than just a name and value.

A property descriptor describes how a property behaves.

Consider:

```javascript
const student = {
    name: "Aman"
};

console.log(
    Object.getOwnPropertyDescriptor(student, "name")
);
```

A typical result is:

```javascript
{
    value: "Aman",
    writable: true,
    enumerable: true,
    configurable: true
}
```

## 15.1 Descriptor properties

| Descriptor | Meaning |
|---|---|
| `value` | Stored property value |
| `writable` | Whether the value can be changed |
| `enumerable` | Whether the property appears in common enumeration operations |
| `configurable` | Whether the property can be deleted or its descriptor reconfigured, subject to language rules |

## 15.2 Changing a descriptor

```javascript
const student = {};

Object.defineProperty(student, "id", {
    value: 101,
    writable: false,
    enumerable: true,
    configurable: false
});

console.log(student.id);
```

Output:

```text
101
```

The property cannot be reassigned normally because it is non-writable.

## 15.3 Data descriptors and accessor descriptors

JavaScript supports two major descriptor categories.

**Data descriptor:**

```javascript
{
    value: 100,
    writable: true
}
```

**Accessor descriptor:**

```javascript
{
    get() {
        return 100;
    },

    set(value) {
        console.log(value);
    }
}
```

A property cannot simultaneously be both a data descriptor and an accessor descriptor.

## 15.4 Useful reflection methods

```javascript
Object.keys(object);

Object.values(object);

Object.entries(object);

Object.getOwnPropertyNames(object);

Object.getOwnPropertyDescriptor(object, "name");

Reflect.ownKeys(object);
```

These methods are useful when inspecting objects, building frameworks and implementing reusable libraries.

---

# 16. Object Creation and Object Utility Methods 🛠️

JavaScript provides several mechanisms for creating and manipulating objects.

## 16.1 Object literals

```javascript
const student = {
    name: "Aman",
    age: 20
};
```

This is the simplest and most common way to create an ordinary object.

## 16.2 `Object.create()`

```javascript
const prototype = {
    greet() {
        console.log("Hello!");
    }
};

const user = Object.create(prototype);

user.name = "Aman";

user.greet();
```

Creates an object with the supplied prototype.

## 16.3 `Object.assign()`

```javascript
const source = {
    name: "Aman",
    age: 20
};

const target = {};

Object.assign(target, source);

console.log(target);
```

`Object.assign()` copies enumerable own properties from source objects to a target.

It performs a shallow copy.

## 16.4 Spread syntax

```javascript
const original = {
    name: "Aman",
    age: 20
};

const copy = {
    ...original
};
```

This also creates a shallow copy of enumerable own properties.

## 16.5 Shallow copy versus deep copy

Consider:

```javascript
const original = {
    name: "Aman",

    address: {
        city: "Delhi"
    }
};

const copy = {
    ...original
};

copy.address.city = "Lucknow";

console.log(original.address.city);
```

Output:

```text
Lucknow
```

Why?

Because the nested `address` object is shared.

```text
 original ------+
                |
                v
          address object
          +-------------+
          | city        |
          | Lucknow     |
          +-------------+
                ^
                |
 copy ----------+
```

A shallow copy copies the top-level property values, including references.

For supported data structures, `structuredClone()` can create a deeper clone:

```javascript
const deepCopy = structuredClone(original);
```

However, `structuredClone()` does not support every possible JavaScript value or preserve every custom object behaviour.

It is not a universal replacement for domain-specific cloning.

---

# 17. Object Immutability and Freezing 🧊

Sometimes we want to prevent an object from being modified.

JavaScript provides:

```javascript
Object.preventExtensions(object);

Object.seal(object);

Object.freeze(object);
```

## 17.1 `preventExtensions()`

Prevents adding new own properties.

Existing properties may still be changed or deleted depending on their descriptors.

## 17.2 `seal()`

Prevents adding or deleting properties and makes own properties non-configurable.

Writable properties may still be changed.

## 17.3 `freeze()`

Prevents extensions and makes own data properties non-writable and non-configurable.

Example:

```javascript
const settings = {
    theme: "dark"
};

Object.freeze(settings);

settings.theme = "light";

console.log(settings.theme);
```

In strict mode, the assignment to a frozen data property throws a `TypeError`.

Outside strict mode, it generally fails silently.

## 17.4 Shallow freezing

Important:

```javascript
const settings = {
    theme: "dark",

    display: {
        brightness: 80
    }
};

Object.freeze(settings);

settings.display.brightness = 100;

console.log(settings.display.brightness);
```

Output:

```text
100
```

Why?

`Object.freeze()` is shallow.

The nested `display` object remains mutable.

For deep immutability, all relevant nested objects must also be protected, or the application should use a suitable immutable data model.

---

# 18. JavaScript Modules and Encapsulation 📦

A module is a reusable unit of code.

Modern JavaScript supports ECMAScript Modules, commonly called ESM.

## 18.1 Named exports

`Student.js`:

```javascript
export class Student {
    constructor(name) {
        this.name = name;
    }
}
```

`app.js`:

```javascript
import { Student } from "./Student.js";

const student = new Student("Aman");

console.log(student.name);
```

## 18.2 Default exports

`Student.js`:

```javascript
export default class Student {
    constructor(name) {
        this.name = name;
    }
}
```

`app.js`:

```javascript
import Student from "./Student.js";
```

## 18.3 Named versus default exports

| Named export | Default export |
|---|---|
| Multiple per module | One default export |
| Imported using exported name | Imported using chosen local name |
| Curly braces generally used | No curly braces required for default import |

## 18.4 Module-level private state

```javascript
let connectionCount = 0;

export function connect() {
    connectionCount++;

    console.log("Connected:", connectionCount);
}
```

The variable `connectionCount` is not exported.

Other modules cannot directly access it through the module's public exports.

This is another useful encapsulation mechanism.

---

# 19. Understanding TypeScript's Type System 🧠

Now we move from JavaScript's dynamic runtime model to TypeScript's static type system.

The goal is to detect many programming mistakes before executing the application.

## 19.1 Basic types

```typescript
let name: string = "Aman";

let age: number = 20;

let isStudent: boolean = true;
```

TypeScript can often infer types:

```typescript
let university = "AKTU";
```

The compiler infers:

```typescript
let university: string;
```

## 19.2 Arrays

```typescript
let marks: number[] = [85, 90, 95];

let names: Array<string> = [
    "Aman",
    "Riya",
    "Rahul"
];
```

Both are valid array type notations.

## 19.3 Tuples

A tuple represents an array with a known position-based type structure.

```typescript
let student: [string, number] = [
    "Aman",
    20
];
```

The first element is a string and the second is a number.

## 19.4 Enums

```typescript
enum Status {
    Pending,
    Approved,
    Rejected
}

let currentStatus: Status = Status.Approved;
```

Enums provide named sets of values.

However, string literal unions are often a simpler alternative:

```typescript
type Status =
    | "pending"
    | "approved"
    | "rejected";
```

---

# 20. Type Aliases and Interfaces 📐

Two commonly used TypeScript features are `type` and `interface`.

Both can describe object shapes, but they have different capabilities and declaration behaviours.

## 20.1 Type aliases

```typescript
type Student = {
    name: string;
    age: number;
    course: string;
};
```

Usage:

```typescript
const student: Student = {
    name: "Aman",
    age: 20,
    course: "CSE"
};
```

## 20.2 Interfaces

```typescript
interface Student {
    name: string;
    age: number;
    course: string;
}
```

Usage:

```typescript
const student: Student = {
    name: "Aman",
    age: 20,
    course: "CSE"
};
```

Both describe the expected object structure.

## 20.3 Interface methods

```typescript
interface Printable {
    print(): void;
}

class Report implements Printable {
    print(): void {
        console.log("Printing report...");
    }
}
```

The class must satisfy the interface contract.

## 20.4 Extending interfaces

```typescript
interface Person {
    name: string;
}

interface Student extends Person {
    rollNumber: number;
}
```

A `Student` now requires both properties.

## 20.5 Extending type aliases through intersections

```typescript
type Person = {
    name: string;
};

type Student = Person & {
    rollNumber: number;
};
```

The `&` operator creates an intersection type.

## 20.6 Interface versus type alias

| Feature | Interface | Type Alias |
|---|---|---|
| Object shape | Yes | Yes |
| Method signatures | Yes | Yes |
| Extending structures | `extends` | Intersection |
| Union types | No direct declaration equivalent | Yes |
| Primitive aliases | No | Yes |
| Tuple aliases | No direct equivalent | Yes |
| Mapped types | Not directly declared as a mapped type | Yes |
| Declaration merging | Yes | No |
| Runtime existence | No | No |

A practical guideline:

- Use interfaces when describing extensible object contracts.
- Use type aliases for unions, intersections, tuples and more complex type expressions.

Both can be appropriate for ordinary object shapes.

---

# 21. Structural Typing: TypeScript's Superpower 🧬

This is one of the most important concepts in the module.

In nominal typing, compatibility generally depends on declared type relationships or names.

In structural typing, compatibility depends primarily on the structure of a value.

Let's understand with an example.

```typescript
interface Printable {
    print(): void;
}

class Report {
    print(): void {
        console.log("Printing report...");
    }
}

const report: Printable = new Report();
```

The class does not need to explicitly declare:

```typescript
implements Printable
```

Its structure already satisfies the interface.

This is structural typing.

## 21.1 Visualisation

Imagine a machine that accepts any device with a USB connection.

It does not care whether the device is a keyboard, printer or storage device.

It cares about the required capability.

```text
             REQUIRED CONTRACT
             +----------------+
             | connectUSB()   |
             +----------------+
                    ^
          +---------+---------+
          |         |         |
          v         v         v
       Keyboard  Printer   Storage
```

Similarly, TypeScript can accept values that provide the required structure.

## 21.2 Structural compatibility example

```typescript
interface User {
    name: string;
    age: number;
}

const person = {
    name: "Aman",
    age: 20,
    university: "AKTU"
};

const user: User = person;
```

This is valid.

The variable `person` contains the required properties.

The additional `university` property does not prevent assignment through this variable.

## 21.3 Excess property checks

Consider:

```typescript
interface User {
    name: string;
    age: number;
}

const user: User = {
    name: "Aman",
    age: 20,
    university: "AKTU"
};
```

TypeScript generally reports an error for this fresh object literal because it performs an excess property check.

But assigning the object through an intermediate variable can be accepted:

```typescript
const person = {
    name: "Aman",
    age: 20,
    university: "AKTU"
};

const user: User = person;
```

This is an important detail.

Structural typing does not mean TypeScript ignores all extra properties in every context.

## 21.4 Structural typing versus nominal typing

| Aspect | Structural Typing | Nominal Typing |
|---|---|---|
| Main compatibility rule | Compatible structure | Declared type identity/relationship |
| Focus | What a value provides | What a value is declared to be |
| Flexibility | Often high | More explicit |
| Example | TypeScript object interfaces | Java class/interface declarations |

TypeScript primarily uses structural compatibility.

However, nominal-like distinctions can be introduced through techniques such as private/protected class members and branded types.

---

# 22. Optional, Readonly and Index Signatures 🔐

TypeScript offers additional tools for describing object structures.

## 22.1 Optional properties

```typescript
interface Student {
    name: string;
    email?: string;
}
```

The email property is optional.

Both are valid:

```typescript
const student1: Student = {
    name: "Aman"
};

const student2: Student = {
    name: "Riya",
    email: "riya@example.com"
};
```

## 22.2 Readonly properties

```typescript
interface Student {
    readonly id: number;
    name: string;
}

const student: Student = {
    id: 101,
    name: "Aman"
};

student.name = "Riya";

// Type error:
// student.id = 102;
```

`readonly` prevents ordinary reassignment through that typed reference.

It does not automatically freeze the runtime object.

## 22.3 Index signatures

```typescript
interface StudentMarks {
    [subject: string]: number;
}

const marks: StudentMarks = {
    mathematics: 90,
    physics: 85,
    programming: 95
};
```

An index signature describes the permitted types of properties accessed through a particular key type.

## 22.4 `Record<K, V>`

```typescript
type SubjectMarks = Record<string, number>;

const marks: SubjectMarks = {
    mathematics: 90,
    programming: 95
};
```

`Record` is a built-in utility type.

---

# 23. Union and Intersection Types 🔀

## 23.1 Union types

A union allows a value to belong to one of several permitted types.

```typescript
type ID = string | number;

let studentId: ID;

studentId = 101;
studentId = "STU-101";
```

Both are valid.

But this is not:

```typescript
studentId = true;
```

## 23.2 Intersection types

An intersection combines requirements from multiple types.

```typescript
type Person = {
    name: string;
};

type Employee = {
    employeeId: number;
};

type StaffMember = Person & Employee;
```

Usage:

```typescript
const staff: StaffMember = {
    name: "Aman",
    employeeId: 501
};
```

## 23.3 Visual comparison

```text
UNION: A | B

Value may satisfy A OR B.

       +---------+
       |    A    |
       +---------+
            OR
       +---------+
       |    B    |
       +---------+


INTERSECTION: A & B

Value must satisfy A AND B.

       +---------+
       |    A    |
       +---------+
            AND
       +---------+
       |    B    |
       +---------+
```

---

# 24. Type Narrowing and Type Guards 🔍

A union type allows multiple possibilities.

Before using a value, we may need to determine which type it currently has.

This process is called type narrowing.

Example:

```typescript
function printValue(value: string | number) {
    if (typeof value === "string") {
        console.log(value.toUpperCase());
    } else {
        console.log(value.toFixed(2));
    }
}
```

TypeScript understands the type inside each branch.

## 24.1 `typeof`

Useful for primitive types:

```typescript
if (typeof value === "string") {
    // value is string
}
```

## 24.2 `instanceof`

Useful for runtime class instances:

```typescript
class Dog {
    bark() {
        console.log("Woof!");
    }
}

const animal: unknown = new Dog();

if (animal instanceof Dog) {
    animal.bark();
}
```

## 24.3 Discriminated unions

A discriminated union uses a shared literal property to identify different variants.

```typescript
type Payment =
    | {
        type: "cash";
        amount: number;
    }
    | {
        type: "card";
        amount: number;
        cardNumber: string;
    };
```

Function:

```typescript
function processPayment(payment: Payment) {
    if (payment.type === "cash") {
        console.log("Cash:", payment.amount);
    } else {
        console.log("Card:", payment.cardNumber);
    }
}
```

The `type` property helps TypeScript identify the correct variant.

## 24.4 The `never` type and exhaustive checking

```typescript
type Status =
    | "pending"
    | "approved"
    | "rejected";

function processStatus(status: Status) {
    switch (status) {
        case "pending":
            return "Waiting";

        case "approved":
            return "Accepted";

        case "rejected":
            return "Declined";

        default: {
            const impossible: never = status;
            return impossible;
        }
    }
}
```

The `never` type represents values that should not occur.

This technique helps detect missing cases when a union is extended.

---

# 25. Generics: Reusable Type-Safe Components 🧰

Generics allow us to write reusable functions, classes and interfaces that work with multiple types while preserving type information.

Imagine building a storage box.

The box can store different kinds of items, but we want to know what kind of item it contains.

## 25.1 Generic function

Without generics:

```typescript
function identity(value: any): any {
    return value;
}
```

The `any` type disables useful type checking.

With generics:

```typescript
function identity<T>(value: T): T {
    return value;
}
```

Usage:

```typescript
const name = identity<string>("Aman");

const age = identity<number>(20);
```

TypeScript can often infer the generic argument:

```typescript
const result = identity("Aman");
```

## 25.2 Generic classes

```typescript
class Box<T> {
    constructor(public value: T) {}

    getValue(): T {
        return this.value;
    }
}

const numberBox = new Box<number>(100);

const stringBox = new Box<string>("Hello");
```

## 25.3 Generic interfaces

```typescript
interface Repository<T> {
    findById(id: number): Promise<T | null>;

    save(value: T): Promise<void>;
}
```

This could describe repositories for different domain entities.

## 25.4 Generic constraints

Sometimes a generic type must provide a particular capability.

```typescript
interface HasId {
    id: number;
}

function printId<T extends HasId>(value: T) {
    console.log(value.id);
}
```

Now the function accepts only types that provide an `id: number` property.

## 25.5 `keyof`

`keyof` produces a union of the keys of a type.

```typescript
interface Student {
    name: string;
    age: number;
}

type StudentKeys = keyof Student;
```

Conceptually:

```typescript
type StudentKeys = "name" | "age";
```

## 25.6 Generic property access

```typescript
function getProperty<T, K extends keyof T>(
    object: T,
    key: K
): T[K] {
    return object[key];
}

const student = {
    name: "Aman",
    age: 20
};

const studentName = getProperty(student, "name");
```

TypeScript understands that the result is a string.

This is a powerful technique for building reusable libraries.

---

# 26. Utility Types in TypeScript 🧩

TypeScript includes built-in utility types that transform existing types.

| Utility Type | Purpose |
|---|---|
| `Partial<T>` | Makes properties optional |
| `Required<T>` | Makes properties required |
| `Readonly<T>` | Makes properties readonly |
| `Pick<T, K>` | Selects specified properties |
| `Omit<T, K>` | Removes specified properties |
| `Record<K, V>` | Creates a property mapping |
| `Exclude<T, U>` | Removes union members |
| `Extract<T, U>` | Keeps matching union members |
| `NonNullable<T>` | Removes `null` and `undefined` |
| `ReturnType<T>` | Extracts a function's return type |
| `Parameters<T>` | Extracts function parameter types |

Example:

```typescript
interface Student {
    id: number;
    name: string;
    email: string;
}

type StudentPreview = Pick<Student, "id" | "name">;
```

Resulting type:

```typescript
type StudentPreview = {
    id: number;
    name: string;
};
```

Another example:

```typescript
type StudentUpdate = Partial<Student>;
```

This makes every property optional.

Utility types reduce repetitive type definitions and help maintain consistent APIs.

---

# 27. TypeScript Classes and Object-Oriented Programming 🏛️

TypeScript provides class syntax with additional type annotations and access modifiers.

Example:

```typescript
class Student {
    private id: number;

    public name: string;

    constructor(id: number, name: string) {
        this.id = id;
        this.name = name;
    }

    introduce(): void {
        console.log(`I am ${this.name}.`);
    }
}
```

## 27.1 Access modifiers

| Modifier | Meaning |
|---|---|
| `public` | Accessible from anywhere |
| `private` | Restricted to the declaring class under TypeScript's type system |
| `protected` | Accessible in the class and subclasses |
| `readonly` | Prevents ordinary reassignment through the declared type |

Important distinction:

TypeScript's ordinary `private` is generally enforced by the type checker and is not equivalent to JavaScript's `#private` runtime fields.

JavaScript private fields provide language-level runtime privacy.

## 27.2 Parameter properties

TypeScript allows a shorter constructor syntax.

```typescript
class Student {
    constructor(
        public name: string,
        private age: number
    ) {}
}
```

The constructor parameters automatically declare and initialise class properties.

This is TypeScript-specific syntax.

## 27.3 Abstract classes

```typescript
abstract class Animal {
    abstract speak(): void;

    move(): void {
        console.log("Animal is moving.");
    }
}

class Dog extends Animal {
    speak(): void {
        console.log("Woof!");
    }
}
```

An abstract class cannot be instantiated directly.

```typescript
// Error:
const animal = new Animal();
```

## 27.4 Implementing interfaces

```typescript
interface Printable {
    print(): void;
}

class Report implements Printable {
    print(): void {
        console.log("Printing report...");
    }
}
```

The class must satisfy the required structure.

## 27.5 Multiple interfaces

```typescript
interface Printable {
    print(): void;
}

interface Savable {
    save(): void;
}

class Document implements Printable, Savable {
    print(): void {
        console.log("Printing...");
    }

    save(): void {
        console.log("Saving...");
    }
}
```

A class can implement multiple interfaces.

TypeScript interfaces are compile-time contracts; they do not create Java-style runtime interface objects.

---

# 28. TypeScript Structural Typing and Class Compatibility ⚖️

Consider:

```typescript
class Person {
    name: string;

    constructor(name: string) {
        this.name = name;
    }
}

class Student {
    name: string;

    constructor(name: string) {
        this.name = name;
    }
}

const person: Person = new Student("Aman");
```

This is accepted because the public instance structures are compatible.

The class names are different, but their relevant public structures match.

However, private and protected members introduce nominal-like restrictions.

If two classes contain private or protected members originating from different declarations, their instances are generally not considered compatible merely because the visible shapes match.

This is an important exception to the simplified idea that TypeScript always compares only property names and types.

---

# 29. TypeScript Interfaces Do Not Exist at Runtime 🚨

This deserves special attention.

Consider:

```typescript
interface User {
    name: string;
    age: number;
}
```

After TypeScript compilation, the interface is erased.

The JavaScript output does not contain a runtime `User` interface.

Therefore, this is not valid:

```typescript
// Not a valid runtime check:
value instanceof User;
```

There is no runtime constructor named `User` generated from the interface.

## 29.1 Runtime validation

If data comes from an external API, user input or a database, TypeScript's compile-time checks are not enough.

Example:

```typescript
const response: unknown = JSON.parse(
    '{"name":"Aman","age":20}'
);
```

The data must be validated at runtime.

A simple validation function:

```typescript
interface User {
    name: string;
    age: number;
}

function isUser(value: unknown): value is User {
    if (
        typeof value !== "object" ||
        value === null
    ) {
        return false;
    }

    const user = value as Record<string, unknown>;

    return (
        typeof user.name === "string" &&
        typeof user.age === "number"
    );
}
```

Usage:

```typescript
if (isUser(response)) {
    console.log(response.name);
}
```

This function checks the actual runtime structure.

For production applications, schema validation libraries can provide more comprehensive validation, error reporting and nested data handling.

**Golden rule:** Static type checking and runtime data validation solve different problems. 🔐

---

# 30. JavaScript Prototypes versus TypeScript Structural Types 🧠

These concepts are related to object-oriented programming, but they solve different problems.

| Concept | JavaScript Prototype | TypeScript Structural Typing |
|---|---|---|
| Category | Runtime object mechanism | Compile-time type compatibility |
| Main purpose | Property lookup and inheritance | Check whether values satisfy types |
| Exists at runtime? | Yes | Type declarations are generally erased |
| Controls method lookup? | Yes | No |
| Controls object compatibility? | Runtime behaviour depends on actual operations | Yes, during type checking |
| Example | `Object.getPrototypeOf()` | Interface compatibility |

### The essential distinction

JavaScript prototypes answer:

**Where does JavaScript find an object's property or method?**

TypeScript structural typing answers:

**Does this value have the structure required by the declared type?**

Do not confuse these two systems.

---

# 31. Asynchronous Programming and OOP Integration ⏳

Modern JavaScript applications frequently interact with:

- APIs.
- Databases.
- File systems.
- Network services.
- Authentication providers.
- Background tasks.

These operations are often asynchronous.

## 31.1 Promises

A Promise represents the eventual result or failure of an asynchronous operation.

```javascript
function fetchStudent() {
    return new Promise((resolve) => {
        setTimeout(() => {
            resolve({
                id: 101,
                name: "Aman"
            });
        }, 1000);
    });
}
```

## 31.2 Async and await

```javascript
async function loadStudent() {
    const student = await fetchStudent();

    console.log(student);
}

loadStudent();
```

`await` makes Promise-based asynchronous code easier to read.

It does not automatically create a new operating-system thread.

## 31.3 Asynchronous service class

```typescript
interface Student {
    id: number;
    name: string;
}

class StudentService {
    async getStudent(id: number): Promise<Student> {
        return {
            id,
            name: "Aman"
        };
    }
}
```

A service class can expose asynchronous operations through a typed API.

## 31.4 Error handling

```typescript
class StudentService {
    async loadStudent(): Promise<void> {
        try {
            const response = await fetch("/api/students");

            if (!response.ok) {
                throw new Error("Unable to load students.");
            }

            const data: unknown = await response.json();

            console.log(data);
        } catch (error) {
            console.error("Student loading failed:", error);
        }
    }
}
```

For production code, validate the returned data before treating it as a trusted domain object.

---

# 32. Functional Programming Features in JavaScript and TypeScript 🔄

JavaScript is not limited to OOP.

It also supports functional programming.

Important concepts include:

- First-class functions.
- Higher-order functions.
- Closures.
- Pure functions.
- Immutability.
- Function composition.
- Map, filter and reduce.

## 32.1 First-class functions

Functions can be assigned to variables.

```javascript
const greet = function () {
    console.log("Hello!");
};

greet();
```

## 32.2 Higher-order functions

A higher-order function accepts another function or returns a function.

```javascript
function execute(callback) {
    callback();
}

execute(() => {
    console.log("Task executed.");
});
```

## 32.3 Closures

A closure is created when a function retains access to variables from its surrounding lexical environment.

```javascript
function createCounter() {
    let count = 0;

    return function () {
        count++;

        return count;
    };
}

const counter = createCounter();

console.log(counter());
console.log(counter());
console.log(counter());
```

Output:

```text
1
2
3
```

The inner function retains access to `count` even after `createCounter()` has finished executing.

## 32.4 Functional array operations

```javascript
const marks = [70, 85, 90, 60];

const passed = marks.filter(mark => mark >= 75);

const updated = marks.map(mark => mark + 5);

const total = marks.reduce(
    (sum, mark) => sum + mark,
    0
);
```

These operations are useful for processing collections without manually managing every loop.

---

# 33. JavaScript Memory Management and Garbage Collection 🧠

JavaScript developers do not normally allocate and free ordinary objects manually.

The JavaScript runtime manages memory.

## 33.1 Memory lifecycle

```text
       Object Creation
              |
              v
       Memory Allocation
              |
              v
       Object Used
              |
              v
    References Become Unreachable
              |
              v
       Garbage Collection
              |
              v
       Memory Can Be Reclaimed
```

## 33.2 Reachability

An object is generally eligible for garbage collection when it is no longer reachable from the runtime's relevant roots.

Roots may include:

- Active execution contexts.
- Global references.
- Runtime-managed references.
- Other implementation-specific roots.

## 33.3 A simple example

```javascript
let student = {
    name: "Aman"
};

student = null;
```

The object may now be eligible for collection if no other references keep it reachable.

But garbage collection timing is not guaranteed.

## 33.4 Memory leaks

Garbage collection does not mean memory leaks are impossible.

Example:

```javascript
const cache = [];

function storeData(data) {
    cache.push(data);
}
```

If the cache keeps growing indefinitely, objects remain reachable and cannot be reclaimed.

Other common sources include:

- Unremoved event listeners.
- Long-lived closures.
- Unbounded caches.
- Timers that are never cleared.
- Retained DOM references.
- Detached DOM trees retained by JavaScript references.

## 33.5 WeakMap and WeakSet

Weak collections hold weak references to object keys or values according to their respective semantics.

Example:

```javascript
const metadata = new WeakMap();

let user = {
    name: "Aman"
};

metadata.set(user, {
    lastLogin: "Today"
});

console.log(metadata.get(user));
```

WeakMap does not prevent its object keys from being garbage-collected merely because they are keys in the map.

Weak collections are useful for metadata associated with object lifetimes.

They are not general-purpose replacements for `Map` and `Set`.

---

# 34. Modern JavaScript Object Features 🚀

Modern JavaScript includes several additional object-oriented features.

## 34.1 Object destructuring

```javascript
const student = {
    name: "Aman",
    age: 20
};

const { name, age } = student;
```

## 34.2 Spread syntax

```javascript
const updatedStudent = {
    ...student,
    age: 21
};
```

## 34.3 Optional chaining

```javascript
const university = student.profile?.university;
```

If `profile` is `null` or `undefined`, the expression returns `undefined` rather than throwing an error at that point.

## 34.4 Nullish coalescing

```javascript
const displayName = student.nickname ?? "Unknown";
```

The fallback is used when the left side is `null` or `undefined`.

Unlike `||`, it does not treat every falsy value as missing.

## 34.5 Symbols

Symbols are unique primitive values often used as property keys.

```javascript
const id = Symbol("id");

const student = {
    name: "Aman",
    [id]: 101
};

console.log(student[id]);
```

Symbols can help avoid accidental key collisions.

However, symbol-keyed properties are not automatically private.

## 34.6 Iterators and generators

JavaScript supports custom iteration behaviour.

```javascript
function* numberGenerator() {
    yield 1;
    yield 2;
    yield 3;
}

for (const number of numberGenerator()) {
    console.log(number);
}
```

Generators can produce values lazily.

---

# 35. Professional JavaScript and TypeScript Architecture 🏢

Understanding language features is only part of software engineering.

We must also understand how to organise a real application.

Consider a university management backend.

A possible structure:

```text
university-management/
│
├── src/
│   │
│   ├── domain/
│   │   ├── entities/
│   │   ├── interfaces/
│   │   └── value-objects/
│   │
│   ├── application/
│   │   ├── services/
│   │   └── use-cases/
│   │
│   ├── infrastructure/
│   │   ├── database/
│   │   ├── repositories/
│   │   └── external-services/
│   │
│   ├── presentation/
│   │   ├── controllers/
│   │   └── routes/
│   │
│   └── shared/
│
├── tests/
│
├── docs/
│
├── package.json
├── tsconfig.json
├── README.md
└── .gitignore
```

This is an illustrative architecture, not a mandatory structure for every project.

## 35.1 Separation of concerns

Each layer has a distinct responsibility.

| Layer | Responsibility |
|---|---|
| Domain | Business concepts and rules |
| Application | Use cases and coordination |
| Infrastructure | Database and external integrations |
| Presentation | HTTP endpoints and user interaction |
| Shared | Reusable utilities and common abstractions |

The domain should not need to know every detail of the database or HTTP framework.

## 35.2 Repository pattern

A repository abstracts data access.

```typescript
interface Student {
    id: number;
    name: string;
}

interface StudentRepository {
    findById(id: number): Promise<Student | null>;

    save(student: Student): Promise<void>;
}
```

A service can depend on the contract:

```typescript
class StudentService {
    constructor(
        private repository: StudentRepository
    ) {}

    async getStudent(id: number): Promise<Student | null> {
        return this.repository.findById(id);
    }
}
```

Different repository implementations can satisfy the same contract.

```text
          StudentService
                 |
                 v
       StudentRepository
             Contract
                 ^
                 |
        +--------+--------+
        |                 |
        v                 v
    SQL Repository   Memory Repository
```

This supports testability and replaceable infrastructure.

---

# 36. Dependency Injection in TypeScript 💉

Dependency Injection means supplying an object's dependencies rather than forcing it to construct every dependency internally.

Consider:

```typescript
interface NotificationService {
    send(message: string): void;
}

class EmailNotificationService
    implements NotificationService {

    send(message: string): void {
        console.log("Email:", message);
    }
}

class StudentService {
    constructor(
        private notification: NotificationService
    ) {}

    register(): void {
        this.notification.send("Student registered.");
    }
}

const notification = new EmailNotificationService();

const service = new StudentService(notification);

service.register();
```

The `StudentService` depends on an abstraction.

It does not need to construct the email implementation itself.

## 36.1 Why is this useful?

It supports:

- Replaceable implementations.
- Easier unit testing.
- Reduced coupling.
- Better separation of concerns.
- Independent component development.

## 36.2 DIP versus DI

| Concept | Meaning |
|---|---|
| Dependency Inversion Principle | Design principle encouraging dependencies on abstractions |
| Dependency Injection | Technique for supplying dependencies |

They are related but not identical.

---

# 37. Professional Development Environment 🛠️

A professional JavaScript/TypeScript workflow requires more than an editor and a runtime.

## 37.1 Recommended tools

| Category | Tools |
|---|---|
| Editor | VS Code, WebStorm |
| Runtime | Node.js |
| Package manager | npm, pnpm, Yarn |
| Type checking | TypeScript compiler |
| Linting | ESLint |
| Formatting | Prettier |
| Testing | Vitest, Jest |
| Browser debugging | Browser DevTools |
| API testing | Postman |
| Version control | Git |
| Repository hosting | GitHub |
| Build tools | Vite, esbuild, Rollup |
| Documentation | Markdown, TypeDoc |
| CI/CD | GitHub Actions |
| Security | npm audit and dependency scanning |

## 37.2 Project setup

Create a project:

```bash
mkdir university-management
cd university-management
npm init -y
```

Install TypeScript:

```bash
npm install -D typescript
```

Create a TypeScript configuration:

```bash
npx tsc --init
```

Create source directory:

```bash
mkdir src
```

Create:

```text
src/index.ts
```

Example:

```typescript
const message: string = "Welcome to TypeScript!";

console.log(message);
```

Compile:

```bash
npx tsc
```

The exact output location depends on the compiler configuration.

## 37.3 Useful TypeScript configuration

A production-oriented starting point might include:

```json
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "NodeNext",
    "moduleResolution": "NodeNext",
    "strict": true,
    "noImplicitAny": true,
    "strictNullChecks": true,
    "noUncheckedIndexedAccess": true,
    "forceConsistentCasingInFileNames": true,
    "skipLibCheck": true
  }
}
```

The appropriate `module` and `moduleResolution` settings depend on whether the project uses Node.js ESM, CommonJS or a bundler.

Do not copy compiler settings blindly into every project.

## 37.4 Strict mode

Strict TypeScript checking helps detect issues such as:

- Implicit `any`.
- Incorrect null handling.
- Unsafe assumptions.
- Incorrect function arguments.
- Incompatible assignments.

A strong default for new TypeScript projects is to enable strict checking.

---

# 38. Testing and Quality Assurance 🧪

A program that compiles is not necessarily a correct program.

Testing helps verify expected behaviour.

## 38.1 Unit testing

A unit test checks a relatively small unit of behaviour.

Example implementation:

```typescript
class Calculator {
    add(a: number, b: number): number {
        return a + b;
    }
}
```

Example test using Vitest:

```typescript
import { describe, it, expect } from "vitest";

describe("Calculator", () => {
    it("adds two numbers", () => {
        const calculator = new Calculator();

        expect(calculator.add(10, 20)).toBe(30);
    });
});
```

## 38.2 Test categories

| Test Type | Purpose |
|---|---|
| Unit testing | Verify individual units |
| Integration testing | Verify interactions between components |
| API testing | Verify service endpoints |
| Regression testing | Ensure previous functionality remains correct |
| End-to-end testing | Verify complete user workflows |
| Static analysis | Identify potential problems without normal execution |

## 38.3 Test behaviour, not implementation details

Prefer:

```typescript
expect(service.getStudent(101)).toEqual({
    id: 101,
    name: "Aman"
});
```

Avoid making tests depend unnecessarily on private implementation details.

---

# 39. Debugging JavaScript and TypeScript 🐛

Professional developers must understand how to investigate errors.

## 39.1 Console debugging

```javascript
console.log(value);

console.table(students);

console.error("Something went wrong.");
```

Useful for quick inspection.

## 39.2 Breakpoints

Browser DevTools and IDE debuggers allow developers to:

- Pause execution.
- Inspect variables.
- Evaluate expressions.
- Step into functions.
- Step over statements.
- Step out of functions.
- Inspect call stacks.

## 39.3 Common errors

| Error | Typical Cause |
|---|---|
| `TypeError` | Invalid operation on a value |
| `ReferenceError` | Referencing an unavailable identifier |
| `SyntaxError` | Invalid program syntax |
| `RangeError` | Value outside an allowed range |
| Promise rejection | Asynchronous operation failed |
| TypeScript error | Type-checking failure |

## 39.4 Debugging workflow

```text
       Observe the Failure
               |
               v
       Reproduce the Issue
               |
               v
       Read the Error
               |
               v
       Inspect the Call Stack
               |
               v
       Identify Root Cause
               |
               v
       Implement the Fix
               |
               v
       Run Tests
               |
               v
       Verify Regression Safety
```

---

# 40. Security and Reliability Considerations 🔐

Security must be integrated into everyday development.

Important JavaScript/TypeScript concerns include:

### 40.1 Input validation

Never assume external input has the correct structure.

Validate:

- API payloads.
- Form inputs.
- Query parameters.
- Uploaded data.
- Environment variables.

### 40.2 Cross-Site Scripting

Avoid inserting untrusted input directly into HTML.

Unsafe pattern:

```javascript
element.innerHTML = userInput;
```

Safer for plain text:

```javascript
element.textContent = userInput;
```

When rich HTML is genuinely required, use an appropriate sanitisation strategy.

### 40.3 Prototype pollution

Prototype pollution can occur when untrusted input modifies prototype-related properties in unsafe object-merging operations.

Use:

- Input validation.
- Safe merge utilities.
- Careful handling of `__proto__`, `constructor` and `prototype`.
- `Map` for suitable dictionary use cases.
- Null-prototype objects where appropriate.

Example:

```javascript
const dictionary = Object.create(null);
```

This creates an object without `Object.prototype` in its prototype chain.

### 40.4 Dependency security

Before adding a package:

- Check its source and maintainers.
- Review its permissions and behaviour.
- Inspect dependencies.
- Keep packages updated.
- Audit known vulnerabilities.
- Avoid unnecessary dependencies.

### 40.5 Authentication and authorisation

Do not confuse hiding a frontend component with securing an operation.

Sensitive operations must be authorised by the trusted backend.

TypeScript types do not provide authentication or authorisation.

---

# 41. Multi-Language Comparison 🌍

Now connect this module with the languages studied earlier.

| Feature | C++ | Java | Python | JavaScript | TypeScript |
|---|---|---|---|---|---|
| Main object model | Class-based | Class-based | Dynamic object model | Prototype-based | JavaScript runtime model |
| Type checking | Static | Static | Dynamic | Dynamic | Static checking over JS |
| Inheritance | Class inheritance | Class inheritance | Class inheritance | Prototype-based | JS class inheritance |
| Multiple inheritance | Yes, classes | Multiple interfaces | Yes | Prototype chain / mixins | Interfaces and intersections |
| Interfaces | Abstract classes and language constructs | Native interfaces | Protocols/ABCs | No TypeScript-style native interface | Compile-time interfaces |
| Private state | Access control | Access control | Conventions/name mangling | `#` private fields | TypeScript `private` and JS `#` |
| Generics | Templates | Generics with erasure | Typing generics | No static generics | Generics |
| Memory management | Manual/RAII and smart pointers | Garbage collection | Reference counting and GC in CPython | Garbage collection | JavaScript garbage collection |
| Runtime | Native executable | JVM | Python runtime | JavaScript engine | JavaScript engine |
| Structural typing | Not the general class compatibility model | Mostly nominal | Duck typing | Duck typing | Structural type system |

## Important comparisons

### JavaScript versus Java

Java is conventionally class-based.

JavaScript uses prototypes as its underlying inheritance mechanism.

JavaScript's `class` syntax provides a more familiar class-oriented interface, but its runtime remains prototype-based.

### JavaScript versus Python

Both languages support dynamic object-oriented programming.

Python uses classes and method resolution order for inheritance.

JavaScript uses prototype chains.

### TypeScript versus Java

Both provide static type checking.

However:

- Java's types are part of the runtime language model.
- TypeScript's interfaces and most type annotations are erased during compilation.
- TypeScript uses structural compatibility by default.
- Java uses a predominantly nominal class/interface type system.

### TypeScript versus C++

C++ templates are implemented through the C++ compilation model.

TypeScript generics are primarily a compile-time type-system feature and are generally erased from emitted JavaScript.

---

# 42. Practical Coding Laboratory 🧪

Complete these exercises in order.

## Lab 01 — Object Creation

Create a `Student` object using an object literal.

Required properties:

- Name.
- Age.
- Course.
- Roll number.

Add a method to display student information.

## Lab 02 — Object Identity

Create two objects with identical properties.

Verify:

- Their contents.
- Their identity.
- Their reference assignment behaviour.

## Lab 03 — Prototype Creation

Create an object using `Object.create()`.

Add a method to its prototype and verify inherited property lookup.

## Lab 04 — Constructor Functions

Create a `Student` constructor function.

Create five instances and add a shared prototype method.

## Lab 05 — JavaScript Classes

Create:

- `Person`.
- `Student`.
- `Teacher`.

Use constructors, instance properties and methods.

## Lab 06 — `this` Behaviour

Demonstrate:

- Method invocation.
- Detached method invocation.
- `call()`.
- `apply()`.
- `bind()`.
- Arrow function lexical `this`.

## Lab 07 — Encapsulation

Create a `BankAccount` class with:

- Private balance.
- Deposit.
- Withdrawal.
- Balance access.
- Validation.

## Lab 08 — Inheritance

Create:

```text
Person
  |
  +-- Student
  |
  +-- Teacher
```

Use constructor chaining and method overriding.

## Lab 09 — Polymorphism

Create a notification system supporting:

- Email notification.
- SMS notification.
- Push notification.

Use a common operation to send notifications.

## Lab 10 — Composition

Create a `Car` class containing an `Engine` object.

Demonstrate why composition is appropriate.

## Lab 11 — Property Descriptors

Create a non-writable property and inspect its descriptor.

## Lab 12 — Object Copying

Compare:

- Direct assignment.
- Spread syntax.
- `Object.assign()`.
- `structuredClone()`.

Demonstrate shallow-copy behaviour.

## Lab 13 — TypeScript Interfaces

Create interfaces for:

- Student.
- Teacher.
- Course.
- Department.

## Lab 14 — Structural Typing

Create two unrelated classes that satisfy the same interface without relying on a shared base class.

## Lab 15 — Generics

Build a generic `Repository<T>` interface and a simple implementation.

## Lab 16 — Union Types

Create a payment system using discriminated unions.

## Lab 17 — Type Narrowing

Build functions that safely handle:

- String.
- Number.
- Null.
- Undefined.
- Unknown input.

## Lab 18 — Utility Types

Use:

- `Partial`.
- `Pick`.
- `Omit`.
- `Readonly`.
- `Record`.

## Lab 19 — Asynchronous Services

Create a `StudentService` that returns student information using Promises.

## Lab 20 — Testing

Write unit tests for:

- Student creation.
- Input validation.
- Payment processing.
- Notification behaviour.

---

# 43. Problem-Solving Challenges 🧠

These exercises are intended to develop reasoning rather than simply test syntax.

### Challenge 01 — Prototype Lookup

Predict the output:

```javascript
const parent = {
    value: 10
};

const child = Object.create(parent);

child.value = 20;

delete child.value;

console.log(child.value);
```

Explain why the result occurs.

### Challenge 02 — Object Identity

Predict:

```javascript
const a = {
    marks: [90, 80]
};

const b = {
    ...a
};

b.marks.push(100);

console.log(a.marks);
```

Explain the reference relationship.

### Challenge 03 — Method Receiver

Predict:

```javascript
const user = {
    name: "Aman",

    getName() {
        return this.name;
    }
};

const getName = user.getName;

console.log(user.getName());
console.log(getName());
```

Explain the difference.

### Challenge 04 — Structural Compatibility

Will this compile?

```typescript
interface User {
    name: string;
}

const employee = {
    name: "Aman",
    employeeId: 101
};

const user: User = employee;
```

Explain why.

### Challenge 05 — Generic Constraints

Create a generic function that accepts only objects containing a numeric `id`.

### Challenge 06 — Type Narrowing

Create a function that processes:

```typescript
type Result =
    | { status: "success"; data: string }
    | { status: "error"; message: string };
```

Handle every possible case safely.

### Challenge 07 — Architecture

Design a notification framework that supports new notification providers without modifying the core notification service.

Explain how your design reduces coupling.

---

# 44. Professional Internship Assignment 💼

## Assignment ID: `STAGE-V-M29-A01`

### Project: University Management and Multi-Channel Service System

Build a small but professionally structured university management application using TypeScript.

### Functional requirements

The application must support:

1. Student registration.
2. Student information retrieval.
3. Course management.
4. Teacher management.
5. Department management.
6. Notification services.
7. Payment processing abstraction.
8. Basic student search.
9. Input validation.
10. Error handling.

### Technical requirements

Use:

- TypeScript.
- Classes.
- Interfaces.
- Structural typing.
- Generics.
- Inheritance where justified.
- Composition.
- Encapsulation.
- Asynchronous functions.
- Type narrowing.
- Utility types.

### Architecture requirements

Separate:

- Domain models.
- Application services.
- Repository contracts.
- Infrastructure implementations.
- Validation.
- Tests.

### Suggested structure

```text
university-management/
│
├── src/
│   ├── domain/
│   │   ├── Student.ts
│   │   ├── Teacher.ts
│   │   ├── Course.ts
│   │   └── Department.ts
│   │
│   ├── interfaces/
│   │   ├── Repository.ts
│   │   ├── Notification.ts
│   │   └── Payment.ts
│   │
│   ├── services/
│   │   ├── StudentService.ts
│   │   ├── CourseService.ts
│   │   └── NotificationService.ts
│   │
│   ├── infrastructure/
│   │   ├── repositories/
│   │   └── notifications/
│   │
│   ├── validation/
│   │
│   └── index.ts
│
├── tests/
├── docs/
├── package.json
├── tsconfig.json
└── README.md
```

### Required deliverables

Create these project documents:

| File | Purpose |
|---|---|
| `PROJECT_REQUIREMENTS.md` | Functional and nonfunctional requirements |
| `DOMAIN_MODEL.md` | Domain entities and relationships |
| `CLASS_DIAGRAM.md` | Main classes and responsibilities |
| `INTERFACE_SPECIFICATION.md` | Contracts and public APIs |
| `PROTOTYPE_ANALYSIS.md` | JavaScript prototype investigation |
| `TYPESCRIPT_TYPE_DESIGN.md` | Interfaces and type architecture |
| `ARCHITECTURE.md` | Application structure |
| `TEST_PLAN.md` | Testing strategy |
| `DESIGN_DECISIONS.md` | Technical decisions and trade-offs |
| `PROJECT_REVIEW.md` | Final engineering review |

These are expected deliverables for your repository; they have not been created automatically.

---

# 45. Advanced Engineering Challenge 🚀

## Challenge ID: `STAGE-V-M29-C01`

### Project: Modular Companion Service Framework

Build a modular service architecture inspired by a real companion operating system.

The framework should support independently replaceable components:

- AI model provider.
- Memory provider.
- Storage provider.
- Notification provider.
- Authentication provider.
- Voice provider.
- Search provider.

### Architectural objective

The central application should not depend directly on specific service implementations.

Conceptual architecture:

```text
                COMPANION APPLICATION
                         |
                         v
                SERVICE CONTRACTS
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   AI Provider      Memory Provider   Storage Provider
       |                 |                 |
       v                 v                 v
   Provider A       Provider A        Provider A
   Provider B       Provider B        Provider B
   Provider C       Provider C        Provider C
```

### Engineering requirements

1. Define contracts using TypeScript interfaces.
2. Use structural typing where appropriate.
3. Implement at least two replaceable providers for one service category.
4. Use dependency injection.
5. Handle asynchronous service calls.
6. Validate external data.
7. Write unit tests.
8. Document failure behaviour.
9. Demonstrate that a provider can be replaced without rewriting the central application.
10. Submit a GitHub pull request containing the implementation.

### Evaluation question

If you replace one AI provider with another, how much of the central application must change?

A well-designed architecture should minimise the changes required.

---

# 46. Professional Git and GitHub Workflow 🌐

Treat every assignment like a real engineering task.

## Step 1 — Create a feature branch

```bash
git switch -c feature/module-29-university-system
```

## Step 2 — Implement a small feature

Avoid building the entire application in one unreviewable commit.

## Step 3 — Run checks

```bash
npx tsc --noEmit
```

Run the project's tests and linting commands.

## Step 4 — Review changes

```bash
git status
git diff
```

Inspect:

- Unexpected files.
- Debug statements.
- Hardcoded secrets.
- Incomplete functions.
- Unhandled errors.
- Missing tests.

## Step 5 — Commit

```bash
git add .
git commit -m "feat: implement student management services"
```

## Step 6 — Push

```bash
git push -u origin feature/module-29-university-system
```

## Step 7 — Create a pull request

Include:

- Problem statement.
- Implementation summary.
- Design decisions.
- Test results.
- Screenshots or API examples where relevant.
- Known limitations.

## Step 8 — Respond to code review

Review feedback should be treated as an opportunity to improve the implementation.

A professional developer should be able to explain why a design decision was made and revise it when better evidence appears.

---

# 47. Technical Assessment 📝

| Assessment | Topic | Evaluation |
|---|---|---|
| T1 | JavaScript object model | Explain objects and references |
| T2 | Prototype system | Explain prototype lookup |
| T3 | Classes and inheritance | Implement a class hierarchy |
| T4 | `this` and dispatch | Analyse method invocation |
| T5 | Encapsulation | Implement private state |
| T6 | TypeScript | Define and use interfaces |
| T7 | Structural typing | Explain structural compatibility |
| T8 | Generics | Build reusable components |
| T9 | Advanced typing | Apply narrowing and utility types |
| T10 | Architecture | Design a modular service system |

### Suggested technical questions

1. What is a JavaScript prototype?
2. What is the prototype chain?
3. How does property lookup work?
4. What is the difference between an object and its prototype?
5. How do constructor functions work?
6. What happens when `new` is used?
7. How are JavaScript classes related to prototypes?
8. How does `this` behave in an arrow function?
9. What is method overriding?
10. What is duck typing?
11. How does composition differ from inheritance?
12. What are property descriptors?
13. How do private class fields work?
14. What is TypeScript structural typing?
15. How do interfaces differ from type aliases?
16. What are union and intersection types?
17. What are generic constraints?
18. Why are TypeScript interfaces erased?
19. Why is runtime validation necessary?
20. How do Dependency Injection and Dependency Inversion differ?

---

# 48. Professional Assessment 💼

| Assessment | Required Evidence |
|---|---|
| P1 — Requirements | Clear project requirements |
| P2 — Design | Domain model and architecture |
| P3 — Implementation | Working TypeScript application |
| P4 — Quality | Tests, validation and error handling |
| P5 — Collaboration | Git commits and pull request |
| P6 — Documentation | Setup and API documentation |
| P7 — Review | Technical review and improvements |
| P8 — Delivery | Demonstrable final application |

---

# 49. Module Mastery Tracker 📊

Track the following independently.

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| JavaScript objects | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Object identity | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Prototype chains | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Constructor functions | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| JavaScript classes | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| `this` behaviour | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Encapsulation | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Inheritance | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Polymorphism | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Composition | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| TypeScript interfaces | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Structural typing | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Generics | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Type narrowing | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Utility types | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Async programming | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Testing | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Architecture | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |
| Git workflow | ☐ | ☐ | ☐ | ☐ | ☐ | ☐ |

### Mastery levels

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

Do not mark a topic complete simply because you have read its explanation.

Demonstrate the concept through code, debugging, testing and independent problem-solving.

---

# 50. Module Completion Criteria 🏁

Module 29 is considered complete when you can:

- Explain JavaScript's object model without relying on memorised definitions.
- Draw and explain a prototype chain.
- Predict inherited property lookup.
- Create objects using multiple construction mechanisms.
- Explain the behaviour of `this`.
- Build classes and inheritance hierarchies.
- Apply encapsulation and composition.
- Explain TypeScript structural typing.
- Use interfaces, generics and utility types.
- Perform safe type narrowing.
- Explain why interfaces do not exist at runtime.
- Validate external input.
- Build asynchronous services.
- Write automated tests.
- Use Git and GitHub professionally.
- Complete the internship assignment.
- Demonstrate a modular service architecture.

**Documentation completion and practical mastery are separate achievements.**

The module documentation can be complete while your practical mastery remains in progress.

---

# 51. Official Learning References 📚

Use official documentation as the primary source for language behaviour and version-specific features.

### JavaScript

- [MDN JavaScript Guide](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide)
- [MDN JavaScript Reference](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference)
- [MDN Inheritance and the Prototype Chain](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Inheritance_and_the_prototype_chain)
- [ECMAScript Language Specification](https://tc39.es/ecma262/)

### TypeScript

- [TypeScript Official Handbook](https://www.typescriptlang.org/docs/handbook/intro.html)
- [TypeScript Object Types](https://www.typescriptlang.org/docs/handbook/2/objects.html)
- [TypeScript Classes](https://www.typescriptlang.org/docs/handbook/2/classes.html)
- [TypeScript Generics](https://www.typescriptlang.org/docs/handbook/2/generics.html)
- [TypeScript Type Compatibility](https://www.typescriptlang.org/docs/handbook/type-compatibility.html)
- [TypeScript Utility Types](https://www.typescriptlang.org/docs/handbook/utility-types.html)
- [TypeScript Compiler Options](https://www.typescriptlang.org/tsconfig/)

### Runtime and tooling

- [Node.js Documentation](https://nodejs.org/docs/latest/api/)
- [npm Documentation](https://docs.npmjs.com/)
- [Vitest Documentation](https://vitest.dev/guide/)
- [ESLint Documentation](https://eslint.org/docs/latest/)
- [Vite Documentation](https://vite.dev/guide/)

---

# 52. Final Mental Model 🧠

Let's compress the entire module into one conceptual map.

```text
                 JAVASCRIPT
                     |
          +----------+----------+
          |                     |
          v                     v
       OBJECTS              FUNCTIONS
          |                     |
          v                     v
    PROTOTYPES              CLOSURES
          |                     |
          v                     v
    PROTOTYPE CHAIN       FUNCTIONAL STYLE
          |
          v
       CLASSES
          |
     +----+----+
     |         |
     v         v
 INHERITANCE  COMPOSITION
     |
     v
 POLYMORPHISM


                TYPESCRIPT
                    |
          +---------+---------+
          |                   |
          v                   v
       TYPES               CLASSES
          |                   |
          v                   v
     INTERFACES           ACCESS CONTROL
          |
     +----+-----+
     |          |
     v          v
 STRUCTURAL   GENERICS
 TYPING          |
     |           v
     |       REUSABILITY
     |
     v
 TYPE NARROWING
     |
     v
 TYPE SAFETY
```

## The five ideas you must never forget

**1. JavaScript is prototype-based.** 🧬

Objects can inherit behaviour through prototype chains, and modern classes are built on this mechanism.

**2. `this` depends on invocation.** 🎭

Understanding how a function is called is essential to understanding its receiver.

**3. TypeScript adds static type checking.** 🧠

It helps detect mistakes during development but does not automatically validate external data at runtime.

**4. Structural typing focuses on capabilities.** 🔗

An object can satisfy a contract because it provides the required structure, even without explicitly declaring that it implements an interface.

**5. Professional engineering is more than syntax.** 💼

Good software also requires architecture, testing, debugging, documentation, security, collaboration and maintainability.

---

# 53. Module Status and Next Step 🚀

| Component | Status |
|---|---|
| JavaScript object model | Documented |
| Prototype system | Documented |
| Constructor functions | Documented |
| JavaScript classes | Documented |
| Inheritance and polymorphism | Documented |
| Encapsulation | Documented |
| TypeScript type system | Documented |
| Structural typing | Documented |
| Generics and utility types | Documented |
| Professional engineering | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

### Next module

**Module 30 — OOP in Kotlin, Swift, Go and Rust: Comparative Object Models** 🌍

We will investigate four very different approaches to modern software design:

- Kotlin — modern JVM OOP, null safety and delegation.
- Swift — protocols, value types and reference types.
- Go — composition, embedding and implicit interfaces.
- Rust — ownership, borrowing, traits and memory-safe abstractions.

The objective will not be to force all four languages into the traditional class-based OOP model.

Instead, we will understand how each language solves software design problems using its own object and type systems.

**Module 29 complete — documentation delivered; practical engineering mastery remains to be demonstrated.** 🎓
