# Module 41 — Dependency Injection, Inversion of Control and Modular Design 💉

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VII:** Professional Design 🏛️  
> **Module:** 41 of 48 📚  
> **Technical Track:** Dependency architecture, inversion of control, object composition and modular software design. ⚙️  
> **Professional Track:** Enterprise application construction, component integration, testing, maintainability and architecture governance. 🤝  
> **Training Progression:** L2 → L3 🚀

---

# 0. Welcome to the Software Architecture Control Room! 🏗️

Imagine you are building an AI-powered university management application. 🏫

Your application contains:

- Student management.
- Authentication.
- Database access.
- Payment processing.
- Notifications.
- Examination services.
- File storage.
- AI services.

Every component needs help from other components to perform its job.

For example:

A `StudentService` needs a database repository to retrieve student records.

A `PaymentService` needs a payment gateway.

A `NotificationService` needs an email or messaging provider.

A `ReportService` needs data from multiple services.

These relationships are called **dependencies**. 🔗

And here is the problem:

What happens if every class creates all the objects it needs by itself?

What happens if changing your database requires rewriting ten different classes?

What happens if you cannot test a payment service without connecting to a real payment gateway?

That is exactly what this module addresses.

## 0.1 Our mission

By the end of this module, you should understand how to:

1. Identify dependencies between software components.
2. Recognise tight coupling and its problems.
3. Apply the Dependency Inversion Principle.
4. Understand Inversion of Control.
5. Implement Dependency Injection.
6. Compare constructor, setter and method injection.
7. Use dependency injection containers.
8. Manage service lifetimes and scopes.
9. Design composition roots.
10. Build modular applications.
11. Test components using injected dependencies.
12. Apply these techniques across multiple programming languages.

Our central objective:

**Components should depend on stable contracts, while the application controls how concrete implementations are connected.** 🧠

---

# PART I — UNDERSTANDING DEPENDENCIES

# 1. What Is a Dependency? 🔗

Let's begin with something simple.

Imagine a mobile phone.

It needs:

- A battery.
- A display.
- A processor.
- A storage device.

The phone cannot function properly without these components.

Similarly, a software object may need other objects to perform its work.

### Example

```python
class StudentService:

    def __init__(self, database):
        self.database = database

    def get_student(self, student_id):
        return self.database.find(student_id)
```

Here:

`StudentService` needs `database` to retrieve student records.

Therefore:

```text
StudentService
      |
      | depends on
      v
Database
```

The database is a dependency of the service.

## 1.1 Formal definition

A dependency is a relationship in which one software component relies on another component, service, abstraction or resource to perform its responsibilities.

Examples include:

- A class depending on another class.
- A service depending on an interface.
- A module importing another module.
- An application depending on an external API.
- A function receiving another function as an argument.

## 1.2 Real-world dependency examples

| Component | Dependency |
|---|---|
| StudentService | StudentRepository |
| PaymentService | PaymentGateway |
| EmailService | SMTP provider |
| AuthenticationService | Token provider |
| ReportGenerator | DataRepository |
| AIService | ModelProvider |
| FileManager | StorageProvider |

A dependency is not automatically bad.

Software systems need dependencies.

The real problem is **uncontrolled, unnecessary or overly concrete dependencies**.

---

# 2. Understanding Coupling 🧩

Before learning Dependency Injection, we need to understand coupling.

Imagine two students working on a project.

Student A cannot make any changes unless Student B approves them.

Student B cannot finish their work without Student A.

They are highly dependent on each other.

In software, this situation is called tight coupling.

## 2.1 Tight coupling

Two components are tightly coupled when their implementation or behaviour depends strongly on each other.

Example:

```python
class MySQLDatabase:

    def save(self, data):
        print("Saving data to MySQL")


class StudentService:

    def __init__(self):
        self.database = MySQLDatabase()

    def register(self, student):
        self.database.save(student)
```

Problem:

`StudentService` directly creates `MySQLDatabase`.

It is now closely connected to that particular implementation.

### Visualisation

```text
       STUDENT SERVICE
              |
              |
              v
        MYSQL DATABASE
```

Suppose you want to switch to PostgreSQL.

You may need to modify `StudentService`.

Suppose you want to use an in-memory database for testing.

You may need to modify it again.

Suppose you want a remote database service.

More changes.

Your service is becoming dependent on implementation details.

## 2.2 Loose coupling

Loose coupling means reducing unnecessary dependencies between components.

Consider this design:

```python
class StudentService:

    def __init__(self, database):
        self.database = database

    def register(self, student):
        self.database.save(student)
```

Now the service receives its database dependency instead of constructing it internally.

```text
           STUDENT SERVICE
                  |
                  v
            DATABASE CONTRACT
                  |
        +---------+---------+
        |                   |
        v                   v
   MYSQL DATABASE     POSTGRES DATABASE
```

The service can work with different implementations as long as they satisfy the required contract.

## 2.3 Tight coupling versus loose coupling

| Tight Coupling | Loose Coupling |
|---|---|
| Direct dependence on concrete classes | Dependence on suitable abstractions |
| Changes can spread across components | Implementations can be replaced more easily |
| Testing may require real dependencies | Dependencies can be substituted |
| Less flexibility | Greater flexibility |
| Can be difficult to extend | Often easier to extend |
| Can create fragile architecture | Supports modular architecture |

### Important clarification

Loose coupling does not mean zero coupling.

Components still depend on contracts, data formats and behaviour.

The goal is to manage dependencies intelligently, not eliminate every relationship.

---

# PART II — THE DEPENDENCY INVERSION PRINCIPLE

# 3. Dependency Inversion Principle (DIP) 🔄

This is one of the most important concepts in professional object-oriented design.

DIP is the **D** in SOLID.

## 3.1 First understand high-level and low-level modules

Imagine a university application.

The high-level module contains business logic.

For example:

`StudentRegistrationService`

The low-level module handles technical details.

For example:

`MySQLStudentRepository`

```text
HIGH-LEVEL
     |
     v
BUSINESS LOGIC
     |
     v
LOW-LEVEL
     |
     v
DATABASE ACCESS
```

In a tightly coupled design, high-level business logic directly depends on low-level implementation details.

This means changing a technical detail can affect business logic.

## 3.2 What does Dependency Inversion mean?

The Dependency Inversion Principle states:

1. High-level modules should not depend on low-level modules. Both should depend on abstractions.
2. Abstractions should not depend on details. Details should depend on abstractions.

Let's translate that into normal language. 😄

Your business logic should not care whether student data comes from:

- MySQL.
- PostgreSQL.
- SQLite.
- MongoDB.
- A remote API.
- An in-memory test repository.

It should care about the operations it needs.

For example:

```text
        HIGH-LEVEL MODULE
        StudentService
                |
                v
         REPOSITORY CONTRACT
                ^
                |
        LOW-LEVEL MODULE
        MySQLRepository
```

Notice the direction.

Both depend on the abstraction.

## 3.3 Before and after DIP

### ❌ Before DIP

```text
StudentService
      |
      v
MySQLRepository
```

Business logic depends directly on the database implementation.

### ✅ After DIP

```text
             StudentService
                    |
                    v
             Repository Interface
                    ^
                    |
              MySQLRepository
```

The concrete implementation follows the abstraction.

## 3.4 Python implementation

### Step 1 — Define the abstraction

```python
from abc import ABC, abstractmethod


class StudentRepository(ABC):

    @abstractmethod
    def save(self, student):
        pass

    @abstractmethod
    def find(self, student_id):
        pass
```

### Step 2 — Implement the abstraction

```python
class MySQLStudentRepository(StudentRepository):

    def save(self, student):
        print("Saving student to MySQL")

    def find(self, student_id):
        return {"id": student_id, "name": "Aman"}
```

Another implementation:

```python
class InMemoryStudentRepository(StudentRepository):

    def __init__(self):
        self.students = {}

    def save(self, student):
        self.students[student["id"]] = student

    def find(self, student_id):
        return self.students.get(student_id)
```

### Step 3 — Business logic depends on the abstraction

```python
class StudentService:

    def __init__(self, repository: StudentRepository):
        self.repository = repository

    def register(self, student):
        self.repository.save(student)

    def get_student(self, student_id):
        return self.repository.find(student_id)
```

### Step 4 — Connect the implementation

```python
repository = MySQLStudentRepository()

service = StudentService(repository)

service.register({
    "id": 101,
    "name": "Aman"
})
```

We can replace the database implementation:

```python
repository = InMemoryStudentRepository()

service = StudentService(repository)
```

The business logic does not need to be rewritten.

## 3.5 Why is this called inversion?

Normally, beginners imagine:

```text
Business Logic → Database Implementation
```

DIP changes the dependency relationship:

```text
Business Logic → Abstraction ← Database Implementation
```

The direction of dependency has changed.

This is dependency inversion.

## 3.6 DIP does not mean every class needs an interface

This is important.

You should not create an interface for every single class just because SOLID exists.

For example:

A simple mathematical helper may not need an abstraction.

An interface is useful when it creates a meaningful boundary, supports substitution, isolates volatile details or improves testing.

**Golden rule:** Abstract where there is a real design benefit, not merely to increase the number of files.

---

# PART III — INVERSION OF CONTROL

# 4. Inversion of Control (IoC) 🎛️

Now we reach another major concept.

Imagine you order food from a restaurant.

You do not:

1. Build the kitchen.
2. Hire the chef.
3. Purchase the cooking equipment.
4. Prepare every ingredient.
5. Manage the restaurant.

You simply place your order.

The restaurant manages the internal process.

