# 🎭 Module 24 — Abstraction, Abstract Classes and Interface-Based Design

> **Stage IV — Inheritance and Polymorphism** 🚀  
> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Module ID:** `STAGE-IV-M24`  
> **Training Level:** L1 — Guided Developer Training → L2 — Independent Feature Development  
> **Technical Track:** Abstraction, abstract classes, interfaces, contracts, implementation hiding, dependency inversion and interface-based programming.  
> **Professional Track:** Stable API design, component architecture, dependency management and maintainable software engineering.

---

# 🌟 1. Module Introduction

Imagine you are using an ATM. 🏧

You insert your card, enter your PIN and select:

```text
WITHDRAW MONEY
```

You don't need to understand:

- How the bank verifies your account.
- How the database stores your balance.
- How the ATM communicates with the bank.
- How the bank processes the transaction.
- How the cash dispenser operates internally.

You simply interact with a set of available operations.

The complicated internal implementation remains hidden.

This is the central idea behind **ABSTRACTION**.

Now imagine that the ATM supports multiple banking systems.

One bank uses one internal implementation.

Another bank uses a different implementation.

Yet the ATM can communicate with both through a common contract.

This introduces **INTERFACE-BASED DESIGN**.

### Our central idea

```text
                  USER
                   |
                   ▼
             ATM INTERFACE
                   |
          +--------+--------+
          |        |        |
          ▼        ▼        ▼
        BANK A   BANK B   BANK C
          |        |        |
          ▼        ▼        ▼
       INTERNAL INTERNAL INTERNAL
       LOGIC     LOGIC     LOGIC
```

The user interacts with a stable abstraction.

The internal implementations can change independently.

That's powerful software engineering. 🚀

## 🎯 1.1 Learning Objectives

By completing this module, you should be able to:

1. Define abstraction.
2. Understand why abstraction is necessary.
3. Differentiate abstraction and encapsulation.
4. Understand implementation hiding.
5. Understand abstract classes.
6. Understand interfaces.
7. Understand abstract methods.
8. Understand pure virtual functions.
9. Understand interface contracts.
10. Understand programming to an interface.
11. Differentiate abstract classes and interfaces.
12. Understand dependency inversion.
13. Understand dependency injection.
14. Understand interface segregation.
15. Understand behavioural contracts.
16. Understand substitutability.
17. Understand stable API design.
18. Compare abstraction mechanisms across programming languages.
19. Design extensible software components.
20. Test interchangeable implementations.
21. Apply abstraction to real-world applications.
22. Build an interface-based service framework.

---

# 📚 2. Prerequisites and Knowledge Connections

This module combines concepts from earlier modules.

| Previous Module | Connection |
|---|---|
| Module 01 | OOP fundamentals |
| Module 02 | Programming paradigms |
| Module 03 | Objects, identity, state and behaviour |
| Module 04 | Four pillars of OOP |
| Module 05 | Object-oriented analysis |
| Module 06 | Choosing programming paradigms |
| Module 07 | Classes and objects |
| Module 08 | Encapsulation and access control |
| Module 09 | Constructors and initialisation |
| Module 10 | Object lifecycle |
| Module 11 | Static and instance members |
| Module 12 | ADTs and invariants |
| Modules 13–18 | Memory and ownership |
| Module 19 | Inheritance |
| Module 20 | Interfaces and mixins |
| Module 21 | Object relationships |
| Module 22 | Polymorphism |
| Module 23 | Virtual functions and method resolution |

### Learning progression

```text
INHERITANCE
     |
     ▼
INTERFACES AND MIXINS
     |
     ▼
OBJECT RELATIONSHIPS
     |
     ▼
POLYMORPHISM
     |
     ▼
DYNAMIC DISPATCH
     |
     ▼
ABSTRACTION AND
INTERFACE-BASED DESIGN
     |
     ▼
MAINTAINABLE ARCHITECTURE
```

---

# 🧩 3. Understanding Abstraction Through Everyday Life

Before touching code, let's understand abstraction through three everyday examples.

## 3.1 Example A — Television Remote

You press:

```text
POWER
```

The television turns on.

You don't need to understand the internal circuitry.

You only need to understand the available operation.

```text
            USER
              |
              ▼
         POWER BUTTON
              |
              ▼
        TELEVISION SYSTEM
              |
              ▼
       INTERNAL ELECTRONICS
```

The user interacts with a simple interface.

The internal complexity is hidden.

## 3.2 Example B — Driving a Car

You use:

- Steering wheel.
- Accelerator.
- Brake.
- Gear selector.

You don't need to understand the complete internal engine-control system to drive the car.

```text
             DRIVER
                |
        +-------+-------+
        |       |       |
        ▼       ▼       ▼
      STEER  ACCELERATE BRAKE
        |       |       |
        +-------+-------+
                |
                ▼
          VEHICLE SYSTEM
                |
                ▼
         INTERNAL MECHANICS
```

The controls expose useful operations without exposing every implementation detail.

## 3.3 Example C — Mobile Applications

Imagine opening a weather application.

You see:

```text
GET WEATHER
```

But internally, the application may:

1. Contact an API.
2. Send a request.
3. Receive JSON.
4. Parse the response.
5. Handle network errors.
6. Convert the data.
7. Display the result.

You don't need to know every internal step to use the application.

### The conclusion

**Abstraction means presenting essential operations while hiding unnecessary implementation details.** 🧠

---

# 🎭 4. What Is Abstraction?

## 4.1 Definition

Abstraction is an OOP and software-design principle that exposes the essential behaviour of a system while hiding implementation details that users or dependent components do not need to know.

### Simple example

Consider:

```cpp
car.start();
```

The caller knows:

- The operation is called `start()`.
- The car can be started.
- The operation has some defined behaviour.

The caller does not need to know every internal operation used to start the car.

### Visualisation

```text
          WHAT THE USER SEES
        +---------------------+
        |                     |
        |      start()        |
        |                     |
        +---------------------+
                  |
                  ▼
        +---------------------+
        |                     |
        | INTERNAL ENGINE     |
        | CONTROL LOGIC       |
        |                     |
        | FUEL MANAGEMENT     |
        | IGNITION             |
        | SENSOR CHECKS       |
        |                     |
        +---------------------+
```

### Two important layers

| Layer | Responsibility |
|---|---|
| Abstract interface | Defines what operations are available |
| Concrete implementation | Defines how those operations work |

### Remember

**Abstraction focuses on WHAT an object provides.**

**Implementation focuses on HOW it provides it.**

---

# 🧠 5. Abstraction vs Encapsulation vs Data Hiding

These concepts are related, but they are not identical.

Let's separate them.

## 5.1 Abstraction

Abstraction exposes the essential functionality and hides unnecessary implementation details.

Example:

```cpp
payment.process();
```

The caller uses a payment operation without needing to understand the provider's internal workflow.

## 5.2 Encapsulation

Encapsulation groups data and the operations that work on that data into a controlled unit.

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

Data and related behaviour are organised inside one class.

## 5.3 Data hiding

Data hiding restricts direct access to internal data.

Example:

```cpp
private:
    double balance;
```

The caller cannot directly access the private member through ordinary C++ access.

## 5.4 Implementation hiding

Implementation hiding prevents dependent components from relying unnecessarily on internal implementation details.

For example, a payment service should not depend directly on a provider's internal HTTP client.

### Complete comparison

| Concept | Main Focus | Example |
|---|---|---|
| Abstraction | What functionality is exposed? | `processPayment()` |
| Encapsulation | How are data and behaviour organised? | `BankAccount` |
| Data hiding | Who can access internal data? | Private balance |
| Implementation hiding | Which implementation details remain internal? | Hidden payment API client |

### One combined example

