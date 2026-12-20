# Module 34 — Class Relationships and Architectural Modelling 🏛️

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VI:** Design and Architecture 🏗️  
> **Module:** 34 of 48 📚  
> **Technical Track:** System Structure, Architectural Modelling and Component Design ⚙️  
> **Professional Track:** Architecture Documentation and Engineering Decision-Making 🤝  
> **Training Level:** L2 → L3 🚀

---

# 1. Welcome to Software Architecture! 🧠

Imagine that your university asks you to develop a complete University Management System.

The system must support:

- Student registration.
- Faculty management.
- Course management.
- Attendance.
- Examinations.
- Fee payments.
- Notifications.
- Authentication.
- Academic records.

You already know how to create classes.

For example:

```text
Student
Faculty
Course
Department
Enrolment
Examination
Payment
Notification
```

You also know how to connect those classes using associations, inheritance, composition and interfaces.

But here is a new problem. 🤔

Suppose your application contains 500 classes.

Should every class communicate directly with every other class?

Should payment logic be mixed with student registration?

Should notification code be copied into every module?

Should every feature access the database independently?

Should the entire application be placed inside one enormous source file?

Hopefully not. 😭

We need a higher-level design that explains how the entire system is organised.

That is the purpose of **software architecture and architectural modelling**. 🏛️

## 1.1 What is software architecture?

Software architecture is the high-level organisation of a software system.

It describes important structural decisions, including:

- Major system components.
- Subsystems and modules.
- Responsibilities.
- Architectural boundaries.
- Communication between components.
- Data ownership.
- External integrations.
- Deployment structure.
- Architectural constraints.
- Important design decisions.

In simple language:

**Software architecture describes how the major parts of a software system fit together to form one working system.** 🎯

## 1.2 A real-world analogy — Designing a city 🏙️

Imagine designing a city.

You cannot simply construct random buildings wherever you want.

You need:

- Residential areas.
- Hospitals.
- Schools.
- Roads.
- Electricity networks.
- Water supply.
- Communication infrastructure.
- Public transportation.

Each part has a responsibility.

The parts must also communicate and cooperate.

Software architecture follows the same idea.

```text
                  🏙️ CITY ARCHITECTURE
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
      RESIDENTIAL       HOSPITALS       TRANSPORT
          |               |               |
          +---------------+---------------+
                          |
                          v
                    CONNECTED CITY


                  💻 SOFTWARE ARCHITECTURE
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
       STUDENTS         PAYMENTS       EXAMINATIONS
          |               |               |
          +---------------+---------------+
                          |
                          v
                  CONNECTED SOFTWARE
```

The objective is not simply to create components.

The objective is to create components that cooperate through understandable and controlled relationships. 🤝

---

# 2. From Classes to Complete Software Systems 🔭

Let's understand how software design grows in complexity.

### Level 1 — Class

A class describes the structure and behaviour of an individual type.

```text
+----------------------+
| Student              |
+----------------------+
| - name: String       |
| - studentId: String  |
+----------------------+
| + enrol(): void      |
+----------------------+
```

### Level 2 — Object Relationships

Multiple classes connect to represent a domain.

```text
Student -------- Enrolment -------- Course
```

### Level 3 — Modules

Related classes are organised into modules.

```text
STUDENT MANAGEMENT
    |
    +-- Student
    +-- StudentProfile
    +-- AcademicRecord
```

### Level 4 — Subsystems

Related modules form larger functional areas.

```text
UNIVERSITY MANAGEMENT
    |
    +-- Student Subsystem
    +-- Academic Subsystem
    +-- Examination Subsystem
    +-- Finance Subsystem
```

### Level 5 — Complete Architecture

Subsystems cooperate through defined interfaces and communication mechanisms.

```text
             UNIVERSITY SYSTEM
                    |
       +------------+------------+
       |            |            |
       v            v            v
   ACADEMIC      FINANCE      IDENTITY
    SYSTEM       SYSTEM        SYSTEM
       |            |            |
       +------------+------------+
                    |
                    v
              DATA PLATFORM
                    |
                    v
               DATABASES
```

This is the architectural perspective.

### The hierarchy to remember

```text
CLASS
  |
  v
OBJECT RELATIONSHIPS
  |
  v
MODULES
  |
  v
SUBSYSTEMS
  |
  v
COMPONENTS
  |
  v
SOFTWARE ARCHITECTURE
  |
  v
DEPLOYED SYSTEM
```

These levels are related, but they are not interchangeable.

For example, a component may contain several classes, and a subsystem may contain several components.

---

# 3. Important Architectural Vocabulary 📚

Before creating architectural diagrams, let's understand the language used by software engineers.

| Term | Meaning | Example |
|---|---|---|
| Class | Blueprint for objects | Student |
| Object | Runtime instance | `student1` |
| Module | Logical grouping of related code | Student Management |
| Package | Organisational namespace or model grouping | `university.student` |
| Component | Modular software unit with defined responsibilities and interfaces | Authentication Component |
| Subsystem | A larger functional area of a system | Academic Subsystem |
| Service | A capability exposed through an interface | Payment Service |
| System | A complete collection of cooperating elements | University Platform |
| Architecture | High-level organisation and design decisions | Layered Architecture |
| Deployment Node | Computational environment hosting software | Application Server |

### Important distinction

A module, component, subsystem and service are not automatically the same thing.

Their meanings depend partly on the programming language, modelling context and architecture.

For example:

- A Python module is generally a source-level organisation unit.
- A Java package organises related types.
- A UML component represents a modular architectural element.
- A microservice is an independently deployable service in a distributed architecture.
- A subsystem is a broader functional grouping.

Never assume that every folder in your repository represents an architectural component.

---

# 4. Architectural Boundaries — Where Does One Part End? 🚧

This is one of the most important concepts in architecture.

Imagine that your university application contains a Finance Module and a Student Module.

The Finance Module handles:

- Fee calculation.
- Payment status.
- Refunds.
- Invoices.

The Student Module handles:

- Student registration.
- Profiles.
- Academic information.

Should the Student Module directly modify internal payment calculations?

No.

It should communicate through an agreed interface.

That interface defines a boundary.

## 4.1 What is an architectural boundary?

An architectural boundary defines the separation between responsibilities, implementation details or areas of control within a system.

It helps determine:

- Which component owns particular data.
- Which component performs a particular operation.
- Which operations are exposed.
- Which implementation details remain private.
- How communication takes place.

### Visualisation

```text
+--------------------------------------+
|          STUDENT SUBSYSTEM           |
|                                      |
|  StudentService                      |
|  StudentRepository                   |
|  StudentProfile                      |
+--------------------------------------+
                  |
                  |
           PUBLIC INTERFACE
                  |
                  v
+--------------------------------------+
|          FINANCE SUBSYSTEM           |
|                                      |
|  PaymentService                      |
|  InvoiceManager                      |
|  RefundProcessor                     |
+--------------------------------------+
```

The Student Subsystem does not need to know how the Finance Subsystem internally processes payments.

It only needs to understand the exposed contract.

## 4.2 Why are boundaries important?

Without boundaries:

- Responsibilities become mixed.
- Changes spread across unrelated modules.
- Testing becomes difficult.
- Security becomes harder to control.
- Teams interfere with each other's work.
- Reuse becomes complicated.

With good boundaries:

- Responsibilities become clearer.
- Components can evolve independently.
- Internal details can change without affecting every consumer.
- Testing becomes more focused.
- Ownership becomes easier to establish.

