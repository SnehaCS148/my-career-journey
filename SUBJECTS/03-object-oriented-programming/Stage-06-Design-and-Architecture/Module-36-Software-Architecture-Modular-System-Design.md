# Module 36 — Software Architecture and Modular System Design 🏛️

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VI:** Design and Architecture 🏗️  
> **Module:** 36 of 48 📚  
> **Technical Track:** Complete Software Architecture, Modular Design and System Integration ⚙️  
> **Professional Track:** Architecture Planning, Technical Specifications and Engineering Ownership 🤝  
> **Training Level:** L2 → L3 🚀

---

# 1. Welcome to the Architecture Control Room! 🧠

Imagine someone gives you the following requirement:

> Build an AI-powered University Management Platform that supports students, teachers, examinations, payments, notifications, authentication, document management and intelligent assistance. 🎓

You already know how to:

- Create classes and objects.
- Apply encapsulation and abstraction.
- Design inheritance and polymorphism.
- Model object relationships.
- Create UML diagrams.
- Design components.
- Control coupling and cohesion.
- Manage dependencies.

But can you now design the complete software system?

Can you decide:

- What the major subsystems should be?
- Which components belong together?
- Which component owns particular data?
- How different components communicate?
- How the application should be deployed?
- How failures should be handled?
- How the architecture can evolve?
- How multiple programming languages can cooperate?

That is what we will learn in this module. 🚀

## 1.1 What is software architecture?

**Software architecture is the fundamental organisation of a software system, including its major elements, their relationships, important design decisions and the principles governing its evolution.**

In simpler language:

Software architecture is the master plan explaining how an entire software system is designed, organised, connected, operated and maintained.

### The city analogy 🏙️

Imagine constructing a city.

You need to plan:

- Residential areas.
- Hospitals.
- Schools.
- Roads.
- Electricity.
- Water supply.
- Communication networks.
- Emergency services.

You cannot simply build everything randomly and hope it works.

A city needs an organised structure.

Software systems need the same thing.

```text
                  🏙️ CITY ARCHITECTURE
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
      BUILDINGS         ROADS         UTILITIES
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
       COMPONENTS     COMMUNICATION     SERVICES
          |               |               |
          +---------------+---------------+
                          |
                          v
                  CONNECTED SOFTWARE
```

The purpose of architecture is not simply to make software run.

It is to make software understandable, changeable, reliable, secure and suitable for its intended requirements. 🎯

---

# 2. The Evolution from Programming to Architecture 🔭

Let's understand how software engineering grows from a small programming task into complete system design.

### Level 1 — Programming

You write instructions that solve a problem.

```cpp
int add(int a, int b) {
    return a + b;
}
```

### Level 2 — Object-Oriented Design

You organise data and behaviour into classes.

```text
+---------------------+
| Student             |
+---------------------+
| - name              |
| - studentId         |
+---------------------+
| + register()        |
| + getProfile()      |
+---------------------+
```

### Level 3 — Object Relationships

You connect related classes.

```text
Student -------- Enrolment -------- Course
```

### Level 4 — Modular Design

You organise related classes into modules.

```text
Student Module
    |
    +-- Student
    +-- StudentProfile
    +-- AcademicRecord
```

### Level 5 — Component Architecture

You organise modules into larger architectural components.

```text
University Platform
    |
    +-- Student Component
    +-- Academic Component
    +-- Finance Component
```

### Level 6 — Complete Software Architecture

You define how components, infrastructure, external systems, deployment environments and operational processes work together.

```text
              COMPLETE SOFTWARE SYSTEM
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
   APPLICATION       INTEGRATION       INFRASTRUCTURE
    COMPONENTS        MECHANISMS          PLATFORM
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                  DEPLOYED PRODUCT
```

### The complete hierarchy

```text
PROGRAMMING
    |
    v
CLASSES AND OBJECTS
    |
    v
OBJECT RELATIONSHIPS
    |
    v
MODULES
    |
    v
COMPONENTS
    |
    v
SUBSYSTEMS
    |
    v
SOFTWARE ARCHITECTURE
    |
    v
COMPLETE SOFTWARE PRODUCT
```

Each level builds on the previous one.

---

# 3. Architecture Is More Than a Diagram 📐

This is an important concept.

Many beginners think architecture means drawing boxes and arrows.

Not quite. 😄

Diagrams are only one way to communicate architecture.

A complete architecture also includes:

- Architectural decisions.
- Design principles.
- Component responsibilities.
- Interface contracts.
- Dependency rules.
- Data ownership.
- Security requirements.
- Performance requirements.
- Deployment decisions.
- Failure-handling strategies.
- Evolution and maintenance policies.

Consider two developers.

Developer A creates a beautiful architecture diagram but cannot explain why the components are organised that way.

Developer B creates a simpler diagram and can justify every important boundary and dependency.

Developer B has demonstrated stronger architectural reasoning.

**Architecture is a set of important design decisions, not merely a collection of boxes.** 🧠

---

# 4. Architectural Drivers — What Determines the Architecture? 🎯

Before designing a system, we must understand what the system needs.

Imagine you are building a banking application.

Its architecture will be influenced by:

- Financial correctness.
- Security.
- Availability.
- Auditability.
- Regulatory requirements.
- Performance.
- Data consistency.

Now imagine building a simple personal notes application.

Its priorities may be different.

This means architecture must be driven by requirements.

## 4.1 What is an architectural driver?

An architectural driver is an important requirement, constraint or consideration that significantly influences architectural decisions.

Common architectural drivers include:

| Driver | Meaning | Example |
|---|---|---|
| Functional Requirements | What the system must do | Register students |
| Performance | How quickly operations must complete | Search response time |
| Scalability | Ability to handle increasing workload | More concurrent users |
| Security | Protection of systems and data | Access control |
| Availability | Ability to provide service | Service uptime |
| Reliability | Ability to operate correctly | Correct payment processing |
| Maintainability | Ease of modifying software | Modular components |
| Interoperability | Ability to cooperate with other systems | External payment API |
| Portability | Ability to operate in different environments | Linux and Windows support |
| Constraints | Restrictions on implementation | Required programming language |

## 4.2 Functional vs non-functional requirements

### Functional requirements

Describe what the system must do.

Examples:

- Register a student.
- Process a payment.
- Generate examination results.
- Send notifications.

### Non-functional requirements

Describe qualities or constraints governing how the system operates.

Examples:

- Protect personal information.
- Support a specified workload.
- Recover from failures.
- Maintain acceptable response times.

### Visualisation

```text
                 SYSTEM REQUIREMENTS
                          |
              +-----------+-----------+
              |                       |
              v                       v
        FUNCTIONAL               NON-FUNCTIONAL
        REQUIREMENTS              REQUIREMENTS
              |                       |
              v                       v
        WHAT TO DO               HOW WELL IT WORKS
              |                       |
              +-----------+-----------+
                          |
                          v
                  ARCHITECTURE DESIGN
```

### Example

Requirement:

"The system must process student fee payments."

Functional requirement:

- Submit a payment request.
- Record payment status.
- Generate an invoice.

Non-functional requirements:

- Prevent duplicate payment processing.
- Protect payment-related information.
- Handle provider timeouts.
- Maintain an audit trail.

The functional requirement identifies the capability.

The non-functional requirements influence how we architect that capability.

---

# 5. Quality Attribute Scenarios — Turning Vague Requirements into Testable Goals 📊

Suppose someone says:

"Our application should be fast."

What does fast mean?

One second?

Five seconds?

Ten milliseconds?

The requirement is too vague.

Architecture needs measurable expectations whenever practical.

A useful technique is a quality attribute scenario.

## 5.1 Structure of a quality attribute scenario

A commonly used structure includes:

1. Source — who or what generates the stimulus?
2. Stimulus — what happens?
3. Environment — under what conditions?
4. Response — how should the system react?
5. Response Measure — how will the response be evaluated?

### Example: Performance

| Element | Example |
|---|---|
| Source | Student |
| Stimulus | Searches for a course |
| Environment | Normal operating conditions |
| Response | System returns search results |
| Response Measure | 95% of requests complete within an agreed target |

The numerical target must come from actual requirements or measurement, not guesswork.

### Example: Availability

| Element | Example |
|---|---|
| Source | Monitoring system |
| Stimulus | Detects application process failure |
| Environment | Production deployment |
| Response | Service is restored |
| Response Measure | Recovery occurs within the agreed recovery objective |

### Example: Security

| Element | Example |
|---|---|
| Source | Unauthenticated user |
| Stimulus | Attempts to access restricted student records |
| Environment | Production environment |
| Response | Access is denied and recorded |
| Response Measure | No unauthorised record is disclosed |

Quality attribute scenarios help turn abstract expectations into engineering decisions and tests.

---

# 6. Architectural Trade-offs — There Is No Perfect Architecture ⚖️

Imagine you want:

- Maximum performance.
- Maximum security.
- Maximum availability.
- Minimum cost.
- Zero complexity.
- Infinite scalability.

Sounds amazing.

Unfortunately, real engineering involves trade-offs. 😭

For example:

| Decision | Possible Benefit | Possible Cost |
|---|---|---|
| More encryption | Stronger data protection | Additional processing and key-management complexity |
| More replicas | Higher availability | Consistency and coordination complexity |
| More services | Independent deployment | Network and operational complexity |
| More abstraction | Replaceable implementations | Additional design and maintenance |
| Caching | Lower latency | Invalidation and stale-data risks |
| Strict validation | Better data integrity | Additional processing and user friction |

### Architecture decision formula

A useful way to think about a decision is:

\[
\text{Decision Value} =
\text{Benefits} - \text{Costs} - \text{Risks}
\]

This is a conceptual model, not a universal numerical metric.

A good architect does not search for an imaginary perfect solution.

A good architect selects a solution that satisfies the most important requirements while managing its costs and risks.

---

# 7. Architectural Patterns and Styles 🏛️

An architectural style describes a general way of organising a system.

An architectural pattern provides a reusable solution structure for a recurring architectural problem.

Patterns are not ready-made solutions that must be copied blindly.

They are design approaches that must be adapted to the system.

Let's explore important architectural styles.

## 7.1 Layered Architecture

A system is organised into layers with distinct responsibilities.