This is a useful analogy for Inversion of Control.

## 4.1 Traditional control flow

Suppose a class creates and manages its own dependencies.

```python
class StudentService:

    def __init__(self):
        self.database = MySQLDatabase()
```

The service controls:

- Which database is created.
- When it is created.
- How it is connected.

```text
STUDENT SERVICE
       |
       v
CREATES DATABASE
       |
       v
USES DATABASE
```

## 4.2 Inverted control flow

Now suppose an external application component creates the database and supplies it.

```python
database = MySQLDatabase()

service = StudentService(database)
```

The service no longer controls dependency creation.

An external component controls assembly.

```text
       APPLICATION COMPOSITION
                  |
          +-------+-------+
          |               |
          v               v
      DATABASE        STUDENT SERVICE
          |               ^
          +---------------+
              INJECTION
```

The control over object construction has moved outside the dependent class.

## 4.3 Definition

Inversion of Control is a broad software design principle in which a component delegates some control over its execution, dependencies or lifecycle to an external mechanism.

The external mechanism might be:

- A dependency injection container.
- A framework.
- An event loop.
- A plugin host.
- A callback mechanism.
- A workflow engine.

IoC is broader than Dependency Injection.

## 4.4 The Hollywood Principle 🎬

A famous way to describe IoC is:

**"Don't call us, we'll call you."**

Imagine joining a film production.

You do not decide when every scene happens.

The director calls you when your scene is needed.

Similarly, a framework may call your code at the appropriate time.

Example:

```python
class PaymentHandler:

    def process(self, payment):
        print("Processing payment")


framework = PaymentHandler()

framework.process({"amount": 500})
```

The example itself is simple, but the broader idea appears in frameworks that invoke your registered handlers, controllers or callbacks.

## 4.5 IoC versus DIP

These are related but different concepts.

| DIP | IoC |
|---|---|
| A design principle | A broader control-flow principle |
| Focuses on dependency direction | Focuses on who controls execution or object management |
| High-level and low-level modules depend on abstractions | Control is delegated to an external mechanism |
| Can be implemented without a DI container | Can be implemented through DI, frameworks, events and callbacks |

### Important

You can apply DIP without a dependency injection framework.

You can also use IoC in a framework without necessarily having a well-designed dependency architecture.

They are not synonyms.

---

# PART IV — DEPENDENCY INJECTION

# 5. What Is Dependency Injection? 💉

Now let's connect everything.

Imagine a student needs a textbook.

There are two possible approaches.

### Approach A — The student manufactures the textbook

The student builds the paper, prints every page and binds the book.

That is unnecessary responsibility.

### Approach B — Someone supplies the textbook

The student simply receives the textbook and studies.

This is dependency injection.

## 5.1 Definition

Dependency Injection is a technique in which an object receives the dependencies it needs from an external source instead of constructing those dependencies internally.

**Core idea: Do not make a class build everything it needs; provide its dependencies from outside.**

## 5.2 Before Dependency Injection

```python
class EmailService:

    def send(self, message):
        print("Sending email:", message)


class RegistrationService:

    def __init__(self):
        self.email_service = EmailService()

    def register(self):
        self.email_service.send("Registration successful")
```

Problem:

`RegistrationService` creates its own `EmailService`.

It cannot easily replace the email implementation.

## 5.3 After Dependency Injection

```python
class RegistrationService:

    def __init__(self, email_service):
        self.email_service = email_service

    def register(self):
        self.email_service.send("Registration successful")
```

Now we inject the dependency:

```python
email = EmailService()

registration = RegistrationService(email)

registration.register()
```

The class receives what it needs.

## 5.4 Visual comparison

```text
WITHOUT DI
===========

RegistrationService
        |
        v
  Creates EmailService
        |
        v
    Uses EmailService


WITH DI
=======

       APPLICATION
             |
             v
       Creates EmailService
             |
             v
       RegistrationService
             |
             v
       Receives EmailService
             |
             v
       Uses EmailService
```

## 5.5 Why is DI useful?

It provides several benefits.

| Benefit | Explanation |
|---|---|
| Loose coupling | Classes do not create concrete dependencies internally |
| Testability | Fake dependencies can be injected |
| Flexibility | Implementations can be replaced |
| Maintainability | Dependency creation is centralised |
| Reusability | Components can work in different application contexts |
| Extensibility | New implementations can satisfy existing contracts |

But DI does not automatically guarantee good architecture.

You still need good abstractions and appropriate dependency boundaries.

---

# PART V — TYPES OF DEPENDENCY INJECTION

# 6. The Three Major Injection Techniques 💉

There are three commonly taught forms of Dependency Injection:

1. Constructor Injection.
2. Setter Injection.
3. Method Injection.

Let's understand each one.

## 6.1 Constructor Injection

The dependency is supplied through the constructor.

```python
class StudentService:

    def __init__(self, repository):
        self.repository = repository
```

Usage:

```python
service = StudentService(repository)
```

### Visualisation

```text
       CREATE OBJECT
             |
             v
       CONSTRUCTOR
             |
             v
       INJECT DEPENDENCY
             |
             v
       OBJECT READY
```

### Advantages

- Required dependencies are explicit.
- Object can be valid immediately after construction.
- Easy to test.
- Supports immutability of dependency references in languages that provide it.
- Makes dependency requirements visible.

### Disadvantages

- Constructors can become large if a class has too many dependencies.
- Complex construction may require a factory or composition mechanism.

### Best use

Use constructor injection as the normal default for required dependencies.

---

## 6.2 Setter Injection

The dependency is supplied after object creation through a setter method.

```python
class StudentService:

    def __init__(self):
        self.repository = None

    def set_repository(self, repository):
        self.repository = repository
```

Usage:

```python
service = StudentService()

service.set_repository(repository)
```

### Visualisation

```text
       CREATE OBJECT
             |
             v
       OBJECT EXISTS
             |
             v
       CALL SETTER
             |
             v
       DEPENDENCY INJECTED
```

### Advantages

- Dependencies can be optional.
- Dependencies can sometimes be changed later.
- Useful for configuration or optional capabilities.

### Disadvantages

- The object may temporarily exist without a required dependency.
- Methods can be called before configuration is complete.
- Dependency requirements are less obvious.

### Best use

Use setter injection for genuinely optional or replaceable dependencies.

Do not use it casually for essential dependencies.

---

## 6.3 Method Injection

The dependency is supplied directly to the method that needs it.

```python
class ReportService:

    def generate(self, repository):
        students = repository.get_all()

        print(students)
```

Usage:

```python
report_service = ReportService()

report_service.generate(repository)
```

### Visualisation

```text
       OBJECT
          |
          v
      CALL METHOD
          |
          v
    PASS DEPENDENCY
          |
          v
    METHOD EXECUTES
```

### Advantages

- Dependency is needed only during one operation.
- Avoids storing temporary dependencies.
- Useful for operation-specific services.

### Disadvantages

- Repeated method calls may require repeatedly passing the dependency.
- Can create verbose method signatures.

### Best use

Use method injection when only a particular operation requires the dependency.

---

# 7. Comparing the Three Injection Techniques ⚖️

| Feature | Constructor | Setter | Method |
|---|---|---|---|
| Injection time | Object creation | After creation | Method invocation |
| Required dependency | Excellent fit | Less suitable | Suitable for operation-specific needs |
| Optional dependency | Possible | Good fit | Good fit |
| Object validity | Can guarantee required dependencies | May be incomplete initially | Depends on method call |
| Dependency visibility | High | Medium | High for that operation |
| Common default | Preferred | Selectively used | Operation-specific |

### Practical recommendation

- Required dependencies → Constructor Injection.
- Optional dependencies → Setter Injection where appropriate.
- Operation-specific dependencies → Method Injection.

---

# PART VI — DEPENDENCY INJECTION VERSUS DEPENDENCY LOOKUP

# 8. Injection and Service Locator Are Not the Same 🔍

This is a useful professional distinction.

## 8.1 Dependency Injection

An object receives its dependency directly.

```python
class ReportService:

    def __init__(self, repository):
        self.repository = repository
```

The dependency is explicit.

## 8.2 Service Locator

An object asks a central registry to find its dependency.

```python
class ServiceLocator:

    services = {}

    @classmethod
    def register(cls, name, service):
        cls.services[name] = service

    @classmethod
    def get(cls, name):
        return cls.services[name]
```

Usage:

```python
class ReportService:

    def generate(self):
        repository = ServiceLocator.get("repository")

        return repository.get_all()
```

The service retrieves its own dependency.

## 8.3 Comparison

| Dependency Injection | Service Locator |
|---|---|
| Dependencies are supplied externally | Dependencies are retrieved internally |
| Usually explicit | Often hidden |
| Easier to inspect required dependencies | Dependencies may be difficult to discover |
| Supports clear construction contracts | Central registry can become global state |
| Often preferred for application services | Can be useful in controlled infrastructure scenarios |

Service Locator is not automatically invalid, but excessive use can hide dependencies and make testing harder.

---

# PART VII — DEPENDENCY INJECTION CONTAINERS

# 9. What Is a DI Container? 📦

So far, we have manually created dependencies.

For a small application, that is fine.

But imagine a real application containing hundreds of services.

You might have:

- AuthenticationService.
- UserService.
- StudentService.
- TeacherService.
- PaymentService.
- NotificationService.
- FileService.
- AIService.
- MemoryService.
- ReportService.

Each service may need other services.

Manually connecting everything can become complicated.

This is where a Dependency Injection Container helps.

## 9.1 Definition

