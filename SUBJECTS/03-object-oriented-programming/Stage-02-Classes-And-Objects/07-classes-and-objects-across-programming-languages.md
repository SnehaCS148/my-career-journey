# Module 07 — Classes and Objects Across Programming Languages

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage II:** Classes and Objects  
> **Module:** 07 of 48  
> **Training Level:** L1 — Guided Developer Training  
> **Technical Focus:** Classes, Objects, Instantiation, Object Models and Language Comparison  
> **Professional Focus:** Designing and Developing Reusable Software Components

---

# 1. Module Introduction 🎯

## 1.1 Welcome to Module 07!

Imagine that you want to build a university management application. 🎓

The application must manage:

- Students.
- Teachers.
- Courses.
- Departments.
- Classrooms.
- Examination records.

Every student has certain information:

- Name.
- Roll number.
- Age.
- Department.
- Email address.

Every student can also perform certain actions:

- Register for a course.
- Update permitted information.
- View academic records.
- Request a certificate.

Now imagine writing separate variables and functions for every student.

For example:

```cpp
string student1Name = "Aman";
int student1Roll = 101;

string student2Name = "Rahul";
int student2Roll = 102;

string student3Name = "Priya";
int student3Roll = 103;
```

This works for three students.

But what happens when the university has 10,000 students? 😭

You would have thousands of variables and would struggle to organise the code.

We need a better solution.

**We need a reusable blueprint that describes what a student is and what a student can do.**

That blueprint is called a class in class-based object-oriented languages.

An individual student represented using that blueprint is an object.

Let's understand this properly.

## 1.2 What You Will Learn

By the end of this module, you should be able to:

1. Explain what a class is.
2. Explain what an object is.
3. Distinguish between classes and objects.
4. Understand object instantiation.
5. Identify attributes and methods.
6. Understand object identity and object state.
7. Understand object references.
8. Understand how objects are represented in memory.
9. Create objects in multiple programming languages.
10. Understand class-based and prototype-based object models.
11. Understand why different languages implement similar concepts differently.
12. Design reusable software components.
13. Write and test basic object-oriented programs.
14. Compare equivalent implementations across languages.

---

# 2. Prerequisites and Knowledge Connections 🧩

Before beginning, revise these concepts from earlier modules.

| Previous Concept | Connection to This Module |
|---|---|
| Variables | Store information |
| Data Types | Define the kind of information |
| Functions | Represent reusable operations |
| Objects | Combine state and behaviour |
| Identity | Distinguishes individual objects |
| State | Represents an object's current information |
| Behaviour | Represents what an object can do |
| Programming Paradigms | Explains why different languages organise programs differently |

### Quick Revision

Consider:

```cpp
int age = 20;
```

Here:

- `int` is the data type.
- `age` is the variable.
- `20` is the stored value.

Now consider:

```cpp
void study() {
    cout << "Studying...";
}
```

Here:

- `void` is the return type.
- `study` is the function name.
- The function performs an operation.

A class allows us to organise related data and operations into a reusable software definition.

---

# 3. Real-World Problem and Industry Context 🌍

## 3.1 The Blueprint Analogy

Imagine an architect designing a residential building. 🏠

The architect creates a blueprint containing:

- Number of rooms.
- Door positions.
- Window positions.
- Electrical arrangements.
- Structural dimensions.

The blueprint describes how houses should be constructed.

But the blueprint itself is not a physical house.

Different houses can be constructed using the same blueprint.

Similarly:

- A class describes the structure and behaviour of objects.
- Objects are individual entities created according to that class definition.

### Visualisation

```text
                  CLASS: HOUSE
                (Conceptual Blueprint)
                         |
           +-------------+-------------+
           |             |             |
           v             v             v
        House A       House B       House C
        Object 1      Object 2      Object 3

        White         Blue          Grey
        2 Rooms       3 Rooms       4 Rooms
        1 Floor       2 Floors      1 Floor
```

The blueprint is shared.

Each constructed house has its own individual characteristics.

The same idea applies to software.

## 3.2 University Example

Suppose we define a `Student` class.

Its conceptual structure might be:

```text
                  STUDENT CLASS
                       |
             +---------+---------+
             |                   |
             v                   v
          DATA                 ACTIONS
             |                   |
       +-----+------+       +----+------+
       |     |      |       |           |
      Name  Roll  Age     Study()    Display()
```

Now create three students:

```text
                 STUDENT CLASS
                       |
          +------------+------------+
          |            |            |
          v            v            v
       Student 1    Student 2    Student 3
          |            |            |
       Aman          Rahul         Priya
       101           102           103
       20            21            19
```

All three objects follow the same class definition.

However, their states are different.

This is the fundamental idea behind classes and objects.

## 3.3 Industry Applications

Classes and objects are used in many software domains.

| Industry | Example Classes or Types |
|---|---|
| Banking | Account, Transaction, Customer |
| E-commerce | Product, Cart, Order |
| Healthcare | Patient, Doctor, Appointment |
| Education | Student, Teacher, Course |
| Gaming | Player, Enemy, Weapon |
| Android | Activity, ViewModel, Application components |
| Automotive Software | Vehicle, Sensor, Controller |
| AI Software | Model, Dataset, Trainer |
| Operating Systems | Process abstractions, device abstractions |
| Web Development | User, Session, Request |

Important: not every software component must be represented by a class. Good engineering means choosing an appropriate abstraction for the problem.

---

# 4. Conceptual Foundations 🧠