```text
+--------------------------------+
|       PRESENTATION             |
|       UI / Controllers         |
+--------------------------------+
                |
                v
+--------------------------------+
|       APPLICATION              |
|       Use Cases / Workflows    |
+--------------------------------+
                |
                v
+--------------------------------+
|       DOMAIN                   |
|       Business Rules           |
+--------------------------------+
                ^
                |
+--------------------------------+
|       INFRASTRUCTURE           |
|       Database / APIs          |
+--------------------------------+
```

### Presentation Layer

Handles user interaction and presentation.

### Application Layer

Coordinates application use cases.

### Domain Layer

Contains business rules and domain concepts.

### Infrastructure Layer

Implements technical capabilities such as persistence and external integrations.

The exact dependency direction depends on the chosen architecture.

For example, in a dependency-inverted design, infrastructure may implement interfaces defined by inner layers.

### Suitable situations

- Business applications.
- University systems.
- Management software.
- Enterprise applications.

---

## 7.2 Client-Server Architecture 🌐

The client requests capabilities from a server.

```text
+-------------------+
| Mobile Application|
+-------------------+
          |
          | HTTPS
          v
+-------------------+
| Backend API       |
+-------------------+
          |
          v
+-------------------+
| Database          |
+-------------------+
```

Examples:

- Web browser and backend.
- Android application and API.
- Desktop client and remote service.

### Benefits

- Centralised business logic.
- Multiple clients can use the same services.
- Shared data management.

### Challenges

- Network failures.
- Authentication.
- Latency.
- Server availability.
- API compatibility.

---

## 7.3 Monolithic Architecture 🧱

A monolithic application is generally deployed as one application unit.

Its internal implementation can still be modular.

```text
           UNIVERSITY APPLICATION
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
    STUDENT        FINANCE       ACADEMIC
     MODULE         MODULE        MODULE
       |             |             |
       +-------------+-------------+
                     |
                     v
               ONE DEPLOYMENT
```

### Advantages

- Straightforward deployment.
- Simple in-process communication.
- Lower initial operational complexity.
- Easier local development.

### Challenges

- Independent scaling is limited.
- Large deployments can become expensive.
- Poor internal boundaries make changes risky.

A monolith is not automatically poorly designed.

A well-structured modular monolith can be an excellent architecture.

---

## 7.4 Microservices Architecture 🧩

A system is organised as independently deployable services.

```text
                  API GATEWAY
                       |
       +---------------+---------------+
       |               |               |
       v               v               v
    STUDENT          PAYMENT        NOTIFICATION
    SERVICE          SERVICE          SERVICE
       |               |               |
       v               v               v
    STUDENT DB      PAYMENT DB      MESSAGE DB
```

### Advantages

- Independent deployment.
- Independent scaling.
- Team autonomy.
- Technology flexibility.

### Challenges

- Distributed communication.
- Network failures.
- Distributed transactions.
- Monitoring and tracing.
- Data consistency.
- Operational complexity.

Microservices should be introduced when there is a justified need for independent deployment, scaling, organisational boundaries or operational isolation.

They should not be selected merely because they are fashionable.

---

## 7.5 Event-Driven Architecture ⚡

Components communicate through events.

```text
        STUDENT SERVICE
               |
               | StudentRegistered
               v
          EVENT BROKER
            /       \
           /         \
          v           v
     NOTIFICATION   ANALYTICS
       SERVICE       SERVICE
```

An event represents something that has happened.

Examples:

- `StudentRegistered`.
- `PaymentCompleted`.
- `CourseEnrolled`.

### Advantages

- Loose communication.
- Asynchronous processing.
- Independent event consumers.
- Extensibility.

### Challenges

- Duplicate events.
- Ordering.
- Eventual consistency.
- Retry management.
- Observability.

---

## 7.6 Hexagonal Architecture 🔌

Also known as Ports and Adapters Architecture.

The application core interacts with the external world through defined ports and adapters.

```text
            WEB ADAPTER
                 |
                 v
      +----------------------+
      |                      |
      |   APPLICATION CORE   |
      |                      |
      |  Domain Rules        |
      |  Use Cases           |
      |  Ports               |
      |                      |
      +----------------------+
          ^              ^
          |              |
          v              v
      DATABASE         PAYMENT
      ADAPTER           ADAPTER
```

Ports define contracts.

Adapters implement those contracts for specific technologies.

This helps isolate the application core from external implementation details.

---

## 7.7 Clean Architecture 🛡️

Clean Architecture organises software so that important business policies remain independent of external technical details.

A simplified conceptual structure:

```text
+------------------------------------------+
|              FRAMEWORKS                  |
|                                          |
|  +------------------------------------+  |
|  |        INTERFACE ADAPTERS          |  |
|  |                                    |  |
|  |  +------------------------------+  |  |
|  |  |       APPLICATION            |  |  |
|  |  |                              |  |  |
|  |  |  +------------------------+  |  |  |
|  |  |  |        DOMAIN          |  |  |  |
|  |  |  +------------------------+  |  |  |
|  |  +------------------------------+  |  |
|  +------------------------------------+  |
+------------------------------------------+
```

The Dependency Rule describes how source-code dependencies should point towards the more central policy layers.

Frameworks and infrastructure should not dictate the design of core business rules.

---

# 8. Architecture Pattern vs Design Pattern vs Programming Paradigm ⚖️

These terms are often confused.

Let's separate them.

| Concept | Meaning | Example |
|---|---|---|
| Programming Paradigm | General approach to programming | OOP, functional |
| Design Pattern | Reusable solution to a recurring design problem | Strategy, Observer |
| Architectural Pattern | Reusable organisation of larger software structures | Layered, Hexagonal |
| Architectural Style | Broad organisation approach | Client-server |
| Architecture | The overall system structure and important decisions | University platform architecture |

### Example

A microservices architecture may use:

- Object-oriented programming internally.
- Strategy design pattern in a payment component.
- Observer pattern for local event handling.
- Circuit breaker pattern for remote service calls.

Different abstraction levels cooperate.

---

# 9. Modular System Design — Building Software Like LEGO 🧩

Now let's focus on modular architecture.

Imagine building a large LEGO model.

You construct smaller sections:

- Wheels.
- Doors.
- Engine.
- Seats.
- Body.

Each section has a purpose.

The sections fit together through defined connections.

Software modularity follows the same concept.

## 9.1 What is a module?

A module is a logically grouped software unit with a defined responsibility.

Examples:

- Student Management.
- Payment Management.
- Authentication.
- Search.
- Notifications.

A module may contain several classes, functions, interfaces or submodules.

## 9.2 Characteristics of a good module

A well-designed module should generally have:

1. Clear responsibility.
2. High internal cohesion.
3. Controlled external dependencies.
4. Well-defined interfaces.
5. Minimal unnecessary knowledge of other modules.
6. Testable behaviour.
7. Understandable ownership.

## 9.3 Modular architecture visualisation

```text
               UNIVERSITY PLATFORM
                         |
       +-----------------+-----------------+
       |                 |                 |
       v                 v                 v
    STUDENT           ACADEMIC          FINANCE
     MODULE            MODULE           MODULE
       |                 |                 |
       v                 v                 v
   Student API       Course API        Payment API
       |                 |                 |
       +-----------------+-----------------+
                         |
                         v
                 SHARED CAPABILITIES
```

The shared capabilities should be deliberately designed.

A giant shared module containing unrelated utilities can become a dependency bottleneck.

---

# 10. Module Boundaries — Deciding What Belongs Together 🚧

Suppose your university application has a Student module.

Should it contain:

- Student registration?
- Student profile?
- Academic records?
- Payment processing?
- Email delivery?
- Examination result calculation?

Not necessarily.

We must decide where each responsibility belongs.

## 10.1 Responsibility-based decomposition

A useful approach is to group responsibilities by domain capability.

```text
STUDENT MODULE
    |
    +-- Registration
    +-- Profile
    +-- Student Identity


ACADEMIC MODULE
    |
    +-- Courses
    +-- Enrolments
    +-- Examinations


FINANCE MODULE
    |
    +-- Fees
    +-- Payments
    +-- Invoices
    +-- Refunds


NOTIFICATION MODULE
    |
    +-- Email
    +-- SMS
    +-- Push Notifications
```

## 10.2 Questions for deciding boundaries

For every proposed module, ask:

1. What responsibility does it own?
2. Which business rules belong inside it?
3. Which data does it own?
4. Which capabilities does it expose?
5. Which capabilities does it require?
6. How frequently is it expected to change?
7. Can it be tested independently?
8. Does it have a clear reason to exist?

## 10.3 Common boundary mistakes

| Mistake | Why It Is Problematic |
|---|---|
| Creating a module for every class | Excessive fragmentation |
| One giant shared module | Unclear ownership |
| Mixing unrelated business rules | Low cohesion |
| Allowing unrestricted internal access | High coupling |
| Giving multiple modules uncontrolled write access to the same data | Data consistency problems |
| Creating abstractions without a real purpose | Unnecessary complexity |

---

# 11. Domain-Driven Design — Designing Around the Business Domain 🏢

Now we introduce an important architectural approach.

**Domain-Driven Design (DDD)** is an approach to software development that places emphasis on understanding and modelling the business domain.

A domain is the area of knowledge or activity that the software supports.

Examples:

- Banking.
- Education.
- Healthcare.
- E-commerce.
- Logistics.

Imagine building a banking system without understanding accounts, balances, transactions, transfers and regulations.

You might produce technically valid code that represents the business incorrectly.

DDD encourages engineers to understand the domain before committing to the implementation.

## 11.1 What is a domain model?

A domain model represents important concepts, rules and relationships within a business domain.

For a university:

```text
UNIVERSITY DOMAIN
       |
       +-- Student
       |
       +-- Faculty
       |
       +-- Department
       |
       +-- Course
       |
       +-- Enrolment
       |
       +-- Examination
       |
       +-- Academic Result
```

The domain model describes meaningful business concepts.

It is not automatically identical to the final database schema or class structure.

## 11.2 Ubiquitous Language

Ubiquitous Language means using a consistent vocabulary shared by developers and domain experts within a particular domain context.

Suppose the university team uses:

- Enrolment.
- Course.
- Semester.
- Academic Record.
- Examination Attempt.

Developers should understand these terms in the same way as the relevant domain experts.

Avoid using one term to mean three different things.

### Why is this important?

