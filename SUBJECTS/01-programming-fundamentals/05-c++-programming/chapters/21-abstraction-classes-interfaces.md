# 🎭 Chapter 21 — Abstraction, Abstract Classes & Interfaces

> Hiding Implementation Complexity, Exposing Essential Behaviour & Designing Clean Interfaces in C++ 💻

---

# 🎯 1. Welcome to Abstraction!

Yaar, ek simple real-world example se start karte hain.

Imagine tum ATM use kar rahe ho. 🏧

Tumhe kya karna hota hai?

1. Card insert karo.
2. PIN enter karo.
3. Withdrawal select karo.
4. Amount enter karo.
5. Cash receive karo.

Tumhe ye sab nahi pata hona zaroori ki:

- Bank server request kaise process karta hai.
- Database balance kaise retrieve karta hai.
- Authentication internally kaise hoti hai.
- Cash dispenser hardware kaise operate karta hai.
- Transaction records kaise store hote hain.

Tumhe ek simple interface diya gaya hai.

Internal implementation hidden hai.

**Yahi abstraction ka fundamental idea hai.**

## Definition

Abstraction is an object-oriented programming concept that exposes essential functionality while hiding unnecessary implementation details.

Simple language:

**User ko batana ki system kya kar sakta hai, bina har baar ye bataye ki internally kaise karta hai.**

### Visual Representation

```text
              USER
                |
                |
                ▼
        ┌─────────────────┐
        |  ATM INTERFACE  |
        |                 |
        | Withdraw Money  |
        | Check Balance   |
        | Deposit Money   |
        └─────────────────┘
                |
                ▼
        HIDDEN IMPLEMENTATION
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
    Banking  Database  Hardware
     Logic    Access   Control
```

User interacts with the interface.

The implementation handles internal complexity.

## 🎓 Learning Outcomes

Chapter complete karne ke baad tum:

1. Abstraction explain kar paoge.
2. Encapsulation aur abstraction differentiate kar paoge.
3. Abstract classes understand kar paoge.
4. Pure virtual functions implement kar paoge.
5. Interface-style design in C++ understand kar paoge.
6. Concrete classes aur abstract classes differentiate kar paoge.
7. Runtime polymorphism ke saath abstraction combine kar paoge.
8. Dependency on abstractions understand kar paoge.
9. Practical software interfaces design kar paoge.
10. Industry-oriented design decisions le paoge.

---

# 2. Why Do We Need Abstraction?

Let's understand the engineering problem.

Imagine tum ek software application develop kar rahe ho.

Application ko notifications send karni hain:

- Email.
- SMS.
- Push Notification.

Ab client code directly har implementation ki internal details handle karta hai:

```cpp
if (type == 1) {

    // Email server logic

}
else if (type == 2) {

    // SMS gateway logic

}
else if (type == 3) {

    // Push notification logic

}
```

Initially manageable.

But future mein 15 notification providers add ho gaye toh?

Client code complicated ho sakta hai.

### Actual Requirement

Client ko bas itna pata hona chahiye:

```cpp
notification.send();
```

Lekin actual notification kaise send hoti hai, woh implementation decide kare.

### Architecture

```text
             NOTIFICATION
                   |
                 send()
                   |
         ┌─────────┼─────────┐
         |         |         |
         ▼         ▼         ▼
       EMAIL      SMS       PUSH
         |         |         |
         ▼         ▼         ▼
      SMTP API  SMS API   Push Service
```

### Benefits of Abstraction

- Implementation complexity reduce hoti hai.
- Client code simpler hota hai.
- Implementation replace karna easier ho sakta hai.
- Internal changes ka impact reduce ho sakta hai.
- Common interfaces define kiye ja sakte hain.
- Software components loosely coupled ban sakte hain.

### Industry Applications

Abstraction commonly appears in:

- Operating systems.
- Android architecture.
- Device drivers.
- Payment systems.
- Database access layers.
- Networking libraries.
- GUI frameworks.
- Cloud service integrations.
- Hardware abstraction layers.

---

# 3. Abstraction vs Encapsulation

Yaar, ye dono concepts exams aur interviews dono mein important hain.

Students aksar inhe same samajh lete hain.

Let's clear that confusion permanently. 😂

## Encapsulation

Encapsulation means bundling data and related operations inside a class while controlling access to its internal state.

Example:

```cpp
class BankAccount {

private:

    double balance;

public:

    void deposit(double amount) {

        if (amount > 0) {

            balance += amount;

        }

    }

};
```

