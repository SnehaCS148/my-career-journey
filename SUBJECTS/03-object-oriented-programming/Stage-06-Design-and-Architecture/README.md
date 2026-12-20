# Stage VI — Design and Architecture 🏗️

> **Subject 03 — Object-Oriented Programming & Multi-Language Software Engineering** 💻  
> **Stage:** VI of VIII  
> **Modules:** 31–36  
> **Technical Track:** Object-Oriented Analysis, UML and Software Architecture  
> **Professional Track:** Requirements Engineering, Architectural Documentation and System Design  
> **Training Level:** L2 → L3  
> **Stage Philosophy:** Think before coding. Model before implementing. Design for change. 🚀

---

# 1. Stage Introduction 🧠

Welcome to Stage VI.

Until now, we have focused primarily on understanding programming concepts, object models, language ecosystems, memory management, inheritance, polymorphism, interfaces and professional development practices.

But imagine receiving this requirement from a software company:

> Build a university management platform that supports students, faculty, departments, courses, attendance, examinations, notifications and academic records.

Would you immediately open your IDE and start creating classes?

Absolutely not. 😭

That would be like constructing a building without architectural drawings.

Before implementation, professional engineers need to understand:

- What problem are we solving?
- Who will use the system?
- What are the system requirements?
- Which entities exist?
- How are those entities related?
- Which components are responsible for which operations?
- How will components communicate?
- What happens when the system grows?
- How can the architecture support future changes?

These questions belong to software analysis and design.

**Stage VI teaches you to transform software requirements into structured, visualised and technically justified software designs.** 🎯

---

# 2. Why This Stage Matters 🌍

Consider two developers receiving the same requirement.

### Developer A — Code First

```text
Requirement
    |
    v
Immediately create classes
    |
    v
Add methods randomly
    |
    v
Connect everything
    |
    v
Unexpected dependencies
    |
    v
Difficult maintenance
```

### Developer B — Engineering First

```text
Requirement
    |
    v
Understand the problem
    |
    v
Analyse the domain
    |
    v
Identify entities and responsibilities
    |
    v
Model relationships
    |
    v
Create UML diagrams
    |
    v
Design architecture
    |
    v
Implement with confidence
```

Developer B is following a more disciplined engineering process.

This does not mean every project requires weeks of diagrams before writing code.

The objective is to apply an appropriate level of analysis and design according to the project's complexity and risk.

---

# 3. Stage VI Learning Objectives 🎯

By completing this stage, you should be able to:

1. Analyse unfamiliar software requirements.
2. Differentiate functional and nonfunctional requirements.
3. Perform Object-Oriented Analysis and Design.
4. Identify entities, attributes, behaviours and responsibilities.
5. Build domain models.
6. Understand UML and its purpose.
7. Create UML class and object diagrams.
8. Create sequence, activity and state-machine diagrams.
9. Model associations, aggregation, composition and dependencies.
10. Understand multiplicity and navigability.
11. Analyse coupling and cohesion.
12. Understand dependency management.
13. Design modular software systems.
14. Understand layered, component-based and service-oriented architectures.
15. Document architectural decisions.
16. Communicate software designs professionally.
17. Translate architecture into implementation plans.

---

# 4. Technical and Professional Engineering Tracks 💼

Both tracks are integrated throughout every module.

## Track A — Technical Engineering ⚙️

Focuses on the engineering knowledge required to design software.

| Area | Learning Focus |
|---|---|
| Requirements Analysis | Understanding software needs |
| Domain Modelling | Identifying entities and relationships |
| OOA | Understanding the problem domain |
| OOD | Designing software objects and components |
| UML | Visual representation of software |
| Relationships | Association, aggregation and composition |
| Architecture | Structuring complete applications |
| Dependencies | Managing relationships between components |
| Design Validation | Evaluating correctness and feasibility |

## Track B — Professional Engineering 🤝

Focuses on the activities expected from a software engineer working on real projects.