A Dependency Injection Container is a mechanism that manages object construction and dependency resolution according to configured registrations or rules.

It can:

- Register implementations.
- Resolve dependencies.
- Construct object graphs.
- Manage service lifetimes.
- Dispose managed resources where supported.
- Detect certain configuration errors.

## 9.2 Architecture

```text
                  APPLICATION
                       |
                       v
                DI CONTAINER
                       |
          +------------+------------+
          |            |            |
          v            v            v
      DATABASE       EMAIL        PAYMENT
      SERVICE        SERVICE       SERVICE
          |            |            |
          +------------+------------+
                       |
                       v
                BUSINESS SERVICES
```

The container constructs the required object graph.

## 9.3 Object graph

An object graph represents objects and their dependency relationships.

Example:

```text
                StudentService
                       |
                       v
               StudentRepository
                       |
                       v
                DatabaseConnection
                       |
                       v
                  SQL DRIVER
```

Another service may share the repository:

```text
                ReportService
                       |
                       v
               StudentRepository
```

A container can manage the construction and reuse of these objects according to the chosen lifetime.

## 9.4 Manual Dependency Injection

```python
repository = InMemoryStudentRepository()

student_service = StudentService(repository)

report_service = ReportService(repository)
```

This is already Dependency Injection.

You do not need a framework or container to use DI.

## 9.5 Container-based injection

A simplified educational container:

```python
class Container:

    def __init__(self):
        self.registrations = {}

    def register(self, name, factory):
        self.registrations[name] = factory

    def resolve(self, name):
        factory = self.registrations[name]

        return factory(self)
```

Registration:

```python
container = Container()

container.register(
    "repository",
    lambda c: InMemoryStudentRepository()
)

container.register(
    "student_service",
    lambda c: StudentService(
        c.resolve("repository")
    )
)
```

Resolution:

```python
service = container.resolve("student_service")
```

This is a simplified demonstration.

A production container needs more features, including lifecycle management, scope handling, error reporting, cycle detection and resource disposal.

---

# PART VIII — SERVICE LIFETIMES

# 10. Transient, Singleton and Scoped Services ⏳

This is one of the most important topics in dependency injection frameworks.

Imagine an application needs to create objects.

Should it:

- Create a new object every time?
- Reuse one object everywhere?
- Create one object per user request?

These are service lifetime decisions.

## 10.1 Transient Lifetime

A transient service creates a new instance each time it is resolved.

```text
REQUEST A → OBJECT 1

REQUEST B → OBJECT 2

REQUEST C → OBJECT 3
```

Example:

```python
class TemporaryFormatter:
    pass
```

Every resolution can produce a different instance.

### Use cases

- Lightweight stateless services.
- Temporary formatting helpers.
- Short-lived processing objects.
- Objects that should not share internal mutable state.

### Advantages

- Independent instances.
- Reduced accidental shared state.
- Simple lifecycle.

### Risks

- Excessive object creation.
- Resource overhead.
- Incorrect handling of disposable dependencies.

---

## 10.2 Singleton Lifetime

A singleton registration generally provides one shared instance within the lifetime and scope of the container or application host.

```text
REQUEST A ──┐
            |
REQUEST B ──┼──> SHARED OBJECT
            |
REQUEST C ──┘
```

Example:

```python
class ApplicationConfiguration:

    def __init__(self):
        self.environment = "production"
```

### Use cases

- Immutable configuration.
- Shared caches with suitable concurrency control.
- Stateless application-wide services.
- Shared metadata providers.

### Advantages

- Avoids repeated construction.
- Supports shared state when intentionally designed.
- Useful for application-wide infrastructure.

### Risks

- Shared mutable state.
- Concurrency bugs.
- Memory retention.
- Hidden global dependencies.
- Capturing shorter-lived dependencies incorrectly.

### Critical warning ⚠️

A singleton service must be designed for concurrent access if multiple threads or requests can use it simultaneously.

Singleton does not automatically mean thread-safe.

Also, a singleton in one application process is not a globally unique object across all servers or machines.

---

## 10.3 Scoped Lifetime

A scoped service creates one instance within a defined scope.

In web applications, a common scope is one HTTP request.

```text
             APPLICATION
                  |
          +-------+-------+
          |               |
          v               v
       REQUEST A       REQUEST B
          |               |
          v               v
       OBJECT A         OBJECT B
          |               |
          v               v
      SHARED WITH      SHARED WITH
      SERVICES IN      SERVICES IN
      REQUEST A        REQUEST B
```

Each request receives its own scoped instance.

### Use cases

- Database contexts.
- Request-specific services.
- Per-operation state.
- Unit-of-work implementations.

### Advantages

- Shared within one scope.
- Isolated between scopes.
- Useful for request-level resources.

### Risks

- Using a scoped dependency from a singleton incorrectly.
- Retaining a scoped object beyond its intended lifetime.
- Creating scopes without disposing them.

---

# 11. Lifetime Comparison Table ⚖️

| Feature | Transient | Scoped | Singleton |
|---|---|---|---|
| Instance creation | Every resolution | Once per scope | Once per container/host lifetime |
| Sharing | Usually not shared | Shared inside scope | Shared across scopes |
| Typical use | Lightweight helper | Request-specific service | Shared application service |
| State sharing | Usually minimal | Scope-local | Application-wide |
| Concurrency concern | Depends on instance use | Depends on scope use | Often significant |
| Main risk | Excessive allocation | Scope misuse | Shared-state bugs |

## 11.1 A practical example

Suppose a web application receives three requests.

```text
REQUEST 1
    |
    +---- Transient A
    |
    +---- Scoped A
    |
    +---- Singleton X


REQUEST 2
    |
    +---- Transient B
    |
    +---- Scoped B
    |
    +---- Singleton X


REQUEST 3
    |
    +---- Transient C
    |
    +---- Scoped C
    |
    +---- Singleton X
```

The transient instances differ.

The scoped instances differ between requests.

The singleton instance is reused.

This is the conceptual behaviour. Exact scope boundaries depend on the container and application host.

---

# PART IX — CAPTIVE DEPENDENCIES AND LIFETIME SAFETY

# 12. What Is a Captive Dependency? 🚨

Imagine a singleton service receives a scoped service in its constructor.

The singleton lives for the entire application lifetime.

The scoped service is supposed to live only within a particular request.

What happens if the singleton keeps the scoped service?

It may retain an object beyond its intended lifetime.

This is called a captive dependency problem.

## 12.1 Visualisation

```text
           SINGLETON SERVICE
                  |
                  v
            SCOPED SERVICE
                  |
                  v
             REQUEST DATA
```

The scoped dependency has effectively been captured by the longer-lived singleton.

## 12.2 Why is this dangerous?

Possible problems:

- Request data may leak across users.
- A database context may be used outside its scope.
- Concurrent requests may access the same state.
- Resources may not be disposed at the correct time.
- Memory may remain retained longer than intended.

## 12.3 Lifetime safety rule

A useful default rule:

**A longer-lived service should not directly retain a shorter-lived dependency unless the lifecycle is explicitly managed and the design is safe.**

A singleton may create an explicit scope when needed, provided that it correctly manages that scope and its disposal.

In .NET, scoped services should generally be resolved inside an appropriate scope rather than directly injected into a singleton.

---

# PART X — THE COMPOSITION ROOT

# 13. What Is a Composition Root? 🧱

Imagine assembling a computer.

You have:

- CPU.
- RAM.
- Storage.
- Motherboard.
- Power supply.

Somewhere, all components must be connected.

The location where application dependencies are assembled is called the composition root.

## 13.1 Definition

The Composition Root is the specific part of an application where dependencies are configured, constructed and connected.

It is commonly located near the application's entry point or framework startup configuration.

## 13.2 Example

```python
def main():

    repository = InMemoryStudentRepository()

    student_service = StudentService(repository)

    application = UniversityApplication(
        student_service
    )

    application.run()


if __name__ == "__main__":
    main()
```

The `main()` function connects the components.

This is a simple composition root.

## 13.3 Architecture

```text
               APPLICATION ENTRY
                       |
                       v
                 COMPOSITION ROOT
                       |
          +------------+------------+
          |            |            |
          v            v            v
       DATABASE      SERVICES      PROVIDERS
          |            |            |
          +------------+------------+
                       |
                       v
                RUN APPLICATION
```

## 13.4 Why is the composition root important?

It provides one clear location for:

- Dependency registration.
- Concrete implementation selection.
- Configuration.
- Service lifetime selection.
- Application wiring.
- Environment-specific setup.

Business classes should generally not need to know how the entire application is assembled.

---

# PART XI — MODULAR SYSTEM DESIGN

# 14. What Is Modular Design? 🧩

Imagine a large university.

It has separate departments:

- Computer Science.
- Mechanical Engineering.
- Electrical Engineering.
- Civil Engineering.

Each department has responsibilities.

They cooperate, but they are not all one giant department.

Software can be designed similarly.

## 14.1 Definition

Modular design is an approach to structuring software as separate, cohesive components with clear responsibilities and controlled dependencies.

A module groups related functionality behind a defined boundary.

## 14.2 Why modularity matters

Without modularity:

```text
             HUGE APPLICATION
                    |
          +---------+---------+
          |         |         |
          v         v         v
       DATABASE  PAYMENTS  USERS
          |         |         |
          +---------+---------+
                    |
                    v
               EVERYTHING
```

Everything may become connected to everything else.

With modularity:

```text
                 UNIVERSITY APP
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
   USER MODULE    PAYMENT MODULE   ACADEMIC MODULE
       |               |               |
       v               v               v
   USER API        PAYMENT API      ACADEMIC API
```

