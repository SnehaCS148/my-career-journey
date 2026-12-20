# Stage IV — Inheritance and Polymorphism 🧬

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering  
> **Stage:** IV of VIII  
> **Modules:** 19–24  
> **Technical Objective:** Master object relationships, inheritance, interfaces, abstraction and polymorphic behaviour.  
> **Professional Objective:** Design extensible components, reusable APIs and maintainable software architectures.  
> **Training Level:** L1 Guided Developer Training → L2 Independent Feature Development  
> **Difficulty:** Beginner → Intermediate → Advanced

---

# 1. Welcome to Stage IV! 🚀

Imagine you are developing a university management application. 🎓

Your application contains different types of people:

- Students.
- Faculty members.
- Administrators.
- Department heads.
- Researchers.

All these entities share certain characteristics, but each also has unique properties and behaviours. 🧩

For example:

- Every person has a name.
- Every person has an identity.
- A student has an enrolment number.
- A faculty member has an employee ID.
- An administrator has administrative responsibilities.

How should we design these objects without unnecessarily repeating code? 🤔

And what if different objects need to respond to the same operation in different ways? 🎭

This is where inheritance, interfaces, composition and polymorphism become important. ⚙️

## The central idea

**Stage IV teaches how objects establish relationships, reuse behaviour, implement contracts and support dynamic or compile-time polymorphism.** 🧠

Our objective is not simply to learn inheritance syntax in C++ or Java. 🌍

We will understand the underlying concepts and compare how different programming languages implement similar ideas through their own native models.

---

# 2. Stage IV Learning Philosophy 🧠

Throughout this stage, follow the engineering learning cycle:

```text
       UNDERSTAND THE REQUIREMENT
                  |
                  v
          IDENTIFY OBJECTS
                  |
                  v
         IDENTIFY RELATIONSHIPS
                  |
                  v
          DESIGN COMPONENTS
                  |
                  v
        SELECT SUITABLE MODEL
                  |
                  v
          IMPLEMENT BEHAVIOUR
                  |
                  v
        TEST OBJECT INTERACTIONS
                  |
                  v
        REVIEW EXTENSIBILITY
                  |
                  v
          DELIVER THE FEATURE
```

The objective is to learn when and why a relationship should be represented through inheritance, composition, association, interfaces or another suitable mechanism. 🎯

**Important principle:** Inheritance is a tool for modelling substitutable relationships, not a universal solution for code reuse. 🔐

---

# 3. Technical and Professional Objectives 🎯

## Track A — Technical Engineering ⚙️

By completing Stage IV, you should be able to:

1. Understand inheritance and class hierarchies.
2. Implement single and multiple inheritance where supported.
3. Understand interfaces and mixins.
4. Differentiate inheritance and composition.
5. Understand association, aggregation and composition.
6. Understand compile-time polymorphism.
7. Understand runtime polymorphism.
8. Implement virtual functions and method overriding.
9. Understand dynamic dispatch.
10. Understand method resolution and inheritance lookup.
11. Understand abstract classes and interfaces.
12. Design extensible object-oriented APIs.
13. Compare inheritance models across programming languages.
14. Recognise inheritance-related design problems.
15. Apply polymorphism to practical software systems.

## Track B — Professional Engineering 💼

By completing Stage IV, you should be able to:

1. Analyse object relationships from software requirements.
2. Create maintainable class hierarchies.
3. Design reusable interfaces and contracts.
4. Evaluate composition versus inheritance.
5. Document architectural decisions.
6. Implement features without unnecessary coupling.
7. Write unit and integration tests for polymorphic behaviour.
8. Review inheritance-based implementations.
9. Identify fragile base-class designs.
10. Participate in professional code reviews.
11. Maintain backward-compatible interfaces.
12. Deliver extensible components through GitHub pull requests.

---

# 4. Stage IV Module Architecture 📚

Stage IV contains six modules.

