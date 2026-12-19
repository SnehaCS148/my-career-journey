# 📘 MODULE 07 — JAVASCRIPT PROGRAMMING FUNDAMENTALS

# 🏗️ CHAPTER 16 — JAVASCRIPT OOP & OBJECT-ORIENTED DESIGN

> 🎯 **Internship Day 16:** Learning to design reusable software components using classes, objects and object-oriented programming principles.

---

# 🎯 1. Learning Objectives

By the end of this chapter, you should be able to:

- Understand Object-Oriented Programming.
- Understand procedural vs object-oriented programming.
- Understand classes and objects.
- Create classes in JavaScript.
- Create objects using classes.
- Understand constructors.
- Understand instance properties.
- Define instance methods.
- Understand the `this` keyword.
- Understand static properties and methods.
- Understand encapsulation.
- Use private class fields.
- Understand getters and setters.
- Understand inheritance.
- Use the `extends` keyword.
- Use `super()`.
- Understand method overriding.
- Understand polymorphism.
- Understand abstraction.
- Understand composition.
- Build a practical OOP application.

💡 **Engineering objective:** Learn how to structure a software system using reusable entities that combine data and behaviour.

---

# 🧠 PART 1 — UNDERSTANDING OOP

# 2. What Is Object-Oriented Programming?

Imagine you're developing a college management system.

Your application needs to manage:

- Students.
- Teachers.
- Courses.
- Departments.
- Attendance.
- Examination records.

Each student has information:

```text
Name
Age
Roll Number
Branch
Semester
```

Each student can also perform actions:

```text
Attend class
Submit assignment
View marks
Update profile
```

We need a way to organize related information and behaviour.

Object-Oriented Programming provides one such approach.

### 📖 Definition

Object-Oriented Programming (OOP) is a programming paradigm that organizes software around objects, which combine data and related behaviour.

In simple words:

🧠 An object represents an entity containing information and operations related to that information.

### Real-World Example

Think about a mobile phone.

Its properties include:

```text
Brand
Model
Storage
Battery Level
```

Its behaviours include:

```text
Make Call
Send Message
Charge Battery
Take Photo
```

A software representation might look like:

```javascript
const phone = {

    brand: "Samsung",

    model: "Galaxy",

    battery: 80,

    makeCall() {

        console.log("Calling...");

    },

    charge() {

        this.battery = 100;

    }

};
```

Here:

- Properties represent data.
- Methods represent behaviour.

This is the basic idea behind objects.

---

# 3. What Is a Programming Paradigm?

A programming paradigm is a general approach or style of organizing and writing programs.

JavaScript supports multiple programming paradigms.

Some important examples:

1. Procedural Programming.
2. Object-Oriented Programming.
3. Functional Programming.

### Procedural Programming

A program is organized primarily around procedures or functions.

Example:

```javascript
let balance = 1000;

function deposit(amount) {

    balance += amount;

}

function withdraw(amount) {

    balance -= amount;

}

deposit(500);

withdraw(200);

console.log(balance);
```

The program uses functions to operate on data.

### Object-Oriented Programming

Data and related behaviour are organized together.

```javascript
const account = {

    balance: 1000,

    deposit(amount) {

        this.balance += amount;

    },

    withdraw(amount) {

        this.balance -= amount;

    }

};

account.deposit(500);

account.withdraw(200);

console.log(account.balance);
```

Here, account information and account operations are grouped together.

### Comparison

| Procedural Programming | Object-Oriented Programming |
|---|---|
| Focuses on procedures and functions | Focuses on objects |
| Data and operations are often organized separately | Data and behaviour can be grouped together |
| Functions perform operations on data | Methods represent object behaviour |
| Suitable for many straightforward tasks | Useful for modelling complex interacting entities |

💡 Neither approach is universally superior. Good engineers select architecture according to the problem.

---

# 🧱 PART 2 — CLASSES AND OBJECTS

# 4. What Is a Class?

Imagine a college has 5,000 students.

Will you manually write a separate object definition for every student?

That would be repetitive.

Instead, we can define a common structure.

This structure is called a class.

### 📖 Definition

A class is a blueprint used to create objects with shared structure and behaviour.

Think of a class as a design or template.

An object is an actual instance created using that design.

### Real-World Analogy

```text
             STUDENT CLASS
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
   Student 1   Student 2   Student 3
       |          |          |
      Aman      Rahul      Sneha
```

All three objects can follow the same class structure while holding different data.

---

# 5. Creating a Class in JavaScript

JavaScript provides the `class` keyword.

Syntax:

```javascript
class ClassName {

    // Properties

    // Constructor

    // Methods

}
```

Example:

```javascript
class Student {

    name = "Aman";

    age = 20;

    display() {

        console.log(this.name);

        console.log(this.age);

    }

}
```

This defines a class.

But we haven't created a student object yet.

---

# 6. Creating Objects Using a Class

We create an instance using the `new` keyword.

```javascript
class Student {

    name = "Aman";

    age = 20;

    display() {

        console.log(this.name);

        console.log(this.age);

    }

}

const student1 = new Student();

student1.display();
```

Output:

```text
Aman
20
```

### Understanding the Syntax

```javascript
const student1 = new Student();
```