```text
             BANK ACCOUNT
                  |
       +----------+----------+
       |                     |
       ▼                     ▼
    ABSTRACTION          ENCAPSULATION
       |                     |
       ▼                     ▼
   deposit()             balance
   withdraw()            deposit()
                         withdraw()
                              |
                              ▼
                         DATA HIDING
                              |
                              ▼
                        PRIVATE BALANCE
```

### Important lesson

A class can use encapsulation without providing a particularly good abstraction.

A public interface can provide abstraction even when the implementation is not encapsulated in a single class.

These concepts complement one another.

---

# 🏗️ 6. Why Do We Need Abstraction?

Imagine building a large application without abstraction.

The main application directly understands:

- Database queries.
- Payment provider APIs.
- Email delivery.
- File storage.
- Authentication.
- Logging.
- Networking.

Every component becomes connected to the internal implementation of other components.

This creates tight coupling.

## 6.1 Without abstraction

```text
              MAIN APPLICATION
                     |
          +----------+----------+
          |          |          |
          ▼          ▼          ▼
       MYSQL API  STRIPE API  EMAIL API
          |          |          |
          +----------+----------+
                     |
                INTERNAL LOGIC
```

If a provider changes, many components may need modification.

## 6.2 With abstraction

```text
               MAIN APPLICATION
                      |
                      ▼
              COMMON INTERFACES
                      |
          +-----------+-----------+
          |           |           |
          ▼           ▼           ▼
       DATABASE    PAYMENT     NOTIFICATION
       PROVIDER    PROVIDER      PROVIDER
```

The main application depends on contracts.

The implementations can change independently.

### Professional benefits

- Reduced coupling.
- Better maintainability.
- Easier testing.
- Easier replacement of providers.
- More flexible architecture.
- Better separation of responsibilities.

---

# 🧩 7. What Is an Abstract Class?

An abstract class is a class that is not intended to be instantiated directly and defines a common abstraction for derived classes.

It may contain:

- Abstract methods.
- Concrete methods.
- Fields.
- Constructors.
- Shared implementation.
- Access control.

### Everyday analogy

Imagine a general concept called:

```text
PAYMENT
```

It may define:

- Amount.
- Currency.
- Common validation.
- A payment-processing operation.

But a generic `Payment` object may not describe a complete payment implementation.

Specific implementations can include:

- UPI payment.
- Card payment.
- Wallet payment.

### Visualisation

```text
                 PAYMENT
              ABSTRACT CLASS
                     |
          +----------+----------+
          |          |          |
          ▼          ▼          ▼
         UPI        CARD      WALLET
          |          |          |
          ▼          ▼          ▼
       process()  process()  process()
```

---

# ⚙️ 8. Abstract Classes in C++

C++ does not have a dedicated `abstract class` keyword.

A class becomes abstract when it has at least one pure virtual function that has not been implemented as required.

## 8.1 Pure virtual function

Syntax:

```cpp
virtual void process() = 0;
```

The `= 0` indicates a pure virtual function.

### Example

```cpp
#include <iostream>
using namespace std;

class Payment {
public:
    virtual void process() const = 0;

    virtual ~Payment() = default;
};

class UpiPayment : public Payment {
public:
    void process() const override {
        cout << "Processing UPI payment\n";
    }
};

class CardPayment : public Payment {
public:
    void process() const override {
        cout << "Processing card payment\n";
    }
};

int main() {

    UpiPayment upi;
    CardPayment card;

    upi.process();
    card.process();

    return 0;
}
```

Output:

```text
Processing UPI payment
Processing card payment
```

## 8.2 Can we create an abstract class object?

No.

```cpp
Payment payment; // Compilation error
```

Why?

Because `Payment` has an unimplemented pure virtual function.

## 8.3 Can we create a pointer to an abstract class?

Yes.

```cpp
Payment* payment;
```

An abstract class can be used as a base abstraction.

It can also be used through references and pointers to derived objects.

## 8.4 Can an abstract class contain normal methods?

Absolutely.

```cpp
class Payment {
public:

    virtual void process() const = 0;

    void showMessage() const {
        cout << "Payment service\n";
    }

    virtual ~Payment() = default;
};
```

Here:

- `process()` is pure virtual.
- `showMessage()` is a concrete method.

### Important distinction

An abstract class does not have to contain only abstract methods.

It can provide reusable implementation.

---

# 🧬 9. Abstract Classes with Shared Behaviour

Let's make our example more realistic.

```cpp
#include <iostream>
using namespace std;

class Payment {
protected:
    double amount;

public:
    Payment(double value) : amount(value) {}

    virtual void process() const = 0;

    void showAmount() const {
        cout << "Amount: " << amount << endl;
    }

    virtual ~Payment() = default;
};

class UpiPayment : public Payment {
public:
    UpiPayment(double value) : Payment(value) {}

    void process() const override {
        cout << "Processing UPI payment\n";
        showAmount();
    }
};

class CardPayment : public Payment {
public:
    CardPayment(double value) : Payment(value) {}

    void process() const override {
        cout << "Processing card payment\n";
        showAmount();
    }
};
```

The base class contains:

- Shared data.
- Shared behaviour.
- A required operation.

Derived classes provide the specialised implementation.

### Architecture

```text
                   PAYMENT
                 ABSTRACT CLASS
                       |
             +---------+---------+
             |                   |
             ▼                   ▼
        SHARED DATA         REQUIRED METHOD
          amount              process()
             |                   |
             +---------+---------+
                       |
             +---------+---------+
             |                   |
             ▼                   ▼
          UPI PAYMENT         CARD PAYMENT
             |                   |
             ▼                   ▼
         UPI PROCESS          CARD PROCESS
```

### When are abstract classes useful?

Use them when:

- Related classes share common state.
- Related classes share implementation.
- Derived classes must implement specific operations.
- You need a common base type.
- A meaningful inheritance relationship exists.

---

# 🧩 10. What Is an Interface?

An interface defines a contract describing operations that an implementing type promises to provide.

Think of an interface as an agreement.

For example:

```text
ANY PAYMENT PROVIDER MUST PROVIDE:

1. process()
2. refund()
3. getStatus()
```

The interface does not necessarily define how these operations work.

It defines the expected capabilities.

### Everyday analogy

Imagine a USB standard.

A device that follows the standard must follow its required connection and communication rules.

Different manufacturers can build different devices.

The connector provides a common contract.

```text
                 USB CONTRACT
                      |
          +-----------+-----------+
          |           |           |
          ▼           ▼           ▼
       KEYBOARD     MOUSE      STORAGE
          |           |           |
          ▼           ▼           ▼
      DIFFERENT   DIFFERENT    DIFFERENT
      HARDWARE    HARDWARE     HARDWARE
```

The implementations differ.

The contract allows compatible interaction.

### Important

An interface is a software-language construct or design abstraction.

It is not necessarily a class with no implementation.

Different languages provide different interface semantics.

---

# ☕ 11. Interfaces in Java

Java provides a dedicated `interface` keyword.

Example:

```java
interface Payment {
    void process();
}
```

A class implements it:

```java
class UpiPayment implements Payment {

    public void process() {
        System.out.println("Processing UPI");
    }
}
```

Another class can implement the same interface:

```java
class CardPayment implements Payment {

    public void process() {
        System.out.println("Processing card");
    }
}
```

### Complete example

```java
interface Payment {
    void process();
}

class UpiPayment implements Payment {

    public void process() {
        System.out.println("Processing UPI");
    }
}

class CardPayment implements Payment {

    public void process() {
        System.out.println("Processing card");
    }
}

public class Main {

    public static void main(String[] args) {

        Payment payment = new UpiPayment();

        payment.process();

        payment = new CardPayment();

        payment.process();
    }
}
```

Output:

```text
Processing UPI
Processing card
```

### Important Java interface rules

An interface can contain:

- Abstract methods.
- Default methods.
- Static methods.
- Private helper methods.
- Constants.

Interface fields are implicitly:

```java
public static final
```

Ordinary interface instance fields are not supported.

### Example — Default method

```java
interface Payment {

    void process();

    default void showMessage() {
        System.out.println("Payment service");
    }
}
```

Implementing classes inherit the default implementation unless they provide an appropriate override.

### Java interfaces and multiple implementation

A Java class can implement multiple interfaces.

```java
interface Camera {
    void takePhoto();
}

interface MusicPlayer {
    void playMusic();
}

class Smartphone implements Camera, MusicPlayer {

    public void takePhoto() {
        System.out.println("Photo captured");
    }

    public void playMusic() {
        System.out.println("Music playing");
    }
}
```

Java supports multiple interface implementation, but only single class inheritance.

---

# 🐍 12. Abstract Classes and Interfaces in Python

Python provides abstract base classes through the `abc` module.

It also provides structural protocols through `typing.Protocol`.

These are useful but not identical.

## 12.1 Abstract Base Classes

```python
from abc import ABC, abstractmethod


class Payment(ABC):

    @abstractmethod
    def process(self):
        pass


class UpiPayment(Payment):

    def process(self):
        print("Processing UPI")


class CardPayment(Payment):

    def process(self):
        print("Processing card")
```

Now:

```python
payment = UpiPayment()

payment.process()
```

Output:

```text
Processing UPI
```

But:

```python
payment = Payment()
```

Raises a `TypeError` because the abstract method is not implemented.

## 12.2 Python Protocols

Python also supports structural typing.

```python
from typing import Protocol


class Payment(Protocol):

    def process(self) -> None:
        ...


class UpiPayment:

    def process(self) -> None:
        print("Processing UPI")


def checkout(payment: Payment) -> None:
    payment.process()


checkout(UpiPayment())
```

The `UpiPayment` class does not need to explicitly inherit from `Payment`.

A static type checker can verify structural compatibility.

### ABC vs Protocol

| Feature | ABC | Protocol |
|---|---|---|
| Main purpose | Abstract base-class contract | Structural typing |
| Explicit inheritance | Normally used | Not required for structural compatibility |
| Abstract methods | Supported | Describes required members |
| Shared implementation | Supported | Can provide protocol method bodies, subject to protocol rules |
| Runtime behaviour | Abstract instantiation checks | Primarily static structural checking |

---

# 🟦 13. Interfaces and Abstract Classes in C#

C# provides both abstract classes and interfaces.

## 13.1 Interface

```csharp
interface IPayment
{
    void Process();
}
```

Implementation:

```csharp
class UpiPayment : IPayment
{
    public void Process()
    {
        Console.WriteLine("Processing UPI");
    }
}
```

## 13.2 Abstract class

```csharp
abstract class Payment
{
    public abstract void Process();

    public void ShowMessage()
    {
        Console.WriteLine("Payment service");
    }
}
```

Implementation:

```csharp
class CardPayment : Payment
{
    public override void Process()
    {
        Console.WriteLine("Processing card");
    }
}
```

### Important C# distinction

An abstract class can contain:

- Fields.
- Constructors.
- Concrete methods.
- Abstract methods.
- Properties.

An interface can describe contracts and, in modern C#, can also contain certain default implementations, static members and other supported members.

A class can inherit only one class but implement multiple interfaces.

---

# 🌐 14. Interfaces in JavaScript and TypeScript

JavaScript does not have a native `interface` keyword.

TypeScript adds interfaces for static type checking.

## 14.1 TypeScript interface

```typescript
interface Payment {
    process(): void;
}

class UpiPayment implements Payment {

    process(): void {
        console.log("Processing UPI");
    }
}

class CardPayment implements Payment {

    process(): void {
        console.log("Processing card");
    }
}
```

Usage:

```typescript
function checkout(payment: Payment): void {
    payment.process();
}

checkout(new UpiPayment());
checkout(new CardPayment());
```

### Important TypeScript behaviour

Ordinary TypeScript interfaces are erased during compilation.

They do not automatically become runtime objects.

TypeScript primarily uses structural typing.

A class can satisfy an interface through compatible members without necessarily needing an explicit `implements` declaration.

### Structural vs nominal typing

**Structural typing:** Compatibility depends on the structure of the type.

**Nominal typing:** Compatibility depends on declared type identity or explicit relationships, according to the language's rules.

TypeScript is primarily structurally typed.

Java uses a more nominal interface model.

---

# 🟣 15. Kotlin Interfaces and Abstract Classes

Kotlin supports both.

## 15.1 Interface

```kotlin
interface Payment {
    fun process()
}
```

Implementation:

```kotlin
class UpiPayment : Payment {

    override fun process() {
        println("Processing UPI")
    }
}
```

## 15.2 Interface with implementation

```kotlin
interface Payment {

    fun process()

    fun showMessage() {
        println("Payment service")
    }
}
```

## 15.3 Abstract class

```kotlin
abstract class Transaction {

    abstract fun execute()

    fun showStatus() {
        println("Transaction started")
    }
}
```

### Important Kotlin distinction

Kotlin classes and members are final by default unless opened for inheritance or overriding.

Use:

- `abstract`.
- `open`.
- `override`.
- `final`.

according to the intended extension model.

---

# 🍎 16. Protocols in Swift

Swift uses protocols to describe capabilities and requirements.

Example:

```swift
protocol Payment {
    func process()
}
```

Implementation:

```swift
struct UpiPayment: Payment {

    func process() {
        print("Processing UPI")
    }
}

struct CardPayment: Payment {

    func process() {
        print("Processing card")
    }
}
```

### Protocol extensions

Swift allows protocol extensions to provide default implementations.

```swift
protocol Payment {
    func process()
}

extension Payment {

    func showMessage() {
        print("Payment service")
    }
}
```

A type conforming to the protocol can use the extension method.

### Important

Swift protocols support capabilities across both classes and value types.

They are central to Swift's protocol-oriented programming model.

Protocol requirements and extension-only methods can have different dispatch behaviour depending on the calling context.

---

# 🟢 17. Interfaces in Go

Go uses interfaces, but it does not require explicit implementation declarations.

Example:

```go
package main

import "fmt"

type Payment interface {
    Process()
}

type UpiPayment struct{}

func (u UpiPayment) Process() {
    fmt.Println("Processing UPI")
}

type CardPayment struct{}

func (c CardPayment) Process() {
    fmt.Println("Processing card")
}

func checkout(payment Payment) {
    payment.Process()
}

func main() {
    checkout(UpiPayment{})
    checkout(CardPayment{})
}
```

### What makes Go different?

Go uses implicit interface satisfaction.

A type satisfies an interface by implementing the required method set.

It does not need to write:

```go
implements Payment
```

### Visualisation

```text
                PAYMENT INTERFACE
                        |
               Required: Process()
                        |
             +----------+----------+
             |                     |
             ▼                     ▼
         UpiPayment            CardPayment
             |                     |
             ▼                     ▼
          Process()             Process()
```

Go's design encourages small, focused interfaces.

---

# 🦀 18. Traits in Rust

Rust uses traits to describe shared behaviour.

A trait is conceptually related to an interface, but its language semantics are different.

Example:

```rust
trait Payment {
    fn process(&self);
}

struct UpiPayment;

struct CardPayment;

impl Payment for UpiPayment {

    fn process(&self) {
        println!("Processing UPI");
    }
}

impl Payment for CardPayment {

    fn process(&self) {
        println!("Processing card");
    }
}
```

### Generic abstraction

```rust
fn checkout<T: Payment>(payment: &T) {
    payment.process();
}
```

### Dynamic abstraction

```rust
fn checkout(payment: &dyn Payment) {
    payment.process();
}
```

These approaches have different dispatch and type-system properties.

Rust traits can also define:

- Associated types.
- Associated constants.
- Default methods.
- Generic constraints.
- Supertraits.

### Important