| Module | Module Name | Primary Technical Focus | Professional Engineering Focus |
|---|---|---|---|
| 19 | Inheritance and Class Hierarchies | Base classes, derived classes and inheritance models | Reusable component design |
| 20 | Multiple Inheritance, Interfaces and Mixins | Multiple inheritance and alternative composition mechanisms | Contract-based component development |
| 21 | Composition, Aggregation and Association | Object relationships and ownership distinctions | Domain relationship modelling |
| 22 | Compile-Time and Runtime Polymorphism | Overloading, templates, overriding and polymorphism | Extensible API design |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | Runtime dispatch, vtables and method resolution | Runtime behaviour analysis |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | Abstract types, interfaces and contracts | Stable and maintainable software architecture |

---

# 5. Detailed Module Roadmap 🗺️

## Module 19 — Inheritance and Class Hierarchies 🧬

**Core Question:** How can one class extend or specialise another class?

### Technical Learning

- Meaning of inheritance.
- Base classes and derived classes.
- Parent and child class terminology.
- IS-A relationships.
- Single inheritance.
- Multilevel inheritance.
- Hierarchical inheritance.
- Multiple inheritance introduction.
- Hybrid inheritance.
- Access control in inheritance.
- Public, protected and private inheritance in C++.
- Constructor and destructor behaviour.
- Method overriding.
- Inheritance visibility across languages.
- Inheritance and substitutability.
- Inheritance-related design problems.

### Multi-Language Coverage

- C++ inheritance.
- Java class inheritance.
- Python inheritance and MRO introduction.
- C# inheritance.
- JavaScript prototype inheritance.
- TypeScript class inheritance.
- Kotlin class inheritance.
- Swift inheritance.
- Go composition as an alternative to conventional class inheritance.
- Rust trait-based abstraction and composition.

### Professional Engineering

- Identify genuine IS-A relationships.
- Design reusable base components.
- Avoid unnecessary inheritance.
- Document class responsibilities.
- Review class hierarchy changes.

### Practical Outcome

Implement a university person hierarchy containing students, faculty and administrators.

---

## Module 20 — Multiple Inheritance, Interfaces and Mixins 🔀

**Core Question:** How can an object combine behaviour from multiple sources?

### Technical Learning

- Multiple inheritance.
- Ambiguity in multiple inheritance.
- Diamond inheritance problem.
- Virtual inheritance in C++.
- Interfaces in Java and C#.
- Protocols in Swift.
- Traits in Rust.
- Mixins in Python and other languages.
- Default interface methods.
- Interface implementation.
- Multiple interface inheritance.
- Composition-based alternatives.
- Method resolution order.
- C++ virtual base classes.
- Language-specific inheritance restrictions.

### Multi-Language Coverage

- C++ multiple inheritance.
- Java interfaces.
- Python multiple inheritance and MRO.
- C# interfaces.
- TypeScript interfaces and mixins.
- Kotlin interfaces and delegation.
- Swift protocols.
- Rust traits.
- Go interfaces.

### Professional Engineering

- Define clear behavioural contracts.
- Avoid ambiguous inheritance.
- Separate capabilities into focused interfaces.
- Evaluate composition as an alternative.
- Design independently testable components.

### Practical Outcome

Build a multi-capability university personnel system with roles such as teaching, research, administration and account management.

---

## Module 21 — Composition, Aggregation and Association 🔗

**Core Question:** How should independent objects be connected?

### Technical Learning

- Meaning of association.
- One-to-one relationships.
- One-to-many relationships.
- Many-to-many relationships.
- Multiplicity and cardinality.
- Aggregation.
- Composition.
- Whole-part relationships.
- Ownership and object lifetime.
- Dependency relationships.
- Composition versus inheritance.
- UML relationship notation.
- Object collaboration.
- Relationship modelling across languages.

### Multi-Language Coverage

- C++ object composition.
- Java object references.
- Python object relationships.
- C# properties and references.
- JavaScript object composition.
- TypeScript domain models.
- Kotlin delegation and composition.
- Swift value and reference composition.
- Go struct embedding and composition.
- Rust ownership and borrowing.