Each module exposes a controlled interface.

## 14.3 Characteristics of a good module

A good module should have:

1. A clear responsibility.
2. High internal cohesion.
3. Controlled external dependencies.
4. A well-defined interface.
5. Minimal unnecessary knowledge of other modules.
6. Testable behaviour.
7. Documented contracts.
8. A clear ownership boundary.

## 14.4 Cohesion and coupling

Remember Module 35.

A strong module generally aims for:

- High cohesion.
- Appropriate low coupling.
- Clear dependency direction.

```text
GOOD MODULE
===========

      MODULE
        |
   +----+----+
   |    |    |
   v    v    v
 RELATED RESPONSIBILITIES


POOR MODULE
===========

      MODULE
        |
   +----+----+----+
   |    |    |    |
   v    v    v    v
 UNRELATED RESPONSIBILITIES
```

---

# PART XII — MODULAR MONOLITH AND MICROSERVICES

# 15. Understanding Application Architecture 🏛️

Modular design does not automatically mean microservices.

There are multiple ways to deploy a modular application.

## 15.1 Monolithic architecture

A monolithic application is deployed as one application unit.

Its internal components may or may not be well modularised.

```text
             APPLICATION
                  |
      +-----------+-----------+
      |           |           |
      v           v           v
    USERS      PAYMENTS    ACADEMICS
      |           |           |
      +-----------+-----------+
                  |
                  v
              DATABASE
```

### Advantages

- Simpler deployment.
- Easier local development in many cases.
- Straightforward in-process communication.
- Fewer distributed-system concerns.

### Disadvantages

- Poor internal boundaries can create a large codebase.
- Scaling individual capabilities independently is harder.
- Large deployments can affect the whole application.

## 15.2 Modular monolith

A modular monolith is one deployable application with well-defined internal modules.

```text
             MODULAR MONOLITH
                    |
       +------------+------------+
       |            |            |
       v            v            v
    USER          PAYMENT      ACADEMIC
    MODULE        MODULE       MODULE
       |            |            |
       +------------+------------+
                    |
             CONTROLLED APIs
```

### Advantages

- Clear internal boundaries.
- One deployment unit.
- In-process communication.
- Simpler operations than many microservices.
- Easier to evolve into distributed components when justified.

A modular monolith is often an excellent starting architecture.

## 15.3 Microservices architecture

Microservices divide an application into independently deployable services communicating over network boundaries.

```text
              CLIENT APPLICATION
                       |
                 API GATEWAY
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
   USER SERVICE   PAYMENT SERVICE  ACADEMIC SERVICE
       |               |               |
       v               v               v
   USER DATA      PAYMENT DATA     ACADEMIC DATA
```

### Advantages

- Independent deployment.
- Independent scaling.
- Technology flexibility.
- Team autonomy when boundaries are appropriate.

### Disadvantages

- Network failures.
- Distributed tracing complexity.
- Data consistency challenges.
- Deployment complexity.
- Service discovery.
- Monitoring and operational overhead.

### Important distinction

A module is a logical design boundary.

A microservice is an independently deployable architectural unit.

They are not the same thing.

---

# PART XIII — MODULE COMMUNICATION

# 16. How Should Modules Communicate? 📡

Modules must communicate, but the communication mechanism should match the problem.

## 16.1 Direct method calls

```python
student = student_service.get_student(101)
```

Useful for in-process operations.

## 16.2 Interface-based communication

```python
class StudentRepository:

    def find(self, student_id):
        raise NotImplementedError
```

Useful for abstraction boundaries.

## 16.3 Events

```text
STUDENT REGISTERED
        |
        v
     EVENT BUS
        |
   +----+----+
   |         |
   v         v
EMAIL     ANALYTICS
SERVICE   SERVICE
```

Useful when several components react to an event.

## 16.4 Message queues

A producer publishes messages to a queue.

Consumers process them independently.

```text
PRODUCER
    |
    v
MESSAGE QUEUE
    |
    +----------+
    |          |
    v          v
CONSUMER A  CONSUMER B
```

Useful for asynchronous workflows and buffering.

## 16.5 HTTP APIs

Modules or services communicate through HTTP requests and responses.

Useful across network boundaries.

## 16.6 gRPC and RPC

Remote Procedure Call mechanisms allow one process to invoke operations exposed by another process through a defined contract.

## 16.7 Communication comparison

| Method | Typical Use |
|---|---|
| Direct call | Local synchronous operation |
| Interface | Stable abstraction boundary |
| Event | Notify interested components |
| Message queue | Asynchronous work distribution |
| HTTP API | Service-to-service communication |
| RPC/gRPC | Typed remote operation contracts |

No single communication method is best for every situation.

---

# PART XIV — DEPENDENCY GRAPH AND CYCLE DETECTION

# 17. Understanding Dependency Graphs 🕸️

A dependency graph represents components as nodes and dependencies as directed edges.

Example:

```text
StudentService
      |
      v
StudentRepository
      |
      v
DatabaseProvider
```

The direction indicates which component depends on which other component.

## 17.1 Graph notation

Let:

```text
G = (V, E)
```

Where:

- `V` represents the set of components.
- `E` represents dependency relationships.

For example:

```text
V = {
    StudentService,
    StudentRepository,
    DatabaseProvider
}
```

```text
E = {
    StudentService → StudentRepository,
    StudentRepository → DatabaseProvider
}
```

## 17.2 What is a cyclic dependency?

Imagine:

```text
MODULE A → MODULE B
    ^           |
    |           v
    +-----------+
```

Module A depends on B.

Module B also depends on A.

This is a cyclic dependency.

## 17.3 Why are cycles dangerous?

They can cause:

- Difficult testing.
- Complicated initialisation.
- Build-order problems.
- Tight coupling.
- Hard-to-understand architecture.
- Difficult refactoring.
- Runtime circular imports or construction failures.

## 17.4 Example

Bad architecture:

```text
StudentService → PaymentService
PaymentService → StudentService
```

A possible redesign:

```text
StudentService
      |
      v
StudentPaymentContract
      ^
      |
PaymentService
```

Another option is to introduce an application-level coordinator or event boundary.

Choose the design based on actual responsibilities.

## 17.5 Topological ordering

For a directed acyclic dependency graph, a topological ordering gives a sequence in which dependencies can be constructed before the components that require them.

Example:

```text
DATABASE
    |
    v
REPOSITORY
    |
    v
SERVICE
    |
    v
APPLICATION
```

This is one reason cyclic dependencies are problematic for object construction.

---

# PART XV — DEPENDENCY INJECTION ACROSS LANGUAGES

# 18. Multi-Language Implementation 🌍

Dependency Injection is a design technique, not a feature limited to one programming language.

Different languages support it through different mechanisms.

## 18.1 C++20/23

C++ commonly uses constructor injection and abstract classes.

```cpp
#include <iostream>
#include <memory>

class Repository {
public:
    virtual void save() = 0;
    virtual ~Repository() = default;
};

class MySQLRepository : public Repository {
public:
    void save() override {
        std::cout << "Saved to MySQL\n";
    }
};

class StudentService {
private:
    Repository& repository;

public:
    explicit StudentService(Repository& repo)
        : repository(repo) {}

    void registerStudent() {
        repository.save();
    }
};

int main() {

    MySQLRepository repository;

    StudentService service(repository);

    service.registerStudent();
}
```

### C++ considerations

- Constructor injection is natural.
- References and pointers can express non-owning dependencies.
- `std::unique_ptr` can express exclusive ownership.
- `std::shared_ptr` can express shared ownership.
- RAII manages resource lifetime.
- Lifetime and ownership must be designed explicitly.
- A DI container is optional.

A reference injection does not automatically transfer ownership.

## 18.2 Java

Java commonly uses interfaces and constructor injection.

```java
interface Repository {
    void save();
}

class MySQLRepository implements Repository {

    public void save() {
        System.out.println("Saved to MySQL");
    }
}

class StudentService {

    private final Repository repository;

    StudentService(Repository repository) {
        this.repository = repository;
    }

    void registerStudent() {
        repository.save();
    }
}
```

Usage:

```java
Repository repository = new MySQLRepository();

StudentService service = new StudentService(repository);

service.registerStudent();
```

Frameworks such as Spring provide dependency injection containers.

## 18.3 Python

Python commonly uses constructor injection with protocols or abstract base classes.

```python
from typing import Protocol


class Repository(Protocol):

    def save(self) -> None:
        ...


class MySQLRepository:

    def save(self):
        print("Saved to MySQL")


class StudentService:

    def __init__(self, repository: Repository):
        self.repository = repository

    def register(self):
        self.repository.save()
```

Usage:

```python
service = StudentService(MySQLRepository())

service.register()
```

Python's structural typing allows an implementation to satisfy a Protocol without explicitly inheriting from it.

Type hints alone do not enforce runtime compatibility.

## 18.4 C#

C# has built-in dependency injection support in the modern .NET application ecosystem.

```csharp
public interface IRepository
{
    void Save();
}

public class MySQLRepository : IRepository
{
    public void Save()
    {
        Console.WriteLine("Saved to MySQL");
    }
}

public class StudentService
{
    private readonly IRepository _repository;

    public StudentService(IRepository repository)
    {
        _repository = repository;
    }

    public void Register()
    {
        _repository.Save();
    }
}
```

Registration:

```csharp
builder.Services.AddScoped<IRepository, MySQLRepository>();

builder.Services.AddScoped<StudentService>();
```

The framework resolves dependencies when constructing registered services.

## 18.5 TypeScript