Here:

- Balance is private.
- Deposit is a public operation.
- Direct access to balance is restricted.

This protects the object's internal state.

## Abstraction

Abstraction focuses on exposing essential operations while hiding implementation complexity.

Example:

```cpp
class Payment {

public:

    virtual void process() = 0;

    virtual ~Payment() = default;

};
```

The interface tells the user that payment processing is available.

It does not define every provider's internal processing details.

### Comparison

| Encapsulation | Abstraction |
|---|---|
| Bundles data and methods | Exposes essential functionality |
| Controls access to internal state | Hides unnecessary implementation details |
| Commonly uses classes and access specifiers | Commonly uses interfaces and abstract classes |
| Focuses on how internal state is protected | Focuses on what functionality is exposed |
| Helps maintain object invariants | Helps manage system complexity |

### Easy Memory Trick

**Encapsulation = Protect the internals.** 🔐

**Abstraction = Expose the essentials.** 🎭

### Can Both Exist Together?

Absolutely!

A well-designed class may use:

- Encapsulation to protect internal state.
- Abstraction to expose a simple public interface.

They complement each other.

---

# 4. Abstraction in Everyday Software

Let's connect the concept to technology you already use.

## Example 1 — Smartphone Camera 📱

You press a button to capture an image.

You don't manually control:

- Sensor readout.
- Image signal processing.
- Memory allocation.
- File encoding.
- Storage writes.

The camera application exposes a simple interface.

## Example 2 — File Handling

You write:

```cpp
file.open("data.txt");
```

You use a high-level interface.

The underlying operating system and runtime handle lower-level operations.

## Example 3 — Database Access

An application may call:

```cpp
database.fetchUser(id);
```

It does not need to expose every detail of network communication, query execution and storage internals to the calling component.

## Example 4 — Operating System

Applications use system calls and APIs instead of directly controlling every hardware operation.

An abstraction layer provides a controlled interface to underlying resources.

### Engineering Observation

Abstraction does not remove complexity from the entire system.

It places complexity behind an interface so that users of that interface do not need to manage all the internal details.

That's an important distinction.

---

# 5. What Is an Abstract Class?

Now let's enter the C++ implementation.

In Chapter 20, we studied pure virtual functions.

Today we will use them to design abstraction.

## Definition

An abstract class is a class that contains at least one pure virtual function.

An abstract class cannot be instantiated directly.

### Syntax

```cpp
class ClassName {

public:

    virtual void functionName() = 0;

};
```

The expression:

```cpp
= 0
```

declares a pure virtual function.

### Example

```cpp
#include <iostream>

class Shape {

public:

    virtual void draw() const = 0;

    virtual ~Shape() = default;

};
```

Shape is now an abstract class.

Why?

Because it contains a pure virtual function:

```cpp
virtual void draw() const = 0;
```

### Can We Create an Object?

No.

```cpp
Shape s1; // Error: Shape is abstract
```

### Can We Create a Pointer?

Yes.

```cpp
Shape* ptr = nullptr;
```

### Can We Create a Reference?

Yes, provided it refers to a suitable concrete object.

```cpp
void render(const Shape& shape);
```

### Important Understanding

An abstract class defines a common contract.

Concrete derived classes provide the required implementations.

---

# 6. Pure Virtual Functions — The Foundation of Abstraction

Let's understand the syntax properly.

### Ordinary Virtual Function

```cpp
class Animal {

public:

    virtual void sound() const {

        std::cout << "Animal sound\n";

    }

};
```

This virtual function already has an implementation.

A derived class may override it, but it is not forced to do so.

### Pure Virtual Function

```cpp
class Animal {

public:

    virtual void sound() const = 0;

};
```

This declares a pure virtual function.

A concrete derived class must provide an implementation of all inherited pure virtual functions.

Otherwise, that derived class also remains abstract.

### Example

```cpp
#include <iostream>

class Animal {

public:

    virtual void sound() const = 0;

    virtual ~Animal() = default;

};

class Dog : public Animal {

public:

    void sound() const override {

        std::cout << "Dog barks\n";

    }

};

int main() {

    Dog dog;

    dog.sound();

    return 0;

}
```

### Output

```text
Dog barks
```

### What Happened?

Animal defines the required operation.

Dog implements it.

```text
             ANIMAL
          (Abstract Class)
                |
             sound()
                |
                ▼
              DOG
        (Concrete Class)
                |
                ▼
          Dog barks
```

