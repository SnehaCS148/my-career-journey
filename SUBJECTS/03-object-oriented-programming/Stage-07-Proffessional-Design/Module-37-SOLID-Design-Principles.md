# Module 37 — SOLID Design Principles 🧱

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VII:** Professional Design 🏛️  
> **Module:** 37 of 48 📚  
> **Technical Track:** SOLID principles, object-oriented design, abstraction and maintainability. ⚙️  
> **Professional Track:** Design reviews, refactoring, testing and engineering decision-making. 🤝  
> **Training Level:** L2 → L3 🚀

---

# 0. Before We Begin — A Message from Your Future Engineering Self 🧠

Imagine that tomorrow you join a software development team. 👨‍💻

Your manager gives you a task:

> "Add another payment method to our university management application." 💳

You open the codebase.

You discover that:

- Payment calculations are mixed with database operations. 😵
- Email notifications are inside the payment class. 📧
- Adding a new payment provider requires modifying several unrelated classes. 💥
- The payment class has 1,500 lines. 🫠
- Nobody knows which changes might break existing functionality. 🤯

You ask your senior developer:

"Why is this code so complicated?" 😭

They reply:

"Because we built it to work, but we never designed it to change." 🥲

That is exactly the problem SOLID helps us address.

## 0.1 What is SOLID? 🧱

SOLID is a collection of five important object-oriented software design principles.

| Letter | Principle | Main Idea |
|---|---|---|
| S | Single Responsibility Principle | A module should have one well-defined responsibility. |
| O | Open/Closed Principle | Software should be extensible without unnecessary modification of stable code. |
| L | Liskov Substitution Principle | A subtype should be usable wherever its base type is expected without breaking correctness. |
| I | Interface Segregation Principle | Clients should not depend on methods they do not need. |
| D | Dependency Inversion Principle | High-level policy should not depend directly on low-level implementation details. |

Together:

```text
                 SOLID DESIGN PRINCIPLES
                           |
          +----------------+----------------+
          |                |                |
          v                v                v
     RESPONSIBILITY    EXTENSIBILITY    SUBSTITUTION
          |                |                |
          S                O                L
          |                |                |
          +----------------+----------------+
                           |
                +----------+----------+
                |                     |
                v                     v
          INTERFACES              DEPENDENCIES
                I                     D
                |                     |
                +----------+----------+
                           |
                           v
                 MAINTAINABLE SOFTWARE
```

## 0.2 Why is SOLID important? 🤔

Without good design, software becomes increasingly difficult to modify.

Consider two situations.

**Situation A — Poorly designed software:**

```text
Add Payment Provider
        |
        v
Modify Payment Class
        |
        v
Modify Database Class
        |
        v
Modify Notification Class
        |
        v
Modify User Class
        |
        v
Break Existing Tests
        |
        v
Fix Unexpected Bugs
        |
        v
Repeat Until Everyone Is Tired 😭
```

**Situation B — Well-designed software:**

```text
Add Payment Provider
        |
        v
Implement Payment Contract
        |
        v
Register New Provider
        |
        v
Run Tests
        |
        v
Deliver Feature 🚀
```

The second design is not automatically better in every possible situation, but it demonstrates a major engineering goal: reducing unnecessary change propagation.

## 0.3 What SOLID does NOT mean 🚨

SOLID does not mean:

- Every class must contain exactly one method.
- Every class must have an interface.
- Every application needs 50 design patterns.
- Inheritance is always better than composition.
- All dependencies must use a framework.
- More abstraction automatically means better architecture.
- Every principle must be applied mechanically.

**SOLID is a set of design guidelines, not five compulsory syntax rules.** 🧠

Our objective is to understand the problems these principles address and decide when their application is justified.

---

# 1. Prerequisites and Knowledge Connections 📚

Before studying SOLID, make sure you understand these concepts.

| Concept | Meaning |
|---|---|
| Class | A definition describing objects. |
| Object | An instance created from a class. |
| Method | An operation associated with an object or class. |
| Encapsulation | Controlling access to internal state and behaviour. |
| Abstraction | Exposing essential behaviour while hiding implementation details. |
| Inheritance | Deriving a type from another type. |
| Polymorphism | Using a common abstraction with different implementations. |
| Interface | A contract describing available operations or capabilities. |
| Dependency | A relationship where one component relies on another. |
| Composition | Constructing a component using other objects. |
| Unit Testing | Testing a small, isolated unit of behaviour. |

### Knowledge connection map 🧩

```text
CLASSES AND OBJECTS
        |
        v
ENCAPSULATION
        |
        v
ABSTRACTION
        |
        v
INHERITANCE AND POLYMORPHISM
        |
        v
INTERFACES AND COMPOSITION
        |
        v
DEPENDENCY MANAGEMENT
        |
        v
SOLID DESIGN
```

If these foundations are weak, SOLID may initially feel like five complicated definitions.

Do not worry. We will build each principle from an everyday problem. 🍎

---

# 2. The Five Principles — An Everyday Analogy 🏫

Imagine a university.

It has:

- Students.
- Teachers.
- Accounts.
- Examinations.
- Libraries.
- Notifications.
- Administration.

Now imagine one employee is responsible for everything.

They register students, calculate fees, teach classes, manage books, conduct examinations and send emails.

What happens when that employee becomes unavailable? 😭

Everything stops.

The university needs responsibilities distributed across suitable departments.

Software needs the same discipline.

| University Organisation | Software Design |
|---|---|
| Separate departments | Separate responsibilities |
| Defined departmental rules | Interfaces and contracts |
| Replaceable service providers | Polymorphic implementations |
| Department cooperation | Controlled dependencies |
| New services without rebuilding everything | Extensible architecture |

The SOLID principles help us organise software like a well-managed institution. 🏛️

---

# PART I — SINGLE RESPONSIBILITY PRINCIPLE (SRP)

# 3. S — Single Responsibility Principle 🎯

## 3.1 The definition

The Single Responsibility Principle states:

> A module should have one reason to change.

This principle is commonly associated with Robert C. Martin.

Notice the important phrase:

**One reason to change.**

It does not mean that a class must perform only one tiny operation.

It means that the responsibilities inside a module should belong together and should respond to the same kind of change.

## 3.2 Understand it through an everyday example 🏠

Imagine a school teacher.

Their primary responsibility is teaching students.

But suppose the teacher is also responsible for:

- Repairing the school building.
- Managing the electricity supply.
- Preparing salary calculations.
- Maintaining the school database.
- Sending every parent's notification.

This arrangement creates unnecessary responsibility concentration.

A better arrangement separates responsibilities.

```text
                 SCHOOL
                   |
       +-----------+-----------+
       |           |           |
       v           v           v
    TEACHING    FINANCE    MAINTENANCE
       |           |           |
       v           v           v
    Teachers    Accounts    Technicians
```

Software should follow the same idea.

## 3.3 The bad software design 😵

Consider a class that manages students.

It performs:

1. Student registration.
2. Fee calculation.
3. Database storage.
4. Email notifications.
5. Report generation.

### Poor implementation — Python

```python
class StudentManager:

    def register_student(self, student):
        print("Registering student")

    def calculate_fees(self, student):
        return student["credits"] * 1000

    def save_to_database(self, student):
        print("Saving student to database")

    def send_email(self, student):
        print("Sending email")

    def generate_report(self, student):
        print("Generating student report")
```

At first glance, this code works.

But ask yourself:

- What happens when the database changes? 🤔
- What happens when the email provider changes? 🤔
- What happens when the fee calculation rules change? 🤔
- What happens when report formatting changes? 🤔

All these unrelated changes affect `StudentManager`.

That means the class has multiple independent reasons to change.

## 3.4 The improved design ✅

Separate the responsibilities.

```text
                STUDENT SYSTEM
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
     Student       FeeService   StudentRepository
     Manager           |           |
          |            v           v
          |        Calculate     Database
          |
          +--------------------------+
          |
          v
     NotificationService
          |
          v
        Email
```

### Improved Python implementation

```python
class Student:
    def __init__(self, name, credits):
        self.name = name
        self.credits = credits


class StudentRepository:

    def save(self, student):
        print(f"Saving {student.name} to database")


class FeeService:

    def calculate(self, student):
        return student.credits * 1000


class NotificationService:

    def send_registration_email(self, student):
        print(f"Welcome email sent to {student.name}")


class StudentRegistrationService:

    def __init__(self, repository, notification_service):
        self.repository = repository
        self.notification_service = notification_service

    def register(self, student):
        self.repository.save(student)
        self.notification_service.send_registration_email(student)
```

Now each component has a focused responsibility.

### Why is this better? 🧠

| Component | Responsibility | Reason to Change |
|---|---|---|
| Student | Student information and relevant state | Student domain changes |
| StudentRepository | Student persistence | Storage technology changes |
| FeeService | Fee calculation rules | Fee policy changes |
| NotificationService | Notifications | Communication requirements change |
| StudentRegistrationService | Registration workflow | Registration process changes |

The responsibilities are separated according to their reasons for change.

## 3.5 Important distinction — Responsibility does not mean one method ⚠️

Consider:

```python
class FileManager:

    def open_file(self):
        pass

    def read_file(self):
        pass

    def close_file(self):
        pass
```

These three methods can reasonably belong to one class because they collectively manage a file abstraction.

SRP does not require splitting them into three unrelated classes.