It reduces misunderstandings between:

- Developers.
- Testers.
- Product owners.
- Domain experts.
- Business stakeholders.

---

# 12. Bounded Contexts — Giving Domain Models Clear Boundaries 🚧

This is one of the most important concepts in DDD.

Imagine the word "Student".

In Student Management, it may represent a person's identity and profile.

In Finance, the same person may be represented as a fee-paying customer.

In Examination Management, the relevant model may focus on exam eligibility and attempts.

The concepts are related, but each context may need different information and rules.

## 12.1 What is a bounded context?

A bounded context is an explicit boundary within which a particular domain model and its terminology have a consistent meaning.

### Visualisation

```text
                 UNIVERSITY DOMAIN
                          |
          +---------------+---------------+
          |               |               |
          v               v               v
       STUDENT          FINANCE        EXAMINATION
       CONTEXT          CONTEXT          CONTEXT
          |               |               |
          v               v               v
      StudentProfile   FeeAccount      ExamCandidate
      Registration     PaymentRecord   ExamAttempt
      Identity         Invoice         Eligibility
```

Each context has its own model.

The models communicate through defined integration mechanisms.

### Important clarification

A bounded context is not automatically:

- One class.
- One database.
- One package.
- One microservice.
- One team.

It is fundamentally a domain modelling boundary.

A bounded context may be implemented as a module inside a monolith or as an independently deployed service.

---

# 13. Aggregates and Aggregate Roots 🌳

DDD introduces another useful concept: aggregates.

An aggregate is a cluster of domain objects treated as a consistency boundary.

An aggregate root is the entity through which external code accesses and modifies the aggregate under its rules.

### Example: University Enrolment

```text
              ENROLMENT AGGREGATE
                       |
                       v
                 Enrolment
                (Root Entity)
                       |
             +---------+---------+
             |                   |
             v                   v
        EnrolmentStatus     EnrolmentDetails
```

External operations should go through the aggregate root when they need to preserve its invariants.

For example:

- Enrol a student.
- Withdraw an enrolment.
- Change enrolment status.

The aggregate root validates the rules governing those operations.

### Why are aggregates useful?

They help define:

- Consistency boundaries.
- Data modification rules.
- Transaction boundaries.
- Domain invariants.

### Important distinction

A DDD aggregate is not identical to UML composition.

Both can describe groups of related objects, but they have different modelling purposes.

---

# 14. Domain Services, Application Services and Infrastructure Services ⚙️

These names sound similar, but their responsibilities differ.

## 14.1 Domain Service

A domain service contains domain logic that does not naturally belong to one particular entity or value object.

Example:

A complex eligibility rule involving several domain objects.

## 14.2 Application Service

An application service coordinates a use case.

Example:

1. Receive an enrolment request.
2. Load required domain objects.
3. Invoke domain operations.
4. Persist changes.
5. Return the result.

## 14.3 Infrastructure Service

An infrastructure service provides technical capabilities.

Examples:

- Database access.
- Email delivery.
- File storage.
- External API integration.

### Comparison

| Service Type | Main Responsibility |
|---|---|
| Domain Service | Domain business logic |
| Application Service | Use-case orchestration |
| Infrastructure Service | Technical integration |

These boundaries help prevent business rules from becoming mixed with technical implementation details.

---

# 15. Context Mapping — Connecting Different Bounded Contexts 🔗

Bounded contexts need to communicate.

For example:

- Student Management needs information from Finance.
- Examination Management needs enrolment eligibility.
- Notification Management needs events from multiple contexts.

DDD uses context mapping to describe relationships between bounded contexts.

Some commonly discussed relationships include:

### Shared Kernel

Two contexts share a deliberately limited part of their domain model.

This requires coordination because changes affect both contexts.

### Customer-Supplier

One context provides capabilities required by another.

The supplier's design and delivery decisions affect the customer.

### Anti-Corruption Layer

A translation layer protects one domain model from an external or legacy model.

Example:

```text
+-----------------------+
| UNIVERSITY DOMAIN     |
+-----------------------+
            |
            v
+-----------------------+
| ANTI-CORRUPTION LAYER |
|                       |
| Model Translation     |
| Validation            |
| Adaptation            |
+-----------------------+
            |
            v
+-----------------------+
| LEGACY SYSTEM         |
+-----------------------+
```

This is useful when integrating systems with different terminology or incompatible models.

### Open Host Service

A context provides a well-defined protocol or API for multiple consumers.

### Published Language

A shared, documented format is used to communicate between contexts.

Examples include carefully versioned API schemas or event contracts.

Context mapping helps teams understand how their models interact.

---

# 16. Application Architecture — Organising the Application Internally 🏗️

Now let's combine our object-oriented knowledge with architectural organisation.

A common application structure separates:

- Presentation.
- Application.
- Domain.
- Infrastructure.

Consider a student registration use case.

```text
USER
 |
 v
PRESENTATION
 |
 v
APPLICATION SERVICE
 |
 v
DOMAIN MODEL
 |
 v
REPOSITORY ABSTRACTION
 ^
 |
INFRASTRUCTURE IMPLEMENTATION
 |
 v
DATABASE
```

### Example workflow

1. User submits registration form.
2. Presentation layer validates request format.
3. Application layer coordinates registration.
4. Domain layer enforces business rules.
5. Repository abstraction provides persistence access.
6. Infrastructure implementation stores the record.
7. Application returns the result.

The exact arrangement depends on the chosen architecture.

The important idea is to keep responsibilities distinct and dependency directions intentional.

---

# 17. Data Architecture and Data Ownership 🗄️

A complete software architecture must also explain how data is organised and controlled.

Consider a university application with multiple modules.

Who owns student information?

Who owns payment information?

Who owns examination records?

These decisions matter.

## 17.1 Data ownership

Data ownership identifies the component or domain responsible for the meaning, consistency and authorised modification of particular data.

Example:

```text
STUDENT CONTEXT
      |
      v
Student Profile Data


FINANCE CONTEXT
      |
      v
Payment and Invoice Data


EXAMINATION CONTEXT
      |
      v
Examination and Result Data
```

A component should not modify another component's data arbitrarily.

It should use an approved interface or integration mechanism.

## 17.2 Shared database vs database per service

### Shared database

Multiple modules use one database.

```text
Student Module ----+
                   |
Finance Module ----+----> UNIVERSITY DATABASE
                   |
Exam Module -------+
```

This can be appropriate in a modular monolith.

However, unrestricted access to each other's tables can create tight coupling.

### Database per service

Each independently deployed service owns its own database or data store.

```text
Student Service ----> Student DB

Finance Service ----> Finance DB

Exam Service -------> Exam DB
```

This supports independent ownership.

However, it introduces distributed data consistency and integration challenges.

### Important principle

A database-per-service architecture is not mandatory for every modular system.

The data model and deployment strategy should follow actual system requirements.

---

# 18. System Integration — Making Different Components Cooperate 🤝

A software system becomes useful when its components communicate.

There are several common integration mechanisms.

## 18.1 Direct Function Calls

One component calls a function or method in another component.

```text
StudentService
      |
      | function call
      v
PaymentService
```

Suitable for components within the same process.

## 18.2 HTTP APIs

Components communicate through HTTP requests and responses.

```text
Mobile App
    |
    | HTTPS
    v
Backend API
```

Useful for web and mobile applications.

## 18.3 Remote Procedure Calls

A component invokes a remote operation through an RPC framework.

Examples include gRPC.

This provides structured service communication.

## 18.4 Message Queues

A producer publishes a message to a queue.

A consumer processes it later.

```text
Order Service
      |
      v
Message Queue
      |
      v
Payment Worker
```

Useful for asynchronous work.

## 18.5 Event Streams

Components publish and consume ordered streams of events using an event-streaming platform.

This is useful for high-volume event processing and event-driven integration.

### Integration comparison

| Mechanism | Communication | Typical Use |
|---|---|---|
| Function Call | In-process | Internal application logic |
| HTTP API | Request-response | Web and service integration |
| RPC | Remote operation | Service-to-service communication |
| Message Queue | Asynchronous messages | Background processing |
| Event Stream | Event publication and consumption | Event-driven systems |

---

# 19. Distributed System Challenges 🌍

Once components communicate over networks, new failure modes appear.

Consider:

```text
ORDER SERVICE
      |
      v
PAYMENT SERVICE
      |
      v
EXTERNAL PAYMENT PROVIDER
```

What if the external provider processes a payment but the response never reaches your application?

Your system may not know whether the payment succeeded.

This is a distributed-systems problem.

Important concerns include:

- Partial failure.
- Network latency.
- Timeouts.
- Retries.
- Duplicate messages.
- Eventual consistency.
- Authentication.
- Rate limiting.
- Service discovery.
- Observability.

## 19.1 Partial failure

In a distributed system, one component can fail while other components remain operational.

This differs from many simple in-process function calls.

## 19.2 Idempotency

An idempotent operation can be safely repeated without causing unintended duplicate effects.

Payment operations often need idempotency keys.

## 19.3 Eventual consistency

Different parts of a distributed system may temporarily observe different states but converge after successful propagation and processing.

For example:

A payment may be recorded before a notification is delivered.

The notification system may update later.

The system must define which states are authoritative and how failures are recovered.

## 19.4 Saga pattern

A Saga coordinates a business transaction across multiple services through a sequence of local transactions.

If a later step fails, compensating actions may be used.

Example:

```text
ENROLMENT WORKFLOW
        |
        v
RESERVE COURSE SEAT
        |
        v
PROCESS PAYMENT
        |
        v
CONFIRM ENROLMENT
        |
        v
SEND NOTIFICATION
```

If payment fails after a seat is reserved, the system may release the reservation through a compensating action.

A compensating action is not always a literal rollback.

It is a new business operation that counteracts an earlier effect.

---

# 20. Scalability — Preparing Software for Growth 📈

Imagine your application initially supports 100 users.

A year later, it must support 100,000 users.

Can the architecture handle the increased workload?

This is the question of scalability.

## 20.1 What is scalability?

Scalability is the ability of a system to handle increased workload by adding or using resources appropriately.

Two commonly discussed approaches are horizontal and vertical scaling.

### Vertical Scaling

Increase the resources of an existing machine.