Rust does not use conventional class inheritance for its trait system.

Ownership, borrowing and trait implementation are separate concepts.

---

# 🧠 19. Abstract Class vs Interface — Complete Comparison

This is one of the most important comparison questions in OOP.

| Feature | Abstract Class | Interface |
|---|---|---|
| Main purpose | Shared base abstraction | Behavioural contract |
| Instantiation | Cannot instantiate directly | Cannot instantiate directly as an interface |
| State | Can generally contain instance state | Depends on language |
| Constructors | Supported in many languages | Language-dependent; generally not conventional instance constructors |
| Concrete methods | Supported | Language-dependent |
| Abstract operations | Supported | Supported |
| Multiple inheritance | Language-dependent | Often multiple interface implementation |
| Shared implementation | Commonly useful | Sometimes supported |
| Relationship | Often represents a common base concept | Often represents a capability or contract |

### When should you use an abstract class?

Use an abstract class when:

- Related types share meaningful state.
- Related types share implementation.
- You need common protected behaviour.
- A genuine base-class relationship exists.

### When should you use an interface?

Use an interface when:

- You want to define a capability.
- Different unrelated types should satisfy the same contract.
- You want multiple implementations.
- You want to reduce concrete-type dependencies.
- You want to support testing and replacement.

### Example

A `Payment` interface can be implemented by:

- UPI payment.
- Card payment.
- Wallet payment.

These classes may have very different internal designs.

They only need to satisfy the payment contract.

---

# 🔌 20. Programming to an Interface

This is a major professional software-engineering principle.

Consider:

```cpp
class MySQLDatabase {
public:
    void connect() {}
};
```

Your application directly depends on:

```cpp
MySQLDatabase
```

Later, you want PostgreSQL.

You may need to modify the application.

Instead, introduce an abstraction.

```cpp
class Database {
public:
    virtual void connect() = 0;

    virtual ~Database() = default;
};
```

Implementations:

```cpp
class MySQLDatabase : public Database {
public:
    void connect() override {
        cout << "Connecting to MySQL\n";
    }
};

class PostgreSQLDatabase : public Database {
public:
    void connect() override {
        cout << "Connecting to PostgreSQL\n";
    }
};
```

Now the application can depend on:

```cpp
Database
```

rather than one specific database provider.

### Architecture comparison

**Without interface-based design**

```text
APPLICATION
     |
     ▼
MYSQL DATABASE
```

**With interface-based design**

```text
          APPLICATION
                |
                ▼
          DATABASE CONTRACT
                |
          +-----+-----+
          |           |
          ▼           ▼
        MYSQL      POSTGRESQL
```

### Why is this powerful?

The application depends on what the provider promises to do.

It does not need to depend on how that provider performs the operation.

This reduces coupling.

---

# 🧩 21. What Is Dependency Inversion?

Dependency Inversion Principle (DIP) is one of the SOLID principles.

We will study SOLID formally in Stage VII.

For now, understand its basic idea.

**High-level policy should not depend directly on low-level implementation details; both should depend on abstractions.**

### Example without DIP

```text
        ORDER SERVICE
              |
              ▼
          MYSQL CLASS
              |
              ▼
          DATABASE
```

The high-level order service depends directly on a concrete database implementation.

### Example with DIP

```text
          ORDER SERVICE
                |
                ▼
          DATABASE CONTRACT
                ▲
                |
         +------+------+
         |             |
         ▼             ▼
       MYSQL       POSTGRESQL
```

The service and the concrete database implementations depend on the abstraction.

### C++ example

```cpp
#include <iostream>
#include <memory>
using namespace std;

class Database {
public:
    virtual void save() = 0;

    virtual ~Database() = default;
};

class MySQLDatabase : public Database {
public:
    void save() override {
        cout << "Saving in MySQL\n";
    }
};

class PostgreSQLDatabase : public Database {
public:
    void save() override {
        cout << "Saving in PostgreSQL\n";
    }
};

class OrderService {
private:
    Database& database;

public:
    explicit OrderService(Database& db)
        : database(db) {}

    void placeOrder() {
        cout << "Processing order\n";
        database.save();
    }
};

int main() {

    MySQLDatabase mysql;

    OrderService service(mysql);

    service.placeOrder();

    return 0;
}
```

The `OrderService` depends on the `Database` abstraction.

It does not need to know the concrete database implementation.

### Important distinction

Dependency inversion is a design principle.

Dependency injection is a technique for supplying dependencies.

They are related, but they are not the same thing.

---

# 💉 22. What Is Dependency Injection?

Dependency Injection (DI) means supplying an object's dependencies from outside rather than making the object construct all its dependencies internally.

### Without dependency injection

```cpp
class OrderService {
private:
    MySQLDatabase database;
};
```

The service creates and owns a specific database implementation.

Changing the implementation may require changing the service.

### With dependency injection

```cpp
class OrderService {
private:
    Database& database;

public:
    OrderService(Database& db)
        : database(db) {}
};
```

The dependency is provided from outside.

### Three common forms

1. Constructor injection.
2. Setter injection.
3. Method injection.

### Visualisation

```text
              APPLICATION
                   |
                   ▼
             CREATE DATABASE
                   |
                   ▼
             CREATE SERVICE
                   |
                   ▼
             INJECT DATABASE
                   |
                   ▼
             ORDER SERVICE
                   |
                   ▼
             USE DATABASE
```

### Constructor injection

This is often a strong default because required dependencies are supplied during object construction.

It can also help establish valid object state.

### Professional benefits

- Easier unit testing.
- Lower coupling.
- Better configurability.
- Easier replacement of dependencies.
- Clearer component responsibilities.

---

# 🧱 23. Interface Segregation Principle

The Interface Segregation Principle (ISP) says:

**Clients should not be forced to depend on methods they do not use.**

Imagine one huge interface:

```cpp
class Machine {
public:
    virtual void print() = 0;
    virtual void scan() = 0;
    virtual void fax() = 0;
    virtual ~Machine() = default;
};
```

Now a simple printer must implement:

- Print.
- Scan.
- Fax.

Even if it cannot perform the last two operations.

That's a poor contract.

### Better design

Split the interface.

```cpp
class Printer {
public:
    virtual void print() = 0;
    virtual ~Printer() = default;
};

class Scanner {
public:
    virtual void scan() = 0;
    virtual ~Scanner() = default;
};

class Fax {
public:
    virtual void fax() = 0;
    virtual ~Fax() = default;
};
```

A basic printer implements only:

```cpp
class BasicPrinter : public Printer {
public:
    void print() override {
        cout << "Printing\n";
    }
};
```

A multifunction printer can implement all three capabilities.

### Visualisation

**Bad design**

```text
             MACHINE
          /     |     \
         /      |      \
      PRINT   SCAN     FAX
```

Every machine must implement every operation.

**Better design**

```text
       +----------+----------+
       |          |          |
       ▼          ▼          ▼
    PRINTER    SCANNER      FAX
       |          |          |
       ▼          ▼          ▼
   BasicPrinter  Scanner   FaxMachine
```

### Professional lesson

Design interfaces around meaningful client requirements.

Small interfaces are often easier to implement, test and maintain.

---

# 🔄 24. Behavioural Contracts and Substitutability

An interface is more than a collection of method names.

It represents expected behaviour.

Suppose a contract says:

```text
withdraw(amount)
```

Expected rules:

- Amount must be positive.
- Withdrawal cannot exceed available balance.
- Successful withdrawal decreases the balance.
- Failed withdrawal does not change the balance.

An implementation that exposes the correct method name but violates these rules is not a correct substitute.

### Behavioural contract

A contract may describe:

1. Preconditions.
2. Postconditions.
3. Invariants.
4. Error behaviour.
5. Performance or availability expectations where relevant.

### Example

