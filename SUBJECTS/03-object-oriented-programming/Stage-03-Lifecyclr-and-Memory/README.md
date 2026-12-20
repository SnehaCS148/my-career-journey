# Stage III — Lifecycle and Memory 🧠

> **Stage III of Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering**

**Stage:** III of VIII  
**Modules:** 13–18  
**Technical Focus:** Object memory, storage duration, copying, ownership, resource management and memory safety.  
**Professional Focus:** Debugging, resource safety, lifecycle analysis and reliable software engineering.  
**Training Level:** L1 Guided Developer Training → L2 Independent Feature Development.

---

# 1. Stage Introduction 🚀

Welcome to Stage III! 🎯

In Stage I, we learned how to think about programming paradigms and model real-world problems. 🧩

In Stage II, we learned how classes and objects work, how objects are created, how their members are managed, and how to protect their internal state. 🏗️

Now comes a much deeper question:

**What actually happens to an object after it is created?** 🤔

Consider this simple C++ example:

```cpp
#include <iostream>
#include <string>

class Student {
public:
    std::string name;

    Student(const std::string& studentName)
        : name(studentName) {
        std::cout << "Student created\n";
    }

    ~Student() {
        std::cout << "Student destroyed\n";
    }
};

int main() {
    Student student("Aman");

    return 0;
}
```

We can see an object being created and later destroyed. 💡

But several important questions remain:

- Where does the object exist in memory? 🧠
- How much memory does it occupy? 📦
- What happens when we copy it? 📋
- Does copying duplicate the object's internal resources? 🔍
- What happens when two objects refer to the same resource? 🔗
- Who is responsible for releasing allocated memory? 🧹
- How do languages such as Java, Python, C++, Go and Rust manage object lifetime differently? 🌍

These questions form the foundation of Stage III.

## The Central Learning Philosophy

We will not simply memorise terms such as stack, heap, destructor, garbage collection or smart pointer. 📚

We will understand their underlying mechanisms, compare language implementations, write programs, observe runtime behaviour and investigate common engineering failures. 🔬

Our learning cycle:

**Understand → Visualise → Analyse → Implement → Debug → Test → Compare → Demonstrate Mastery.**

---

# 2. Stage Objectives 🎯

## Technical Engineering Objectives

By completing Stage III, you should be able to:

1. Explain object memory layout and storage duration.
2. Understand automatic, static and dynamic storage duration.
3. Distinguish stack and heap allocation without assuming that every language implements them identically.
4. Understand object copying, assignment and cloning.
5. Differentiate shallow copying from deep copying.
6. Understand ownership, borrowing and references.
7. Explain RAII and deterministic resource management.
8. Compare manual memory management with garbage collection.
9. Understand move semantics and their purpose.
10. Use smart pointers appropriately in modern C++.
11. Identify common memory and resource-management errors.
12. Understand memory-safety mechanisms across programming languages.

## Professional Engineering Objectives

By completing this stage, you should also be able to:

1. Analyse object and resource lifecycles in unfamiliar codebases.
2. Identify memory leaks and resource leaks.
3. Investigate dangling references and invalid object access.
4. Review code for ownership and lifetime problems.
5. Write lifecycle-focused automated tests.
6. Document ownership and resource-management decisions.
7. Use debugging and static-analysis tools.
8. Produce reliable components with clearly defined resource responsibilities.

---

# 3. Stage III Module Architecture 📚

Stage III contains six modules, progressing from fundamental memory concepts to advanced memory-safety mechanisms.

| Module | Module Name | Primary Focus |
|---|---|---|
| 13 | Object Memory Layout and Storage Duration | Where objects live and how long they exist |
| 14 | Copying, Assignment and Object Cloning | How objects are duplicated |
| 15 | Shallow Copy, Deep Copy and Ownership | Resource sharing and ownership |
| 16 | Resource Management, RAII and Garbage Collection | Managing resources safely |
| 17 | Move Semantics, References and Object Ownership Models | Transferring resources and understanding ownership |
| 18 | Smart Pointers, Memory Safety and Lifetime Management | Modern memory-management techniques |

## Module 13 — Object Memory Layout and Storage Duration 🧠

**Central question:** Where does an object live, and how long does it remain alive?

Topics:

- Understanding computer memory.
- Memory addresses and object representation.
- Variables and objects in memory.
- Stack and heap concepts.
- Automatic storage duration.
- Static storage duration.
- Dynamic storage duration.
- Global and local objects.
- Object lifetime versus storage duration.
- Memory alignment and padding.
- Object size and `sizeof`.
- Basic memory inspection.
- Language comparisons across C++, Java, Python, C#, JavaScript, Go and Rust.

**Practical outcome:** Build programs that demonstrate object creation, memory addresses, storage duration and object lifetime.

## Module 14 — Copying, Assignment and Object Cloning 📋

**Central question:** What actually happens when one object is copied into another?

Topics:

- Object copying fundamentals.
- Copy construction.
- Copy assignment.
- Move-related copying considerations.
- Default copy behaviour.
- User-defined copy operations.
- Copy semantics in C++.
- Object references in Java and Python.
- Cloning in Java.
- Copying and object creation in C#.
- JavaScript object copying.
- Copy protocols in Python.
- Copying structures and values in Rust.
- Copy behaviour across languages.
- Copy correctness and testing.

**Practical outcome:** Implement and compare object-copying behaviour in multiple languages.

## Module 15 — Shallow Copy, Deep Copy and Ownership 🔗

**Central question:** When an object is copied, are its internal resources copied too?

Topics:

- Reference-based copying.
- Shallow copying.
- Deep copying.
- Nested objects and shared references.
- Pointer-based resources.
- Aliasing.
- Shared mutable state.
- Ownership fundamentals.
- Unique and shared ownership.
- Copying versus cloning.
- Ownership models across C++, Java, Python, C#, JavaScript, Go and Rust.
- Resource duplication and ownership transfer.
- Common copying-related bugs.

**Practical outcome:** Implement shallow and deep copies and demonstrate how shared references affect object state.

## Module 16 — Resource Management, RAII and Garbage Collection 🧹

**Central question:** Who is responsible for releasing resources when they are no longer needed?

Topics:

- Memory versus resources.
- Resource acquisition and release.
- Memory leaks.
- File-handle leaks.
- Database connection management.
- RAII — Resource Acquisition Is Initialization.
- Constructors and destructors in resource management.
- Deterministic cleanup.
- Garbage collection fundamentals.
- Reference counting.
- Tracing garbage collectors.
- Cyclic references.
- Finalisation limitations.
- Context managers in Python.
- `try-with-resources` in Java.
- `using` and `IDisposable` in C#.
- Resource management in Go.
- Ownership-based cleanup in Rust.
- Exception safety and resource safety.

**Practical outcome:** Develop resource-safe programs that manage files and other resources using language-appropriate techniques.

## Module 17 — Move Semantics, References and Object Ownership Models 🚀

**Central question:** Can we transfer ownership of a resource instead of unnecessarily copying it?

Topics:

- Lvalues and rvalues.
- Lvalue references and rvalue references.
- Move semantics in C++.
- `std::move`.
- Move constructors.
- Move assignment.
- Copy versus move operations.
- Reference semantics across languages.
- Borrowing in Rust.
- Shared and exclusive references.
- Ownership transfer.
- Lifetime relationships.
- Ownership models in C++, Rust, Java, Python and Go.
- Performance implications.
- Common ownership mistakes.

**Practical outcome:** Implement and analyse resource transfers while comparing ownership models across languages.

## Module 18 — Smart Pointers, Memory Safety and Lifetime Management 🛡️

**Central question:** How can we manage memory safely without manually controlling every allocation and release operation?

Topics:

- Problems with raw pointers.
- Memory safety fundamentals.
- Dangling pointers and references.
- Use-after-free.
- Double-free errors.
- Memory leaks.
- Smart pointer fundamentals.
- `std::unique_ptr`.
- `std::shared_ptr`.
- `std::weak_ptr`.
- Reference counting.
- Circular ownership problems.
- RAII and smart pointers.
- Borrow checker fundamentals.
- Rust ownership and lifetime annotations.
- Garbage-collected memory models.
- Memory sanitisation and debugging.
- AddressSanitizer and relevant debugging tools.
- Memory-safety comparisons across languages.

**Practical outcome:** Build resource-safe C++ components using smart pointers and compare them with ownership and memory-safety mechanisms in other languages.

---