### Engineering principle

**Hide implementation details; expose only the capabilities other components genuinely need.** 🔐

---

# 5. Modularity — Breaking a Large System into Smaller Parts 🧩

Imagine receiving a 2,000-page textbook.

Would you prefer one enormous unorganised paragraph or properly separated chapters?

Obviously, chapters.

Software needs the same organisation.

## 5.1 What is modularity?

Modularity is the practice of dividing a software system into smaller, meaningful and relatively independent units.

Each module should have a clear responsibility.

Example:

```text
UNIVERSITY MANAGEMENT SYSTEM
              |
      +-------+-------+
      |       |       |
      v       v       v
   STUDENT  ACADEMIC FINANCE
   MODULE   MODULE   MODULE
      |       |       |
      v       v       v
   Student  Course  Payment
   Profile  Exam    Invoice
   Records  Result  Refund
```

## 5.2 Benefits of modularity

| Benefit | Explanation |
|---|---|
| Maintainability | Changes can be made within a focused area |
| Reusability | Suitable modules may be reused |
| Testability | Modules can be tested independently |
| Understandability | Responsibilities are easier to understand |
| Team Collaboration | Different teams can work on separate areas |
| Extensibility | New capabilities can be introduced more safely |
| Fault Isolation | Problems may be contained within a smaller area |

## 5.3 Modularity is not merely creating folders

Consider this structure:

```text
src/
├── student/
├── payment/
├── examination/
└── notification/
```

This looks modular.

But what if every module imports every other module?

Then the system may still be tightly interconnected.

```text
Student <----> Payment
   ^              ^
   |              |
   v              v
Examination <--> Notification
```

Folders alone do not guarantee modular architecture.

True modularity also requires meaningful responsibilities, controlled dependencies and well-defined interfaces.

---

# 6. Separation of Concerns — One Component, One Main Responsibility 🎯

Imagine a single class responsible for:

- Registering students.
- Sending emails.
- Calculating fees.
- Generating examination results.
- Saving database records.
- Processing refunds.

That class would become a monster. 👹

This is a violation of good separation of concerns.

## 6.1 What is separation of concerns?

Separation of concerns means organising a system so that different responsibilities are handled by distinct parts.

For example:

```text
+----------------------+
| StudentService       |
+----------------------+
| Student operations   |
+----------------------+

+----------------------+
| PaymentService       |
+----------------------+
| Payment operations   |
+----------------------+

+----------------------+
| NotificationService  |
+----------------------+
| Notification delivery|
+----------------------+
```

Each component focuses on a particular concern.

### Real-world analogy

A hospital has:

- Doctors.
- Nurses.
- Pharmacists.
- Laboratory technicians.
- Administrative staff.

A doctor does not need to personally perform every administrative and laboratory operation.

Different responsibilities require different capabilities.

Software is similar.

## 6.2 Separation of concerns versus single responsibility

These concepts are related but operate at different levels.

- Separation of concerns is a broader design principle.
- The Single Responsibility Principle is a specific object-oriented design principle, formally covered in Module 37.

For now, remember:

**Keep unrelated responsibilities separate, and give each component a clear purpose.**

---

# 7. Architectural Views — One System, Different Perspectives 👀

A complete software architecture can be difficult to understand from one diagram.

Imagine viewing a city only from street level.

You cannot easily understand its entire road network.

Now imagine viewing it from above.

You see a different perspective.

Software architecture also uses multiple views.

A view represents a particular perspective of the system.

## 7.1 Logical view

Describes major logical elements:

- Classes.
- Packages.
- Components.
- Subsystems.
- Responsibilities.

Question:

**What are the important logical parts of the system?**

## 7.2 Development view

Describes how the software is organised for development.

Examples:

- Source-code modules.
- Packages.
- Repositories.
- Build units.
- Libraries.

Question:

**How is the software organised for developers?**

## 7.3 Process view

Describes runtime behaviour and execution.

Examples:

- Processes.
- Threads.
- Communication.
- Concurrent activities.
- Runtime services.

Question:

**How does the system execute?**

## 7.4 Physical or deployment view

Describes where software executes.

Examples:

- Servers.
- Containers.
- Mobile devices.
- Databases.
- Network connections.

Question:

**Where does the software run?**

## 7.5 Scenario or use-case view

Describes important scenarios that help validate the architecture.

Examples:

- User login.
- Course enrolment.
- Payment processing.
- Message delivery.

Question:

**How does the architecture support important user scenarios?**

### Visualisation — The same building from five cameras 📷

```text
             SOFTWARE ARCHITECTURE
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
     LOGICAL        DEVELOPMENT      PROCESS
      VIEW             VIEW           VIEW
       |               |               |
       v               v               v
   Components       Source Code      Runtime
   Responsibilities Packages         Execution
       |
       +---------------+---------------+
                       |
                       v
                 DEPLOYMENT VIEW
                       |
                       v
                 Servers/Devices
                       |
                       v
                 SCENARIO VIEW
                       |
                       v
                  User Workflows
```

These views are complementary.

A real architecture may use different view models and documentation frameworks depending on the project.

---

# 8. Architectural Modelling with UML 📐

Module 32 introduced Class and Object Diagrams.

Module 33 introduced Sequence, Activity and State Machine Diagrams.

Now we will use higher-level structural diagrams to model architectural organisation.

The most relevant UML diagrams include:

- Package Diagrams.
- Component Diagrams.
- Deployment Diagrams.
- Composite Structure Diagrams.
- Class Diagrams.

Let's study the most useful ones.

---

# 9. Package Diagrams — Organising Software into Logical Groups 📦

Imagine a university application with hundreds of classes.

You can organise them into packages.

A package represents a grouping of related model elements.

It helps organise a large model into manageable sections.

## 9.1 Basic package notation

A UML package is commonly represented by a folder-like shape.

```text
     +-----------------------------+
     | StudentManagement            |
     +-----------------------------+
     |                             |
     | Student                     |
     | StudentProfile              |
     | AcademicRecord              |
     | StudentService              |
     |                             |
     +-----------------------------+
```

## 9.2 Example architecture

```text
+----------------------+
| University           |
+----------------------+
          |
    +-----+-----+
    |     |     |
    v     v     v
 Student Academic Finance
 Package Package Package
```

## 9.3 Package dependencies

Packages can depend on other packages.

Example:

```text
StudentManagement
        |
        | depends on
        v
AcademicManagement
```

A dependency arrow indicates that one package relies on elements in another package.

### Why use package diagrams?

They help:

- Organise large codebases.
- Identify dependency directions.
- Understand subsystem boundaries.
- Document architectural organisation.
- Detect unwanted coupling.

## 9.4 Dependency direction matters

Consider:

```text
Presentation
     |
     v
Application
     |
     v
Domain
```

This suggests a layered dependency structure.

A more detailed architecture may use abstractions to control how infrastructure implementations connect to domain-level contracts.

We will study dependency management more deeply in Module 35.

---

# 10. Component Diagrams — The Building Blocks of Architecture 🧱

Now we reach one of the most important diagrams in this module.

A class diagram shows classes.

A component diagram shows larger modular software elements and their relationships.

## 10.1 What is a component?

A UML component represents a modular part of a system that encapsulates implementation and exposes or requires defined interfaces.

Examples:

- Authentication Component.
- Payment Component.
- Notification Component.
- Reporting Component.
- Storage Component.

A component can contain many classes, packages and internal elements.

### Analogy — A computer motherboard