### Engineering Meaning

The abstract class says:

"Every concrete animal implementation must provide sound behaviour."

It does not need to know how every animal produces its sound.

That's abstraction.

---

# 7. Concrete Classes

## Definition

A concrete class is a class that can be instantiated.

It provides implementations for all inherited pure virtual functions that must be overridden.

### Example

```cpp
#include <iostream>

class Shape {

public:

    virtual void draw() const = 0;

    virtual ~Shape() = default;

};

class Circle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing Circle\n";

    }

};

int main() {

    Circle circle;

    circle.draw();

    return 0;

}
```

Circle is concrete because it implements the inherited pure virtual function.

### Abstract vs Concrete Class

| Abstract Class | Concrete Class |
|---|---|
| Cannot be instantiated directly | Can be instantiated |
| Contains at least one pure virtual function | Implements all inherited pure virtual requirements |
| Defines an abstract contract | Provides usable concrete behaviour |
| Often serves as a base class | Often represents a usable implementation |

### Important Nuance

A derived class that does not implement every inherited pure virtual function remains abstract.

It is not required to become concrete immediately.

---

# 8. Practical Example — Shape Interface

Let's build something practical.

Imagine a graphics application supports:

- Circle.
- Rectangle.
- Triangle.

Every shape should support:

```cpp
draw();
```

But the implementation is different.

### Program

```cpp
#include <iostream>

class Shape {

public:

    virtual void draw() const = 0;

    virtual ~Shape() = default;

};

class Circle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing Circle\n";

    }

};

class Rectangle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing Rectangle\n";

    }

};

class Triangle : public Shape {

public:

    void draw() const override {

        std::cout << "Drawing Triangle\n";

    }

};

void render(const Shape& shape) {

    shape.draw();

}

int main() {

    Circle circle;

    Rectangle rectangle;

    Triangle triangle;

    render(circle);

    render(rectangle);

    render(triangle);

    return 0;

}
```

### Output

```text
Drawing Circle
Drawing Rectangle
Drawing Triangle
```

### What Did We Achieve?

The render function accepts:

```cpp
const Shape& shape
```

It does not need to know the concrete shape type.

It only requires the Shape interface.

The actual object's implementation determines the behaviour.

### Engineering Insight

A rendering system can work with many shape types without needing separate rendering functions for each concrete class.

This improves extensibility.

---

# 9. Interface-Style Design in C++

Now let's understand an important terminology difference.

Languages such as Java provide an explicit `interface` keyword.

C++ does not have a separate built-in `interface` keyword.

Instead, C++ developers commonly create interface-like abstract classes.

### Example

```cpp
class Printable {

public:

    virtual void print() const = 0;

    virtual ~Printable() = default;

};
```

This class represents an interface-style contract.

Any concrete class implementing Printable must provide `print()`.

### Example Implementations

```cpp
#include <iostream>

class Printable {

public:

    virtual void print() const = 0;

    virtual ~Printable() = default;

};

class Report : public Printable {

public:

    void print() const override {

        std::cout << "Printing Report\n";

    }

};

class Invoice : public Printable {

public:

    void print() const override {

        std::cout << "Printing Invoice\n";

    }

};

void printDocument(const Printable& document) {

    document.print();

}

int main() {

    Report report;

    Invoice invoice;

    printDocument(report);

    printDocument(invoice);

    return 0;

}
```

### Output

```text
Printing Report
Printing Invoice
```

### What Is the Interface Doing?

Printable defines the required operation.

Report and Invoice provide their own implementations.

The calling function depends on the abstraction rather than the concrete class.

### Important

An interface-style abstract class can also contain data members, constructors, implemented member functions and more.

However, a minimal interface commonly contains pure virtual functions and a virtual destructor.

---

# 10. Abstract Classes Can Contain Data Members and Constructors

A common misconception is:

"Abstract classes can contain only pure virtual functions."

Wrong! 😂

An abstract class can contain:

- Data members.
- Constructors.
- Destructors.
- Normal member functions.
- Virtual member functions.
- Static members.
- Pure virtual functions.

### Example