The important question is:

**Do these operations belong to one coherent responsibility?**

## 3.6 Cohesion and SRP 🔗

Cohesion measures how closely related the responsibilities within a module are.

High cohesion means that the module's functionality belongs together.

```text
LOW COHESION

+--------------------------+
|       StudentManager     |
|--------------------------|
| Register Student         |
| Calculate Fees           |
| Send Email               |
| Repair Database          |
| Generate Reports         |
| Manage Network           |
+--------------------------+


HIGH COHESION

+----------------+  +----------------+
| StudentManager |  |  FeeService    |
|----------------|  |----------------|
| Register       |  | Calculate      |
| Update         |  | Validate       |
+----------------+  +----------------+

+----------------+  +----------------+
| EmailService   |  | StudentReport  |
|----------------|  |----------------|
| Send           |  | Generate       |
| Format         |  | Export         |
+----------------+  +----------------+
```

High cohesion is generally desirable, but splitting everything into tiny classes can create unnecessary complexity.

## 3.7 SRP across programming languages 🌐

### C++20/23

```cpp
#include <string>

struct Student {
    std::string name;
    int credits;
};

class FeeService {
public:
    int calculate(const Student& student) const {
        return student.credits * 1000;
    }
};

class StudentRepository {
public:
    void save(const Student& student) {
        // Persist student.
    }
};
```

### Java

```java
class Student {
    private final String name;
    private final int credits;

    Student(String name, int credits) {
        this.name = name;
        this.credits = credits;
    }

    public int getCredits() {
        return credits;
    }
}

class FeeService {
    public int calculate(Student student) {
        return student.getCredits() * 1000;
    }
}
```

### C#

```csharp
public class FeeService
{
    public decimal Calculate(int credits)
    {
        return credits * 1000m;
    }
}
```

### TypeScript

```typescript
interface Student {
    name: string;
    credits: number;
}

class FeeService {
    calculate(student: Student): number {
        return student.credits * 1000;
    }
}
```

### Go

```go
package university

type Student struct {
    Name    string
    Credits int
}

type FeeService struct{}

func (FeeService) Calculate(s Student) int {
    return s.Credits * 1000
}
```

### Rust

```rust
struct Student {
    name: String,
    credits: u32,
}

struct FeeService;

impl FeeService {
    fn calculate(&self, student: &Student) -> u32 {
        student.credits * 1000
    }
}
```

The syntax differs, but the design idea remains the same.

## 3.8 When should you apply SRP? 🎯

Look for these warning signs:

- A class has unrelated methods.
- One change repeatedly affects unrelated functionality.
- Different teams need to modify the same class for unrelated reasons.
- Testing one responsibility requires setting up several unrelated systems.
- A class has too many unrelated dependencies.

These are warning signs, not automatic proof of a violation.

## 3.9 Common mistakes ❌

| Mistake | Correction |
|---|---|
| One class must have one method | One class should have one coherent responsibility |
| Every method needs a separate class | Related methods can belong together |
| Smaller classes are always better | Avoid excessive fragmentation |
| SRP only concerns classes | It applies to modules and components too |
| A large class automatically violates SRP | Examine its actual responsibilities and reasons to change |

### SRP memory trick 🍎

**S = Separate unrelated reasons to change.**

If a class is doing the work of five different departments, it probably needs a design review. 😄

---

# PART II — OPEN/CLOSED PRINCIPLE (OCP)

# 4. O — Open/Closed Principle 🚪

## 4.1 The definition

The Open/Closed Principle states:

> Software entities should be open for extension but closed for modification.

This means we should design stable components so that new behaviour can often be added through extensions instead of repeatedly changing existing, tested code.

Let's understand every word.

- **Open for extension:** New functionality can be introduced.
- **Closed for modification:** Existing stable implementation should not need unnecessary changes.

It does not mean that source code can never be modified.

Bugs, changed requirements and security fixes may absolutely require modification.

OCP aims to reduce unnecessary changes to stable code when introducing new variations.

## 4.2 Everyday example — Electrical sockets 🔌

Imagine a power socket.

You can connect:

- A mobile charger.
- A laptop adapter.
- A television.
- A lamp.

The electrical system does not need to be redesigned every time you purchase a new device.

The socket provides an expected connection contract.

```text
              ELECTRICAL SOCKET
                      |
              STANDARD CONNECTION
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    CHARGER        LAPTOP          LAMP
```

This is the basic intuition behind extensibility.

Software can use stable interfaces and abstractions to allow new implementations.

## 4.3 The bad design — Conditional explosion 😵

Imagine a payment application.

```python
class PaymentProcessor:

    def pay(self, payment_type, amount):

        if payment_type == "UPI":
            print("Processing UPI payment")

        elif payment_type == "CARD":
            print("Processing card payment")

        elif payment_type == "CASH":
            print("Processing cash payment")
```

Now a new provider arrives.

You must modify the existing method.

```python
elif payment_type == "CRYPTO":
    print("Processing crypto payment")
```

Another provider arrives.

Modify it again.

The class increasingly depends on every new payment type.

This creates a growing conditional structure.

## 4.4 The improved design — Polymorphic extension 🧩

Instead of writing every payment method inside one class, define a common contract.

```text
                 PAYMENT CONTRACT
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       UPIProvider   CardProvider   CashProvider
```

### Python implementation

```python
from abc import ABC, abstractmethod


class PaymentProvider(ABC):

    @abstractmethod
    def pay(self, amount):
        pass


class UPIPayment(PaymentProvider):

    def pay(self, amount):
        print(f"UPI payment: {amount}")


class CardPayment(PaymentProvider):

    def pay(self, amount):
        print(f"Card payment: {amount}")


class CashPayment(PaymentProvider):

    def pay(self, amount):
        print(f"Cash payment: {amount}")


class PaymentProcessor:

    def __init__(self, provider):
        self.provider = provider

    def process(self, amount):
        self.provider.pay(amount)
```

Usage:

```python
provider = UPIPayment()

processor = PaymentProcessor(provider)

processor.process(500)
```

To introduce another provider:

```python
class CryptoPayment(PaymentProvider):

    def pay(self, amount):
        print(f"Crypto payment: {amount}")
```

The existing `PaymentProcessor` does not need to know the internal details of the new provider.

That is the key benefit.

## 4.5 Visualise the difference 🧠

### Without OCP

```text
New Provider
     |
     v
Modify PaymentProcessor
     |
     v
Modify Existing Conditions
     |
     v
Retest Existing Behaviour
     |
     v
Potential Regression
```

### With OCP

```text
New Provider
     |
     v
Implement PaymentProvider
     |
     v
Register Provider
     |
     v
Existing Processor Uses Contract
     |
     v
Test New Behaviour
```

## 4.6 C++ implementation

```cpp
#include <iostream>
#include <memory>

class PaymentProvider {
public:
    virtual void pay(int amount) = 0;
    virtual ~PaymentProvider() = default;
};

class UPIPayment : public PaymentProvider {
public:
    void pay(int amount) override {
        std::cout << "UPI: " << amount << '\n';
    }
};

class CardPayment : public PaymentProvider {
public:
    void pay(int amount) override {
        std::cout << "Card: " << amount << '\n';
    }
};

class PaymentProcessor {
private:
    PaymentProvider& provider;

public:
    explicit PaymentProcessor(PaymentProvider& p)
        : provider(p) {}

    void process(int amount) {
        provider.pay(amount);
    }
};
```

A new provider can implement `PaymentProvider`.

Notice that the processor depends on the abstraction rather than a specific provider.

## 4.7 Java implementation

```java
interface PaymentProvider {
    void pay(int amount);
}

class UPIPayment implements PaymentProvider {

    public void pay(int amount) {
        System.out.println("UPI: " + amount);
    }
}

class CardPayment implements PaymentProvider {

    public void pay(int amount) {
        System.out.println("Card: " + amount);
    }
}

class PaymentProcessor {

    private final PaymentProvider provider;

    PaymentProcessor(PaymentProvider provider) {
        this.provider = provider;
    }

    void process(int amount) {
        provider.pay(amount);
    }
}
```

## 4.8 TypeScript implementation

```typescript
interface PaymentProvider {
    pay(amount: number): void;
}

class UPIPayment implements PaymentProvider {
    pay(amount: number): void {
        console.log(`UPI: ${amount}`);
    }
}

class CardPayment implements PaymentProvider {
    pay(amount: number): void {
        console.log(`Card: ${amount}`);
    }
}

class PaymentProcessor {
    constructor(private provider: PaymentProvider) {}

    process(amount: number): void {
        this.provider.pay(amount);
    }
}
```

## 4.9 Important concept — Abstraction enables extension 🔑

OCP is commonly supported through:

- Interfaces.
- Abstract classes.
- Polymorphism.
- Composition.
- Strategy pattern.
- Plugin architecture.
- Function objects and callbacks.
- Dependency injection.

However, abstraction should be introduced where there is a meaningful variation or extension requirement.

Creating an interface for every class without a reason is not good OCP.

## 4.10 OCP and the Strategy Pattern 🎭

The Strategy Pattern allows an object to use interchangeable algorithms or behaviours.

For example:

```text
                PAYMENT PROCESSOR
                        |
                  PAYMENT STRATEGY
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
        UPI           CARD          CASH
```

This is a natural implementation of OCP when payment behaviour is expected to vary.