## 4.1 What Is a Class?

A **class** is a programmer-defined type or blueprint that specifies the structure and behaviour of its instances in a class-based object model.

A class commonly defines:

1. Attributes or data members.
2. Methods or member functions.
3. Access rules.
4. Other type-level declarations.

Example:

```cpp
class Student {
public:
    string name;
    int rollNumber;

    void study() {
        cout << name << " is studying.";
    }
};
```

Let's understand each part.

| Code | Meaning |
|---|---|
| `class` | Keyword used to declare a class |
| `Student` | Class name |
| `public` | Access specifier |
| `string name` | Data member |
| `int rollNumber` | Data member |
| `study()` | Member function |
| `{ }` | Class body |

The class defines what its objects can contain and what operations they can perform.

It does not mean that every possible object must have identical values.

## 4.2 What Is an Object?

An **object** is an individual entity created or represented according to an object model.

In a conventional class-based language, an object is commonly an instance of a class.

Example:

```cpp
Student s1;
```

Here:

- `Student` is the class.
- `s1` is the variable used to access the object.
- The declaration creates a `Student` object with automatic storage duration in this example.

Now:

```cpp
s1.name = "Aman";
s1.rollNumber = 101;
```

We assign values to the object's data members.

The object now has a particular state.

## 4.3 Class vs Object

This distinction is extremely important.

| Class | Object |
|---|---|
| Defines a type or blueprint | Represents an individual entity |
| Describes available structure and behaviour | Has its own state and identity where applicable |
| Declared or defined in source code | Created or represented during program execution |
| Can describe how instances are constructed | Is an individual instance |
| One class can have many objects | Each object belongs to an appropriate type or object model |

### Memory Trick 🧠

**Class = Blueprint.**

**Object = Constructed Entity.**

Do not confuse the design with the thing created from that design.

---

# 5. Attributes and Methods

A class commonly combines information and operations.

## 5.1 What Are Attributes?

Attributes are named data elements associated with an object or type.

Consider a student.

```text
Student
  |
  +-- name
  +-- rollNumber
  +-- age
  +-- department
```

These attributes describe information associated with a student.

Example:

```cpp
class Student {
public:
    string name;
    int rollNumber;
    int age;
};
```

An individual object can hold its own attribute values.

```cpp
Student s1;
s1.name = "Aman";
s1.rollNumber = 101;
s1.age = 20;
```

## 5.2 What Are Methods?

Methods are operations associated with a class or object.

For example:

```cpp
class Student {
public:
    string name;

    void study() {
        cout << name << " is studying.\n";
    }

    void introduce() {
        cout << "My name is " << name << ".\n";
    }
};
```

Here:

- `study()` is a method.
- `introduce()` is a method.

A method defines an operation available through the class or its instances, depending on the language and declaration.

## 5.3 Attributes vs Methods

| Attributes | Methods |
|---|---|
| Represent data | Represent operations |
| Describe information | Describe behaviour |
| Examples: name, age | Examples: study(), display() |
| Usually accessed or modified through operations | Invoked to perform operations |

### Visualisation

```text
             OBJECT: STUDENT
                    |
          +---------+---------+
          |                   |
          v                   v
       ATTRIBUTES           METHODS
          |                   |
       Name                 Study()
       Roll                 Register()
       Age                  Introduce()
       Course               Display()
```

Think of attributes as what an object knows and methods as what it can do.

---

# 6. Object Instantiation and Object Creation ⚙️

## 6.1 What Is Instantiation?

**Instantiation** is the process of creating an instance of a type or class.

For example:

```cpp
Student s1;
Student s2;
Student s3;
```

These declarations create three separate `Student` objects.

They are instances of the same class.

### Visualisation

```text
             CLASS: STUDENT
                    |
         +----------+----------+
         |          |          |
         v          v          v
       s1          s2          s3
         |          |          |
       Aman       Rahul       Priya
       101        102         103
```

All three objects have the structure defined by the class.

Their individual data can differ.

## 6.2 Creating an Object Is Not the Same as Creating a Class

A class definition describes a type.

An object is an individual instance.

For example:

```cpp
class Car {
public:
    string brand;
};
```

This declares a class.

Now:

```cpp
Car car1;
```

This creates an object.

The difference is similar to designing a recipe and preparing an individual dish. 🍲

## 6.3 Object Creation Is Language-Dependent

Different languages use different syntax and mechanisms.

### C++

```cpp
Student s1;
```

Creates an object with automatic storage duration.

Another example:

```cpp
Student* s2 = new Student();
```

Dynamically allocates an object and returns a pointer to it.

In modern C++, prefer clear ownership management, often using smart pointers when dynamic allocation is actually needed.

### Java

```java
Student s1 = new Student();
```

Creates an object through the `new` operator.

The variable `s1` holds a reference to the object.

### Python

```python
s1 = Student()
```

Calls the class object to create an instance.

### JavaScript

```javascript
const s1 = new Student();
```

Creates an instance using a constructor function or class constructor.

### Rust

```rust
struct Student {
    name: String,
    roll_number: u32,
}

let s1 = Student {
    name: String::from("Aman"),
    roll_number: 101,
};
```

Creates a value of the `Student` structure type.

Rust does not use conventional classes.

### Go

```go
type Student struct {
    Name       string
    RollNumber int
}

s1 := Student{
    Name:       "Aman",
    RollNumber: 101,
}
```

Creates a value of a struct type.