- `new` starts object construction.
- `Student` identifies the class.
- `()` invokes the constructor process.
- The resulting object is stored in `student1`.

### Important Terminology

| Term | Meaning |
|---|---|
| Class | Blueprint |
| Object | Actual object created from a class |
| Instance | An object created from a class |
| Property | Data associated with an object |
| Method | Function associated with an object |

---

# 7. Creating Multiple Objects

Consider:

```javascript
class Student {

    name = "Unknown";

    display() {

        console.log(this.name);

    }

}
```

Create multiple instances:

```javascript
const student1 = new Student();

const student2 = new Student();

const student3 = new Student();

student1.name = "Aman";

student2.name = "Rahul";

student3.name = "Sneha";

student1.display();

student2.display();

student3.display();
```

Output:

```text
Aman
Rahul
Sneha
```

Each instance has its own instance properties.

Changing one object's `name` does not automatically change the others.

---

# 🏗️ PART 3 — CONSTRUCTORS

# 8. What Is a Constructor?

Suppose you want to create student objects with different names and ages.

Without constructors, you might repeatedly assign values after creating objects.

```javascript
const student1 = new Student();

student1.name = "Aman";

student1.age = 20;
```

This becomes repetitive.

A constructor solves this problem.

### 📖 Definition

A constructor is a special class method that initializes a newly created object when an instance is constructed.

### Syntax

```javascript
class ClassName {

    constructor(parameters) {

        // Initialization

    }

}
```

### Example

```javascript
class Student {

    constructor(name, age, branch) {

        this.name = name;

        this.age = age;

        this.branch = branch;

    }

}
```

Create objects:

```javascript
const student1 = new Student("Aman", 20, "CSE");

const student2 = new Student("Rahul", 21, "ECE");

console.log(student1);

console.log(student2);
```

Output:

```text
Student { name: 'Aman', age: 20, branch: 'CSE' }

Student { name: 'Rahul', age: 21, branch: 'ECE' }
```

### Understanding the Constructor

```javascript
constructor(name, age, branch)
```

Receives values.

```javascript
this.name = name;
```

Stores the received name in the newly created object.

### Visual Representation

```text
new Student("Aman", 20, "CSE")
                  |
                  v
             Constructor
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
      name       age       branch
       |          |          |
      Aman        20        CSE
```

💡 A class can have only one constructor definition.

If you do not define one, JavaScript provides a default constructor behaviour.

---

# 9. Understanding the `this` Keyword

The `this` keyword is one of the most important concepts in JavaScript.

Inside an instance method, `this` commonly refers to the object through which the method is called.

Example:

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

student1.display();

student2.display();
```

Output:

```text
Aman
Rahul
```

### Understanding `this`

When:

```javascript
student1.display();
```

The method is called through `student1`.

Inside the ordinary method:

```javascript
this.name
```

refers to:

```javascript
student1.name
```

Similarly, calling:

```javascript
student2.display();
```

makes `this` refer to `student2` during that method call.

### Important: `this` Depends on How a Method Is Called

```javascript
const student = {

    name: "Aman",

    display() {

        console.log(this.name);

    }

};

student.display();
```

Output:

```text
Aman
```

But extracting the method changes its invocation context:

```javascript
const display = student.display;

display();
```

In strict mode, `this` is `undefined` in this standalone call, so accessing `this.name` throws a TypeError.

### Safe Alternative — bind()

```javascript
const display = student.display.bind(student);

display();
```

Output:

```text
Aman
```

`bind()` creates a new function with a specified `this` value.

---

# 10. Instance Properties

Instance properties belong to individual object instances.

Example:

```javascript
class Car {

    constructor(brand, model) {

        this.brand = brand;

        this.model = model;

    }

}

const car1 = new Car("Toyota", "Fortuner");

const car2 = new Car("Honda", "City");

console.log(car1.brand);

console.log(car2.brand);
```

Output:

```text
Toyota
Honda
```

Each object has separate property values.

### Instance Fields

JavaScript also supports class fields.

```javascript
class Student {

    college = "ABC University";

    semester = 3;

}
```

These fields are initialized for each instance.

---

# 11. Instance Methods

Instance methods define behaviour associated with instances.

Example:

```javascript
class BankAccount {

    constructor(owner, balance) {

        this.owner = owner;

        this.balance = balance;

    }

    deposit(amount) {

        this.balance += amount;

    }

    displayBalance() {

        console.log(this.balance);

    }

}

const account = new BankAccount("Aman", 1000);

account.deposit(500);

account.displayBalance();
```

Output:

```text
1500
```

### Why Are Methods Useful?

Instead of writing separate functions for each account, we define behaviour once in the class.

Each account instance can use those methods.

---

# ⚙️ PART 4 — STATIC PROPERTIES AND METHODS

# 12. What Is a Static Method?

Sometimes a method belongs to the class itself rather than an individual object.

For example:

A university may have a common name shared by all students.

We might also need a utility method that calculates eligibility without requiring a student instance.

JavaScript supports static methods and static fields.

### Syntax

```javascript
class ClassName {

    static methodName() {

        // Code

    }

}
```

### Example

```javascript
class Calculator {

    static add(a, b) {

        return a + b;

    }

}