```text
BEFORE

+------------------+
| 2 CPU / 4 GB RAM |
+------------------+


AFTER

+----------------------+
| 16 CPU / 64 GB RAM   |
+----------------------+
```

### Horizontal Scaling

Add more machines or instances.

```text
             LOAD BALANCER
                    |
        +-----------+-----------+
        |           |           |
        v           v           v
     SERVER 1    SERVER 2    SERVER 3
```

### Comparison

| Vertical Scaling | Horizontal Scaling |
|---|---|
| Increase resources on one machine | Add more machines |
| Often simpler initially | Requires coordination |
| Has hardware limits | Can expand across multiple nodes |
| May create a larger single failure domain | Can improve redundancy when designed correctly |

Neither approach is universally better.

The right choice depends on workload, state management, budget and operational requirements.

---

# 21. Scalability Is Not Just Adding Servers 🧠

A poorly designed application may become slower even when more servers are added.

Why?

Because bottlenecks may exist elsewhere.

Examples:

- Database connection exhaustion.
- Expensive queries.
- Lock contention.
- Slow external APIs.
- Excessive memory use.
- Unbounded background queues.
- Network bottlenecks.

Architecture should consider the complete request path.

### Example

```text
USER REQUEST
     |
     v
LOAD BALANCER
     |
     v
APPLICATION SERVER
     |
     v
DATABASE CONNECTION POOL
     |
     v
DATABASE
```

If the database is the bottleneck, adding more application servers may make the situation worse.

More application instances may create even more database connections.

Measure before scaling.

---

# 22. Caching Architecture ⚡

Caching stores reusable information temporarily so that future requests can be served faster.

Imagine a student repeatedly requesting the same course catalogue.

Instead of retrieving the data from the database every time, the system may reuse a cached result.

```text
REQUEST
   |
   v
CACHE CHECK
   |
   +------ HIT ------> RETURN CACHED DATA
   |
   +------ MISS -----> DATABASE QUERY
                            |
                            v
                       UPDATE CACHE
                            |
                            v
                       RETURN RESULT
```

### Common caching locations

- Browser cache.
- Application memory.
- Distributed cache.
- Database cache.
- Content Delivery Network.

### Important challenges

- Cache invalidation.
- Stale data.
- Expiration policies.
- Cache consistency.
- Cache stampedes.
- Sensitive data exposure.

Caching is an optimisation technique.

It should not become the source of truth for critical business data unless the architecture explicitly defines that role.

---

# 23. Reliability and Fault Tolerance 🛡️

A reliable system should continue behaving correctly under expected operating conditions.

Fault tolerance is the ability to continue providing required functionality despite certain failures.

Common techniques include:

- Redundancy.
- Replication.
- Health checks.
- Timeouts.
- Retries.
- Circuit breakers.
- Graceful degradation.
- Backups.
- Recovery procedures.

## 23.1 Graceful degradation

Suppose your university application depends on a recommendation service.

The recommendation service fails.

Should student registration stop working?

Probably not.

If recommendations are optional, the system may continue core operations while temporarily disabling recommendations.

```text
NORMAL OPERATION
       |
       v
RECOMMENDATION SERVICE FAILS
       |
       v
DISABLE OPTIONAL FEATURE
       |
       v
CORE UNIVERSITY SERVICES CONTINUE
```

This is graceful degradation.

The architecture distinguishes critical capabilities from optional capabilities.

---

# 24. Security Architecture 🔐

Security must be designed into the architecture.

It is not something that should be added only after the application is complete.

Important security concerns include:

- Authentication.
- Authorisation.
- Identity management.
- Data protection.
- Secrets management.
- Secure communication.
- Audit logging.
- Input validation.
- Dependency security.
- Threat modelling.
- Recovery and incident handling.

## 24.1 Authentication vs Authorisation

Authentication answers:

**Who are you?**

Authorisation answers:

**What are you allowed to do?**

Example:

A student successfully signs in.

That does not mean the student can access administrative examination controls.

The system must enforce appropriate permissions.

## 24.2 Security boundaries

```text
           UNTRUSTED CLIENT
                  |
                  v
          AUTHENTICATION
                  |
                  v
          AUTHORISATION
                  |
                  v
           APPLICATION API
                  |
                  v
           DOMAIN OPERATIONS
                  |
                  v
          PROTECTED DATA
```

Each layer must enforce its relevant security responsibilities.

Never rely solely on hiding buttons in the frontend.

Server-side authorisation is essential.

---

# 25. Observability — Understanding What Is Happening Inside Software 👀

Imagine your application stops responding.

How will you know why?

You need visibility into system behaviour.

Observability is the ability to understand internal system behaviour through its outputs and telemetry.

Three commonly discussed pillars are:

## 25.1 Logs

Records of events.

Example:

```text
2026-12-20 10:30:00 INFO Student registration started
2026-12-20 10:30:01 INFO Student registration completed
```

## 25.2 Metrics

Numerical measurements.

Examples:

- Request count.
- Error rate.
- CPU usage.
- Memory usage.
- Request latency.
- Queue depth.

## 25.3 Distributed Traces

Traces follow a request across multiple components.

```text
USER REQUEST
     |
     v
API GATEWAY
     |
     v
STUDENT SERVICE
     |
     v
PAYMENT SERVICE
     |
     v
DATABASE
```

A distributed trace can help identify which operation caused latency or failure.

### Comparison

| Logs | Metrics | Traces |
|---|---|---|
| Explain recorded events | Show numerical behaviour | Show request execution paths |
| Event-oriented | Aggregate measurements | Cross-component journeys |
| Useful for debugging | Useful for monitoring | Useful for distributed diagnosis |

Observability should be considered during architecture design, not after deployment.

---

# 26. Cross-Language Architecture — Different Languages, One System 🌐

Now we reach an important part of this subject.

A professional software system may use multiple programming languages.

For example:

- C++ for performance-sensitive native processing.
- Java for enterprise backend services.
- Python for AI and data processing.
- TypeScript for web applications.
- Kotlin for Android.
- Rust for selected memory-safe systems components.
- Go for infrastructure services.

However, using more languages increases integration complexity.

The goal is not to use as many languages as possible.

The goal is to select languages according to justified requirements.

## 26.1 Example polyglot architecture

```text
                   WEB APPLICATION
                    TypeScript
                         |
                         v
                  BACKEND API
                     Java
                         |
            +------------+------------+
            |            |            |
            v            v            v
        AI SERVICE    MEMORY API   AUTH SERVICE
         Python         Rust         Java
            |            |            |
            +------------+------------+
                         |
                         v
                  DATA PLATFORM
```

This is a conceptual architecture.

Each language should have a clear purpose.

## 26.2 Language boundaries

Different languages may communicate through:

- HTTP APIs.
- gRPC.
- Message queues.
- Shared data formats.
- Native interfaces.
- WebAssembly.
- Language-specific bindings.

### Example

A TypeScript frontend sends an HTTP request.

A Java backend processes the request.

The backend calls a Python AI service through an API.

The Python service returns structured data.

The Java backend validates and forwards the result.

Each component has a clear integration contract.

## 26.3 Important cross-language concerns

- Data serialization.
- API compatibility.
- Error formats.
- Authentication.
- Type conversion.
- Performance.
- Memory ownership across native boundaries.
- Version compatibility.
- Deployment environments.

### Key principle

**A multi-language architecture should be unified by stable contracts, not by forcing every language to behave identically.** 🌐

---

# 27. API Design and Contract Management 📜

An API defines how one software element interacts with another.

For example:

```http
POST /students
Content-Type: application/json
```

Request:

```json
{
  "name": "Student Example",
  "email": "student@example.com"
}
```

The API contract should specify:

- Endpoint.
- Request format.
- Response format.
- Authentication requirements.
- Validation rules.
- Error responses.
- Versioning.
- Rate limits where applicable.

## 27.1 Contract-first design

In contract-first design, teams define the interface before implementing the service.

For example:

1. Agree on the API contract.
2. Review request and response structures.
3. Define errors.
4. Implement provider.
5. Implement consumer.
6. Validate compatibility.

This helps teams work independently.

## 27.2 API versioning

Suppose an API originally returns:

```json
{
  "studentId": 101,
  "name": "Student Example"
}
```

A later version adds:

```json
{
  "studentId": 101,
  "name": "Student Example",
  "department": "CSE"
}
```

Adding an optional field may be backward-compatible for many consumers.

Removing a field or changing its meaning can break existing consumers.

API evolution must consider compatibility.

---

# 28. Architecture Documentation — Communicating the Design 📝

A professional architecture must be understandable by other engineers.

Documentation should answer:

- What are the major components?
- What does each component own?
- How do components communicate?
- Which dependencies are permitted?
- Where does the system run?
- What are the major failure modes?
- Why were important decisions made?

Useful documentation includes:

### 28.1 System Context Diagram

Shows the system and its external environment.

### 28.2 Container Diagram

Shows major applications or deployable units.

### 28.3 Component Diagram

Shows internal components of a container or subsystem.

### 28.4 Deployment Diagram

Shows where software is deployed.

### 28.5 Sequence Diagrams

Show interactions for important scenarios.

### 28.6 Data Model

Shows important data structures and relationships.

### 28.7 Architecture Decision Records

Record important decisions and their consequences.

---

# 29. The C4 Model — Four Zoom Levels of Architecture 🔍

The C4 Model provides a useful way to visualise software architecture at different levels.

The four main levels are:

1. Context.
2. Containers.
3. Components.
4. Code.

Think of a camera zooming into a building.

```text
                C4 ARCHITECTURE MODEL
                         |
                         v
                    CONTEXT
                Whole system view
                         |
                         v
                    CONTAINER
              Major applications and units
                         |
                         v
                    COMPONENT
                Internal software parts
                         |
                         v
                      CODE
                Implementation details
```

## 29.1 Level 1 — System Context

Shows:

- The software system.
- Users.
- External systems.
- Important relationships.

Example:

```text
       STUDENT
          |
          v
+-----------------------+
| UNIVERSITY PLATFORM   |
+-----------------------+
          |
          +------> PAYMENT PROVIDER
          |
          +------> EMAIL PROVIDER
```

## 29.2 Level 2 — Container Diagram

Shows major applications or deployable units.

In C4, a container is a separately executable or deployable unit, not necessarily a Docker container.

Example:

```text
+------------------------+
| UNIVERSITY PLATFORM    |
|                        |
| Web Application        |
| Backend API            |
| Database               |
| Background Worker      |
+------------------------+
```

## 29.3 Level 3 — Component Diagram

Shows components inside a container.

```text
+-----------------------------+
| Backend API                 |
|                             |
| Student Component           |
| Finance Component           |
| Examination Component       |
| Identity Component          |
+-----------------------------+
```

## 29.4 Level 4 — Code

Shows implementation-level structures.

Examples:

- Classes.
- Interfaces.
- Functions.
- Packages.

### Important distinction

C4 and UML are complementary.

C4 focuses on communicating architecture through zoom levels.

UML provides a broader formal modelling language.

---

# 30. Architecture Evaluation — How Do We Know the Design Is Good? 🧪

An architecture should be evaluated against its requirements.

There are several useful techniques.

## 30.1 Architecture Review

Engineers inspect the architecture and examine:

- Responsibilities.
- Dependencies.
- Quality attributes.
- Security.
- Failure handling.
- Deployment assumptions.

## 30.2 Scenario-Based Evaluation

Evaluate how the architecture responds to specific scenarios.

Example:

"What happens if the payment provider becomes unavailable?"

## 30.3 Architecture Trade-off Analysis Method (ATAM)

ATAM is a structured method for evaluating architectural trade-offs with respect to quality attributes.

It helps identify:

- Architectural decisions.
- Quality attribute scenarios.
- Risks.
- Sensitivity points.
- Trade-off points.

A sensitivity point is a decision that significantly influences a quality attribute.

A trade-off point is a decision that positively affects one quality attribute while potentially harming another.

## 30.4 Architecture Fitness Functions

An architecture fitness function is an objective mechanism for checking whether an architectural property remains satisfied.

Examples:

- No circular dependencies between domain modules.
- All public APIs follow a versioning rule.
- Core domain code cannot import infrastructure packages.
- Critical endpoints meet agreed latency targets.
- Security-sensitive endpoints require authorisation.

Fitness functions can be automated in CI pipelines where practical.

---

# 31. Architecture Evolution — Software Is Never Truly Finished 🔄

Imagine an application designed today.

Next year, it may need:

- A mobile application.
- A new payment provider.
- More users.
- A new database.
- Additional AI capabilities.
- Internationalisation.
- New security requirements.

Architecture must support controlled evolution.

## 31.1 Evolutionary architecture

An evolutionary architecture is designed to support ongoing change while preserving important architectural characteristics.

Useful techniques include:

- Automated tests.
- Architecture fitness functions.
- Modular boundaries.
- Versioned APIs.
- ADRs.
- Continuous integration.
- Incremental refactoring.
- Monitoring.

### Visualisation

```text
ARCHITECTURE V1
      |
      v
NEW REQUIREMENTS
      |
      v
ARCHITECTURE REVIEW
      |
      v
CONTROLLED CHANGE
      |
      v
TESTING AND VALIDATION
      |
      v
ARCHITECTURE V2
      |
      v
CONTINUOUS EVOLUTION
```

Good architecture does not mean avoiding change.

It means making change safer.

---

# 32. Complete Case Study — University Management Platform 🏫

Now let's bring the module together.

We will design a simplified architecture for a complete university platform.

## 32.1 Business requirements

The system must support:

- Student registration.
- Faculty management.
- Department management.
- Course management.
- Enrolment.
- Attendance.
- Examinations.
- Fee payments.
- Notifications.
- Authentication.
- Reporting.

## 32.2 Identify bounded contexts

```text
             UNIVERSITY DOMAIN
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    STUDENT         ACADEMIC        FINANCE
    CONTEXT         CONTEXT         CONTEXT
       |              |              |
       v              v              v
   Profiles        Courses         Fees
   Registration    Enrolment       Payments
   Identity        Exams           Invoices
```

Additional contexts:

- Identity and Access.
- Notifications.
- Reporting.

## 32.3 Identify major components

```text
UNIVERSITY PLATFORM
       |
       +-- Student Management
       |
       +-- Academic Management
       |
       +-- Finance Management
       |
       +-- Identity Management
       |
       +-- Notification Management
       |
       +-- Reporting
```

## 32.4 Define interfaces

Examples:

```text
StudentRepository
CourseCatalog
EnrolmentService
PaymentGateway
NotificationSender
IdentityProvider
```

## 32.5 Define communication

Examples:

- Web frontend communicates with Backend API through HTTPS.
- Backend coordinates application use cases.
- Finance component communicates with a PaymentGateway abstraction.
- Payment completion produces an event.
- Notification component consumes relevant events.
- Reporting component consumes approved data or events.

## 32.6 Define data ownership

| Context | Data Ownership |
|---|---|
| Student | Student profile and registration |
| Academic | Courses, enrolments and examinations |
| Finance | Payments, fees and invoices |
| Identity | Credentials, identities and access policies |
| Notification | Delivery records and notification preferences |
| Reporting | Reporting projections or derived datasets |

## 32.7 Choose architecture

For an initial university platform developed by a relatively small team, a modular monolith may be a sensible starting point.

Why?

- Simpler deployment.
- Easier local development.
- In-process communication.
- Lower operational overhead.
- Clear internal module boundaries.

If specific requirements later justify independent deployment or scaling, selected capabilities may be extracted into services.

## 32.8 High-level architecture

```text
                    USERS
                      |
                      v
              WEB / MOBILE CLIENT
                      |
                      v
                 BACKEND API
                      |
       +--------------+--------------+
       |              |              |
       v              v              v
    STUDENT         ACADEMIC       FINANCE
    MODULE          MODULE         MODULE
       |              |              |
       +--------------+--------------+
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       IDENTITY   NOTIFICATION  REPORTING
          |           |           |
          +-----------+-----------+
                      |
                      v
                  DATA LAYER
                      |
                      v
                   DATABASE

External integrations:
- Payment Provider
- Email Provider
- SMS Provider
```

This is a logical architecture.

The deployment architecture must separately specify processes, servers, containers and infrastructure.

---

# 33. PlantUML — Professional Architecture Modelling 🛠️

PlantUML allows engineers to create architecture diagrams using text.

Documentation: https://plantuml.com/

## 33.1 System Context Diagram

```plantuml
@startuml

left to right direction

actor Student

rectangle "University Platform" as UNIVERSITY

rectangle "Payment Provider" as PAYMENT
rectangle "Email Provider" as EMAIL

Student --> UNIVERSITY : Uses platform
UNIVERSITY --> PAYMENT : Processes payments
UNIVERSITY --> EMAIL : Sends notifications

@enduml
```

## 33.2 Component Architecture

```plantuml
@startuml

package "University Platform" {

    component "Student Management" as STUDENT
    component "Academic Management" as ACADEMIC
    component "Finance Management" as FINANCE
    component "Identity Management" as IDENTITY
    component "Notification Management" as NOTIFY

    STUDENT --> ACADEMIC
    STUDENT --> IDENTITY
    STUDENT --> FINANCE

    FINANCE --> NOTIFY
    ACADEMIC --> NOTIFY
}

@enduml
```

## 33.3 Layered Architecture

```plantuml
@startuml

package "Presentation" {
    component "Web Controllers"
}

package "Application" {
    component "Student Use Cases"
}

package "Domain" {
    component "Student Domain"
    interface "StudentRepository"
}

package "Infrastructure" {
    component "PostgreSQL Repository"
}

"Web Controllers" --> "Student Use Cases"
"Student Use Cases" --> "Student Domain"
"Student Use Cases" --> "StudentRepository"

"PostgreSQL Repository" ..|> "StudentRepository"

@enduml
```

This diagram illustrates an abstraction implemented by infrastructure.

The exact dependency direction must be reflected in the actual source code and build structure.

## 33.4 Deployment Architecture

```plantuml
@startuml

node "User Device" {
    artifact "Web Browser"
}

node "Application Host" {
    artifact "University Backend"
}

database "University Database" as DB

cloud "External Payment Provider" as PAY

"Web Browser" --> "University Backend" : HTTPS
"University Backend" --> DB : Database Connection
"University Backend" --> PAY : HTTPS API

@enduml
```

## 33.5 Event-Driven Architecture

```plantuml
@startuml

component "Finance Component" as FINANCE
queue "Event Broker" as BROKER
component "Notification Component" as NOTIFY
component "Reporting Component" as REPORT

FINANCE --> BROKER : PaymentCompleted
BROKER --> NOTIFY : Consume Event
BROKER --> REPORT : Consume Event

@enduml
```

These are illustrative architecture models.

A complete production model should also document interface contracts, data ownership, authentication, failure behaviour and deployment assumptions.

---

# 34. Mermaid — Architecture Documentation in GitHub Markdown 📝

Mermaid is convenient for diagrams embedded directly in Markdown.

Documentation: https://mermaid.js.org/

## 34.1 System Architecture

```mermaid
flowchart TD
    USER[Users]
    CLIENT[Web and Mobile Clients]
    API[Backend API]

    STUDENT[Student Module]
    ACADEMIC[Academic Module]
    FINANCE[Finance Module]
    IDENTITY[Identity Module]
    NOTIFY[Notification Module]

    DB[(Database)]

    USER --> CLIENT
    CLIENT --> API

    API --> STUDENT
    API --> ACADEMIC
    API --> FINANCE
    API --> IDENTITY

    FINANCE --> NOTIFY
    ACADEMIC --> NOTIFY

    STUDENT --> DB
    ACADEMIC --> DB
    FINANCE --> DB
    IDENTITY --> DB
```

## 34.2 Architecture Evolution

```mermaid
flowchart LR
    A[Requirements]
    B[Architecture Design]
    C[Implementation]
    D[Testing]
    E[Deployment]
    F[Monitoring]
    G[Architecture Review]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> B
```

## 34.3 Request Flow

```mermaid
sequenceDiagram
    actor Student
    participant UI as Web Application
    participant API as Backend API
    participant APP as Application Service
    participant DOMAIN as Domain Model
    participant DB as Database

    Student->>UI: Submit registration
    UI->>API: Registration request
    API->>APP: Execute use case
    APP->>DOMAIN: Validate business rules
    DOMAIN-->>APP: Valid registration
    APP->>DB: Save student
    DB-->>APP: Saved
    APP-->>API: Registration result
    API-->>UI: Success response
    UI-->>Student: Show confirmation
```