Go uses structures and methods rather than conventional classes.

---

# 7. Object Identity, State and Equality 🔍

We studied these concepts in Module 03.

Now let's connect them to actual class implementations.

## 7.1 Object State

Object state means the current information associated with an object.

Example:

```cpp
Student s1;
s1.name = "Aman";
s1.rollNumber = 101;
s1.age = 20;
```

Its state can be represented as:

```text
S1 = {
    name: "Aman",
    rollNumber: 101,
    age: 20
}
```

Now create another object:

```cpp
Student s2;
s2.name = "Rahul";
s2.rollNumber = 102;
s2.age = 21;
```

Its state is different.

```text
S2 = {
    name: "Rahul",
    rollNumber: 102,
    age: 21
}
```

The class is the same.

The states are different.

## 7.2 Object Identity

Identity distinguishes one individual object from another.

Consider:

```cpp
Student s1;
Student s2;
```

Even if both objects contain exactly the same values, they can still be distinct objects.

```text
       OBJECT A              OBJECT B
       Identity A            Identity B
           |                     |
           v                     v
       Aman, 101             Aman, 101
```

Same data does not automatically mean same identity.

## 7.3 Identity vs Equality

Suppose:

```python
a = Student("Aman", 101)
b = Student("Aman", 101)
```

These are two separately created instances.

Their contents may be equivalent, but they are not necessarily the same object.

In Python:

```python
print(a is b)
```

Tests whether both references identify the same object.

```python
print(a == b)
```

Tests equality according to the type's equality implementation.

By default, a custom class normally uses identity-based equality unless its equality behaviour is customised.

### Java Comparison

```java
Student a = new Student("Aman", 101);
Student b = new Student("Aman", 101);

System.out.println(a == b);
```

For object references, `==` tests whether the references identify the same object.

An `equals()` implementation can define logical equality.

### C++ Comparison

```cpp
Student a;
Student b;

cout << (&a == &b);
```

Here, `&a` and `&b` obtain the addresses of the objects.

The comparison checks whether these expressions refer to the same location.

Because these are separately declared local objects, they are distinct.

**Remember:** Identity and equality are related but different concepts.

---

# 8. Object References and Variables

This is one of the most important concepts in programming.

## 8.1 What Is a Reference?

A reference or reference-like value provides a way to access an object.

The exact semantics differ between languages.

Consider Python:

```python
class Student:
    pass

s1 = Student()
s2 = s1
```

What happened?

`Student()` created one instance.

Then:

```python
s2 = s1
```

made `s2` refer to the same object.

It did not create another Student.

### Visualisation

```text
       s1 -----------+
                     |
                     v
                 +--------+
                 | OBJECT |
                 |        |
                 | Student|
                 +--------+
                     ^
                     |
       s2 -----------+
```

Both variables refer to the same object.

Therefore:

```python
print(s1 is s2)
```

Output:

```text
True
```

## 8.2 What Happens When We Modify the Object?

```python
class Student:
    def __init__(self, name):
        self.name = name

s1 = Student("Aman")
s2 = s1

s2.name = "Rahul"

print(s1.name)
```

Output:

```text
Rahul
```

Why?

Because `s1` and `s2` refer to the same object.

Changing that object's state through one reference is visible through the other.

## 8.3 Assignment Does Not Always Mean Copying

This is an important distinction.

In Python and Java, assigning an object reference to another variable does not automatically clone the object.

In C++, assignment between ordinary objects may copy their values, depending on the type and operation.

In Rust, assignment and movement depend on ownership and whether the type implements `Copy`.

Never assume that assignment has identical semantics across languages.

---

# 9. Class-Based and Prototype-Based Object Models 🧬

Not every language uses the same model.

This is where things become interesting.

## 9.1 Class-Based Object Model

In a conventional class-based model:

1. A class defines a type or object structure.
2. Instances are created from the class.
3. Objects generally use the class's defined behaviour.

Examples:

- C++.
- Java.
- C#.
- Python.
- Kotlin.

## 9.2 Prototype-Based Object Model

JavaScript has a prototype-based object model.

Objects can inherit behaviour through prototype relationships.

Example:

```javascript
const student = {
    name: "Aman",
    rollNumber: 101,

    introduce() {
        console.log(`My name is ${this.name}`);
    }
};

student.introduce();
```

Output:

```text
My name is Aman
```

Here, we created an object directly using an object literal.

There is no explicit class declaration.

JavaScript also provides `class` syntax:

```javascript
class Student {
    constructor(name, rollNumber) {
        this.name = name;
        this.rollNumber = rollNumber;
    }

    introduce() {
        console.log(`My name is ${this.name}`);
    }
}

const s1 = new Student("Aman", 101);
s1.introduce();
```

However, JavaScript's class syntax is built on its prototype-based object model.

It does not turn JavaScript into a language with the same class implementation model as Java or C++.

## 9.3 Structures and Traits in Rust

Rust does not have conventional classes.

It separates data structures from behaviour.

```rust
struct Student {
    name: String,
    roll_number: u32,
}

impl Student {
    fn introduce(&self) {
        println!("My name is {}", self.name);
    }
}

fn main() {
    let s1 = Student {
        name: String::from("Aman"),
        roll_number: 101,
    };

    s1.introduce();
}
```

Understand this:

- `struct` defines the data structure.
- `impl` defines associated functions and methods.
- `&self` borrows the current instance.
- `s1` is a value of the `Student` type.

