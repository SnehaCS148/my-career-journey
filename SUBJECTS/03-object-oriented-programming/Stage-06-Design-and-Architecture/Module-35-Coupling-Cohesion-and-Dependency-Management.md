# Module 35 — Coupling, Cohesion and Dependency Management 🔗

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VI:** Design and Architecture 🏛️  
> **Module:** 35 of 48 📚  
> **Technical Track:** Software Dependencies, Modularity and Design Quality ⚙️  
> **Professional Track:** Dependency Analysis, Architecture Review and Refactoring 🤝  
> **Training Level:** L2 → L3 🚀

---

# 1. Welcome to the World of Connected Software! 🧠

Imagine you are building a University Management System.

It contains:

- Student Management.
- Course Management.
- Examination Management.
- Payment Management.
- Notification Management.
- Authentication.

Now imagine the following situation.

You change the payment system to support a new payment provider.

Suddenly:

- Student registration stops working.
- Course enrolment throws errors.
- Notification delivery fails.
- Examination registration becomes unavailable.

You changed one component, but unrelated components broke.

What happened? 🤔

Your software components were probably too tightly connected.

This is where two extremely important software engineering concepts enter the picture:

**Coupling and Cohesion.** 🎯

They help us evaluate whether our software is organised in a healthy way.

We'll also study a third concept:

**Dependency Management**, which helps us control how software components rely on one another.

Let's begin with a simple analogy.

## 1.1 The Human Body Analogy 🫀

Imagine the human body.

It contains:

- Heart.
- Lungs.
- Brain.
- Kidneys.
- Digestive system.
- Nervous system.

Each organ has a specialised responsibility.

The heart pumps blood.

The lungs exchange oxygen and carbon dioxide.

The kidneys filter waste.

These organs cooperate, but they do not all perform the same task.

Now imagine if the heart had to directly control every single cell in the body.

That would be an unnecessarily complicated design.

Software systems have a similar challenge.

A well-designed software component should:

1. Have a clear responsibility.
2. Cooperate with other components through understandable connections.
3. Avoid unnecessary knowledge about other components.
4. Remain independently understandable and testable where practical.

This gives us our first mental model:

```text
             HEALTHY SOFTWARE SYSTEM
                       |
          +------------+------------+
          |                         |
          v                         v
       COHESION                  COUPLING
          |                         |
          v                         v
   Related things stay       Unnecessary connections
      together               are kept under control
          |                         |
          +------------+------------+
                       |
                       v
                MAINTAINABLE CODE
```

---

# 2. What Is Coupling? 🔗

Let's start with the first concept.

## 2.1 Definition

**Coupling is the degree of dependency or interconnection between software modules, classes or components.**

In simple language:

Coupling tells us how much one part of our software depends on other parts.

Imagine two students working on a group project.

Student A cannot complete even a small task without Student B changing their work.

Student A is highly dependent on Student B.

Their work is tightly connected.

The same thing can happen between software components.

## 2.2 A simple example

Suppose we have two classes.

```cpp
class PaymentService {
public:
    void processPayment() {
        // Payment logic
    }
};

class StudentService {
private:
    PaymentService payment;

public:
    void registerStudent() {
        payment.processPayment();
    }
};
```

Here, `StudentService` directly creates and owns a concrete `PaymentService`.

It knows the exact implementation class.

If the application later needs another payment implementation, `StudentService` may need modification.

This is one form of dependency.

Not every dependency is bad.

Software components must cooperate to perform useful work.

The problem is unnecessary, excessive or unstable dependency.

## 2.3 The dependency web 🕸️

Imagine this system:

```text
        +-------------+
        |   STUDENT   |
        +-------------+
          /    |    \
         /     |     \
        v      v      v
    PAYMENT COURSE NOTIFICATION
       |      |       |
       +------+-------+
              |
              v
         DATABASE
```

Every component knows too much about the others.

This makes the system harder to change.

Now compare it with a more controlled design:

```text
          STUDENT SERVICE
                 |
                 v
          PAYMENT INTERFACE
                 |
        +--------+--------+
        |                 |
        v                 v
    CARD PAYMENT      UPI PAYMENT
```

The Student Service depends on a contract rather than a particular payment implementation.

This is a common way to reduce concrete implementation coupling.

---

# 3. What Is Cohesion? 🎯

Now let's understand the second concept.

## 3.1 Definition

**Cohesion describes how strongly the responsibilities and elements inside a software module belong together.**

In simple language:

Cohesion tells us whether the things inside one module are related to the same purpose.

Imagine opening a school bag.

A well-organised school bag might contain:

- Textbooks.
- Notebooks.
- Pens.
- Pencils.
- A geometry box.

These objects support a common purpose: studying.

Now imagine a bag containing:

- A pressure cooker.
- A motorcycle tyre.
- A keyboard.
- A packet of cement.
- A toothbrush.

Technically, everything fits inside the bag.

But the organisation makes little sense. 😭

A software module can have the same problem.

## 3.2 Example of poor cohesion

```cpp
class UniversityManager {

public:

    void registerStudent();

    void calculateFee();

    void sendEmail();

    void generateExamResult();

    void compressImage();

    void connectDatabase();

};
```

What is the single clear responsibility of this class?

It is difficult to answer.

The class contains unrelated operations.

This is a sign of low cohesion.

## 3.3 Example of better cohesion

```cpp
class StudentService {
public:
    void registerStudent();
    void updateStudentProfile();
    void getStudentDetails();
};

class PaymentService {
public:
    void calculateFee();
    void processPayment();
    void generateInvoice();
};

class NotificationService {
public:
    void sendEmail();
    void sendSMS();
};
```

Now each class has a clearer purpose.

This improves cohesion.

## 3.4 Visual comparison

```text
              LOW COHESION
         +----------------------+
         | Student              |
         | Payment              |
         | Email                |
         | Image Compression    |
         | Examination          |
         +----------------------+
              EVERYTHING
              MIXED TOGETHER


              HIGHER COHESION
         +----------------------+
         | StudentService       |
         |----------------------|
         | Register Student     |
         | Update Profile       |
         | Get Student Details  |
         +----------------------+

         +----------------------+
         | PaymentService       |
         |----------------------|
         | Calculate Fee        |
         | Process Payment      |
         | Generate Invoice     |
         +----------------------+
```

### Remember this:

**High cohesion means related responsibilities stay together.**

**Low cohesion means unrelated responsibilities are mixed together.**

---

# 4. Coupling vs Cohesion — The Most Important Comparison ⚖️

These concepts are related, but they are not the same.

| Coupling | Cohesion |
|---|---|
| Measures dependency between modules | Measures relatedness within a module |
| Focuses on connections outside a module | Focuses on organisation inside a module |
| Excessive coupling makes changes risky | Poor cohesion makes modules confusing |
| Usually aim for lower unnecessary coupling | Usually aim for higher cohesion |
| Example: StudentService knows payment internals | Example: StudentService contains unrelated image processing |

### The famous design objective

```text
                 GOOD SOFTWARE DESIGN
                           |
                +----------+----------+
                |                     |
                v                     v
           LOW COUPLING          HIGH COHESION
                |                     |
                v                     v
         Fewer unnecessary       Clear internal
           dependencies           responsibilities
                |                     |
                +----------+----------+
                           |
                           v
                  MAINTAINABLE SYSTEM
```

⚠️ Important: Low coupling does not mean zero dependencies.

A system with no dependencies cannot do much.

The objective is to make dependencies intentional, understandable and appropriately controlled.

---

# 5. Understanding Coupling Through Everyday Examples 🏫

Let's make coupling easier to recognise.

## Example 1 — Direct dependency

Imagine StudentService directly creates a concrete payment provider.

```cpp
class StudentService {

private:
    RazorpayPayment payment;

public:
    void registerStudent() {
        payment.process();
    }
};
```

The service knows which payment implementation it uses.

Replacing that implementation may require changing StudentService.

## Example 2 — Dependency through an interface