The full Strategy Pattern belongs to Module 40.

## 4.11 When should you apply OCP? 🎯

Apply it when:

- New implementations are expected.
- A stable component repeatedly changes for every new variation.
- Several algorithms share a common contract.
- External providers must be replaceable.
- A plugin architecture is required.
- Existing code is sufficiently stable to justify an extension point.

## 4.12 Common mistakes ❌

| Mistake | Correction |
|---|---|
| Never modify existing code | Modify it when requirements or defects justify changes |
| Create an interface for every class | Introduce abstractions around meaningful variation |
| Use inheritance everywhere | Composition and delegation can be better |
| Add abstractions for imaginary future requirements | Design around reasonable, evidenced change |
| OCP guarantees zero regression | Automated tests and validation are still necessary |

### OCP memory trick 🍎

**O = Add new behaviour without repeatedly rewriting stable behaviour.**

Think of a socket that accepts new compatible devices. 🔌

---

# PART III — LISKOV SUBSTITUTION PRINCIPLE (LSP)

# 5. L — Liskov Substitution Principle 🔄

This is one of the most important and misunderstood SOLID principles.

Do not rush this section.

## 5.1 The definition

The Liskov Substitution Principle is named after Barbara Liskov.

Its central idea is:

> Objects of a subtype should be usable wherever objects of their base type are expected, without changing the correctness of the program.

In simpler words:

**If B is a subtype of A, replacing A with B should not unexpectedly break the program's expected behaviour.**

This is about behavioural correctness, not just inheritance syntax.

## 5.2 Understand through a real-world example 🏫

Imagine a university has a base concept called `Employee`.

Every employee can:

- Have an employee ID.
- Have a name.
- Be listed in employee records.

Different employee types include:

- Teacher.
- Accountant.
- Librarian.
- Administrator.

If the system expects an `Employee`, it should be able to work with all valid employee subtypes according to the Employee contract.

```text
                 EMPLOYEE
                     |
        +------------+------------+
        |            |            |
        v            v            v
      Teacher    Accountant   Librarian
```

Now imagine a subtype violates an operation that the base contract promises.

That is a possible LSP violation.

## 5.3 The classic Rectangle and Square problem 📐

This example helps explain behavioural substitutability.

A rectangle normally has independent width and height.

```text
RECTANGLE

       Width = 8
    +-------------+
    |             |
    |             | Height = 4
    |             |
    +-------------+
```

Its area is:

\[
Area = Width \times Height
\]

Suppose we implement:

```python
class Rectangle:

    def __init__(self, width, height):
        self.width = width
        self.height = height

    def set_width(self, width):
        self.width = width

    def set_height(self, height):
        self.height = height

    def area(self):
        return self.width * self.height
```

A square has equal width and height.

Mathematically:

\[
Width = Height
\]

A naive implementation might inherit from Rectangle.

```python
class Square(Rectangle):

    def __init__(self, side):
        super().__init__(side, side)

    def set_width(self, width):
        self.width = width
        self.height = width

    def set_height(self, height):
        self.width = height
        self.height = height
```

At first glance, this looks reasonable.

After all, a square is mathematically a rectangle.

But software behaviour matters.

## 5.4 The hidden problem 😵

Consider:

```python
def resize_rectangle(rectangle):
    rectangle.set_width(10)
    rectangle.set_height(5)

    assert rectangle.area() == 50
```

For a normal rectangle:

```python
rectangle = Rectangle(2, 3)

resize_rectangle(rectangle)
```

The expected result is:

\[
Area = 10 \times 5 = 50
\]

But if we substitute a square:

```python
square = Square(4)

resize_rectangle(square)
```

The operations produce:

```text
set_width(10)
      |
      v
Width = 10
Height = 10

set_height(5)
      |
      v
Width = 5
Height = 5

Area = 25
```

The assertion fails.

The Square object does not behave according to the expectations of code written for Rectangle.

That is the problem.

## 5.5 Important mathematical clarification ⚠️

The issue is not that a square cannot be considered a rectangle mathematically.

The issue is that this particular mutable Rectangle API promises independent width and height modification.

The Square implementation cannot preserve that behavioural contract.

**An inheritance relationship that is valid in mathematics is not automatically valid in software design.**

## 5.6 A better design — Common abstraction 🧩

Instead of forcing inheritance, both shapes can implement a common shape abstraction.

```text
                  SHAPE
                    |
          +---------+---------+
          |                   |
          v                   v
       RECTANGLE            SQUARE
          |                   |
          v                   v
    Independent sides     Equal sides
```

### Python implementation

```python
from abc import ABC, abstractmethod


class Shape(ABC):

    @abstractmethod
    def area(self):
        pass


class Rectangle(Shape):

    def __init__(self, width, height):
        self.width = width
        self.height = height

    def area(self):
        return self.width * self.height


class Square(Shape):

    def __init__(self, side):
        self.side = side

    def area(self):
        return self.side * self.side
```

Now a function can safely depend on the shared behaviour.

```python
def print_area(shape):
    print(shape.area())
```

Both objects can be used because both honour the `Shape` contract.

## 5.7 Preconditions and postconditions 🧠

LSP becomes easier to understand through contracts.

### Preconditions

Conditions that must be true before an operation executes.

### Postconditions

Conditions that must be true after an operation completes successfully.

### Invariants

Conditions that must remain true throughout the valid lifecycle of an object, particularly at externally observable operation boundaries.

A valid subtype must respect the behavioural contract of its base abstraction.

A useful design rule is:

- Do not strengthen preconditions unexpectedly.
- Do not weaken postconditions.
- Preserve required invariants.
- Preserve documented failure behaviour.
- Preserve meaningful behavioural guarantees.

For example:

```text
BASE CONTRACT

Input: Positive amount
Operation: Deposit
Postcondition: Account balance increases by amount


SUBTYPE CONTRACT

Input: Positive amount
Operation: Deposit
Postcondition: Account balance increases by amount
```

The subtype must not unexpectedly reject valid inputs or fail to satisfy the promised result.

## 5.8 Formal intuition 📐

Suppose:

\[
B <: A
\]

This means B is a subtype of A.

For a function:

\[
f(A)
\]

we should be able to provide an object of type B without violating the function's expected correctness.

In a behavioural-contract interpretation:

- Preconditions of the subtype should be no stronger than those of the base.
- Postconditions of the subtype should be at least as strong as those of the base.
- Required invariants must be preserved.

These are useful design constraints for reasoning about substitutability.

## 5.9 LSP across languages 🌐

### C++

```cpp
#include <memory>
#include <vector>

class Shape {
public:
    virtual double area() const = 0;
    virtual ~Shape() = default;
};

class Circle : public Shape {
private:
    double radius;

public:
    explicit Circle(double r) : radius(r) {}

    double area() const override {
        return 3.14159 * radius * radius;
    }
};

class Rectangle : public Shape {
private:
    double width;
    double height;

public:
    Rectangle(double w, double h)
        : width(w), height(h) {}

    double area() const override {
        return width * height;
    }
};
```

Both implementations satisfy the `Shape` contract.

### Java

```java
interface Shape {
    double area();
}

class Circle implements Shape {

    private final double radius;

    Circle(double radius) {
        this.radius = radius;
    }

    public double area() {
        return Math.PI * radius * radius;
    }
}
```

### TypeScript

```typescript
interface Shape {
    area(): number;
}

class Circle implements Shape {

    constructor(private radius: number) {}

    area(): number {
        return Math.PI * this.radius ** 2;
    }
}
```

### Go

```go
type Shape interface {
    Area() float64
}

type Circle struct {
    Radius float64
}

func (c Circle) Area() float64 {
    return 3.14159 * c.Radius * c.Radius
}
```

Go uses implicit interface satisfaction rather than conventional class inheritance.

The same behavioural contract can still be expressed.

### Rust

```rust
trait Shape {
    fn area(&self) -> f64;
}

struct Circle {
    radius: f64,
}

impl Shape for Circle {
    fn area(&self) -> f64 {
        std::f64::consts::PI * self.radius * self.radius
    }
}
```

Rust uses traits rather than conventional class inheritance.

## 5.10 LSP and error handling 🚨

Suppose a base interface promises:

```text
read() -> Data
```

But one subtype unexpectedly throws an exception for every valid request.

Even if the method signature matches, the subtype may violate the expected behaviour.

Similarly, a subtype should not silently change:

- Return-value meaning.
- Units.
- Side effects.
- Ordering guarantees.
- Error semantics.
- Security guarantees.
- Resource ownership expectations.

A matching method signature is not enough.

**Substitutability is about behaviour, not merely syntax.**

## 5.11 When should you apply LSP? 🎯

Use LSP reasoning when:

- Designing inheritance hierarchies.
- Implementing interfaces.
- Creating plugin systems.
- Building polymorphic collections.
- Replacing service providers.
- Extending frameworks.
- Designing reusable APIs.

Ask:

1. Does the subtype honour the base contract?
2. Does it preserve required behaviour?
3. Does it introduce surprising restrictions?
4. Does it change the meaning of operations?
5. Can existing clients use it safely?

## 5.12 Common mistakes ❌

| Mistake | Correction |
|---|---|
| Matching method names is sufficient | Behavioural contracts matter |
| Every IS-A relationship justifies inheritance | Check substitutability |
| Mathematical subtype always means software subtype | Software behaviour and API contracts matter |
| Throwing different errors is always acceptable | Preserve documented failure expectations |
| LSP only concerns abstract classes | It applies to interfaces, APIs and polymorphic contracts too |