TypeScript supports interface-based dependency contracts.

```typescript
interface Repository {
    save(): void;
}

class MySQLRepository implements Repository {

    save(): void {
        console.log("Saved to MySQL");
    }
}

class StudentService {

    constructor(
        private readonly repository: Repository
    ) {}

    register(): void {
        this.repository.save();
    }
}

const repository = new MySQLRepository();

const service = new StudentService(repository);

service.register();
```

TypeScript interfaces are erased at runtime.

A runtime DI container may therefore need tokens, symbols, class constructors or other runtime identifiers.

## 18.6 JavaScript

JavaScript can use ordinary constructor injection.

```javascript
class StudentService {

    constructor(repository) {
        this.repository = repository;
    }

    register() {
        this.repository.save();
    }
}

const repository = {
    save() {
        console.log("Saved to database");
    }
};

const service = new StudentService(repository);

service.register();
```

No interface keyword is required for this example.

## 18.7 Kotlin

```kotlin
interface Repository {
    fun save()
}

class MySQLRepository : Repository {

    override fun save() {
        println("Saved to MySQL")
    }
}

class StudentService(
    private val repository: Repository
) {
    fun register() {
        repository.save()
    }
}

fun main() {

    val repository = MySQLRepository()

    val service = StudentService(repository)

    service.register()
}
```

Kotlin frameworks such as Koin and Dagger-based solutions can provide dependency management.

## 18.8 Go

Go frequently uses interface-based constructor functions.

```go
package main

import "fmt"

type Repository interface {
    Save()
}

type MySQLRepository struct{}

func (r MySQLRepository) Save() {
    fmt.Println("Saved to MySQL")
}

type StudentService struct {
    repository Repository
}

func NewStudentService(r Repository) *StudentService {
    return &StudentService{
        repository: r,
    }
}

func (s *StudentService) Register() {
    s.repository.Save()
}

func main() {

    repository := MySQLRepository{}

    service := NewStudentService(repository)

    service.Register()
}
```

Go applications commonly wire dependencies manually.

## 18.9 Rust

Rust commonly uses traits and generic parameters.

```rust
trait Repository {
    fn save(&self);
}

struct MySQLRepository;

impl Repository for MySQLRepository {
    fn save(&self) {
        println!("Saved to MySQL");
    }
}

struct StudentService<R: Repository> {
    repository: R,
}

impl<R: Repository> StudentService<R> {

    fn new(repository: R) -> Self {
        Self { repository }
    }

    fn register(&self) {
        self.repository.save();
    }
}

fn main() {

    let repository = MySQLRepository;

    let service = StudentService::new(repository);

    service.register();
}
```

Rust generics can provide static dispatch.

Trait objects such as `Box<dyn Repository>` can provide dynamic dispatch when runtime substitution is needed.

Ownership and borrowing rules determine how dependencies are stored and shared.

## 18.10 Cross-language comparison

| Language | Common DI Mechanism | Typical Approach |
|---|---|---|
| C++ | Interfaces/abstract classes | Manual construction |
| Java | Interfaces and constructors | Manual DI or Spring |
| Python | Protocols/ABCs | Manual DI or containers |
| C# | Interfaces and .NET DI | Built-in service container |
| TypeScript | Interfaces and runtime tokens | Manual DI or container |
| JavaScript | Constructor parameters/functions | Manual DI |
| Kotlin | Interfaces and constructors | Manual DI or DI frameworks |
| Go | Interfaces and constructors | Manual wiring |
| Rust | Traits and generics | Manual construction |

### Important lesson

Dependency Injection is not synonymous with a DI framework.

A simple constructor receiving a dependency is already Dependency Injection.

---

# PART XVI — FRAMEWORKS AND CONTAINERS IN PRACTICE

# 19. Professional Dependency Injection Ecosystem 🛠️

| Language | Common Tooling |
|---|---|
| Java | Spring Framework, Google Guice, Dagger |
| C# | Microsoft.Extensions.DependencyInjection |
| Python | Dependency Injector, Dishka |
| TypeScript/JavaScript | InversifyJS, TSyringe, NestJS providers |
| Kotlin | Koin, Dagger/Hilt |
| C++ | Manual composition, Boost.DI |
| Go | Manual wiring, Wire-style code generation |
| Rust | Manual construction, selected DI libraries |

The appropriate tool depends on application size, runtime model, team conventions and operational requirements.

## 19.1 Spring example — Java

```java
import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Service;

@Repository
class StudentRepository {

    public void save() {
        System.out.println("Student saved");
    }
}

@Service
class StudentService {

    private final StudentRepository repository;

    StudentService(StudentRepository repository) {
        this.repository = repository;
    }

    public void register() {
        repository.save();
    }
}
```

Spring manages the registered components and resolves their dependencies.

## 19.2 .NET example — C#

```csharp
builder.Services.AddScoped<IRepository, MySQLRepository>();

builder.Services.AddScoped<StudentService>();
```

The container resolves constructor parameters for registered services.

## 19.3 Python example — FastAPI

FastAPI provides dependency resolution through `Depends`.

```python
from fastapi import Depends, FastAPI

app = FastAPI()


class StudentRepository:

    def find(self, student_id: int):
        return {
            "id": student_id,
            "name": "Aman"
        }


def get_repository():
    return StudentRepository()


@app.get("/students/{student_id}")
def get_student(
    student_id: int,
    repository: StudentRepository = Depends(get_repository)
):
    return repository.find(student_id)
```

This demonstrates framework-managed dependency resolution.

The example creates a repository per dependency resolution; production lifecycle and database resource management should be configured deliberately.

---

# PART XVII — TESTING WITH DEPENDENCY INJECTION

# 20. Why DI Makes Testing Easier 🧪

Imagine testing a payment service.

If the service directly creates a real payment gateway, your tests may need:

- Internet access.
- Payment credentials.
- A live payment provider.
- Real transactions.

That is not ideal.

Instead, inject a fake dependency.

## 20.1 Without DI

```text
PaymentService
      |
      v
REAL PAYMENT GATEWAY
      |
      v
EXTERNAL NETWORK
```

Testing becomes difficult.

## 20.2 With DI

```text
             PaymentService
                    |
                    v
              Payment Contract
                    ^
          +---------+---------+
          |                   |
          v                   v
     REAL GATEWAY          FAKE GATEWAY
```

Production uses the real gateway.

Tests use the fake gateway.

## 20.3 Python example

```python
class PaymentGateway:

    def charge(self, amount):
        raise NotImplementedError


class FakePaymentGateway(PaymentGateway):

    def charge(self, amount):
        return {
            "success": True,
            "amount": amount
        }


class PaymentService:

    def __init__(self, gateway):
        self.gateway = gateway

    def pay(self, amount):
        return self.gateway.charge(amount)
```

Test:

```python
def test_payment_success():

    gateway = FakePaymentGateway()

    service = PaymentService(gateway)

    result = service.pay(500)

    assert result["success"] is True

    assert result["amount"] == 500
```

The test does not contact a real payment provider.

## 20.4 Fake versus Mock versus Stub

These terms are related but have distinct testing meanings.

| Test Double | Purpose |
|---|---|
| Dummy | Passed around but not meaningfully used |
| Fake | Working simplified implementation |
| Stub | Returns predefined responses |
| Mock | Verifies expected interactions |
| Spy | Records interactions for later inspection |

Not every test needs a mocking framework.

Prefer simple test doubles when they make the test clearer.

## 20.5 Testing principles

Test:

- Expected behaviour.
- Failure responses.
- Dependency exceptions.
- Timeout handling.
- Invalid inputs.
- State changes.
- Retry behaviour.
- Resource cleanup.
- Concurrent access where applicable.

DI helps isolate a unit, but integration tests are still required to verify real component wiring.

---

# PART XVIII — MODULAR APPLICATION DESIGN

# 21. Building a Modular University Application 🏫

Let's apply the concepts to a realistic system.

## 21.1 Functional modules

```text
                UNIVERSITY PLATFORM
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   USER MODULE      ACADEMIC MODULE   PAYMENT MODULE
       |                 |                 |
       v                 v                 v
   AUTH SERVICE      COURSE SERVICE    PAYMENT SERVICE
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                 NOTIFICATION MODULE
                         |
                         v
                   EMAIL / SMS
```

## 21.2 Dependency boundaries

Each module should expose the operations that other modules are allowed to use.

For example:

```text
ACADEMIC MODULE
      |
      v
COURSE API
      |
      v
COURSE IMPLEMENTATION
```

Other modules should not need to know every internal class.

## 21.3 Example module contracts

### User module

Responsibilities:

- User registration.
- Authentication.
- User profile management.

### Academic module

Responsibilities:

- Courses.
- Enrolment.
- Faculty.
- Examination records.

### Payment module

Responsibilities:

- Payment initiation.
- Payment status.
- Refunds.
- Transaction records.

### Notification module

Responsibilities:

- Email.
- SMS.
- Push notifications.
- Delivery status.

## 21.4 Dependency direction

A useful modular design separates business rules from infrastructure.

```text
          PRESENTATION
               |
               v
          APPLICATION
               |
               v
             DOMAIN
               ^
               |
          INFRASTRUCTURE
```

The diagram is conceptual.

The exact dependency rules depend on the chosen architecture.

In Clean Architecture and Hexagonal Architecture, business policy should generally remain independent of external infrastructure details.

---

# PART XIX — ADVANCED DEPENDENCY ENGINEERING

# 22. Dependency Management Beyond the Basics 🚀

## 22.1 Dependency graph complexity

As applications grow, dependency relationships can become difficult to understand.

