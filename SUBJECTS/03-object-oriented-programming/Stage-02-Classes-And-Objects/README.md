# Stage II — Classes and Objects

> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering**  
> **Stage:** II of VIII  
> **Modules:** 07–12  
> **Training Level:** L1 Guided Developer Training → L2 Independent Feature Development  
> **Stage Focus:** Class Design, Object Construction, Encapsulation, Initialisation and Object-Oriented Data Modelling.

---

# 1. Stage Overview

## 1.1 Introduction

Welcome to Stage II of Object-Oriented Programming and Multi-Language Software Engineering. 🚀

In Stage I, we explored programming paradigms, objects, identity, state, behaviour, object-oriented analysis and programming paradigm selection.

Now we move from understanding objects to learning how to construct and manage them in real software systems. 🏗️

Imagine developing a university management application.

You need to represent:

- Students.
- Faculty members.
- Courses.
- Departments.
- Classrooms.
- Academic records.

Each of these entities has information and responsibilities. A student has a name, registration number and academic information. A course has a code, title and credit value.

How do we represent these entities in software?

We use appropriate programming constructs, such as classes, structures, records, interfaces and other language-specific mechanisms.

A class can describe the structure and behaviour of objects, while an object represents a particular instance with its own identity and state.

However, different programming languages implement these concepts differently.

For example:

- C++ provides classes, structures, constructors and access specifiers.
- Java provides classes, constructors, interfaces and access modifiers.
- Python provides dynamically created objects, classes and special methods.
- JavaScript provides prototype-based objects and class syntax.
- Rust uses structures, implementations and traits rather than conventional classes.
- Go uses structures, methods and interfaces.

Therefore, this stage will not teach classes as a feature of only one programming language.

It will teach the underlying concepts and demonstrate how different languages solve similar engineering problems.

## 1.2 Core Learning Philosophy

Every module follows this learning cycle:

**Understand → Analyse → Design → Implement → Compare → Test → Review → Refactor → Deliver → Demonstrate Mastery.**

The goal is not simply to memorise class syntax.

The goal is to become capable of designing understandable, reusable, maintainable and testable software components.

---

# 2. Stage II Objectives

## 2.1 Technical Engineering Objectives

By completing Stage II, the learner should be able to:

1. Understand the relationship between classes and objects.
2. Define classes using different programming languages.
3. Understand attributes, methods and object responsibilities.
4. Apply encapsulation and access control.
5. Design constructors and initialise objects correctly.
6. Understand object creation mechanisms across languages.
7. Distinguish instance members from static or class-level members.
8. Design abstract data types.
9. Define and maintain object invariants.
10. Apply information hiding.
11. Understand language-specific object models.
12. Write modular and reusable software components.
13. Recognise differences between class-based, prototype-based and other object models.
14. Implement and test object-oriented components independently.

## 2.2 Professional Engineering Objectives

By completing this stage, the learner should also be able to:

1. Convert software requirements into class responsibilities.
2. Create clean and understandable interfaces.
3. Follow appropriate coding conventions.
4. Write useful technical documentation.
5. Organise classes into maintainable modules.
6. Design components with clear responsibilities.
7. Use Git and GitHub during development.
8. Write tests for class behaviour.
9. Identify poor encapsulation and design problems.
10. Participate in code reviews.
11. Refactor classes without unnecessarily breaking existing behaviour.
12. Deliver independently developed software features.

---

# 3. Stage II Module Structure

Stage II contains six modules.

| Module | Module Title | Primary Technical Focus | Professional Focus |
|---|---|---|---|
| 07 | Classes and Objects Across Programming Languages | Class and object construction | Component development |
| 08 | Attributes, Methods, Access Control and Encapsulation | Data protection and behaviour | Clean interfaces and coding standards |
| 09 | Constructors, Initialisation and Object Creation | Object construction and initialisation | Reliable component creation |
| 10 | Destructors, Finalisation and Object Lifetime | Object lifecycle | Resource-aware development |
| 11 | Static Members, Class Members and Instance Members | Shared and individual state | Responsibility and state management |
| 12 | Abstract Data Types, Invariants and Information Hiding | Data abstraction and correctness | Contract-based component design |

---

# 4. Detailed Module Roadmap