console.log(Calculator.add(10, 20));
```

Output:

```text
30
```

Notice:

```javascript
Calculator.add(10, 20);
```

We call the method directly on the class.

### Important

```javascript
const calculator = new Calculator();

calculator.add(10, 20);
```

This does not work because `add()` is static and is not an instance method.

---

# 13. Static Properties

Example:

```javascript
class University {

    static universityName = "ABC University";

}

console.log(University.universityName);
```

Output:

```text
ABC University
```

### Static vs Instance Members

| Static Member | Instance Member |
|---|---|
| Belongs to the class | Belongs to an instance |
| Accessed through class name | Accessed through object |
| Shared class-level concept | Individual object data |
| `ClassName.method()` | `object.method()` |

### Practical Example

```javascript
class Student {

    static totalStudents = 0;

    constructor(name) {

        this.name = name;

        Student.totalStudents++;

    }

}

const s1 = new Student("Aman");

const s2 = new Student("Rahul");

const s3 = new Student("Sneha");

console.log(Student.totalStudents);
```

Output:

```text
3
```

Every constructor call increments the shared static property.

---

# 🔒 PART 5 — ENCAPSULATION

# 14. What Is Encapsulation?

Imagine a bank account.

It contains a balance.

Should every part of an application be allowed to directly modify that balance?

Consider:

```javascript
account.balance = -1000000;
```

That could create an invalid account state.

We need to control access to internal data.

This is where encapsulation becomes useful.

### 📖 Definition

Encapsulation is an OOP principle that combines data and related operations while controlling access to an object's internal state.

In simple words:

🧠 Encapsulation means protecting important internal data and allowing controlled access through defined methods.

---

# 15. Public Properties

By default, ordinary class fields and methods are public.

Example:

```javascript
class Student {

    constructor(name) {

        this.name = name;

    }

}

const student = new Student("Aman");

console.log(student.name);

student.name = "Rahul";

console.log(student.name);
```

Output:

```text
Aman
Rahul
```

The property can be accessed and modified directly.

---

# 16. Private Class Fields

JavaScript supports private class elements using the `#` prefix.

Example:

```javascript
class BankAccount {

    #balance = 0;

    constructor(owner) {

        this.owner = owner;

    }

    deposit(amount) {

        if (amount <= 0) {

            throw new Error("Invalid deposit amount.");

        }

        this.#balance += amount;

    }

    getBalance() {

        return this.#balance;

    }

}

const account = new BankAccount("Aman");

account.deposit(1000);

console.log(account.getBalance());
```

Output:

```text
1000
```

### Accessing the Private Field Directly

```javascript
console.log(account.#balance);
```

This causes a SyntaxError because private fields cannot be accessed outside their declaring class body.

### Why Is This Useful?

The balance is protected from direct external modification.

Users must use the class's defined methods.

### Visual Understanding

```text
          BankAccount
               |
      ┌────────┴────────┐
      |                 |
   Public API        Private Data
      |                 |
    deposit()         #balance
    getBalance()
```

### Important

Private fields provide language-enforced access restrictions.

They are not merely naming conventions.

---

# 17. Getters and Setters

JavaScript provides getters and setters to define controlled property access.

### Getter

A getter allows a property-like way of retrieving a calculated or controlled value.

### Setter

A setter allows a property-like way of assigning a value while applying validation or other logic.

### Syntax

```javascript
class ClassName {

    get propertyName() {

        return value;

    }

    set propertyName(value) {

        // Validation

    }

}
```

### Example

```javascript
class Student {

    constructor(name) {

        this._name = name;

    }

    get name() {

        return this._name;

    }

    set name(value) {

        if (value.trim() === "") {

            throw new Error("Name cannot be empty.");

        }

        this._name = value;

    }

}

const student = new Student("Aman");

console.log(student.name);

student.name = "Rahul";

console.log(student.name);
```

Output:

```text
Aman
Rahul
```

### Understanding

When you write:

```javascript
student.name
```

JavaScript invokes the getter.

When you write:

```javascript
student.name = "Rahul";
```

JavaScript invokes the setter.

### Better Encapsulation Using a Private Field

```javascript
class Student {

    #name;

    constructor(name) {

        this.name = name;

    }

    get name() {

        return this.#name;

    }

    set name(value) {

        if (typeof value !== "string" || value.trim() === "") {

            throw new Error("Invalid student name.");

        }

        this.#name = value.trim();

    }

}

const student = new Student(" Aman ");

console.log(student.name);
```

Output:

```text
Aman
```

The setter validates and normalizes the value.

💡 Getters and setters are useful when property access requires validation, calculation or controlled behaviour.

---

# 🧬 PART 6 — INHERITANCE

# 18. What Is Inheritance?

Imagine you're building a university management application.

You have:

- Student.
- Teacher.
- Administrator.

All three entities share some properties:

- Name.
- Age.
- Email.

But each also has specialized behaviour.

Instead of repeating common code, we can create a base class.

### 📖 Definition

Inheritance is an OOP mechanism in which a class derives properties and methods from another class.

The original class is commonly called:

- Parent class.
- Base class.
- Superclass.

The derived class is commonly called:

- Child class.
- Derived class.
- Subclass.

### Visual Representation