```cpp
#include <iostream>
#include <string>

class Employee {

protected:

    std::string name;

    int employeeId;

public:

    Employee(
        const std::string& n,
        int id
    )
        : name(n),
          employeeId(id) {

    }

    void displayBasicInfo() const {

        std::cout << name << '\n';

        std::cout << employeeId << '\n';

    }

    virtual double calculateSalary() const = 0;

    virtual ~Employee() = default;

};

class Developer : public Employee {

private:

    double monthlySalary;

public:

    Developer(
        const std::string& n,
        int id,
        double salary
    )
        : Employee(n, id),
          monthlySalary(salary) {

    }

    double calculateSalary() const override {

        return monthlySalary;

    }

};

int main() {

    Developer developer("Aman", 101, 50000);

    developer.displayBasicInfo();

    std::cout << "Salary: "
              << developer.calculateSalary();

    return 0;

}
```

### Output

```text
Aman
101
Salary: 50000
```

### What Did We Learn?

Employee is abstract.

But it still contains common data and implemented functionality.

Developer provides the missing salary-calculation behaviour.

This is a powerful way to combine shared implementation with an abstract contract.

---

# 11. Abstraction and Runtime Polymorphism Together

Now connect Chapter 20 and Chapter 21.

In Chapter 20, we learned runtime polymorphism.

In this chapter, we learned abstract interfaces.

Together, they allow client code to depend on a common abstraction while different concrete implementations provide behaviour.

### Diagram

```text
              ABSTRACT CLASS
                 PAYMENT
                    |
             processPayment()
                    |
         ┌──────────┼──────────┐
         |          |          |
         ▼          ▼          ▼
        UPI        CARD      WALLET
         |          |          |
         ▼          ▼          ▼
      UPI API    Card API   Wallet API
```

### Example

```cpp
#include <iostream>

class Payment {

public:

    virtual void process(double amount) const = 0;

    virtual ~Payment() = default;

};

class UPI : public Payment {

public:

    void process(double amount) const override {

        std::cout << "UPI payment: "
                  << amount << '\n';

    }

};

class Card : public Payment {

public:

    void process(double amount) const override {

        std::cout << "Card payment: "
                  << amount << '\n';

    }

};

void checkout(
    const Payment& payment,
    double amount
) {

    payment.process(amount);

}

int main() {

    UPI upi;

    Card card;

    checkout(upi, 500);

    checkout(card, 1000);

    return 0;

}
```

### Output

```text
UPI payment: 500
Card payment: 1000
```

### Concepts Used

| Concept | Role |
|---|---|
| Abstract class | Defines Payment contract |
| Pure virtual function | Requires process implementation |
| Derived classes | Implement payment behaviour |
| Virtual function | Enables runtime dispatch |
| Base reference | Allows generic checkout |
| Encapsulation | Keeps implementation details inside concrete classes |

### Engineering Insight

Abstraction defines the contract.

Polymorphism selects the correct implementation.

Together, they make extensible designs possible.

---

# 12. Dependency on Abstractions

Now we are entering real software design thinking. 🧠

Suppose an application sends notifications.

One implementation directly depends on EmailService.

```cpp
class Application {

private:

    EmailService emailService;

};
```

What happens if we want to replace EmailService with SMSService?

We may need to modify Application.

This creates tight coupling.

### Better Design

Introduce a common Notification interface.

```cpp
class Notification {

public:

    virtual void send() = 0;

    virtual ~Notification() = default;

};
```

Now EmailService and SMSService can implement the same interface.

```cpp
class EmailService : public Notification {

public:

    void send() override {

        // Email implementation

    }

};

class SMSService : public Notification {

public:

    void send() override {

        // SMS implementation

    }

};
```

Application can work with the abstraction.

```cpp
class Application {

public:

    void notifyUser(Notification& notification) {

        notification.send();

    }

};
```

### What Changed?

The Application no longer needs to know the exact notification implementation.

It depends on the common interface.

### Dependency Direction

```text
             APPLICATION
                  |
                  ▼
            NOTIFICATION
             INTERFACE
                  |
          ┌───────┴───────┐
          |               |
          ▼               ▼
       EMAIL             SMS
    IMPLEMENTATION   IMPLEMENTATION
```

### Industry Principle

This is related to the Dependency Inversion Principle:

High-level modules should not depend directly on low-level implementation details. Both should depend on abstractions.

The principle is part of SOLID design, which we will study more deeply in the advanced OOP section.

### Important

Using an abstract class does not automatically create a loosely coupled architecture.

The way objects are constructed, owned, configured and connected also matters.

---

# 13. Abstract Class vs Interface-Style Class

Let's compare the two design styles.