## Module 07 — Classes and Objects Across Programming Languages

**Primary Focus:** Understanding how programming languages define and represent classes and objects.

### Technical Engineering

Topics include:

- Meaning and purpose of classes.
- Meaning and purpose of objects.
- Class definitions and object instantiation.
- Class versus object.
- Object creation and references.
- Attributes and methods.
- Object identity and object state.
- Class-based object models.
- Prototype-based object models.
- Structures and implementation blocks.
- Object creation in statically and dynamically typed languages.
- Differences between reference types and value types.
- Language-specific object behaviour.

### Language Implementations

The module will compare:

| Language | Relevant Concepts |
|---|---|
| C++ | Classes, structures, objects and instances |
| Java | Classes, objects and references |
| Python | Classes, instances and dynamic attributes |
| C# | Classes, objects and reference types |
| JavaScript | Objects, prototypes and class syntax |
| TypeScript | Classes, interfaces and structural typing |
| Kotlin | Classes, objects and data classes |
| Swift | Classes, structures and reference/value semantics |
| Go | Structures, methods and interfaces |
| Rust | Structures, implementations and traits |

### Professional Engineering

- Creating a reusable software component.
- Writing a class specification.
- Defining class responsibilities.
- Documenting public interfaces.
- Creating a basic class-oriented GitHub repository.
- Reviewing class structure and naming conventions.

### Expected Outcome

The learner can define and use objects in multiple programming languages while understanding that their internal object models are not necessarily identical.

---

## Module 08 — Attributes, Methods, Access Control and Encapsulation

**Primary Focus:** Protecting object state and controlling how software components are accessed.

### Technical Engineering

Topics include:

- Attributes and properties.
- Instance attributes.
- Class attributes.
- Methods and method invocation.
- Instance methods.
- Static methods.
- Class methods.
- Public, private and protected access.
- Access modifiers.
- Getters and setters.
- Properties and computed attributes.
- Encapsulation.
- Data hiding.
- Information protection.
- Interface design.
- Controlled state modification.
- Validation inside objects.
- Encapsulation across different languages.

### Important Concepts

**Encapsulation** means organising related state and behaviour together while controlling how the internal state can be accessed or modified.

The module will distinguish between:

- Encapsulation.
- Data hiding.
- Access control.
- Abstraction.
- Information hiding.

These concepts are related, but they are not interchangeable.

### Professional Engineering

- Designing public and internal interfaces.
- Preventing invalid state changes.
- Implementing validation.
- Reviewing access-control decisions.
- Documenting class contracts.
- Writing tests for public behaviour.

### Expected Outcome

The learner can design classes that protect their internal state and expose only the operations required by other components.

---

## Module 09 — Constructors, Initialisation and Object Creation

**Primary Focus:** Understanding how objects are created and brought into valid initial states.

### Technical Engineering

Topics include:

- Object creation.
- Object initialisation.
- Constructors.
- Default constructors.
- Parameterised constructors.
- Constructor overloading.
- Copy construction.
- Move construction.
- Delegating constructors.
- Constructor chaining.
- Initialiser lists.
- Factory-based object creation.
- Default field initialisation.
- Static initialisation.
- Object construction order.
- Initialisation differences between languages.
- Invalid and incomplete object states.

### Language-Specific Concepts

- C++ constructors and initialiser lists.
- Java constructors and constructor chaining.
- Python `__init__()` and `__new__()`.
- C# constructors and object initialisers.
- JavaScript constructor functions and class constructors.
- Kotlin primary and secondary constructors.
- Swift initialisers.
- Rust structure initialisation.
- Go composite literals and constructor functions.

### Professional Engineering

- Defining valid object creation requirements.
- Designing constructor parameters.
- Validating input during initialisation.
- Avoiding unnecessary constructor complexity.
- Implementing factory functions when appropriate.
- Testing initialisation behaviour.
- Documenting creation requirements.

### Expected Outcome

The learner can design reliable object-creation mechanisms and ensure that newly created objects begin in valid states.

---

## Module 10 — Destructors, Finalisation and Object Lifetime

**Primary Focus:** Understanding how objects live, use resources and eventually become eligible for destruction or reclamation.

### Technical Engineering