### LSP memory trick 🍎

**L = A replacement must behave as promised.**

If a replacement breaks the expectations of the original abstraction, inspect the design. 🔄

---

# PART IV — INTERFACE SEGREGATION PRINCIPLE (ISP)

# 6. I — Interface Segregation Principle 🧩

## 6.1 The definition

The Interface Segregation Principle states:

> Clients should not be forced to depend on interfaces they do not use.

In simpler words:

**Do not make a component implement or depend on a huge contract containing unrelated operations.**

Instead, create smaller, focused interfaces.

## 6.2 Everyday analogy — A television remote 📺

Imagine a simple television remote.

It needs:

- Power.
- Volume.
- Channel selection.

Now imagine the manufacturer adds 150 buttons for unrelated functions:

- Aircraft controls.
- Industrial machine controls.
- Banking operations.
- Medical equipment.
- Weather station controls.

The remote becomes unnecessarily complicated.

Software interfaces can suffer from the same problem.

## 6.3 The bad design 😵

Imagine a university system with a huge interface.

```python
class UniversityEmployee:

    def teach(self):
        pass

    def calculate_salary(self):
        pass

    def manage_library(self):
        pass

    def maintain_network(self):
        pass

    def conduct_examination(self):
        pass
```

Now a teacher must implement network maintenance and library management even if those operations do not belong to their role.

This creates unnecessary dependencies.

## 6.4 The improved design ✅

Split the large interface into focused contracts.

```text
               UNIVERSITY CAPABILITIES
                         |
        +----------------+----------------+
        |                |                |
        v                v                v
     TEACHING          FINANCE          LIBRARY
     INTERFACE         INTERFACE        INTERFACE
        |                |                |
        v                v                v
      Teacher         Accountant       Librarian
```

### Python implementation

```python
from abc import ABC, abstractmethod


class Teaching(ABC):

    @abstractmethod
    def teach(self):
        pass


class SalaryManagement(ABC):

    @abstractmethod
    def calculate_salary(self):
        pass


class LibraryManagement(ABC):

    @abstractmethod
    def manage_library(self):
        pass


class Teacher(Teaching):

    def teach(self):
        print("Teaching students")


class Accountant(SalaryManagement):

    def calculate_salary(self):
        print("Calculating salary")


class Librarian(LibraryManagement):

    def manage_library(self):
        print("Managing books")
```

Each role implements only the capabilities it requires.

## 6.5 Visual comparison 🧠

### Without ISP

```text
           HUGE INTERFACE
        +--------------------+
        | teach()            |
        | calculateSalary()  |
        | manageLibrary()    |
        | maintainNetwork()  |
        | conductExam()      |
        +--------------------+
             /       \
            /         \
           v           v
       TEACHER      LIBRARIAN

Teacher forced to implement unrelated methods.
```

### With ISP

```text
       +----------------+  +----------------+
       | Teaching       |  | Library        |
       | Interface      |  | Interface      |
       +----------------+  +----------------+
               |                   |
               v                   v
           TEACHER              LIBRARIAN
```

## 6.6 C++ implementation

C++ uses abstract classes and pure virtual functions to express interface-like contracts.

```cpp
#include <iostream>

class Printable {
public:
    virtual void print() const = 0;
    virtual ~Printable() = default;
};

class Scannable {
public:
    virtual void scan() = 0;
    virtual ~Scannable() = default;
};

class BasicPrinter : public Printable {
public:
    void print() const override {
        std::cout << "Printing...\n";
    }
};

class MultiFunctionPrinter : public Printable,
                             public Scannable {
public:
    void print() const override {
        std::cout << "Printing...\n";
    }

    void scan() override {
        std::cout << "Scanning...\n";
    }
};
```

The basic printer does not need to implement scanning.

## 6.7 Java implementation

```java
interface Printable {
    void print();
}

interface Scannable {
    void scan();
}

class BasicPrinter implements Printable {

    public void print() {
        System.out.println("Printing...");
    }
}

class MultiFunctionPrinter
        implements Printable, Scannable {

    public void print() {
        System.out.println("Printing...");
    }

    public void scan() {
        System.out.println("Scanning...");
    }
}
```

## 6.8 Go implementation

Go interfaces are often intentionally small.

```go
type Reader interface {
    Read(data []byte) (int, error)
}

type Writer interface {
    Write(data []byte) (int, error)
}
```

A component that only reads data does not need to implement writing.

This is a particularly useful example of small, capability-focused interfaces.

## 6.9 TypeScript implementation

```typescript
interface Printable {
    print(): void;
}

interface Scannable {
    scan(): void;
}

class BasicPrinter implements Printable {
    print(): void {
        console.log("Printing...");
    }
}

class MultiFunctionPrinter
    implements Printable, Scannable {

    print(): void {
        console.log("Printing...");
    }

    scan(): void {
        console.log("Scanning...");
    }
}
```

## 6.10 ISP and interface design 🎯

A good interface should communicate a meaningful capability.

Examples:

| Interface | Capability |
|---|---|
| Readable | Read data |
| Writable | Write data |
| Serializable | Convert to a representation |
| Closable | Release or close a resource |
| Authenticatable | Perform authentication |
| Searchable | Search information |
| Notifiable | Deliver notifications |

Avoid creating excessively tiny interfaces without meaningful boundaries.

For example, separating `getName()` and `getAge()` into unrelated interfaces may not improve a coherent Person abstraction.

## 6.11 ISP and client dependency 🧠

Suppose a reporting module only needs to read student information.

It should not depend on a large interface containing:

- Student creation.
- Student deletion.
- Fee modification.
- Password reset.
- Administrative permissions.

A smaller read-oriented contract reduces what the reporting module can accidentally depend on.

This can improve maintainability and security boundaries.

## 6.12 ISP versus SRP ⚖️

These principles are related, but they are not identical.

| SRP | ISP |
|---|---|
| Focuses on module responsibility | Focuses on client-facing interfaces |
| Asks why a module changes | Asks which operations a client needs |
| Encourages coherent responsibilities | Encourages focused contracts |
| Concerns module organisation | Concerns dependency through interfaces |

### ISP memory trick 🍎

**I = Interfaces should not force unnecessary operations.**

Give each client the tools it needs, not the entire toolbox. 🧰

---

# PART V — DEPENDENCY INVERSION PRINCIPLE (DIP)

# 7. D — Dependency Inversion Principle 🔌

This principle connects the entire SOLID family.

It is especially important for building modular software.

## 7.1 First understand a dependency 🤔

A dependency exists when one component relies on another component.

For example:

```python
class Engine:

    def start(self):
        print("Engine started")


class Car:

    def __init__(self):
        self.engine = Engine()

    def start(self):
        self.engine.start()
```

The Car depends directly on the concrete Engine implementation.

```text
       CAR
        |
        v
     ENGINE
```

This is not automatically bad.

If a car always requires that exact Engine implementation and no variation or testing problem exists, direct construction may be perfectly reasonable.

However, problems appear when the dependency must be replaceable or independently tested.

## 7.2 The definition

The Dependency Inversion Principle states:

> High-level modules should not depend on low-level modules. Both should depend on abstractions.

It also states:

> Abstractions should not depend on details. Details should depend on abstractions.

Let's decode this.

### High-level module

Contains important application policies or business workflows.

Example:

- Payment processing.
- Student registration.
- Order management.
- Authentication workflow.

### Low-level module

Contains implementation details.

Example:

- Database drivers.
- Email providers.
- File systems.
- External APIs.
- Payment gateways.

### Abstraction

A stable contract that describes what a component requires.

Example:

- `PaymentProvider`.
- `StudentRepository`.
- `NotificationSender`.

## 7.3 The real problem — Dependency direction 😵

Imagine the business logic directly depends on a specific database.

```text
       HIGH-LEVEL BUSINESS LOGIC
                    |
                    v
             MYSQL DATABASE
```

Now you want to switch to PostgreSQL.

You may need to modify business logic that should not care about the database implementation.

This creates unnecessary coupling.

## 7.4 The improved architecture — Inverted dependency 🔄

Introduce an abstraction.

```text
       HIGH-LEVEL BUSINESS LOGIC
                    |
                    v
             REPOSITORY CONTRACT
                    ^
                    |
          +---------+---------+
          |                   |
          v                   v
     MYSQL REPOSITORY    POSTGRES REPOSITORY
```

The business logic depends on the repository contract.

The concrete repositories implement that contract.

This changes the dependency direction.

## 7.5 Python implementation

```python
from abc import ABC, abstractmethod


class StudentRepository(ABC):

    @abstractmethod
    def save(self, student):
        pass


class MySQLStudentRepository(StudentRepository):

    def save(self, student):
        print("Saving student in MySQL")


class PostgreSQLStudentRepository(StudentRepository):

    def save(self, student):
        print("Saving student in PostgreSQL")


class StudentRegistrationService:

    def __init__(self, repository):
        self.repository = repository

    def register(self, student):
        self.repository.save(student)
```

Usage:

```python
repository = MySQLStudentRepository()

service = StudentRegistrationService(repository)

service.register({"name": "Aman"})
```

Now the service can use another repository implementation without changing its business workflow.