### Professional Engineering

- Analyse domain relationships.
- Identify lifecycle dependencies.
- Avoid unnecessary object coupling.
- Design clear ownership boundaries.
- Document relationship multiplicities.
- Create accurate UML class diagrams.

### Practical Outcome

Design the complete relationship model for a university management application.

---

## Module 22 — Compile-Time and Runtime Polymorphism 🎭

**Core Question:** How can the same interface or operation produce different behaviour?

### Technical Learning

- Meaning of polymorphism.
- Static polymorphism.
- Dynamic polymorphism.
- Function overloading.
- Operator overloading.
- Compile-time resolution.
- Runtime resolution.
- Method overriding.
- Generic programming.
- Templates in C++.
- Parametric polymorphism.
- Ad-hoc polymorphism.
- Subtype polymorphism.
- Duck typing.
- Protocol-based polymorphism.
- Polymorphic collections.

### Multi-Language Coverage

- C++ function and operator overloading.
- C++ templates.
- Java method overloading and overriding.
- Python duck typing and dynamic dispatch.
- C# generics and virtual methods.
- JavaScript dynamic method dispatch.
- TypeScript structural typing.
- Kotlin generics and overriding.
- Swift generics and protocols.
- Rust generics and trait-based polymorphism.
- Go interfaces and type-based behaviour.

### Professional Engineering

- Design flexible APIs.
- Select suitable polymorphism mechanisms.
- Avoid unnecessary runtime complexity.
- Write tests for multiple implementations.
- Evaluate extensibility and maintainability.

### Practical Outcome

Develop a payment-processing framework supporting multiple payment methods through a common interface.

---

## Module 23 — Virtual Functions, Dynamic Dispatch and Method Resolution ⚡

**Core Question:** How does a programming language decide which implementation should execute?

### Technical Learning

- Virtual functions.
- Function overriding.
- Pure virtual functions.
- Virtual destructors.
- Runtime dispatch.
- Dynamic binding.
- Static binding.
- Vtables and vptrs in common C++ implementations.
- Method lookup.
- Method resolution order.
- Overload resolution.
- Virtual inheritance.
- Interface dispatch.
- Dynamic method invocation.
- Runtime type information.
- `dynamic_cast` in C++.
- Language-specific dispatch mechanisms.

### Multi-Language Coverage

- C++ virtual functions and vtables.
- Java virtual method invocation.
- Python attribute lookup and MRO.
- C# virtual and override methods.
- JavaScript prototype-chain lookup.
- TypeScript runtime behaviour.
- Kotlin overriding.
- Swift dynamic dispatch mechanisms.
- Go interface method dispatch.
- Rust trait dispatch: static and dynamic dispatch.

### Professional Engineering

- Debug polymorphic execution.
- Understand runtime behaviour.
- Analyse dispatch-related performance.
- Design safe base-class destruction.
- Review dynamic API contracts.
- Avoid incorrect assumptions about implementation details.

### Practical Outcome

Implement and analyse a polymorphic notification framework with multiple notification providers.

---

## Module 24 — Abstraction, Abstract Classes and Interface-Based Design 🏛️

**Core Question:** How can software expose essential behaviour while hiding implementation details?

### Technical Learning

- Meaning of abstraction.
- Abstract classes.
- Pure virtual functions.
- Interfaces.
- Abstract methods.
- Interface implementation.
- Contracts and behavioural guarantees.
- Dependency inversion introduction.
- Programming to an interface.
- Implementation hiding.
- Interface segregation introduction.
- Abstract factories introduction.
- Substitutability.
- Extensible component architecture.
- Language-specific abstraction mechanisms.

### Multi-Language Coverage

- C++ abstract classes.
- Java interfaces and abstract classes.
- Python abstract base classes and protocols.
- C# interfaces and abstract classes.
- TypeScript interfaces and abstract classes.
- Kotlin interfaces and abstract classes.
- Swift protocols.
- Go interfaces.
- Rust traits.