```cpp
class PaymentGateway {
public:
    virtual void process() = 0;
    virtual ~PaymentGateway() = default;
};

class RazorpayPayment : public PaymentGateway {
public:
    void process() override {
        // Razorpay implementation
    }
};

class StudentService {

private:
    PaymentGateway& payment;

public:
    explicit StudentService(PaymentGateway& gateway)
        : payment(gateway) {}

    void registerStudent() {
        payment.process();
    }
};
```

Now StudentService depends on the `PaymentGateway` abstraction.

A different implementation can be supplied without changing the core StudentService logic.

### Architecture transformation

```text
BEFORE
StudentService
      |
      v
RazorpayPayment


AFTER
StudentService
      |
      v
PaymentGateway
      ^
      |
  +---+---+
  |       |
  v       v
Razorpay  UPI
```

The second design reduces dependence on a particular payment implementation.

However, it introduces an abstraction that must be justified by actual requirements.

Do not create interfaces for everything merely to increase the interface count.

---

# 6. Types of Coupling 📚

Coupling has several traditional classifications.

These classifications are useful for understanding how modules depend on one another.

We will study them from generally more problematic forms towards more controlled forms.

The exact ranking may vary with the classification scheme and engineering context.

## 6.1 Content Coupling 🚨

Content coupling occurs when one module directly accesses or modifies the internal implementation or data of another module in an inappropriate way.

Imagine one class directly modifying another class's private internal state through an unsafe mechanism.

Conceptually:

```text
MODULE A
   |
   | Directly modifies internal implementation
   v
MODULE B
```

This is highly problematic because Module A knows too much about Module B.

Changes to Module B's internal representation can break Module A.

### Example

A module directly modifies another module's internal database tables instead of using its supported API.

### Why is it dangerous?

- Breaks encapsulation.
- Creates fragile dependencies.
- Makes testing harder.
- Allows unexpected side effects.

### Better approach

Expose a controlled interface and protect internal representation.

---

## 6.2 Common Coupling

Common coupling occurs when multiple modules share and modify the same global data.

Example:

```cpp
int globalBalance = 1000;

void withdraw() {
    globalBalance -= 100;
}

void deposit() {
    globalBalance += 500;
}
```

Multiple operations directly access the same global variable.

### Visualisation

```text
       MODULE A
          |
          v
   +--------------+
   | GLOBAL DATA  |
   +--------------+
       ^      ^
       |      |
   MODULE B  MODULE C
```

### Problems

- Changes can happen from unexpected locations.
- Debugging becomes difficult.
- Concurrency can introduce race conditions.
- Data ownership becomes unclear.

### Better approach

Encapsulate state inside an appropriate owner and expose controlled operations.

---

## 6.3 Control Coupling

Control coupling occurs when one module passes information that determines the internal execution path of another module.

Example:

```cpp
void processPayment(int mode) {

    if (mode == 1) {
        // Card payment
    }
    else if (mode == 2) {
        // UPI payment
    }
}
```

The caller controls the internal decision through a flag.

This may be acceptable in small designs, but excessive mode flags often indicate poor separation of responsibilities.

### Visualisation

```text
        CALLER
           |
           | mode = 1
           v
      PAYMENT MODULE
           |
       +---+---+
       |       |
       v       v
     CARD     UPI
```

### Better approach

Use an explicit strategy or provider interface when the behaviour genuinely varies.

```cpp
class PaymentMethod {
public:
    virtual void pay() = 0;
    virtual ~PaymentMethod() = default;
};
```

Now different payment behaviours can be represented as separate implementations.

---

## 6.4 Stamp Coupling

Stamp coupling occurs when a module receives a large data structure but uses only a small portion of it.

Example:

```cpp
struct Student {
    string name;
    string email;
    string address;
    string phone;
    int age;
    double fee;
    string department;
};

void sendWelcomeEmail(Student student) {
    cout << student.email;
}
```

The function needs only an email address but receives the entire Student object.

### Visualisation

```text
        COMPLETE STUDENT OBJECT
       +------------------------+
       | Name                   |
       | Email                  | ----> USED
       | Address                |
       | Phone                  |
       | Age                    |
       | Fee                    |
       | Department             |
       +------------------------+
```

This can create unnecessary coupling to a large data structure.

### Better approach

Pass only what the operation genuinely needs, when that improves the design.

```cpp
void sendWelcomeEmail(const string& email);
```

However, passing a complete object can still be appropriate when the function logically requires the whole object or its behaviour.

---

## 6.5 Data Coupling

Data coupling occurs when modules communicate through the necessary data values or parameters.

Example:

```cpp
double calculateTax(double amount);
```

The function receives exactly the information required to perform its task.

### Visualisation

```text
MODULE A
   |
   | amount = 1000
   v
MODULE B
   |
   v
Tax Calculation
```

This is generally a simpler and more controlled form of coupling.

---

## 6.6 Message Coupling

Message coupling is commonly associated with object-oriented and message-oriented designs.

Components communicate through messages or well-defined public operations without directly accessing each other's internal data.

Example:

```text
StudentService
      |
      | PaymentRequest
      v
PaymentService
```

The sender communicates through an agreed message or interface.

The internal implementation remains hidden.

This can be particularly useful in distributed and event-driven systems.

### Important note

Different textbooks classify coupling in slightly different ways.

Some include external coupling and sequential coupling; others distinguish message coupling or data-structured coupling.

The key idea remains the same: understand how much internal knowledge and dependency one module has about another.

---

# 7. Types of Cohesion 📚

Now let's explore the traditional classifications of cohesion.

These describe how strongly the operations inside a module relate to one another.

We will move from weaker forms towards stronger forms.

## 7.1 Coincidental Cohesion 🚨

This occurs when unrelated tasks are grouped together without a meaningful common purpose.

Example:

```cpp
class Utility {

public:
    void calculateTax();
    void printStudentName();
    void compressImage();
    void sendEmail();

};
```

These operations have little conceptual relationship.

### Mental picture

A drawer containing a spoon, screwdriver, football, charging cable and shampoo.

Everything is together, but not for a meaningful reason. 😭

---

## 7.2 Logical Cohesion

Operations that perform logically similar categories of tasks are grouped together.

Example:

```cpp
class InputHandler {

public:
    void readKeyboardInput();
    void readMouseInput();
    void readFileInput();

};
```

The operations are grouped because they all handle input.

However, they may represent distinct responsibilities and may need different behaviour or dependencies.

---

## 7.3 Temporal Cohesion

Operations are grouped because they happen at the same time.

Example:

```cpp
void applicationStartup() {

    loadConfiguration();

    connectDatabase();

    initialiseLogging();

    loadPlugins();

}
```

These operations all occur during application startup.

They are grouped because of timing rather than necessarily sharing the same functional responsibility.

---

## 7.4 Procedural Cohesion

Operations are grouped because they must follow a particular sequence.

Example:

```text
1. Validate input
2. Read student information
3. Generate registration number
4. Display result
```

The operations are connected by execution order.

Their logical responsibilities may still be different.

---

## 7.5 Communicational Cohesion

Operations are grouped because they operate on the same data.

Example:

```cpp
class StudentRecordManager {

public:
    void readRecord();
    void updateRecord();
    void displayRecord();

};
```

All operations work with student records.

---

## 7.6 Sequential Cohesion

Operations are grouped because the output of one operation becomes the input of another.

Example:

```text
RAW INPUT
    |
    v
VALIDATION
    |
    v
NORMALISATION
    |
    v
STORAGE
```

Each step produces information required by the next.

---

## 7.7 Functional Cohesion ⭐

Functional cohesion occurs when all the operations inside a module contribute to one clearly defined task.

Example:

```cpp
class TaxCalculator {

public:
    double calculateTax(double income);

};
```

Its purpose is clear.

The module exists to calculate tax.

This is generally a strong form of cohesion.

---

## 7.8 Informational Cohesion

Informational cohesion occurs when a module groups several operations around the same data structure, with each operation providing a distinct service.

For example:

```cpp
class StudentRepository {

public:
    Student findById(int id);

    void save(const Student& student);

    void update(const Student& student);

    void remove(int id);

};
```

All operations are organised around student persistence.