```text
CONTRACT: WITHDRAW

PRECONDITION:
amount > 0

SUCCESSFUL POSTCONDITION:
new_balance = old_balance - amount

FAILURE CONDITION:
amount > available_balance

INVARIANT:
balance >= 0
```

### Substitutability

A subtype should be usable wherever its base abstraction is expected without violating the contract's behavioural expectations.

This is related to the Liskov Substitution Principle (LSP), which we will study formally in Stage VII.

### Important lesson

Matching method signatures is not sufficient.

The implementation must respect the behavioural contract.

---

# 🔐 25. Implementation Hiding and Stable APIs

Imagine your application uses a database service.

Initially, it uses MySQL.

Later, the organisation switches to PostgreSQL.

Should every application component need to change?

Ideally, no.

A stable API provides a boundary between the caller and the implementation.

### Example

```cpp
class Database {
public:
    virtual void save() = 0;

    virtual ~Database() = default;
};
```

The caller depends on:

```cpp
Database
```

The implementation may change:

```text
MySQLDatabase
      |
      ▼
PostgreSQLDatabase
      |
      ▼
CloudDatabase
```

As long as the contract remains compatible, the caller does not need to understand every implementation change.

### Stable API design principles

- Expose only necessary operations.
- Avoid leaking internal implementation types.
- Define clear input and output rules.
- Document failure behaviour.
- Preserve compatibility where required.
- Avoid unnecessary breaking changes.
- Keep interfaces focused.
- Avoid exposing mutable internal state unnecessarily.

### Important

A stable API does not mean an API can never change.

It means changes are controlled, documented and managed deliberately.

---

# 🌍 26. Multi-Language Abstraction Comparison

Different programming languages express abstraction through different mechanisms.

| Language | Main Abstraction Mechanisms |
|---|---|
| C++ | Abstract classes, pure virtual functions, templates, concepts |
| Java | Interfaces, abstract classes, generics |
| Python | ABCs, protocols, duck typing |
| C# | Interfaces, abstract classes, generics |
| JavaScript | Objects, prototypes, closures and module boundaries |
| TypeScript | Interfaces, type aliases, abstract classes, generics |
| Kotlin | Interfaces, abstract classes, sealed hierarchies |
| Swift | Protocols, protocol extensions, abstracted generic types |
| Go | Interfaces, package boundaries and composition |
| Rust | Traits, generics, trait objects and module visibility |

### Important language differences

**C++:** Pure virtual functions provide an abstract class mechanism; C++ has no dedicated interface keyword.

**Java:** Interfaces and abstract classes are separate language constructs.

**Python:** ABCs provide runtime-enforced abstract method requirements; protocols primarily support structural static typing.

**C#:** Interfaces and abstract classes both support abstraction but have different capabilities.

**JavaScript:** Abstraction is usually achieved through object design, modules, closures and conventions.

**TypeScript:** Interfaces and type annotations are compile-time constructs and are generally erased.

**Kotlin:** Interfaces and abstract classes provide explicit abstraction mechanisms.

**Swift:** Protocol-oriented programming is a central design approach.

**Go:** Small interfaces and composition are common.

**Rust:** Traits and generic constraints provide abstraction without conventional class inheritance.

---

# 🧪 27. Practical Coding Laboratories

Complete these exercises in C++ first.

Then implement comparative versions in Python and Java.

## LAB 01 — Abstract Payment Class

Create:

- `Payment`.
- `UpiPayment`.
- `CardPayment`.
- `WalletPayment`.

Requirements:

- Make `Payment` abstract.
- Define a pure virtual `process()`.
- Implement it in all derived classes.
- Call through base-class references.

## LAB 02 — Abstract Shape System

Create:

- `Shape`.
- `Circle`.
- `Rectangle`.
- `Triangle`.

Requirements:

- Define abstract `area()`.
- Implement the calculation in each derived class.
- Use polymorphic references.

## LAB 03 — Database Interface

Create a database abstraction.

Implement:

- MySQL.
- PostgreSQL.
- SQLite.

Requirements:

- Define a common contract.
- Inject a database dependency into a service.
- Replace the database implementation without rewriting the service.

## LAB 04 — Python ABC

Create an abstract `Notification` class.

Implement:

- Email.
- SMS.
- Push.

Requirements:

- Use `ABC`.
- Use `@abstractmethod`.
- Test direct instantiation failure.

## LAB 05 — Python Protocol

Define a `Drawable` protocol.

Create:

- Circle.
- Square.
- Triangle.

Requirements:

- Use structural typing.
- Do not require explicit inheritance.
- Validate using a static type checker.

## LAB 06 — Java Interface Framework

Create:

- `Payment`.
- `Notification`.
- `Storage`.

Implement multiple concrete classes.

Requirements:

- Demonstrate multiple interface implementation.
- Use interface references.
- Write tests.

## LAB 07 — Go Interface Design

Create:

- `Reader`.
- `Writer`.
- `Storage`.

Requirements:

- Keep interfaces small.
- Implement them implicitly.
- Demonstrate interface-based functions.

## LAB 08 — Rust Trait Abstraction

Create:

- `Storage` trait.
- `FileStorage`.
- `MemoryStorage`.

Requirements:

- Implement generic trait-bound functions.
- Demonstrate trait objects.
- Explain static and dynamic dispatch.

## LAB 09 — Interface Segregation

Create a multifunction machine.

Start with one large interface.

Refactor into:

- Printer.
- Scanner.
- Fax.

Explain why the smaller contracts are better.

## LAB 10 — Dependency Injection

Create an `OrderService`.

Requirements:

- Define a payment abstraction.
- Inject its implementation.
- Test it with a fake payment implementation.
- Avoid directly constructing a concrete payment provider inside the service.

---

# 🧩 28. Problem-Solving and Engineering Analysis

Analyse these scenarios.

### Problem A — Payment application

Different payment providers have different APIs.

Should the checkout service depend directly on each provider?

**Answer:** Prefer a stable payment abstraction when the providers satisfy a common behavioural contract.

### Problem B — Database replacement

An application needs to switch from MySQL to PostgreSQL.

Which design helps?

**Answer:** Depend on a suitable database abstraction and inject the concrete implementation.

### Problem C — Multifunction machine

A basic printer cannot scan or fax.

Should it implement an interface requiring all three operations?

**Answer:** No. Split the contracts into focused capabilities.

### Problem D — Abstract class

A family of payment methods shares state and validation logic.

Which abstraction might be useful?

**Answer:** An abstract base class can provide common state and shared implementation.

### Problem E — Unrelated capabilities

A camera and a document scanner both need an operation called `capture()`.

Do they necessarily need a common parent class?

**Answer:** Not necessarily. An interface or protocol may represent the shared capability.

### Problem F — Python structural typing

A class provides all required protocol methods but does not explicitly inherit from the protocol.

Can it still be compatible?

**Answer:** Yes, through structural typing under the relevant static typing rules.

### Problem G — Behavioural contract

Two implementations expose the same method but one violates the expected failure behaviour.

Are they valid substitutes?

**Answer:** Not necessarily. Contract compatibility includes behaviour, not merely method signatures.

---

# 🏗️ 29. Professional Application — Extensible University Service Platform

Let's combine everything from Stage IV.

## 29.1 Scenario

A university application needs:

- Payment services.
- Notification services.
- Storage services.
- Authentication services.
- Reporting services.

Different providers may be used for each service.

## 29.2 Architecture

```text
                  UNIVERSITY PLATFORM
                           |
               +-----------+-----------+
               |           |           |
               ▼           ▼           ▼
            PAYMENT    NOTIFICATION  STORAGE
            SERVICE      SERVICE     SERVICE
               |           |           |
               ▼           ▼           ▼
            CONTRACT    CONTRACT    CONTRACT
               |           |           |
          +----+----+  +---+---+   +---+---+
          |    |    |  |   |   |   |   |   |
          ▼    ▼    ▼  ▼   ▼   ▼   ▼   ▼   ▼
          UPI CARD WALLET EMAIL SMS PUSH SQL FILE
```