| Feature | General Abstract Class | Interface-Style Abstract Class |
|---|---|---|
| Pure virtual functions | At least one | Usually several |
| Data members | Allowed | Usually avoided |
| Constructors | Allowed | Allowed |
| Implemented functions | Allowed | Often minimal |
| Main purpose | Shared abstraction and possibly shared implementation | Define a behavioural contract |
| Example | Employee | Printable |

### Example — General Abstract Class

```cpp
class Employee {

protected:

    int employeeId;

public:

    virtual double calculateSalary() const = 0;

    void displayId() const;

};
```

This combines shared data and behaviour with an abstract requirement.

### Example — Interface-Style Class

```cpp
class Drawable {

public:

    virtual void draw() const = 0;

    virtual ~Drawable() = default;

};
```

This primarily defines a contract.

### Remember

C++ does not enforce a separate interface category.

Interface-style classes are a design convention using abstract classes.

---

# 14. Multiple Interfaces Through Multiple Inheritance

One class can implement multiple interface-style abstract classes.

Imagine a document that can be printed and exported.

### Example

```cpp
#include <iostream>

class Printable {

public:

    virtual void print() const = 0;

    virtual ~Printable() = default;

};

class Exportable {

public:

    virtual void exportFile() const = 0;

    virtual ~Exportable() = default;

};

class Report : public Printable, public Exportable {

public:

    void print() const override {

        std::cout << "Printing report\n";

    }

    void exportFile() const override {

        std::cout << "Exporting report\n";

    }

};

int main() {

    Report report;

    report.print();

    report.exportFile();

    return 0;

}
```

### Output

```text
Printing report
Exporting report
```

### Diagram

```text
       PRINTABLE       EXPORTABLE
            |                |
            |                |
            └───────┬────────┘
                    |
                    ▼
                  REPORT
```

### Why Is This Useful?

A class may support multiple independent capabilities.

Examples:

- A file can be readable and writable.
- A document can be printable and exportable.
- A device can be connectable and updateable.

### Design Warning

Multiple inheritance should still be used carefully.

Keep interfaces focused and avoid unnecessary complexity.

---

# 15. Abstraction in Operating Systems and Android

Now connect today's concept to your systems-engineering direction. 🚀

## Operating System Example

Applications use OS interfaces to access services.

For example:

- File operations.
- Process creation.
- Memory management interfaces.
- Networking interfaces.

An application does not need to control the physical storage device directly to read a file.

The OS provides layers of abstraction.

## Android Example

Android applications commonly interact with framework APIs.

For example, an application may use camera-related APIs rather than directly controlling the camera sensor.

Below the application layer, Android's architecture includes framework components, native services, hardware abstraction layers and vendor-specific implementations.

### Simplified Architecture

```text
          ANDROID APPLICATION
                   |
                   ▼
          ANDROID FRAMEWORK
                   |
                   ▼
        SYSTEM SERVICES / NATIVE
                   |
                   ▼
         HARDWARE ABSTRACTION
                   |
                   ▼
             DEVICE DRIVER
                   |
                   ▼
               HARDWARE
```

This is a simplified conceptual view, not a complete Android architecture diagram.

### Why Is This Important?

Different devices can implement hardware-specific behaviour while exposing common interfaces to higher layers.

This reduces the need for every application to understand the details of every hardware implementation.

### Career Connection

Understanding abstraction helps when exploring:

- Android framework APIs.
- Hardware abstraction layers.
- Native service interfaces.
- Linux system calls.
- Device-specific implementations.
- Open-source framework architecture.

---

# 16. Industry Reality Check — Replacing a Notification Provider

Let's simulate a hypothetical engineering scenario. 🏢

### Scenario

Imagine an application currently sends notifications through one Email provider.

Later, the organisation wants:

- SMS notifications.
- Push notifications.
- An alternative Email provider.

### Initial Design

The application directly creates and calls EmailService.

This makes the application dependent on a specific implementation.

### Root-Cause Analysis

The high-level application component knows too much about the lower-level notification implementation.

The dependency is not sufficiently abstracted.

### Solution Design

Introduce a Notification interface.

Each provider implements the common contract.

The application works through the interface.

### Implementation Sketch

```cpp
class Notification {

public:

    virtual void send() = 0;

    virtual ~Notification() = default;

};
```

Implementations:

```cpp
class EmailNotification : public Notification {

public:

    void send() override {

        // Email provider logic

    }

};

class PushNotification : public Notification {

public:

    void send() override {

        // Push provider logic

    }

};
```