```text
             Person
                |
       ┌────────┼────────┐
       |        |        |
       v        v        v
    Student   Teacher  Admin
```

The child classes inherit common functionality from `Person`.

---

# 19. Creating Inheritance Using extends

JavaScript uses the `extends` keyword.

Example:

```javascript
class Person {

    constructor(name, age) {

        this.name = name;

        this.age = age;

    }

    displayInfo() {

        console.log(this.name);

        console.log(this.age);

    }

}

class Student extends Person {

    constructor(name, age, branch) {

        super(name, age);

        this.branch = branch;

    }

    displayBranch() {

        console.log(this.branch);

    }

}

const student = new Student("Aman", 20, "CSE");

student.displayInfo();

student.displayBranch();
```

Output:

```text
Aman
20
CSE
```

### Understanding the Code

Parent class:

```javascript
class Person
```

Contains shared properties and methods.

Child class:

```javascript
class Student extends Person
```

Inherits from `Person`.

The child constructor calls:

```javascript
super(name, age);
```

This invokes the parent constructor.

Then:

```javascript
this.branch = branch;
```

Initializes the child-specific property.

---

# 20. Understanding super()

The `super` keyword is used in derived classes to access parent-class functionality.

### Calling Parent Constructor

```javascript
super(name, age);
```

In a derived class constructor, you must call `super()` before accessing `this`.

Incorrect:

```javascript
class Student extends Person {

    constructor(name, age) {

        this.name = name;

        super(name, age);

    }

}
```

This throws a ReferenceError.

Correct:

```javascript
class Student extends Person {

    constructor(name, age) {

        super(name, age);

    }

}
```

### Calling Parent Methods

Suppose:

```javascript
class Person {

    display() {

        console.log("Person information");

    }

}

class Student extends Person {

    display() {

        super.display();

        console.log("Student information");

    }

}

const student = new Student();

student.display();
```

Output:

```text
Person information

Student information
```

`super.display()` invokes the parent implementation.

---

# 21. Method Overriding

A child class can provide its own implementation of an inherited method.

Example:

```javascript
class Animal {

    speak() {

        console.log("Animal makes a sound.");

    }

}

class Dog extends Animal {

    speak() {

        console.log("Dog barks.");

    }

}

const dog = new Dog();

dog.speak();
```

Output:

```text
Dog barks.
```

The child method overrides the inherited method for instances of the child class.

### Calling the Parent Version

```javascript
class Dog extends Animal {

    speak() {

        super.speak();

        console.log("Dog barks.");

    }

}
```

Now both messages are displayed.

---

# 🎭 PART 7 — POLYMORPHISM

# 22. What Is Polymorphism?

The word polymorphism comes from:

```text
Poly = Many

Morph = Forms
```

### 📖 Definition

Polymorphism is an OOP principle that allows different objects to provide different implementations of a common operation or interface.

In simple words:

🧠 Different objects can respond differently to the same method call.

### Example

```javascript
class Animal {

    speak() {

        console.log("Animal makes a sound.");

    }

}

class Dog extends Animal {

    speak() {

        console.log("Dog barks.");

    }

}

class Cat extends Animal {

    speak() {

        console.log("Cat meows.");

    }

}

const animals = [

    new Dog(),

    new Cat(),

    new Animal()

];

animals.forEach(animal => {

    animal.speak();

});
```

Output:

```text
Dog barks.

Cat meows.

Animal makes a sound.
```

### Understanding

The same method call:

```javascript
animal.speak();
```

produces different behaviour depending on the actual object.

This is a practical example of runtime polymorphism through method overriding.

---

# 23. Polymorphism in Real Applications

Imagine a payment application.

It supports:

- UPI.
- Credit cards.
- Wallets.

Each payment method performs payment differently.

```javascript
class PaymentMethod {

    pay(amount) {

        throw new Error("pay() must be implemented.");

    }

}

class UpiPayment extends PaymentMethod {

    pay(amount) {

        console.log(`Paid ₹${amount} using UPI.`);

    }

}

class CardPayment extends PaymentMethod {

    pay(amount) {

        console.log(`Paid ₹${amount} using Card.`);

    }

}

class WalletPayment extends PaymentMethod {

    pay(amount) {

        console.log(`Paid ₹${amount} using Wallet.`);

    }

}

function processPayment(paymentMethod, amount) {

    paymentMethod.pay(amount);

}

processPayment(new UpiPayment(), 500);

processPayment(new CardPayment(), 1000);

processPayment(new WalletPayment(), 300);
```

Output:

```text
Paid ₹500 using UPI.

Paid ₹1000 using Card.

Paid ₹300 using Wallet.
```

The processing function does not need separate logic for every payment method.

It relies on a common operation: `pay()`.

This makes the design easier to extend.

---

# 🎨 PART 8 — ABSTRACTION

# 24. What Is Abstraction?

Imagine using an ATM.

You:

1. Insert your card.
2. Enter your PIN.
3. Select withdrawal.
4. Enter the amount.

You do not need to understand every internal operation of the banking network.

The system hides internal complexity and exposes the necessary operations.

This is abstraction.

### 📖 Definition

Abstraction is an OOP principle that exposes essential functionality while hiding unnecessary implementation details.