Topics include:

- Object lifetime.
- Object creation and destruction.
- Storage duration.
- Scope and lifetime.
- Automatic and dynamic storage.
- Destructors.
- Resource release.
- Deterministic destruction.
- Garbage collection.
- Reference counting.
- Finalisation.
- Resource acquisition and release.
- RAII.
- Context managers.
- Memory ownership.
- Object lifecycle differences across languages.

### Language-Specific Concepts

| Language | Important Concepts |
|---|---|
| C++ | Destructors, RAII and storage duration |
| Java | Garbage collection and deprecated finalisation mechanisms |
| Python | Reference counting in CPython, cyclic GC and context managers |
| C# | Garbage collection, `IDisposable` and `using` |
| JavaScript | Garbage collection and resource-management APIs |
| Kotlin | JVM garbage collection and resource management |
| Swift | ARC and `deinit` |
| Go | Garbage collection and explicit resource closing |
| Rust | Ownership, scope-based destruction and `Drop` |

### Professional Engineering

- Identifying resource ownership.
- Preventing resource leaks.
- Handling files, sockets and database connections.
- Understanding deterministic cleanup.
- Reviewing resource-management code.
- Testing cleanup behaviour.
- Documenting resource responsibilities.

### Expected Outcome

The learner understands that object lifetime and memory management depend on the programming language and its runtime model.

---

## Module 11 — Static Members, Class Members and Instance Members

**Primary Focus:** Understanding the difference between information belonging to an individual object and information shared at class or type level.

### Technical Engineering

Topics include:

- Instance members.
- Static members.
- Class-level state.
- Instance-level state.
- Static variables.
- Static methods.
- Class methods.
- Shared data.
- Object-specific data.
- Class-level operations.
- Constants.
- Static initialisation.
- Shared mutable state.
- Thread-safety considerations.
- Singleton-related considerations.
- Language-specific static behaviour.

### Language-Specific Concepts

- C++ static data members and static member functions.
- Java static fields and methods.
- Python class variables and class methods.
- C# static members.
- JavaScript static class members.
- TypeScript static members.
- Kotlin companion objects and object declarations.
- Swift type properties and type methods.
- Go package-level variables and functions.
- Rust associated functions and associated constants.

### Professional Engineering

- Identifying shared responsibilities.
- Avoiding unnecessary global state.
- Designing constants and configuration.
- Reviewing shared mutable data.
- Considering concurrency risks.
- Testing class-level behaviour.
- Documenting shared-state dependencies.

### Expected Outcome

The learner can distinguish between object-specific state and shared class/type-level state and choose the appropriate model.

---

## Module 12 — Abstract Data Types, Invariants and Information Hiding

**Primary Focus:** Designing software components around clearly defined operations, valid states and protected implementation details.

### Technical Engineering

Topics include:

- Abstract Data Types (ADTs).
- Data abstraction.
- Interface and implementation separation.
- Public operations.
- Internal representation.
- Data encapsulation.
- Information hiding.
- Object invariants.
- Preconditions.
- Postconditions.
- Class contracts.
- Representation invariants.
- Valid and invalid object states.
- Defensive programming.
- Interface-based design.
- ADT implementation in multiple languages.

### Example ADTs

The learner will study:

- Stack.
- Queue.
- List.
- Set.
- Map.
- Bank account.
- Student record.
- Inventory item.
- File manager.
- Connection manager.

For example, a Stack ADT exposes operations such as:

```text
push(value)
pop()
peek()
isEmpty()
size()
```

The user of the Stack should not need to know whether the implementation uses an array, linked list or another internal representation.

That separation between the public operations and internal implementation is a central idea of abstraction and information hiding.

### Professional Engineering

- Writing interface specifications.
- Defining preconditions and postconditions.
- Establishing class invariants.
- Testing boundary conditions.
- Designing implementation-independent APIs.
- Documenting internal and public behaviour.
- Reviewing contracts and responsibilities.

### Expected Outcome

The learner can design software components around clear interfaces, controlled implementation details and enforceable correctness conditions.

---

# 5. Stage II Engineering Project

## Project ID: STAGE-II-P01

## Project Name: University Management Core System

### 5.1 Project Introduction