Mermaid and PlantUML are modelling tools.

They do not automatically validate the architecture or prove that the implementation follows the diagrams.

---

# 35. Multi-Language Architecture Engineering 🌐

A professional architect must understand that programming languages have different architectural strengths.

| Language | Useful Architectural Strengths | Important Considerations |
|---|---|---|
| C++ | Systems, performance-sensitive components, native integration | Memory ownership, ABI and build complexity |
| Java | Enterprise applications and JVM ecosystem | Runtime and dependency management |
| Python | AI, automation and data processing | Dynamic typing and runtime performance |
| C# | Enterprise and .NET applications | .NET runtime and deployment model |
| TypeScript | Web applications and API clients | Type erasure and runtime validation |
| Kotlin | Android and JVM applications | Platform and runtime differences |
| Swift | Apple ecosystem and native applications | ARC and platform integration |
| Go | Infrastructure and network services | Concurrency and interface design |
| Rust | Systems programming and memory safety | Ownership and interoperability |

## 35.1 Language selection criteria

When choosing a language, consider:

1. Functional requirements.
2. Runtime requirements.
3. Performance.
4. Memory model.
5. Concurrency.
6. Ecosystem.
7. Team expertise.
8. Deployment environment.
9. Maintenance cost.
10. Interoperability.

A language should solve a genuine engineering problem.

Avoid unnecessary polyglot complexity.

---

# 36. Architecture Security and Privacy Review 🔐

A complete architecture review must examine trust boundaries.

For every external interaction, ask:

- Who is allowed to communicate?
- How is identity verified?
- How is access authorised?
- What data is transferred?
- Is sensitive data encrypted appropriately?
- How are secrets stored?
- Are logs exposing confidential information?
- How are dependencies monitored for vulnerabilities?

### Threat modelling introduction

Threat modelling is a structured process for identifying potential threats and selecting appropriate mitigations.

A useful starting framework is STRIDE:

| Category | Meaning |
|---|---|
| Spoofing | Pretending to be another identity |
| Tampering | Unauthorised modification |
| Repudiation | Denying an action without sufficient audit evidence |
| Information Disclosure | Exposing protected information |
| Denial of Service | Preventing legitimate access |
| Elevation of Privilege | Gaining unauthorised permissions |

Example:

A student should not be able to modify another student's examination result.

Potential threat:

- Unauthorised object access.
- Missing server-side authorisation.
- Insecure direct object reference.

Possible mitigations:

- Verify the authenticated identity.
- Enforce resource-level authorisation.
- Validate requested ownership.
- Audit sensitive changes.
- Test negative access cases.

Security must be evaluated throughout the architecture.

---

# 37. Architecture Performance and Capacity Planning 📈

An architect must understand how system workload affects resource requirements.

Suppose:

- 1,000 users are active.
- Each sends an average of 2 requests per minute.

The average request rate is:

\[
\lambda = \frac{1000 \times 2}{60}
\]

\[
\lambda \approx 33.33 \text{ requests/second}
\]

This is an illustrative average.

Real traffic is not perfectly uniform.

Peak traffic may be substantially higher.

Important considerations include:

- Average request rate.
- Peak request rate.
- Request latency.
- Database throughput.
- CPU usage.
- Memory consumption.
- Network throughput.
- Queue processing rate.

### Little's Law

For a stable system:

\[
L = \lambda W
\]

Where:

- \(L\) = Average number of items in the system.
- \(\lambda\) = Average arrival rate.
- \(W\) = Average time spent in the system.

Example:

If a service receives 20 requests per second and the average time in the system is 0.5 seconds:

\[
L = 20 \times 0.5 = 10
\]

The average number of requests in the system is approximately 10 under these assumptions.

This relationship is useful for reasoning about queues and concurrency.

It does not replace load testing.

---

# 38. Architecture Testing and Fitness Functions 🧪

Traditional testing checks whether software behaves correctly.

Architecture testing checks whether structural design rules remain satisfied.

Examples:

- Domain modules cannot depend on infrastructure implementation packages.
- No circular dependencies exist between selected modules.
- Every public endpoint requires the appropriate authorisation.
- All external service calls have timeout policies.
- Critical APIs follow compatibility rules.

### Example architectural rule

```text
RULE:
Domain Layer must not import Infrastructure Layer.

VALID:
Application -> Domain
Infrastructure -> Domain Abstraction

INVALID:
Domain -> PostgreSQL Implementation
```

Such rules can be enforced through:

- Static analysis.
- Architecture testing libraries.
- Dependency graph tools.
- Build checks.
- Custom CI scripts.

Architecture fitness functions help prevent gradual architectural erosion.

---

# 39. Professional Architecture Workflow 💼

A software architect does not immediately start drawing diagrams.

The work follows a disciplined process.

## Phase 1 — Discovery

- Understand stakeholders.
- Identify business goals.
- Gather requirements.
- Identify constraints.
- Clarify quality attributes.

## Phase 2 — Domain Analysis

- Identify domain concepts.
- Define terminology.
- Identify bounded contexts.
- Establish system boundaries.

## Phase 3 — Architecture Design

- Select an architectural style.
- Identify components.
- Define interfaces.
- Determine data ownership.
- Define dependency direction.

## Phase 4 — Technical Design

- Select languages.
- Select frameworks.
- Choose databases.
- Define integration mechanisms.
- Design deployment environments.

## Phase 5 — Architecture Evaluation

- Review quality attributes.
- Analyse risks.
- Evaluate trade-offs.
- Conduct security analysis.
- Validate architectural scenarios.

## Phase 6 — Documentation

- Produce diagrams.
- Write specifications.
- Record ADRs.
- Document interfaces.
- Define architectural rules.

## Phase 7 — Implementation and Validation

- Create modules.
- Implement contracts.
- Write tests.
- Run architecture checks.
- Review code.
- Validate deployment.

## Phase 8 — Evolution

- Monitor production behaviour.
- Evaluate new requirements.
- Review architectural fitness.
- Refactor incrementally.
- Update documentation.

### Complete workflow

```text
          REQUIREMENTS DISCOVERY
                    |
                    v
              DOMAIN ANALYSIS
                    |
                    v
             SYSTEM DECOMPOSITION
                    |
                    v
             ARCHITECTURE DESIGN
                    |
                    v
             TRADE-OFF ANALYSIS
                    |
                    v
               DOCUMENTATION
                    |
                    v
              IMPLEMENTATION
                    |
                    v
                 TESTING
                    |
                    v
                DEPLOYMENT
                    |
                    v
                MONITORING
                    |
                    v
             ARCHITECTURE EVOLUTION
                    |
                    +------> DESIGN REVIEW
```

---

# 40. Practical Engineering Laboratories 🧪

Complete these laboratories in sequence.

## Lab 01 — Architecture Drivers

Identify functional and non-functional requirements for a university platform.

**Deliverable:** `LAB-01-ARCHITECTURE-DRIVERS.md`

## Lab 02 — Quality Attribute Scenarios

Write scenarios for performance, security, availability and maintainability.

**Deliverable:** `LAB-02-QUALITY-ATTRIBUTE-SCENARIOS.md`

## Lab 03 — Architecture Trade-offs

Compare modular monolith and microservices for the same requirements.

**Deliverable:** `LAB-03-ARCHITECTURE-TRADEOFFS.md`

## Lab 04 — System Context Diagram

Create a context diagram with users and external systems.

**Deliverable:** `LAB-04-SYSTEM-CONTEXT.puml`

## Lab 05 — Modular Decomposition

Divide the University Management System into logical modules.

**Deliverable:** `LAB-05-MODULAR-DECOMPOSITION.md`

## Lab 06 — Domain Modelling

Create a domain model and identify important business concepts.

**Deliverable:** `LAB-06-DOMAIN-MODEL.md`

## Lab 07 — Bounded Contexts

Identify bounded contexts and explain their responsibilities.

**Deliverable:** `LAB-07-BOUNDED-CONTEXTS.md`

## Lab 08 — Aggregate Design

Identify possible aggregates, aggregate roots and invariants.

**Deliverable:** `LAB-08-AGGREGATE-DESIGN.md`

## Lab 09 — Application Architecture

Create a layered or Clean Architecture model.

**Deliverable:** `LAB-09-APPLICATION-ARCHITECTURE.puml`

## Lab 10 — Data Ownership

Identify which context owns each important data category.

**Deliverable:** `LAB-10-DATA-OWNERSHIP.md`

## Lab 11 — System Integration

Compare direct calls, HTTP, RPC, queues and events.

**Deliverable:** `LAB-11-INTEGRATION-STRATEGY.md`

## Lab 12 — Failure Analysis

Model provider failures, timeouts, retries and recovery.

**Deliverable:** `LAB-12-FAILURE-ANALYSIS.md`

## Lab 13 — Scalability Planning

Estimate a sample workload and identify potential bottlenecks.

**Deliverable:** `LAB-13-CAPACITY-PLANNING.md`

## Lab 14 — Security Architecture

Create a trust-boundary diagram and a basic STRIDE threat assessment.

**Deliverable:** `LAB-14-SECURITY-REVIEW.md`

## Lab 15 — Cross-Language Architecture

Design a system using at least two programming languages and define integration contracts.

**Deliverable:** `LAB-15-POLYGLOT-ARCHITECTURE.md`

## Lab 16 — Architecture Documentation

Create a C4-style context, container and component model.

**Deliverable:** `LAB-16-C4-ARCHITECTURE.md`

## Lab 17 — Architecture Fitness

Define at least five architectural rules that can be checked automatically or during review.

**Deliverable:** `LAB-17-ARCHITECTURE-FITNESS.md`

## Lab 18 — Architecture Review

Conduct a complete review and record risks, trade-offs and recommendations.

**Deliverable:** `LAB-18-ARCHITECTURE-REVIEW.md`

---

# 41. Professional Engineering Assignment 💼

## Assignment ID: `STAGE-VI-M36-A01`

### Name: University Management Platform — Complete Software Architecture

### Objective

Design a complete, maintainable and extensible architecture for a University Management Platform.

The system must support students, faculty, courses, enrolments, examinations, payments, authentication and notifications.

## Required architectural capabilities

1. Student Management.
2. Academic Management.
3. Finance Management.
4. Examination Management.
5. Identity and Access Management.
6. Notification Management.
7. Reporting.
8. External Integrations.

