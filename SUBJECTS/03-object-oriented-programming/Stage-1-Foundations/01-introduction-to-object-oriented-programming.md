# Module 01 — Introduction to Object-Oriented Programming 🧠

![Module 01](https://img.shields.io/badge/Module-01-9b72cf)
![Stage I](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Level](https://img.shields.io/badge/Level-Beginner%20%E2%86%92%20Advanced-6c9bcf)
![Approach](https://img.shields.io/badge/Approach-Technical%20%2B%20Professional-7b9acc)

> **Learning philosophy:** Don't memorise programming concepts. Build a mental model of how software works, understand why a concept exists, and then learn how engineers use it to solve real problems. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 What are we going to learn? 🤔

Imagine you are asked to develop a university management application. 🎓

The university wants software that can:

- Register students.
- Store faculty information.
- Manage departments.
- Maintain course details.
- Record attendance.
- Manage examinations.
- Generate academic reports.

Now, think about something. 🧐

Would you create a separate variable for every student, every teacher, every course and every department?

What happens when the university has:

- 10 students?
- 1,000 students?
- 100,000 students?

Your program would become difficult to organise, understand, modify and maintain. 😵‍💫

This is where programming approaches such as Object-Oriented Programming become useful.

OOP gives programmers a way to organise software around meaningful entities, their information and their responsibilities.

## 1.2 Learning objectives

After completing this module, you should be able to:

### Technical objectives 💻

1. Explain what programming and software are.
2. Understand why programming languages and programming paradigms exist.
3. Explain what Object-Oriented Programming means.
4. Understand the relationship between data and behaviour.
5. Identify objects and classes conceptually.
6. Explain the basic motivation behind OOP.
7. Identify situations where OOP is useful.
8. Understand the basic limitations of OOP.
9. Recognise how different programming languages support object-oriented concepts.
10. Understand the difference between learning OOP and designing complete software.

### Professional objectives 🧑🏻‍💻

1. Understand a software requirement.
2. Identify users and their needs.
3. Break a large problem into smaller responsibilities.
4. Recognise entities in a real-world problem.
5. Understand why maintainability matters.
6. Explain basic software design decisions.
7. Identify poorly organised software.
8. Communicate technical ideas clearly.

---

# 02. Prerequisites and Knowledge Connections 🔗

You do not need advanced mathematics or previous OOP knowledge for this module. ❤️

You only need to understand a few basic ideas.

| Concept | Beginner-level understanding |
|---|---|
| Computer | An electronic machine that processes information |
| Program | Instructions given to a computer |
| Programming | Writing instructions for a computer |
| Variable | A named storage location for information |
| Function | A reusable block of instructions |
| Data | Information that a program works with |
| Input | Information supplied to a program |
| Output | Information produced by a program |

## 2.1 A tiny programming example

Consider:

```cpp
#include <iostream>
using namespace std;

int main() {
    int age = 20;

    cout << age;

    return 0;
}
```

Let's understand it without overcomplicating things. 😂

- `int age = 20;` creates a variable.
- `age` is the variable's name.
- `20` is the stored value.
- `cout` displays information.
- `main()` is the starting function of this C++ program.

The computer executes instructions and produces output.

**Output:**

```text
20
```

Congratulations! You have already understood the foundation upon which larger software systems are built. 🎉

---

# 03. Real-World Problem and Industry Context 🌍

Before understanding OOP, we need to understand the problem it helps address.

## 3.1 What is software? 💻

Software is a collection of programs, data and related instructions that enable a computer system to perform particular tasks.

Examples:

| Software | Purpose |
|---|---|
| WhatsApp | Communication |
| Google Chrome | Web browsing |
| Android | Operating system |
| Spotify | Music streaming |
| Banking application | Financial services |
| University portal | Academic management |
| Linux | Operating system |

Software can be extremely small or incredibly complex.

A calculator program might contain a few functions.

An operating system might contain millions of lines of code distributed across thousands of components.

Both are software, but their engineering requirements are very different.

## 3.2 What happens when software becomes large? 🏗️

Imagine building a banking application.

It needs to support:

- Customers.
- Bank accounts.
- Transactions.
- Deposits.
- Withdrawals.
- Authentication.
- Notifications.
- Reports.

Now imagine putting every operation into one enormous function.

Something like:

```cpp
void bankingApplication() {
    // Customer registration

    // Account creation

    // Deposits

    // Withdrawals

    // Transaction processing

    // Authentication

    // Notifications

    // Reports
}
```

At first, this might work.

But as the application grows, problems begin appearing.

### Problem 1: Complexity 😵

One function starts handling too many responsibilities.

### Problem 2: Maintenance 🛠️

Changing one operation may accidentally affect another.

### Problem 3: Reusability ♻️

The same logic may be duplicated in multiple places.

### Problem 4: Collaboration 👥

Multiple developers working on the same huge section of code may conflict with one another.

### Problem 5: Testing 🧪

It becomes difficult to test individual responsibilities independently.

These are software engineering problems, not merely syntax problems.

## 3.3 The central question

How can we organise a program so that its components are easier to understand, maintain, extend and test?

One answer is to use an object-oriented approach.

---

# 04. Conceptual Foundations 📚

## 4.1 First, what is programming? 🧑🏻‍💻

Programming is the process of designing and writing instructions that tell a computer how to perform a task.

A programmer generally works through this cycle:

```text
Understand the problem
        |
        v
Design a solution
        |
        v
Write the program
        |
        v
Execute the program
        |
        v
Observe the result
        |
        v
Test and improve
```

Programming is not simply typing code.

It involves problem-solving, logical reasoning, design and verification.

## 4.2 What is a programming language? 🌐

A programming language is a formal language used to express instructions and computational operations.

Examples include:

- C
- C++
- Java
- Python
- JavaScript
- C#
- Kotlin
- Rust
- Go
- Swift

Different languages have different syntax, execution models, memory models and programming features.

Consider printing a message.

**C++:**

```cpp
#include <iostream>

int main() {
    std::cout << "Hello World";
}
```

**Python:**

```python
print("Hello World")
```

**Java:**

```java
class Main {
    public static void main(String[] args) {
        System.out.println("Hello World");
    }
}
```

Different syntax, same basic objective.

This is important because programming concepts are often more fundamental than the syntax of an individual language.

## 4.3 What is a programming paradigm? 🧩

A programming paradigm is a general style or approach used to organise and express computational solutions.

Think of it as a way of thinking about how a problem should be solved.

Imagine you want to prepare food. 🍳

You could:

1. Follow a detailed sequence of instructions.
2. Organise the kitchen around different responsibilities.
3. Describe the desired result and let a system determine how to achieve it.

These represent different styles of organising work.

Programming paradigms provide similar approaches to organising computation.

Some major paradigms include:

| Paradigm | Main idea |
|---|---|
| Procedural | Organise instructions into procedures and functions |
| Object-oriented | Organise software around objects and their responsibilities |
| Functional | Organise computation around functions and expressions |
| Declarative | Describe what result is wanted |
| Event-driven | Organise execution around events |
| Logic programming | Express facts and logical relationships |

We will study these properly in Module 02.

For now, remember:

**A programming paradigm describes how we approach and organise a programming problem.**

---

## 4.4 What is Object-Oriented Programming? 🎯

Object-Oriented Programming, commonly called OOP, is a programming paradigm that organises software around objects containing data and associated behaviour.

Let's break that definition into smaller pieces.

### Object

An object is a software entity that can represent something meaningful within a program.

### Data

Data describes information associated with an object.

### Behaviour

Behaviour describes the operations or actions associated with an object.

### Example: A student 🎓

A student has information:

- Name.
- Roll number.
- Age.
- Course.

A student can also perform or participate in actions:

- Register for a course.
- Attend a class.
- Submit an assignment.
- View examination results.

We can represent this conceptually:

```text
              STUDENT
                 |
       +---------+---------+
       |                   |
       v                   v
      DATA              BEHAVIOUR
       |                   |
   Name                Register()
   Roll Number         AttendClass()
   Age                 SubmitAssignment()
   Course              ViewResult()
```

This is the central mental model of OOP.

An object brings related information and operations together.

**Important:** An object does not have to represent a physical object. It can represent an abstract concept such as a transaction, session, payment or network connection.

---

## 4.5 Why is it called Object-Oriented? 🤨

Let's separate the two words.

**Object:** A software entity containing state and associated behaviour.

**Oriented:** Organised or structured around something.

Therefore:

Object-Oriented Programming means organising a program around objects and their interactions.

It does not mean that every real-world noun must become a class.

Good software design requires judgement about which concepts deserve independent representations.

---

## 4.6 What is a class? 🏭

A class is a type or blueprint that defines the structure and behaviour of its objects.

Think about a biscuit factory. 🍪

A factory uses a design or specification to produce many biscuits.

The specification describes their expected shape and properties.

Similarly, a class defines the structure and operations that its objects can have.

```text
            CLASS: STUDENT
          (Conceptual Blueprint)
                   |
          +--------+--------+
          |        |        |
          v        v        v
       Object 1  Object 2  Object 3
       Aman      Riya      Rahul
```

In a conventional class-based language, multiple objects can be created from one class.

Example:

```cpp
class Student {
public:
    string name;
    int age;
};
```

This defines a class named `Student`.

We can create objects:

```cpp
Student student1;
Student student2;
```

Here:

- `Student` is the class.
- `student1` is an object.
- `student2` is another object.

The two objects have the same class as their type, but they can hold different values.

### Visual example

```text
           STUDENT CLASS
                |
       Defines structure
                |
       +--------+--------+
       |                 |
       v                 v
    student1          student2
       |                 |
    Aman, 20          Riya, 19
```

A class is not the same thing as an object.

A class defines a type.

An object is an instance of that type.

**Language note:** This particular class-based model applies directly to C++, Java, Python and C#. Languages such as Go and Rust use different mechanisms for representing data and behaviour.

---

# 05. Mathematical and Logical Foundations 🧮

OOP is not primarily a mathematical subject, but logical thinking is essential.

Let's establish a few useful mental models.

## 5.1 Data + Behaviour = Object Model

For introductory understanding, consider:

```text
Object = State + Behaviour + Identity
```

This is a conceptual model, not a universal programming-language equation.

### State

The current information associated with an object.

Example:

```text
Student:
Name = Aman
Age = 20
Semester = 3
```

### Behaviour

Operations associated with the object.

```text
RegisterCourse()
AttendClass()
ViewResult()
```

### Identity

The property that distinguishes one object from another.

Two students may have the same name and age, but they are still different students.

```text
Student A:
Name = Aman
Roll = 101

Student B:
Name = Aman
Roll = 102
```

Their values overlap, but their identities are different.

## 5.2 An object as a state machine 🔄

Objects can change their state when operations occur.

Consider a bank account.

```text
             Initial State
             Balance = ₹1000
                   |
                   |
              Deposit ₹500
                   |
                   v
             New State
             Balance = ₹1500
                   |
                   |
             Withdraw ₹200
                   |
                   v
             Final State
             Balance = ₹1300
```

The object maintains information and its state changes through operations.

This idea will become important when we study encapsulation, object lifecycle and state management.

## 5.3 State transition model

A simple logical representation:

```text
New State = Operation(Current State, Input)
```

For a bank account:

```text
New Balance = Current Balance + Deposit Amount
```

If:

```text
Current Balance = 1000
Deposit Amount  = 500
```

Then:

```text
New Balance = 1500
```

A real banking implementation must also validate the amount, currency, account status, transaction permissions and other rules.

---

# 06. Internal Working and Architecture ⚙️

Let's understand what actually happens when an object is created.

## 6.1 Object creation

Consider:

```cpp
class Student {
public:
    int age;
};

int main() {
    Student student1;

    student1.age = 20;
}
```

Conceptually, the following happens:

1. The compiler processes the class definition.
2. The program declares an object named `student1`.
3. Storage for that object is obtained according to its storage duration and implementation.
4. The object can be accessed through its name.
5. Its `age` member is assigned the value `20`.

A simplified illustration:

```text
          CLASS DEFINITION
          Student
          +---------+
          | age     |
          +---------+
                |
                v
           OBJECT
          student1
          +---------+
          | age=20  |
          +---------+
```

## 6.2 Do all objects occupy the same memory?

No. Each object generally has its own storage for non-static data members.

For example:

```cpp
Student student1;
Student student2;

student1.age = 20;
student2.age = 19;
```

Conceptually:

```text
student1                student2
+---------+             +---------+
| age = 20|             | age = 19|
+---------+             +---------+
```

They have the same class type but different object state.

There are language-specific exceptions and implementation details, such as static members, empty objects, optimisations and object representations.

We will study memory layout in Stage III.

## 6.3 Where do methods live?

In conventional class-based programming, member functions describe operations associated with a class.

They are not normally duplicated as separate machine-code copies for every object.

For example:

```cpp
class Student {
public:
    int age;

    void displayAge() {
        std::cout << age;
    }
};
```

Every object can invoke `displayAge()`.

The function operates using the particular object's state.

This is an important distinction:

```text
Object-specific state
        +
Shared class-defined behaviour
```

---

# 07. Multi-Language Concept Comparison 🌐

OOP is not restricted to C++.

Different languages support different object models and programming styles.

Let's compare them.

## 7.1 C++

C++ supports class-based OOP along with procedural, generic and other programming techniques.

```cpp
#include <iostream>
#include <string>

class Student {
public:
    std::string name;

    void introduce() {
        std::cout << "Hello, I am " << name;
    }
};

int main() {
    Student student;
    student.name = "Aman";

    student.introduce();
}
```

Important characteristics:

- Classes and objects.
- Access control.
- Inheritance.
- Polymorphism.
- Manual and automatic resource-management techniques.
- Value and reference semantics.

C++ is particularly relevant to systems programming and performance-sensitive applications.

## 7.2 Java

Java uses a class-based object model.

```java
class Student {
    String name;

    void introduce() {
        System.out.println("Hello, I am " + name);
    }
}

public class Main {
    public static void main(String[] args) {
        Student student = new Student();

        student.name = "Aman";
        student.introduce();
    }
}
```

Important characteristics:

- Classes and objects.
- Interfaces.
- Inheritance.
- Runtime polymorphism.
- Garbage collection.
- JVM execution environment.

Java is widely used in enterprise systems and Android development.

## 7.3 Python

Python supports OOP with a dynamic object model.

```python
class Student:
    def __init__(self, name):
        self.name = name

    def introduce(self):
        print("Hello, I am", self.name)


student = Student("Aman")

student.introduce()
```

Important characteristics:

- Dynamic typing.
- Classes and objects.
- Multiple inheritance.
- Duck typing.
- Special methods.
- Runtime object behaviour.

Python is widely used in automation, backend development, AI and data engineering.

## 7.4 C#

C# provides a class-based object-oriented model within the .NET ecosystem.

```csharp
using System;

class Student
{
    public string Name;

    public void Introduce()
    {
        Console.WriteLine("Hello, I am " + Name);
    }
}

class Program
{
    static void Main()
    {
        Student student = new Student();

        student.Name = "Aman";
        student.Introduce();
    }
}
```

Important characteristics:

- Classes and objects.
- Interfaces.
- Properties.
- Inheritance.
- Delegates and events.
- .NET runtime.

## 7.5 JavaScript

JavaScript uses a prototype-based object model.

```javascript
const student = {
    name: "Aman",

    introduce() {
        console.log(`Hello, I am ${this.name}`);
    }
};

student.introduce();
```

Important characteristics:

- Objects.
- Prototypes.
- Dynamic properties.
- First-class functions.
- Prototype delegation.

JavaScript objects are not fundamentally based on the same class model as C++ and Java, although JavaScript also provides `class` syntax.

## 7.6 TypeScript

TypeScript adds static typing and class syntax to JavaScript.

```typescript
class Student {
    constructor(public name: string) {}

    introduce(): void {
        console.log(`Hello, I am ${this.name}`);
    }
}

const student = new Student("Aman");

student.introduce();
```

TypeScript helps developers describe expected structures and catch many errors before runtime.

Its types are primarily used during development and compilation; they do not automatically create runtime validation.

## 7.7 Kotlin

```kotlin
class Student(val name: String) {
    fun introduce() {
        println("Hello, I am $name")
    }
}

fun main() {
    val student = Student("Aman")
    student.introduce()
}
```

Kotlin supports classes, interfaces, inheritance and other modern programming features.

It is particularly relevant to Android development.

## 7.8 Rust

Rust does not use conventional class-based OOP.

It uses structs, enums, traits and ownership.

```rust
struct Student {
    name: String,
}

impl Student {
    fn introduce(&self) {
        println!("Hello, I am {}", self.name);
    }
}

fn main() {
    let student = Student {
        name: String::from("Aman"),
    };

    student.introduce();
}
```

Rust combines data structures with implementation blocks and uses traits to express shared behaviour.

Its ownership and borrowing model provides compile-time memory-safety guarantees for many classes of errors.

## 7.9 Go

Go uses structs, methods and interfaces, favouring composition over traditional class inheritance.

```go
package main

import "fmt"

type Student struct {
    Name string
}

func (s Student) Introduce() {
    fmt.Println("Hello, I am", s.Name)
}

func main() {
    student := Student{Name: "Aman"}

    student.Introduce()
}
```

Go is not a conventional class-based OOP language.

It supports object-oriented design through composition, methods and interfaces.

## 7.10 Comparative summary

| Language | Object model |
|---|---|
| C++ | Class-based |
| Java | Class-based |
| Python | Dynamic class-based |
| C# | Class-based |
| JavaScript | Prototype-based |
| TypeScript | JavaScript model with static type system and class syntax |
| Kotlin | Class-based |
| Rust | Structs, traits and ownership |
| Go | Structs, methods and interfaces |
| Swift | Classes, structs, enums and protocols |

### Important engineering lesson 🧠

Do not assume that every language implements OOP identically.

A good software engineer understands the underlying concept and then applies the language's idiomatic mechanisms.

---

# 08. Language-Specific Implementation — Building Our First Object 🛠️

Now let's create something ourselves.

Our objective is to represent a student.

## 8.1 C++ implementation

```cpp
#include <iostream>
#include <string>

class Student {
public:
    std::string name;
    int age;
    int rollNumber;

    void displayInformation() {
        std::cout << "Name: " << name << '\n';
        std::cout << "Age: " << age << '\n';
        std::cout << "Roll Number: " << rollNumber << '\n';
    }
};

int main() {
    Student student1;

    student1.name = "Aman";
    student1.age = 20;
    student1.rollNumber = 101;

    student1.displayInformation();

    return 0;
}
```

Output:

```text
Name: Aman
Age: 20
Roll Number: 101
```

## 8.2 Understand every important component

```cpp
class Student
```

Defines a class.

```cpp
std::string name;
```

Defines a data member.

```cpp
int age;
```

Defines another data member.

```cpp
void displayInformation()
```

Defines a member function.

```cpp
Student student1;
```

Creates an object.

```cpp
student1.name = "Aman";
```

Accesses and modifies a data member.

```cpp
student1.displayInformation();
```

Calls a member function.

## 8.3 Create multiple objects

```cpp
Student student1;
Student student2;

student1.name = "Aman";
student1.age = 20;
student1.rollNumber = 101;

student2.name = "Riya";
student2.age = 19;
student2.rollNumber = 102;
```

Each object maintains its own state.

## 8.4 Python implementation

```python
class Student:
    def __init__(self, name, age, roll_number):
        self.name = name
        self.age = age
        self.roll_number = roll_number

    def display_information(self):
        print("Name:", self.name)
        print("Age:", self.age)
        print("Roll Number:", self.roll_number)


student1 = Student("Aman", 20, 101)

student1.display_information()
```

Notice something interesting. 👀

Python uses:

```python
self
```

to refer to the current instance in an instance method.

C++ uses an implicit object parameter that can be accessed through:

```cpp
this
```

The syntax differs, but the underlying idea is related.

We will study these mechanisms in later modules.

---

# 09. Visualisation and Worked Examples 🎨

This section uses visual mental models to make the concepts easier to remember.

## 9.1 The blueprint factory model 🏭

Imagine a factory manufacturing smartphones.

The design specification defines:

- Screen.
- Battery.
- Storage.
- Camera.

The factory produces multiple devices using that specification.

In a class-based program:

```text
          CLASS: SMARTPHONE
                 |
        +--------+--------+
        |        |        |
        v        v        v
      Phone A  Phone B  Phone C
```

Each object can have different values.

```text
Phone A                 Phone B
+----------------+      +----------------+
| Storage: 128GB |      | Storage: 256GB |
| Battery: 5000  |      | Battery: 5000  |
| Colour: Black  |      | Colour: Blue   |
+----------------+      +----------------+
```

One class, multiple objects.

## 9.2 The restaurant model 🍽️

Imagine a restaurant.

It contains:

- Customers.
- Orders.
- Menu items.
- Payments.
- Staff.

An order has information:

```text
Order ID
Items
Quantity
Total Price
```

An order also has operations:

```text
Add Item
Remove Item
Calculate Total
Confirm Order
Cancel Order
```

We can represent the order as:

```text
              ORDER
                |
       +--------+--------+
       |                 |
       v                 v
    INFORMATION        OPERATIONS
       |                 |
    Order ID          Add Item
    Items             Remove Item
    Quantity          Calculate Total
    Total Price       Confirm Order
                      Cancel Order
```

This is a useful way of identifying candidate objects in a software requirement.

## 9.3 The game character model 🎮

Consider a game character.

Its state might include:

```text
Health = 100
Energy = 80
Level = 5
```

Its behaviour might include:

```text
Move()
Attack()
Defend()
Heal()
```

After receiving damage:

```text
Before:
Health = 100

After receiving 25 damage:
Health = 75
```

The object changes its state.

## 9.4 Interactive mental model: Explore an object

Try changing the student information below and observe how the object's state changes. 🧠







**What should you observe?**

- Changing the name changes the object's state.
- Creating another student creates another instance.
- Selecting different instances shows different information.
- Both instances follow the same conceptual class definition.

This is the relationship between a class, objects, state and behaviour.

---

# 10. Practical Coding Laboratory 🧪

## Lab 01 — Create a Student Class

**Objective:** Understand how a class represents a type and how an object stores its own information.

### Requirements

Create a `Student` class with:

- Name.
- Age.
- Roll number.

Add a function:

```text
displayInformation()
```

Create at least three student objects.

### Expected output

```text
Student 1
Name: Aman
Age: 20
Roll Number: 101

Student 2
Name: Riya
Age: 19
Roll Number: 102

Student 3
Name: Rahul
Age: 21
Roll Number: 103
```

### Additional challenge

Add another function:

```text
isAdult()
```

It should determine whether the student's age is at least 18.

Do not copy the solution immediately.

Try implementing it yourself first.

## Lab 02 — Create a Bank Account

Create an object representing a bank account.

Required information:

- Account holder.
- Account number.
- Balance.

Required operations:

- Display account information.
- Deposit money.
- Withdraw money.

For now, focus on understanding how information and related operations can be grouped.

Later, we will improve this design using encapsulation and validation.

## Lab 03 — Create a Mobile Phone Model

Represent a mobile phone using an object.

Possible information:

- Brand.
- Model.
- Storage.
- Battery percentage.

Possible operations:

- Power on.
- Power off.
- Display specifications.
- Charge battery.

Challenge yourself to create two different phone objects.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 Identify objects from requirements

Consider this requirement:

> A library management application must maintain books, members and borrowing records.

Identify the important entities.

Possible answer:

```text
Library System
    |
    +-- Book
    |
    +-- Member
    |
    +-- Borrowing Record
```

Now identify possible information and behaviour.

| Entity | Information | Possible operations |
|---|---|---|
| Book | Title, ISBN, author | Display details |
| Member | Name, member ID | Register |
| Borrowing Record | Date, due date | Calculate due date |

This is an introductory form of object-oriented analysis.

## 11.2 Avoid the noun-equals-class mistake

A common beginner mistake is converting every noun into a class.

For example:

```text
The student reads a book in the library.
```

Possible nouns:

- Student.
- Book.
- Library.

But should every noun automatically become a class?

No.

You must analyse:

- Does it have independent state?
- Does it have meaningful responsibilities?
- Does it need to be represented separately?
- Does the software need to manage its lifecycle?
- Does it have relationships with other entities?

Software modelling is a reasoning activity, not a grammar exercise.

## 11.3 Brute-force versus organised design

Imagine maintaining 100 student records.

A simple procedural approach could use separate arrays and functions.

An object-oriented design could represent each student as an object.

Neither approach is automatically superior.

The correct choice depends on requirements, complexity, language, team, performance constraints and maintenance needs.

OOP is a design tool, not a magic solution.

---

# 12. Requirements and Design Exercise 📋

## Exercise: University Management Application

A university wants a basic academic management system.

### Step 1 — Understand the problem

What is the software expected to accomplish?

Possible requirements:

1. Register students.
2. Maintain faculty information.
3. Store department information.
4. Maintain course details.
5. Associate students with courses.
6. Associate faculty with departments.

### Step 2 — Identify stakeholders

Possible stakeholders:

- Students.
- Faculty members.
- Department administrators.
- University administration.
- Technical maintenance team.

### Step 3 — Identify candidate entities

```text
University
    |
    +-- Student
    |
    +-- Faculty
    |
    +-- Department
    |
    +-- Course
```

### Step 4 — Identify responsibilities

For example:

**Student**

- Maintain student information.
- Participate in course registration.
- View academic information.

**Faculty**

- Maintain faculty information.
- Participate in teaching activities.
- Access assigned course information.

**Department**

- Maintain department information.
- Organise academic offerings.

### Step 5 — Identify relationships

Examples:

- A department may have multiple faculty members.
- A course may belong to a department.
- Students may register for multiple courses.

These are preliminary modelling assumptions and must be verified against actual university requirements.

### Step 6 — Document your design

Create:

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
ENTITY_RESPONSIBILITIES.md
CLASS_DIAGRAM.md
DESIGN_DECISIONS.md
```

These are your first professional software design artefacts.

---

# 13. Software Development Workflow 🏗️

Understanding OOP is only one part of software engineering.

Professional developers work through a repeatable engineering process.

## 13.1 From requirement to implementation

```text
       REQUIREMENT
            |
            v
      UNDERSTANDING
            |
            v
       PROBLEM ANALYSIS
            |
            v
        DOMAIN MODEL
            |
            v
      SOFTWARE DESIGN
            |
            v
       IMPLEMENTATION
            |
            v
          TESTING
            |
            v
         CODE REVIEW
            |
            v
          DELIVERY
```

This is a simplified workflow, not a universal mandatory sequence.

Real software development is iterative.

Developers frequently revisit requirements, designs and implementations.

## 13.2 Example professional task

**Task ID:** UNI-001

**Title:** Design the Student Entity

**Description:**

Analyse the student entity required by the university management application.

**Expected deliverables:**

- Identify student information.
- Identify student responsibilities.
- Document assumptions.
- Describe relationships.
- Produce an initial design.

**Acceptance criteria:**

- The student entity has a clearly documented purpose.
- Its information is identified.
- Its responsibilities are understandable.
- Relationships are documented.
- Design assumptions are recorded.

This is how an engineering task differs from simply being told to write a class.

---

# 14. Git and GitHub Practice 🐙

Software engineers need to maintain a history of their work.

Git is a distributed version-control system.

GitHub provides a platform for hosting repositories and collaborating on software.

## 14.1 Your first repository workflow

Create a repository for your learning project.

Suggested repository:

```text
university-management-system
```

Initial commands:

```bash
git init

git add .

git commit -m "Initial project setup"
```

Connect your local repository to a remote repository:

```bash
git remote add origin <repository-url>

git push -u origin main
```

Replace `<repository-url>` with your actual repository URL.

## 14.2 Recommended development branch

```bash
git switch -c feature/student-domain-model
```

After completing the design:

```bash
git add .

git commit -m "Add initial student domain model"

git push -u origin feature/student-domain-model
```

Create a pull request and describe:

- What you implemented.
- Why it was implemented.
- What requirements it addresses.
- What assumptions were made.
- What remains incomplete.

### Professional habit

A commit message should explain the purpose of a change.

Avoid messages such as:

```text
update
changes
final
final2
working
```

Prefer:

```text
Add initial student domain model
Document university management requirements
Define student entity responsibilities
```

---

# 15. Testing and Quality Assurance 🧪

A program compiling successfully does not automatically mean it is correct.

Testing helps verify whether software behaves as expected.

## 15.1 Basic testing example

Suppose a student object stores:

```text
Name = Aman
Age = 20
Roll = 101
```

Possible tests:

| Test | Expected result |
|---|---|
| Create a student | Object is created successfully |
| Store a name | Name is available |
| Store an age | Age is available |
| Create two students | Their states remain independent |
| Display information | Correct information is displayed |

## 15.2 Think about edge cases

What happens if:

- The name is empty?
- The age is negative?
- The roll number is duplicated?
- The student is not registered?
- The data is missing?

These questions help you develop a quality-oriented engineering mindset.

## 15.3 Basic quality characteristics

| Characteristic | Meaning |
|---|---|
| Correctness | Produces expected results |
| Maintainability | Can be modified without unnecessary difficulty |
| Reliability | Behaves consistently |
| Security | Protects data and operations |
| Reusability | Components can be used again appropriately |
| Testability | Behaviour can be verified |
| Performance | Uses computational resources appropriately |

---

# 16. Debugging and Code Review 🔍

## 16.1 What is debugging?

Debugging is the process of identifying, analysing and correcting defects in software.

Suppose your program displays:

```text
Name: Aman
Age: 0
```

But you expected:

```text
Name: Aman
Age: 20
```

Possible reasons include:

- The age was never assigned.
- The wrong object was accessed.
- The value was overwritten.
- The program contains a logic error.

Instead of randomly changing code, investigate the cause.

## 16.2 What is code review?

Code review is the process of examining another developer's changes to identify defects and improve quality.

A reviewer might ask:

- Is the class responsible for one clear concept?
- Are names understandable?
- Are values validated?
- Is the code unnecessarily complicated?
- Are there missing tests?
- Does the implementation match the requirements?

Code review is not about proving someone wrong.

It is about improving the software together. 🤝

---

# 17. Industry Applications of OOP 🌍

OOP is used in many software domains.

## 17.1 Android applications 📱

Android applications frequently use classes, interfaces, components and objects.

Examples include:

- Application components.
- Data models.
- Repository classes.
- Service abstractions.
- UI components.

Kotlin and Java are especially relevant here.

## 17.2 Game development 🎮

Games can represent:

- Players.
- Enemies.
- Weapons.
- Vehicles.
- Game levels.
- Inventory items.

Different objects interact to create game behaviour.

## 17.3 Banking systems 🏦

Possible domain entities:

- Customer.
- Account.
- Transaction.
- Payment.
- Loan.

OOP can help organise the domain model and business responsibilities.

However, real financial software also requires transaction safety, concurrency control, security and regulatory compliance.

## 17.4 Operating systems ⚙️

Operating systems are not necessarily designed entirely using OOP.

C and other programming techniques are common in low-level system components.

Nevertheless, object-oriented concepts can be useful in system libraries, management tools and higher-level abstractions.

## 17.5 Web applications 🌐

OOP may be used in:

- Backend services.
- Domain models.
- Controllers.
- Business logic.
- Data-access components.

Modern web development also uses functional, declarative and other programming approaches.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment: Analyse a University Management System

**Assignment ID:** STAGE-I-M01-A01

**Training level:** L1 — Guided Developer Training.

### Scenario

You have joined a software development team as a trainee developer.

Your team is planning a university management application.

Your responsibility is to analyse the problem and produce an initial object-oriented domain model.

### Task 1 — Requirement analysis

Write down at least:

- Five functional requirements.
- Three non-functional requirements.
- Four stakeholders.

### Task 2 — Entity identification

Identify at least five candidate entities.

### Task 3 — Responsibility analysis

For each entity, document:

- Its purpose.
- Its information.
- Its responsibilities.
- Its relationships.

### Task 4 — Design explanation

Explain why you selected an object-oriented approach.

Also explain one situation where another programming paradigm might be more appropriate.

### Task 5 — Professional documentation

Prepare:

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
ENTITY_RESPONSIBILITIES.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

### Task 6 — Presentation

Explain your design as if you were presenting it during a development-team meeting.

You should be able to justify:

- Why each entity exists.
- Why each responsibility belongs to that entity.
- Which assumptions you made.
- Which requirements still need clarification.

---

# 19. Engineering Challenge 🚀

## Challenge: Design a Smart Banking System

This challenge requires you to think like a software engineer.

### Scenario

A bank wants to develop a software system that supports:

1. Customer registration.
2. Bank account creation.
3. Deposits.
4. Withdrawals.
5. Balance enquiries.
6. Transaction records.

### Your mission

Develop a preliminary domain model.

Possible entities:

```text
Banking System
      |
      +-- Customer
      |
      +-- Account
      |
      +-- Transaction
```

### Questions to solve

1. What information should a customer maintain?
2. What information should an account maintain?
3. Should a transaction be an independent entity?
4. Which operations belong to an account?
5. Which operations require coordination between multiple entities?
6. How should invalid transactions be handled?
7. How would you prevent a withdrawal from violating account rules?
8. Which data should be protected?
9. How could the system be tested?
10. Would OOP alone be sufficient to build a production banking system?

**Advanced challenge:** Implement the preliminary design in C++, Java and Python, then compare the differences in object creation, data access, memory management and error handling.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Test

1. Define programming.
2. What is software?
3. What is a programming paradigm?
4. Define Object-Oriented Programming.
5. What is an object?
6. What is a class?
7. Differentiate between data and behaviour.
8. What is object identity?

### T2 — Language Understanding

1. How does C++ represent classes and objects?
2. How does Java create an object?
3. What is `self` in Python?
4. What is prototype-based programming?
5. Why is Rust not conventionally class-based?
6. How does Go support object-oriented design?

### T3 — Logical Reasoning

1. Can two objects have the same class?
2. Can two objects have different states?
3. Can an object exist without representing a physical entity?
4. Does every noun in a requirement need a class?
5. Is OOP always better than procedural programming?

### T4 — Implementation Test

Create a class representing a book.

It should contain:

- Title.
- Author.
- ISBN.

Create two objects and display their information.

### T5 — Engineering Test

Analyse a small library management requirement and identify:

- Entities.
- Responsibilities.
- Relationships.
- Possible classes.
- Design assumptions.

## Professional Assessment

### P1 — Requirement Analysis

Can you identify what the user actually needs?

### P2 — Problem Decomposition

Can you break a large problem into manageable components?

### P3 — Domain Modelling

Can you identify meaningful entities and responsibilities?

### P4 — Documentation

Can another developer understand your design without asking you to explain every detail?

### P5 — Design Justification

Can you explain why your design is appropriate?

---

# 21. Mastery and Progress Tracker 📈

Documentation completion and actual mastery are separate measurements.

Do not mark a concept mastered simply because you have read it.

| Level | Description | Evidence |
|---|---|---|
| L0 | Not Started | No meaningful study |
| L1 | Concepts Understood | Can explain concepts without copying |
| L2 | Implementation Completed | Can create and execute basic implementations |
| L3 | Standard Problems Solved | Can solve normal exercises independently |
| L4 | Unfamiliar Problems Solved | Can apply knowledge to unfamiliar requirements |
| L5 | Advanced Mastery Demonstrated | Can design, justify, test and review solutions |

### Module 01 checklist

- [ ] Understand programming and software.
- [ ] Understand programming languages.
- [ ] Explain programming paradigms.
- [ ] Explain OOP.
- [ ] Understand objects.
- [ ] Understand classes.
- [ ] Understand state and behaviour.
- [ ] Understand object identity.
- [ ] Implement a basic class in C++.
- [ ] Implement a basic class in Python.
- [ ] Compare multiple language object models.
- [ ] Identify candidate entities from requirements.
- [ ] Complete the student laboratory.
- [ ] Complete the banking challenge.
- [ ] Document the university management domain model.
- [ ] Complete technical assessment.
- [ ] Complete professional assessment.
- [ ] Explain your design independently.

### Mastery record

```text
Module: 01
Title: Introduction to Object-Oriented Programming

Documentation Status: Not Started
Conceptual Mastery: L0
Implementation Mastery: L0
Problem-Solving Mastery: L0
Professional Mastery: L0

Technical Assessment: Pending
Professional Assessment: Pending

Engineering Evidence: Pending
Overall Mastery: L0
```

Update these values only after producing evidence.

---

# 22. Completion Criteria and Next Steps 🏁

## 22.1 When is this module complete?

You should be able to explain the following without relying on memorised textbook definitions:

- What programming is.
- Why software is developed.
- Why programming paradigms exist.
- What OOP means.
- Why objects group information and behaviour.
- How a class differs from an object.
- How objects maintain their own state.
- Why OOP can help organise larger software.
- Why OOP is not appropriate for every situation.
- How object-oriented concepts differ across programming languages.

You should also have completed:

- At least two small programming exercises.
- One comparative language exercise.
- One domain-modelling assignment.
- One professional design document.
- One technical and professional assessment.

## 22.2 Common misconceptions to eliminate 🚫

| Misconception | Correct understanding |
|---|---|
| OOP means everything must be a class | Good design uses appropriate abstractions |
| A class and object are identical | A class defines a type; an object is an instance |
| OOP is only C++ | Many languages support object-oriented techniques |
| OOP always improves performance | Performance depends on implementation and workload |
| OOP is always better than procedural programming | Paradigm selection depends on the problem |
| Objects only represent physical things | Objects can represent abstract concepts |
| Learning syntax means mastering OOP | Mastery requires design and practical reasoning |

## 22.3 What comes next? ➡️

**Module 02 — Programming Paradigms: Procedural, Object-Oriented and Functional.**

In the next module, we will compare different ways of solving the same problem.

We will implement comparable solutions, analyse their structure and understand why professional engineers choose different paradigms for different situations.

---

# Final Mental Model 🧠

Remember this entire module through one picture:

```text
                  SOFTWARE
                     |
                     v
                PROGRAMMING
                     |
                     v
             PROGRAMMING PARADIGMS
                     |
          +----------+----------+
          |          |          |
          v          v          v
      Procedural   OOP      Functional
                     |
                     v
                  OBJECTS
                     |
             +-------+-------+
             |               |
             v               v
           STATE          BEHAVIOUR
             |               |
             +-------+-------+
                     |
                     v
              SOFTWARE DESIGN
                     |
                     v
             SOFTWARE ENGINEERING
                     |
                     v
              WORKING SOFTWARE
```

The most important lesson:

**Programming is not just about telling a computer what to do. It is about designing a clear, reliable and maintainable way for software to solve real problems.** ❤️

---

## Module 01 — Final Reminder 🌸

Don't rush to finish the module.

Read the concepts, draw the diagrams yourself, implement the examples, break your code intentionally, debug it and explain what you have learned in your own words.

A developer who can explain why a design works is developing a much stronger engineering foundation than someone who can only reproduce code.

**Understand first. Implement second. Optimise third. Demonstrate mastery through evidence.** 🚀
