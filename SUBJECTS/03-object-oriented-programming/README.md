# Object-Oriented Programming

> **Give objects responsibilities. Please do not create a `GodClass`
> that knows everyone's secrets. 🏛️**

## 🌷 What is this subject, and why should I care?

OOP organises software around objects that combine state and behaviour.
Used thoughtfully, it helps model domains, manage change and establish
clear boundaries.

## 🧭 Prerequisites

Basic programming, functions, data types and familiarity with at least
one OOP language.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Classes, objects and state

A class defines a type; an object is an instance with identity, state
and behaviour. Learn fields, methods, constructors, object lifetime and
invariants.

### 2. Encapsulation and abstraction

Encapsulation protects internal state behind a public interface.
Abstraction exposes essential operations while hiding implementation
details. Understand access modifiers and contracts.

### 3. Inheritance and polymorphism

Study base/derived types, overriding, dynamic dispatch and
substitutability. Use inheritance for genuine 'is-a' relationships, not
merely to reuse a few lines.

### 4. Composition and relationships

Model has-a relationships with composition and aggregation. Prefer
composition when behaviour needs to vary independently or inheritance
creates rigid coupling.

### 5. Interfaces, generics and exceptions

Use interfaces to define capabilities, generics/templates for reusable
type-safe code, and exceptions or explicit result types for error
propagation.

### 6. SOLID and coupling

Study Single Responsibility, Open/Closed, Liskov Substitution, Interface
Segregation and Dependency Inversion. Treat them as design heuristics,
not commandments.

### 7. Design patterns

Understand the problem behind Factory, Strategy, Observer, Adapter,
Decorator and Builder. Patterns are vocabulary for recurring design
forces, not decorations.

### 8. Testing object-oriented code

Use unit tests, dependency injection, fakes/mocks where useful and test
observable behaviour rather than private implementation details.

## 👀 Concept visualisation

``` text
Client
  |
  v
Public interface (what the object promises)
  |
  v
Encapsulated state + implementation
  |
  v
Collaborating objects through clear contracts
```

## 🏙️ Practical applications

-   A payment domain with PaymentMethod implementations.
-   A notification service supporting email, SMS and push through a
    common interface.
-   A game with entities whose behaviours compose from smaller
    components.

## 🧪 Practical labs

-   [ ] Model a library system with books, members and loans.
-   [ ] Refactor a large conditional notification function using
    Strategy.
-   [ ] Add tests before changing an existing class design.
-   [ ] Compare an inheritance-based design with composition.

## 🧩 Problems and exercises

-   [ ] Design a parking lot with clear responsibilities.
-   [ ] Design a shopping cart supporting discounts and tax rules.
-   [ ] Design a file exporter supporting CSV and JSON.
-   [ ] Explain when inheritance violates substitutability.

## 🧠 Engineering case study

A new payment provider must be added without rewriting checkout logic.
Define a stable payment interface, isolate provider-specific code,
handle failures and test the integration using a fake provider.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://refactoring.guru/design-patterns
-   https://martinfowler.com/
-   https://docs.oracle.com/javase/tutorial/java/concepts/

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