Useful architectural checks include:

- Number of direct dependencies.
- Dependency cycles.
- Module fan-in.
- Module fan-out.
- Dependency direction.
- Unnecessary coupling.
- Public API size.

A large number of dependencies does not automatically mean bad design.

Context and responsibility matter.

## 22.2 Interface Segregation

From SOLID's Interface Segregation Principle:

Clients should not depend on methods they do not use.

Bad:

```python
class UniversityService:

    def register_student(self):
        pass

    def process_payment(self):
        pass

    def send_email(self):
        pass

    def generate_report(self):
        pass
```

This combines unrelated responsibilities.

Better:

```python
class StudentRegistration:
    def register(self):
        pass


class PaymentProcessor:
    def process(self):
        pass


class NotificationSender:
    def send(self):
        pass
```

Small interfaces make dependency boundaries more focused.

## 22.3 Dependency inversion and plugin architecture

Imagine supporting multiple storage providers.

```text
           APPLICATION
                |
                v
          STORAGE CONTRACT
                ^
       +--------+--------+
       |        |        |
       v        v        v
     LOCAL    CLOUD     DATABASE
    STORAGE  STORAGE    STORAGE
```

The application uses the contract.

New providers can be added without rewriting the application's business logic.

## 22.4 Configuration versus dependency injection

Configuration answers questions such as:

- Which database host?
- Which API endpoint?
- Which feature flag?
- Which storage bucket?

Dependency Injection answers:

- Which object or implementation should this component receive?

Configuration can influence dependency registration.

But configuration and dependency injection are not the same concept.

## 22.5 Factory versus DI Container

| Factory | DI Container |
|---|---|
| Creates objects according to specific construction logic | Manages dependency resolution across an application |
| Can create one product or object family | Can construct an entire dependency graph |
| May be manually invoked | Often resolves services automatically |
| Can be very small | May manage lifetimes, scopes and disposal |

A factory can be used inside a DI container.

They complement each other.

## 22.6 Circular dependency resolution

If two services depend on each other, investigate whether responsibilities are incorrectly placed.

Possible solutions:

- Extract a shared abstraction.
- Introduce a coordinator.
- Use an event boundary.
- Split responsibilities.
- Move shared logic into a suitable module.
- Restructure the dependency direction.

Do not automatically solve every cycle with lazy injection or service lookup.

---

# PART XX — SECURITY AND RELIABILITY

# 23. Secure Dependency Architecture 🔐

Dependency injection is not a security mechanism by itself.

However, good dependency boundaries help implement secure systems.

## 23.1 Authentication and authorisation

Authentication establishes identity.

Authorisation determines permitted actions.

These checks must be enforced at the appropriate application or service boundary.

## 23.2 Avoid insecure dependency substitution

Do not allow untrusted user input to select arbitrary internal service implementations.

For example, a user should not be able to request:

```text
?repository=InternalAdminRepository
```

and cause the application to inject an unrestricted internal repository.

Use controlled configuration and trusted registration.

## 23.3 Secrets management

Do not hardcode:

- Database passwords.
- API tokens.
- Signing keys.
- Private credentials.

Use appropriate secret-management systems and environment-specific configuration.

## 23.4 Resource disposal

Services that manage:

- Database connections.
- File handles.
- Network sockets.
- Locks.
- Streams.

must have appropriate cleanup policies.

In .NET, understand `IDisposable` and `IAsyncDisposable`.

In C++, use RAII.

In Python, use context managers and explicit resource ownership.

In Rust, use ownership and `Drop` with care for external resources.

## 23.5 Reliability

Dependency boundaries should support:

- Timeouts.
- Cancellation.
- Retries where safe.
- Circuit breakers.
- Error translation.
- Observability.
- Fallback behaviour where justified.

A DI container cannot solve a failing external service.

It only helps construct and manage the components.

---

# PART XXI — PRACTICAL CODING LABORATORY

# 24. Laboratory Exercises 🧪

Complete these exercises progressively.

## Lab 01 — Identify Dependencies

**Objective:** Understand dependency relationships.

Tasks:

- Analyse a StudentService.
- Identify concrete dependencies.
- Draw a dependency graph.
- Find tight coupling.
- Suggest abstractions.

Deliverable:

`LAB-41-01-DEPENDENCY-ANALYSIS/`

## Lab 02 — Apply DIP

**Objective:** Separate business logic from infrastructure.

Tasks:

- Create a repository abstraction.
- Implement MySQL-style repository.
- Implement in-memory repository.
- Inject the repository into a service.
- Test both implementations.

Deliverable:

`LAB-41-02-DIP-IMPLEMENTATION/`

## Lab 03 — Constructor Injection

Build a student registration service that receives:

- Repository.
- Notification service.
- Validation service.

Deliverable:

`LAB-41-03-CONSTRUCTOR-INJECTION/`

## Lab 04 — Setter and Method Injection

Implement:

- Optional logger.
- Optional analytics service.
- Operation-specific report repository.

Deliverable:

`LAB-41-04-INJECTION-TYPES/`

## Lab 05 — Build a Simple DI Container

Implement:

- Registration.
- Resolution.
- Factory functions.
- Dependency construction.
- Error handling.

Deliverable:

`LAB-41-05-DI-CONTAINER/`

## Lab 06 — Service Lifetime Simulator

Implement:

- Transient.
- Scoped.
- Singleton.

Verify object identity and lifetime behaviour.

Deliverable:

`LAB-41-06-SERVICE-LIFETIMES/`

## Lab 07 — Captive Dependency Investigation

Create an example of incorrect lifetime management.

Then redesign it safely.

Deliverable:

`LAB-41-07-LIFETIME-SAFETY/`

## Lab 08 — Composition Root

Build an application entry point that assembles:

- Database.
- Repository.
- Services.
- Notification provider.
- Application controller.

Deliverable:

`LAB-41-08-COMPOSITION-ROOT/`

## Lab 09 — Modular University Application

Separate the system into:

- User module.
- Academic module.
- Payment module.
- Notification module.

Define their public contracts.

Deliverable:

`LAB-41-09-MODULAR-UNIVERSITY/`

## Lab 10 — Dependency Testing

Create:

- Fake repository.
- Stub notification service.
- Mock payment gateway.

Test application behaviour without external infrastructure.

Deliverable:

`LAB-41-10-DI-TESTING/`

## Lab 11 — Circular Dependency Refactoring

Build a deliberately coupled application.

Find and eliminate dependency cycles.

Deliverable:

`LAB-41-11-CYCLE-REFACTORING/`

## Lab 12 — Multi-Language DI Comparison

Implement constructor injection in:

- C++.
- Java.
- Python.
- C#.
- TypeScript.
- Go.
- Rust.

Compare abstraction, ownership, lifetime and runtime behaviour.

Deliverable:

`LAB-41-12-MULTI-LANGUAGE-DI/`

---

# PART XXII — INTERNSHIP ASSIGNMENT

# 25. Assignment — Modular University Application Framework 🏫

**Assignment ID:** `STAGE-VII-M41-A01`  
**Difficulty:** Intermediate → Advanced  
**Training Progression:** L2 → L3

## 25.1 Problem statement

Design and implement a modular university management application.

The application must support:

- Student registration.
- Faculty management.
- Course enrolment.
- Payment processing.
- Notifications.
- Examination reports.
- Database abstraction.

## 25.2 Mandatory architecture requirements

1. Business services must depend on suitable abstractions.
2. Infrastructure implementations must be replaceable.
3. Required dependencies must be injected.
4. Object creation must be managed through a composition root.
5. Module boundaries must be documented.
6. Dependency cycles must be avoided.
7. Service lifetimes must be justified.
8. External resources must have appropriate cleanup.
9. Automated tests must use test doubles where appropriate.
10. Integration tests must verify real component wiring.

## 25.3 Suggested project structure

```text
STAGE-VII-M41-A01/
│
├── README.md
│
├── docs/
│   ├── PROJECT_REQUIREMENTS.md
│   ├── DEPENDENCY_ANALYSIS.md
│   ├── DIP_DESIGN.md
│   ├── MODULE_BOUNDARIES.md
│   ├── DEPENDENCY_GRAPH.md
│   ├── INJECTION_STRATEGY.md
│   ├── SERVICE_LIFETIMES.md
│   ├── COMPOSITION_ROOT.md
│   ├── INTERFACE_CONTRACTS.md
│   ├── RESOURCE_LIFECYCLE.md
│   ├── TEST_STRATEGY.md
│   ├── SECURITY_DESIGN.md
│   ├── DESIGN_DECISIONS.md
│   └── PROJECT_REVIEW.md
│
├── src/
│   ├── user/
│   ├── academic/
│   ├── payment/
│   ├── notification/
│   ├── infrastructure/
│   └── application/
│
├── tests/
│
└── examples/
```

## 25.4 Suggested implementation languages

Mandatory:

- Python.
- One additional core language.

Recommended second language:

- C++20/23 or Java.

Comparative implementation:

- C# or TypeScript.

## 25.5 Expected deliverables

- Requirements.
- Dependency graph.
- Module diagrams.
- Interface contracts.
- Working implementation.
- Unit tests.
- Integration tests.
- Lifetime analysis.
- Architecture decisions.
- GitHub repository.
- Code review report.

---

# PART XXIII — ADVANCED ENGINEERING CHALLENGE

# 26. Challenge — DHritii Modular Companion Service Architecture 🤖

**Challenge ID:** `STAGE-VII-M41-C01`  
**Difficulty:** Advanced

Design a modular dependency architecture for an AI companion platform.