The example uses an abstract base class for an explicit contract, although Python also supports structural typing through `Protocol`.

## 7.6 C++ implementation

```cpp
#include <iostream>
#include <memory>
#include <string>

class StudentRepository {
public:
    virtual void save(const std::string& name) = 0;
    virtual ~StudentRepository() = default;
};

class MySQLRepository : public StudentRepository {
public:
    void save(const std::string& name) override {
        std::cout << "Saving " << name << " in MySQL\n";
    }
};

class StudentRegistrationService {
private:
    std::unique_ptr<StudentRepository> repository;

public:
    explicit StudentRegistrationService(
        std::unique_ptr<StudentRepository> repo
    ) : repository(std::move(repo)) {}

    void registerStudent(const std::string& name) {
        repository->save(name);
    }
};
```

The service owns its repository implementation through an abstract interface.

This example also demonstrates constructor injection and exclusive ownership through `std::unique_ptr`.

## 7.7 Java implementation

```java
interface StudentRepository {
    void save(String name);
}

class MySQLRepository implements StudentRepository {

    public void save(String name) {
        System.out.println("Saving " + name + " in MySQL");
    }
}

class StudentRegistrationService {

    private final StudentRepository repository;

    StudentRegistrationService(StudentRepository repository) {
        this.repository = repository;
    }

    void register(String name) {
        repository.save(name);
    }
}
```

## 7.8 C# implementation

```csharp
public interface IStudentRepository
{
    void Save(string name);
}

public class MySqlStudentRepository : IStudentRepository
{
    public void Save(string name)
    {
        Console.WriteLine($"Saving {name} in MySQL");
    }
}

public class StudentRegistrationService
{
    private readonly IStudentRepository repository;

    public StudentRegistrationService(
        IStudentRepository repository)
    {
        this.repository = repository;
    }

    public void Register(string name)
    {
        repository.Save(name);
    }
}
```

## 7.9 Go implementation

```go
package university

type StudentRepository interface {
    Save(name string) error
}

type StudentRegistrationService struct {
    repository StudentRepository
}

func NewStudentRegistrationService(
    repository StudentRepository,
) *StudentRegistrationService {
    return &StudentRegistrationService{
        repository: repository,
    }
}

func (s *StudentRegistrationService) Register(
    name string,
) error {
    return s.repository.Save(name)
}
```

The Go interface is satisfied implicitly.

## 7.10 Rust implementation

```rust
trait StudentRepository {
    fn save(&self, name: &str);
}

struct StudentRegistrationService<R: StudentRepository> {
    repository: R,
}

impl<R: StudentRepository> StudentRegistrationService<R> {
    fn new(repository: R) -> Self {
        Self { repository }
    }

    fn register(&self, name: &str) {
        self.repository.save(name);
    }
}
```

Rust can use generics and trait bounds for static dispatch.

A trait object such as `Box<dyn StudentRepository>` can be used when runtime polymorphism is required.

## 7.11 Dependency Inversion versus Dependency Injection ⚠️

This distinction is extremely important.

Many developers confuse these terms.

They are related but not identical.

### Dependency Inversion Principle (DIP)

A design principle.

It describes how high-level and low-level components should relate to abstractions.

### Dependency Injection (DI)

An implementation technique.

It supplies dependencies from outside a component rather than requiring that component to construct every dependency itself.

### Inversion of Control (IoC)

A broader architectural idea.

Control over some part of execution or object creation is transferred to another component or framework.

### Visual comparison

```text
DIP
 |
 +-- A design principle
 |
 v
Depend on abstractions


DI
 |
 +-- A technique
 |
 v
Supply dependencies externally


IoC
 |
 +-- A broader control-flow concept
 |
 v
Framework or external component
   controls selected application actions
```

### Example

```python
class NotificationService:

    def __init__(self, sender):
        self.sender = sender
```

The sender is injected through the constructor.

This is constructor injection.

But DI alone does not guarantee DIP.

If you inject a concrete dependency into a class that remains tightly coupled to its details, the design may still violate the intended dependency inversion.

## 7.12 Three common injection techniques 🔧

### 1. Constructor Injection

Dependencies are supplied during object construction.

```python
class OrderService:

    def __init__(self, repository):
        self.repository = repository
```

**Advantages:**

- Required dependencies are visible.
- Objects can be constructed in a valid state.
- Dependencies can be replaced in tests.
- Supports explicit design.

This is usually a strong default for required dependencies.

### 2. Setter Injection

Dependencies are supplied after construction.

```python
class OrderService:

    def set_repository(self, repository):
        self.repository = repository
```

Useful when a dependency is genuinely optional or must be changed after construction.

However, the object may temporarily exist without a required dependency.

### 3. Method Injection

A dependency is passed directly to a method.

```python
class ReportService:

    def generate(self, exporter):
        exporter.export()
```

Useful when the dependency is required only for a particular operation.

## 7.13 Composition Root 🏗️

A Composition Root is the place where the application's object graph is assembled.

Imagine:

```text
            APPLICATION START
                    |
                    v
              CREATE DATABASE
                    |
                    v
            CREATE REPOSITORY
                    |
                    v
            CREATE SERVICE
                    |
                    v
              CREATE CONTROLLER
                    |
                    v
               RUN APP
```

Business components should not all construct their own infrastructure dependencies.

The application composition layer can create and connect them.

## 7.14 When should you apply DIP? 🎯

DIP is especially useful when:

- Business logic depends on external services.
- You need replaceable providers.
- You want isolated unit tests.
- Multiple implementations exist.
- Infrastructure details change independently.
- You are building plugin architectures.
- You need modular boundaries.

## 7.15 Common mistakes ❌

| Mistake | Correction |
|---|---|
| DIP means using interfaces everywhere | Introduce meaningful abstractions at dependency boundaries |
| DI and DIP are identical | DIP is a principle; DI is a technique |
| A DI framework is compulsory | Constructor injection can work without a framework |
| Every dependency must be replaceable | Focus on genuine variation and testing boundaries |
| Abstract classes are always required | Interfaces, traits, protocols, functions or structural contracts may work |
| Low-level components are unimportant | Infrastructure details still require sound design |

### DIP memory trick 🍎

**D = Important business rules should not be controlled by replaceable implementation details.**

Your application should not need to know which database brand stores its data. 🔌

---

# PART VI — HOW THE FIVE PRINCIPLES WORK TOGETHER

# 8. SOLID Is a Connected Design System 🧠

The five principles solve different problems, but they reinforce one another.

Imagine a university management application.

It supports:

- Student registration.
- Fee calculation.
- Payments.
- Notifications.
- Database storage.

We want it to support new features without becoming difficult to maintain.

## 8.1 The integrated architecture

```text
                   UNIVERSITY APPLICATION
                              |
                              v
                  STUDENT REGISTRATION
                              |
                              v
                  REGISTRATION SERVICE
                              |
             +----------------+----------------+
             |                                 |
             v                                 v
       STUDENT REPOSITORY               NOTIFICATION SENDER
             |                                 |
       +-----+------+                    +-----+------+
       |            |                    |            |
       v            v                    v            v
     MySQL       PostgreSQL             Email        SMS

                 FEE SERVICE
                     |
                     v
               PAYMENT CONTRACT
                     |
          +----------+----------+
          |          |          |
          v          v          v
         UPI        CARD       CASH
```

## 8.2 Where are the principles?

| Principle | Application |
|---|---|
| SRP | Registration, payment, persistence and notifications have distinct responsibilities |
| OCP | New payment providers implement the payment contract |
| LSP | Every provider honours the payment contract |
| ISP | Components depend only on the capabilities they need |
| DIP | Business services depend on abstractions instead of concrete infrastructure |

The principles should work together without forcing unnecessary layers into the application.

## 8.3 A practical example of all five 🧪

Imagine the university wants to add SMS notifications.

A good design should allow:

1. A separate notification responsibility under SRP.
2. A new SMS implementation under OCP.
3. The SMS implementation to honour the notification contract under LSP.
4. The notification contract to remain focused under ISP.
5. The business service to depend on that contract under DIP.

That is SOLID working as one system.

---

# PART VII — DESIGN QUALITY AND ENGINEERING REASONING

# 9. How Do We Identify SOLID Violations? 🔍

Knowing definitions is not enough.

Professional engineers must recognise design problems in unfamiliar code.

Look for these indicators.

| Warning Sign | Possible Principle |
|---|---|
| One class handles unrelated responsibilities | SRP |
| New feature requires changing many stable conditionals | OCP |
| A subtype breaks existing client assumptions | LSP |
| Implementations contain irrelevant methods | ISP |
| Business logic directly constructs infrastructure dependencies | DIP |

These are diagnostic clues rather than automatic violations.

## 9.1 The Design Review Questions

Before approving a design, ask:

### SRP

- Are these responsibilities cohesive?
- Do unrelated stakeholders cause changes to the same module?
- Is this component handling unrelated concerns?

### OCP

- Which behaviour is expected to vary?
- Can we add a new implementation without rewriting stable logic?
- Is the extension point justified by actual requirements?

### LSP

- Does every implementation honour the contract?
- Are preconditions and postconditions preserved?
- Does a subtype surprise existing clients?

### ISP

- Does every client need every operation?
- Are there unrelated capabilities in one interface?
- Would smaller contracts improve clarity?

### DIP