Rust provides powerful abstraction through traits rather than conventional class inheritance.

## 9.4 Structures and Methods in Go

Go also does not have conventional classes.

It uses structures and methods.

```go
package main

import "fmt"

type Student struct {
    Name       string
    RollNumber int
}

func (s Student) Introduce() {
    fmt.Println("My name is", s.Name)
}

func main() {
    s1 := Student{
        Name:       "Aman",
        RollNumber: 101,
    }

    s1.Introduce()
}
```

Here:

- `Student` is a struct type.
- `Introduce()` is a method.
- `(s Student)` is the receiver declaration.

Go uses composition and interfaces to build larger systems.

---

# 10. The Object Model Across Programming Languages 🌐

Let's compare how different languages approach similar ideas.

## 10.1 Language Comparison Table

| Language | Main Object-Oriented Mechanism | Object Creation |
|---|---|---|
| C++ | Classes and structures | Declaration or dynamic allocation |
| Java | Classes and interfaces | `new` |
| Python | Classes and instances | Calling a class |
| C# | Classes and interfaces | `new` |
| JavaScript | Objects and prototypes | Object literal or constructor |
| TypeScript | Classes and structural typing | JavaScript runtime mechanisms |
| Kotlin | Classes and objects | Constructor invocation |
| Swift | Classes, structures and protocols | Initialisation |
| Go | Structs, methods and interfaces | Composite literals or constructor functions |
| Rust | Structs, enums and traits | Value construction |

## 10.2 Important Differences

### C++

- Supports classes and structures.
- Supports value and reference semantics.
- Provides explicit control over object lifetime.
- Supports constructors and destructors.
- Supports deterministic resource management through RAII.

### Java

- Uses classes and interfaces.
- Object variables hold references.
- Objects are normally created through constructors.
- Uses automatic garbage collection.
- Supports inheritance and dynamic method dispatch.

### Python

- Everything is an object in the language's data model.
- Classes are themselves objects.
- Supports dynamic attributes and dynamic typing.
- Uses automatic memory management.
- Supports multiple inheritance and method resolution order.

### C#

- Uses classes, structures, records and interfaces.
- Provides properties and access modifiers.
- Uses the .NET runtime.
- Supports garbage collection.
- Provides value types and reference types.

### JavaScript

- Uses prototype-based inheritance.
- Supports object literals.
- Provides class syntax.
- Uses dynamic typing.
- Objects are generally reference-based values.

### TypeScript

- Adds a static type system to JavaScript.
- Supports classes and interfaces.
- Uses structural typing in many type-checking situations.
- Compiles to JavaScript.
- Does not introduce a separate object runtime.

### Kotlin

- Supports classes, interfaces and objects.
- Supports data classes.
- Uses primary and secondary constructors.
- Supports properties and null-safety.
- Runs on the JVM in its common Android and server environments.

### Swift

- Supports classes, structures, enumerations and protocols.
- Classes have reference semantics.
- Structures have value semantics.
- Uses Automatic Reference Counting for class instances.
- Supports protocol-oriented design.

### Go

- Uses structs and methods.
- Supports interfaces.
- Uses implicit interface satisfaction.
- Encourages composition.
- Uses garbage collection.

### Rust

- Uses structs and enums for data modelling.
- Uses traits for shared behaviour.
- Uses ownership and borrowing.
- Provides deterministic destruction.
- Does not use conventional class inheritance.

## 10.3 The Important Engineering Lesson

Do not force every language into the C++ or Java model.

For example:

```text
                  COMMON PROBLEM
                        |
                        v
                REPRESENT A STUDENT
                        |
       +----------------+----------------+
       |                |                |
       v                v                v
   C++ Class         Java Class       Rust Struct
       |                |                |
       v                v                v
   Class Model       Class Model      Struct + Traits
```

The underlying problem is similar.

The language-specific design is different.

A good software engineer understands the concept and then applies the idiomatic solution for the chosen language.

---

# 11. Internal Working and Object Representation 🔬

Now let's understand what happens beyond the code.

## 11.1 Does a Class Occupy Memory?

A class definition describes a type.

An object occupies storage when an instance is created.

However, the exact implementation is language-dependent.

For example, in C++:

```cpp
class Student {
public:
    int rollNumber;
    int age;

    void introduce() {
        cout << rollNumber;
    }
};
```

An object of this class contains its non-static data members, subject to the language's object representation and implementation rules.

The member function is not normally duplicated inside every object.

Compilers commonly generate shared function code that can operate on different instances.

### Conceptual Memory View

```text
           CLASS DEFINITION
                  |
          +-------+-------+
          |               |
          v               v
      DATA MEMBERS     MEMBER FUNCTIONS
          |               |
          v               v
      Object State     Function Code
```

This is a conceptual model, not a universal physical memory layout.

## 11.2 Multiple Objects

```cpp
Student s1;
Student s2;
```

Conceptually:

```text
             OBJECTS
                |
       +--------+--------+
       |                 |
       v                 v
    OBJECT s1         OBJECT s2
       |                 |
   rollNumber         rollNumber
   age                age
```

Each object has its own non-static data members.

Both can use the same class member functions.

## 11.3 The `this` Pointer in C++

Consider:

```cpp
class Student {
public:
    int rollNumber;

    void setRollNumber(int rollNumber) {
        this->rollNumber = rollNumber;
    }
};
```

What is `this`?

Inside a non-static member function, `this` is a pointer to the object on which the function was invoked.