### JavaScript Example

JavaScript does not have a dedicated `abstract class` keyword.

We can model an abstract-like base class using runtime checks.

```javascript
class Shape {

    constructor() {

        if (new.target === Shape) {

            throw new Error("Shape cannot be instantiated directly.");

        }

    }

    calculateArea() {

        throw new Error("calculateArea() must be implemented.");

    }

}

class Circle extends Shape {

    constructor(radius) {

        super();

        this.radius = radius;

    }

    calculateArea() {

        return Math.PI * this.radius ** 2;

    }

}

const circle = new Circle(5);

console.log(circle.calculateArea());
```

Output:

```text
78.53981633974483
```

### Understanding

`Shape` defines the expected operation:

```javascript
calculateArea()
```

`Circle` provides its implementation.

The base class communicates what operation is expected without providing a general area formula.

### Important

This is an abstraction pattern, not a native JavaScript abstract class declaration.

In TypeScript, abstract classes and abstract methods are supported directly.

---

# 🧩 PART 9 — COMPOSITION

# 25. What Is Composition?

Inheritance is not always the best way to reuse behaviour.

Imagine:

- A Car has an Engine.
- A Computer has a Processor.
- A Student has an Address.

These relationships represent containment or ownership, not necessarily inheritance.

### 📖 Definition

Composition is a design approach in which complex objects are built by combining smaller objects or components.

### Example

```javascript
class Engine {

    start() {

        console.log("Engine started.");

    }

}

class Car {

    constructor() {

        this.engine = new Engine();

    }

    startCar() {

        this.engine.start();

        console.log("Car started.");

    }

}

const car = new Car();

car.startCar();
```

Output:

```text
Engine started.

Car started.
```

### Understanding

A Car is not an Engine.

A Car has an Engine.

This is a composition relationship.

### Inheritance vs Composition

| Inheritance | Composition |
|---|---|
| Represents an "is-a" relationship | Represents a "has-a" or component relationship |
| Child inherits parent behaviour | Object uses other components |
| Uses `extends` | Combines objects |
| Can create tightly coupled hierarchies | Often encourages flexible designs |

💡 A common engineering principle is to prefer composition when inheritance does not represent a genuine relationship.

---

# 🏢 PART 10 — COMPLETE PRACTICAL PROJECT

# 26. Build a Bank Account Management System

Now let's combine OOP concepts into one small application.

### Requirements

The system should:

- Create bank accounts.
- Store account holders.
- Maintain private balances.
- Allow deposits.
- Allow withdrawals.
- Prevent invalid amounts.
- Display account details.
- Track the total number of accounts.

### Implementation

```javascript
class BankAccount {

    static totalAccounts = 0;

    #balance;

    constructor(owner, initialBalance = 0) {

        if (typeof owner !== "string" || owner.trim() === "") {

            throw new Error("Invalid account owner.");

        }

        if (
            !Number.isFinite(initialBalance) ||
            initialBalance < 0
        ) {

            throw new Error("Invalid initial balance.");

        }

        this.owner = owner.trim();

        this.#balance = initialBalance;

        BankAccount.totalAccounts++;

    }

    deposit(amount) {

        if (!Number.isFinite(amount) || amount <= 0) {

            throw new Error("Invalid deposit amount.");

        }

        this.#balance += amount;

        return this.#balance;

    }

    withdraw(amount) {

        if (!Number.isFinite(amount) || amount <= 0) {

            throw new Error("Invalid withdrawal amount.");

        }

        if (amount > this.#balance) {

            throw new Error("Insufficient balance.");

        }

        this.#balance -= amount;

        return this.#balance;

    }

    get balance() {

        return this.#balance;

    }

    displayDetails() {

        console.log(`Account Holder: ${this.owner}`);

        console.log(`Balance: ₹${this.#balance}`);

    }

    static getTotalAccounts() {

        return BankAccount.totalAccounts;

    }

}

const account1 = new BankAccount("Aman", 5000);

const account2 = new BankAccount("Rahul", 3000);

account1.deposit(2000);

account1.withdraw(1000);

account1.displayDetails();

console.log("Total Accounts:", BankAccount.getTotalAccounts());
```

Output:

```text
Account Holder: Aman

Balance: ₹6000

Total Accounts: 2
```

### Concepts Used

| Concept | Implementation |
|---|---|
| Class | `BankAccount` |
| Object | `account1`, `account2` |
| Constructor | `constructor()` |
| Instance property | `owner` |
| Private field | `#balance` |
| Instance methods | `deposit()`, `withdraw()` |
| Getter | `balance` |
| Static property | `totalAccounts` |
| Static method | `getTotalAccounts()` |
| Encapsulation | Private balance and controlled methods |
| Validation | Input checks |

### Engineering Improvement

A production banking system would need considerably more:

- Persistent storage.
- Authentication and authorization.
- Transaction history.
- Concurrency control.
- Atomic financial operations.
- Audit logging.
- Currency precision rules.
- Regulatory compliance.

This example demonstrates OOP structure, not a production banking implementation.

---

# 🧪 PART 11 — TESTING AND DEBUGGING

# 27. Common OOP Mistakes

## Mistake 1 — Forgetting `new`

Incorrect:

```javascript
class Student {

    constructor(name) {

        this.name = name;

    }

}

const student = Student("Aman");
```

Calling a class without `new` causes a TypeError.

Correct:

```javascript
const student = new Student("Aman");
```

## Mistake 2 — Forgetting `this`

Incorrect:

```javascript
class Student {

    constructor(name) {

        name = name;

    }

}
```

The parameter is assigned to itself.

The instance does not receive the property.

Correct:

```javascript
this.name = name;
```

## Mistake 3 — Forgetting super()

Incorrect:

```javascript
class Student extends Person {

    constructor(name) {

        this.name = name;

    }

}
```

This causes a ReferenceError because `this` cannot be accessed before calling `super()` in a derived constructor.

Correct:

```javascript
class Student extends Person {

    constructor(name) {

        super(name);

    }

}
```

## Mistake 4 — Accessing Private Fields Externally

```javascript
class Account {

    #balance = 1000;

}

const account = new Account();

console.log(account.#balance);
```

This is a SyntaxError.

Use a public getter or method.

## Mistake 5 — Confusing Static and Instance Methods

```javascript
class Calculator {

    static add(a, b) {

        return a + b;

    }

}

const calculator = new Calculator();

calculator.add(10, 20);
```

This fails because `add()` belongs to the class.

Correct:

```javascript
Calculator.add(10, 20);
```

## Mistake 6 — Incorrect Method Context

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

const display = student.display;

display();
```

The method was extracted, so it no longer has the original object as its receiver.

Use:

```javascript
const display = student.display.bind(student);

display();
```

## Mistake 7 — Using Inheritance for Every Relationship

A Car is not an Engine.

It has an Engine.

Use composition for this relationship instead of inheritance.

---

# 🏢 PART 12 — HYPOTHETICAL INDUSTRY REALITY CHECK

# 28. Scenario: University Management Platform

Imagine a development team is building a university management platform.

The application manages:

- Students.
- Teachers.
- Administrators.
- Courses.
- Departments.

### 🚨 Production Problem

Initially, developers create separate classes for every type of user.

Each class repeats:

- Name.
- Email.
- Phone.
- Profile display.
- Contact validation.

As the application grows, changes must be repeated in multiple places.

### 🔍 Root Cause

Common user functionality is duplicated.

There is no consistent model for shared behaviour.

### 🛠️ Improved Design

```javascript
class User {

    constructor(name, email) {

        this.name = name;

        this.email = email;

    }

    displayProfile() {

        console.log(`Name: ${this.name}`);

        console.log(`Email: ${this.email}`);

    }

}

class Student extends User {

    constructor(name, email, branch) {

        super(name, email);

        this.branch = branch;

    }

    displayProfile() {

        super.displayProfile();

        console.log(`Branch: ${this.branch}`);

    }

}

class Teacher extends User {

    constructor(name, email, subject) {

        super(name, email);

        this.subject = subject;

    }

    displayProfile() {

        super.displayProfile();

        console.log(`Subject: ${this.subject}`);

    }

}

const users = [

    new Student("Aman", "aman@example.com", "CSE"),

    new Teacher("Rahul", "rahul@example.com", "Mathematics")

];