### Testing Strategy

1. Test each notification implementation independently.
2. Test application behaviour using the interface.
3. Replace one provider with another.
4. Verify that application logic remains unchanged.
5. Test provider failures.
6. Test timeout and retry behaviour.
7. Test object ownership and destruction.

### Trade-Offs

Abstraction reduces direct dependency on concrete implementations.

But it introduces interfaces and additional design complexity.

For a tiny application with one permanent implementation, a simpler design may be sufficient.

### Engineering Lesson

**Create abstractions around meaningful variation, not around every single class.**

---

# 17. Common Beginner Mistakes

Let's clear these before moving forward. 😂

### Mistake 1 — Confusing Abstraction and Encapsulation

Abstraction exposes essential functionality.

Encapsulation controls access to internal state and groups related data and operations.

### Mistake 2 — Thinking Abstract Classes Cannot Have Constructors

They can.

Their constructors initialise the abstract base-class subobject of derived objects.

### Mistake 3 — Thinking Abstract Classes Cannot Have Data Members

They can contain data members, static members and implemented functions.

### Mistake 4 — Trying to Instantiate an Abstract Class

An abstract class cannot be instantiated directly.

### Mistake 5 — Forgetting to Implement Pure Virtual Functions

A derived class remains abstract if it does not implement all inherited pure virtual functions.

### Mistake 6 — Thinking C++ Has a Separate `interface` Keyword

C++ uses abstract classes to implement interface-style designs.

### Mistake 7 — Creating Unnecessary Abstractions

Too many interfaces can make small systems unnecessarily complicated.

### Mistake 8 — Assuming Abstraction Automatically Guarantees Loose Coupling

The overall dependency and object-construction design also matters.

---

# 18. Practical Laboratory — Build Your Design Skills

Time to move from understanding to implementation. 🔥

## 🟢 Level 1 — Beginner

**Lab 01 — Abstract Shape**

Create an abstract Shape class with a pure virtual draw function.

**Lab 02 — Animal Interface**

Create Animal, Dog, Cat and Cow.

**Lab 03 — Printable Interface**

Create Report and Invoice classes.

**Lab 04 — Abstract Employee**

Create Employee with an abstract salary-calculation operation.

**Lab 05 — Concrete Class**

Demonstrate the difference between abstract and concrete classes.

## 🟡 Level 2 — Intermediate

**Lab 06 — Payment Interface**

Create UPI, Card and Wallet implementations.

**Lab 07 — Notification Interface**

Create Email, SMS and Push notification classes.

**Lab 08 — Multiple Interfaces**

Create a Report that supports printing and exporting.

**Lab 09 — Abstraction vs Encapsulation**

Build a BankAccount class that demonstrates both.

**Lab 10 — Dependency on Interface**

Make an application component work with different notification implementations.

## 🔴 Level 3 — Applied Engineering

**Lab 11 — Storage Interface**

Create a common Storage interface with FileStorage and MemoryStorage implementations.

**Lab 12 — Device Interface**

Create a Device abstraction with Keyboard, Mouse and Touchscreen implementations.

**Lab 13 — Database Connector**

Create an abstract Database interface with different connector implementations.

**Lab 14 — Plugin Architecture**

Create a plugin-style interface that supports multiple implementations.

**Lab 15 — Design Review**

Take an existing project and identify where abstraction genuinely improves extensibility.

---

# 19. Mini Project — Storage System

Let's build a small storage abstraction.

### Problem Statement

An application should store data using different storage implementations.

Possible storage types:

- File Storage.
- Memory Storage.

The application should interact with a common interface.

### Implementation

```cpp
#include <iostream>
#include <string>

class Storage {

public:

    virtual void save(const std::string& data) = 0;

    virtual ~Storage() = default;

};

class FileStorage : public Storage {

public:

    void save(const std::string& data) override {

        std::cout << "Saving to file: "
                  << data << '\n';

    }

};

class MemoryStorage : public Storage {

public:

    void save(const std::string& data) override {

        std::cout << "Saving to memory: "
                  << data << '\n';

    }

};

class Application {

public:

    void storeData(
        Storage& storage,
        const std::string& data
    ) {

        storage.save(data);

    }

};

int main() {

    FileStorage fileStorage;

    MemoryStorage memoryStorage;

    Application app;

    app.storeData(fileStorage, "User data");

    app.storeData(memoryStorage, "Temporary data");

    return 0;

}
```