## 29.3 Architecture principles

- High-level services depend on abstractions.
- Provider implementations remain separate.
- Interfaces describe meaningful contracts.
- Dependencies are injected.
- Implementations are replaceable.
- Tests can use fake providers.
- Provider-specific details stay inside adapters.

### Example C++ architecture

```cpp
#include <iostream>
using namespace std;

class Notification {
public:
    virtual void send(const string& message) = 0;

    virtual ~Notification() = default;
};

class EmailNotification : public Notification {
public:
    void send(const string& message) override {
        cout << "Email: " << message << endl;
    }
};

class SmsNotification : public Notification {
public:
    void send(const string& message) override {
        cout << "SMS: " << message << endl;
    }
};

class NotificationService {
private:
    Notification& notification;

public:
    explicit NotificationService(Notification& n)
        : notification(n) {}

    void notify(const string& message) {
        notification.send(message);
    }
};

int main() {

    EmailNotification email;

    NotificationService service(email);

    service.notify("Your registration is complete.");

    return 0;
}
```

The service does not depend on `EmailNotification`.

It depends on the `Notification` abstraction.

---

# 🧑‍💻 30. Internship-Style Assignment

## Assignment ID: `STAGE-IV-M24-A01`

### Title: Extensible University Service Abstraction Framework

**Training Level:** L2 — Independent Feature Development.

## Scenario

A university wants to develop a modular application that can integrate multiple service providers without tightly coupling the application to individual implementations.

Your task is to design the abstraction layer.

## Functional requirements

1. Define a payment contract.
2. Define a notification contract.
3. Define a storage contract.
4. Define an authentication contract.
5. Implement at least two providers for each selected service.
6. Use abstract classes or interfaces appropriately.
7. Apply dependency injection.
8. Demonstrate implementation replacement.
9. Apply interface segregation.
10. Document behavioural contracts.
11. Write automated tests.
12. Demonstrate a fake implementation for testing.

## Non-functional requirements

- Low coupling.
- High cohesion.
- Clear responsibilities.
- Stable APIs.
- Valid object states.
- Correct error handling.
- Testability.
- Maintainability.
- Documentation.
- Secure input handling.

## Required languages

| Language | Priority |
|---|---|
| C++20/23 | Mandatory |
| Python | Mandatory |
| Java | Comparative implementation |
| TypeScript | Comparative implementation |
| Go | Comparative implementation |
| Rust | Advanced comparative implementation |

## Expected deliverables

```text
PROJECT_REQUIREMENTS.md
ABSTRACTION_ARCHITECTURE.md
INTERFACE_SPECIFICATION.md
ABSTRACT_CLASS_DESIGN.md
PAYMENT_CONTRACT.md
NOTIFICATION_CONTRACT.md
STORAGE_CONTRACT.md
AUTHENTICATION_CONTRACT.md
DEPENDENCY_GRAPH.md
DEPENDENCY_INJECTION_DESIGN.md
INTERFACE_SEGREGATION_ANALYSIS.md
CPP_IMPLEMENTATION.md
PYTHON_IMPLEMENTATION.md
JAVA_IMPLEMENTATION.md
TYPESCRIPT_IMPLEMENTATION.md
GO_IMPLEMENTATION.md
RUST_IMPLEMENTATION.md
TEST_PLAN.md
API_COMPATIBILITY_POLICY.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected repository artefacts, not automatically generated files.

## Submission evidence

- Source code.
- Interface definitions.
- UML diagrams.
- Unit tests.
- Integration tests.
- Provider replacement demonstration.
- Dependency graph.
- Code review.
- Design documentation.

---

# 🚀 31. Engineering Challenge

## Challenge ID: `STAGE-IV-M24-C01`

### Build a Modular Companion Service Framework

Design a reusable service architecture that could support a larger AI-powered application.

The framework should provide:

```text
CORE SERVICES
    |
    +---- AI MODEL SERVICE
    |
    +---- MEMORY SERVICE
    |
    +---- STORAGE SERVICE
    |
    +---- NOTIFICATION SERVICE
    |
    +---- AUTHENTICATION SERVICE
    |
    +---- VOICE SERVICE
    |
    +---- SEARCH SERVICE
```

### Technical requirements

1. Define common service contracts.
2. Separate interfaces from concrete implementations.
3. Use dependency injection.
4. Support interchangeable providers.
5. Apply interface segregation.
6. Document preconditions and postconditions.
7. Write unit tests with fake implementations.
8. Test error handling.
9. Avoid unnecessary inheritance.
10. Keep public APIs stable.

### Advanced requirements

Investigate:

- Plugin registration.
- Provider discovery.
- Runtime configuration.
- Interface versioning.
- API compatibility.
- Dependency lifetimes.
- Resource ownership.
- Authentication boundaries.
- Failure isolation.

### Professional objective

Demonstrate that you can design a system where new implementations can be integrated without rewriting unrelated components.

---

# 🔧 32. Professional Software Development Workflow

Follow this workflow.

| Step | Activity | Expected Result |
|---|---|---|
| 01 | Understand requirements | Requirements specification |
| 02 | Identify system responsibilities | Domain model |
| 03 | Identify common capabilities | Interface candidates |
| 04 | Define contracts | Interface specification |
| 05 | Design implementations | Component design |
| 06 | Identify dependencies | Dependency graph |
| 07 | Apply dependency injection | Configurable components |
| 08 | Implement | Source code |
| 09 | Test contracts | Automated test suite |
| 10 | Review architecture | Design review |
| 11 | Document APIs | Technical documentation |
| 12 | Submit changes | Pull request |

### Git workflow

```bash
git switch -c feature/stage-iv-module-24-abstraction
```

After implementation:

```bash
git status

git add .

git commit -m "feat(oop): implement abstraction framework"
```

Push your branch:

```bash
git push -u origin feature/stage-iv-module-24-abstraction
```

Your pull request should contain:

- Requirements.
- Architecture diagrams.
- Interface specifications.
- Implementation.
- Automated tests.
- Design decisions.
- Review notes.

---

# 🧪 33. Testing and Quality Assurance

| Test ID | Test | Expected Result |
|---|---|---|
| T01 | Instantiate C++ abstract class | Compilation rejected |
| T02 | Implement all pure virtual methods | Concrete object can be created |
| T03 | Omit a required implementation | Class remains abstract |
| T04 | Use C++ abstract base reference | Derived implementation executes |
| T05 | Implement Java interface | Required contract satisfied |
| T06 | Instantiate Python ABC with abstract method | `TypeError` |
| T07 | Use Python structural protocol | Compatible implementation accepted by static checker |
| T08 | Inject MySQL implementation | Database service works |
| T09 | Replace MySQL with PostgreSQL | Service remains usable |
| T10 | Use fake payment implementation | Unit test isolates service |
| T11 | Split oversized interface | Clients depend only on required capabilities |
| T12 | Violate behavioural contract | Test detects incorrect behaviour |
| T13 | Add a new notification provider | Existing service logic remains usable |
| T14 | Test invalid input | Defined error behaviour |
| T15 | Test dependency lifetime | No dangling dependency |

## C++ compiler checks

```bash
g++ -std=c++20 -Wall -Wextra -Wpedantic main.cpp -o app
```

## Sanitizer checks

```bash
g++ -std=c++20 -g \
-fsanitize=address,undefined \
-fno-omit-frame-pointer \
main.cpp -o app
```

## Python tests

```bash
python -m pytest
```

## Java tests

```bash
javac Main.java
java Main
```

## Go tests

```bash
go test ./...
```

## Rust tests

```bash
cargo test
```

---

# 🏭 34. Industry Applications

| Domain | Abstraction Application |
|---|---|
| Android development | Repository, service and platform interfaces |
| Backend engineering | Database and payment abstractions |
| AI applications | Model-provider interfaces |
| Operating systems | Hardware abstraction layers |
| Cloud computing | Cloud-provider abstractions |
| Networking | Transport and protocol abstractions |
| Game development | Rendering and input interfaces |
| Database systems | Storage engine interfaces |
| Web development | API clients and service adapters |
| Enterprise software | Business-service contracts |
| Embedded systems | Hardware-independent interfaces |
| Developer tools | Plugin APIs |

### Android engineering example

Consider an Android application that needs persistent storage.

The UI should not need to understand whether data comes from:

- Room database.
- Remote API.
- Local file.
- In-memory test repository.

An abstraction can separate application logic from storage details.

Conceptually:

```text
             ANDROID UI
                 |
                 ▼
          REPOSITORY CONTRACT
                 |
        +--------+--------+
        |        |        |
        ▼        ▼        ▼
       ROOM     API     MEMORY