users.forEach(user => {

    user.displayProfile();

});
```

### Expected Behaviour

Each user shares common profile information.

Students display their branch.

Teachers display their subject.

The same method call works with different object types.

### Engineering Improvements

- Shared behaviour is centralized.
- Specialized behaviour remains in derived classes.
- Method overriding supports different implementations.
- New user types can be added without rewriting the complete system.

### Trade-Offs

Inheritance is useful when the relationship is genuinely hierarchical.

However, excessive inheritance can create:

- Tight coupling.
- Deep class hierarchies.
- Difficult maintenance.
- Fragile base-class dependencies.

For independent capabilities, composition may be more appropriate.

### Career Connection

OOP is relevant to:

- Backend application architecture.
- Android application development.
- Enterprise software.
- Game development.
- Framework design.
- API services.
- Desktop applications.

**This is a hypothetical engineering scenario.**

---

# 📈 PART 13 — PERFORMANCE AND DESIGN

# 29. Important Engineering Considerations

OOP is not automatically better or faster than procedural or functional programming.

The goal is maintainable software design.

### Consider These Factors

**1. Object Creation**

Creating large numbers of objects consumes memory.

**2. Encapsulation**

Private fields help protect object invariants.

**3. Inheritance**

Reuse should not create unnecessary dependencies.

**4. Composition**

Smaller independent components can improve flexibility.

**5. Static Members**

Use static members for class-level functionality, not arbitrary global storage.

**6. Validation**

Objects should reject invalid states where practical.

### Example: Maintaining an Invariant

A bank account balance should not become negative through an ordinary withdrawal.

```javascript
withdraw(amount) {

    if (amount > this.#balance) {

        throw new Error("Insufficient balance.");

    }

    this.#balance -= amount;

}
```

The method protects an important business rule.

This is a central benefit of well-designed encapsulation.

---

# 🎓 PART 14 — AKTU EXAMINATION PREPARATION

# 30. Important 2-Mark Questions

1. Define Object-Oriented Programming.
2. What is a class?
3. What is an object?
4. Define constructor.
5. What is the purpose of `this`?
6. What is an instance method?
7. Define static method.
8. What is encapsulation?
9. What are private class fields?
10. What is inheritance?
11. What is the purpose of `extends`?
12. What is the purpose of `super()`?
13. Define polymorphism.
14. Define abstraction.
15. What is composition?
16. What are getters and setters?

# 31. Important 5-Mark Questions

1. Explain classes and objects with examples.
2. Explain constructors in JavaScript.
3. Explain the `this` keyword.
4. Differentiate between static and instance methods.
5. Explain encapsulation using private fields.
6. Explain getters and setters.
7. Explain inheritance using `extends`.
8. Explain method overriding.
9. Explain polymorphism with examples.
10. Explain abstraction.
11. Differentiate between inheritance and composition.

# 32. Important 10-Mark Questions

1. Explain Object-Oriented Programming and its principles in JavaScript.
2. Explain classes, objects and constructors with suitable programs.
3. Explain encapsulation and abstraction with examples.
4. Explain inheritance and polymorphism in JavaScript.
5. Explain static methods, instance methods, getters and setters.
6. Explain composition and inheritance with suitable examples.
7. Develop a JavaScript program demonstrating OOP concepts.

### 📝 AKTU Answer-Writing Strategy

For a 10-mark answer:

1. Write the definition.
2. Explain the concept.
3. Draw a suitable relationship diagram if relevant.
4. Explain syntax.
5. Write a JavaScript program.
6. Show output.
7. Explain the practical application.

---

# 💼 PART 15 — INTERVIEW PREPARATION

# 33. Important Interview Questions

### Q1. What is OOP?

OOP is a programming paradigm that organizes software around objects combining data and behaviour.

### Q2. What is the difference between a class and an object?

A class defines a blueprint. An object is an instance created using that blueprint.

### Q3. What is a constructor?

A special class method that initializes a newly constructed object.

### Q4. What is `this`?

In an ordinary method call, `this` generally refers to the receiver object. Its value depends on how the function is invoked.

### Q5. What is the difference between static and instance methods?

Static methods belong to the class. Instance methods are available through instances.

### Q6. What is encapsulation?

Encapsulation combines data and related behaviour while controlling access to internal state.

### Q7. How do you create private fields in JavaScript?

Use the `#` prefix inside a class.

### Q8. What is inheritance?

Inheritance allows a class to derive functionality from another class.

### Q9. What is method overriding?

A derived class provides its own implementation of an inherited method.

### Q10. What is polymorphism?

Different objects respond differently to a common operation or interface.

### Q11. Does JavaScript support multiple class inheritance?

JavaScript classes support single class inheritance through `extends`. Multiple inheritance-like designs can be achieved using composition and other patterns.

### Q12. What is abstraction?

Abstraction exposes essential functionality while hiding implementation details.

### Q13. What is composition?

Composition builds complex objects by combining smaller components.

### Q14. Does JavaScript support abstract classes?

JavaScript does not provide a dedicated abstract class keyword. Abstract-like behaviour can be implemented using runtime checks or TypeScript's abstract classes.

### Q15. Why prefer composition over inheritance in some designs?

Composition often provides greater flexibility and reduces tight coupling between class hierarchies.

---

# 🧠 PART 16 — KNOWLEDGE CHECK

# 34. Predict the Output

Do not execute the code immediately.

Dry-run each program.

## Challenge 1 — Classes and Objects

```javascript
class Student {

    constructor(name) {

        this.name = name;

    }

    display() {

        console.log(this.name);

    }

}

const s1 = new Student("Aman");

const s2 = new Student("Rahul");

s1.display();

s2.display();
```

Predict the output.

## Challenge 2 — Constructor and Instance Properties

```javascript
class Car {

    constructor(brand) {

        this.brand = brand;

    }

}

const car1 = new Car("Toyota");

const car2 = new Car("Honda");

car1.brand = "BMW";

console.log(car1.brand);

console.log(car2.brand);
```

Why does changing `car1` not change `car2`?

## Challenge 3 — Static Properties

```javascript
class Counter {

    static count = 0;

    constructor() {

        Counter.count++;

    }

}

new Counter();

new Counter();

new Counter();

console.log(Counter.count);
```

Predict the output.

## Challenge 4 — Encapsulation

```javascript
class Account {

    #balance = 1000;

    deposit(amount) {

        this.#balance += amount;

    }

    getBalance() {

        return this.#balance;

    }

}

const account = new Account();

account.deposit(500);

console.log(account.getBalance());
```

What is the final balance?

## Challenge 5 — Inheritance

```javascript
class Animal {

    speak() {

        console.log("Animal speaks");

    }

}

class Dog extends Animal {

    speak() {

        console.log("Dog barks");

    }

}

const dog = new Dog();

dog.speak();
```

Why does the parent implementation not run automatically?

## Challenge 6 — super()

```javascript
class Person {

    constructor(name) {

        this.name = name;

    }

}

class Student extends Person {

    constructor(name, branch) {

        super(name);

        this.branch = branch;

    }

}

const student = new Student("Aman", "CSE");

console.log(student.name);

console.log(student.branch);
```

Explain the execution order.

## Challenge 7 — Polymorphism