### Professional Engineering

- Design stable public APIs.
- Separate contracts from implementations.
- Reduce concrete dependencies.
- Support multiple implementations.
- Document behavioural guarantees.
- Prepare components for unit testing and extension.

### Practical Outcome

Design an extensible university service platform using interface-based architecture.

---

# 6. Multi-Language Engineering Strategy 🌍

Stage IV continues the multi-language philosophy established throughout Subject 03.

## Tier 1 — Core Implementation Languages

| Language | Main Learning Focus |
|---|---|
| C++20/23 | Inheritance, virtual dispatch, templates and memory-aware object design |
| Java | Class inheritance, interfaces and runtime polymorphism |
| Python | Dynamic inheritance, MRO, abstract classes and protocols |
| C# | Class hierarchies, interfaces, generics and virtual methods |
| TypeScript | Structural typing, interfaces, classes and composition |
| Kotlin | Interfaces, delegation, inheritance and sealed hierarchies |

## Tier 2 — Additional OOP Languages

| Language | Main Learning Focus |
|---|---|
| JavaScript | Prototype inheritance and dynamic dispatch |
| Swift | Class inheritance and protocol-oriented design |
| Ruby | Dynamic inheritance and mixins |
| PHP | Class inheritance, interfaces and traits |
| Dart | Class inheritance, mixins and interfaces |
| Objective-C | Runtime messaging and class inheritance |

## Tier 3 — Alternative Object Models

| Language | Main Learning Focus |
|---|---|
| Go | Interfaces, embedding and composition |
| Rust | Traits, generics and ownership-aware polymorphism |
| Scala | Traits and object-functional design |
| Clojure | Protocols and data-oriented abstraction |
| Erlang | Behaviour contracts and message-based systems |

### Important Language Principle

Not every language implements traditional class-based inheritance. 🌱

For example:

- Go emphasises composition and interfaces.
- Rust uses traits and ownership.
- Swift places strong emphasis on protocols and value-oriented design.
- JavaScript uses prototype-based inheritance.
- Clojure supports protocols and data-oriented abstraction.

We will study each language according to its actual programming model rather than forcing every language into a C++ class hierarchy.

---

# 7. Stage IV Integrated Learning Architecture 🧩

Every module contains both technical and professional engineering development.

## Track A — Technical Engineering ⚙️

Every module should include:

1. Conceptual foundations.
2. Real-world problem.
3. Logical foundations.
4. Internal working.
5. Language-specific semantics.
6. Multi-language comparisons.
7. Implementation examples.
8. Visualisations.
9. Practical coding laboratories.
10. Problem-solving.
11. Performance considerations.
12. Advanced concepts.

## Track B — Professional Engineering 💼

Every module should also include:

1. Requirement analysis.
2. Domain modelling.
3. Component design.
4. API design.
5. Development workflow.
6. Git and GitHub practice.
7. Testing and quality assurance.
8. Debugging.
9. Code review.
10. Technical documentation.
11. Internship-style assignments.
12. Engineering assessments.

**Neither track is optional, and both must be integrated into each individual module README.** 🎯

---

# 8. Standard Module Documentation Architecture 📘

Every Stage IV module follows the established 22-component teaching architecture.