# 4. Integrated Learning Tracks ⚙️

Both learning tracks remain integrated inside every module README.

## Track A — Technical Engineering

You will study:

- Object memory representation.
- Storage duration.
- Object lifetime.
- Copy and assignment semantics.
- Pointer and reference behaviour.
- Ownership models.
- Resource management.
- RAII.
- Garbage collection.
- Move semantics.
- Smart pointers.
- Memory safety.
- Runtime behaviour.
- Performance and optimisation.

## Track B — Professional Engineering

You will practise:

- Lifecycle analysis.
- Resource ownership documentation.
- Memory debugging.
- Code review.
- Static analysis.
- Automated testing.
- Exception-safe programming.
- Technical documentation.
- Git and GitHub workflows.
- Engineering decision records.
- Defect investigation.
- Professional code maintenance.

**Important:** Every technical implementation must be accompanied by suitable testing, documentation and engineering review. 🧪

---

# 5. Multi-Language Engineering Scope 🌍

Memory and object lifetime are not implemented identically in every language.

We will compare the following ecosystems:

| Language | Important Memory and Lifecycle Concepts |
|---|---|
| C++ | Storage duration, pointers, references, RAII, move semantics and smart pointers |
| C | Manual allocation, pointers, `malloc`, `free` and object representation |
| Java | References, JVM heap, garbage collection and object reachability |
| Python | Object references, reference counting in CPython and cyclic garbage collection |
| C# | Managed memory, garbage collection, `IDisposable` and `using` |
| JavaScript | Object references, garbage collection and reachability |
| TypeScript | JavaScript runtime memory model and static type checking |
| Kotlin | JVM memory model, references and garbage collection |
| Swift | Value/reference semantics, ARC and ownership considerations |
| Go | Garbage collection, pointers and escape analysis |
| Rust | Ownership, borrowing, lifetimes and deterministic destruction |

### Important Engineering Principle

We will not force every language into the C++ memory model. 🚫

For example:

- Rust uses ownership and borrowing as core language mechanisms.
- Java and Go use garbage collection.
- Swift uses Automatic Reference Counting (ARC).
- C++ provides several memory-management approaches, including RAII and smart pointers.
- Python's memory behaviour depends on its implementation; CPython uses reference counting alongside cyclic garbage collection.

The objective is to understand the actual model used by each language.

---

# 6. Stage III Visual Learning Model 🎨

We will use visualisations to understand memory and object behaviour.

## 6.1 Object Lifecycle

```text
          OBJECT CREATION
                 |
                 v
        INITIALISATION
                 |
                 v
          OBJECT EXISTS
                 |
          +------+------+
          |             |
          v             v
       COPYING       MODIFYING
          |             |
          v             v
      NEW OBJECT     NEW STATE
          |             |
          +------+------+
                 |
                 v
          RESOURCE RELEASE
                 |
                 v
          OBJECT LIFETIME ENDS
```

## 6.2 Conceptual Memory Model

```text
          PROCESS MEMORY
       +--------------------+
       |                    |
       |  CODE / TEXT       |
       |                    |
       +--------------------+
       |                    |
       |  STATIC DATA       |
       |                    |
       +--------------------+
       |                    |
       |  HEAP              |
       |  Dynamic storage   |
       |                    |
       +--------------------+
       |                    |
       |  STACK             |
       |  Call frames       |
       |                    |
       +--------------------+
```

This is a conceptual model for learning, not a universal physical memory layout for every language or runtime. 🧠

## 6.3 Ownership Visualisation

```text
          OWNER
            |
            v
       RESOURCE
            |
            v
     USE BY PROGRAM
            |
            v
    OWNER RELEASES IT
            |
            v
       RESOURCE ENDS
```

We will later compare this with shared ownership, borrowing and garbage-collected references.

---

# 7. Stage III Engineering Project 🏗️

## Project ID: STAGE-III-P01

## Project Title: Resource-Safe University Management Core

This project extends the University Management Core System from Stage II.

In Stage II, we concentrated on classes, object creation, encapsulation and ADTs.

Now we will examine how those objects manage memory and resources throughout their lifecycles.

### Project Objectives

Develop a university management component that demonstrates:

1. Object creation and destruction.
2. Appropriate storage duration.
3. Copying and assignment behaviour.
4. Shallow and deep copying.
5. Ownership and resource sharing.
6. Resource acquisition and release.
7. Exception-safe resource management.
8. Move semantics where appropriate.
9. Smart pointer usage.
10. Lifecycle-focused automated tests.

### Required Components

| Component | Responsibility |
|---|---|
| Student | Student information and object lifecycle |
| Faculty | Faculty information and lifecycle |
| Course | Course information and relationships |
| Department | Department-level ownership and organisation |
| Enrolment | Student-course relationship |
| StudentRegistry | Student collection and ownership |
| ResourceManager | Safe management of external resources |
| AuditLogger | Lifecycle and operation logging |

The final design must justify the ownership model of each component rather than assuming that every relationship requires the same pointer or reference type. 🔍

### Expected Deliverables

The following files should be produced during the project:

```text
PROJECT_REQUIREMENTS.md
MEMORY_MODEL.md
OBJECT_LIFECYCLE_DESIGN.md
OWNERSHIP_MODEL.md
COPY_SEMANTICS.md
RESOURCE_MANAGEMENT_DESIGN.md
MEMORY_SAFETY_ANALYSIS.md
CLASS_DIAGRAM.md
TEST_PLAN.md
DEBUGGING_REPORT.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

These are project deliverables to create and maintain in the repository.

---

# 8. Practical Engineering Laboratories 🔬

The following laboratories will progressively develop practical skills.

| Lab ID | Laboratory | Main Learning Outcome |
|---|---|---|
| LAB-13-01 | Object Memory Inspector | Inspect object sizes and addresses |
| LAB-13-02 | Storage Duration Explorer | Compare object lifetimes |
| LAB-14-01 | Copy Constructor Laboratory | Understand object copying |
| LAB-14-02 | Assignment and Cloning Lab | Compare copying mechanisms |
| LAB-15-01 | Shallow vs Deep Copy Lab | Observe reference sharing |
| LAB-15-02 | Ownership Experiment | Understand resource ownership |
| LAB-16-01 | Resource Leak Investigation | Identify resource leaks |
| LAB-16-02 | RAII Implementation Lab | Implement automatic resource cleanup |
| LAB-17-01 | Move Semantics Laboratory | Understand ownership transfer |
| LAB-17-02 | Borrowing and References Lab | Explore Rust and C++ reference models |
| LAB-18-01 | Smart Pointer Laboratory | Implement safe C++ ownership |
| LAB-18-02 | Memory Safety Investigation | Detect and analyse memory errors |

Each laboratory should include source code, expected behaviour, test cases, observations and a short technical report. 📝

---

# 9. Professional Development Workflow 💼

Stage III introduces lifecycle-focused engineering responsibilities.

Every practical assignment should follow this workflow:

```text
        RECEIVE TASK
             |
             v
      UNDERSTAND REQUIREMENTS
             |
             v
       ANALYSE LIFECYCLE
             |
             v
      IDENTIFY OWNERSHIP
             |
             v
       DESIGN SOLUTION
             |
             v
       IMPLEMENT FEATURE
             |
             v
       WRITE TESTS
             |
             v
      DEBUG AND VALIDATE
             |
             v
       REVIEW CODE
             |
             v
      DOCUMENT DECISIONS
             |
             v
       SUBMIT PULL REQUEST
