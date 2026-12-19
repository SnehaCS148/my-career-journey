# Module 03 — Objects, Identity, State and Behaviour 🧠

![Module](https://img.shields.io/badge/Module-03-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-Object%20Fundamentals-6c9bcf)
![Approach](https://img.shields.io/badge/Approach-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** An object is more than a collection of variables. It is an identifiable software entity with state, behaviour and relationships that allow it to participate in a larger system. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 The mystery of objects 🔍

Imagine you have two smartphones. 📱

Both are:

- Redmi smartphones.
- The same model.
- The same colour.
- Equipped with the same storage.
- Running the same operating system.

Now answer this:

**Are they the same smartphone?**

Of course not! 😂

Even if their properties are identical, they are two physically separate devices.

Each device has its own:

- Identity.
- Current state.
- Battery level.
- Installed applications.
- Storage contents.
- Interactions.

This is a surprisingly important idea in OOP.

Two objects can have identical information and still be different objects.

Now imagine a software system representing these smartphones.

How should the software distinguish them?

How should it remember their information?

How should it perform operations on them?

How should they interact with other objects?

These are the questions we'll answer in this module.

## 1.2 Learning objectives

### Technical objectives 💻

After completing this module, you should be able to:

1. Explain what an object is.
2. Understand object identity.
3. Distinguish identity from equality.
4. Understand object state.
5. Understand object behaviour.
6. Explain object attributes and operations.
7. Understand object references.
8. Understand object creation and destruction conceptually.
9. Understand object interactions.
10. Understand object relationships.
11. Distinguish classes from objects.
12. Compare object representations across languages.
13. Understand object state transitions.
14. Recognise how objects collaborate inside software systems.

### Professional objectives 🧑🏻‍💻

You should also be able to:

1. Identify objects from software requirements.
2. Determine what information an object should maintain.
3. Identify responsibilities associated with an object.
4. Understand object boundaries.
5. Identify unnecessary dependencies.
6. Model interactions between software entities.
7. Document an object-oriented domain model.
8. Explain object-design decisions.

---

# 02. Prerequisites and Knowledge Connections 🔗

Before moving forward, remember these concepts from previous modules.

| Concept | Meaning |
|---|---|
| Programming | Writing instructions for a computer |
| Paradigm | General approach to organising computation |
| OOP | Organising software around objects |
| Class | Type or blueprint defining objects |
| Object | Instance of a type with identity, state and behaviour |
| Variable | Named storage for information |
| Function | Reusable block of instructions |
| Data | Information processed by software |

## 2.1 A quick revision

Consider:

```cpp
class Student {
public:
    int age;
};
```

This defines a class named `Student`.

Now:

```cpp
Student student1;
```

This creates an object named `student1`.

And:

```cpp
student1.age = 20;
```

This assigns information to that object.

But we haven't explored the deeper meaning of this object yet.

That's our mission. 🫡

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 Why do objects matter?

Imagine building a university management system.

The university has:

- 10,000 students.
- 500 faculty members.
- 200 courses.
- 20 departments.

The software must represent and manage all these entities.

If the software cannot distinguish individual students, it cannot correctly manage student-specific information.

If it cannot track student state, it cannot determine who has registered for a course.

If it cannot define behaviour, it cannot perform operations such as registration or result retrieval.

If objects cannot interact, the system cannot coordinate students, courses and departments.

Therefore, we need a meaningful way to represent entities and their relationships.

## 3.2 The four fundamental questions

Whenever you analyse an object, ask:

| Question | Concept |
|---|---|
| Which object is this? | Identity |
| What information does it currently contain? | State |
| What can it do? | Behaviour |
| How does it connect with other entities? | Relationships |

Keep these four questions in your mind throughout this module.

---

# 04. Conceptual Foundations 📚

# 4.1 What is an object? 🎯

An object is an identifiable software entity that has state and can participate in behaviour and interactions.

Let's simplify that.

An object is something your program can represent, distinguish and work with.

Examples:

- Student.
- Bank account.
- Smartphone.
- Book.
- Payment.
- User session.
- Network connection.
- Database transaction.

Notice something interesting.

Some objects represent physical things.

Others represent abstract concepts.

A payment is not a physical object that you can hold in your hand, but software can represent it as an object.

A network connection is also an abstract software entity.

Therefore:

**An object does not need to exist physically in the real world.**

It only needs to represent a meaningful entity in the software's problem domain or implementation model.

## 4.2 The object anatomy model 🧬

Let's imagine opening an object like opening a box.

Inside our conceptual box, we find:

```text
             OBJECT
               |
      +--------+--------+
      |        |        |
      v        v        v
   IDENTITY   STATE   BEHAVIOUR
      |        |        |
  Which one?  What?   What can
                      it do?
```

Let's investigate each component.

---

# 4.3 Object Identity 🪪

## What is object identity?

Object identity is the property that distinguishes one object from another during its existence.

Imagine two students:

```text
Student A
Name: Aman
Roll: 101

Student B
Name: Aman
Roll: 101
```

They have identical information in this example.

But suppose they are two separate student records.

They can still be different objects.

Their identity is not necessarily determined by their visible attribute values.

### Important distinction

**Identity answers: Which particular object is this?**

**Equality answers: Are these objects considered equal under a particular comparison rule?**

These are not the same question.

## 4.3.1 Physical analogy

Imagine two identical coins.

Both may have:

- Same denomination.
- Same design.
- Same material.
- Same weight.

But they are two separate physical coins.

```text
          COIN A                COIN B
       +-----------+         +-----------+
       |   ₹10     |         |   ₹10     |
       |           |         |           |
       +-----------+         +-----------+
             |                     |
             v                     v
        Identity A             Identity B
```

Same properties do not imply the same identity.

## 4.3.2 Identity versus equality

Consider two objects:

```text
Object A:
Name = Aman
Age = 20

Object B:
Name = Aman
Age = 20
```

Their attributes are equal.

But they may still be distinct objects.

| Property | Object A | Object B |
|---|---|---|
| Name | Aman | Aman |
| Age | 20 | 20 |
| Attribute equality | Same | Same |
| Object identity | A | B |
| Is it necessarily the same object? | No | No |

### Why is this important?

Consider a banking system.

Two accounts may have:

```text
Balance = ₹5000
```

But they must remain separate accounts.

If the software confuses equality of balance with identity of account, it could produce catastrophic errors.

Account identity must be handled independently of account balance.

## 4.3.3 Identity in programming languages

### Python

Python provides the `is` operator for testing whether two references identify the same object.

```python
class Student:
    def __init__(self, name):
        self.name = name


student1 = Student("Aman")
student2 = Student("Aman")

student3 = student1

print(student1 is student2)
print(student1 is student3)
```

Output:

```text
False
True
```

Explanation:

- `student1` and `student2` refer to separate instances.
- `student3` refers to the same instance as `student1`.

Now compare:

```python
print(student1 == student2)
```

Without a custom equality implementation, ordinary user-defined Python objects generally use identity-based equality.

However, classes can define `__eq__()` to implement value-based equality.

Therefore, `==` and `is` answer different questions.

### Java

Java provides reference comparison through `==`.

```java
class Student {
    String name;

    Student(String name) {
        this.name = name;
    }
}

public class Main {
    public static void main(String[] args) {
        Student student1 = new Student("Aman");
        Student student2 = new Student("Aman");

        Student student3 = student1;

        System.out.println(student1 == student2);
        System.out.println(student1 == student3);
    }
}
```

Output:

```text
false
true
```

For objects, Java's `==` compares references.

The `equals()` method can be overridden to implement logical equality.

### C++

C++ uses object identity through the existence of individual object instances and their storage locations.

```cpp
#include <iostream>

class Student {
public:
    int age;
};

int main() {
    Student student1;
    Student student2;

    Student* reference1 = &student1;
    Student* reference2 = &student2;

    Student* reference3 = &student1;

    std::cout << (reference1 == reference2) << '\n';
    std::cout << (reference1 == reference3) << '\n';
}
```

Output:

```text
0
1
```

The first comparison is false because the pointers refer to different objects.

The second is true because both pointers refer to the same object.

### Important C++ distinction

Two separate objects can have equal member values.

```cpp
Student student1;
Student student2;

student1.age = 20;
student2.age = 20;
```

Their values are equal, but they remain separate objects.

---

# 4.4 Object State 📊

## What is object state?

Object state is the current collection of information associated with an object.

Let's use a smartphone.

At one moment:

```text
Battery = 100%
Storage Used = 40 GB
Wi-Fi = Connected
Screen = On
```

After using it:

```text
Battery = 65%
Storage Used = 45 GB
Wi-Fi = Connected
Screen = Off
```

The object is still the same smartphone.

Its state has changed.

### Visual model

```text
           SMARTPHONE
                |
                v
           CURRENT STATE
                |
      +---------+---------+
      |         |         |
      v         v         v
   Battery   Storage     Wi-Fi
     100%     40 GB    Connected
                |
                v
          AFTER USAGE
                |
      +---------+---------+
      |         |         |
      v         v         v
   Battery   Storage     Wi-Fi
     65%      45 GB    Connected
```

## 4.4.1 State is dynamic

An object's state is not necessarily permanent.

It can change during program execution.

Examples:

| Object | State information |
|---|---|
| Student | Name, semester, attendance |
| Bank account | Balance, account status |
| Smartphone | Battery, storage, network |
| Order | Items, total, order status |
| Game character | Health, energy, position |
| User session | Authentication status, expiry |

## 4.4.2 State versus attributes

These terms are related.

**Attribute:** A named property or data member associated with an object.

**State:** The current values of the object's relevant attributes.

Example:

```cpp
class Student {
public:
    int age;
    int semester;
};
```

Here:

- `age` is an attribute.
- `semester` is an attribute.

If:

```cpp
student.age = 20;
student.semester = 3;
```

Then the current state includes:

```text
Age = 20
Semester = 3
```

Think of attributes as the available information slots and state as the current information stored in them.

## 4.4.3 State transitions 🔄

A state transition occurs when an object changes from one state to another.

Consider a bank account.

Initial state:

```text
Balance = ₹1000
```

Deposit ₹500:

```text
Balance = ₹1500
```

Withdraw ₹200:

```text
Balance = ₹1300
```

Visualisation:

```text
      STATE 1
      ₹1000
         |
         | Deposit ₹500
         v
      STATE 2
      ₹1500
         |
         | Withdraw ₹200
         v
      STATE 3
      ₹1300
```

We can express the balance transition as:

```text
New Balance = Old Balance + Deposit
```

For a valid withdrawal:

```text
New Balance = Old Balance - Withdrawal
```

Real banking software must validate permissions, transaction limits, currency, account status and other conditions.

## 4.4.4 Invalid state

An object may need to follow rules that restrict its possible state.

For example:

```text
Bank Account Balance = -₹1000000
```

This may be invalid for a particular account type.

Similarly:

- Battery percentage cannot normally exceed 100%.
- A completed order should not return to an invalid earlier state without a defined business process.
- A student age cannot reasonably be negative.
- A transaction amount may need to be positive.

These rules are called invariants when they must remain true throughout the relevant object's valid lifetime.

We will study invariants and information hiding in Module 12.

---

# 4.5 Object Behaviour ⚡

## What is object behaviour?

Behaviour describes the operations or actions that an object can perform or participate in.

Think about a smartphone.

It can:

- Power on.
- Power off.
- Capture photos.
- Connect to Wi-Fi.
- Play music.
- Charge its battery.

These operations describe its behaviour.

### Visual model

```text
             SMARTPHONE
                  |
          +-------+-------+
          |               |
          v               v
        STATE          BEHAVIOUR
          |               |
       Battery          PowerOn()
       Storage          PowerOff()
       Network          CapturePhoto()
       Screen           ConnectWiFi()
```

## 4.5.1 Attributes versus methods

| Attributes | Methods |
|---|---|
| Store information | Define operations |
| Represent properties | Represent behaviour |
| Example: battery | Example: charge() |
| Example: name | Example: introduce() |
| Example: balance | Example: deposit() |

### C++ example

```cpp
#include <iostream>
#include <string>

class Smartphone {
public:
    std::string brand;
    int battery;

    void charge() {
        battery = 100;
    }

    void displayBattery() {
        std::cout << battery << "%";
    }
};

int main() {
    Smartphone phone;

    phone.brand = "Redmi";
    phone.battery = 50;

    phone.charge();
    phone.displayBattery();

    return 0;
}
```

Output:

```text
100%
```

Here:

- `brand` is an attribute.
- `battery` is an attribute.
- `charge()` is a method.
- `displayBattery()` is a method.

The method can interact with the object's state.

## 4.5.2 Behaviour can change state

Consider:

```cpp
void charge() {
    battery = 100;
}
```

This operation changes the object's state.

Before:

```text
Battery = 50%
```

After:

```text
Battery = 100%
```

Not every method changes state.

Some methods only retrieve information or perform calculations.

For example:

```cpp
int getBattery() {
    return battery;
}
```

This method reads information without changing the battery value.

## 4.5.3 Methods as responsibilities

In software engineering, methods should represent meaningful responsibilities.

For a bank account:

```text
deposit()
withdraw()
getBalance()
```

For a student:

```text
registerCourse()
viewResult()
```

For an order:

```text
addItem()
calculateTotal()
cancelOrder()
```

The key is to place responsibilities where they logically belong.

Not every operation involving an object must be implemented as one of its methods.

Sometimes an external service or separate component should coordinate the operation.

---

# 4.6 Object Attributes and Operations 🧩

Let's formalise these terms.

## Attributes

Attributes are named properties that represent information associated with an object.

Examples:

```text
Student:
- Name
- Age
- Roll Number
- Semester
```

## Operations

Operations are the actions or services associated with an object.

Examples:

```text
Student:
- Register Course
- View Result
- Update Contact Information
```

## Object specification

A simplified object specification might look like this:

```text
OBJECT: STUDENT

IDENTITY:
    Student ID

ATTRIBUTES:
    Name
    Age
    Semester

OPERATIONS:
    RegisterCourse()
    ViewResult()
    UpdateContact()
```

This is a conceptual design, not a complete class implementation.

---

# 4.7 Object References 🔗

This is one of the most important concepts in programming.

Let's understand it slowly.

A reference provides a way to access or refer to an existing object.

Imagine you have a person's contact saved in your phone.

You have a contact entry that lets you reach that person.

The contact entry is not the person.

Similarly, a variable or reference can provide access to an object without being the object itself.

### Visual model

```text
       REFERENCE
           |
           | points to
           v
        OBJECT
      +---------+
      | Name    |
      | Age     |
      +---------+
```

## 4.7.1 Two references to one object

Consider Python:

```python
class Student:
    def __init__(self, name):
        self.name = name


student1 = Student("Aman")

student2 = student1
```

What happened?

`student2` did not create a new student.

It now refers to the same object as `student1`.

```text
student1 --------+
                 |
                 v
              OBJECT
             Name=Aman
                 ^
                 |
student2 --------+
```

Now:

```python
student2.name = "Riya"

print(student1.name)
```

Output:

```text
Riya
```

Why?

Because both variables refer to the same object.

The modification is visible through both references.

This is a critical concept in understanding object behaviour.

## 4.7.2 Two separate objects

Now consider:

```python
student1 = Student("Aman")
student2 = Student("Riya")
```

Visualisation:

```text
student1 ------> Object A
                 Name=Aman

student2 ------> Object B
                 Name=Riya
```

These are separate objects.

Changing one does not automatically change the other.

## 4.7.3 Reference versus object

| Reference | Object |
|---|---|
| Provides access to an object | The actual entity |
| Can refer to an object | Has its own identity |
| May be copied or reassigned | Exists according to its lifetime |
| May be null or invalid depending on language and mechanism | Has state and behaviour |

### Important language differences

- Python variables refer to objects.
- Java variables of class types hold references to objects.
- C++ supports pointers and references, as well as direct object variables.
- Rust uses ownership, borrowing and references with compile-time lifetime rules.
- Go uses pointers and values, with language-specific semantics.

Do not assume that every language handles references and memory in exactly the same way.

---

# 4.8 Object Creation and Destruction 🏗️

Objects have lifecycles.

They are created, used and eventually cease to exist.

Let's imagine a software application creating a student object.

```text
        OBJECT LIFECYCLE
               |
               v
          CREATION
               |
               v
          INITIAL STATE
               |
               v
          OPERATIONS
               |
               v
         STATE CHANGES
               |
               v
          OBJECT USAGE
               |
               v
       END OF OBJECT LIFETIME
```

## 4.8.1 Object creation

C++:

```cpp
class Student {
public:
    int age;
};

int main() {
    Student student1;
}
```

The object `student1` is created with automatic storage duration.

Its lifetime ends when execution leaves its scope.

## 4.8.2 Dynamic object creation

C++:

```cpp
Student* student = new Student;
```

This dynamically allocates an object.

Its lifetime is not automatically tied to the pointer variable's scope.

Manual management requires:

```cpp
delete student;
```

However, modern C++ generally prefers RAII and smart pointers instead of raw owning pointers.

We will study these properly in Stage III.

## 4.8.3 Python object creation

```python
class Student:
    def __init__(self, name):
        self.name = name


student = Student("Aman")
```

A Python object is created when the class is called.

Python manages object memory automatically.

The object becomes eligible for reclamation when it is no longer reachable, subject to the implementation's memory-management mechanisms.

## 4.8.4 Java object creation

```java
Student student = new Student();
```

The `new` expression creates an object and returns a reference to it.

Java uses automatic memory management through garbage collection.

## 4.8.5 Destruction and garbage collection

Different languages manage object lifetime differently.

| Language | Lifetime management |
|---|---|
| C++ | Automatic storage duration, RAII and explicit resource-management mechanisms |
| Java | Garbage collection |
| Python | Automatic memory management, reference counting in CPython plus cyclic garbage collection |
| C# | Garbage collection and deterministic resource disposal patterns |
| Rust | Ownership and deterministic destruction |
| Go | Garbage collection |

**Important distinction:** Object memory reclamation and external resource cleanup are not always the same thing.

A file, socket or database connection may need explicit cleanup even in a garbage-collected language.

---

# 4.9 Object Interaction 🤝

Objects rarely operate alone in a real application.

They collaborate.

Imagine an online shopping application.

A customer places an order.

The order may interact with:

- Shopping cart.
- Payment service.
- Inventory service.
- Notification service.

### Visual model

```text
             CUSTOMER
                |
                v
             ORDER
                |
       +--------+--------+
       |        |        |
       v        v        v
     CART    PAYMENT  INVENTORY
       |        |        |
       +--------+--------+
                |
                v
           NOTIFICATION
```

This is an introductory conceptual model.

Real production systems may use APIs, messages, databases and multiple services.

## 4.9.1 How does interaction happen?

Objects can interact through:

- Method calls.
- Function arguments.
- Returned values.
- Events.
- Message passing.
- Shared data structures.
- APIs.

### C++ example

```cpp
#include <iostream>

class Printer {
public:
    void printMessage() {
        std::cout << "Printing document...\n";
    }
};

class Computer {
public:
    void sendToPrinter(Printer& printer) {
        printer.printMessage();
    }
};

int main() {
    Printer printer;
    Computer computer;

    computer.sendToPrinter(printer);

    return 0;
}
```

Output:

```text
Printing document...
```

Here:

1. A `Printer` object is created.
2. A `Computer` object is created.
3. The computer receives access to the printer.
4. The computer invokes the printer's operation.

This is object collaboration.

---

# 4.10 Object Relationships 🔗

Objects can be connected through different kinds of relationships.

We will study these formally in later modules, but let's understand the basic intuition.

## Association

A general relationship between objects.

Example:

```text
Teacher -------- teaches -------- Student
```

## Aggregation

A whole-part relationship in which the part can exist independently of the whole.

Example:

```text
Department ◇------ Faculty Member
```

A faculty member can continue to exist even if a particular department is reorganised.

## Composition

A stronger whole-part relationship in which the part's lifecycle is generally controlled by the whole in the relevant domain model.

Example:

```text
House ◆------ Room
```

A room is modelled as an integral part of its house in this simplified example.

Actual lifecycle ownership depends on the domain requirements.

## Inheritance

A relationship where one type derives from another and inherits or specialises its characteristics.

Example:

```text
             Vehicle
                |
        +-------+-------+
        |               |
        v               v
       Car           Motorcycle
```

We will study these relationships in Module 21 and Module 19.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Object state as a collection of attributes

Suppose an object has three attributes:

```text
Name = Aman
Age = 20
Semester = 3
```

We can represent its state conceptually as:

```text
S = (Name, Age, Semester)
```

Therefore:

```text
S = (Aman, 20, 3)
```

This is a mathematical representation of the current state.

## 5.2 State transition

Let:

```text
S0 = Initial state
S1 = New state
T  = Operation
```

Then:

```text
S1 = T(S0, Input)
```

Example:

```text
S0 = Balance 1000
T  = Deposit 500

S1 = 1500
```

## 5.3 Identity and equality

Consider two objects:

```text
A = (Aman, 20)
B = (Aman, 20)
```

Their values are equal under a value-based comparison:

```text
Value(A) = Value(B)
```

But their identities may differ:

```text
Identity(A) ≠ Identity(B)
```

This distinction becomes extremely important in databases, distributed systems and object-relational mapping.

## 5.4 Object reference model

Let:

```text
R1 → A
R2 → A
R3 → B
```

Then:

```text
R1 and R2 refer to the same object.

R3 refers to another object.
```

This explains why modifying an object through one reference can be observed through another reference.

---

# 06. Internal Working and Architecture ⚙️

## 6.1 What happens when an object is accessed?

Consider:

```cpp
Student student;

student.age = 20;
```

Conceptually:

1. The program creates an object.
2. The object has storage for its relevant data members.
3. The expression `student.age` accesses a member.
4. The assignment updates that member.
5. The object's state changes.

## 6.2 What happens during a method call?

Consider:

```cpp
student.display();
```

Conceptually:

1. The program identifies the target object.
2. It invokes the requested member function.
3. The function operates in the context of that object.
4. It may read or modify the object's state.
5. Control returns to the calling code.

## 6.3 The `this` pointer in C++

Consider:

```cpp
class Student {
public:
    int age;

    void setAge(int age) {
        this->age = age;
    }
};
```

Inside a non-static member function, `this` provides access to the current object.

The parameter and member have the same name.

```cpp
this->age = age;
```

Here:

- `this->age` refers to the object's member.
- `age` refers to the function parameter.

`this` is a pointer in C++.

## 6.4 The `self` parameter in Python

```python
class Student:
    def introduce(self):
        print("Hello")
```

`self` refers to the instance on which the method was invoked.

Python passes the instance as the first argument of an ordinary instance method.

Unlike C++, `self` is an explicit parameter name, not a special keyword.

## 6.5 Object references in Java

```java
class Student {
    int age;

    void setAge(int age) {
        this.age = age;
    }
}
```

Java's `this` refers to the current object.

The concept is similar to C++, but the underlying reference and memory semantics differ.

---

# 07. Multi-Language Concept Comparison 🌐

Let's compare how different languages represent objects.

## 7.1 C++

```cpp
class Student {
public:
    int age;

    void introduce() {
        std::cout << age;
    }
};
```

Characteristics:

- Class-based.
- Direct object variables.
- Pointers and references.
- Explicit control over many resource-management patterns.
- `this` pointer.

## 7.2 Java

```java
class Student {
    int age;

    void introduce() {
        System.out.println(age);
    }
}
```

Characteristics:

- Class-based.
- Object references.
- Garbage collection.
- `this` reference.
- Method dispatch through class and interface mechanisms.

## 7.3 Python

```python
class Student:
    def __init__(self, age):
        self.age = age

    def introduce(self):
        print(self.age)
```

Characteristics:

- Dynamic object model.
- Instance attributes.
- Explicit `self`.
- Dynamic attribute behaviour.
- Automatic memory management.

## 7.4 JavaScript

```javascript
const student = {
    age: 20,

    introduce() {
        console.log(this.age);
    }
};

student.introduce();
```

Characteristics:

- Objects can be created directly.
- Prototype-based inheritance.
- Dynamic properties.
- `this` behaviour depends on how a function is invoked.

## 7.5 Rust

```rust
struct Student {
    age: u32,
}

impl Student {
    fn introduce(&self) {
        println!("{}", self.age);
    }
}
```

Characteristics:

- Structs represent data.
- `impl` provides methods.
- Ownership controls object lifetime.
- Borrowing allows access without transferring ownership.
- Traits provide shared behaviour.

## 7.6 Go

```go
package main

import "fmt"

type Student struct {
    Age int
}

func (s Student) Introduce() {
    fmt.Println(s.Age)
}
```

Characteristics:

- Struct-based data modelling.
- Methods associated with receiver types.
- Interfaces.
- Composition-oriented design.

## 7.7 Comparative summary

| Feature | C++ | Java | Python | JavaScript | Rust | Go |
|---|---|---|---|---|---|---|
| Class-based model | Yes | Yes | Yes | Class syntax over prototype model | No | No |
| Object identity | Yes | Yes | Yes | Yes | Values and references have distinct semantics | Yes |
| Methods | Yes | Yes | Yes | Yes | Impl methods | Receiver methods |
| Memory management | Multiple mechanisms | GC | Automatic | GC | Ownership | GC |
| Reference model | Pointers/references | Object references | Object references | Object references | Borrowing/references | Pointers and values |

---

# 08. Practical Coding Laboratory 🧪

## Lab 01 — Student Identity and State

### Objective

Create two student objects with identical information.

Then demonstrate that they are separate objects.

### C++ implementation

```cpp
#include <iostream>
#include <string>

class Student {
public:
    std::string name;
    int age;
};

int main() {
    Student student1;
    Student student2;

    student1.name = "Aman";
    student1.age = 20;

    student2.name = "Aman";
    student2.age = 20;

    Student* ref1 = &student1;
    Student* ref2 = &student2;

    std::cout << (ref1 == ref2);

    return 0;
}
```

Expected output:

```text
0
```

### Your task

Explain why the output is zero even though both objects contain identical information.

## Lab 02 — Multiple References

Use Python:

```python
class Student:
    def __init__(self, name):
        self.name = name


student1 = Student("Aman")
student2 = student1

student2.name = "Riya"

print(student1.name)
```

Expected output:

```text
Riya
```

Your task:

Draw the reference diagram and explain why the result changes.

## Lab 03 — Object State Transitions

Create a bank account object.

Initial balance:

```text
₹1000
```

Perform:

1. Deposit ₹500.
2. Withdraw ₹200.
3. Display balance.

Expected final balance:

```text
₹1300
```

## Lab 04 — Object Behaviour

Create a smartphone object.

Attributes:

- Brand.
- Battery.
- Storage.

Methods:

- Charge.
- Display battery.
- Use battery.

Your implementation should update the battery state when an operation occurs.

Add validation so that battery percentage remains within the range 0–100.

---

# 09. Innovative Visualisation and Worked Examples 🎨

## 9.1 The object identity laboratory

Imagine an object as a character in a video game. 🎮

It has a unique identity.

It possesses current information.

It performs actions.

It interacts with other characters.

Its health, position and inventory can change without changing its identity.

```text
             GAME CHARACTER
                    |
          +---------+---------+
          |         |         |
          v         v         v
       Identity    State   Behaviour
          |         |         |
       ID: 101    Health    Attack()
                  Level     Move()
                  Position  Heal()
```

## 9.2 Interactive object simulator

Use this simulator to experiment with identity, state, behaviour and references.







### What should you learn from this simulator?

1. Changing an object's attributes changes its state.
2. Its identity does not change simply because its state changes.
3. Two separate objects can contain equal values.
4. Two references can identify the same object.
5. An object can be accessed through different references.

---

# 10. Problem-Solving and Optimisation 🧩

## 10.1 Identifying objects from requirements

Consider this requirement:

> A customer places an order containing multiple products and completes payment.

Possible entities:

```text
Customer
Order
Product
Payment
```

Now analyse each entity.

| Entity | Possible state | Possible behaviour |
|---|---|---|
| Customer | Name, ID, contact | Update details |
| Order | ID, items, status | Add item, cancel |
| Product | Name, price, stock | Update information |
| Payment | Amount, status, method | Process, verify |

## 10.2 Avoid putting every operation into one object

Imagine:

```text
Customer
- Register
- ProcessPayment
- GenerateInvoice
- UpdateInventory
- SendNotification
- CalculateTax
```

This object has too many unrelated responsibilities.

A better design may distribute responsibilities across:

- Customer.
- Payment service.
- Invoice service.
- Inventory service.
- Notification service.

This improves separation of concerns.

## 10.3 Identity mistakes in real systems

Consider:

Two customers have the same name.

```text
Customer A:
Name = Rahul
Customer ID = 1001

Customer B:
Name = Rahul
Customer ID = 1002
```

Using the name as the unique identifier would create ambiguity.

A robust system uses an appropriate identity mechanism, such as a unique customer ID.

This illustrates why identity matters beyond programming syntax.

---

# 11. Requirements and Design Exercise 📋

## Exercise — Digital Banking System

### Scenario

A bank wants to represent customers and their accounts.

A customer may have multiple accounts.

An account may contain:

- Account number.
- Balance.
- Account status.

The account supports:

- Deposit.
- Withdrawal.
- Balance enquiry.

### Step 1 — Identify objects

```text
Customer
Account
Transaction
```

### Step 2 — Identify identity

Determine how the system uniquely identifies:

- Customers.
- Accounts.
- Transactions.

### Step 3 — Identify state

Document the relevant attributes of each object.

### Step 4 — Identify behaviour

List meaningful operations.

### Step 5 — Identify relationships

Determine how customers, accounts and transactions interact.

### Step 6 — Identify invariants

Examples:

- Account balance follows the account's allowed rules.
- Transaction IDs must be unique.
- A completed transaction should have a valid final status.

### Deliverables

```text
OBJECT_ANALYSIS.md
OBJECT_IDENTITY.md
OBJECT_STATE.md
OBJECT_BEHAVIOUR.md
OBJECT_RELATIONSHIPS.md
```

---

# 12. Software Development Workflow 🏗️

## 12.1 Object modelling workflow

Professional developers can use this simplified process:

```text
       UNDERSTAND REQUIREMENT
                |
                v
          IDENTIFY ENTITIES
                |
                v
         IDENTIFY IDENTITY
                |
                v
           IDENTIFY STATE
                |
                v
         IDENTIFY BEHAVIOUR
                |
                v
       IDENTIFY RELATIONSHIPS
                |
                v
          REVIEW THE MODEL
                |
                v
           IMPLEMENT MODEL
                |
                v
              TEST
```

## 12.2 Professional task

**Task ID:** OBJ-003

**Title:** Model a Student Entity

**Description:**

Create an initial object model for a student in a university management application.

**Expected outputs:**

- Identity specification.
- Attribute list.
- State description.
- Behaviour specification.
- Object interaction diagram.
- Assumptions.

**Acceptance criteria:**

- Identity is clearly defined.
- State is separated from behaviour.
- Responsibilities are reasonable.
- Relationships are documented.
- Design can be understood by another developer.

---

# 13. Git and GitHub Practice 🐙

## 13.1 Suggested repository structure

```text
object-fundamentals-lab/
│
├── README.md
│
├── cpp/
│   ├── object_identity.cpp
│   ├── object_state.cpp
│   └── object_interaction.cpp
│
├── python/
│   ├── identity.py
│   ├── references.py
│   └── state_transition.py
│
└── documentation/
    ├── OBJECT_ANALYSIS.md
    ├── OBJECT_IDENTITY.md
    ├── OBJECT_STATE.md
    └── OBJECT_BEHAVIOUR.md
```

## 13.2 Development workflow

```bash
git switch -c feature/object-fundamentals

git add .

git commit -m "Add object identity and state examples"

git push -u origin feature/object-fundamentals
```

Create a pull request.

Explain:

- What object concepts you implemented.
- How identity was demonstrated.
- How state changes were handled.
- What reference behaviour was tested.
- Which language differences you observed.

---

# 14. Testing and Quality Assurance 🧪

## 14.1 Identity testing

Create two objects with identical attribute values.

Verify that they remain distinct objects.

## 14.2 State testing

Modify an object's state.

Verify that the expected values are updated.

## 14.3 Reference testing

Create two references to the same object.

Modify through one reference.

Verify that the modification is visible through the other.

## 14.4 Behaviour testing

Test each operation independently.

For a bank account:

| Test | Expected behaviour |
|---|---|
| Deposit 500 | Balance increases by 500 |
| Withdraw 200 | Balance decreases by 200 if valid |
| Withdraw excessive amount | Rejected according to account rules |
| Check balance | Returns current balance |

## 14.5 Lifecycle testing

Verify that:

- Objects are created correctly.
- Required resources are initialised.
- Operations are performed safely.
- Resources are released appropriately.

---

# 15. Debugging and Code Review 🔍

Consider:

```python
class Student:
    def __init__(self, name):
        self.name = name


student1 = Student("Aman")
student2 = Student("Riya")

student2 = student1

student2.name = "Rahul"

print(student1.name)
```

What will be printed?

Answer:

```text
Rahul
```

Why?

Because both variables refer to the same object after:

```python
student2 = student1
```

The original reference to the Riya object is no longer held by `student2`.

If there are no other references to that object, it may become eligible for memory reclamation.

### Code review questions

1. Are object identities clear?
2. Are attributes meaningful?
3. Are responsibilities properly assigned?
4. Can invalid states occur?
5. Are references managed safely?
6. Are object interactions unnecessarily complicated?
7. Is object lifetime handled correctly?

---

# 16. Industry Applications 🌍

## 16.1 Android development 📱

Android applications use objects to represent:

- Application data.
- UI components.
- Services.
- Repositories.
- Network responses.

Understanding object identity and state is important when managing application lifecycle and UI state.

## 16.2 Banking software 🏦

Banking systems need to distinguish:

- Individual customers.
- Individual accounts.
- Transactions.
- Payment requests.

Identity must not be confused with attribute equality.

## 16.3 Game development 🎮

Game entities maintain:

- Position.
- Health.
- Velocity.
- Inventory.
- Current status.

Their state changes as the game progresses.

## 16.4 Networking 🌐

Network software can represent:

- Connections.
- Sessions.
- Requests.
- Responses.
- Sockets.

Objects and references help organise these components, depending on the language and architecture.

## 16.5 Database systems 🗄️

Database-backed applications must carefully distinguish:

- In-memory object identity.
- Database record identity.
- Value equality.

Two separate objects may represent the same database record.

This is an important concept when working with ORM systems.

---

# 17. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M03-A01

### Project: Smart Device Management Model

**Training level:** L1 — Guided Developer Training.

### Scenario

A company wants to build a system that manages smartphones.

Each phone contains:

- Device ID.
- Brand.
- Model.
- Battery level.
- Storage capacity.
- Current network status.

The system must support:

- Charging.
- Powering on.
- Powering off.
- Connecting to a network.
- Displaying device information.

### Task 1 — Identify identity

Explain how every smartphone can be uniquely identified.

### Task 2 — Identify state

Document the information that describes the phone's current condition.

### Task 3 — Identify behaviour

List operations the smartphone can perform.

### Task 4 — State transitions

Explain what happens to the phone's state when:

- It is charged.
- It is powered off.
- It connects to Wi-Fi.

### Task 5 — Reference modelling

Explain how two variables can refer to the same smartphone object.

### Task 6 — Implementation

Implement the model in:

- C++.
- Python.

### Task 7 — Documentation

Prepare:

```text
DEVICE_REQUIREMENTS.md
DEVICE_IDENTITY.md
DEVICE_STATE.md
DEVICE_BEHAVIOUR.md
DEVICE_INTERACTION.md
IMPLEMENTATION_REVIEW.md
```

---

# 18. Engineering Challenge 🚀

## Challenge — Design a Miniature Social Networking System

### Scenario

You need to model a simplified social networking application.

It contains:

- Users.
- Posts.
- Comments.
- Likes.
- Notifications.

### Your mission

Determine the identity, state and behaviour of each object.

### Example

```text
                SOCIAL SYSTEM
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
         USER         POST      COMMENT
          |            |           |
       Identity     Identity    Identity
       State        State       State
       Behaviour    Behaviour   Behaviour
```

### Advanced questions

1. Can two users have identical names?
2. Can two posts contain identical text?
3. How should a post be uniquely identified?
4. What happens to a comment if a post is deleted?
5. How should likes be represented?
6. Can multiple users reference the same post?
7. How should notification state be maintained?
8. Which operations belong to which objects?
9. Which interactions require external services?
10. How should the model handle invalid state transitions?

### Expected deliverable

A documented object model with:

- Entity specifications.
- Identity definitions.
- State descriptions.
- Behaviour descriptions.
- Relationship diagrams.
- Interaction diagrams.
- Design assumptions.

---

# 19. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define an object.
2. What is object identity?
3. What is object state?
4. What is object behaviour?
5. Differentiate between attributes and methods.
6. What is an object reference?
7. What is an object lifecycle?
8. What is an object interaction?

### T2 — Comparison Questions

1. Differentiate between identity and equality.
2. Differentiate between attributes and state.
3. Differentiate between an object and a reference.
4. Compare object references in Python and C++.
5. Compare object lifetime in Java and Rust.

### T3 — Logical Questions

1. Can two objects have identical states?
2. Can two references identify one object?
3. Does changing state change object identity?
4. Can an object represent an abstract concept?
5. Can an object have behaviour without changing its state?

### T4 — Programming Questions

1. Create two separate objects with identical values.
2. Demonstrate two references pointing to the same object.
3. Implement a bank account state transition.
4. Implement smartphone behaviour.
5. Test invalid state transitions.

### T5 — Engineering Questions

Design a basic university management domain model and justify the identity, state and behaviour of its entities.

## Professional Assessment

| Assessment | Capability |
|---|---|
| P1 — Requirement Analysis | Identify candidate objects |
| P2 — Identity Modelling | Define object identity |
| P3 — State and Behaviour | Assign appropriate information and operations |
| P4 — Documentation | Explain object specifications |
| P5 — Design Review | Defend modelling decisions |

---

# 20. Mastery and Progress Tracker 📈

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 03 checklist

- [ ] Understand objects.
- [ ] Understand object identity.
- [ ] Distinguish identity from equality.
- [ ] Understand object state.
- [ ] Understand state transitions.
- [ ] Understand object behaviour.
- [ ] Distinguish attributes and methods.
- [ ] Understand object references.
- [ ] Understand object creation.
- [ ] Understand object destruction and lifetime.
- [ ] Understand object interactions.
- [ ] Understand object relationships.
- [ ] Implement identity examples.
- [ ] Implement state transitions.
- [ ] Implement object collaboration.
- [ ] Complete the smart-device assignment.
- [ ] Complete the social-network engineering challenge.
- [ ] Complete both assessments.

### Mastery record

```text
Module: 03

Title:
Objects, Identity, State and Behaviour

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

---

# 21. Completion Criteria and Next Steps 🏁

## 21.1 When is this module complete?

You should be able to explain:

- What an object is.
- How object identity works.
- Why identical values do not necessarily mean identical objects.
- How object state is represented.
- How state changes through operations.
- How behaviour is associated with objects.
- How attributes differ from methods.
- How references provide access to objects.
- How objects are created and destroyed.
- How objects collaborate.
- How relationships connect different entities.

You should also be able to implement these ideas in at least two programming languages.

## 21.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| Two objects with identical data are the same object | They may have different identities |
| State and identity are identical | State can change while identity remains the same |
| Every method changes state | Some methods only retrieve or calculate information |
| A reference is the actual object | A reference provides access to an object |
| Every object represents a physical thing | Abstract software entities can also be objects |
| Object lifetime is identical in every language | Different languages use different lifetime models |
| Every operation belongs inside an object | Some responsibilities belong to external components |

## 21.3 Next module ➡️

**Module 04 — The Four Pillars of Object-Oriented Programming.**

We'll explore:

1. Encapsulation.
2. Abstraction.
3. Inheritance.
4. Polymorphism.

These concepts form the foundation of conventional OOP design.

---

# Final Mental Model 🧠

Remember this module through one central structure:

```text
                    OBJECT
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       IDENTITY      STATE      BEHAVIOUR
          |           |           |
       Which one?   What is     What can
                    stored?     it do?
          |           |           |
          +-----------+-----------+
                      |
                      v
                INTERACTIONS
                      |
                      v
                RELATIONSHIPS
                      |
                      v
               SOFTWARE SYSTEM
```

An object is not simply a variable, a function or a class.

It is an identifiable entity that maintains information, participates in operations and interacts with other components.

---

## Module 03 — Final Reminder ❤️

Here's a small challenge for your brain. 🧠

Look at your smartphone right now. 📱

Try identifying:

- Its identity.
- Its current state.
- Its behaviour.
- Its interactions with other objects.

Then imagine implementing that smartphone in software.

If you can move naturally from a real-world entity to a meaningful software model, you're beginning to think like an object-oriented software engineer. 🧑🏻‍💻

**Identify the object. Understand its state. Define its behaviour. Model its interactions. Build the system.** 🚀