| No. | Component | Purpose |
|---:|---|---|
| 01 | Module Introduction and Learning Objectives | Establish learning direction |
| 02 | Prerequisites and Knowledge Connections | Connect previous concepts |
| 03 | Real-World Problem and Industry Context | Establish practical motivation |
| 04 | Conceptual Foundations | Build complete conceptual understanding |
| 05 | Mathematical and Logical Foundations | Explain underlying reasoning |
| 06 | Internal Working and Architecture | Explain how mechanisms operate |
| 07 | Multi-Language Concept Comparison | Compare language models |
| 08 | Language-Specific Implementations | Develop practical programming skills |
| 09 | Visualisation and Worked Examples | Improve conceptual understanding |
| 10 | Practical Coding Laboratory | Build implementation experience |
| 11 | Problem-Solving and Optimisation | Develop engineering judgement |
| 12 | Requirements and Design Exercise | Apply requirements engineering |
| 13 | Software Development Workflow | Follow professional development practices |
| 14 | Git and GitHub Practice | Develop collaboration skills |
| 15 | Testing and Quality Assurance | Validate correctness |
| 16 | Debugging and Code Review | Identify and improve implementation problems |
| 17 | Industry Applications | Connect learning with real systems |
| 18 | Internship-Style Assignment | Simulate professional work |
| 19 | Engineering Project or Challenge | Demonstrate practical application |
| 20 | Technical and Professional Assessment | Evaluate competency |
| 21 | Mastery and Progress Tracker | Track individual progress |
| 22 | Completion Criteria and Next Steps | Define measurable completion |

The architecture should be adapted to each module's subject matter without unnecessarily repeating material.

---

# 9. Stage IV Engineering Project 🏗️

## Project ID: STAGE-IV-P01

## Project Name: Extensible University Management and Service Framework

### Project Overview

Build an extensible university software framework that demonstrates inheritance, interfaces, composition, polymorphism, method dispatch and abstraction.

The framework should support different types of university entities and services without tightly coupling the entire application to concrete implementations.

## 9.1 Functional Requirements

The system should support:

1. Student management.
2. Faculty management.
3. Administrator management.
4. Department management.
5. Course management.
6. Multiple notification providers.
7. Different payment providers.
8. Extensible university services.
9. Common interfaces for interchangeable implementations.
10. Polymorphic object collections.
11. Object relationship management.
12. Safe destruction and resource ownership.

## 9.2 Non-Functional Requirements

- Maintainable architecture.
- High cohesion.
- Low coupling.
- Extensibility.
- Testability.
- Clear component responsibilities.
- Correct object lifetimes.
- Consistent interface contracts.
- Appropriate error handling.
- Documented design decisions.

## 9.3 Suggested System Architecture

```text
             UNIVERSITY PLATFORM
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       PEOPLE      ACADEMICS    SERVICES
          |           |           |
     +----+----+      |       +---+---+
     |    |    |      |       |       |
     v    v    v      v       v       v
   Student Faculty Admin   Payment Notification
     |      |     |        Providers Providers
     |      |     |           |       |
     +------+-----+-----------+-------+
                      |
                      v
              COMMON CONTRACTS
                      |
                      v
             EXTENSIBLE SYSTEM
```

This is a conceptual architecture, not a final UML class diagram.

The actual component relationships must be justified through requirements and design decisions.

## 9.4 Expected Deliverables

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
TEST_PLAN.md
CODE_REVIEW_REPORT.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are expected project artefacts, not automatically created files.

---

# 10. Internship Simulation Framework 💼

Stage IV progresses from guided implementation towards independent feature development.

## L1 — Guided Developer Training

You should be able to:

- Understand existing class hierarchies.
- Identify inheritance relationships.
- Implement simple derived classes.
- Follow established interfaces.
- Complete guided programming exercises.
- Write basic tests.

## L2 — Independent Feature Development

You should be able to:

- Analyse a feature requirement.
- Identify suitable object relationships.
- Select composition or inheritance.
- Design interfaces.
- Implement polymorphic components.
- Write tests independently.
- Document implementation decisions.
- Submit a complete pull request.

## Professional Workflow

```text
       RECEIVE FEATURE REQUEST
                 |
                 v
        ANALYSE REQUIREMENTS
                 |
                 v
       IDENTIFY OBJECT RELATIONSHIPS
                 |
                 v
        DESIGN COMPONENT CONTRACTS
                 |
                 v
         CREATE FEATURE BRANCH
                 |
                 v
          IMPLEMENT COMPONENTS
                 |
                 v
            WRITE TESTS
                 |
                 v
          RUN QUALITY CHECKS
                 |
                 v
           SUBMIT PR
                 |
                 v
          REVIEW FEEDBACK
                 |
                 v
          REFACTOR AND MERGE
```