```

## Required Professional Practices

- Use meaningful Git branches.
- Write descriptive commits.
- Document ownership decisions.
- Include tests for lifecycle behaviour.
- Avoid unexplained raw ownership.
- Investigate resource leaks.
- Review exception safety.
- Use sanitizers and debugging tools where appropriate.
- Explain the reasoning behind implementation choices.
- Record discovered defects and their resolutions.

---

# 10. Tooling and Engineering Environment 🛠️

| Category | Tools |
|---|---|
| C/C++ Compiler | GCC, Clang, MSVC |
| C/C++ Build | CMake, Make |
| Debugging | GDB, LLDB, Visual Studio Debugger |
| Memory Analysis | AddressSanitizer, LeakSanitizer, Valgrind |
| Java | OpenJDK, IntelliJ IDEA |
| Python | CPython, pytest, pdb |
| C# | .NET SDK, Visual Studio |
| JavaScript/TypeScript | Node.js, VS Code |
| Rust | Rust toolchain, Cargo, Miri |
| Go | Go toolchain, Go test |
| Version Control | Git, GitHub |
| CI/CD | GitHub Actions |
| Documentation | Markdown, Doxygen |

Tool selection should depend on the language, platform and project requirements. ⚙️

---

# 11. Quality, Reliability and Security 🔐

Memory management is also a security concern.

Incorrect lifecycle management can produce vulnerabilities and unstable software.

We will study and investigate:

- Memory leaks.
- Use-after-free.
- Dangling pointers.
- Double-free errors.
- Buffer overflows.
- Invalid memory access.
- Uninitialised memory.
- Resource exhaustion.
- Unsafe shared mutable state.
- Race conditions.
- Incorrect ownership transfer.
- Circular references.

Every implementation should be evaluated against:

| Quality Attribute | Engineering Requirement |
|---|---|
| Correctness | Objects behave according to requirements |
| Memory Safety | No invalid memory access |
| Resource Safety | Resources are released correctly |
| Reliability | Failures are handled predictably |
| Maintainability | Ownership responsibilities are understandable |
| Performance | Unnecessary allocations and copies are avoided |
| Testability | Lifecycle behaviour can be verified |
| Security | Memory-related vulnerabilities are prevented |

---

# 12. Internship Simulation Framework 🧑‍💻

Stage III develops the transition from guided programming to independent feature development.

| Level | Training Responsibility | Expected Evidence |
|---|---|---|
| L1 | Understand and implement guided lifecycle examples | Completed laboratories |
| L2 | Independently develop resource-safe components | Working implementations and tests |
| L3 | Review ownership and memory behaviour in unfamiliar code | Code review and defect reports |
| L4 | Design and maintain a complete resource-safe subsystem | Integrated project and engineering documentation |

### Internship-Style Assignment

**Assignment ID:** `STAGE-III-A01`

**Title:** Resource-Safe Student Registry.

**Scenario:**

A university needs a student registry that can create, store, retrieve, update and remove student records while managing object lifetimes correctly.

**Your responsibilities:**

1. Design the object lifecycle.
2. Define ownership responsibilities.
3. Implement appropriate copy behaviour.
4. Avoid unnecessary resource duplication.
5. Implement safe resource management.
6. Add lifecycle-related tests.
7. Investigate potential memory errors.
8. Document design decisions.
9. Submit the implementation for review.

**Expected submission:**

- Source code.
- Automated tests.
- Memory and ownership analysis.
- Technical documentation.
- Debugging report.
- GitHub pull request.

---

# 13. Assessment Framework 📊

Assessment is divided into technical and professional competencies.

## Technical Assessments

| Assessment | Focus |
|---|---|
| T1 | Object memory and storage duration |
| T2 | Copying and assignment |
| T3 | Shallow copy, deep copy and ownership |
| T4 | RAII and garbage collection |
| T5 | Move semantics and references |
| T6 | Smart pointers and memory safety |

## Professional Assessments

| Assessment | Focus |
|---|---|
| P1 | Lifecycle analysis |
| P2 | Ownership documentation |
| P3 | Resource safety and testing |
| P4 | Debugging and code review |
| P5 | Engineering decision documentation |
| P6 | Project delivery and presentation |

## Suggested Assessment Weights

| Assessment Component | Weight |
|---|---:|
| Conceptual understanding | 15% |
| Multi-language comparison | 10% |
| Practical implementations | 20% |
| Memory and ownership analysis | 15% |
| Testing and debugging | 15% |
| Professional documentation | 10% |
| Internship assignment | 10% |
| Technical presentation | 5% |
| **Total** | **100%** |

---

# 14. Stage III Mastery Tracker 📈

Documentation completion and technical mastery are separate achievements.

Use the following levels to track actual learning progress:

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

### Module Progress

| Module | Documentation | Implementation | Assessment | Mastery |
|---|---|---|---|---|
| 13 | ⬜ | ⬜ | ⬜ | L0 |
| 14 | ⬜ | ⬜ | ⬜ | L0 |
| 15 | ⬜ | ⬜ | ⬜ | L0 |
| 16 | ⬜ | ⬜ | ⬜ | L0 |
| 17 | ⬜ | ⬜ | ⬜ | L0 |
| 18 | ⬜ | ⬜ | ⬜ | L0 |

Update this table as actual work is completed. 📝

---

# 15. Stage III Completion Criteria 🏆

Stage III is considered academically complete when you can:

- Explain object memory and storage duration.
- Analyse object lifetime.
- Distinguish copying from assignment.
- Demonstrate shallow and deep copying.
- Explain ownership and resource sharing.
- Implement RAII-based resource management.
- Compare garbage collection with deterministic cleanup.
- Explain move semantics.
- Use smart pointers appropriately.
- Identify common memory-safety errors.
- Analyse lifecycle behaviour in unfamiliar code.
- Complete the Resource-Safe University Management Core project.
- Produce professional technical documentation.
- Demonstrate your understanding through practical assessments.

**A completed README is not proof of mastery.** Mastery requires working implementations, debugging evidence, testing and the ability to explain your engineering decisions. 🎯

---

# 16. Recommended Learning Sequence 🗺️

Follow the modules in this order:

```text
MODULE 13
Object Memory Layout and Storage Duration
       |
       v