For:

```cpp
Student s1;
s1.setRollNumber(101);
```

The member function operates on `s1`.

Conceptually:

```text
s1.setRollNumber(101)
          |
          v
     this = &s1
          |
          v
this->rollNumber = 101
```

`this->rollNumber` means the object's data member.

The parameter `rollNumber` means the local function parameter.

They have the same name, so `this->` distinguishes the member.

## 11.4 `self` in Python

Python uses an explicit first parameter conventionally named `self`.

```python
class Student:
    def introduce(self):
        print("Hello")
```

When we call:

```python
s1 = Student()
s1.introduce()
```

Python binds the instance to the method's first parameter.

Conceptually:

```text
s1.introduce()
       |
       v
introduce(s1)
```

Unlike C++, `self` is an ordinary parameter name rather than a special keyword.

## 11.5 `this` in Java

```java
class Student {
    int rollNumber;

    void setRollNumber(int rollNumber) {
        this.rollNumber = rollNumber;
    }
}
```

Java's `this` refers to the current instance.

The concept is similar to C++, although the language's object and reference semantics differ.

---

# 12. Multi-Language Practical Implementations 💻

We will now implement the same conceptual Student component in several languages.

The goal is to understand both similarities and differences.

## 12.1 C++ Implementation

```cpp
#include <iostream>
#include <string>
using namespace std;

class Student {
public:
    string name;
    int rollNumber;

    void introduce() {
        cout << "Name: " << name << endl;
        cout << "Roll Number: " << rollNumber << endl;
    }
};

int main() {
    Student s1;

    s1.name = "Aman";
    s1.rollNumber = 101;

    s1.introduce();

    return 0;
}
```

Output:

```text
Name: Aman
Roll Number: 101
```

### Explanation

1. We declared the `Student` class.
2. We defined two data members.
3. We defined the `introduce()` method.
4. We created `s1`.
5. We assigned values.
6. We invoked the method.

## 12.2 Java Implementation

```java
class Student {
    String name;
    int rollNumber;

    void introduce() {
        System.out.println("Name: " + name);
        System.out.println("Roll Number: " + rollNumber);
    }
}

public class Main {
    public static void main(String[] args) {
        Student s1 = new Student();

        s1.name = "Aman";
        s1.rollNumber = 101;

        s1.introduce();
    }
}
```

### Explanation

Java uses:

```java
new Student()
```

to create an instance through the class constructor.

The variable `s1` holds a reference to the created object.

## 12.3 Python Implementation

```python
class Student:
    def introduce(self):
        print("Name:", self.name)
        print("Roll Number:", self.roll_number)


s1 = Student()

s1.name = "Aman"
s1.roll_number = 101

s1.introduce()
```

### Important Observation

Python allows attributes to be added to an instance dynamically in many ordinary classes.

However, this is not always desirable in professional software.

We will later learn how to define and initialise attributes properly.

## 12.4 C# Implementation

```csharp
using System;

class Student
{
    public string Name;
    public int RollNumber;

    public void Introduce()
    {
        Console.WriteLine("Name: " + Name);
        Console.WriteLine("Roll Number: " + RollNumber);
    }
}

class Program
{
    static void Main()
    {
        Student s1 = new Student();

        s1.Name = "Aman";
        s1.RollNumber = 101;

        s1.Introduce();
    }
}
```

## 12.5 JavaScript Implementation

```javascript
class Student {
    introduce() {
        console.log("Name:", this.name);
        console.log("Roll Number:", this.rollNumber);
    }
}

const s1 = new Student();

s1.name = "Aman";
s1.rollNumber = 101;

s1.introduce();
```

## 12.6 TypeScript Implementation

```typescript
class Student {
    name: string;
    rollNumber: number;

    constructor(name: string, rollNumber: number) {
        this.name = name;
        this.rollNumber = rollNumber;
    }

    introduce(): void {
        console.log("Name:", this.name);
        console.log("Roll Number:", this.rollNumber);
    }
}

const s1 = new Student("Aman", 101);

s1.introduce();
```

TypeScript provides static type checking.

For example, the compiler can detect an attempt to assign a string to `rollNumber`.

## 12.7 Kotlin Implementation

```kotlin
class Student(
    val name: String,
    val rollNumber: Int
) {
    fun introduce() {
        println("Name: $name")
        println("Roll Number: $rollNumber")
    }
}

fun main() {
    val s1 = Student("Aman", 101)

    s1.introduce()
}
```

Kotlin allows concise class declarations using primary constructors.

## 12.8 Swift Implementation

```swift
class Student {
    let name: String
    let rollNumber: Int

    init(name: String, rollNumber: Int) {
        self.name = name
        self.rollNumber = rollNumber
    }

    func introduce() {
        print("Name:", name)
        print("Roll Number:", rollNumber)
    }
}

let s1 = Student(name: "Aman", rollNumber: 101)

s1.introduce()
```

Swift uses `init` for initialisation.

## 12.9 Go Implementation

```go
package main

import "fmt"

type Student struct {
    Name       string
    RollNumber int
}

func (s Student) Introduce() {
    fmt.Println("Name:", s.Name)
    fmt.Println("Roll Number:", s.RollNumber)
}

func main() {
    s1 := Student{
        Name:       "Aman",
        RollNumber: 101,
    }

    s1.Introduce()
}
```

Go uses a struct with a method receiver.

## 12.10 Rust Implementation