A computer motherboard contains separate components:

- CPU.
- RAM.
- Storage interfaces.
- Network interfaces.
- Power circuits.

Each has a responsibility.

They communicate through defined connections.

A software component works similarly.

## 10.2 Component notation

A component can be represented using a UML component rectangle with the component icon or equivalent notation.

```text
+--------------------------------+
| <<component>>                  |
|                                |
|       Payment Component        |
|                                |
+--------------------------------+
```

## 10.3 Components and classes

| Class | Component |
|---|---|
| Models an object type | Models a modular system unit |
| Contains attributes and operations | Encapsulates implementation and interfaces |
| Usually part of object-oriented design | Usually part of architectural design |
| Example: Student | Example: Student Management Component |

A component may contain many classes.

## 10.4 Component architecture example

```text
              UNIVERSITY PLATFORM
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
   STUDENT           ACADEMIC         FINANCE
  COMPONENT         COMPONENT       COMPONENT
       |               |               |
       +---------------+---------------+
                       |
                       v
               NOTIFICATION COMPONENT
```

This is a simplified logical architecture.

It does not yet specify how components communicate.

---

# 11. Provided and Required Interfaces 🔌

Components communicate through interfaces.

Let's use a real-world analogy.

A wall socket exposes a standard interface.

You do not need to understand the internal electricity generation process to plug in a suitable device.

You only need to follow the interface requirements.

Software components work similarly.

## 11.1 Provided interface

A provided interface describes a service or capability that a component offers to other components.

Example:

Payment Component provides:

- `processPayment()`.
- `refundPayment()`.
- `getPaymentStatus()`.

## 11.2 Required interface

A required interface describes a service that a component needs from another component.

Example:

Notification Component may require:

- Message delivery.
- User contact information.
- Template rendering.

### Visualisation

```text
+---------------------+
| Payment Component   |
|                     |
|       (Payment API) |
+---------------------+
```

A provided interface is commonly represented using a lollipop symbol.

A required interface is commonly represented using a socket symbol.

A ball-and-socket connection indicates a compatible interface relationship.

## 11.3 Why are interfaces important?

Interfaces:

- Hide internal implementation.
- Define communication contracts.
- Support interchangeable implementations.
- Reduce direct dependencies.
- Help teams develop components independently.

This connects directly to Module 24, where we studied abstraction and interfaces.

---

# 12. Component Ports and Connectors 🔗

A component can expose interfaces through ports.

A port represents a specific interaction point on a component.

Example:

```text
+--------------------------------+
| Payment Component              |
|                                |
|  [Payment Port]                |
|                                |
+--------------------------------+
```

A connector links compatible interaction points.

This helps describe how internal or external components communicate.

### Example

```text
+-------------------+       +--------------------+
| Order Component   |------>| Payment Component  |
|                   |       |                    |
| Required Payment  |       | Provided Payment   |
| Interface         |       | Interface          |
+-------------------+       +--------------------+
```

The connector indicates a communication relationship.

The actual implementation may use:

- A function call.
- An in-process interface.
- HTTP.
- gRPC.
- A message broker.
- An event stream.

The UML connector does not automatically prescribe a specific communication technology.

---

# 13. Component Dependencies and Realisation 🧩

Components may depend on other components.

Example:

```text
+-------------------+
| Order Component   |
+-------------------+
          |
          | uses
          v
+-------------------+
| Payment Component |
+-------------------+
```

A component may also realise an interface specification.

For example:

```text
       <<interface>>
       PaymentGateway
              △
              |
           - - -
              |
       +---------------+
       | CardGateway   |
       +---------------+
```

The interface describes the contract.

The concrete component provides the implementation.

This is particularly useful when designing extensible systems.

---

# 14. Deployment Diagrams — Where Does Software Actually Run? 🌍

So far, we have designed logical components.

But where do these components execute?

Suppose you create a web application.

It may run across:

- A user's laptop.
- A web server.
- An application server.
- A database server.
- An external payment provider.

A deployment diagram describes this physical or execution environment.

## 14.1 What is a deployment diagram?

A UML Deployment Diagram represents the physical deployment structure of a system.

It models:

- Deployment nodes.
- Execution environments.
- Deployed artifacts.
- Communication paths.
- Hardware and software environments.

### Mental model — A software travel map 🗺️

Imagine your application as a group of travellers.

Each traveller must know where they are staying.

A deployment diagram shows which machine or environment hosts each software artefact.

## 14.2 Deployment nodes

A deployment node represents a computational resource or environment.

Examples:

- Laptop.
- Mobile phone.
- Web server.
- Database server.
- Container runtime.
- Cloud virtual machine.

A node may represent hardware or a software execution environment.

## 14.3 Artifacts

An artifact represents a physical piece of information used or produced during software development or deployment.

Examples:

- Executable file.
- JAR file.
- DLL.
- Container image.
- Configuration file.
- Database migration package.

## 14.4 Basic deployment diagram

```text
+--------------------------------------+
| <<device>> User Device               |
|                                      |
|   Web Browser                        |
+--------------------------------------+
                 |
                 | HTTPS
                 |
                 v
+--------------------------------------+
| <<node>> Application Server          |
|                                      |
|   university-api.jar                 |
+--------------------------------------+
                 |
                 | SQL
                 |
                 v
+--------------------------------------+
| <<node>> Database Server             |
|                                      |
|   University Database                |
+--------------------------------------+
```

This shows where different parts of the system are deployed.

## 14.5 Execution environments

An execution environment is a software environment hosted by a node.

Examples:

- JVM.
- .NET CLR.
- Node.js.
- Python runtime.
- Docker container runtime.

A deployment node may contain an execution environment, which hosts one or more artifacts.

### Example

```text
+--------------------------------------+
| Physical Server                      |
|                                      |
|  +--------------------------------+  |
|  | Docker Runtime                 |  |
|  |                                |  |
|  |  +--------------------------+  |  |
|  |  | University API Container |  |  |
|  |  +--------------------------+  |  |
|  |                                |  |
|  +--------------------------------+  |
+--------------------------------------+
```

This is a simplified illustration of nested execution environments.

---

# 15. Component Diagram vs Deployment Diagram 🔥

These diagrams are often confused.

Let's make the difference clear.

### Component diagram

Shows the logical software components and their interfaces.

```text
Student Component
       |
       v
Payment Component
       |
       v
Notification Component
```

### Deployment diagram

Shows where the software artefacts are hosted.

```text
Mobile Device
      |
      v
Application Server
      |
      v
Database Server
```

### Comparison

| Component Diagram | Deployment Diagram |
|---|---|
| Logical software structure | Physical or execution structure |
| Shows components | Shows nodes |
| Shows interfaces | Shows deployed artifacts |
| Shows component relationships | Shows deployment and communication paths |
| Focuses on modularity | Focuses on runtime placement |

A component can be deployed inside a container or process.

A deployment node may host multiple components.

There is no universal one-to-one mapping between components and machines.

---

# 16. Architectural Styles — Different Ways to Organise Software 🏛️

Now that we understand components and deployment, let's explore architectural styles.

An architectural style describes a general approach to organising a software system.

Different styles are suitable for different requirements.

There is no single architecture that is best for every application.

## 16.1 Layered Architecture

This is one of the most common architectural styles.

A system is organised into layers, each responsible for a particular category of work.

A typical application may contain:

1. Presentation Layer.
2. Application Layer.
3. Domain Layer.
4. Infrastructure Layer.

### Visualisation