- Does business policy depend directly on infrastructure?
- Are dependencies explicit?
- Can implementations be replaced without changing business rules?

---

# 10. SOLID and Software Quality Attributes 📊

SOLID can improve several software quality characteristics.

| Quality Attribute | How SOLID Helps |
|---|---|
| Maintainability | Responsibilities and dependencies become clearer |
| Extensibility | New implementations can be introduced through stable contracts |
| Testability | Components can be tested with substitutes |
| Reusability | Focused components can be used in different contexts |
| Reliability | Clear contracts help reduce unexpected behaviour |
| Modularity | Components have more deliberate boundaries |
| Readability | Responsibilities become easier to understand |

However, SOLID does not automatically guarantee performance, security or reliability.

These require their own engineering practices and verification.

## 10.1 A useful trade-off

Consider two designs.

**Design A:**

- 2 classes.
- Direct dependencies.
- No abstraction.
- Simple workflow.

**Design B:**

- 18 interfaces.
- 24 classes.
- Multiple factories.
- Several abstraction layers.

Which is better?

There is no universal answer.

If the application has one stable implementation and no meaningful variation, Design A might be entirely appropriate.

If the application supports many replaceable providers and needs isolated testing, Design B's abstractions may be justified.

The best design is the simplest one that adequately satisfies the real requirements.

---

# PART VIII — MULTI-LANGUAGE COMPARISON

# 11. How SOLID Appears in Different Languages 🌐

SOLID principles are language-independent design ideas, but their implementations differ.

| Language | Abstraction Mechanisms | Important Design Characteristics |
|---|---|---|
| C++ | Abstract classes, templates, concepts | RAII, value semantics, compile-time polymorphism |
| Java | Interfaces, abstract classes, generics | Nominal typing, JVM, enterprise patterns |
| Python | ABC, Protocol, duck typing | Dynamic typing, structural contracts |
| C# | Interfaces, abstract classes, delegates | .NET DI, generics, events |
| JavaScript | Prototypes, functions, closures | Dynamic objects, composition |
| TypeScript | Interfaces, type aliases, abstract classes | Structural static typing, erased types |
| Kotlin | Interfaces, abstract classes, delegation | Null safety, sealed types |
| Swift | Protocols, extensions, generics | Protocol-oriented programming, value semantics |
| Go | Small implicit interfaces | Composition, structural interface satisfaction |
| Rust | Traits, generics, trait objects | Ownership, borrowing and explicit resource management |

## 11.1 Important language-specific differences ⚠️

### C++

- Abstract classes are commonly expressed through pure virtual functions.
- Templates and concepts support compile-time generic design.
- RAII connects object lifetime with resource management.
- Smart pointers support explicit ownership models.

### Java

- Interfaces express contracts.
- Abstract classes support shared state and implementation.
- Classes can extend one class but implement multiple interfaces.
- Dependency injection is common in enterprise frameworks.

### Python

- Duck typing allows objects to satisfy expected behaviour without explicit inheritance.
- `ABC` provides abstract base classes.
- `Protocol` supports structural typing for static type checking.
- Runtime behaviour and static type analysis must be distinguished.

### C#

- Interfaces and abstract classes express different abstraction needs.
- Delegates and events support behavioural composition.
- The .NET ecosystem provides dependency injection facilities.

### JavaScript and TypeScript

- JavaScript uses prototypes and dynamic objects.
- TypeScript adds static type checking.
- TypeScript interfaces are generally erased during compilation.
- Runtime validation is still required for untrusted external data.

### Go

- Interfaces are satisfied implicitly.
- Small interfaces are an important idiom.
- Composition and delegation are preferred over class inheritance.
- A component need not explicitly declare that it implements an interface.

### Rust

- Traits describe shared behaviour.
- Generic bounds enable compile-time polymorphism.
- Trait objects enable dynamic dispatch.
- Ownership and borrowing influence dependency and resource design.

---

# PART IX — PRACTICAL CODING LABORATORY

# 12. Laboratory Setup 🧪

The following labs move from basic recognition to professional design.

You should use at least two languages for implementation comparisons.

### Recommended core language combination

| Language | Purpose |
|---|---|
| C++20/23 | Explicit object model and polymorphism |
| Python | Rapid design experimentation and testing |
| Java | Interface-driven enterprise design |
| TypeScript | Modern application and service contracts |

Additional language comparisons should be introduced as the concepts become familiar.

## Lab 01 — Identify SRP Violations

**Objective:** Find unrelated responsibilities in an existing class.

Create:

```python
class UserManager:

    def register(self):
        pass

    def send_email(self):
        pass

    def save_database(self):
        pass

    def generate_pdf(self):
        pass

    def calculate_salary(self):
        pass
```

Tasks:

1. Identify each responsibility.
2. Group related operations.
3. Propose a new class structure.
4. Explain why each class exists.
5. Draw a class relationship diagram.

Expected deliverable:

`LAB-37-01-SRP-ANALYSIS.md`

## Lab 02 — Refactor Using SRP

Create separate components for:

- User registration.
- User persistence.
- Email delivery.
- Report generation.

Write tests for each component.

Expected deliverable:

`LAB-37-02-SRP-IMPLEMENTATION/`

## Lab 03 — Implement OCP with Payment Providers

Create:

- `PaymentProvider`.
- `UPIPayment`.
- `CardPayment`.
- `CashPayment`.
- `PaymentProcessor`.

Then add a new payment provider without modifying the processor.

Expected deliverable:

`LAB-37-03-OCP-PAYMENT-SYSTEM/`

## Lab 04 — Demonstrate an LSP Violation

Implement the mutable Rectangle and Square example.

Tasks:

1. Write a client function that expects Rectangle behaviour.
2. Run it with Rectangle.
3. Run it with Square.
4. Observe the behavioural difference.
5. Redesign the abstraction.
6. Add tests that verify the contract.

Expected deliverable:

`LAB-37-04-LSP-RECTANGLE-SQUARE/`

## Lab 05 — Implement ISP

Design a printer framework with:

- Printing.
- Scanning.
- Faxing.

Create:

- Basic printer.
- Scanner.
- Multi-function printer.

Make sure each implementation only depends on the capabilities it supports.

Expected deliverable:

`LAB-37-05-ISP-PRINTER-FRAMEWORK/`

## Lab 06 — Implement DIP

Build a student registration service that uses a repository abstraction.

Provide:

- In-memory repository.
- File-based repository.
- Database repository interface.

Inject the repository into the registration service.

Expected deliverable:

`LAB-37-06-DIP-REPOSITORY-SYSTEM/`

## Lab 07 — Compare Languages

Implement the same payment abstraction in:

- C++.
- Java.
- Python.
- TypeScript.

Compare:

- Interface declaration.
- Implementation.
- Object creation.
- Dependency injection.
- Polymorphic behaviour.
- Testing approach.

Expected deliverable:

`LAB-37-07-MULTI-LANGUAGE-COMPARISON.md`

## Lab 08 — Detect All Five Violations

You receive an intentionally poorly designed application.

Tasks:

1. Identify SRP violations.
2. Identify OCP weaknesses.
3. Identify LSP violations.
4. Identify ISP problems.
5. Identify DIP violations.
6. Create a refactoring plan.
7. Implement improvements incrementally.
8. Run regression tests.

Expected deliverable:

`LAB-37-08-SOLID-DESIGN-REVIEW.md`

## Lab 09 — SOLID Code Review

Review another student's implementation.

Prepare a review containing:

- Problem description.
- Affected principle.
- Evidence from code.
- Suggested improvement.
- Possible trade-offs.
- Test requirements.

Expected deliverable:

`LAB-37-09-CODE-REVIEW.md`

## Lab 10 — SOLID in a Real Application

Choose a subsystem from a project and analyse its architecture.

Possible systems:

- Authentication.
- Notification delivery.
- Payment processing.
- Database persistence.
- File storage.
- Search.
- AI model integration.

Tasks:

1. Identify responsibilities.
2. Identify extension points.
3. Check substitutability.
4. Inspect interfaces.
5. Analyse dependency direction.
6. Prepare a design review.
7. Propose improvements.
8. Implement one justified improvement.

Expected deliverable:

`LAB-37-10-REAL-WORLD-SOLID-REVIEW.md`

---

# PART X — PROFESSIONAL ENGINEERING WORKFLOW

# 13. How an Engineer Applies SOLID in a Real Team 💼

A professional developer does not simply open an editor and start rewriting classes.

They first understand the problem.

## 13.1 Professional workflow

```text
            RECEIVE TASK
                 |
                 v
          UNDERSTAND REQUIREMENTS
                 |
                 v
          INSPECT EXISTING CODE
                 |
                 v
          IDENTIFY DESIGN ISSUES
                 |
                 v
           SELECT SOLID PRINCIPLE
                 |
                 v
           CREATE DESIGN PLAN
                 |
                 v
           CREATE GIT BRANCH
                 |
                 v
             IMPLEMENT
                 |
                 v
           WRITE AUTOMATED TESTS
                 |
                 v
           RUN REGRESSION TESTS
                 |
                 v
           REVIEW THE CHANGES
                 |
                 v
          SUBMIT PULL REQUEST
                 |
                 v
          RESPOND TO FEEDBACK
                 |
                 v
              DELIVER
```

## 13.2 Git workflow

Example:

```bash
git switch main

git pull origin main

git switch -c feature/solid-payment-design

git status

git add .

git commit -m "refactor: apply SOLID to payment services"

git push -u origin feature/solid-payment-design
```

Open a pull request with:

- Problem statement.
- Design changes.
- Principles applied.
- Testing evidence.
- Potential risks.
- Screenshots or diagrams where useful.

These commands assume the repository and remote are already configured.

## 13.3 Suggested commit structure

```text
refactor: separate payment responsibilities

feat: introduce payment provider contract

feat: add UPI payment implementation

test: add payment provider contract tests

docs: document payment architecture
```

A commit should describe a coherent change rather than combining unrelated modifications.

---

# PART XI — TESTING AND QUALITY ASSURANCE

# 14. How Do We Verify SOLID Design? 🧪

A class compiling successfully does not prove that it follows SOLID.

Testing and design review provide different kinds of evidence.

## 14.1 Unit testing

Test each component independently.

Example:

```python
class FakeRepository:

    def __init__(self):
        self.saved_students = []

    def save(self, student):
        self.saved_students.append(student)


class StudentRegistrationService:

    def __init__(self, repository):
        self.repository = repository

    def register(self, student):
        self.repository.save(student)


def test_registration():
    repository = FakeRepository()

    service = StudentRegistrationService(repository)

    service.register({"name": "Aman"})

    assert len(repository.saved_students) == 1
```

The service can be tested without connecting to a real database.

This demonstrates how dependency inversion and dependency injection can improve testability.

## 14.2 Contract testing

For polymorphic implementations, test that every implementation respects the expected contract.

For example, each payment provider may be required to:

- Accept valid payment requests.
- Return a documented result.
- Preserve required transaction information.
- Report failures according to the contract.
- Avoid unexpected side effects.

LSP is especially important here.

## 14.3 Regression testing

When refactoring, existing behaviour should remain correct unless the requirement explicitly changes it.

A regression test helps detect unintended behaviour changes.

## 14.4 Static analysis

Static analysis can help detect:

- Unused variables.
- Suspicious code.
- Certain complexity problems.
- Type errors.
- Potential defects.
- Style violations.

Useful tools include:

| Language | Tools |
|---|---|
| C++ | clang-tidy, Clang Static Analyzer |
| Java | SpotBugs, Checkstyle, PMD |
| Python | Ruff, Pylint, mypy |
| C# | Roslyn analyzers, .NET analyzers |
| TypeScript | ESLint, TypeScript compiler |
| Go | go vet, staticcheck |
| Rust | Clippy |

Static analysis does not automatically prove SOLID compliance.

It is one source of engineering evidence.

---

# PART XII — ENGINEERING ASSIGNMENT

# 15. Internship Assignment — University Management SOLID Refactoring 🏛️

**Assignment ID:** `STAGE-VII-M37-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Level:** L2 → L3  
**Primary Objective:** Apply all five SOLID principles to a realistic application.

## 15.1 Problem statement

You are working on a university management system.

The existing system has a single large class responsible for:

- Student registration.
- Fee calculation.
- Payment processing.
- Database operations.
- Email notifications.
- Report generation.
- Student record validation.

Your task is to redesign this system using SOLID principles.

## 15.2 Functional requirements

The system must support:

1. Student registration.
2. Student record retrieval.
3. Fee calculation.
4. Multiple payment providers.
5. Notification delivery.
6. Report generation.
7. Multiple persistence implementations.
8. Extensible service providers.

## 15.3 Non-functional requirements

The system should demonstrate:

- Maintainability.
- Testability.
- Clear responsibilities.
- Extensibility.
- Appropriate abstraction.
- Controlled dependencies.
- Documented behaviour.
- Reliable error handling.

## 15.4 Required architecture

Your implementation should contain appropriate components such as:

```text
                UNIVERSITY MANAGEMENT SYSTEM
                             |
          +------------------+------------------+
          |                  |                  |
          v                  v                  v
     REGISTRATION         FINANCE          NOTIFICATION
       SERVICE            SERVICE             SERVICE
          |                  |                  |
          v                  v                  v
      STUDENT             PAYMENT           NOTIFICATION
      REPOSITORY          PROVIDER             SENDER
          |                  |                  |
          v             +----+----+         +---+---+
        STORAGE         |    |    |         |       |
                        UPI CARD CASH      EMAIL    SMS
```

This is a conceptual structure, not a compulsory class diagram.

Choose appropriate boundaries based on your implementation.

## 15.5 Required deliverables

Create the following documentation inside the project directory.

```text
STAGE-VII-M37-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── EXISTING_DESIGN_ANALYSIS.md
│   ├── SOLID_VIOLATION_REPORT.md
│   ├── PROPOSED_ARCHITECTURE.md
│   ├── CLASS_DIAGRAM.md
│   ├── DEPENDENCY_DIAGRAM.md
│   ├── DESIGN_DECISIONS.md
│   ├── TEST_PLAN.md
│   ├── CODE_REVIEW_REPORT.md
│   └── PROJECT_REVIEW.md
│
├── src/
│
├── tests/
│
└── README.md
```

Use an appropriate source layout for your selected language.

The documentation filenames above describe expected deliverables; they are not files created automatically.

## 15.6 Required SOLID evidence

| Principle | Required Evidence |
|---|---|
| SRP | Focused responsibilities and change boundaries |
| OCP | New provider added through an appropriate extension point |
| LSP | Implementations satisfy documented contracts |
| ISP | Clients depend only on relevant capabilities |
| DIP | Business services depend on suitable abstractions |

## 15.7 Language requirements

Mandatory:

- Implement the project in C++20/23 or Python.
- Implement a comparable subsystem in the other language.
- Document the differences.

Advanced:

- Add Java or TypeScript.
- Compare interface and dependency models.
- Explain language-specific design choices.

## 15.8 Testing requirements

Include:

- Unit tests.
- Contract tests.
- Error-handling tests.
- Regression tests.
- Dependency substitution tests.
- At least one test proving a newly added implementation works without modifying the existing high-level workflow.

## 15.9 Completion demonstration

You must be able to explain:

1. What was wrong with the original design?
2. Which principle addressed each problem?
3. Why did you choose your abstractions?
4. How did you test substitutability?
5. How can a new provider be added?
6. What trade-offs did your design introduce?
7. Which parts would you avoid abstracting further?

---

# PART XIII — ADVANCED ENGINEERING CHALLENGE

# 16. Engineering Challenge — Modular Companion Service Architecture 🤖

**Challenge ID:** `STAGE-VII-M37-C01`  
**Difficulty:** Advanced  
**Objective:** Apply SOLID principles to a modular AI companion platform.

Imagine an AI operating system containing:

- AI model providers.
- Memory systems.
- Search engines.
- Voice services.
- Authentication providers.
- Storage backends.
- Notification providers.
- Tool execution services.

Each service may have multiple implementations.

For example:

```text
                 AI MODEL SERVICE
                        |
                 MODEL CONTRACT
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
       LOCAL         REMOTE        CUSTOM
       MODEL          API           MODEL
```

Your task is to design modular boundaries that permit new implementations without forcing unrelated components to change.

## 16.1 Required engineering questions

### SRP

- Should model execution and conversation storage belong to the same component?
- Should authentication and notification delivery share one responsibility?
- Which stakeholders or requirements cause each component to change?

### OCP

- How can a new model provider be introduced?
- Can a new storage backend be added?
- Can the platform support a new voice provider?

### LSP

- Do all model providers honour the same execution contract?
- Are failure and timeout semantics consistent?
- Does every storage provider preserve the documented storage behaviour?

### ISP

- Does a read-only service need write operations?
- Does a text-only model need audio capabilities?
- Should voice generation and voice recognition be separate contracts?

### DIP

- Does the conversation workflow depend directly on a specific model provider?
- Can the application use different storage implementations?
- Are external service details isolated from business logic?

## 16.2 Expected deliverables

```text
STAGE-VII-M37-C01/
│
├── README.md
│
├── docs/
│   ├── REQUIREMENTS.md
│   ├── DOMAIN_MODEL.md
│   ├── SOLID_ANALYSIS.md
│   ├── COMPONENT_ARCHITECTURE.md
│   ├── INTERFACE_CONTRACTS.md
│   ├── DEPENDENCY_GRAPH.md
│   ├── PROVIDER_EXTENSION_MODEL.md
│   ├── CONTRACT_TESTING.md
│   ├── SECURITY_CONSIDERATIONS.md
│   └── ARCHITECTURE_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 16.3 Advanced success criteria

- Providers are replaceable.
- Business workflows are not tied to one vendor.
- Interfaces represent meaningful capabilities.
- Implementations preserve behavioural contracts.
- Components have coherent responsibilities.
- External dependencies are controlled.
- Tests can substitute infrastructure.
- Security boundaries remain explicit.

A good design must balance extensibility with complexity.

Do not create a huge abstraction framework merely to demonstrate SOLID.

---

# PART XIV — COMMON INTERVIEW QUESTIONS

# 17. SOLID Interview Preparation 🎤

## Q1. What is SOLID?

SOLID is a group of five object-oriented software design principles that help developers create maintainable, extensible and understandable software.

## Q2. What is SRP?

The Single Responsibility Principle states that a module should have one reason to change.

## Q3. Does SRP mean one class can have only one method?

No. A class can contain multiple related methods as long as they contribute to one coherent responsibility.