Throughout Stage II, the learner will develop the core object-oriented components of a University Management System.

This project extends the University Management Domain Model introduced in Stage I.

The purpose is to convert domain entities and responsibilities into working software components.

The project will progressively introduce classes, encapsulation, object creation, lifecycle management, class-level state and abstract data types.

### 5.2 Project Requirements

The system should support the following entities:

1. Student.
2. Faculty.
3. Department.
4. Course.
5. Classroom.
6. Enrolment.
7. AcademicRecord.

### 5.3 Functional Requirements

The system should support:

- Creating student records.
- Creating faculty records.
- Managing departments.
- Defining courses.
- Associating faculty with departments.
- Enrolling students in courses.
- Maintaining academic information.
- Validating student information.
- Preventing invalid object states.
- Retrieving and updating permitted information.
- Maintaining consistent object relationships.

### 5.4 Technical Requirements

The implementation should demonstrate:

- Appropriate class and object definitions.
- Meaningful attributes and methods.
- Encapsulation and access control.
- Reliable initialisation.
- Appropriate object lifecycle management.
- Correct static and instance member usage.
- Abstract data types where appropriate.
- Clear public interfaces.
- Separation of responsibilities.
- Automated tests.

### 5.5 Multi-Language Implementation Strategy

The project should not be implemented in every language simultaneously.

Instead, the learner will:

1. Develop a primary implementation in C++.
2. Reimplement selected components in Java.
3. Implement selected components in Python.
4. Compare corresponding implementations.
5. Explore selected concepts in TypeScript, Kotlin, C#, Go and Rust.
6. Document important language-specific differences.

The purpose is to understand programming models, not to duplicate unnecessary code.

### 5.6 Expected Deliverables

The project should eventually contain:

| Deliverable | Purpose |
|---|---|
| `PROJECT_REQUIREMENTS.md` | Functional and non-functional requirements |
| `SYSTEM_DESIGN.md` | Overall system design |
| `CLASS_SPECIFICATIONS.md` | Class responsibilities and interfaces |
| `CLASS_DIAGRAM.md` | UML class diagram |
| `IMPLEMENTATION.md` | Implementation decisions |
| `TEST_PLAN.md` | Testing strategy |
| `LANGUAGE_COMPARISON.md` | Cross-language implementation analysis |
| `DESIGN_DECISIONS.md` | Important engineering decisions |
| `PROJECT_REVIEW.md` | Final technical and professional review |

These are expected project artefacts; they must be produced during the project rather than assumed to exist automatically.

---

# 6. Internship-Style Training Framework

Stage II moves from understanding programming concepts towards developing complete software components independently.

## 6.1 Training Levels

### L1 — Guided Developer Training

The learner:

- Follows structured technical instructions.
- Implements basic classes.
- Understands existing code.
- Completes guided programming exercises.
- Writes basic tests.
- Documents implementation decisions.

### L2 — Independent Feature Development

The learner:

- Receives a defined software requirement.
- Analyses the requirement.
- Designs the required class structure.
- Implements the feature independently.
- Tests expected behaviour.
- Identifies and fixes defects.
- Submits the completed implementation for review.

### 6.2 Simulated Engineering Task

**Task ID:** `STAGE-II-TASK-01`

**Task:** Develop a Student Management Component.

Requirements:

1. Create a Student class.
2. Define appropriate student attributes.
3. Implement object initialisation.
4. Protect internal student information.
5. Provide controlled operations for updating information.
6. Validate input.
7. Implement object creation in at least two programming languages.
8. Write tests.
9. Document design decisions.

**Expected professional output:**

- Working implementation.
- Test cases.
- Technical documentation.
- Git commit history.
- Implementation comparison.
- Final task review.

---

# 7. Integrated Technical and Professional Learning Tracks

Stage II continues the two-track learning architecture.

Both tracks are integrated into every module.

## Track A — Technical Engineering

Focus areas:

- Class and object construction.
- Object representation.
- Encapsulation.
- Access control.
- Constructors and initialisation.
- Object lifetime.
- Memory and resource management.
- Static and instance members.
- Abstract data types.
- Invariants and contracts.
- Language-specific implementation.
- Testing and debugging.

## Track B — Professional Engineering

Focus areas:

- Requirements analysis.
- Component design.
- API specification.
- Naming and coding standards.
- Technical documentation.
- Git and GitHub workflows.
- Feature development.
- Unit testing.
- Code review.
- Refactoring.
- Defect resolution.
- Engineering task delivery.

The learner should never treat technical correctness and professional quality as unrelated goals.

A component must work correctly, but it must also be understandable, maintainable and testable.

---

# 8. Development Workflow

Every practical module will follow a professional software development workflow.

```text
                 SOFTWARE REQUIREMENT
                         |
                         v
                  REQUIREMENT ANALYSIS
                         |
                         v
                    CLASS DESIGN
                         |
                         v
                 INTERFACE DEFINITION
                         |
                         v
                    IMPLEMENTATION
                         |
                         v
                   UNIT TESTING
                         |
                         v
                DEBUGGING AND REVIEW
                         |
                         v
                     REFACTORING
                         |
                         v
                 DOCUMENTATION
                         |
                         v
                  FEATURE DELIVERY
```

### Required Engineering Practices

- Use meaningful class and method names.
- Keep responsibilities clear.
- Avoid unnecessary public access.
- Validate important inputs.
- Avoid exposing internal implementation details.
- Write tests for important behaviour.
- Document non-obvious decisions.
- Use Git for version control.
- Keep commits understandable.
- Review code before considering a task complete.

---

# 9. Tools and Development Environment

The stage will use tools appropriate to the language and implementation.

| Category | Tools |
|---|---|
| C++ Development | GCC, Clang, MSVC |
| Java Development | OpenJDK, IntelliJ IDEA |
| Python Development | CPython, VS Code |
| C# Development | .NET SDK, Visual Studio |
| JavaScript/TypeScript | Node.js, TypeScript, VS Code |
| Kotlin Development | Kotlin Compiler, IntelliJ IDEA |
| Swift Development | Swift Toolchain |
| Go Development | Go Toolchain |
| Rust Development | Rust Toolchain, Cargo |
| Version Control | Git and GitHub |
| Build Systems | CMake, Make, Maven, Gradle, MSBuild |
| Testing | GoogleTest, JUnit, pytest, NUnit, Vitest |
| Debugging | GDB, LLDB, language-specific debuggers |
| Documentation | Markdown, Doxygen, Javadoc |
| Collaboration | GitHub Issues, Pull Requests and Projects |

The learner should understand why a tool is being used instead of installing every available tool without a practical requirement.

---

# 10. Testing and Quality Assurance

Testing will be introduced alongside implementation rather than postponed until the end.

### Technical Quality Checks

- Does the class behave according to its specification?
- Are objects initialised correctly?
- Can invalid states be prevented?
- Are access restrictions appropriate?
- Are shared members behaving correctly?
- Are resources managed appropriately?
- Are edge cases handled?
- Are public interfaces consistent?

### Testing Categories

| Test Type | Purpose |
|---|---|
| Unit Testing | Verify individual class behaviour |
| Boundary Testing | Test minimum, maximum and invalid values |
| State Testing | Verify valid state transitions |
| Interface Testing | Verify public operations |
| Regression Testing | Ensure previous behaviour remains correct |
| Cross-Language Testing | Compare equivalent implementations |

Testing frameworks will be selected according to the language and project.

---

# 11. Stage II Assessment Framework

Assessment will measure both technical understanding and professional engineering capability.

## 11.1 Technical Assessment

| Assessment | Description |
|---|---|
| T1 | Class and object fundamentals |
| T2 | Attributes, methods and encapsulation |
| T3 | Constructors and object initialisation |
| T4 | Object lifecycle and resource management |
| T5 | Static and instance members |
| T6 | ADTs, invariants and information hiding |

## 11.2 Professional Assessment

| Assessment | Description |
|---|---|
| P1 | Requirement-to-class translation |
| P2 | Interface and component design |
| P3 | Coding standards and documentation |
| P4 | Git and GitHub workflow |
| P5 | Testing and debugging |
| P6 | Code review and feature delivery |

## 11.3 Suggested Assessment Weightage