```rust
struct Student {
    name: String,
    roll_number: u32,
}

impl Student {
    fn introduce(&self) {
        println!("Name: {}", self.name);
        println!("Roll Number: {}", self.roll_number);
    }
}

fn main() {
    let s1 = Student {
        name: String::from("Aman"),
        roll_number: 101,
    };

    s1.introduce();
}
```

Rust uses a structure and an implementation block.

---

# 13. Visual Language Comparison 🎨

## 13.1 Same Problem, Different Syntax

| Concept | C++ | Java | Python |
|---|---|---|---|
| Class declaration | `class Student` | `class Student` | `class Student:` |
| Object creation | `Student s1;` | `new Student()` | `Student()` |
| Instance access | `s1.name` | `s1.name` | `s1.name` |
| Current instance | `this` | `this` | `self` convention |
| Method declaration | Return type + method | Return type + method | `def` |
| Object reference | Pointer/reference | Reference | Object reference |

## 13.2 Same Concept, Different Mental Models

```text
                STUDENT DOMAIN
                      |
                      v
              COMMON REQUIREMENT
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
         C++         Java       Python
          |           |           |
          v           v           v
        Class       Class       Class
          |           |           |
          v           v           v
        Object      Object      Instance
```

The syntax differs.

The implementation details differ.

The common software problem remains recognisable.

---

# 14. Practical Coding Laboratory 🧪

This section moves from understanding to implementation.

## Lab 01 — Create Your First Class

**Objective:** Create a class and instantiate an object.

Requirements:

1. Create a class named `Car`.
2. Define `brand`.
3. Define `model`.
4. Define `year`.
5. Create an object.
6. Assign information.
7. Display its information.

Expected conceptual output:

```text
Brand: Toyota
Model: Corolla
Year: 2025
```

Implement this in:

- C++.
- Java.
- Python.

## Lab 02 — Create Multiple Objects

Create three student objects.

Expected data:

| Student | Roll Number | Age |
|---|---:|---:|
| Aman | 101 | 20 |
| Rahul | 102 | 21 |
| Priya | 103 | 19 |

Demonstrate that each object maintains its own state.

## Lab 03 — Reference Experiment

In Python:

1. Create an object.
2. Assign it to two variables.
3. Check identity.
4. Modify the object through the second variable.
5. Observe the first variable.

Then create a separate object with identical values.

Compare identity and equality.

## Lab 04 — Cross-Language Comparison

Implement the same Student model in:

- C++.
- Java.
- Python.
- TypeScript.

Document:

1. How objects are created.
2. How methods are declared.
3. How instance members are accessed.
4. How current-instance references work.
5. What differs between the languages.

---

# 15. Problem-Solving and Engineering Optimisation 🧠

## 15.1 Problem: Too Many Individual Variables

Consider:

```cpp
string student1;
string student2;
string student3;
string student4;
```

This approach becomes difficult to maintain as the number of students increases.

### Better Approach

Define a reusable type.

```cpp
class Student {
public:
    string name;
    int rollNumber;
};
```

Now create objects:

```cpp
Student students[100];
```

This demonstrates how a user-defined type can organise repeated data.

## 15.2 Problem: Repeated Behaviour

Without an organised type, we may write separate functions for different students.

With a class, related operations can be grouped with the relevant data.

This improves organisation and makes the program easier to extend.

## 15.3 Important Optimisation Principle

Do not create classes simply because you can.

Use an appropriate abstraction when it improves:

- Organisation.
- Reusability.
- Modularity.
- Correctness.
- Maintainability.
- Testing.

A small mathematical calculation may be better represented by a simple function.

A complex domain entity with state and responsibilities may benefit from a class.

---

# 16. Requirements and Design Exercise 🏗️

## Exercise: Smart University Student Component

### Scenario

A university wants a software component to manage student information.

The component must represent students and provide operations for displaying their information.

### Requirements

**Functional:**

- Store a student's name.
- Store a registration number.
- Store a department.
- Display student information.
- Support multiple student objects.

**Non-functional:**

- Clear naming.
- Maintainable structure.
- Reusable class definition.
- Understandable documentation.
- Testable behaviour.

### Design

```text
              STUDENT
                 |
       +---------+---------+
       |         |         |
       v         v         v
      Name      Roll     Department
                 |
                 v
             Operations
                 |
           +-----+-----+
           |           |
           v           v
        Display()   Update()
```

### Questions

1. Why should Student be represented as a reusable type?
2. Which information belongs to an individual student?
3. Which operations should be associated with the student?
4. Should two students share the same object?
5. How can the design be extended without duplicating code?

Document your decisions.

---

# 17. Professional Software Development Workflow 💼

Understanding syntax is only one part of engineering.

Professional developers also need to understand how software features are developed in a team.

## 17.1 Simulated Engineering Task

**Task ID:** `STAGE-II-M07-A01`

**Task Title:** Develop a Reusable Student Component.

### Task Description

Develop a reusable student representation using a programming language of your choice.

### Required Steps

1. Read the requirement.
2. Identify the entity.
3. Identify its attributes.
4. Identify its behaviour.
5. Choose an appropriate programming construct.
6. Implement the component.
7. Create multiple instances.
8. Test individual object states.
9. Document implementation decisions.
10. Review the implementation.

## 17.2 Professional Deliverables

Expected files:

```text
student-component/
│
├── README.md
├── src/
│   └── student-implementation
│
├── tests/
│   └── student-tests
│
├── docs/
│   └── DESIGN.md
│
└── .gitignore
```