```text
+----------------------------------+
|       PRESENTATION LAYER         |
|       UI / Controllers           |
+----------------------------------+
                 |
                 v
+----------------------------------+
|        APPLICATION LAYER         |
|        Use Cases / Services       |
+----------------------------------+
                 |
                 v
+----------------------------------+
|           DOMAIN LAYER           |
|      Entities / Business Rules   |
+----------------------------------+
                 ^
                 |
+----------------------------------+
|       INFRASTRUCTURE LAYER       |
| Database / External APIs / Files |
+----------------------------------+
```

This illustration represents a common dependency-oriented layered design.

In a strict layered architecture, dependencies usually flow towards lower layers.

However, more sophisticated architectures may use dependency inversion so that infrastructure implements interfaces defined by inner layers.

### Responsibilities

**Presentation Layer**

- Receives user input.
- Displays results.
- Handles interaction concerns.

**Application Layer**

- Coordinates use cases.
- Orchestrates business operations.
- Manages application workflows.

**Domain Layer**

- Contains domain rules.
- Models business concepts.
- Protects domain invariants.

**Infrastructure Layer**

- Implements persistence.
- Communicates with external APIs.
- Handles technical integrations.

### Advantages

- Clear organisation.
- Easier onboarding.
- Understandable responsibilities.
- Good starting point for many applications.

### Disadvantages

- Layers may become unnecessarily coupled.
- Excessive pass-through code can develop.
- Domain logic may leak into presentation or infrastructure.
- Large applications can become difficult to scale as one deployment unit.

---

# 17. Client-Server Architecture 🌐

Client-server architecture separates service consumers from service providers.

A client requests functionality.

A server provides it.

Example:

```text
+------------------+
| Mobile App       |
+------------------+
         |
         | HTTP Request
         v
+------------------+
| Backend Server   |
+------------------+
         |
         | Database Query
         v
+------------------+
| Database Server  |
+------------------+
```

### Examples

- Web browser and web server.
- Mobile application and backend API.
- Desktop application and remote service.

### Advantages

- Centralised business logic.
- Shared services.
- Multiple clients can use the same backend.
- Easier centralised data management.

### Challenges

- Network failures.
- Server availability.
- Authentication.
- Latency.
- Scalability.
- API compatibility.

---

# 18. Monolithic Architecture 🧱

A monolithic application is generally built and deployed as one application unit.

Its internal code can still be modular.

Example:

```text
       UNIVERSITY APPLICATION
                  |
       +----------+----------+
       |          |          |
       v          v          v
    Student     Finance    Academic
     Module      Module     Module
       |          |          |
       +----------+----------+
                  |
                  v
            One Deployment
```

### Important clarification

Monolithic does not mean poorly written.

A monolith can have:

- Clean architecture.
- Strong module boundaries.
- Excellent testing.
- Clear domain models.
- Good internal modularity.

The key distinction is its deployment and runtime organisation.

### Advantages

- Simpler initial deployment.
- Easier local development.
- Straightforward in-process communication.
- Often simpler transactional consistency.
- Lower operational complexity for small systems.

### Disadvantages

- Large deployments may become expensive.
- Independent scaling of individual modules is limited.
- Poor internal boundaries can make changes risky.
- Large teams may experience coordination difficulties.

---

# 19. Microservices Architecture 🧩

Microservices architecture organises an application as a collection of relatively small, independently deployable services.

Each service owns a specific capability or business responsibility.

Example:

```text
                 API GATEWAY
                      |
        +-------------+-------------+
        |             |             |
        v             v             v
    STUDENT        PAYMENT       NOTIFICATION
    SERVICE        SERVICE         SERVICE
        |             |             |
        v             v             v
    Student DB    Payment DB     Message DB
```

Each service may be deployed independently.

Services communicate through mechanisms such as:

- HTTP APIs.
- gRPC.
- Message queues.
- Event streams.

### Advantages

- Independent deployment.
- Independent scaling.
- Technology flexibility.
- Team autonomy.
- Fault isolation when designed properly.

### Challenges

- Network failures.
- Distributed data consistency.
- Observability.
- Service discovery.
- Authentication between services.
- Deployment complexity.
- Distributed debugging.
- Version compatibility.

### Very important warning

Microservices are not automatically better than monoliths.

For a small project, a well-structured modular monolith may be a better engineering decision.

Microservices introduce operational complexity.

Do not use them merely because they sound impressive. 😭

---

# 20. Event-Driven Architecture ⚡

In event-driven architecture, components communicate through events.

An event represents something that has happened.

Examples:

- `StudentRegistered`.
- `PaymentCompleted`.
- `CourseEnrolled`.
- `MessageReceived`.

A component publishes an event.

Other components subscribe to events they care about.

### Visualisation

```text
       STUDENT SERVICE
              |
              |
      StudentRegistered
              |
              v
        EVENT BROKER
          /       \
         /         \
        v           v
 Notification    Analytics
   Service        Service
```

When a student registers:

- NotificationService sends a welcome message.
- AnalyticsService records the event.

The Student Service does not necessarily need to know the internal details of those consumers.

### Advantages

- Loose communication between producers and consumers.
- Asynchronous processing.
- Extensible event consumers.
- Suitable for workflows involving multiple systems.

### Challenges

- Event ordering.
- Duplicate delivery.
- Eventual consistency.
- Retry policies.
- Dead-letter handling.
- Event schema evolution.

### Important distinction

An event says:

**Something happened.**

A command says:

**Please perform this action.**

For example:

- `PaymentCompleted` is an event.
- `ProcessPayment` is a command.

This distinction becomes important in distributed systems.

---

# 21. Hexagonal Architecture — Ports and Adapters 🔌

Hexagonal Architecture is also known as Ports and Adapters Architecture.

It organises an application around its core domain and application behaviour.

External technologies interact with the core through ports and adapters.

### Visualisation

```text
          WEB API ADAPTER
                 |
                 v
       +----------------------+
       |                      |
       |   APPLICATION CORE   |
       |                      |
       |  Domain Rules        |
       |  Use Cases           |
       |  Interfaces / Ports  |
       |                      |
       +----------------------+
          ^              ^
          |              |
          |              |
     DATABASE         PAYMENT
      ADAPTER          ADAPTER
```

### Ports

Ports define the interaction contracts.

Examples:

- PaymentGateway.
- StudentRepository.
- NotificationSender.

### Adapters

Adapters implement those contracts for particular technologies.

Examples:

- PostgreSQLRepository.
- StripePaymentAdapter.
- EmailNotificationAdapter.

### Why is this useful?

Suppose you change your database from SQLite to PostgreSQL.

If the application core depends on a repository abstraction, you may be able to replace the persistence adapter without redesigning the entire domain.

The degree of change depends on the database-specific behaviour and the quality of the abstraction.

---

# 22. Clean Architecture — Protecting the Core of the Application 🛡️

Clean Architecture emphasises keeping important business rules independent of external technical details.

A common conceptual arrangement uses concentric layers.

```text
+------------------------------------------+
|              FRAMEWORKS                  |
|                                          |
|  +------------------------------------+  |
|  |          INTERFACE ADAPTERS        |  |
|  |                                    |  |
|  |  +------------------------------+  |  |
|  |  |        APPLICATION           |  |  |
|  |  |                              |  |  |
|  |  |  +------------------------+  |  |  |
|  |  |  |        DOMAIN          |  |  |  |
|  |  |  |                        |  |  |  |
|  |  |  +------------------------+  |  |  |
|  |  +------------------------------+  |  |
|  +------------------------------------+  |
+------------------------------------------+
```