## Q4. What is OCP?

The Open/Closed Principle states that software entities should be open for extension but closed for unnecessary modification.

## Q5. How can OCP be implemented?

It can be supported through abstraction, polymorphism, composition, interfaces, strategy objects and plugin architectures.

## Q6. What is LSP?

The Liskov Substitution Principle requires subtypes to preserve the behavioural expectations of their base abstractions.

## Q7. Explain the Rectangle-Square problem.

A mutable Rectangle API that permits independent width and height changes cannot necessarily be safely implemented by a Square subtype that must keep both dimensions equal.

## Q8. What is ISP?

The Interface Segregation Principle states that clients should not be forced to depend on operations they do not need.

## Q9. What is DIP?

The Dependency Inversion Principle requires high-level policy and low-level implementation details to depend on suitable abstractions rather than high-level policy depending directly on implementation details.

## Q10. Difference between DIP and DI?

DIP is a design principle, whereas DI is a technique for supplying dependencies externally.

## Q11. Is an interface compulsory for every class?

No. Interfaces should be introduced where they provide meaningful contracts, variation or dependency boundaries.

## Q12. Can SOLID be applied in Python?

Yes. Python supports SOLID through classes, ABCs, Protocols, duck typing, composition and dependency injection.

## Q13. Can SOLID be applied in Go and Rust?

Yes. Go uses interfaces and composition, while Rust uses traits, generics, ownership and composition.

## Q14. Does SOLID guarantee high performance?

No. SOLID addresses design quality and maintainability; performance requires measurement and workload-specific optimisation.

## Q15. Can applying SOLID make software worse?

Yes. Excessive abstraction, fragmentation and unnecessary indirection can make software harder to understand.

---

# PART XV — KNOWLEDGE CHECK

# 18. Test Your Understanding 🧠

Try answering these questions without looking at the previous sections.

### Section A — Fundamentals

1. Expand the word SOLID.
2. Explain the difference between a class and a responsibility.
3. Why is maintainability important?
4. Does SOLID require every class to implement an interface?
5. Are SOLID principles programming-language-specific?

### Section B — SRP

6. What does one reason to change mean?
7. Why might a class containing unrelated database and notification logic violate SRP?
8. What is cohesion?
9. Can one class have multiple methods and still follow SRP?
10. How would you split a class responsible for registration, payments and notifications?

### Section C — OCP

11. Explain open for extension.
12. Explain closed for modification.
13. How does polymorphism help implement OCP?
14. What problem does a growing conditional statement create?
15. Why should an extension point have a meaningful justification?

### Section D — LSP

16. What does behavioural substitutability mean?
17. Why is matching method signatures insufficient?
18. Explain the Rectangle-Square problem.
19. What are preconditions and postconditions?
20. How can contract tests help verify LSP?

### Section E — ISP

21. Why are unnecessarily large interfaces problematic?
22. Explain the printer example.
23. How does Go encourage small interfaces?
24. What is the difference between SRP and ISP?
25. Can an interface be too small?

### Section F — DIP

26. What is a high-level module?
27. What is a low-level module?
28. What is an abstraction?
29. Explain dependency inversion.
30. Differentiate DIP, DI and IoC.

### Section G — Engineering

31. How can SOLID improve testability?
32. How would you review a payment processing module?
33. What is a regression test?
34. Why is excessive abstraction dangerous?
35. Can you apply SOLID without a dependency injection framework?

---

# PART XVI — PRACTICAL MASTERY TRACKER

# 19. Module 37 Progress Dashboard 📊

Track understanding separately from implementation and professional evidence.

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| SRP | Not started | Understood | Implemented | Applied independently | Reviewed unfamiliar designs | Mastered |
| OCP | Not started | Understood | Implemented | Applied independently | Designed extension points | Mastered |
| LSP | Not started | Understood | Implemented | Tested contracts | Reviewed polymorphic systems | Mastered |
| ISP | Not started | Understood | Implemented | Designed focused interfaces | Reviewed client dependencies | Mastered |
| DIP | Not started | Understood | Implemented | Applied dependency injection | Designed modular systems | Mastered |
| Multi-language | Not started | Compared | Implemented two languages | Implemented multiple models | Evaluated trade-offs | Mastered |
| Testing | Not started | Understood | Wrote tests | Verified contracts | Tested unfamiliar systems | Mastered |
| Code Review | Not started | Observed | Reviewed own code | Reviewed another implementation | Proposed improvements | Mastered |

### Mastery evidence

Do not mark a skill as complete merely because you read the relevant section.

Require evidence such as:

- A working implementation.
- A test suite.
- A design diagram.
- A code review.
- A documented engineering decision.
- A successful explanation of trade-offs.

---

# 20. Module 37 Completion Criteria 🏆

You have completed Module 37 when you can demonstrate the following.

## Technical mastery

- [ ] Explain all five SOLID principles.
- [ ] Identify SRP violations.
- [ ] Refactor a class into cohesive components.
- [ ] Implement OCP using abstraction and polymorphism.
- [ ] Explain and test LSP.
- [ ] Identify behavioural contract violations.
- [ ] Design focused interfaces.
- [ ] Explain dependency inversion.
- [ ] Implement constructor injection.
- [ ] Distinguish DIP, DI and IoC.
- [ ] Implement the same design idea in multiple languages.
- [ ] Explain the limitations and trade-offs of SOLID.

## Professional mastery

- [ ] Analyse an unfamiliar codebase.
- [ ] Identify design weaknesses with evidence.
- [ ] Prepare a SOLID violation report.
- [ ] Propose a refactoring plan.
- [ ] Implement changes incrementally.
- [ ] Write unit and contract tests.
- [ ] Preserve existing behaviour during refactoring.
- [ ] Submit a professional pull request.
- [ ] Respond to code review feedback.
- [ ] Complete the internship assignment.
- [ ] Demonstrate the advanced engineering challenge.

---

# 21. Official and Recommended Learning Resources 📖

Use official language documentation for language-specific details and established engineering references for design concepts.

### SOLID and Design

- Robert C. Martin — *Agile Software Development: Principles, Patterns, and Practices*.
- Robert C. Martin — *Clean Architecture*.
- Martin Fowler — https://martinfowler.com/
- Refactoring Guru — https://refactoring.guru/
- Google Engineering Practices — https://google.github.io/eng-practices/

### C++

- C++ Reference — https://en.cppreference.com/
- C++ Core Guidelines — https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines

### Java

- Java Documentation — https://docs.oracle.com/en/java/
- Java Language Specification — https://docs.oracle.com/javase/specs/

### Python

- Python Documentation — https://docs.python.org/3/
- Python Typing — https://docs.python.org/3/library/typing.html

### C#

- C# Documentation — https://learn.microsoft.com/en-us/dotnet/csharp/
- .NET Dependency Injection — https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection

### TypeScript

- TypeScript Documentation — https://www.typescriptlang.org/docs/

### Go

- Go Documentation — https://go.dev/doc/
- Effective Go — https://go.dev/doc/effective_go

### Rust

- The Rust Programming Language — https://doc.rust-lang.org/book/
- Rust API Guidelines — https://rust-lang.github.io/api-guidelines/

---

# 22. Final Mental Model — Remember SOLID Forever 🧠🍎

Let's compress the entire module into five questions.

```text
                     SOLID
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
       S               O               L

  WHO OWNS       HOW CAN WE       CAN WE REPLACE
  THIS WORK?     EXTEND IT?       THIS SAFELY?

       |               |               |
       +---------------+---------------+
                       |
             +---------+---------+
             |                   |
             v                   v
             I                   D

       DOES THE CLIENT       WHO DOES THE
       NEED EVERYTHING?      BUSINESS DEPEND ON?
             |                   |
             +---------+---------+
                       |
                       v
              MAINTAINABLE DESIGN
```

### The five golden rules 🏆

**S — Single Responsibility:** Keep responsibilities cohesive. 🎯

**O — Open/Closed:** Make meaningful extensions possible without repeatedly changing stable components. 🚪

**L — Liskov Substitution:** Replacements must preserve behavioural contracts. 🔄

**I — Interface Segregation:** Keep client-facing contracts focused. 🧩

**D — Dependency Inversion:** Make important policies depend on suitable abstractions rather than concrete implementation details. 🔌

### The ultimate engineering lesson

A beginner asks:

"Does my code work?" 🤔

A developing engineer asks:

"Is my code correct and efficient?" ⚙️

A professional engineer additionally asks:

"Can another developer understand, test, extend and maintain this code without unnecessarily breaking the rest of the system?" 🧠

That final question is the spirit of SOLID.

---

# 23. Module Status and Next Step 🚀

| Item | Status |
|---|---|
| Conceptual curriculum | Documented |
| Five SOLID principles | Covered |
| Multi-language comparison | Covered |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced engineering challenge | Defined |
| Assessment framework | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

**Next Module — Module 38: Creational Design Patterns 🏭**

We will explore how professional software controls object creation through:

1. Factory Method.
2. Abstract Factory.
3. Builder.
4. Prototype.
5. Singleton.

We will learn when these patterns solve real engineering problems, how they work internally, how to implement them across programming languages and—most importantly—when not to use them. 😎

**Remember:** SOLID is not about writing more classes. It is about making better decisions about responsibilities, behaviour, interfaces and dependencies. 🧱🚀