Each operation has its own entry point.

This is commonly used when designing cohesive data abstractions.

### Cohesion summary

| Cohesion Type | Main Idea | General Design Quality |
|---|---|---|
| Coincidental | Unrelated tasks grouped together | Weak |
| Logical | Similar categories grouped together | Weak to moderate |
| Temporal | Tasks occur at the same time | Moderate |
| Procedural | Tasks follow a sequence | Moderate |
| Communicational | Tasks use the same data | Moderate to strong |
| Sequential | Output of one step feeds the next | Strong |
| Functional | Everything contributes to one task | Very strong |
| Informational | Multiple operations organised around one data abstraction | Strong |

These classifications are traditional teaching models, not an absolute numerical scoring system.

---

# 8. Coupling and Cohesion in Object-Oriented Programming 🧩

Let's connect the concepts with what we have already learned.

## 8.1 Encapsulation reduces inappropriate coupling

Remember Module 08?

We learned about:

- Private attributes.
- Public methods.
- Access control.
- Information hiding.

Encapsulation prevents other components from depending unnecessarily on internal representation.

Example:

```cpp
class BankAccount {

private:
    double balance = 0;

public:
    void deposit(double amount);

    double getBalance() const;
};
```

Other components cannot directly modify `balance`.

They must use the public operations.

This creates a controlled boundary.

## 8.2 Abstraction reduces implementation coupling

Remember Module 24?

We studied abstract classes and interfaces.

An interface lets a consumer depend on a contract instead of a specific implementation.

```cpp
class NotificationSender {
public:
    virtual void send(const string& message) = 0;

    virtual ~NotificationSender() = default;
};
```

Possible implementations:

```text
NotificationSender
       ^
       |
  +----+----+
  |         |
  v         v
Email      SMS
Sender     Sender
```

The consumer can work with the abstraction.

## 8.3 Composition supports cohesive design

Remember Module 21?

Composition allows us to construct larger objects from smaller objects with meaningful responsibilities.

Example:

```cpp
class StudentProfile {
    // Profile information
};

class AcademicRecord {
    // Academic information
};

class Student {
private:
    StudentProfile profile;
    AcademicRecord academicRecord;
};
```

The Student class contains objects representing distinct parts of the student's domain model.

However, composition alone does not guarantee high cohesion or low coupling.

The responsibilities and dependency relationships still need to be evaluated.

---

# 9. What Is a Dependency? 🔗

Now let's understand the third major concept.

A dependency exists when one software element relies on another element to perform some operation or provide some information.

Example:

```cpp
class StudentService {

public:
    void registerStudent(Database& database);
};
```

StudentService relies on Database to perform its work.

Therefore:

```text
StudentService
      |
      | depends on
      v
Database
```

The direction of dependency matters.

If many components depend on one unstable implementation, changes may spread across the system.

## 9.1 Dependency versus association

These concepts are related but different.

**Association** is a structural relationship between model elements.

**Dependency** describes a usage relationship in which changes to one element may affect another.

Example:

```cpp
class StudentService {

public:
    void generateReport(ReportGenerator& generator);
};
```

The service uses the generator as a method parameter.

This is a dependency.

A UML dependency is commonly shown using a dashed arrow pointing towards the supplier.

```text
StudentService - - - - > ReportGenerator
```

## 9.2 Dependency versus ownership

A dependency does not automatically mean ownership.

Consider:

```cpp
void printStudent(const Student& student);
```

The function uses a Student object but does not own it.

In C++, references and pointers can express non-owning relationships when used according to a clear lifetime contract.

In Java and Python, object references do not automatically express exclusive ownership.

In Rust, borrowing provides stronger compile-time rules for access and lifetime.

Always distinguish:

- Dependency.
- Association.
- Ownership.
- Lifetime.
- Data flow.

They answer different questions.

---

# 10. Dependency Graphs — Mapping the Connections 🕸️

A dependency graph represents how different software elements depend on one another.

Let's take a simple example.

```text
Presentation
     |
     v
Application
     |
     v
Domain
```

This can be represented as a directed graph.

A directed edge:

```text
A → B
```

means:

A depends on B.

### Graph example

```text
       +-------------+
       | Presentation|
       +-------------+
              |
              v
       +-------------+
       | Application |
       +-------------+
              |
              v
       +-------------+
       |   Domain    |
       +-------------+
```

Dependency graphs are useful for:

- Finding circular dependencies.
- Understanding change impact.
- Managing packages.
- Planning refactoring.
- Analysing build dependencies.
- Reviewing architecture.

## 10.1 Direct and indirect dependencies

A direct dependency exists when A directly uses B.

```text
A → B
```

An indirect dependency exists when A depends on B through another element.

```text
A → B → C
```

A depends directly on B and indirectly on C.

This distinction matters when evaluating the impact of architectural changes.

---

# 11. Circular Dependencies — The Dependency Nightmare 🔄

Imagine two modules.

Module A needs Module B.

Module B also needs Module A.

```text
       +---------+
       | Module A|
       +---------+
            |
            v
       +---------+
       | Module B|
       +---------+
            |
            +---------> Module A
```

This is a circular dependency.

## 11.1 Simple example

Imagine:

```text
StudentService → CourseService
CourseService  → StudentService
```

StudentService needs CourseService to enrol students.

CourseService needs StudentService to retrieve student information.

Now the two modules know about each other.

This can create:

- Difficult initialisation.
- Complicated testing.
- Package dependency cycles.
- Build problems in some ecosystems.
- Unclear ownership of responsibilities.
- Difficult refactoring.

## 11.2 Why circular dependencies are dangerous

Suppose you change StudentService.

CourseService may need to change.

Then StudentService may need another modification.

The system becomes difficult to reason about.

## 11.3 Breaking circular dependencies

There are several possible approaches.

### Approach A — Introduce a third abstraction

Instead of two modules depending on each other, introduce an interface or shared domain contract.

```text
StudentService ----+
                   |
                   v
             EnrolmentPort
                   ^
                   |
CourseService -----+
```

This is a conceptual illustration; actual dependency direction depends on where the contract is owned.

### Approach B — Introduce an intermediary service

```text
StudentService
       |
       v
EnrolmentService
       |
       v
CourseService
```

The intermediary coordinates the workflow.

### Approach C — Use events

```text
StudentService
       |
       | StudentRegistered
       v
   Event Broker
       |
       v
CourseNotificationHandler
```

The publisher does not need a direct dependency on every event consumer.

### Approach D — Reconsider responsibilities

Sometimes the actual problem is that two modules contain responsibilities that belong elsewhere.

Move the responsibility to the correct module.

### Important principle

Do not automatically solve every circular dependency by introducing an interface.

First understand why the dependency exists.

Then choose the simplest design that removes the unwanted cycle.

---

# 12. Dependency Direction — Who Should Depend on Whom? 🧭

Consider two possible designs.

### Design A

```text
Business Logic
      |
      v
Database Implementation
```

The business logic depends directly on a specific database technology.

Changing the persistence implementation may require modifying business logic.

### Design B

```text
Business Logic
      |
      v
Repository Interface
      ^
      |
Database Implementation
```

The business logic depends on a repository abstraction.

The database implementation satisfies the contract.

This is a common application of dependency inversion.

The important question is:

**Which part of the system should own the important policy and abstraction?**

Usually, high-level business rules should not be forced to depend directly on unstable low-level technical details.

---

# 13. Dependency Inversion Principle (DIP) 🔄

We briefly introduced DIP in Module 24.

Now we will understand it more deeply.

DIP is one of the five SOLID principles, formally studied in Module 37.

## 13.1 The two main rules

1. High-level modules should not depend directly on low-level modules; both should depend on abstractions.
2. Abstractions should not depend on implementation details; implementation details should depend on abstractions.

Let's understand the words.

### High-level module

A module containing important business rules or application policies.

Example:

`StudentRegistrationService`.

### Low-level module

A module implementing technical details.

Example:

`PostgreSQLStudentRepository`.

### Abstraction

A contract describing required behaviour.

Example:

`StudentRepository`.

## 13.2 Before DIP