The central idea is that important business rules should not depend directly on external frameworks, databases or user-interface technologies.

The Dependency Rule describes how source-code dependencies should point towards the more central policy layers.

### Example

A fee-calculation rule should not need to know whether the user interface is React or Android.

Likewise, it should not need to know whether records are stored in PostgreSQL or SQLite.

The domain should focus on the business rules.

Infrastructure provides technical implementations.

---

# 23. Architecture Style Comparison ⚖️

| Style | Main Idea | Best-Suited Situations | Major Challenge |
|---|---|---|---|
| Layered | Organise responsibilities into layers | Business applications | Layer coupling |
| Client-Server | Clients request server capabilities | Web and mobile applications | Network dependency |
| Monolithic | One application deployment unit | Small to medium systems | Scaling and change coordination |
| Microservices | Independently deployable services | Large distributed systems | Operational complexity |
| Event-Driven | Components communicate through events | Asynchronous workflows | Event consistency and observability |
| Hexagonal | Core communicates through ports and adapters | Systems needing replaceable integrations | Designing useful boundaries |
| Clean Architecture | Protect business rules from infrastructure | Complex domain-driven applications | Additional abstraction and discipline |

Architectural styles are not always mutually exclusive.

A system can combine several approaches.

For example, a microservice may use Clean Architecture internally and communicate with other services through events.

---

# 24. Architectural Modelling of a University Management System 🏫

Let's combine everything into a larger example.

## 24.1 System requirements

The system must provide:

- Student registration.
- Course management.
- Enrolment.
- Attendance.
- Examination management.
- Fee processing.
- Notifications.
- Authentication.

## 24.2 Identify major subsystems

```text
              UNIVERSITY PLATFORM
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
    ACADEMIC         FINANCE        IDENTITY
    SUBSYSTEM        SUBSYSTEM      SUBSYSTEM
       |               |               |
       v               v               v
   Courses          Payments        Accounts
   Enrolments       Invoices        Sessions
   Examinations     Refunds         Permissions
```

## 24.3 Identify components

Academic Subsystem:

- Student Management Component.
- Course Management Component.
- Enrolment Component.
- Examination Component.

Finance Subsystem:

- Payment Component.
- Invoice Component.
- Refund Component.

Identity Subsystem:

- Authentication Component.
- Authorisation Component.
- Session Component.

## 24.4 Define interfaces

Examples:

```text
StudentManagement
    provides StudentProfileAPI

CourseManagement
    provides CourseCatalogAPI

Payment
    provides PaymentAPI

Notification
    provides NotificationAPI
```

## 24.5 Define communication

Examples:

- Enrolment Component requests student eligibility.
- Enrolment Component requests course availability.
- Payment Component processes fee payments.
- Notification Component delivers confirmation messages.

## 24.6 Define deployment

A possible initial deployment:

```text
                USER DEVICES
                     |
                     | HTTPS
                     v
              WEB APPLICATION
                     |
                     v
              APPLICATION SERVER
                     |
          +----------+----------+
          |          |          |
          v          v          v
       ACADEMIC    FINANCE    IDENTITY
       MODULES     MODULES    MODULES
          |          |          |
          +----------+----------+
                     |
                     v
                DATABASE
```

This could be deployed as a modular monolith.

A future version might split selected capabilities into independent services if justified by operational and business requirements.

---

# 25. PlantUML — Creating Architectural Diagrams 🛠️

Now let's implement our architectural models using text-based diagramming.

PlantUML supports package, component and deployment diagrams.

Documentation:

https://plantuml.com/

## 25.1 Package Diagram

```plantuml
@startuml

package "University Platform" {

    package "Student Management" {
        class Student
        class StudentProfile
        class AcademicRecord
    }

    package "Academic Management" {
        class Course
        class Enrolment
        class Examination
    }

    package "Finance Management" {
        class Payment
        class Invoice
        class Refund
    }
}

@enduml
```

This creates a package-level organisation.

## 25.2 Package Dependencies

```plantuml
@startuml

package "Presentation" as UI
package "Application" as APP
package "Domain" as DOMAIN
package "Infrastructure" as INFRA

UI ..> APP
APP ..> DOMAIN
INFRA ..> DOMAIN

@enduml
```

This illustrates a dependency-oriented design in which infrastructure implements or uses contracts defined by the domain.

The complete implementation must ensure that the intended dependency direction is respected.

## 25.3 Component Diagram

```plantuml
@startuml

component "Student Component" as STUDENT
component "Course Component" as COURSE
component "Payment Component" as PAYMENT
component "Notification Component" as NOTIFY

STUDENT --> COURSE : course information
STUDENT --> PAYMENT : fee request
PAYMENT --> NOTIFY : payment event

@enduml
```

## 25.4 Provided and Required Interfaces

```plantuml
@startuml

component "Order Component" as ORDER
component "Payment Component" as PAYMENT

interface "Payment API" as PAYMENT_API

PAYMENT - PAYMENT_API
ORDER ..> PAYMENT_API

@enduml
```

This illustrates an interface contract and a dependency on it.

For more complex component models, use PlantUML's dedicated interface and component syntax.

## 25.5 Deployment Diagram

```plantuml
@startuml

node "User Device" {
    artifact "Web Browser"
}

node "Application Server" {
    artifact "University API"
}

database "University Database" as DB

"Web Browser" --> "University API" : HTTPS
"University API" --> DB : SQL

@enduml
```

## 25.6 Complete Component Architecture

```plantuml
@startuml

package "University Platform" {

    component "Student Management" as STUDENT
    component "Academic Management" as ACADEMIC
    component "Finance Management" as FINANCE
    component "Identity Management" as IDENTITY
    component "Notification Service" as NOTIFY

    STUDENT --> ACADEMIC
    STUDENT --> IDENTITY
    STUDENT --> FINANCE

    FINANCE --> NOTIFY
    ACADEMIC --> NOTIFY
}

@enduml
```

These are simplified architectural models.

A production-quality design should specify interface contracts, data ownership, failure behaviour and deployment assumptions.

---

# 26. Mermaid — Architectural Diagrams Inside Markdown 📝

Mermaid can be useful when documenting architecture directly in GitHub Markdown.

Documentation:

https://mermaid.js.org/

## 26.1 Architecture Flowchart

```mermaid
flowchart TD
    UI[Presentation Layer]
    APP[Application Layer]
    DOMAIN[Domain Layer]
    INFRA[Infrastructure Layer]
    DB[(Database)]

    UI --> APP
    APP --> DOMAIN
    INFRA --> DOMAIN
    INFRA --> DB
```

## 26.2 Component-like Architecture

```mermaid
flowchart LR
    STUDENT[Student Component]
    ACADEMIC[Academic Component]
    PAYMENT[Payment Component]
    NOTIFY[Notification Component]

    STUDENT --> ACADEMIC
    STUDENT --> PAYMENT
    PAYMENT --> NOTIFY
```

## 26.3 Deployment-like Architecture

```mermaid
flowchart TD
    DEVICE[User Device]
    SERVER[Application Server]
    DB[(Database Server)]

    DEVICE -->|HTTPS| SERVER
    SERVER -->|SQL| DB
```

Mermaid flowcharts are useful architectural illustrations, but they are not a complete replacement for formal UML component or deployment notation.

---

# 27. Multi-Language Engineering Perspective 🌐

Architectural concepts remain useful across programming languages.