```

This makes the application easier to test and maintain.

---

# ⚠️ 35. Common Mistakes and Misconceptions

| Misconception | Correct Understanding |
|---|---|
| Abstraction and encapsulation are identical | They solve related but different problems |
| An interface must contain no implementation | Some languages support default implementations |
| Abstract classes cannot contain data | They can contain fields and state in many languages |
| Every class needs an interface | Abstraction should solve a real design problem |
| More interfaces always mean better architecture | Excessive abstraction creates unnecessary complexity |
| An interface is always a class | Language semantics differ |
| C++ has an `interface` keyword | C++ uses abstract classes and other mechanisms |
| Python Protocol requires explicit inheritance | Structural compatibility does not require it |
| TypeScript interfaces exist at runtime | Ordinary interfaces are erased |
| Dependency injection and dependency inversion are identical | One is a technique; the other is a principle |
| An interface guarantees correct behaviour | Contracts must be implemented and tested |
| Private fields automatically create good abstraction | Public API quality and implementation design still matter |
| Every shared operation requires inheritance | Composition and protocols may be better |
| A stable API cannot change | It can evolve through controlled compatibility management |
| Go uses explicit interface implementation | Go uses implicit interface satisfaction |
| Rust traits are ordinary Java-style interfaces | Their type-system and dispatch semantics differ |

---

# 📐 36. Mathematical and Logical Foundations

Let's represent abstraction more formally.

## 36.1 Interface as a set of operations

Suppose a payment abstraction defines:

\[
P=\{process(),refund(),status()\}
\]

This represents the required operations.

A concrete implementation must provide behaviour satisfying the contract.

## 36.2 Implementation mapping

Suppose:

\[
I_1=UPI
\]

\[
I_2=CARD
\]

\[
I_3=WALLET
\]

Each implementation provides an operation mapping:

\[
process_{I_1}
\]

\[
process_{I_2}
\]

\[
process_{I_3}
\]

The same conceptual operation has different implementation details.

## 36.3 Contract correctness

A contract can be modelled using:

- Preconditions.
- Postconditions.
- Invariants.

For a withdrawal operation:

\[
Precondition: amount>0
\]

\[
Postcondition: balance'=balance-amount
\]

For a valid bank account:

\[
Invariant: balance\geq0
\]

These conditions describe expected behaviour.

## 36.4 Dependency inversion

Consider a high-level module \(H\), low-level implementation \(L\), and abstraction \(A\).

A tightly coupled design has:

\[
H\rightarrow L
\]

A dependency-inverted design has:

\[
H\rightarrow A
\]

\[
L\rightarrow A
\]

The high-level policy depends on the abstraction rather than directly on a concrete low-level implementation.

This is a conceptual model, not a complete description of every dependency-management architecture.

---

# 📝 37. Technical Assessment

## Part A — Conceptual Questions

1. Define abstraction.
2. Explain why abstraction is important.
3. Differentiate abstraction and encapsulation.
4. What is implementation hiding?
5. Define an abstract class.
6. What is a pure virtual function?
7. Can an abstract class contain concrete methods?
8. Can an abstract class contain constructors?
9. What is an interface?
10. Differentiate an interface and abstract class.
11. Explain programming to an interface.
12. Define dependency inversion.
13. Define dependency injection.
14. Differentiate dependency inversion and dependency injection.
15. Explain Interface Segregation Principle.
16. Define behavioural contracts.
17. Explain preconditions and postconditions.
18. Explain substitutability.
19. What is structural typing?
20. What is nominal typing?
21. Explain Python ABCs and protocols.
22. Explain Go implicit interfaces.
23. Explain Rust traits.
24. Explain stable API design.

## Part B — Programming Questions

1. Implement a C++ abstract `Payment` class.
2. Implement a C++ pure virtual `Shape` interface.
3. Implement Java payment interfaces.
4. Implement Python abstract base classes.
5. Implement a Python structural protocol.
6. Implement C# abstract classes and interfaces.
7. Implement TypeScript structural interfaces.
8. Implement a Kotlin service interface.
9. Implement a Swift payment protocol.
10. Implement Go interface-based storage.
11. Implement Rust trait-based payment processing.
12. Demonstrate constructor dependency injection.

## Part C — Engineering Questions

1. When should an abstract class be used?
2. When should an interface be used?
3. Why should a service depend on an abstraction?
4. How does dependency injection improve testing?
5. Why are small interfaces useful?
6. How can an interface violate a behavioural contract?
7. How can implementation details leak through a public API?
8. How can provider implementations be replaced?
9. How should APIs evolve without breaking consumers?
10. When is abstraction unnecessary?

---

# 💼 38. Professional Assessment

| Assessment ID | Professional Skill |
|---|---|
| P01 | Abstraction analysis |
| P02 | Interface design |
| P03 | Abstract class design |
| P04 | Behavioural contract specification |
| P05 | Dependency management |
| P06 | Dependency injection |
| P07 | Interface segregation |
| P08 | Automated testing |
| P09 | API compatibility |
| P10 | Architecture documentation |

### Suggested evaluation weights

| Component | Weight |
|---|---:|
| Abstraction fundamentals | 10% |
| Abstract classes and interfaces | 15% |
| Multi-language implementation | 15% |
| Contract and API design | 15% |
| Dependency inversion and injection | 15% |
| Testing and quality | 10% |
| Architecture and maintainability | 10% |
| Documentation and delivery | 10% |
| **Total** | **100%** |

---

# 📈 39. Mastery and Progress Tracker

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Abstraction fundamentals | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Abstraction vs encapsulation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Abstract classes | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Pure virtual functions | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Interfaces and protocols | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Programming to interfaces | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Behavioural contracts | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Dependency inversion | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Dependency injection | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Interface segregation | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Stable API design | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Multi-language abstraction | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Extensible architecture | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| Testing interchangeable implementations | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

### Mastery levels

- **L0 — Not Started:** Concepts not studied.
- **L1 — Concepts Understood:** Can explain abstraction and interfaces.
- **L2 — Implementation Completed:** Can implement guided examples.
- **L3 — Standard Problems Solved:** Can design suitable contracts independently.
- **L4 — Unfamiliar Problems Solved:** Can design interchangeable implementations.
- **L5 — Advanced Mastery Demonstrated:** Can develop maintainable abstraction-based architectures.

---

# ✅ 40. Module Completion Criteria

Mark Module 24 as practically complete when you can:

- [ ] Explain abstraction.
- [ ] Differentiate abstraction and encapsulation.
- [ ] Explain implementation hiding.
- [ ] Implement abstract classes in C++.
- [ ] Implement pure virtual functions.
- [ ] Explain interfaces.
- [ ] Compare abstract classes and interfaces.
- [ ] Implement Java interfaces.
- [ ] Use Python ABCs and protocols.
- [ ] Understand C# interfaces and abstract classes.
- [ ] Understand TypeScript structural typing.
- [ ] Understand Swift protocols.
- [ ] Understand Go interfaces.
- [ ] Understand Rust traits.
- [ ] Design behavioural contracts.
- [ ] Explain programming to an interface.
- [ ] Apply dependency inversion.
- [ ] Apply dependency injection.
- [ ] Apply interface segregation.
- [ ] Design stable APIs.
- [ ] Test interchangeable implementations.
- [ ] Complete the University Service Framework.
- [ ] Submit engineering evidence.

---

# 🏆 41. Stage IV — Final Completion Review

Congratulations! 🎉 You have reached the end of Stage IV's documentation.

Let's review what the entire stage was designed to teach.

| Module | Topic | Core Learning |
|---|---|---|
| 19 | Inheritance and Class Hierarchies | IS-A relationships and class hierarchies |
| 20 | Multiple Inheritance, Interfaces and Mixins | Combining capabilities |
| 21 | Composition, Aggregation and Association | Modelling object relationships |
| 22 | Compile-Time and Runtime Polymorphism | Multiple forms of behaviour |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | Selecting implementations |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | Stable contracts and implementation hiding |

## 41.1 Stage IV's complete mental model

```text
                 OBJECT-ORIENTED DESIGN
                           |
                           ▼
                     RELATIONSHIPS
                           |
               +-----------+-----------+
               |                       |
               ▼                       ▼
           INHERITANCE              COMPOSITION
               |                       |
               ▼                       ▼
          CLASS HIERARCHY         OBJECT STRUCTURE
               |                       |
               +-----------+-----------+
                           |
                           ▼
                     POLYMORPHISM
                           |
                           ▼
                   DYNAMIC DISPATCH
                           |
                           ▼
                      ABSTRACTION
                           |
                           ▼
                 INTERFACE-BASED DESIGN
                           |
                           ▼
                 EXTENSIBLE ARCHITECTURE