```javascript
class Animal {

    speak() {

        console.log("Animal sound");

    }

}

class Dog extends Animal {

    speak() {

        console.log("Bark");

    }

}

class Cat extends Animal {

    speak() {

        console.log("Meow");

    }

}

const animals = [

    new Dog(),

    new Cat(),

    new Animal()

];

animals.forEach(animal => animal.speak());
```

Predict all three outputs.

---

# 🔴 PART 17 — ENGINEERING CHALLENGE

# 35. Build a Student Management System Using OOP

Now build a small application using the concepts from this chapter.

### Requirements

Create a base class:

```javascript
class Person {

    // Your implementation

}
```

It should contain:

- Name.
- Age.
- Email.
- A method to display basic information.

Create a derived class:

```javascript
class Student extends Person {

    // Your implementation

}
```

It should contain:

- Roll number.
- Branch.
- Semester.
- Marks.

### Required Features

**1. Constructor**

Initialize all student details.

**2. Display Information**

Display name, age, email, branch and semester.

**3. Calculate Average**

Use an appropriate method to calculate average marks.

**4. Update Semester**

Create a method to update the semester.

**5. Encapsulation**

Use a private field for marks or another appropriate internal property.

**6. Validation**

Reject:

- Empty names.
- Negative ages.
- Invalid email-like input.
- Invalid marks.
- Invalid semester values.

**7. Static Method**

Add a static method that returns the number of students created.

**8. Method Overriding**

Override the display method in the Student class.

### Difficulty Levels

| Level | Task | Skills Tested |
|---|---|---|
| 🟢 Beginner | Create Person class | Classes and objects |
| 🟡 Intermediate | Create Student class | Constructors and inheritance |
| 🟠 Advanced | Add private marks | Encapsulation |
| 🔴 Engineering | Complete management system | OOP design and validation |

### Additional Challenge

Create a `Teacher` class that also extends `Person`.

Then process both students and teachers through a common `displayInfo()` method.

This will demonstrate polymorphism.

---

# 🧪 PART 18 — TESTING STRATEGY

# 36. Test Your OOP Application

A professional implementation should include tests such as:

| Test Case | Expected Behaviour |
|---|---|
| Create valid student | Object created |
| Empty student name | Rejected |
| Negative age | Rejected |
| Valid marks | Stored successfully |
| Invalid marks | Rejected |
| Update semester | Semester changes |
| Calculate average | Correct result |
| Access private field externally | Prevented |
| Create second student | Independent instance |
| Create teacher | Correct inherited properties |
| Call overridden method | Child implementation runs |

### Important Engineering Principle

Do not test only whether a class can create objects.

Test whether it maintains valid state throughout its lifetime.

---

# 📚 PART 19 — CHAPTER COMPLETION CHECKLIST

# 37. Completion Checklist

- [ ] I understand Object-Oriented Programming.
- [ ] I understand programming paradigms.
- [ ] I can explain procedural vs OOP.
- [ ] I understand classes.
- [ ] I can create objects.
- [ ] I understand constructors.
- [ ] I understand instance properties.
- [ ] I understand instance methods.
- [ ] I understand `this`.
- [ ] I can use static properties.
- [ ] I can create static methods.
- [ ] I understand encapsulation.
- [ ] I can use private fields.
- [ ] I understand getters and setters.
- [ ] I understand inheritance.
- [ ] I can use `extends`.
- [ ] I understand `super()`.
- [ ] I understand method overriding.
- [ ] I understand polymorphism.
- [ ] I understand abstraction.
- [ ] I understand composition.
- [ ] I can design reusable classes.
- [ ] I completed the bank account practical.
- [ ] I attempted the engineering challenge.
- [ ] I attempted the knowledge check.

---

# 🚀 PART 20 — WHAT'S NEXT?

# CHAPTER 17 — PROTOTYPES, INHERITANCE & PROTOTYPE CHAIN

We've learned how JavaScript classes provide a convenient syntax for OOP.

But JavaScript has a deeper mechanism behind object inheritance.

That mechanism is called the **Prototype System**.

### Upcoming Topics

1. Understanding prototypes.
2. `Object.getPrototypeOf()`.
3. `Object.setPrototypeOf()`.
4. The prototype property.
5. Constructor functions.
6. Prototype inheritance.
7. Prototype chain.
8. Property lookup.
9. `hasOwnProperty()`.
10. `Object.create()`.
11. Class syntax vs prototype-based inheritance.
12. Method sharing through prototypes.
13. Prototype-related debugging.
14. Practical prototype experiments.

🔥 **Internship Day 17:** Understanding JavaScript's object model and how inheritance works internally.

---

> 💡 **Final Engineering Advice**
>
> Classes provide structure.
>
> Objects represent actual instances.
>
> Constructors initialize objects.
>
> Encapsulation protects internal state.
>
> Inheritance enables shared behaviour.
>
> Polymorphism enables different implementations through a common interface.
>
> Abstraction hides unnecessary implementation details.
>
> Composition combines smaller components into larger systems.
>
> Don't use OOP simply because a project supports it. Use it when it makes the software easier to understand, extend, test and maintain.
>
> **Good software design is about choosing the right structure for the problem.** 🚀