```text
+--------------------------+
| StudentRegistration     |
+--------------------------+
             |
             v
+--------------------------+
| PostgreSQLRepository     |
+--------------------------+
```

The business logic knows the concrete persistence implementation.

## 13.3 After DIP

```text
       +-------------------------+
       | StudentRegistration    |
       +-------------------------+
                   |
                   v
       +-------------------------+
       | StudentRepository      |
       | Interface              |
       +-------------------------+
                   ^
                   |
          +--------+--------+
          |                 |
          v                 v
      PostgreSQL         SQLite
      Repository         Repository
```

Now the business logic depends on an abstraction.

Different implementations can satisfy that abstraction.

### C++ implementation

```cpp
#include <iostream>
#include <memory>
#include <string>

using namespace std;

class StudentRepository {
public:
    virtual void save(const string& name) = 0;

    virtual ~StudentRepository() = default;
};

class PostgreSQLRepository : public StudentRepository {
public:
    void save(const string& name) override {
        cout << "Saving " << name << " to PostgreSQL\n";
    }
};

class StudentRegistrationService {
private:
    StudentRepository& repository;

public:
    explicit StudentRegistrationService(
        StudentRepository& repository
    ) : repository(repository) {}

    void registerStudent(const string& name) {
        repository.save(name);
    }
};

int main() {

    PostgreSQLRepository repository;

    StudentRegistrationService service(repository);

    service.registerStudent("Aman");

    return 0;
}
```

The service uses the abstraction.

The concrete implementation is supplied from outside.

### Important distinction

DIP is a design principle.

Dependency Injection is a technique used to provide dependencies.

They are not the same thing.

---

# 14. Dependency Injection (DI) 💉

Dependency Injection means supplying an object's required dependencies from an external source rather than having the object construct all of them internally.

Let's understand the three common forms.

## 14.1 Constructor Injection

Dependencies are supplied through the constructor.

```cpp
class StudentService {

private:
    PaymentGateway& payment;

public:
    explicit StudentService(PaymentGateway& gateway)
        : payment(gateway) {}
};
```

Advantages:

- Required dependencies are explicit.
- The object can be constructed in a valid state.
- Testing is easier.
- Dependencies are visible in the class interface.

Constructor injection is often a strong default for required dependencies.

## 14.2 Setter Injection

Dependencies are supplied through a setter.

```cpp
class StudentService {

private:
    PaymentGateway* payment = nullptr;

public:
    void setPaymentGateway(PaymentGateway* gateway) {
        payment = gateway;
    }
};
```

Advantages:

- Supports optional or replaceable dependencies.

Disadvantages:

- The object may exist without a required dependency.
- Additional validation may be necessary.

## 14.3 Method Injection

A dependency is supplied directly to a method.

```cpp
class ReportService {

public:
    void generateReport(ReportFormatter& formatter) {
        // Use formatter
    }
};
```

Useful when a dependency is required only for one particular operation.

## 14.4 Comparison

| Injection Type | Where Dependency Is Supplied | Common Use |
|---|---|---|
| Constructor | Constructor | Required dependencies |
| Setter | Setter method | Optional or replaceable dependencies |
| Method | Method parameter | Operation-specific dependencies |

---

# 15. Dependency Injection Is Not the Same as a DI Container 🧰

This distinction is important.

Dependency Injection is a design technique.

A DI container is a tool that can automate dependency creation and resolution.

For example, in a large application:

```text
Application Startup
        |
        v
Dependency Container
        |
        +---- StudentRepository
        |
        +---- PaymentGateway
        |
        +---- NotificationSender
        |
        v
Construct Application Services
```

Frameworks may automatically create and supply dependencies.

Examples:

- Spring Dependency Injection.
- ASP.NET Core Dependency Injection.
- Angular Dependency Injection.
- Other framework-managed dependency containers.

You can use dependency injection without a container.

A manually constructed dependency is still dependency injection.

---

# 16. Dependency Inversion vs Dependency Injection ⚖️

| Dependency Inversion | Dependency Injection |
|---|---|
| Design principle | Implementation technique |
| Controls dependency direction | Supplies required dependencies |
| Encourages abstractions | Provides concrete implementations |
| Part of SOLID | Commonly used to implement DIP |

### Memory trick

DIP tells us **how dependencies should be organised**.

DI tells us **how dependencies can be supplied**.

---

# 17. Dependency Management Across Different Levels 🏗️

Dependencies exist at several levels.

Do not confuse them.

## 17.1 Object-level dependencies

One object uses another object.

Example:

```text
StudentService → PaymentGateway
```

## 17.2 Class-level dependencies

One class depends on another class's type or public contract.

## 17.3 Package-level dependencies

One package imports or uses another package.

Example:

```text
university.student → university.academic
```

## 17.4 Module-level dependencies

One software module depends on another module.

This may involve language modules, build modules or architectural modules.

## 17.5 Component-level dependencies

One architectural component requires capabilities provided by another component.

## 17.6 Service-level dependencies

One deployed service communicates with another service.

Example:

```text
Order Service → Payment Service
```

## 17.7 External dependencies

Your application depends on an external system or library.

Examples:

- Payment provider.
- Database driver.
- Logging library.
- Authentication provider.
- Cloud service.

### Dependency hierarchy

```text
          SOFTWARE DEPENDENCIES
                    |
       +------------+------------+
       |            |            |
       v            v            v
     CODE         PACKAGE       COMPONENT
       |            |            |
       v            v            v
    CLASS        MODULE         SERVICE
       |            |            |
       +------------+------------+
                    |
                    v
              EXTERNAL SYSTEMS
```

The exact categories depend on the architecture and ecosystem.

---

# 18. Package and Module Dependency Management 📦

Now let's connect architecture with actual programming tools.

A large software project contains many packages and libraries.

For example:

```text
University Application
       |
       +-- Student Module
       |
       +-- Payment Module
       |
       +-- Database Library
       |
       +-- Logging Library
       |
       +-- Authentication Library
```

Your build system must understand which packages are required.

## 18.1 C++ dependency management

Common tools:

- CMake.
- vcpkg.
- Conan.
- System package managers.

Example CMake:

```cmake
cmake_minimum_required(VERSION 3.20)

project(UniversitySystem)

find_package(fmt CONFIG REQUIRED)

add_executable(university
    main.cpp
)

target_link_libraries(university
    PRIVATE fmt::fmt
)
```

The project declares a dependency on the `fmt` library.

## 18.2 Java dependency management

Common tools:

- Maven.
- Gradle.

Example Maven dependency:

```xml
<dependency>
    <groupId>org.junit.jupiter</groupId>
    <artifactId>junit-jupiter</artifactId>
    <version>YOUR_SELECTED_VERSION</version>
    <scope>test</scope>
</dependency>
```

A real project should pin an appropriate version through its build configuration.

## 18.3 Python dependency management

Common tools:

- pip.
- uv.
- Poetry.
- PDM.

Example:

```text
fastapi
sqlalchemy
pytest
```

A project should use a reproducible dependency specification or lock file.

## 18.4 JavaScript and TypeScript

Common tools:

- npm.
- pnpm.
- Yarn.

Example:

```json
{
  "dependencies": {
    "express": "^5.0.0"
  }
}
```

The actual version should be selected and locked according to project policy.

## 18.5 C#

Common tools:

- NuGet.
- .NET SDK.
- Central Package Management.

Example:

```xml
<ItemGroup>
    <PackageReference Include="Microsoft.Extensions.Logging"
                      Version="YOUR_SELECTED_VERSION" />
</ItemGroup>
```

### Important principle

A dependency manager helps manage external libraries.

It does not automatically produce good software architecture.

A project can have perfectly managed package versions and still contain highly coupled, poorly organised code.

---

# 19. Version Constraints and Dependency Conflicts ⚠️

Imagine:

Your application requires Library A version 2.

Another library requires Library A version 3.

Now the dependency resolver must determine whether compatible versions can coexist.

This is a dependency conflict.

Common causes include:

- Incompatible version requirements.
- Breaking API changes.
- Conflicting transitive dependencies.
- Runtime compatibility.
- Native binary compatibility.