MODULE 14
Copying, Assignment and Object Cloning
       |
       v
MODULE 15
Shallow Copy, Deep Copy and Ownership
       |
       v
MODULE 16
Resource Management, RAII and Garbage Collection
       |
       v
MODULE 17
Move Semantics, References and Object Ownership Models
       |
       v
MODULE 18
Smart Pointers, Memory Safety and Lifetime Management
       |
       v
STAGE III PROJECT
Resource-Safe University Management Core
```

Each module builds on the concepts established in the preceding modules. 🧩

---

# 17. Connection to Real Engineering and Open Source 🌐

Understanding memory and object lifecycles is essential for several areas of software engineering.

| Engineering Domain | Stage III Relevance |
|---|---|
| Operating Systems | Memory allocation, process memory and resource management |
| Android Development | JVM memory, ART garbage collection and native memory |
| Android Native Development | C++, JNI and native resource lifetimes |
| Linux Systems Programming | Manual allocation, pointers and resource handling |
| Game Development | Performance, object allocation and memory optimisation |
| Database Systems | Resource management and connection lifecycles |
| Backend Engineering | Connection pools, file handles and memory management |
| Embedded Systems | Constrained memory and deterministic resource management |
| Compiler Engineering | Object representation and runtime behaviour |
| High-Performance Computing | Allocation, copying and data movement |

### Open-Source Engineering Practice

You should progressively learn to:

1. Read memory-management code in established projects.
2. Understand unfamiliar ownership conventions.
3. Identify resource-management responsibilities.
4. Reproduce lifecycle-related bugs.
5. Write regression tests.
6. Submit focused fixes.
7. Review feedback and improve your implementation.

This experience will also strengthen your preparation for GSoC and systems-oriented open-source contributions. 🚀

---

# 18. Final Mental Model 🧠

By the end of Stage III, you should understand that an object is not simply a collection of variables and methods.

An object also has:

- A representation in memory.
- A lifetime.
- A construction process.
- Copying and assignment behaviour.
- References and relationships.
- Ownership responsibilities.
- Resource-management requirements.
- Destruction or reclamation behaviour.

Think of an object as a complete lifecycle:

```text
              DESIGN
                |
                v
             CREATE
                |
                v
          INITIALISE
                |
                v
          STORE IN MEMORY
                |
                v
          USE AND MODIFY
                |
                v
          COPY OR TRANSFER
                |
                v
          MANAGE RESOURCES
                |
                v
          RELEASE RESOURCES
                |
                v
          END OF LIFETIME
```

The central engineering lesson:

**Creating an object is only the beginning. Managing its lifetime and resources correctly is what makes software reliable.** 🛡️

---

# 19. Stage III Status 🎓

| Property | Status |
|---|---|
| Stage Architecture | Defined |
| Module Structure | Defined |
| Technical Learning Track | Integrated |
| Professional Learning Track | Integrated |
| Multi-Language Scope | Defined |
| Engineering Project | Defined |
| Laboratory Plan | Defined |
| Assessment Framework | Defined |
| Mastery Framework | Defined |
| Module Implementations | Pending |
| Practical Assessments | Pending |
| Final Project | Pending |

**Stage III README: Prepared.** 📘

**Next milestone:** Module 13 — Object Memory Layout and Storage Duration. 🧠