| Area | Professional Skill |
|---|---|
| Requirement Gathering | Understand stakeholder expectations |
| Technical Documentation | Produce structured specifications |
| Diagramming | Communicate designs visually |
| Architecture Reviews | Explain and defend design decisions |
| Design Decisions | Record alternatives and trade-offs |
| Collaboration | Discuss designs with developers |
| Version Control | Track architectural changes |
| Change Management | Maintain designs as requirements evolve |
| Technical Presentation | Communicate system architecture |

**Important principle:** A diagram is not professional documentation merely because it looks attractive. It must accurately communicate the system's structure, behaviour or constraints. 📌

---

# 5. Stage VI Module Roadmap 🗺️

Stage VI contains six modules.

| Module | Title | Primary Technical Objective | Professional Objective |
|---|---|---|---|
| 31 | Object-Oriented Analysis and Design | Convert requirements into object-oriented designs | Analyse and document software requirements |
| 32 | UML Class and Object Diagrams | Model static software structure | Produce structural design documentation |
| 33 | UML Sequence, Activity and State Diagrams | Model software behaviour and interactions | Communicate workflows and execution behaviour |
| 34 | Class Relationships and Architectural Modelling | Model relationships and architectural structures | Create technically consistent system models |
| 35 | Coupling, Cohesion and Dependency Management | Understand software dependencies and modularity | Evaluate and improve component boundaries |
| 36 | Software Architecture and Modular System Design | Design complete modular software architectures | Produce professional architecture specifications |

---

# 6. Detailed Module Breakdown 📚

## Module 31 — Object-Oriented Analysis and Design

**Core question:** How do we transform a real-world problem into a software design?

Topics:

- Software analysis and design fundamentals.
- Problem-domain analysis.
- Stakeholder identification.
- Functional requirements.
- Nonfunctional requirements.
- Use cases and user scenarios.
- Domain entities.
- Attributes and behaviours.
- Responsibilities and collaborations.
- Object-oriented analysis.
- Object-oriented design.
- Domain models.
- Boundary, control and entity objects.
- CRC cards.
- Responsibility assignment.
- Domain-driven design introduction.
- Design validation.
- Requirements traceability.

**Practical outcome:** Analyse a university management requirement and produce a structured object-oriented domain and design model.

**Professional outcome:** Prepare a requirements analysis and design specification.

---

## Module 32 — UML Class and Object Diagrams

**Core question:** How can we visually represent the structure of software?

Topics:

- Introduction to Unified Modeling Language.
- UML purpose and notation.
- Classes and objects.
- Class attributes and operations.
- Visibility notation.
- Abstract classes.
- Interfaces.
- Generalisation.
- Realisation.
- Association.
- Aggregation.
- Composition.
- Multiplicity.
- Navigability.
- Object diagrams.
- Instance specifications.
- Static structural modelling.
- UML constraints.
- Diagram consistency.
- Design documentation.

**Practical outcome:** Create class and object diagrams for the University Management System.

**Professional outcome:** Produce readable, technically correct UML documentation.

---

## Module 33 — UML Sequence, Activity and State Diagrams

**Core question:** How does software behave while executing?

Topics:

- UML behavioural modelling.
- Sequence diagrams.
- Lifelines.
- Messages.
- Activation bars.
- Synchronous and asynchronous communication.
- Combined fragments.
- Alternative and optional flows.
- Loops and interaction fragments.
- Activity diagrams.
- Initial and final nodes.
- Decisions and merges.
- Forks and joins.
- Swimlanes.
- State-machine diagrams.
- States and transitions.
- Events and guards.
- Entry and exit behaviours.
- State modelling.
- Behavioural validation.

**Practical outcome:** Model student registration, payment processing, authentication and notification workflows.

**Professional outcome:** Explain system execution and business workflows through behavioural diagrams.

---

## Module 34 — Class Relationships and Architectural Modelling

**Core question:** How should different components and objects be connected?

Topics:

- Association and dependency.
- Aggregation and composition.
- Generalisation and realisation.
- Multiplicity.
- Navigability.
- Ownership and lifecycle.
- Dependency direction.
- Interfaces and contracts.
- Component diagrams.
- Package diagrams.
- Deployment diagrams.
- Architectural boundaries.
- Subsystems.
- Layer relationships.
- Component communication.
- Architectural constraints.
- Relationship validation.

**Practical outcome:** Design a complete relationship model and component architecture for a university platform.

**Professional outcome:** Prepare an architecture model that developers can use during implementation.

---

## Module 35 — Coupling, Cohesion and Dependency Management

**Core question:** How do we make software easier to change, test and maintain?

Topics:

- Meaning of coupling.
- Meaning of cohesion.
- Tight and loose coupling.
- High and low cohesion.
- Content coupling.
- Common coupling.
- Control coupling.
- Stamp coupling.
- Data coupling.
- Functional cohesion.
- Layer cohesion.
- Dependency direction.
- Dependency graphs.
- Circular dependencies.
- Dependency inversion.
- Interface-based dependencies.
- Dependency injection.
- Module boundaries.
- Change impact analysis.
- Testability.
- Refactoring for modularity.

**Practical outcome:** Analyse an unnecessarily coupled application and refactor it into independent components.

**Professional outcome:** Produce a dependency analysis and modularity review.

---

## Module 36 — Software Architecture and Modular System Design

**Core question:** How do we design the complete structure of a software system?

Topics:

- Software architecture fundamentals.
- Architectural requirements.
- Quality attributes.
- Architecture drivers.
- Layered architecture.
- Monolithic architecture.
- Modular monoliths.
- Client-server architecture.
- Service-oriented architecture.
- Microservices introduction.
- Event-driven architecture.
- Hexagonal architecture.
- Clean Architecture.
- Ports and adapters.
- Component boundaries.
- API contracts.
- Data ownership.
- Cross-cutting concerns.
- Security architecture.
- Scalability and reliability.
- Architecture Decision Records.
- Architecture evaluation.
- Trade-off analysis.
- Architecture documentation.

**Practical outcome:** Design a complete modular architecture for the University Management Platform.

**Professional outcome:** Produce an architecture specification and defend architectural decisions.

---

# 7. Stage VI Engineering Project 🏗️

## Project ID: `STAGE-VI-P01`

## Project Name: University Management System — Architecture and Design Blueprint

This project will bring together the concepts from all six modules.

### Project scenario

A university wants a software platform that manages its academic and administrative activities.

The platform should support:

- Students.
- Faculty members.
- Administrators.
- Departments.
- Courses.
- Enrolments.
- Attendance.
- Examinations.
- Results.
- Notifications.
- Authentication.
- Academic records.

### Functional requirements

1. Register and manage students.
2. Manage faculty members.
3. Create and manage departments.
4. Create courses.
5. Enrol students in courses.
6. Assign faculty to courses.
7. Record attendance.
8. Manage examinations.
9. Publish results.
10. Notify users about academic activities.
11. Authenticate users.
12. Maintain academic records.

### Nonfunctional requirements

- Maintainability.
- Reliability.
- Security.
- Extensibility.
- Testability.
- Performance.
- Data consistency.
- Clear module boundaries.
- Appropriate access control.
- Documentation.

### Required project deliverables