### Output

```text
Saving to file: User data
Saving to memory: Temporary data
```

### What Did We Build?

- Storage defines an abstract interface.
- FileStorage provides one implementation.
- MemoryStorage provides another implementation.
- Application depends on Storage instead of either concrete class.

### Important Limitation

This is an educational simulation.

The FileStorage example prints a message; it does not actually write to a file.

The MemoryStorage example prints a message; it does not actually maintain an in-memory data store.

The architecture demonstrates abstraction, not complete storage functionality.

### Further Improvements

A production implementation would require:

- Real file operations.
- Error handling.
- Storage failure reporting.
- Data validation.
- Resource management.
- Unit testing.
- Possibly asynchronous operations.

---

# 20. Problem-Solving Framework — When Should You Create an Abstraction?

Don't create an abstract class just because you have learned how to write one.

First understand the problem.

### Step 1 — Identify Common Behaviour

What operation is common among different implementations?

Example:

```cpp
send();
```

### Step 2 — Identify Variations

How does each implementation differ?

Example:

- Email uses an email provider.
- SMS uses an SMS gateway.
- Push uses a notification service.

### Step 3 — Define the Contract

Create an abstract interface describing the required behaviour.

### Step 4 — Implement Concrete Classes

Each implementation fulfils the contract.

### Step 5 — Make Client Code Depend on the Interface

Avoid unnecessarily hard-coding concrete implementation types.

### Step 6 — Test Substitutability

Check whether different implementations can be used through the same interface without breaking expected behaviour.

### Step 7 — Evaluate Complexity

Does the abstraction actually solve a meaningful problem?

If not, simplify.

### Mental Model

```text
         IDENTIFY COMMON BEHAVIOUR
                    |
                    ▼
          DEFINE ABSTRACT CONTRACT
                    |
                    ▼
          CREATE IMPLEMENTATIONS
                    |
                    ▼
         CLIENT USES INTERFACE
                    |
                    ▼
           TEST REPLACEMENT
                    |
                    ▼
           REVIEW DESIGN VALUE
```

---

# 21. AKTU Examination Preparation 🎓

## Important Short Questions

1. Define abstraction.
2. What is an abstract class?
3. Define pure virtual function.
4. What is a concrete class?
5. Can an abstract class be instantiated?
6. Can an abstract class have a constructor?
7. Can an abstract class have data members?
8. What is an interface-style class?
9. Does C++ have an `interface` keyword?
10. Differentiate abstraction and encapsulation.
11. What is the purpose of pure virtual functions?
12. Can a derived class remain abstract?

## Important Long Questions

1. Explain abstraction with a suitable C++ example.
2. Explain abstract classes and pure virtual functions.
3. Explain how interfaces can be implemented in C++.
4. Differentiate abstraction and encapsulation.
5. Explain abstract and concrete classes with programs.
6. Explain the relationship between abstraction and runtime polymorphism.
7. Explain dependency on abstractions.
8. Explain the applications of abstraction in software development.

## Important Programming Questions

- Create an abstract Shape class.
- Implement an abstract Employee class.
- Create an interface-style Notification class.
- Implement a Payment interface.
- Create a Storage abstraction.
- Demonstrate multiple interface-style inheritance.
- Implement a class using multiple pure virtual functions.

### AKTU Answer-Writing Strategy

For an abstraction question:

1. Definition.
2. Explanation.
3. Diagram.
4. Abstract-class syntax.
5. Program.
6. Output.
7. Applications.

For an abstraction vs encapsulation question, use a comparison table.

---

# 22. GATE-Oriented Conceptual Questions 🧠

**Q1. What makes a class abstract?**

Having at least one pure virtual function.

**Q2. Can an abstract class have a constructor?**

Yes.

**Q3. Can an abstract class contain ordinary functions?**

Yes.

**Q4. Can an abstract class contain data members?**

Yes.

**Q5. Can a pointer to an abstract class be declared?**

Yes.

**Q6. Can an abstract class be instantiated directly?**

No.

**Q7. What happens if a derived class does not implement an inherited pure virtual function?**

It remains abstract.

**Q8. Does C++ have a dedicated interface keyword?**

No.

**Q9. What is an interface-style class?**

An abstract class used primarily to define a behavioural contract.

**Q10. What is the difference between abstraction and encapsulation?**

Abstraction focuses on essential functionality; encapsulation focuses on grouping and controlling access to internal state.