This is an example project structure. Adapt file extensions and organisation to the chosen language and build system.

## 17.3 Git and GitHub Practice

Suggested workflow:

```bash
git init
git add .
git commit -m "feat: add student component"
```

For a GitHub-based workflow:

1. Create a repository.
2. Add the implementation.
3. Write a useful README.
4. Create a feature branch.
5. Implement the required functionality.
6. Add tests.
7. Commit your work.
8. Push the branch.
9. Open a pull request.
10. Review and improve the implementation.

Suggested branch:

```text
feature/student-component
```

Suggested commit messages:

```text
feat: add student class
test: add student component tests
docs: document student component design
```

---

# 18. Testing and Quality Assurance 🧪

A class can compile successfully and still behave incorrectly.

Therefore, test its behaviour.

## 18.1 Basic Test Cases

| Test Case | Expected Result |
|---|---|
| Create one Student | Object is created successfully |
| Create multiple Students | Each has independent state |
| Assign different names | Each object retains its assigned name |
| Invoke display operation | Correct information is displayed |
| Access an invalid member | Language/compiler rules are respected |

## 18.2 Example Test in Python

```python
class Student:
    def __init__(self, name, roll_number):
        self.name = name
        self.roll_number = roll_number

    def introduce(self):
        return f"{self.name} - {self.roll_number}"


s1 = Student("Aman", 101)
s2 = Student("Rahul", 102)

assert s1.name == "Aman"
assert s2.name == "Rahul"
assert s1.introduce() == "Aman - 101"

print("All tests passed!")
```

Expected output:

```text
All tests passed!
```

## 18.3 Quality Review Checklist

- [ ] Class name communicates its responsibility.
- [ ] Attribute names are meaningful.
- [ ] Methods perform understandable operations.
- [ ] Multiple objects can be created.
- [ ] Objects maintain independent state where appropriate.
- [ ] No unnecessary global state.
- [ ] Code follows language conventions.
- [ ] Important behaviour is tested.
- [ ] Documentation explains usage.

---

# 19. Debugging and Code Review 🔧

Consider:

```python
class Student:
    name = "Aman"

s1 = Student()
s2 = Student()

s1.name = "Rahul"

print(s2.name)
```

What is the output?

```text
Aman
```

Why?

Because `s1.name = "Rahul"` creates or assigns an instance attribute that shadows the class attribute for `s1`.

The class attribute remains `"Aman"`.

This demonstrates an important difference between class attributes and instance attributes.

We will study this in detail in Module 11.

### Code Review Questions

1. Is the class definition clear?
2. Are attributes placed at the correct level?
3. Are objects being created correctly?
4. Are references being misunderstood?
5. Is the implementation idiomatic for the language?
6. Are there unnecessary abstractions?
7. Are the tests sufficient?

---

# 20. Industry Applications 🌐

## 20.1 Android Development

Android applications use object-oriented concepts extensively.

For example:

- Activities.
- Application components.
- ViewModels.
- Repository implementations.
- Data models.

Kotlin and Java are important languages in this ecosystem.

## 20.2 Game Development

A game might contain:

```text
Game
 |
 +-- Player
 |
 +-- Enemy
 |
 +-- Weapon
 |
 +-- Environment
```

Each entity can have information and operations.

However, modern game engines also use composition and data-oriented approaches when appropriate.

## 20.3 Banking Software

Possible software entities include:

- Customer.
- BankAccount.
- Transaction.
- Payment.
- Statement.

A class-based model can help organise responsibilities and protect sensitive state.

## 20.4 AI and Machine Learning

Python libraries frequently expose objects such as:

- Models.
- Datasets.
- Optimisers.
- Trainers.
- Tokenizers.

For example:

```python
model = Model()
```

This may create an instance representing a machine-learning model abstraction.

## 20.5 Systems Engineering

C++ and Rust are commonly used in systems-oriented software.

Object and type modelling can help organise:

- Device abstractions.
- Resource managers.
- Network components.
- Storage systems.
- Runtime components.

The exact design depends on performance, memory, concurrency and safety requirements.

---

# 21. Internship-Style Assignment 🎓

## Assignment ID: STAGE-II-M07-A01

### Assignment Title

Multi-Language Student Management Component.

### Objective

Develop the same conceptual Student component in multiple programming languages.

### Minimum Requirements

**Implementation A: C++**

- Define a Student class.
- Create at least three objects.
- Store independent information.
- Implement a display method.

**Implementation B: Python**

- Define a Student class.
- Create multiple instances.
- Demonstrate object identity.
- Demonstrate object references.

**Implementation C: Java or TypeScript**

- Implement the same conceptual component.
- Demonstrate object creation.
- Demonstrate method invocation.

### Documentation

Create:

```text
LANGUAGE_COMPARISON.md
```

Include:

1. Class declaration differences.
2. Object creation differences.
3. Method declaration differences.
4. Object reference behaviour.
5. Important language-specific observations.
6. Advantages and limitations of each implementation.

### Evaluation

| Category | Marks |
|---|---:|
| Correct Class Design | 20 |
| Object Creation | 15 |
| Multiple Instances | 15 |
| Multi-Language Implementation | 20 |
| Testing | 10 |
| Documentation | 10 |
| Code Quality | 10 |
| **Total** | **100** |

---

# 22. Engineering Challenge 🚀

## Challenge: Mini University Object Model

Design a small software model containing:

- Student.
- Teacher.
- Course.
- Department.

### Requirements

1. Create appropriate types.
2. Define their attributes.
3. Define their behaviours.
4. Create multiple instances.
5. Represent meaningful relationships.
6. Implement the model in two languages.
7. Explain differences between implementations.

### Advanced Challenge

Try implementing the same domain model using:

- C++ classes.
- Java classes.
- Python classes.
- Rust structs and traits.
- Go structs and interfaces.

Do not force identical syntax or architecture across these languages.

Your goal is to discover how each language expresses the same domain concepts.

---

# 23. Technical and Professional Assessment 📝

## Technical Questions

### T1 — Conceptual Understanding

1. Define a class.
2. Define an object.
3. Explain the difference between a class and an object.
4. What is object instantiation?
5. What are attributes?
6. What are methods?
7. Explain object identity.
8. Explain object state.

### T2 — Implementation

1. Create a Student class in C++.
2. Create three objects.
3. Assign different values.
4. Invoke an object method.
5. Implement the same component in Python.

### T3 — Language Comparison

1. How does Java create objects?
2. How does Python create instances?
3. How does JavaScript's prototype model work?
4. Why does Rust not have conventional classes?
5. How does Go organise data and behaviour?

### T4 — Reasoning

1. Can two objects have identical data but different identities?
2. Does assigning one Python object variable to another create a new object?
3. Why does a C++ member function not need to be duplicated in every object?
4. Why is a language-specific implementation preferable to forcing every language into the same model?

## Professional Questions

### P1 — Requirements Analysis

- Identify the responsibilities of a Student component.
- Identify its data.
- Identify its operations.

### P2 — Component Design

- Define a clear class interface.
- Avoid unnecessary responsibilities.
- Explain your design.

### P3 — Development Workflow

- Explain how you would implement the feature in a Git repository.
- Describe the testing process.
- Explain how you would submit the implementation for review.

---

# 24. Mastery and Progress Tracker 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Class Fundamentals | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Object Creation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Attributes and Methods | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Object Identity | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Object References | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-Language Comparison | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Practical Implementation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Professional Delivery | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery Levels

- L0 — Not Started.
- L1 — Concepts Understood.
- L2 — Implementation Completed.
- L3 — Standard Problems Solved.
- L4 — Unfamiliar Problems Solved.
- L5 — Advanced Mastery Demonstrated.

---

# 25. Completion Criteria and Next Steps 🏁

Before moving to Module 08, verify that you can:

### Conceptual Mastery

- [ ] Explain classes and objects without memorising definitions.
- [ ] Explain the blueprint analogy.
- [ ] Distinguish attributes and methods.
- [ ] Explain instantiation.
- [ ] Explain object identity and state.
- [ ] Explain object references.
- [ ] Understand the difference between class-based and prototype-based models.

### Technical Mastery

- [ ] Implement a class in C++.
- [ ] Implement a class in Java.
- [ ] Implement a class in Python.
- [ ] Implement a class in JavaScript or TypeScript.
- [ ] Understand Rust structures and implementations.
- [ ] Understand Go structures and methods.
- [ ] Create multiple independent objects.
- [ ] Test object behaviour.

### Professional Mastery

- [ ] Analyse a component requirement.
- [ ] Design its attributes and operations.
- [ ] Write clean implementation code.
- [ ] Document the design.
- [ ] Use Git.
- [ ] Complete the internship-style assignment.
- [ ] Explain implementation decisions.

---

# 26. Final Mental Model 🧠

Let's compress the entire module into one picture.

```text
                  SOFTWARE PROBLEM
                         |
                         v
                IDENTIFY AN ENTITY
                         |
                         v
                DESIGN ITS STRUCTURE
                         |
                         v
                 DEFINE A TYPE
                         |
                         v
                 CREATE INSTANCES
                         |
             +-----------+-----------+
             |                       |
             v                       v
         OBJECT A                OBJECT B
             |                       |
        Own State                Own State
             |                       |
             +-----------+-----------+
                         |
                         v
                 INVOKE OPERATIONS
                         |
                         v
                 WORKING SOFTWARE
```

The central idea is simple:

A software system needs ways to represent entities, organise information and define operations.

Classes and other language-specific type mechanisms help us do that.

But professional engineering goes beyond knowing how to write:

```cpp
class Student {};
```

It requires understanding:

- Why the type exists.
- What responsibilities it owns.
- How its instances are created.
- How its state is represented.
- How other components interact with it.
- How the implementation behaves in its language.
- How its correctness is tested.

That is the difference between merely writing syntax and engineering software.

---

# 27. Module 07 Final Status

| Component | Status |
|---|---|
| Conceptual Foundations | Documented |
| Class and Object Fundamentals | Documented |
| Instantiation | Documented |
| Attributes and Methods | Documented |
| Object Identity and State | Documented |
| Object References | Documented |
| Language Object Models | Documented |
| Multi-Language Examples | Documented |
| Practical Laboratories | Defined |
| Professional Workflow | Defined |
| Testing and QA | Defined |
| Internship Assignment | Defined |
| Engineering Challenge | Defined |
| Assessment Framework | Defined |
| Mastery Tracker | Defined |

**Next Module:**

# Module 08 — Attributes, Methods, Access Control and Encapsulation

In Module 08, we will explore how to protect object data, control access, design interfaces and prevent invalid modifications.

Because creating an object is only the beginning.

A professional engineer must also know how to protect it. 🔐