## 19.1 Direct dependency

A dependency explicitly declared by your project.

```text
Your Application
      |
      v
Library A
```

## 19.2 Transitive dependency

A dependency required by another dependency.

```text
Your Application
      |
      v
Library A
      |
      v
Library B
```

Your application may need Library B even though you never explicitly declared it.

## 19.3 Lock files

Lock files record resolved dependency versions and often related package integrity information.

Examples:

- `package-lock.json`.
- `pnpm-lock.yaml`.
- `poetry.lock`.
- `uv.lock`.
- Gradle dependency lock files.

They help make installations more reproducible.

### Professional rule

Do not randomly delete lock files to solve dependency errors.

Understand the conflict, inspect the dependency graph and make a controlled change.

---

# 20. Dependency Graph Analysis 🕵️

Professional developers need to understand not only which dependencies exist but also how they are connected.

Consider:

```text
          Application
               |
       +-------+-------+
       |               |
       v               v
    Student         Payment
       |               |
       v               v
    Database        Gateway
```

Questions:

1. Which component has the most dependencies?
2. Which component is depended on by many others?
3. Which component changes most frequently?
4. Are there dependency cycles?
5. Which components are difficult to test independently?
6. Which dependencies are external?

These questions help identify architectural risks.

## 20.1 Fan-in and fan-out

Two useful dependency metrics are fan-in and fan-out.

**Fan-in:** The number of other elements that depend on a particular element.

**Fan-out:** The number of other elements that a particular element depends on.

Example:

```text
       A ----+
       B ----+----> DATABASE
       C ----+
```

Database has high fan-in because many components depend on it.

Now:

```text
        STUDENT SERVICE
          /    |    \
         v     v     v
       DB   PAYMENT EMAIL
```

StudentService has fan-out of three in this simplified graph.

High fan-in can indicate a central or widely used component.

High fan-out can indicate a component with many dependencies.

Neither metric automatically means poor design.

They are signals for further investigation.

---

# 21. Dependency Stability and Stable Abstractions 📐

Some components change more frequently than others.

For example:

- User interface design may change frequently.
- Payment provider integrations may change.
- Business rules may change according to policy.
- Core domain concepts may remain relatively stable.

A design becomes risky when stable components depend heavily on unstable implementation details.

A useful design goal is to protect important policy from unnecessary changes in external technologies.

### Example

```text
UNSTABLE EXTERNAL DETAILS
          |
          v
    ADAPTER LAYER
          |
          v
   STABLE INTERFACE
          |
          v
     BUSINESS CORE
```

The business core depends on an abstraction.

Adapters connect that abstraction to external implementations.

This is a recurring idea in:

- Dependency Inversion.
- Hexagonal Architecture.
- Clean Architecture.
- Ports and Adapters.
- Plugin architectures.

## 21.1 Stable abstractions

An abstraction should describe meaningful behaviour that consumers genuinely need.

A bad abstraction simply repeats the details of one implementation.

For example:

```cpp
class PostgreSQLSpecificRepository {
public:
    virtual void executePostgresQuery() = 0;
};
```

This does not provide a useful database-independent contract.

A more domain-focused abstraction might be:

```cpp
class StudentRepository {
public:
    virtual void save(const Student& student) = 0;
    virtual optional<Student> findById(int id) = 0;

    virtual ~StudentRepository() = default;
};
```

The contract describes student persistence rather than exposing database-specific SQL operations.

---

# 22. Cohesive Modules and Domain Boundaries 🧩

A module should generally group related domain responsibilities.

Consider a university system.

A possible organisation:

```text
university/
│
├── student/
│   ├── Student
│   ├── StudentProfile
│   └── StudentService
│
├── academic/
│   ├── Course
│   ├── Enrolment
│   └── AcademicService
│
├── finance/
│   ├── Payment
│   ├── Invoice
│   └── FinanceService
│
└── notification/
    ├── Notification
    ├── EmailSender
    └── NotificationService
```

This is a starting organisational model.

A production design must also decide:

- Which module owns each data entity.
- Which module can change particular data.
- Which interfaces are public.
- Which dependencies are allowed.
- Which modules may be deployed independently.

### Domain-driven design connection

In Domain-Driven Design, a bounded context defines a boundary within which a particular domain model and its terminology have a consistent meaning.

A bounded context is not automatically a single class, package, database or microservice.

It is a domain modelling and organisational boundary.

We will not study full DDD in this module, but the connection is useful for understanding architectural boundaries.

---

# 23. Dependency Management in Distributed Systems 🌍

So far, we mostly discussed code-level dependencies.

But distributed systems introduce network dependencies.

Imagine:

```text
Order Service
      |
      v
Payment Service
      |
      v
External Payment Provider
```

What happens if the payment provider becomes unavailable?

A network dependency can fail even when both software components are correctly implemented.

Distributed dependencies introduce additional concerns:

- Timeouts.
- Retries.
- Circuit breakers.
- Idempotency.
- Authentication.
- Rate limits.
- Network latency.
- Partial failures.
- Message duplication.
- Eventual consistency.

## 23.1 Timeout

A timeout limits how long a component waits for a response.

Without timeouts, a service may wait unnecessarily for an unavailable dependency.

## 23.2 Retry

A retry repeats an operation after a failure.

Retries should be controlled.

Repeatedly retrying a non-idempotent payment operation can cause duplicate charges if the provider processed the first request but the response was lost.

## 23.3 Idempotency

An operation is idempotent when repeating the same operation under the same conditions has the same intended effect as performing it once.

For example, an idempotent payment request can use a unique idempotency key to prevent duplicate processing.

## 23.4 Circuit breaker

A circuit breaker temporarily stops requests to a dependency that is repeatedly failing.

Conceptually:

```text
NORMAL
   |
   | Repeated failures
   v
OPEN CIRCUIT
   |
   | Wait period
   v
HALF-OPEN
   |
   +---- Success ----> CLOSED
   |
   +---- Failure ----> OPEN
```

This can prevent a failing dependency from overwhelming the calling service.

These are distributed-system resilience techniques, not solutions to ordinary class-level coupling.

---

# 24. Refactoring — Improving Coupling and Cohesion 🔧

Refactoring means improving the internal structure of code without intentionally changing its externally observable behaviour.

Let's understand through an example.

## 24.1 Before refactoring

```cpp
class UniversityManager {

public:

    void registerStudent() {
        // Registration logic
    }

    void processPayment() {
        // Payment logic
    }

    void sendNotification() {
        // Notification logic
    }

    void calculateResult() {
        // Examination logic
    }

    void connectDatabase() {
        // Database logic
    }

};
```

This class has too many unrelated responsibilities.

## 24.2 After refactoring

```cpp
class StudentService {
public:
    void registerStudent();
};

class PaymentService {
public:
    void processPayment();
};

class NotificationService {
public:
    void sendNotification();
};

class ExaminationService {
public:
    void calculateResult();
};

class DatabaseConnection {
public:
    void connect();
};
```

Responsibilities are now separated.

However, we still need to control how these classes depend on one another.

Separating classes is only the first step.

## 24.3 Common refactoring techniques

| Technique | Purpose |
|---|---|
| Extract Class | Move unrelated responsibilities into another class |
| Extract Method | Separate a meaningful operation |
| Introduce Interface | Create an abstraction for a dependency |
| Dependency Injection | Supply dependencies externally |
| Replace Conditional with Polymorphism | Move varying behaviour into suitable implementations |
| Move Method | Put behaviour closer to the data or responsibility it belongs to |
| Introduce Parameter Object | Group related parameters into a meaningful object |
| Break Dependency Cycle | Remove circular module relationships |

Refactoring must be supported by tests.

Otherwise, structural changes can accidentally introduce behavioural defects.

---

# 25. Measuring Coupling and Cohesion 📊

There is no single universal formula that perfectly measures software design quality.

However, several metrics can help analyse dependencies.

## 25.1 Coupling Between Objects (CBO)

CBO measures the number of other classes to which a class is coupled.

A simplified conceptual form:

\[
CBO(C) = |\{X : C \text{ is coupled to } X\}|
\]

Example:

If StudentService depends on:

- StudentRepository.
- PaymentGateway.
- NotificationSender.
- CourseService.

Then its simplified CBO is 4.

The precise calculation depends on the metric definition and tool.

## 25.2 Afferent Coupling (Ca)

Afferent coupling measures how many external elements depend on a particular module.

Example:

```text
A ----+
B ----+----> DOMAIN MODULE
C ----+
```

The domain module has three incoming dependencies in this simplified example.

## 25.3 Efferent Coupling (Ce)

Efferent coupling measures how many external elements a module depends on.

Example:

```text
STUDENT MODULE
    |
    +----> DATABASE
    |
    +----> PAYMENT
    |
    +----> NOTIFICATION
```

Its simplified efferent coupling is 3.

## 25.4 Instability

A common package-level metric is:

\[
I = \frac{Ce}{Ca + Ce}
\]

Where:

- \(Ce\) = Efferent Coupling.
- \(Ca\) = Afferent Coupling.

Interpretation:

- \(I = 0\): No outgoing dependencies under this metric.
- \(I = 1\): No incoming dependencies under this metric.
- Intermediate values indicate a balance of incoming and outgoing dependencies.

If both Ca and Ce are zero, the expression is undefined; handle that case separately.

Instability is not the same as code quality.

A high value does not automatically mean poor design.

## 25.5 Abstractness

Another package metric is abstractness:

\[
A = \frac{N_a}{N_c}
\]

Where:

- \(N_a\) = Number of abstract classes and interfaces.
- \(N_c\) = Total classes in the package.

The exact counting rules depend on the metric implementation.

## 25.6 Distance from the Main Sequence

A commonly taught package-design metric is:

\[
D = |A + I - 1|
\]

It combines abstractness and instability.

A value near zero indicates proximity to the idealised main sequence in this particular model.

This metric is not a universal pass/fail test.

It is a heuristic and must be interpreted alongside real design context.

---

# 26. Multi-Language Engineering — Coupling and Cohesion in Different Languages 🌐

The principles are language-independent, but the mechanisms differ.

## 26.1 C++

Useful mechanisms:

- Classes.
- Abstract base classes.
- Templates.
- Concepts.
- Namespaces.
- Modules.
- Smart pointers.
- Dependency injection through constructors.

Example:

```cpp
class Logger {
public:
    virtual void log(const string& message) = 0;
    virtual ~Logger() = default;
};

class Application {
private:
    Logger& logger;

public:
    explicit Application(Logger& logger)
        : logger(logger) {}
};
```

C++ requires careful lifetime and ownership management when dependencies are passed through pointers and references.

## 26.2 Java

Useful mechanisms:

- Interfaces.
- Abstract classes.
- Packages.
- Modules.
- Constructor injection.
- Dependency injection frameworks.

Example:

```java
interface NotificationSender {
    void send(String message);
}

class EmailSender implements NotificationSender {
    @Override
    public void send(String message) {
        System.out.println(message);
    }
}

class StudentService {
    private final NotificationSender sender;

    StudentService(NotificationSender sender) {
        this.sender = sender;
    }
}
```

Java references and interfaces support implementation substitution.

## 26.3 Python

Useful mechanisms:

- Protocols.
- Abstract Base Classes.
- Constructor injection.
- Modules and packages.
- Duck typing.

Example:

```python
from typing import Protocol

class NotificationSender(Protocol):
    def send(self, message: str) -> None:
        ...

class StudentService:
    def __init__(self, sender: NotificationSender):
        self.sender = sender
```

Python Protocol provides structural typing support to static type checkers.

Runtime validation is a separate concern.

## 26.4 C#

Useful mechanisms:

- Interfaces.
- Abstract classes.
- Namespaces.
- Assemblies.
- Constructor injection.
- Built-in .NET dependency injection.

Example:

```csharp
public interface INotificationSender
{
    void Send(string message);
}

public class StudentService
{
    private readonly INotificationSender sender;

    public StudentService(INotificationSender sender)
    {
        this.sender = sender;
    }
}
```

## 26.5 JavaScript and TypeScript

TypeScript supports interface-based static typing.

```typescript
interface NotificationSender {
    send(message: string): void;
}

class StudentService {
    constructor(
        private readonly sender: NotificationSender
    ) {}
}
```

TypeScript interfaces are generally erased during compilation.

They do not automatically enforce runtime validation.

## 26.6 Kotlin

```kotlin
interface NotificationSender {
    fun send(message: String)
}

class StudentService(
    private val sender: NotificationSender
)
```

Kotlin supports constructor-based dependency injection naturally.

## 26.7 Swift

```swift
protocol NotificationSender {
    func send(_ message: String)
}

final class StudentService {
    private let sender: any NotificationSender

    init(sender: any NotificationSender) {
        self.sender = sender
    }
}
```

Swift protocols provide abstraction, and value/reference semantics should be considered when designing component boundaries.

## 26.8 Go

```go
type NotificationSender interface {
    Send(message string)
}

type StudentService struct {
    sender NotificationSender
}
```

Go interfaces are satisfied implicitly.

A type does not need to declare that it implements an interface.

## 26.9 Rust

```rust
trait NotificationSender {
    fn send(&self, message: &str);
}

struct StudentService<T: NotificationSender> {
    sender: T,
}
```

Rust uses traits and ownership rules rather than conventional class inheritance.

### Comparison

| Language | Abstraction Mechanism | Typical Dependency Technique |
|---|---|---|
| C++ | Abstract classes, concepts, templates | Constructor injection |
| Java | Interfaces and abstract classes | Constructor injection |
| Python | Protocols and ABCs | Constructor injection |
| C# | Interfaces and abstract classes | Constructor injection and DI container |
| TypeScript | Interfaces and structural types | Constructor injection |
| Kotlin | Interfaces and abstract classes | Constructor injection |
| Swift | Protocols | Initialiser injection |
| Go | Implicit interfaces | Struct construction |
| Rust | Traits and generics | Generic construction and ownership |

---

# 27. Professional Dependency Analysis Workflow 🕵️

In real software engineering, you should not refactor a system randomly.

Use a systematic process.

### Step 1 — Identify modules

List the major components and their responsibilities.

### Step 2 — Identify dependencies

Find imports, references, function calls and service communication.

### Step 3 — Build a dependency graph

Represent the relationships.

### Step 4 — Find dependency cycles

Look for circular dependencies.

### Step 5 — Examine cohesion

Determine whether each module contains related responsibilities.

### Step 6 — Examine coupling

Determine whether modules know too much about each other's implementation.

### Step 7 — Identify unstable dependencies

Check whether core business logic relies directly on unstable external details.

### Step 8 — Design improvements

Consider:

- Better boundaries.
- Interfaces.
- Dependency inversion.
- Dependency injection.
- Responsibility extraction.
- Event-driven communication.

### Step 9 — Refactor incrementally

Make small, controlled changes.

### Step 10 — Validate

Run:

- Unit tests.
- Integration tests.
- Static analysis.
- Build checks.
- Architecture checks.

### Step 11 — Document decisions

Record meaningful architectural changes in ADRs.

### Workflow visualisation

```text
       EXISTING SOFTWARE
               |
               v
       MODULE IDENTIFICATION
               |
               v
       DEPENDENCY ANALYSIS
               |
               v
       COUPLING / COHESION
               |
               v
       CYCLE DETECTION
               |
               v
       ARCHITECTURE IMPROVEMENT
               |
               v
          REFACTORING
               |
               v
       TESTING AND VALIDATION
               |
               v
       ARCHITECTURE REVIEW
               |
               v
         MAINTAINABLE SYSTEM
```

---

# 28. Practical Coding Laboratories 🧪

Complete these labs in order.

## Lab 01 — Identify Coupling

Create two classes where one directly depends on a concrete implementation.

**Deliverable:** `LAB-01-COUPLING-EXAMPLE.md`

## Lab 02 — Identify Cohesion

Create a poorly designed class containing unrelated responsibilities.