The architecture may contain:

- AI model providers.
- Memory services.
- Retrieval services.
- Authentication.
- Storage.
- Voice services.
- Notification providers.
- Tool execution.
- Background workers.
- Plugin integrations.

## 26.1 Architecture objective

The application should be able to replace infrastructure implementations without rewriting its core business logic.

For example:

```text
                 COMPANION APPLICATION
                           |
                           v
                  SERVICE CONTRACTS
                           |
       +-------------------+-------------------+
       |                   |                   |
       v                   v                   v
    AI MODEL            MEMORY              STORAGE
    CONTRACT            CONTRACT             CONTRACT
       |                   |                   |
   +---+---+           +---+---+           +---+---+
   |       |           |       |           |       |
   v       v           v       v           v       v
MODEL A MODEL B      SQLITE  VECTOR DB   LOCAL   CLOUD
```

## 26.2 Required services

| Service | Contract Responsibility |
|---|---|
| AIModelProvider | Generate model responses |
| MemoryRepository | Store and retrieve memory |
| SearchProvider | Search relevant information |
| AuthenticationProvider | Validate identity |
| StorageProvider | Store files and objects |
| NotificationProvider | Deliver notifications |
| ToolExecutor | Execute approved tools |
| VoiceProvider | Handle voice operations |

## 26.3 Dependency design questions

- Which services belong in the domain layer?
- Which dependencies belong in infrastructure?
- How should the composition root select implementations?
- Which services should be singleton?
- Which should be scoped?
- Which should be transient?
- How should a request-specific context be managed?
- How should services be tested?
- How should dependency cycles be prevented?
- How should plugin implementations be registered?
- How should resource disposal work?
- How should configuration select providers?

## 26.4 Example dependency architecture

```text
                   APPLICATION ENTRY
                          |
                          v
                    COMPOSITION ROOT
                          |
            +-------------+-------------+
            |             |             |
            v             v             v
        AI PROVIDER    MEMORY PROVIDER  STORAGE
            |             |             |
            +-------------+-------------+
                          |
                          v
                  APPLICATION SERVICES
                          |
            +-------------+-------------+
            |             |             |
            v             v             v
         CHAT SERVICE  AGENT SERVICE  TASK SERVICE
            |             |             |
            +-------------+-------------+
                          |
                          v
                    USER INTERFACE
```

This is a conceptual dependency map. The exact dependency direction should be refined through architecture decisions and component responsibilities.

## 26.5 Required documentation

```text
STAGE-VII-M41-C01/
│
├── README.md
│
├── docs/
│   ├── REQUIREMENTS.md
│   ├── DEPENDENCY_INVENTORY.md
│   ├── DOMAIN_BOUNDARIES.md
│   ├── DIP_ARCHITECTURE.md
│   ├── SERVICE_CONTRACTS.md
│   ├── DEPENDENCY_GRAPH.md
│   ├── COMPOSITION_ROOT.md
│   ├── CONTAINER_CONFIGURATION.md
│   ├── LIFETIME_POLICY.md
│   ├── MODULE_COMMUNICATION.md
│   ├── PLUGIN_REGISTRATION.md
│   ├── RESOURCE_MANAGEMENT.md
│   ├── TEST_ARCHITECTURE.md
│   ├── SECURITY_AND_CONFIGURATION.md
│   └── ARCHITECTURE_REVIEW.md
│
├── src/
│
├── tests/
│
└── examples/
```

## 26.6 Success criteria

- Core business logic does not directly depend on replaceable infrastructure.
- Dependencies are explicit and controlled.
- Modules expose stable contracts.
- Lifetimes are justified.
- No accidental captive dependencies.
- Dependency cycles are avoided.
- Plugins can be registered safely.
- Test doubles can replace external services.
- Resources are released correctly.
- Architecture decisions are documented.

---

# PART XXIV — PROFESSIONAL ENGINEERING WORKFLOW

# 27. How to Work Like an Engineering Intern 👨‍💻

When receiving a dependency architecture task, follow this workflow.

### Step 1 — Read the requirements 📖

Identify what the component must accomplish.

### Step 2 — Identify dependencies 🔍

List every external capability the component needs.

### Step 3 — Classify dependencies 🧩

Separate:

- Business dependencies.
- Infrastructure dependencies.
- External services.
- Framework dependencies.
- Configuration.

### Step 4 — Define contracts 📜

Specify the required operations and behaviour.

### Step 5 — Apply DIP 🔄

Make high-level business logic depend on suitable abstractions.

### Step 6 — Select injection methods 💉

Choose constructor, setter or method injection based on dependency requirements.

### Step 7 — Choose lifetimes ⏳

Determine whether each service is transient, scoped or singleton.

### Step 8 — Build the composition root 🏗️

Connect the actual implementations.

### Step 9 — Test independently 🧪

Use fakes, stubs and mocks where appropriate.

### Step 10 — Review architecture 🤝

Inspect coupling, cohesion, cycles, ownership and lifecycle.

### Step 11 — Document decisions 📝

Explain why each architectural choice was made.

### Step 12 — Deliver 🚀

Submit code, tests, documentation and review evidence.

---

# PART XXV — COMMON MISTAKES

# 28. Dependency Engineering Mistakes to Avoid 🚨

| Mistake | Why It Is a Problem | Better Approach |
|---|---|---|
| Creating all dependencies inside classes | Tight coupling | Inject dependencies |
| Creating interfaces for everything | Unnecessary abstraction | Abstract meaningful boundaries |
| Confusing DIP with DI | Different concepts | Learn principle versus technique |
| Confusing IoC with DI | IoC is broader | Understand control ownership |
| Using global service locators everywhere | Hidden dependencies | Prefer explicit injection |
| Making everything singleton | Shared-state and lifecycle risks | Select lifetimes deliberately |
| Injecting scoped into singleton | Captive dependency | Manage scopes correctly |
| Using setter injection for essential dependencies | Invalid intermediate object state | Prefer constructor injection |
| Making a giant DI container | Central complexity | Keep composition configuration organised |
| Creating cyclic dependencies | Difficult construction and maintenance | Redesign boundaries |
| Injecting concrete infrastructure everywhere | Implementation coupling | Depend on suitable contracts |
| Treating DI as security | No automatic security guarantee | Enforce trust-boundary policies |
| Assuming DI removes all coupling | Contracts still create dependencies | Manage coupling deliberately |
| Ignoring disposal | Resource leaks | Define ownership and cleanup |
| Overusing microservices | Operational complexity | Start with appropriate modular boundaries |

---

# PART XXVI — INTERVIEW PREPARATION

# 29. Dependency Injection and Architecture Interview Questions 🎤

### Q1. What is a dependency?

A component, service or resource that another component requires to perform its work.

### Q2. What is tight coupling?

A relationship where components depend strongly on each other's concrete implementation or internal behaviour.

### Q3. What is loose coupling?

A design approach that minimises unnecessary dependencies and makes components easier to replace or change.

### Q4. What is DIP?

High-level and low-level modules should depend on abstractions rather than high-level modules directly depending on low-level implementation details.

### Q5. What is IoC?

A principle in which a component delegates control of some execution or management responsibilities to an external mechanism.

### Q6. What is Dependency Injection?

A technique in which an object receives its dependencies from an external source.

### Q7. Is DI the same as IoC?

No. DI is one technique for implementing IoC.

### Q8. Does DI require a container?

No. Manual constructor injection is already DI.

### Q9. What is constructor injection?

Supplying required dependencies through an object's constructor.

### Q10. What is setter injection?

Supplying or changing dependencies through setter methods after construction.

### Q11. What is method injection?

Passing a dependency directly to the method that requires it.

### Q12. Which injection method is generally preferred for required dependencies?

Constructor injection.

### Q13. What is a DI container?

A mechanism that manages dependency registration, construction, resolution and often lifetimes.

### Q14. What is transient lifetime?

A new instance is created for each resolution.

### Q15. What is scoped lifetime?

An instance is shared within a defined scope.

### Q16. What is singleton lifetime?

One instance is shared within the configured container or application-host lifetime.

### Q17. What is a captive dependency?

A shorter-lived dependency retained by a longer-lived service beyond its intended scope.

### Q18. What is a composition root?

The application location where dependencies are assembled and configured.

### Q19. What is modular design?

Organising software into cohesive components with clear responsibilities and controlled interfaces.

### Q20. What is a modular monolith?

A single deployable application organised into well-defined internal modules.

### Q21. Is a module the same as a microservice?

No. A module is a logical design boundary; a microservice is an independently deployable service.

### Q22. What is a dependency graph?

A directed graph representing components and their dependency relationships.

### Q23. What is a cyclic dependency?

A dependency relationship in which components eventually depend on themselves through a cycle.

### Q24. What is Service Locator?

A pattern where components retrieve dependencies from a central registry.

### Q25. How does DI improve testing?

It allows tests to supply fake, stubbed or mocked dependencies instead of requiring real infrastructure.

### Q26. Does a singleton automatically mean thread-safe?

No. Shared mutable state still requires appropriate concurrency control.

### Q27. Can a factory and DI container work together?

Yes. Factories can construct specialised objects while a container manages broader dependency resolution.

### Q28. What is the relationship between DIP and modular architecture?

DIP helps establish dependency boundaries that keep business policies independent of volatile infrastructure details.

### Q29. Can dependency injection create circular dependencies?

Yes. Incorrectly designed dependencies can form cycles even when a container is used.

### Q30. What is the biggest architectural benefit of DI?

It makes dependencies explicit and allows implementations to be supplied and replaced independently of the dependent class.