```

## 41.2 Stage IV project

**Project ID:** `STAGE-IV-P01`

**Title:** Extensible University Management and Service Framework.

### Project capabilities

- Student management.
- Faculty management.
- Department management.
- Course management.
- Payment providers.
- Notification providers.
- Authentication providers.
- Extensible university services.
- Common interfaces.
- Polymorphic collections.
- Safe object lifecycle.
- Interchangeable implementations.

### Expected deliverables

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
CLASS_HIERARCHY.md
RELATIONSHIP_MODEL.md
INTERFACE_SPECIFICATION.md
POLYMORPHISM_DESIGN.md
DISPATCH_ANALYSIS.md
UML_CLASS_DIAGRAM.md
ARCHITECTURE_DESIGN.md
DEPENDENCY_GRAPH.md
API_CONTRACTS.md
TEST_PLAN.md
CODE_REVIEW_REPORT.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected project artefacts, not automatically generated files.

## 41.3 Stage IV assessment

Technical assessment:

- Inheritance.
- Multiple inheritance.
- Interfaces and mixins.
- Composition and aggregation.
- Polymorphism.
- Dynamic dispatch.
- Method resolution.
- Abstraction.

Professional assessment:

- Requirements analysis.
- Domain modelling.
- API design.
- Component implementation.
- Testing.
- Debugging.
- GitHub collaboration.
- Code review.
- Documentation.
- Project delivery.

## 41.4 Stage IV completion status

| Component | Status |
|---|---|
| Stage IV roadmap | Defined |
| Module 19 documentation | Requested; prior response not retained in current record |
| Module 20 documentation | Complete |
| Module 21 documentation | Complete |
| Module 22 documentation | Complete |
| Module 23 documentation | Complete |
| Module 24 documentation | Complete |
| Stage IV project design | Defined |
| Practical implementations | Pending |
| Technical assessments | Pending |
| Professional assessments | Pending |
| Final project delivery | Pending |
| Mastery evidence | Pending |

**Important:** Documentation completion is not equivalent to practical mastery. Modules 19–24 still need implementation, testing, assessments and engineering evidence.

---

# 🔗 42. What's Next? — Stage V Preview

Now we move from understanding how object-oriented systems are designed to understanding how different programming languages implement their own object models.

Welcome to:

# 🌍 Stage V — Multi-Language Engineering

**Modules 25–30**

| Module | Title | Main Focus |
|---|---|---|
| 25 | OOP in C++ — Object Model and Modern C++ | C++ object model and modern C++ |
| 26 | OOP in Java — JVM, Interfaces and Enterprise Classes | JVM and Java object model |
| 27 | OOP in Python — Dynamic Objects, MRO and Protocols | Python runtime and dynamic object model |
| 28 | OOP in C# — .NET Object Model and Interfaces | CLR and .NET object model |
| 29 | OOP in JavaScript and TypeScript — Prototypes and Structural Typing | JavaScript prototypes and TypeScript |
| 30 | OOP in Kotlin, Swift, Go and Rust — Comparative Object Models | Alternative object and type systems |

### Why Stage V matters

We have learned common OOP concepts.

But different languages implement them differently.

For example:

- C++ provides deterministic object lifetime and manual resource-management mechanisms.
- Java uses the JVM and garbage collection.
- Python provides dynamic objects and runtime method lookup.
- Go uses composition and interfaces.
- Rust uses ownership and traits.
- Swift combines protocols, value types and reference types.

The goal is not to force every language into one OOP model.

The goal is to understand each language accurately and use it idiomatically.

---

# 🎓 43. Final Mental Model

Let's finish with the most important idea.

```text
                 SOFTWARE USER
                       |
                       ▼
                 PUBLIC INTERFACE
                       |
                       ▼
                  ABSTRACTION
                       |
                       ▼
               COMMON CONTRACT
                       |
           +-----------+-----------+
           |           |           |
           ▼           ▼           ▼
       IMPLEMENTATION IMPLEMENTATION IMPLEMENTATION
           A           B           C
           |           |           |
           ▼           ▼           ▼
        INTERNAL    INTERNAL    INTERNAL
         LOGIC       LOGIC       LOGIC
```

Remember these ten principles:

1. **Abstraction exposes essential functionality while hiding unnecessary implementation details.** 🎭
2. **Encapsulation organises data and behaviour into controlled units.** 🔐
3. **Abstract classes define shared abstractions and can provide common implementation.** 🧩
4. **Interfaces define contracts that implementations must satisfy.** 📜
5. **Programming to an interface reduces unnecessary dependency on concrete implementations.** 🔌
6. **Dependency inversion separates high-level policy from low-level implementation details.** 🧠
7. **Dependency injection supplies dependencies from outside a component.** 💉
8. **Interface segregation encourages focused contracts.** ✂️
9. **Behavioural compatibility matters just as much as matching method signatures.** ⚖️
10. **Good abstractions make software easier to extend, test and maintain.** 🚀

> **A well-designed abstraction allows the implementation to change without forcing every part of the system to change with it.** 💡

---

# 📊 44. Module Status

| Component | Status |
|---|---|
| Module architecture | Defined |
| Abstraction fundamentals | Documented |
| Abstraction vs encapsulation | Documented |
| Implementation hiding | Documented |
| Abstract classes | Documented |
| Pure virtual functions | Documented |
| Interfaces | Documented |
| Multi-language abstraction | Documented |
| Abstract class vs interface comparison | Documented |
| Programming to interfaces | Documented |
| Dependency inversion | Documented |
| Dependency injection | Documented |
| Interface segregation | Documented |
| Behavioural contracts | Documented |
| Stable API design | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Assessment completion | Pending |
| Mastery evidence | Pending |

**Module 24 documentation: COMPLETE.** 📘

**Stage IV documentation: COMPLETE, subject to recovering and verifying the Module 19 document.** 🏆

**Practical engineering mastery: PENDING.** 🛠️

**Next: Stage V — Multi-Language Engineering.** 🌍