Then explain why it has weak cohesion.

**Deliverable:** `LAB-02-COHESION-ANALYSIS.md`

## Lab 03 — Improve Cohesion

Refactor the class into smaller classes with clearer responsibilities.

**Deliverable:** `LAB-03-COHESION-REFACTOR.md`

## Lab 04 — Coupling Classification

Create examples of:

- Content coupling.
- Common coupling.
- Control coupling.
- Stamp coupling.
- Data coupling.
- Message coupling.

**Deliverable:** `LAB-04-COUPLING-TYPES.md`

## Lab 05 — Cohesion Classification

Create examples of the traditional cohesion categories.

**Deliverable:** `LAB-05-COHESION-TYPES.md`

## Lab 06 — Interface-Based Dependency

Replace a concrete dependency with an interface or abstraction.

**Deliverable:** `LAB-06-INTERFACE-DEPENDENCY`

## Lab 07 — Constructor Injection

Implement constructor injection in C++ and Java or Python.

**Deliverable:** `LAB-07-CONSTRUCTOR-INJECTION`

## Lab 08 — Dependency Graph

Create a dependency graph for the University Management System.

**Deliverable:** `LAB-08-DEPENDENCY-GRAPH.puml`

## Lab 09 — Circular Dependency

Create two modules with a circular dependency.

Then refactor them to remove the cycle.

**Deliverable:** `LAB-09-CIRCULAR-DEPENDENCY.md`

## Lab 10 — Dependency Inversion

Create a business service that depends on a repository abstraction.

Provide two different repository implementations.

**Deliverable:** `LAB-10-DIP-IMPLEMENTATION`

## Lab 11 — Dependency Injection Comparison

Implement constructor, setter and method injection.

Compare their trade-offs.

**Deliverable:** `LAB-11-DI-COMPARISON.md`

## Lab 12 — External Dependency Management

Create a small application using at least one external library.

Document:

- Dependency declaration.
- Version selection.
- Locking strategy.
- Transitive dependencies.

**Deliverable:** `LAB-12-DEPENDENCY-MANAGEMENT.md`

## Lab 13 — Dependency Analysis

Calculate simplified fan-in and fan-out for a small project.

**Deliverable:** `LAB-13-DEPENDENCY-METRICS.md`

## Lab 14 — Refactoring

Refactor a large class into cohesive components.

**Deliverable:** `LAB-14-REFACTORING-REPORT.md`

## Lab 15 — Architecture Review

Review the complete system for coupling, cohesion and dependency direction.

**Deliverable:** `LAB-15-ARCHITECTURE-REVIEW.md`

---

# 29. Professional Engineering Assignment 💼

## Assignment ID: `STAGE-VI-M35-A01`

### Name: University Management System — Dependency and Modularity Audit

### Objective

Evaluate and improve the dependency structure of a University Management System.

### Required modules

1. Student Management.
2. Academic Management.
3. Finance Management.
4. Examination Management.
5. Notification Management.
6. Identity Management.

### Required tasks

**Task 1 — Cohesion Analysis**

Identify the responsibilities of each module.

Find unrelated responsibilities that should be moved.

**Task 2 — Coupling Analysis**

Identify direct, indirect and external dependencies.

**Task 3 — Dependency Graph**

Create a directed dependency graph.

**Task 4 — Circular Dependency Detection**

Identify and remove dependency cycles.

**Task 5 — Dependency Inversion**

Identify high-level business modules depending directly on low-level implementations.

Introduce appropriate abstractions.

**Task 6 — Dependency Injection**

Implement constructor injection for required dependencies.

**Task 7 — Refactoring**

Improve the system while preserving externally observable behaviour.

**Task 8 — Testing**

Write tests proving that the new design works.

### Required deliverables

```text
STAGE-VI-M35-A01/
│
├── README.md
│
├── MODULE_CATALOG.md
├── RESPONSIBILITY_MATRIX.md
├── COUPLING_ANALYSIS.md
├── COHESION_ANALYSIS.md
├── DEPENDENCY_GRAPH.md
├── CIRCULAR_DEPENDENCY_REPORT.md
├── DEPENDENCY_INVERSION_DESIGN.md
├── DEPENDENCY_INJECTION_DESIGN.md
├── REFACTORING_REPORT.md
├── TEST_REPORT.md
├── ARCHITECTURE_REVIEW.md
│
├── DIAGRAMS/
│   ├── before-dependency-graph.puml
│   └── after-dependency-graph.puml
│
├── ADR/
│   ├── ADR-001-module-boundaries.md
│   ├── ADR-002-dependency-direction.md
│   └── ADR-003-interface-design.md
│
└── src/
    ├── student/
    ├── academic/
    ├── finance/
    ├── examination/
    ├── notification/
    └── identity/
```

These are expected assignment deliverables, not files automatically created by this document.

### Evaluation criteria

| Category | Weight |
|---|---:|
| Responsibility Identification | 10% |
| Cohesion Analysis | 15% |
| Coupling Analysis | 15% |
| Dependency Graph | 10% |
| Circular Dependency Resolution | 10% |
| Dependency Inversion | 15% |
| Dependency Injection | 10% |
| Testing and Refactoring | 10% |
| Documentation | 5% |
| **Total** | **100%** |

---

# 30. Advanced Engineering Challenge 🔥

## Challenge ID: `STAGE-VI-M35-C01`

### Name: DHritii Companion OS — Dependency Architecture Audit

Design a dependency architecture for a modular AI companion platform.

Possible components:

- Conversation Management.
- AI Model Routing.
- Semantic Memory.
- Authentication.
- Voice Processing.
- Search.
- Tool Execution.
- Notification.
- File Management.
- Storage.

### Challenge A — Dependency Inventory

List the direct dependencies of every component.

### Challenge B — Dependency Graph

Create a directed graph representing all dependencies.

### Challenge C — Circular Dependency Analysis

Identify potential cycles.

For every cycle, explain why it exists and how you would remove it.

### Challenge D — Cohesion Audit

Evaluate whether each component has a clear responsibility.

### Challenge E — Coupling Audit

Find components that know too much about internal implementation details of other components.

### Challenge F — Dependency Inversion

Design abstractions for:

- AI provider integration.
- Memory storage.
- Notification delivery.
- Search providers.
- File storage.

### Challenge G — Dependency Injection

Explain how application startup supplies implementations to the relevant services.

### Challenge H — Failure Isolation

Evaluate what happens when:

- An AI provider becomes unavailable.
- Memory storage fails.
- Notification delivery fails.
- A background worker crashes.
- A network request times out.

### Challenge I — Architecture Decision Records

Create at least three ADRs:

1. Dependency direction.
2. Provider abstraction.
3. Module communication.

### Final challenge question

Should the Conversation Management component directly import the implementation of every AI provider?

Or should it depend on an AI model routing contract?

Design the dependency graph and justify your decision.

---

# 31. Technical Assessment 📝

## Section A — Fundamentals

1. Define coupling.
2. Define cohesion.
3. Differentiate coupling and cohesion.
4. Why is low unnecessary coupling desirable?
5. Why is high cohesion desirable?
6. What is a dependency?
7. Differentiate association and dependency.
8. What is a dependency graph?
9. What is a circular dependency?
10. Define direct and indirect dependency.

## Section B — Coupling

11. Explain content coupling.
12. Explain common coupling.
13. Explain control coupling.
14. Explain stamp coupling.
15. Explain data coupling.
16. Explain message coupling.
17. Why is common global data problematic?
18. How can interfaces reduce implementation coupling?

## Section C — Cohesion

19. Explain coincidental cohesion.
20. Explain logical cohesion.
21. Explain temporal cohesion.
22. Explain procedural cohesion.
23. Explain communicational cohesion.
24. Explain sequential cohesion.
25. Explain functional cohesion.
26. Explain informational cohesion.

## Section D — Dependency Management

27. Explain Dependency Inversion Principle.
28. Differentiate DIP and DI.
29. Explain constructor injection.
30. Explain setter injection.
31. Explain method injection.
32. What is a DI container?
33. Explain package dependencies.
34. Explain transitive dependencies.
35. What is a lock file?
36. Explain fan-in and fan-out.