However, each ecosystem has its own mechanisms for organising and connecting software.

| Language | Common Organisation Mechanisms | Architectural Considerations |
|---|---|---|
| C++ | Namespaces, headers, libraries, modules | Build dependencies, ABI, memory ownership |
| Java | Packages, modules, interfaces, JARs | JVM, dependency injection, application frameworks |
| Python | Modules, packages, protocols | Dynamic imports, typing, packaging |
| C# | Namespaces, assemblies, projects | .NET dependency injection and project references |
| JavaScript | ES modules, packages | Runtime module loading and package dependencies |
| TypeScript | Modules, interfaces, packages | Compile-time types and JavaScript runtime behaviour |
| Kotlin | Packages, modules, interfaces | JVM or Kotlin Multiplatform targets |
| Swift | Modules, frameworks, protocols | Framework boundaries and platform integration |
| Go | Packages, modules, interfaces | Explicit dependencies and composition |
| Rust | Crates, modules, traits | Ownership, crate boundaries and compile-time guarantees |

### Important principle

A UML component is not automatically equivalent to a language package.

A component represents an architectural responsibility and boundary.

A language package is one possible implementation mechanism.

---

# 28. Architecture Quality Attributes — What Makes an Architecture Good? ⭐

An architecture is not good merely because it has many diagrams.

It must satisfy the important requirements of the system.

These requirements often include quality attributes.

## 28.1 Maintainability

How easily can developers understand and modify the software?

## 28.2 Scalability

Can the system handle increasing workloads?

## 28.3 Reliability

Can the system perform correctly under expected conditions?

## 28.4 Availability

Can users access the system when they need it?

## 28.5 Security

Can the system protect data, operations and identities?

## 28.6 Performance

Can the system respond within acceptable time and resource limits?

## 28.7 Testability

Can components and behaviours be tested effectively?

## 28.8 Portability

Can the system operate in different supported environments?

### Quality attribute comparison

| Quality Attribute | Example Architectural Concern |
|---|---|
| Performance | Reduce unnecessary network calls |
| Security | Enforce authentication and authorisation boundaries |
| Scalability | Scale high-demand components |
| Reliability | Handle failures and retries |
| Maintainability | Keep modules cohesive |
| Testability | Provide clear interfaces and test seams |
| Availability | Avoid unnecessary single points of failure |
| Portability | Minimise platform-specific assumptions |

### Important insight

Quality attributes can conflict.

For example:

- Stronger security checks may add latency.
- Replication can improve availability but complicate consistency.
- More abstraction can improve replaceability but increase complexity.
- Independent services can scale separately but increase operational overhead.

Architecture is about making justified trade-offs.

---

# 29. Architecture Decision Records — Documenting Why We Chose Something 📝

Imagine you are working in a team.

You decide to use a modular monolith instead of microservices.

Six months later, another developer asks:

"Why did we choose this architecture?"

If nobody documented the reasoning, the team may repeat the entire discussion.

This is why we use Architecture Decision Records (ADRs).

## 29.1 What is an ADR?

An Architecture Decision Record is a short document that captures an important architectural decision and its reasoning.

It commonly includes:

- Decision title.
- Status.
- Context.
- Decision.
- Consequences.
- Alternatives considered.

## 29.2 Example ADR

```markdown
# ADR-001: Use a Modular Monolith

## Status
Accepted

## Context
The University Management System is initially
being developed by a small engineering team.

## Decision
Use a modular monolithic architecture with
separate Student, Academic and Finance modules.

## Alternatives Considered
- Microservices
- Serverless architecture
- Modular monolith

## Consequences

### Positive
- Simpler deployment
- Easier local development
- Lower operational complexity
- Clear internal module boundaries

### Negative
- Independent deployment of modules is limited
- Scaling individual modules requires additional work
```

### Why ADRs matter

They preserve architectural reasoning.

They help new developers understand decisions.

They make trade-offs visible.

They prevent important decisions from becoming undocumented assumptions.

---

# 30. Architecture Governance and Design Reviews 🤝

In professional engineering, architecture is not a one-time drawing exercise.

It must be reviewed as the software evolves.

An architecture review examines:

- Requirement coverage.
- Component responsibilities.
- Dependency direction.
- Interface design.
- Security boundaries.
- Data ownership.
- Failure handling.
- Deployment assumptions.
- Operational complexity.

### Example review questions

1. Does each component have a clear responsibility?
2. Are dependencies understandable?
3. Can internal implementations change without breaking consumers?
4. Are security boundaries enforced?
5. Can important failures be handled?
6. Does the architecture meet performance requirements?
7. Is the system unnecessarily distributed?
8. Are deployment and maintenance costs acceptable?

### Architecture review workflow

```text
Requirements
     |
     v
Architecture Proposal
     |
     v
Design Diagrams
     |
     v
Technical Review
     |
     v
Trade-off Analysis
     |
     v
Decision Record
     |
     v
Implementation
     |
     v
Validation
     |
     v
Architecture Evolution
```

Architecture should evolve with the product.

A diagram that becomes outdated can mislead developers.

Keep architectural documentation aligned with important implementation changes.

---

# 31. Common Architectural Mistakes 🚨

| Mistake | Problem | Better Approach |
|---|---|---|
| Making everything a component | Excessive fragmentation | Create meaningful boundaries |
| Confusing folders with architecture | Organisation does not guarantee modularity | Define responsibilities and dependencies |
| Direct database access from every module | Data ownership becomes unclear | Use controlled persistence interfaces |
| One giant service | Responsibilities become mixed | Separate distinct capabilities |
| Premature microservices | Operational complexity increases | Start with justified boundaries |
| Excessive abstraction | Development becomes unnecessarily complicated | Abstract genuine variation |
| Circular module dependencies | Changes become difficult to isolate | Review dependency direction |
| Mixing UI and domain logic | Business rules become difficult to reuse and test | Separate presentation from domain behaviour |
| Ignoring failure handling | Architecture assumes perfect operation | Model failures and recovery |
| Ignoring security boundaries | Sensitive operations may be exposed | Enforce authentication and authorisation |
| No ADRs | Architectural reasoning disappears | Document important decisions |
| Outdated diagrams | Documentation misrepresents the system | Maintain diagrams during evolution |

---

# 32. Practical Engineering Laboratory 🧪

Complete these labs in order.

## Lab 01 — From Classes to Modules

Take the University Management System classes and group them into logical modules.

**Deliverable:** `LAB-01-MODULE-ORGANISATION.md`

## Lab 02 — Architectural Boundaries

Identify the boundaries between:

- Student Management.
- Academic Management.
- Finance Management.
- Identity Management.

**Deliverable:** `LAB-02-BOUNDARY-ANALYSIS.md`

## Lab 03 — Separation of Concerns

Identify responsibilities that should not be mixed inside one component.

**Deliverable:** `LAB-03-SEPARATION-OF-CONCERNS.md`

## Lab 04 — Package Diagram

Create a UML package diagram for the University Management System.

**Deliverable:** `LAB-04-PACKAGE-DIAGRAM.puml`

## Lab 05 — Package Dependencies

Represent dependencies between Presentation, Application, Domain and Infrastructure.

**Deliverable:** `LAB-05-PACKAGE-DEPENDENCIES.puml`

## Lab 06 — Component Identification

Identify at least six components and describe their responsibilities.

**Deliverable:** `LAB-06-COMPONENT-CATALOG.md`

## Lab 07 — Component Diagram

Create a component diagram showing:

- Student Component.
- Academic Component.
- Finance Component.
- Identity Component.
- Notification Component.

**Deliverable:** `LAB-07-COMPONENT-DIAGRAM.puml`

## Lab 08 — Interfaces and Connectors

Identify provided and required interfaces for the Payment and Notification Components.

**Deliverable:** `LAB-08-COMPONENT-INTERFACES.puml`

## Lab 09 — Deployment Diagram

Design a deployment diagram containing:

- User device.
- Application server.
- Database server.
- External notification provider.

**Deliverable:** `LAB-09-DEPLOYMENT-DIAGRAM.puml`

## Lab 10 — Layered Architecture

Create a layered architecture for a student registration application.

**Deliverable:** `LAB-10-LAYERED-ARCHITECTURE.md`

## Lab 11 — Architecture Style Comparison

Compare a modular monolith and microservices architecture for the same university system.

**Deliverable:** `LAB-11-ARCHITECTURE-COMPARISON.md`

## Lab 12 — Event-Driven Architecture

Model how StudentRegistered can trigger notification and analytics processing.

**Deliverable:** `LAB-12-EVENT-DRIVEN-ARCHITECTURE.puml`

## Lab 13 — Ports and Adapters

Design a payment integration using a PaymentGateway port and two concrete adapters.

**Deliverable:** `LAB-13-HEXAGONAL-ARCHITECTURE.md`

## Lab 14 — Architecture Decision Record

Write an ADR explaining your choice of architecture.

**Deliverable:** `LAB-14-ADR-001.md`

## Lab 15 — Architecture Review

Review your complete architecture for coupling, unclear boundaries and missing responsibilities.

**Deliverable:** `LAB-15-ARCHITECTURE-REVIEW.md`

---

# 33. Professional Engineering Assignment 💼

## Assignment ID: `STAGE-VI-M34-A01`

### Name: University Management System — Complete Architectural Blueprint

### Objective

Design a complete high-level architecture for the University Management System.

The architecture must explain how the system is divided into logical parts and how those parts communicate.

## Required functional areas

1. Student Management.
2. Academic Management.
3. Examination Management.
4. Finance Management.
5. Identity and Access Management.
6. Notification Management.

## Required diagrams

| Diagram | Objective |
|---|---|
| Package Diagram | Organise logical modules |
| Component Diagram | Show major components and interfaces |
| Deployment Diagram | Show runtime hosting and communication |
| Architecture Overview | Show major subsystems and boundaries |

## Required documentation

```text
STAGE-VI-M34-A01/
│
├── README.md
│
├── ARCHITECTURE_OVERVIEW.md
├── SYSTEM_BOUNDARIES.md
├── SUBSYSTEM_SPECIFICATION.md
├── COMPONENT_CATALOG.md
├── INTERFACE_SPECIFICATION.md
├── DEPENDENCY_MODEL.md
├── DEPLOYMENT_SPECIFICATION.md
├── ARCHITECTURE_STYLE_DECISION.md
├── QUALITY_ATTRIBUTES.md
│
├── DIAGRAMS/
│   ├── package-diagram.puml
│   ├── component-diagram.puml
│   ├── deployment-diagram.puml
│   └── architecture-overview.md
│
├── ADR/
│   ├── ADR-001-architecture-style.md
│   ├── ADR-002-data-ownership.md
│   └── ADR-003-component-communication.md
│
└── ARCHITECTURE_REVIEW.md
```

These are expected assignment deliverables, not files created automatically by this module.

## Evaluation criteria

| Category | Weight |
|---|---:|
| System decomposition | 10% |
| Architectural boundaries | 10% |
| Modularity and responsibilities | 10% |
| Package modelling | 10% |
| Component modelling | 15% |
| Interface modelling | 10% |
| Deployment modelling | 10% |
| Architecture style justification | 10% |
| ADR quality | 5% |
| Documentation and review | 10% |
| **Total** | **100%** |

---

# 34. Advanced Engineering Challenge 🔥

## Challenge ID: `STAGE-VI-M34-C01`

### Name: DHritii Companion OS — Unified AI Architecture Model

Design a high-level architecture for a modular AI companion platform.

The platform may contain:

- User Identity.
- Authentication.
- Conversation Management.
- Semantic Memory.
- AI Model Routing.
- Voice Processing.
- Search.
- Tool Execution.
- Notification.
- File Management.
- Storage.
- User Preferences.

### Task 1 — Identify architectural boundaries

Group the capabilities into logical subsystems.

Explain which subsystem owns each responsibility.

### Task 2 — Create a component model

Identify:

- Major components.
- Provided interfaces.
- Required interfaces.
- Component dependencies.
- External integrations.

### Task 3 — Define communication

Explain which operations should use:

- Direct function calls.
- Internal interfaces.
- HTTP APIs.
- Asynchronous events.
- Background jobs.

Justify the selection.

### Task 4 — Create a deployment model

Consider:

- Desktop client.
- Android client.
- Backend API.
- Database.
- AI provider.
- Background worker.

Represent their deployment and communication relationships.

### Task 5 — Architecture quality

Evaluate:

- Security.
- Privacy.
- Reliability.
- Maintainability.
- Extensibility.
- Performance.
- Offline behaviour.
- Failure recovery.

### Task 6 — Architecture Decision Records

Write at least three ADRs covering:

1. Architectural style.
2. Memory subsystem boundaries.
3. AI provider integration strategy.

### Advanced design question

Suppose the platform supports multiple AI providers, multiple storage backends and multiple notification channels.

Should the Conversation component directly depend on every provider implementation?

Or should it depend on stable abstractions that are implemented by replaceable adapters?

Create the architecture diagram and defend your decision.

---

# 35. Technical Assessment 📝

## Section A — Fundamentals

1. Define software architecture.
2. Differentiate a class, module, component and subsystem.
3. What is modularity?
4. Explain separation of concerns.
5. What is an architectural boundary?
6. Why are interfaces important?
7. What is an architectural view?
8. Explain logical and deployment views.
9. What is a package diagram?
10. What is a component diagram?

## Section B — UML Architectural Modelling

11. Explain package dependencies.
12. Define a UML component.
13. Differentiate provided and required interfaces.
14. What is a port?
15. What is a connector?
16. What is a deployment node?
17. What is an artifact?
18. Differentiate component and deployment diagrams.
19. What is an execution environment?
20. Why are deployment diagrams useful?

## Section C — Architectural Styles

21. Explain layered architecture.
22. Explain client-server architecture.
23. Define monolithic architecture.
24. Define microservices architecture.
25. Explain event-driven architecture.
26. What is Hexagonal Architecture?
27. Explain Clean Architecture.
28. Differentiate a modular monolith and microservices.
29. Explain architectural trade-offs.
30. What is an Architecture Decision Record?

## Section D — Application

31. Design a package diagram for a library management system.
32. Create a component diagram for an e-commerce application.
33. Design a deployment diagram for a mobile application.
34. Compare layered and event-driven architectures.
35. Design a modular architecture for a banking system.
36. Identify boundaries in an online shopping application.
37. Model a payment component with provided and required interfaces.
38. Write an ADR for selecting a modular monolith.
39. Explain how architecture supports maintainability.
40. Identify architectural risks in a poorly modularised application.

---

# 36. Professional Assessment 🤝