**Q11. Can an abstract class have a virtual destructor?**

Yes, and it commonly should when used as a polymorphic base class.

**Q12. Does abstraction always require inheritance?**

No. Abstraction is a broader design principle. Abstract classes are one C++ mechanism for implementing it.

---

# 23. Interview Questions 💼

**Q1. Explain abstraction with a real-world example.**

An ATM exposes withdrawal and balance-checking operations while hiding internal banking and hardware implementation details.

**Q2. What is the difference between an abstract class and a concrete class?**

An abstract class cannot be instantiated directly; a concrete class can.

**Q3. Why are pure virtual functions useful?**

They define required operations that concrete derived classes must implement.

**Q4. Can an abstract class have implemented functions?**

Yes.

**Q5. Can an abstract class have a constructor?**

Yes.

**Q6. What is an interface in C++?**

An interface-style abstract class defining a contract through virtual functions.

**Q7. Can a class implement multiple interfaces?**

Yes, through multiple inheritance.

**Q8. What is dependency inversion?**

A design principle encouraging high-level and low-level modules to depend on abstractions rather than directly depending on each other's concrete details.

**Q9. Is abstraction the same as data hiding?**

No. Data hiding restricts access to internal data; abstraction exposes essential functionality while hiding implementation complexity.

**Q10. Can too much abstraction be harmful?**

Yes. Unnecessary interfaces increase complexity without providing meaningful design benefits.

---

# 🏆 24. Chapter Completion Checklist

Before moving to Chapter 22, verify that you can:

- [ ] Define abstraction.
- [ ] Explain why abstraction exists.
- [ ] Differentiate abstraction and encapsulation.
- [ ] Define abstract classes.
- [ ] Define pure virtual functions.
- [ ] Implement pure virtual functions.
- [ ] Create concrete derived classes.
- [ ] Explain why abstract classes cannot be instantiated.
- [ ] Declare abstract-class pointers and references.
- [ ] Explain abstract-class constructors.
- [ ] Explain interface-style classes.
- [ ] Understand that C++ has no dedicated interface keyword.
- [ ] Combine abstraction and runtime polymorphism.
- [ ] Implement multiple interfaces.
- [ ] Explain dependency on abstractions.
- [ ] Identify unnecessary abstraction.
- [ ] Build a practical storage or notification system.

---

# ❤️ 25. Final Takeaway — Expose What Matters, Hide What Doesn't

Yaar, aaj tumne OOP ka ek bahut important design principle samjha. ❤️

Let's summarise:

```text
                ABSTRACTION
                     |
                     ▼
           EXPOSE ESSENTIAL BEHAVIOUR
                     |
                     ▼
            HIDE IMPLEMENTATION
                     |
                     ▼
           DEFINE COMMON INTERFACES
                     |
                     ▼
          SUPPORT FLEXIBLE DESIGN
```

### Seven Golden Rules

1. Abstraction exposes essential functionality.
2. Encapsulation controls access to internal state.
3. An abstract class has at least one pure virtual function.
4. Abstract classes cannot be instantiated directly.
5. Concrete derived classes implement inherited pure virtual requirements.
6. C++ interface-style designs commonly use abstract classes.
7. Create abstractions around meaningful variation, not unnecessarily.

### Your Engineering Mindset Upgrade 🧠

Earlier, you might have asked:

"How do I write the implementation?"

Now start asking:

- What should the user of this component know?
- What should remain internal?
- What common contract should the implementations follow?
- Can another implementation replace the current one?
- Does the abstraction reduce coupling?
- Is this interface genuinely useful?

This is how software architecture thinking develops.

**Good software doesn't force every component to understand every other component's internal details.**

It creates clear boundaries and meaningful contracts.

Keep learning, keep building, and don't be afraid to experiment with your code. 😎🚀

---

# 🚀 NEXT CHAPTER

# Chapter 22 — Function Overloading & Operator Overloading

We introduced both concepts earlier.

Now we will study them systematically and deeply.

Topics:

- Function overloading rules.
- Overload resolution.
- Ambiguous function calls.
- Default arguments and overloading.
- Operator overloading.
- Unary operators.
- Binary operators.
- Member operator functions.
- Non-member operator functions.
- Friend operator functions.
- Operator overloading restrictions.
- Practical Complex Number Calculator.
- Industry Reality Check.

**Next milestone: Designing Natural and Intuitive Operations for User-Defined Types!** 😎🔥