---

# 11. Development Tools and Engineering Environment 🛠️

| Category | Tools |
|---|---|
| C++ Development | GCC, Clang, MSVC |
| Java Development | OpenJDK, IntelliJ IDEA |
| Python Development | CPython, VS Code, PyCharm |
| C# Development | .NET SDK, Visual Studio |
| Web Development | Node.js, TypeScript, VS Code |
| Kotlin Development | Kotlin Compiler, IntelliJ IDEA |
| Swift Development | Swift Compiler, Xcode where available |
| Go Development | Go Toolchain, VS Code |
| Rust Development | Rustup, Cargo, Clippy |
| Version Control | Git |
| Collaboration | GitHub |
| Build Systems | CMake, Make, Maven, Gradle, MSBuild |
| Testing | GoogleTest, JUnit, pytest, NUnit, Vitest |
| Debugging | GDB, LLDB, Visual Studio Debugger |
| Static Analysis | clang-tidy, Pylint, SonarQube |
| Documentation | Markdown, Doxygen, Javadoc |
| Diagramming | Mermaid, PlantUML |

Tool selection should follow the programming language and project requirements rather than forcing every tool into every project.

---

# 12. Quality, Security and Reliability Standards 🛡️

Every Stage IV implementation should consider:

### Correctness
- Correct inheritance relationships.
- Correct method resolution.
- Correct dispatch behaviour.
- Valid interface contracts.

### Maintainability
- Clear class responsibilities.
- Appropriate abstractions.
- Avoidance of unnecessary inheritance.
- Minimal coupling.

### Reliability
- Correct object lifetimes.
- Safe polymorphic destruction.
- Valid object states.
- Consistent behaviour across implementations.

### Security
- Appropriate access control.
- Input validation.
- Safe API boundaries.
- No reliance on inheritance visibility as an application-security mechanism.

### Performance
- Appropriate use of runtime polymorphism.
- Avoidance of unnecessary indirection.
- Efficient object construction.
- Workload-based optimisation.

### Testability
- Independently testable components.
- Mockable interfaces where appropriate.
- Behavioural contract tests.
- Regression tests.

---

# 13. Stage IV Assessment Framework 📝

Stage IV uses two integrated assessment categories.

## Technical Assessments

| Assessment | Competency |
|---|---|
| T1 | Inheritance fundamentals |
| T2 | Multiple inheritance and interfaces |
| T3 | Object relationships and composition |
| T4 | Compile-time and runtime polymorphism |
| T5 | Virtual functions and method resolution |
| T6 | Abstraction and interface-based design |

## Professional Assessments

| Assessment | Competency |
|---|---|
| P1 | Requirement and relationship analysis |
| P2 | Component and API design |
| P3 | Implementation quality |
| P4 | Testing and debugging |
| P5 | GitHub collaboration and code review |
| P6 | Documentation and delivery |

## Suggested Combined Assessment Weights

| Assessment Area | Weight |
|---|---:|
| OOP concepts and theory | 15% |
| Multi-language implementation | 15% |
| Object relationships and modelling | 15% |
| Polymorphic application development | 15% |
| Testing and quality assurance | 15% |
| Git and collaborative development | 10% |
| Technical documentation | 5% |
| Engineering project delivery | 10% |
| **Total** | **100%** |

These are recommended internal training weights, not university examination marks.

---

# 14. Stage IV Mastery Levels 📈

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

Track these competencies independently:

- Conceptual mastery.
- C++ implementation mastery.
- Multi-language implementation mastery.
- Design and architecture mastery.
- Testing and debugging mastery.
- Professional workflow mastery.
- Project delivery mastery.

Completing a module's documentation does not automatically establish implementation mastery.

---

# 15. Stage IV Completion Criteria 🏆

Stage IV is complete when you can independently:

- Design meaningful inheritance hierarchies.
- Explain when inheritance should not be used.
- Implement multiple inheritance where appropriate.
- Use interfaces and mixins according to language semantics.
- Model association, aggregation and composition.
- Differentiate ownership and object relationships.
- Implement compile-time polymorphism.
- Implement runtime polymorphism.
- Explain dynamic dispatch.
- Analyse method resolution.
- Design abstract classes and interfaces.
- Create extensible APIs.
- Compare different language models.
- Test polymorphic behaviour.
- Review inheritance-based architecture.
- Deliver a complete engineering project.

---

# 16. Connection to Open-Source Engineering 🌐

Stage IV also develops skills needed to understand unfamiliar open-source repositories.

You will practise:

1. Reading existing class hierarchies.
2. Understanding base and derived components.
3. Finding interface contracts.
4. Tracing virtual method calls.
5. Identifying inheritance-related bugs.
6. Understanding composition-based architecture.
7. Extending existing interfaces.
8. Implementing new polymorphic components.
9. Writing regression tests.
10. Reviewing architectural changes.

These skills are particularly useful when exploring large C++, Java, Python, Kotlin and Rust repositories.

They also support future work on Android systems, native libraries, developer tools and open-source projects.

---

# 17. Stage IV Progress Tracker 📋

| Module | Topic | Documentation | Practical Implementation | Assessment |
|---|---|---|---|---|
| 19 | Inheritance and Class Hierarchies | ⬜ | ⬜ | ⬜ |
| 20 | Multiple Inheritance, Interfaces and Mixins | ⬜ | ⬜ | ⬜ |
| 21 | Composition, Aggregation and Association | ⬜ | ⬜ | ⬜ |
| 22 | Compile-Time and Runtime Polymorphism | ⬜ | ⬜ | ⬜ |
| 23 | Virtual Functions, Dynamic Dispatch and Method Resolution | ⬜ | ⬜ | ⬜ |
| 24 | Abstraction, Abstract Classes and Interface-Based Design | ⬜ | ⬜ | ⬜ |

### Stage Status

| Component | Status |
|---|---|
| Stage Architecture | Defined |
| Module Roadmap | Defined |
| Technical Track | Defined |
| Professional Track | Defined |
| Language Ecosystem | Defined |
| Engineering Project | Defined |
| Assessment Framework | Defined |
| Documentation | Pending |
| Practical Implementation | Pending |
| Project Delivery | Pending |
| Stage Mastery | Pending |

---

# 18. Final Mental Model 🧠

Stage IV teaches how independent objects become an extensible software system.

```text
                 OBJECTS
                    |
                    v
              RELATIONSHIPS
                    |
          +---------+---------+
          |         |         |
          v         v         v
       INHERIT   COMPOSE   ASSOCIATE
          |         |         |
          +---------+---------+
                    |
                    v
               ABSTRACTION
                    |
                    v
               POLYMORPHISM
                    |
                    v
             DYNAMIC BEHAVIOUR
                    |
                    v
           EXTENSIBLE ARCHITECTURE
```

Remember:

- Inheritance models suitable IS-A relationships. 🧬
- Composition models HAS-A relationships. 🧩
- Association connects collaborating objects. 🔗
- Interfaces define behavioural contracts. 📜
- Polymorphism allows different implementations to be used through a common abstraction. 🎭
- Abstraction separates essential behaviour from implementation details. 🏛️

**The ultimate goal is not to create the largest class hierarchy; it is to create the simplest architecture that satisfies the requirements and remains extensible.** 🎯

---

# 19. Stage IV Status 🎓

**Stage IV — Inheritance and Polymorphism**

- Modules: 19–24.
- Technical Objective: Object relationships, inheritance and polymorphic behaviour.
- Professional Objective: Extensible component and API design.
- Training Progression: L1 → L2.
- Engineering Project: Extensible University Management and Service Framework.

**Stage IV README: Architecture and Roadmap Defined.** 📘

**Next Module:** Module 19 — Inheritance and Class Hierarchies. 🚀