| File | Purpose |
|---|---|
| `PROJECT_REQUIREMENTS.md` | Functional and nonfunctional requirements |
| `STAKEHOLDER_ANALYSIS.md` | Stakeholders and their expectations |
| `USE_CASES.md` | User interactions and system use cases |
| `DOMAIN_MODEL.md` | Core entities and domain relationships |
| `OOA_SPECIFICATION.md` | Object-oriented analysis |
| `OOD_SPECIFICATION.md` | Object-oriented design |
| `CRC_CARDS.md` | Class responsibilities and collaborations |
| `UML_CLASS_DIAGRAM.md` | Static structural model |
| `UML_OBJECT_DIAGRAM.md` | Instance-level structural model |
| `UML_SEQUENCE_DIAGRAMS.md` | Interaction workflows |
| `UML_ACTIVITY_DIAGRAMS.md` | Process workflows |
| `UML_STATE_DIAGRAMS.md` | State transitions |
| `RELATIONSHIP_MODEL.md` | Relationship and multiplicity specification |
| `COMPONENT_DIAGRAM.md` | Component architecture |
| `PACKAGE_DIAGRAM.md` | Package and module organisation |
| `DEPLOYMENT_DIAGRAM.md` | Deployment structure |
| `DEPENDENCY_ANALYSIS.md` | Dependency relationships |
| `COUPLING_COHESION_REPORT.md` | Modularity evaluation |
| `ARCHITECTURE_SPECIFICATION.md` | Complete architecture |
| `ARCHITECTURE_DECISIONS.md` | Important design decisions |
| `TESTABILITY_ANALYSIS.md` | Architecture and testing considerations |
| `PROJECT_REVIEW.md` | Final technical review |

These are required project artefacts to prepare during implementation, not files generated automatically by this README.

---

# 8. Internship Simulation Framework 💼

**Stage VI training progression: L2 → L3.**

The objective is to progress from implementing independently designed features to participating in team-level engineering design.

## Level L2 — Independent Feature Development

You should be able to:

- Analyse a small feature requirement.
- Identify relevant entities.
- Create a simple domain model.
- Produce a class diagram.
- Explain object responsibilities.
- Identify dependencies.
- Document your design.
- Implement a feature from the approved design.

## Level L3 — Team-Level Engineering Simulation

You should be able to:

- Analyse a larger software requirement.
- Collaborate on domain modelling.
- Produce UML diagrams.
- Review architectural proposals.
- Identify problematic dependencies.
- Suggest modular design improvements.
- Explain design trade-offs.
- Respond to architecture review feedback.
- Maintain design documentation.

## Simulated professional workflow

```text
       Product Requirement
               |
               v
       Requirement Analysis
               |
               v
       Stakeholder Discussion
               |
               v
       Domain Modelling
               |
               v
       UML Documentation
               |
               v
       Architecture Design
               |
               v
       Design Review
               |
               v
       Approved Blueprint
               |
               v
       Implementation Planning
```

---

# 9. Engineering Tools and Technologies 🛠️

| Category | Tools |
|---|---|
| UML Modelling | PlantUML, Mermaid, diagrams.net |
| Architecture Diagrams | Structurizr, diagrams.net |
| Documentation | Markdown |
| Requirements Management | GitHub Issues, GitHub Projects |
| Version Control | Git, GitHub |
| Code Architecture | IDEs and language tooling |
| API Documentation | OpenAPI |
| Collaboration | GitHub Pull Requests |
| Architecture Decisions | Architecture Decision Records |
| Testing Strategy | JUnit, pytest, GoogleTest, Go testing, Rust testing |
| Design Communication | UML and technical specifications |

### Recommended diagramming approach

Use PlantUML for diagrams that benefit from version control and repeatable generation.

Use Mermaid when lightweight diagrams directly inside Markdown are sufficient.

Use diagrams.net when detailed visual editing is more convenient.

The diagramming tool is secondary to the accuracy of the model.

---

# 10. Assessment Framework 📝

Stage VI evaluates both technical design ability and professional engineering ability.

## Technical Assessment

| Assessment | Subject |
|---|---|
| T1 | Requirements and domain analysis |
| T2 | Object-oriented analysis and design |
| T3 | UML class diagrams |
| T4 | UML object diagrams |
| T5 | Sequence and activity diagrams |
| T6 | State-machine diagrams |
| T7 | Relationships and architectural modelling |
| T8 | Coupling and cohesion |
| T9 | Dependency management |
| T10 | Software architecture |

## Professional Assessment

| Assessment | Required Evidence |
|---|---|
| P1 | Requirements documentation |
| P2 | Technical modelling |
| P3 | UML documentation |
| P4 | Architecture specification |
| P5 | Design decision records |
| P6 | Design review participation |
| P7 | Dependency analysis |
| P8 | Final architecture presentation |