## Section E — Advanced Design

37. Explain circular dependency resolution.
38. Explain stable abstractions.
39. Explain dependency direction.
40. How can event-driven communication reduce direct dependencies?
41. What is CBO?
42. Explain afferent and efferent coupling.
43. Calculate instability for Ca = 6 and Ce = 4.
44. What does a high fan-out value suggest?
45. How does refactoring improve modularity?
46. Why can too many abstractions be harmful?
47. Explain dependency failures in distributed systems.
48. What is the role of idempotency in retry mechanisms?

---

# 32. Professional Assessment 🤝

| Skill | Evidence |
|---|---|
| Responsibility Analysis | Clear module responsibilities |
| Coupling Analysis | Identified dependency relationships |
| Cohesion Analysis | Related responsibilities grouped together |
| Dependency Graph | Accurate dependency representation |
| Circular Dependency Resolution | Cycles identified and removed where appropriate |
| Dependency Inversion | Suitable abstractions introduced |
| Dependency Injection | Dependencies supplied correctly |
| Dependency Management | External packages controlled |
| Refactoring | Existing structure improved safely |
| Testing | Behaviour preserved and validated |
| Documentation | Technical reasoning recorded |
| Architecture Review | Design decisions defended |

---

# 33. Mastery and Progress Tracker 📊

| Learning Area | Status |
|---|---|
| Coupling Fundamentals | ⬜ Not Started |
| Cohesion Fundamentals | ⬜ Not Started |
| Coupling vs Cohesion | ⬜ Not Started |
| Types of Coupling | ⬜ Not Started |
| Types of Cohesion | ⬜ Not Started |
| Encapsulation and Coupling | ⬜ Not Started |
| Abstraction and Coupling | ⬜ Not Started |
| Dependency Fundamentals | ⬜ Not Started |
| Dependency Graphs | ⬜ Not Started |
| Direct and Indirect Dependencies | ⬜ Not Started |
| Circular Dependencies | ⬜ Not Started |
| Dependency Direction | ⬜ Not Started |
| Dependency Inversion | ⬜ Not Started |
| Dependency Injection | ⬜ Not Started |
| Constructor Injection | ⬜ Not Started |
| Setter Injection | ⬜ Not Started |
| Method Injection | ⬜ Not Started |
| Package Dependency Management | ⬜ Not Started |
| Version and Lock Management | ⬜ Not Started |
| Fan-in and Fan-out | ⬜ Not Started |
| Coupling Metrics | ⬜ Not Started |
| Distributed Dependencies | ⬜ Not Started |
| Refactoring | ⬜ Not Started |
| Multi-Language Implementation | ⬜ Not Started |
| Professional Assignment | ⬜ Not Started |
| Advanced Challenge | ⬜ Not Started |

### Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Coupling and Cohesion Analysed |
| L3 | Dependencies Refactored |
| L4 | Complex Dependency Structures Designed |
| L5 | Professional Architecture Quality Demonstrated |

---

# 34. Completion Criteria 🎓

Module 35 is complete when you can:

- [ ] Explain coupling and cohesion.
- [ ] Differentiate coupling from cohesion.
- [ ] Identify common forms of coupling.
- [ ] Identify common forms of cohesion.
- [ ] Analyse class and component dependencies.
- [ ] Build dependency graphs.
- [ ] Detect circular dependencies.
- [ ] Explain dependency direction.
- [ ] Apply Dependency Inversion Principle.
- [ ] Implement dependency injection.
- [ ] Differentiate DIP and DI.
- [ ] Manage external dependencies.
- [ ] Understand direct and transitive dependencies.
- [ ] Analyse fan-in and fan-out.
- [ ] Understand common coupling metrics.
- [ ] Recognise distributed dependency failures.
- [ ] Refactor poorly structured modules.
- [ ] Validate refactoring through tests.
- [ ] Complete `STAGE-VI-M35-A01`.
- [ ] Present and defend your dependency architecture.

---

# 35. Recommended Learning Resources 📖

- Martin Fowler — https://martinfowler.com/
- Refactoring Guru — https://refactoring.guru/
- Microsoft Dependency Injection — https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection
- CMake — https://cmake.org/
- Maven — https://maven.apache.org/
- Python Packaging — https://packaging.python.org/
- npm — https://docs.npmjs.com/
- Rust Cargo — https://doc.rust-lang.org/cargo/
- Google Testing Blog — https://testing.googleblog.com/

---

# 36. The Final Mental Model 🧠

Let's compress the entire module into one visual.

```text
                  SOFTWARE DESIGN QUALITY
                            |
             +--------------+--------------+
             |                             |
             v                             v
          COHESION                      COUPLING
             |                             |
             v                             v
       Related work                  Dependencies
       stays together                are controlled
             |                             |
             +--------------+--------------+
                            |
                            v
                    DEPENDENCY DESIGN
                            |
           +----------------+----------------+
           |                |                |
           v                v                v
       ABSTRACTION      INJECTION       DIRECTION
           |                |                |
           +----------------+----------------+
                            |
                            v
                   MODULAR ARCHITECTURE
                            |
                            v
                     REFACTORING
                            |
                            v
                  MAINTAINABLE SOFTWARE
```

## Golden Rules 🏆

1. Coupling measures dependency between software elements.
2. Cohesion measures how closely responsibilities inside a module relate.
3. Aim for low unnecessary coupling and high cohesion.
4. A dependency is not automatically a design defect.
5. Encapsulation protects internal representation.
6. Abstraction reduces dependence on concrete implementation details.
7. Avoid uncontrolled shared global state.
8. Avoid circular dependencies.
9. Make dependency direction intentional.
10. High-level business logic should not depend unnecessarily on unstable implementation details.
11. DIP is a design principle.
12. DI is a dependency-supply technique.
13. Constructor injection is a strong default for required dependencies.
14. A DI container is optional.
15. Package management and architectural dependency management are different concerns.
16. Lock files help reproduce dependency resolution.
17. Fan-in and fan-out are useful analysis signals.
18. Refactoring should preserve externally observable behaviour.
19. Tests are essential when restructuring dependencies.
20. Too many abstractions can make a system unnecessarily complicated.
21. Distributed dependencies introduce network failures and partial failure.
22. Good architecture makes change safer and more predictable.

---

# 37. Module Status 🚀

| Component | Status |
|---|---|
| Coupling Fundamentals | Documentation Complete |
| Cohesion Fundamentals | Documentation Complete |
| Coupling Classifications | Documentation Complete |
| Cohesion Classifications | Documentation Complete |
| Dependency Analysis | Documentation Complete |
| Dependency Graphs | Documentation Complete |
| Circular Dependency Management | Documentation Complete |
| Dependency Inversion | Documentation Complete |
| Dependency Injection | Documentation Complete |
| Package Dependency Management | Documentation Complete |
| Dependency Metrics | Documentation Complete |
| Distributed Dependencies | Documentation Complete |
| Refactoring | Documentation Complete |
| Multi-Language Engineering | Documentation Complete |
| Practical Laboratories | Pending Execution |
| Professional Assignment | Pending Execution |
| Advanced Engineering Challenge | Pending Execution |
| Mastery Assessment | Pending Execution |

---

# 38. Next Module Preview 🔭

## Module 36 — Software Architecture and Modular System Design 🏛️

We have learned how to organise components, define architectural boundaries, control dependencies and improve cohesion.

Now we are ready to combine these ideas into a more complete architectural design.

In Module 36, we will explore:

- Complete software architecture design.
- Architectural patterns and styles.
- Modular system decomposition.
- Domain-driven architecture.
- Bounded contexts.
- Application architecture.
- System integration.
- Cross-language architecture.
- Scalability and extensibility.
- Architecture documentation.
- Professional architecture design exercises.

The objective is to move from understanding individual architectural concepts to designing a complete modular software system.

**Final takeaway:** High-quality software is not created merely by writing classes that work; it is created by organising responsibilities, controlling dependencies and making every connection understandable. 🧠🔗