## Required deliverables

```text
STAGE-VI-M36-A01/
│
├── README.md
│
├── 01-REQUIREMENTS/
│   ├── FUNCTIONAL_REQUIREMENTS.md
│   ├── NON_FUNCTIONAL_REQUIREMENTS.md
│   └── ARCHITECTURAL_DRIVERS.md
│
├── 02-DOMAIN/
│   ├── DOMAIN_MODEL.md
│   ├── UBIQUITOUS_LANGUAGE.md
│   ├── BOUNDED_CONTEXTS.md
│   ├── CONTEXT_MAP.md
│   └── AGGREGATE_DESIGN.md
│
├── 03-ARCHITECTURE/
│   ├── ARCHITECTURE_OVERVIEW.md
│   ├── ARCHITECTURE_STYLE_DECISION.md
│   ├── MODULE_DECOMPOSITION.md
│   ├── COMPONENT_SPECIFICATION.md
│   ├── DEPENDENCY_RULES.md
│   ├── DATA_OWNERSHIP.md
│   ├── INTEGRATION_STRATEGY.md
│   └── DEPLOYMENT_ARCHITECTURE.md
│
├── 04-DIAGRAMS/
│   ├── system-context.puml
│   ├── container-diagram.puml
│   ├── component-diagram.puml
│   ├── deployment-diagram.puml
│   └── request-sequence.puml
│
├── 05-QUALITY/
│   ├── QUALITY_ATTRIBUTE_SCENARIOS.md
│   ├── SECURITY_ARCHITECTURE.md
│   ├── PERFORMANCE_STRATEGY.md
│   ├── FAILURE_HANDLING.md
│   └── SCALABILITY_STRATEGY.md
│
├── 06-DECISIONS/
│   ├── ADR-001-ARCHITECTURE-STYLE.md
│   ├── ADR-002-DOMAIN-BOUNDARIES.md
│   ├── ADR-003-DATA-OWNERSHIP.md
│   └── ADR-004-INTEGRATION-STRATEGY.md
│
└── 07-VALIDATION/
    ├── ARCHITECTURE_REVIEW.md
    ├── FITNESS_FUNCTIONS.md
    ├── RISK_REGISTER.md
    └── FINAL_ARCHITECTURE_REPORT.md
```

These are expected deliverables, not files created automatically by this module.

## Evaluation criteria

| Category | Weight |
|---|---:|
| Requirements and Architecture Drivers | 10% |
| Domain Modelling | 10% |
| Module and Component Design | 15% |
| Architectural Style Selection | 10% |
| Dependency and Data Ownership | 10% |
| Integration Architecture | 10% |
| Security and Reliability | 10% |
| Scalability and Performance | 10% |
| Architecture Documentation | 5% |
| Evaluation and Decision Records | 10% |
| **Total** | **100%** |

---

# 42. Advanced Engineering Challenge 🔥

## Challenge ID: `STAGE-VI-M36-C01`

### Name: DHritii Companion OS — Unified AI Operating System Architecture

Design a complete architecture for a modular AI companion platform.

This challenge brings together the architectural concepts from Modules 31–36.

## Proposed system capabilities

### Identity and Security

- User Identity.
- Authentication.
- Authorisation.
- Trusted Device Management.

### AI Intelligence

- Conversation Management.
- AI Model Routing.
- Context Management.
- Tool Execution.
- Agent Orchestration.

### Memory

- Short-Term Memory.
- Long-Term Memory.
- Semantic Memory.
- Memory Retrieval.
- Memory Lifecycle.

### Communication

- Voice Input.
- Speech Output.
- Notifications.
- Messaging.

### Platform Capabilities

- File Management.
- Search.
- Storage.
- User Preferences.
- Application Integration.

## Challenge 1 — Define architectural drivers

Identify the most important functional and non-functional requirements.

Pay special attention to:

- Privacy.
- Security.
- Latency.
- Reliability.
- Offline behaviour.
- Extensibility.
- User control.

## Challenge 2 — Define system boundaries

Identify the major subsystems and their responsibilities.

## Challenge 3 — Define bounded contexts

Explain whether Conversation, Memory, Identity and AI Model Routing should have separate domain models.

Justify the boundaries.

## Challenge 4 — Define components and interfaces

Design the interfaces between:

- Conversation and AI Routing.
- Conversation and Memory.
- Agent Execution and Tool Registry.
- Voice Processing and Conversation.
- Notification and Event Processing.

## Challenge 5 — Define data ownership

Specify which component owns:

- Conversation records.
- User preferences.
- Memory records.
- Device identities.
- Tool execution history.

## Challenge 6 — Define communication

Decide where to use:

- Direct function calls.
- Internal interfaces.
- HTTP APIs.
- Events.
- Background jobs.
- Streaming communication.

## Challenge 7 — Cross-language architecture

Consider whether selected capabilities should use:

- Python.
- TypeScript.
- Kotlin.
- Rust.
- Go.

Every language choice must have a technical justification.

## Challenge 8 — Failure architecture

Design behaviour for:

- AI provider failure.
- Memory retrieval failure.
- Network disconnection.
- Voice processing failure.
- Tool execution timeout.
- Notification provider failure.

## Challenge 9 — Security and privacy

Define trust boundaries, data access rules, encryption responsibilities and audit requirements.

## Challenge 10 — Architecture documentation

Produce a complete architecture package with:

- System context.
- Containers.
- Components.
- Deployment.
- Sequence diagrams.
- Data ownership.
- Dependency graph.
- ADRs.
- Quality attribute scenarios.

### Final architectural question

How would you design DHritii so that a new AI provider, memory backend or notification channel can be introduced without requiring major changes to unrelated core components?

Defend your design through interfaces, dependency direction, component boundaries and tests.

---

# 43. Technical Assessment 📝

## Section A — Architecture Fundamentals

1. Define software architecture.
2. Differentiate architecture and detailed design.
3. What is an architectural driver?
4. Differentiate functional and non-functional requirements.
5. What is a quality attribute scenario?
6. Why do architectural trade-offs exist?
7. Differentiate architectural style and design pattern.
8. Explain layered architecture.
9. Explain monolithic architecture.
10. Explain microservices architecture.

## Section B — Modular Design

11. Define modular system design.
12. What are architectural boundaries?
13. Explain cohesion and coupling in modular architecture.
14. What makes a module cohesive?
15. What is responsibility-based decomposition?
16. Explain module ownership.
17. What is a dependency rule?
18. How can circular dependencies be avoided?
19. What is a shared kernel?
20. Explain modular monolith architecture.

## Section C — Domain-Driven Design

21. Define Domain-Driven Design.
22. What is a domain model?
23. Explain Ubiquitous Language.
24. What is a bounded context?
25. What is an aggregate?
26. Explain aggregate root.
27. Differentiate domain and application services.
28. What is context mapping?
29. Explain Anti-Corruption Layer.
30. Why are domain boundaries important?

## Section D — Integration and Distributed Systems

31. Differentiate direct calls and HTTP APIs.
32. What is asynchronous messaging?
33. Explain event-driven architecture.
34. Define eventual consistency.
35. What is idempotency?
36. Explain the Saga pattern.
37. What is partial failure?
38. Explain graceful degradation.
39. Why are timeouts important?
40. What is a circuit breaker?

## Section E — Production Architecture

41. Differentiate horizontal and vertical scaling.
42. What is caching?
43. Explain fault tolerance.
44. What is observability?
45. Differentiate logs, metrics and traces.
46. Explain authentication and authorisation.
47. What is the C4 Model?
48. Explain Architecture Decision Records.
49. What is an architecture fitness function?
50. Explain evolutionary architecture.

---

# 44. Professional Engineering Assessment 🤝

| Skill | Required Evidence |
|---|---|
| Requirements Analysis | Clear functional and non-functional requirements |
| Architecture Drivers | Identified design constraints |
| Domain Analysis | Correct domain concepts and terminology |
| Modular Decomposition | Clear module responsibilities |
| Bounded Contexts | Meaningful domain boundaries |
| Component Design | Defined interfaces and responsibilities |
| Data Ownership | Explicit ownership and consistency rules |
| Integration Design | Suitable communication mechanisms |
| Security Architecture | Trust boundaries and access rules |
| Scalability | Workload and capacity reasoning |
| Reliability | Failure and recovery strategies |
| Documentation | Clear architecture diagrams and specifications |
| Decision-Making | Defensible ADRs |
| Architecture Review | Identified risks and trade-offs |
| Engineering Communication | Ability to present and defend the architecture |

---

# 45. Mastery and Progress Tracker 📊

| Learning Area | Status |
|---|---|
| Software Architecture Fundamentals | ⬜ Not Started |
| Architectural Drivers | ⬜ Not Started |
| Functional Requirements | ⬜ Not Started |
| Non-Functional Requirements | ⬜ Not Started |
| Quality Attribute Scenarios | ⬜ Not Started |
| Architectural Trade-offs | ⬜ Not Started |
| Architectural Styles | ⬜ Not Started |
| Layered Architecture | ⬜ Not Started |
| Modular Architecture | ⬜ Not Started |
| Domain-Driven Design | ⬜ Not Started |
| Ubiquitous Language | ⬜ Not Started |
| Bounded Contexts | ⬜ Not Started |
| Aggregates and Aggregate Roots | ⬜ Not Started |
| Context Mapping | ⬜ Not Started |
| Application Architecture | ⬜ Not Started |
| Data Ownership | ⬜ Not Started |
| System Integration | ⬜ Not Started |
| Distributed System Concepts | ⬜ Not Started |
| Scalability | ⬜ Not Started |
| Caching | ⬜ Not Started |
| Reliability and Fault Tolerance | ⬜ Not Started |
| Security Architecture | ⬜ Not Started |
| Observability | ⬜ Not Started |
| Cross-Language Architecture | ⬜ Not Started |
| API Contracts | ⬜ Not Started |
| C4 Model | ⬜ Not Started |
| Architecture Evaluation | ⬜ Not Started |
| Architecture Fitness Functions | ⬜ Not Started |
| Evolutionary Architecture | ⬜ Not Started |
| Professional Assignment | ⬜ Not Started |
| Advanced Engineering Challenge | ⬜ Not Started |

### Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Architectural Concepts Understood |
| L2 | Modular Architecture Designed |
| L3 | Complete System Architecture Produced |
| L4 | Architectural Trade-offs Evaluated and Defended |
| L5 | Production-Oriented Architecture Demonstrated |

---

# 46. Stage VI — Final Architecture Engineering Review 🎓

Congratulations! You have reached the final module of Stage VI. 🎉

Let's review the complete six-module journey.

| Module | Topic | Core Achievement |
|---|---|---|
| 31 | Object-Oriented Analysis and Design | Translate requirements into object-oriented models |
| 32 | UML Class and Object Diagrams | Model system structure |
| 33 | UML Sequence, Activity and State Diagrams | Model system behaviour |
| 34 | Class Relationships and Architectural Modelling | Model architectural components and deployment |
| 35 | Coupling, Cohesion and Dependency Management | Control software dependencies |
| 36 | Software Architecture and Modular System Design | Design complete modular systems |

## Stage VI technical objectives

You should now be able to:

- Analyse requirements.
- Create domain models.
- Design classes and object relationships.
- Create UML diagrams.
- Model component and deployment structures.
- Analyse dependencies.
- Reduce unnecessary coupling.
- Improve cohesion.
- Apply dependency inversion.
- Design modular systems.
- Select architectural styles.
- Define integration contracts.
- Evaluate quality attributes.
- Document architecture decisions.
- Defend technical design choices.

## Stage VI professional objectives

You should also be able to:

- Read and clarify requirements.
- Break complex systems into responsibilities.
- Prepare architecture documentation.
- Create professional design diagrams.
- Conduct architecture reviews.
- Evaluate engineering trade-offs.
- Communicate design decisions.
- Collaborate with other developers.
- Maintain architectural documentation.

## Stage VI final project

**Project ID:** `STAGE-VI-P01`

**Project Name:** Complete Modular Software Architecture Blueprint.

Your final submission should combine the strongest work from Modules 31–36 into one coherent architecture package.

### Recommended final deliverables

```text
STAGE-VI-P01/
│
├── README.md
│
├── REQUIREMENTS/
│   ├── FUNCTIONAL_REQUIREMENTS.md
│   ├── NON_FUNCTIONAL_REQUIREMENTS.md
│   └── ARCHITECTURAL_DRIVERS.md
│
├── DOMAIN/
│   ├── DOMAIN_MODEL.md
│   ├── ENTITY_RESPONSIBILITIES.md
│   ├── BOUNDED_CONTEXTS.md
│   └── CONTEXT_MAP.md
│
├── DESIGN/
│   ├── OOAD.md
│   ├── CLASS_DESIGN.md
│   ├── RELATIONSHIP_MODEL.md
│   ├── COMPONENT_MODEL.md
│   └── DEPENDENCY_MODEL.md
│
├── DIAGRAMS/
│   ├── class-diagram.puml
│   ├── object-diagram.puml
│   ├── sequence-diagram.puml
│   ├── activity-diagram.puml
│   ├── state-diagram.puml
│   ├── package-diagram.puml
│   ├── component-diagram.puml
│   ├── deployment-diagram.puml
│   └── system-context.puml
│
├── ARCHITECTURE/
│   ├── ARCHITECTURE_OVERVIEW.md
│   ├── ARCHITECTURE_STYLE.md
│   ├── MODULE_DECOMPOSITION.md
│   ├── DATA_OWNERSHIP.md
│   ├── INTEGRATION_STRATEGY.md
│   ├── SECURITY_ARCHITECTURE.md
│   ├── PERFORMANCE_STRATEGY.md
│   ├── FAILURE_HANDLING.md
│   └── SCALABILITY_STRATEGY.md
│
├── ADR/
│   ├── ADR-001.md
│   ├── ADR-002.md
│   └── ADR-003.md
│
└── REVIEW/
    ├── DESIGN_REVIEW.md
    ├── ARCHITECTURE_REVIEW.md
    ├── RISK_REGISTER.md
    └── FINAL_REPORT.md
```

These are suggested final project deliverables, not files created by this module.

---

# 47. Stage VI Completion Criteria 🏆

Mark Stage VI complete only when you can demonstrate:

- [ ] Requirements analysis and decomposition.
- [ ] Object-oriented domain modelling.
- [ ] UML structural modelling.
- [ ] UML behavioural modelling.
- [ ] Architectural component modelling.
- [ ] Deployment modelling.
- [ ] Coupling and cohesion analysis.
- [ ] Dependency management.
- [ ] Modular system decomposition.
- [ ] Architectural style selection.
- [ ] Data ownership decisions.
- [ ] Integration design.
- [ ] Security and reliability planning.
- [ ] Architecture documentation.
- [ ] Architecture review.
- [ ] Completed `STAGE-VI-P01`.
- [ ] Successful technical and professional assessment.

### Stage VI status

| Area | Status |
|---|---|
| Module Documentation | Complete |
| Conceptual Curriculum | Complete |
| Practical Laboratories | Pending Execution |
| Stage VI Final Project | Pending Execution |
| Technical Assessment | Pending Execution |
| Professional Assessment | Pending Execution |
| Mastery Demonstration | Pending Execution |

Documentation completion does not automatically mean practical mastery.

Your diagrams, implementation evidence, test reports and architecture decisions will demonstrate actual mastery.

---

# 48. Recommended Learning Resources 📖

### Architecture and Design

- C4 Model — https://c4model.com/
- Martin Fowler — https://martinfowler.com/
- Architecture Decision Records — https://adr.github.io/
- SEI Architecture Resources — https://www.sei.cmu.edu/

### Domain-Driven Design

- Domain-Driven Design Community — https://www.domainlanguage.com/
- Microsoft DDD Guidance — https://learn.microsoft.com/en-us/dotnet/architecture/microservices/

### Modelling

- UML Specification — https://www.omg.org/spec/UML/
- PlantUML — https://plantuml.com/
- Mermaid — https://mermaid.js.org/

### Distributed Systems and Infrastructure

- AWS Architecture Center — https://aws.amazon.com/architecture/
- Microsoft Azure Architecture Center — https://learn.microsoft.com/en-us/azure/architecture/
- Kubernetes Documentation — https://kubernetes.io/docs/home/
- OpenTelemetry — https://opentelemetry.io/docs/

### Security

- OWASP — https://owasp.org/
- OWASP Application Security Verification Standard — https://owasp.org/www-project-application-security-verification-standard/

---

# 49. Final Mental Model — You Are Now Designing the Whole System 🧠

Let's compress the entire module into one architecture map.

```text
                 COMPLETE SOFTWARE SYSTEM
                            |
          +-----------------+-----------------+
          |                 |                 |
          v                 v                 v
      REQUIREMENTS         DOMAIN          QUALITY
          |                 |             ATTRIBUTES
          v                 v                 |
      ARCHITECTURAL      BOUNDED              |
        DRIVERS          CONTEXTS             |
          |                 |                 |
          +-----------------+-----------------+
                            |
                            v
                    MODULAR DESIGN
                            |
              +-------------+-------------+
              |             |             |
              v             v             v
          COMPONENTS     INTERFACES     DATA OWNERSHIP
              |             |             |
              +-------------+-------------+
                            |
                            v
                    SYSTEM INTEGRATION
                            |
              +-------------+-------------+
              |             |             |
              v             v             v
           DIRECT         HTTP/API       EVENTS
           CALLS                         QUEUES
                            |
                            v
                    DEPLOYMENT DESIGN
                            |
                            v
                   SECURITY AND RELIABILITY
                            |
                            v
                  TESTING AND OBSERVABILITY
                            |
                            v
                   ARCHITECTURE EVOLUTION
```

## The 25 Golden Rules of Software Architecture 🏆

1. Architecture describes the fundamental organisation of a software system.
2. Architecture is more than diagrams.
3. Requirements should drive architectural decisions.
4. Functional and non-functional requirements are both important.
5. Quality attributes should be measurable whenever practical.
6. Every architecture involves trade-offs.
7. Architectural styles are tools, not universal solutions.
8. A modular monolith can be an excellent starting point.
9. Microservices introduce distributed-system complexity.
10. Modules should have clear responsibilities.
11. Architectural boundaries should be intentional.
12. Domain models should reflect the business domain.
13. Ubiquitous Language reduces communication misunderstandings.
14. Bounded contexts define consistent domain model boundaries.
15. Aggregates help protect domain consistency.
16. Data ownership should be explicit.
17. Components should communicate through well-defined contracts.
18. Integration mechanisms should match the required communication model.
19. Distributed systems must account for partial failure.
20. Scalability requires understanding actual bottlenecks.
21. Security must be built into architectural boundaries.
22. Observability should be planned from the beginning.
23. Cross-language systems need stable integration contracts.
24. Architecture decisions should be documented and reviewed.
25. Good architecture makes future changes safer and more predictable.

---

# 50. Next Stage Preview 🚀

# Stage VII — Professional Design 🏛️

Congratulations on completing the documentation for Stage VI! 🎉

We have now progressed from individual objects to the architecture of complete software systems.

But one important question remains:

**How do professional engineers make sure that their designs remain clean, maintainable and extensible as the software grows?** 🤔

That is exactly what Stage VII will teach us.

## Stage VII objectives

**Technical Objective:** Master professional software design principles, patterns, refactoring and maintainable architecture. ⚙️

**Professional Objective:** Conduct code reviews, improve existing software and make defensible engineering decisions. 🤝

## Stage VII modules

| Module | Topic |
|---|---|
| 37 | SOLID Design Principles |
| 38 | Creational Design Patterns |
| 39 | Structural Design Patterns |
| 40 | Behavioural Design Patterns |
| 41 | Dependency Injection, Inversion of Control and Modular Design |
| 42 | Refactoring, Clean Code and Maintainable Architecture |

## What changes in Stage VII?

Until now, we have mainly learned how to design software.

Now we will learn how to evaluate and improve designs using professional engineering principles.

You will learn to:

- Recognise design smells.
- Identify violations of SOLID.
- Apply design patterns appropriately.
- Refactor legacy code.
- Review pull requests.
- Improve maintainability.
- Control complexity.
- Defend architectural decisions.

**Final takeaway:** A programmer builds functionality, a software designer organises responsibilities, and a software architect designs how the complete system works together and evolves. 🧠🏛️