| Assessment Area | Weight |
|---|---:|
| Conceptual Understanding | 15% |
| Multi-Language Implementation | 20% |
| Class and Interface Design | 15% |
| Practical Programming | 15% |
| Testing and Debugging | 10% |
| Documentation | 5% |
| Professional Workflow | 10% |
| Engineering Project | 10% |
| **Total** | **100%** |

---

# 12. Stage II Mastery Tracker

The learner should track understanding, implementation and professional capability independently.

| Module | Conceptual Mastery | Implementation | Professional Practice | Status |
|---|---|---|---|---|
| 07 — Classes and Objects | Pending | Pending | Pending | Not Started |
| 08 — Encapsulation | Pending | Pending | Pending | Not Started |
| 09 — Constructors | Pending | Pending | Pending | Not Started |
| 10 — Object Lifetime | Pending | Pending | Pending | Not Started |
| 11 — Static Members | Pending | Pending | Pending | Not Started |
| 12 — ADTs and Invariants | Pending | Pending | Pending | Not Started |

### Mastery Levels

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

Reading a module does not automatically mean the learner has mastered it.

Mastery requires implementation, problem-solving, testing and demonstrable understanding.

---

# 13. Stage II Completion Criteria

Stage II will be considered complete when the learner can demonstrate the following capabilities:

### Technical Completion

- [ ] Explain classes and objects accurately.
- [ ] Implement classes in multiple programming languages.
- [ ] Distinguish object identity from object equality.
- [ ] Design appropriate attributes and methods.
- [ ] Apply encapsulation and access control.
- [ ] Implement constructors and initialisation.
- [ ] Explain object lifetime across different language models.
- [ ] Manage resources appropriately.
- [ ] Distinguish static and instance members.
- [ ] Design and implement basic ADTs.
- [ ] Define and enforce object invariants.
- [ ] Write automated tests.

### Professional Completion

- [ ] Analyse a software requirement.
- [ ] Translate requirements into class responsibilities.
- [ ] Design public interfaces.
- [ ] Follow coding standards.
- [ ] Document implementation decisions.
- [ ] Use Git and GitHub effectively.
- [ ] Debug and review code.
- [ ] Complete an independent development task.
- [ ] Deliver the Stage II engineering project.
- [ ] Explain design and implementation decisions.

---

# 14. Connection to Future Stages

Stage II establishes the foundation for the remaining programme.

| Future Stage | Connection to Stage II |
|---|---|
| Stage III — Lifecycle and Memory | Deepens ownership, copying, memory and resource management |
| Stage IV — Inheritance and Polymorphism | Builds on classes, interfaces and object behaviour |
| Stage V — Multi-Language Engineering | Extends cross-language object-model understanding |
| Stage VI — Design and Architecture | Uses classes and relationships in software architecture |
| Stage VII — Professional Design | Applies SOLID principles, design patterns and refactoring |
| Stage VIII — Production Engineering | Integrates object-oriented components into production software |

Stage II is therefore not an isolated programming exercise.

It establishes the practical foundation required to design and develop larger software systems.

---

# 15. Final Mental Model

Think of a software system as a university.

- A **class** is a blueprint describing a kind of entity.
- An **object** is an individual instance.
- An **attribute** stores information.
- A **method** defines an operation.
- **Encapsulation** controls access to internal state.
- A **constructor** establishes an object's initial state.
- An **object lifecycle** describes how the object exists and how its resources are managed.
- A **static member** belongs to the class or type-level model rather than an individual instance.
- An **ADT** defines what operations are available without requiring users to know the internal implementation.
- An **invariant** describes a condition that must remain true for a valid object.

These concepts are the building blocks of object-oriented software engineering.

The real objective is to understand how these building blocks work together to create reliable software.

---

# 16. Stage II Status

| Attribute | Status |
|---|---|
| Stage Architecture | Defined |
| Module Structure | Defined |
| Technical Track | Integrated |
| Professional Track | Integrated |
| Language Ecosystem | Integrated |
| Engineering Project | Defined |
| Internship Simulation | Defined |
| Assessment Framework | Defined |
| Mastery Framework | Defined |
| Detailed Module Implementation | To Be Completed |

**Next Module:** Module 07 — Classes and Objects Across Programming Languages.

**Stage II Mission:** Move from understanding objects to engineering reliable object-oriented software components.