| Skill | Evidence |
|---|---|
| System Decomposition | Clear subsystem organisation |
| Boundary Design | Explicit responsibility boundaries |
| Component Design | Well-defined components |
| Interface Design | Stable contracts |
| Package Modelling | Logical grouping |
| Deployment Modelling | Correct runtime structure |
| Architecture Selection | Justified style choice |
| Trade-off Analysis | Documented advantages and risks |
| Architecture Documentation | Complete diagrams and specifications |
| Design Review | Ability to explain and defend decisions |

---

# 37. Mastery and Progress Tracker 📊

| Learning Area | Status |
|---|---|
| Software Architecture Fundamentals | ⬜ Not Started |
| Class-to-System Design | ⬜ Not Started |
| Modules and Subsystems | ⬜ Not Started |
| Architectural Boundaries | ⬜ Not Started |
| Modularity | ⬜ Not Started |
| Separation of Concerns | ⬜ Not Started |
| Architectural Views | ⬜ Not Started |
| Package Diagrams | ⬜ Not Started |
| Component Diagrams | ⬜ Not Started |
| Provided Interfaces | ⬜ Not Started |
| Required Interfaces | ⬜ Not Started |
| Ports and Connectors | ⬜ Not Started |
| Deployment Diagrams | ⬜ Not Started |
| Layered Architecture | ⬜ Not Started |
| Client-Server Architecture | ⬜ Not Started |
| Monolithic Architecture | ⬜ Not Started |
| Microservices Architecture | ⬜ Not Started |
| Event-Driven Architecture | ⬜ Not Started |
| Hexagonal Architecture | ⬜ Not Started |
| Clean Architecture | ⬜ Not Started |
| Quality Attributes | ⬜ Not Started |
| Architecture Decision Records | ⬜ Not Started |
| Architecture Review | ⬜ Not Started |
| Professional Assignment | ⬜ Not Started |
| Advanced Challenge | ⬜ Not Started |

### Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Architecture Concepts Understood |
| L2 | Basic Architectural Models Created |
| L3 | Complete System Architecture Designed |
| L4 | Architectural Trade-offs Evaluated |
| L5 | Professional Architecture Decisions Defended |

---

# 38. Completion Criteria 🎓

Module 34 is complete when you can:

- [ ] Explain software architecture.
- [ ] Differentiate classes, modules, components and subsystems.
- [ ] Identify architectural boundaries.
- [ ] Design modular systems.
- [ ] Apply separation of concerns.
- [ ] Explain different architectural views.
- [ ] Create package diagrams.
- [ ] Create component diagrams.
- [ ] Identify provided and required interfaces.
- [ ] Model ports and connectors.
- [ ] Create deployment diagrams.
- [ ] Explain layered architecture.
- [ ] Explain client-server architecture.
- [ ] Compare monolithic and microservices architectures.
- [ ] Understand event-driven architecture.
- [ ] Explain Hexagonal and Clean Architecture.
- [ ] Evaluate architecture quality attributes.
- [ ] Write Architecture Decision Records.
- [ ] Perform an architecture review.
- [ ] Complete `STAGE-VI-M34-A01`.
- [ ] Present and defend your architectural design.

---

# 39. Recommended Learning Resources 📖

- UML Specification — https://www.omg.org/spec/UML/
- PlantUML — https://plantuml.com/
- Mermaid — https://mermaid.js.org/
- C4 Model — https://c4model.com/
- Microsoft Architecture Center — https://learn.microsoft.com/en-us/azure/architecture/
- AWS Architecture Center — https://aws.amazon.com/architecture/
- Martin Fowler — https://martinfowler.com/
- Architecture Decision Records — https://adr.github.io/

### A useful additional concept: C4 Model

The C4 Model is a popular approach for visualising software architecture at multiple levels.

Its four main levels are:

1. Context — the system and its external environment.
2. Containers — major applications or deployable units.
3. Components — internal components of a container.
4. Code — implementation-level structures.

It complements UML and is especially useful for communicating architecture at different levels of detail.

---

# 40. The Final Mental Model 🧠

Let's bring everything together.

```text
                  SOFTWARE ARCHITECTURE
                            |
          +-----------------+-----------------+
          |                 |                 |
          v                 v                 v
       STRUCTURE         BOUNDARIES        DEPLOYMENT
          |                 |                 |
          v                 v                 v
       Packages          Interfaces          Nodes
       Components        Responsibilities    Artifacts
       Subsystems        Dependencies        Environments
          |                 |                 |
          +-----------------+-----------------+
                            |
                            v
                   ARCHITECTURAL STYLES
                            |
       +---------+----------+---------+---------+
       |         |          |         |         |
       v         v          v         v         v
     Layered  Monolith  Microservices Events  Hexagonal
                            |
                            v
                    QUALITY ATTRIBUTES
                            |
                            v
                 PROFESSIONAL ARCHITECTURE
```

## Golden Rules 🏆

1. Architecture describes the high-level organisation of a software system.
2. Classes and components operate at different modelling levels.
3. A module is not automatically a component or service.
4. Architectural boundaries define responsibilities and interactions.
5. Modularity requires more than creating folders.
6. Separation of concerns keeps unrelated responsibilities apart.
7. Different architectural views answer different questions.
8. Package diagrams organise logical model elements.
9. Component diagrams describe modular software units and interfaces.
10. Provided interfaces expose capabilities.
11. Required interfaces describe dependencies.
12. Deployment diagrams show where software is hosted.
13. Artifacts represent deployable or physical software elements.
14. Layered architecture separates responsibilities.
15. Monolithic applications can still be modular.
16. Microservices introduce distributed-system complexity.
17. Event-driven architecture supports asynchronous communication.
18. Ports and adapters help isolate external technologies.
19. Clean Architecture protects important business rules from infrastructure dependencies.
20. Quality attributes influence architectural decisions.
21. Architecture decisions should have documented reasoning.
22. Architecture must evolve with the software.

---

# 41. Module Status 🚀

| Component | Status |
|---|---|
| Software Architecture Fundamentals | Documentation Complete |
| Modules and Subsystems | Documentation Complete |
| Architectural Boundaries | Documentation Complete |
| Modularity and Separation of Concerns | Documentation Complete |
| Architectural Views | Documentation Complete |
| Package Diagrams | Documentation Complete |
| Component Diagrams | Documentation Complete |
| Interfaces, Ports and Connectors | Documentation Complete |
| Deployment Diagrams | Documentation Complete |
| Architectural Styles | Documentation Complete |
| Quality Attributes | Documentation Complete |
| Architecture Decision Records | Documentation Complete |
| PlantUML and Mermaid | Documentation Complete |
| C4 Model Introduction | Documentation Complete |
| Practical Labs | Pending Execution |
| Professional Assignment | Pending Execution |
| Advanced Engineering Challenge | Pending Execution |
| Mastery Assessment | Pending Execution |

---

# 42. Next Module Preview 🔭

## Module 35 — Coupling, Cohesion and Dependency Management 🔗

Now that we understand how to organise a complete system, we need to answer an important question:

**How do we make sure that our components are connected in the right way?** 🤔

In Module 35, we will study:

- Coupling and its different forms.
- Cohesion and its levels.
- Dependency graphs.
- Circular dependencies.
- Dependency direction.
- Dependency Inversion.
- Interface-based dependencies.
- Package and module dependency management.
- Architectural dependency rules.
- Refactoring tightly coupled systems.

We'll learn why a good software architecture aims for appropriately low coupling and high cohesion.

**Final takeaway:** Classes define individual building blocks, components organise responsibilities, and architecture explains how all the building blocks cooperate to create a complete software system. 🏛️💻