## Suggested scoring

| Category | Weight |
|---|---:|
| Requirements analysis | 10% |
| Object-oriented design | 15% |
| UML modelling | 20% |
| Behavioural modelling | 10% |
| Relationship modelling | 10% |
| Coupling and cohesion | 10% |
| Architecture design | 15% |
| Documentation and presentation | 10% |
| **Total** | **100%** |

---

# 11. Stage VI Completion Criteria 🎓

Stage VI documentation and project work should be considered complete only after demonstrating the following abilities.

### Technical mastery

- [ ] Analyse unfamiliar software requirements.
- [ ] Identify entities and responsibilities.
- [ ] Produce a domain model.
- [ ] Perform object-oriented analysis.
- [ ] Produce object-oriented design specifications.
- [ ] Create UML class diagrams.
- [ ] Create UML object diagrams.
- [ ] Create sequence diagrams.
- [ ] Create activity diagrams.
- [ ] Create state-machine diagrams.
- [ ] Model architectural relationships.
- [ ] Analyse coupling and cohesion.
- [ ] Identify circular dependencies.
- [ ] Design modular architecture.
- [ ] Justify architecture decisions.

### Professional mastery

- [ ] Prepare structured requirements documentation.
- [ ] Maintain version-controlled design documents.
- [ ] Explain diagrams to another developer.
- [ ] Review another design.
- [ ] Identify architectural risks.
- [ ] Document design alternatives.
- [ ] Respond to design review feedback.
- [ ] Deliver a complete architecture blueprint.

### Project mastery

- [ ] Complete `STAGE-VI-P01`.
- [ ] Prepare all required project artefacts.
- [ ] Validate diagram consistency.
- [ ] Review architecture quality attributes.
- [ ] Present the final design.
- [ ] Record unresolved risks and future improvements.

---

# 12. Stage VI Learning Philosophy 💡

Remember these principles throughout this stage:

1. Requirements describe what the system must achieve.
2. Analysis explains the problem domain.
3. Design describes how the software will address the problem.
4. UML communicates structural and behavioural models.
5. Relationships should represent actual domain and implementation semantics.
6. High cohesion and controlled coupling support maintainability.
7. Architecture is about important structural decisions and trade-offs.
8. Every abstraction introduces a cost as well as a benefit.
9. A diagram must remain consistent with the design it represents.
10. Good architecture should support change without unnecessary complexity.

---

# 13. Stage VI Final Outcome 🚀

At the end of Stage VI, you should be able to receive a software requirement and transform it into a structured engineering blueprint.

```text
       REAL-WORLD PROBLEM
                |
                v
       REQUIREMENT ANALYSIS
                |
                v
       OBJECT-ORIENTED ANALYSIS
                |
                v
       DOMAIN MODELLING
                |
                v
       UML MODELLING
                |
                v
       RELATIONSHIP MODELLING
                |
                v
       DEPENDENCY ANALYSIS
                |
                v
       SOFTWARE ARCHITECTURE
                |
                v
       PROFESSIONAL DESIGN BLUEPRINT
```

**Stage VI is complete when you can explain not only what software should do, but also how its components should be organised, interact and evolve.** 🏆

---

# 14. Next Stage Preview 🔭

After Stage VI, we enter:

## Stage VII — Professional Design

| Module | Title |
|---|---|
| 37 | SOLID Design Principles |
| 38 | Creational Design Patterns |
| 39 | Structural Design Patterns |
| 40 | Behavioural Design Patterns |
| 41 | Dependency Injection, Inversion of Control and Modular Design |
| 42 | Refactoring, Clean Code and Maintainable Architecture |

Stage VII will focus on applying professional design principles and reusable design patterns to solve recurring software engineering problems.

**Stage VI — Design and Architecture: Six modules, one complete engineering objective — learn to design software before building it.** 🏗️