---

# PART XXVII — KNOWLEDGE CHECK

# 30. Test Your Understanding 🧠

## Section A — Fundamentals

1. Define dependency.
2. Explain tight coupling.
3. Explain loose coupling.
4. Why are dependencies necessary?
5. Can an application have too many abstractions?

## Section B — SOLID and IoC

6. State both parts of DIP.
7. Explain high-level and low-level modules.
8. What is IoC?
9. Explain the Hollywood Principle.
10. How is IoC different from DIP?
11. How is DI different from IoC?

## Section C — Dependency Injection

12. Define DI.
13. Explain constructor injection.
14. Explain setter injection.
15. Explain method injection.
16. Which is a good default for required dependencies?
17. What is Service Locator?
18. How does Service Locator differ from DI?

## Section D — Containers and Lifetimes

19. What is a DI container?
20. What is an object graph?
21. Explain transient lifetime.
22. Explain scoped lifetime.
23. Explain singleton lifetime.
24. What is a captive dependency?
25. Why should a singleton be designed carefully?

## Section E — Modular Design

26. Define modular design.
27. Explain cohesion and coupling.
28. What is a modular monolith?
29. How does it differ from microservices?
30. What is a composition root?
31. What is a dependency graph?
32. Why are cyclic dependencies problematic?

## Section F — Professional Engineering

33. How can DI support unit testing?
34. Explain fake versus mock.
35. Why is resource disposal important?
36. How should module communication be selected?
37. How can DI and Strategy work together?
38. Why is DI not a security mechanism?
39. How should a service lifetime be selected?
40. Why should architecture decisions be documented?

---

# PART XXVIII — MASTERY TRACKER

# 31. Module 41 Progress Dashboard 📊

| Skill | L0 | L1 | L2 | L3 | L4 | L5 |
|---|---|---|---|---|---|---|
| Dependency Analysis | Not started | Understood | Analysed | Identified complex dependencies | Refactored dependency graph | Mastered |
| Coupling | Not started | Understood | Measured qualitatively | Reduced unnecessary coupling | Designed stable boundaries | Mastered |
| DIP | Not started | Understood | Implemented | Applied to multiple modules | Designed architecture around abstractions | Mastered |
| IoC | Not started | Understood | Demonstrated | Applied in framework architecture | Designed lifecycle orchestration | Mastered |
| DI | Not started | Understood | Implemented | Applied across modules | Designed scalable dependency architecture | Mastered |
| Injection Types | Not started | Understood | Implemented | Selected appropriately | Evaluated trade-offs | Mastered |
| DI Containers | Not started | Understood | Configured | Managed object graphs | Designed container configuration | Mastered |
| Service Lifetimes | Not started | Understood | Implemented | Avoided lifecycle errors | Designed safe lifecycle policies | Mastered |
| Composition Root | Not started | Understood | Built | Organised configuration | Designed environment-specific composition | Mastered |
| Modular Design | Not started | Understood | Built modules | Defined contracts | Designed modular application architecture | Mastered |
| Testing | Not started | Understood | Injected test doubles | Built integration tests | Designed comprehensive test architecture | Mastered |
| Professional Engineering | Not started | Observed | Documented | Reviewed | Owned subsystem delivery | Mastered |

---

# PART XXIX — MODULE COMPLETION CRITERIA

# 32. Technical Completion Checklist 🏆

- [ ] Understand software dependencies.
- [ ] Explain tight and loose coupling.
- [ ] Explain DIP accurately.
- [ ] Distinguish DIP, IoC and DI.
- [ ] Implement constructor injection.
- [ ] Implement setter injection.
- [ ] Implement method injection.
- [ ] Understand Service Locator.
- [ ] Build a basic DI container.
- [ ] Understand object graphs.
- [ ] Explain transient lifetime.
- [ ] Explain scoped lifetime.
- [ ] Explain singleton lifetime.
- [ ] Detect captive dependencies.
- [ ] Build a composition root.
- [ ] Design modular boundaries.
- [ ] Understand modular monoliths.
- [ ] Compare modular monoliths and microservices.
- [ ] Detect dependency cycles.
- [ ] Test using injected dependencies.
- [ ] Compare implementations across languages.

# 33. Professional Completion Checklist 🤝

- [ ] Analyse a real software requirement.
- [ ] Create a dependency inventory.
- [ ] Draw a dependency graph.
- [ ] Define module contracts.
- [ ] Justify dependency direction.
- [ ] Select injection techniques.
- [ ] Define lifetime policies.
- [ ] Document resource ownership.
- [ ] Write automated tests.
- [ ] Conduct code reviews.
- [ ] Record architecture decisions.
- [ ] Complete the internship assignment.
- [ ] Complete the advanced engineering challenge.
- [ ] Deliver reviewable GitHub evidence.

---

# PART XXX — LEARNING RESOURCES

# 34. Recommended References 📚

### Software Architecture and Design

- Martin Fowler — Inversion of Control Containers and the Dependency Injection Pattern:  
  https://martinfowler.com/articles/injection.html

- Microsoft — Dependency Injection:  
  https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection

- Martin Fowler — Dependency Injection:  
  https://martinfowler.com/articles/injection.html

### Java and Spring

- Spring Framework Documentation:  
  https://docs.spring.io/spring-framework/reference/

### Python

- Python Documentation:  
  https://docs.python.org/3/

- FastAPI Dependencies:  
  https://fastapi.tiangolo.com/tutorial/dependencies/

### C++

- C++ Core Guidelines:  
  https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines

### Go

- Effective Go:  
  https://go.dev/doc/effective_go

### Rust

- The Rust Programming Language:  
  https://doc.rust-lang.org/book/

### Architecture

- Microsoft Architecture Center:  
  https://learn.microsoft.com/en-us/azure/architecture/

---

# PART XXXI — FINAL MENTAL MODEL

# 35. The Dependency Engineering Machine 🧠⚙️

Let's connect everything.

Imagine a university application as a machine.

Every component has a job.

Some components need databases.

Some need APIs.

Some need notification providers.

Some need other services.

The application must connect them correctly.

Here is the complete model:

```text
                   APPLICATION
                        |
                        v
                 COMPOSITION ROOT
                        |
                        v
                  DI CONTAINER
                        |
              +---------+---------+
              |         |         |
              v         v         v
           DATABASE   PAYMENT   NOTIFICATION
              |         |         |
              +---------+---------+
                        |
                        v
                APPLICATION SERVICES
                        |
                        v
                  BUSINESS LOGIC
                        |
                        v
                   USER REQUEST
```

Now remember the key concepts.

### Dependency

🔗 One component needs another component.

### Coupling

🧩 How strongly components depend on each other.

### DIP

🔄 Business logic and implementation details depend on suitable abstractions.

### IoC

🎛️ Control is delegated to an external mechanism.

### DI

💉 Dependencies are supplied from outside the dependent object.

### DI Container

📦 Manages dependency construction and resolution.

### Transient

🆕 A new instance for each resolution.

### Scoped

⏳ One instance per defined scope.

### Singleton

♾️ One shared instance within its configured lifetime.

### Composition Root

🧱 The place where application components are assembled.

### Modular Design

🏗️ Organise software into cohesive components with controlled boundaries.

---

# 36. Eleven Golden Rules of Dependency Engineering 🏆

1. 🔗 Dependencies are necessary; uncontrolled dependencies are the problem.
2. 🧩 Prefer cohesive components with clear responsibilities.
3. 🔄 Apply DIP at meaningful architectural boundaries.
4. 🎛️ Understand IoC as broader than DI.
5. 💉 Prefer constructor injection for required dependencies.
6. 📦 Remember that a DI container is optional.
7. ⏳ Choose lifetimes according to ownership and usage.
8. 🚨 Avoid accidental captive dependencies.
9. 🧱 Keep application composition in a clear composition root.
10. 🧪 Use injected dependencies to make testing easier.
11. 🏗️ Prefer appropriate modular boundaries over unnecessary architectural complexity.

---

# 37. Module Status and Next Module 🚀

| Item | Status |
|---|---|
| Dependency fundamentals | Documented |
| Coupling | Documented |
| Dependency Inversion Principle | Documented |
| Inversion of Control | Documented |
| Dependency Injection | Documented |
| Constructor injection | Documented |
| Setter injection | Documented |
| Method injection | Documented |
| DI containers | Documented |
| Service lifetimes | Documented |
| Captive dependencies | Documented |
| Composition roots | Documented |
| Modular design | Documented |
| Modular monoliths | Documented |
| Microservices comparison | Documented |
| Multi-language engineering | Documented |
| Testing with DI | Documented |
| Practical laboratories | Defined |
| Internship assignment | Defined |
| Advanced challenge | Defined |
| Practical implementation | Pending |
| Mastery evidence | Pending |

## Next Module — Module 42: Refactoring, Clean Code and Maintainable Architecture 🧹

In the next module, we will learn how professional engineers improve existing software without breaking its behaviour. 🧠

Topics include:

1. What is refactoring?
2. Refactoring versus rewriting.
3. Code smells.
4. Clean Code principles.
5. Naming and readability.
6. Functions and class design.
7. Duplicate code elimination.
8. Extract Method and Extract Class.
9. Replace Conditional with Polymorphism.
10. Refactoring toward SOLID.
11. Safe refactoring with automated tests.
12. Technical debt.
13. Maintainability and architecture evolution.
14. Code review and professional quality standards.

**Final takeaway:** Good software architecture is not about making every class independent; it is about making dependencies explicit, controlled, replaceable and easy to reason about. 🧠✨
