# Module 31 — Object-Oriented Analysis and Design 🧠🏗️

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VI:** Design and Architecture 🏛️  
> **Module:** 31 of 48 📚  
> **Technical Track:** Object-Oriented Analysis and Design ⚙️  
> **Professional Track:** Requirements Engineering and Software Modelling 🤝  
> **Training Level:** L2 — Independent Feature Development → L3 — Team-Level Engineering Simulation 🚀

---

# 1. Welcome to Object-Oriented Analysis and Design! 🎯

Imagine your college asks you to build a complete University Management System. 🏫

The system should manage:

- Students.
- Teachers.
- Departments.
- Courses.
- Attendance.
- Examinations.
- Results.
- Notifications.
- Fees.

Now, suppose you immediately open VS Code and start writing:

```cpp
class Student {
};

class Teacher {
};

class Course {
};
```

Congratulations! 🎉 You have created three classes.

But wait...

- Why do we need these classes?
- What information should a Student contain?
- Can a student register for multiple courses?
- Can multiple students enrol in the same course?
- Who manages attendance?
- Should attendance belong to Student or Course?
- What happens when a student drops a course?
- Who is allowed to modify examination results?

See the problem? 😭

Writing classes is easy compared with deciding what those classes should represent and how they should work together.

**That is exactly what Object-Oriented Analysis and Design solves.** 🧠

## 1.1 What is Object-Oriented Analysis and Design?

Object-Oriented Analysis and Design, commonly abbreviated as **OOAD**, is an approach to understanding, modelling and designing software systems using objects, their responsibilities, relationships and interactions.

It consists of two closely related activities:

**Object-Oriented Analysis (OOA):**

Understanding the problem and identifying what the system needs to represent and accomplish.

**Object-Oriented Design (OOD):**

Planning how software objects, classes, interfaces and components will collaborate to fulfil those requirements.

Think of it this way:

| Activity | Main Question | Example |
|---|---|---|
| Analysis | What does the problem contain? | A university has students and courses. |
| Design | How should the software represent and manage it? | A Student class, Course class and Enrolment class. |
| Implementation | How do we build it? | Write Java, C++, Python or TypeScript code. |

### 🏗️ The house-building analogy

Imagine building a house.

```text
       🏠 REAL-WORLD HOUSE
               |
               v
       🔍 UNDERSTAND NEEDS
       How many rooms?
       How many floors?
       What facilities?
               |
               v
       📐 CREATE BLUEPRINT
       Room arrangements
       Doors and windows
       Electrical layout
               |
               v
       🧱 CONSTRUCTION
       Bricks, cement, wiring
               |
               v
       🏡 FINISHED HOUSE
```

Software engineering follows a similar idea:

```text
       💡 SOFTWARE IDEA
               |
               v
       🔍 OBJECT-ORIENTED ANALYSIS
       Understand the problem.
               |
               v
       📐 OBJECT-ORIENTED DESIGN
       Plan the software structure.
               |
               v
       💻 IMPLEMENTATION
       Write the actual code.
               |
               v
       🚀 WORKING SOFTWARE
```

**Remember:** OOA discovers and organises the problem domain; OOD develops a software solution design. 🎯

---

# 2. Prerequisites and Connections to Previous Modules 🔗

Before studying OOAD, let's connect it to what we have already learned.

| Previous Module | Connection to Module 31 |
|---|---|
| Module 03 | Objects have identity, state and behaviour. |
| Module 04 | Encapsulation, abstraction, inheritance and polymorphism. |
| Module 05 | Domain entities, responsibilities and problem modelling. |
| Module 07 | Classes and objects across languages. |
| Module 08 | Attributes, methods and encapsulation. |
| Module 12 | Abstract Data Types and invariants. |
| Module 19 | Inheritance and class hierarchies. |
| Module 21 | Association, aggregation and composition. |
| Module 24 | Abstract classes and interface-based design. |

You already know how objects work.

Now we will learn how to discover the correct objects and organise them into a complete software solution. 🚀

---

# 3. First Understand the Problem Domain 🌍

Before designing software, we must understand the environment in which the software will operate.

This environment is called the **problem domain**.

## 3.1 What is a problem domain?

A problem domain is the real-world area, activity or environment that a software system is intended to address.

Examples:

| Software | Problem Domain |
|---|---|
| Banking application | Banking and financial transactions |
| Hospital management system | Healthcare |
| E-commerce platform | Online shopping |
| University management system | Academic administration |
| Railway reservation system | Transportation |
| Companion AI system | Personal assistance and intelligent services |

Suppose we are developing a banking application.

Its problem domain includes:

- Customers.
- Bank accounts.
- Deposits.
- Withdrawals.
- Transfers.
- Transactions.
- Account balances.

These are not concepts invented by programmers.

They already exist in the real world.

Our job is to understand them and represent the important parts inside software.

## 3.2 Domain versus software implementation

Consider a real-world student.

A student has:

- A name.
- An enrolment number.
- An academic record.
- Course registrations.
- Attendance records.

The real student exists independently of our application.

Inside software, we create a representation of that student.

```text
       REAL-WORLD ENTITY
              |
              v
          👨‍🎓 STUDENT
              |
       INFORMATION
       - Name
       - Enrolment number
       - Department
              |
              v
       SOFTWARE REPRESENTATION
              |
              v
        Student Object
```

The software object is a model of selected real-world information and behaviour.

It is not the actual person.

This distinction is important because software models are selective: they represent only what the application needs.

---

# 4. Stakeholders and Requirements Analysis 👥

Before creating objects, we need to understand who wants the software and what they expect from it.

## 4.1 What is a stakeholder?

A stakeholder is an individual, group or organisation that affects, uses, funds, develops, operates or is affected by a software system.

For a university platform:

| Stakeholder | Responsibility or Interest |
|---|---|
| Student | View courses, attendance and results |
| Faculty | Manage courses and attendance |
| Administrator | Manage academic records |
| Examination Department | Manage examinations and results |
| University Management | Monitor institutional operations |
| IT Administrator | Maintain the system |
| Developer | Build and maintain the application |

### 🎭 Stakeholder relationship visualisation

```text
                 🏫 UNIVERSITY SYSTEM
                          |
       +------------------+------------------+
       |                  |                  |
       v                  v                  v
   👨‍🎓 Student         👩‍🏫 Faculty       🧑‍💼 Admin
       |                  |                  |
       v                  v                  v
   View Results      Mark Attendance     Manage Users
   View Courses      Manage Courses      Manage Records
   View Attendance   Publish Marks       Configure System
```

Different stakeholders have different expectations.

A student should not automatically receive administrative permissions merely because both use the same application.

This is why stakeholder analysis matters.

## 4.2 What are requirements?

A requirement describes a capability, behaviour, condition or constraint that a software system must satisfy.

Requirements explain what stakeholders expect from the system.

There are two major categories.

### A. Functional Requirements

Functional requirements describe **what the system must do**.

Examples:

- The system shall allow students to register.
- The system shall allow faculty members to create courses.
- The system shall allow students to enrol in available courses.
- The system shall calculate attendance percentages.
- The system shall allow authorised faculty to publish examination results.

Think of functional requirements as the system's jobs. 🛠️

### B. Nonfunctional Requirements

Nonfunctional requirements describe **how well the system should operate or what constraints it must satisfy**.

Examples:

- The system should respond quickly.
- Student records must be protected.
- The system should support future expansion.
- The application should remain available during normal academic operations.
- The software should be maintainable and testable.

Think of them as the quality expectations of the system. ⭐

### Functional vs Nonfunctional Requirements

| Functional | Nonfunctional |
|---|---|
| Register a student | Registration should be secure |
| Enrol in a course | Enrolment should complete within an acceptable response time |
| Publish results | Only authorised users can publish results |
| Generate attendance reports | Reports should be accurate and available when required |
| Send notifications | Notification delivery should be reliable |

### 🧠 Memory trick

**Functional = What it does.**

**Nonfunctional = How well it does it, or under what constraints.**

## 4.3 Functional requirements are not the same as technical design

Consider this requirement:

> Students should be able to enrol in courses.

This tells us what the system must support.

It does not yet tell us whether we should implement:

- An `Enrolment` class.
- An `EnrollmentService`.
- A database transaction.
- A REST API.
- A message queue.

Those are design or implementation decisions.

Do not confuse requirements with solutions.

---

# 5. Understanding Use Cases 🎬

A use case describes how an external actor interacts with a system to achieve a particular goal.

Let's understand it using a simple example.

### Scenario: Student enrolment

A student wants to enrol in a course.

The interaction might look like this:

```text
          👨‍🎓 STUDENT
                |
                v
       Select available course
                |
                v
       Submit enrolment request
                |
                v
       🏫 UNIVERSITY SYSTEM
                |
                v
       Validate student status
                |
                v
       Check course availability
                |
                v
       Check enrolment rules
                |
          +-----+-----+
          |           |
        Valid       Invalid
          |           |
          v           v
     Confirm       Show error
     Enrolment     Message
```

The use case describes the goal and the interaction, not necessarily the internal implementation.

## 5.1 Elements of a use case

A use case commonly includes:

| Element | Meaning |
|---|---|
| Use Case Name | Name of the functionality |
| Primary Actor | Main user initiating the interaction |
| Goal | What the actor wants to achieve |
| Preconditions | Conditions that must already hold |
| Trigger | Event that starts the interaction |
| Main Flow | Normal sequence of actions |
| Alternative Flow | Valid alternative paths |
| Exception Flow | Failure or exceptional situations |
| Postconditions | Result after completion |

## 5.2 Example use case specification

**Use Case:** Student Enrolment

**Primary Actor:** Student

**Goal:** Enrol in an available course.

**Preconditions:**
- Student has an active account.
- Student is eligible for enrolment.
- Course registration is open.

**Main Flow:**

1. Student logs in.
2. Student opens the course catalogue.
3. System displays available courses.
4. Student selects a course.
5. Student submits the enrolment request.
6. System validates eligibility.
7. System checks course capacity.
8. System records the enrolment.
9. System displays confirmation.

**Alternative Flow:**

- If the course is full, the system may offer a waiting-list option if supported.

**Exception Flow:**

- If the student is not eligible, the system rejects the request and explains the reason.

**Postcondition:**

- A valid enrolment record exists if the operation succeeds.

## 5.3 Use case versus user story

These are related but different ways of expressing requirements.

**User story:**

> As a student, I want to enrol in a course so that I can attend its classes.

**Use case:**

Describes the actors, preconditions, normal flow, alternative flows and postconditions.

A user story is a concise requirement expression; a use case provides a more detailed interaction model.

---

# 6. Finding Objects and Classes in a Problem 🕵️

Now comes one of the most important skills in OOAD.

How do we decide which classes should exist?

A common beginner technique is **noun identification**.

Let's use a requirement:

> A university allows students to enrol in courses. Faculty members teach courses. Departments manage faculty members and academic programmes.

Read it carefully.

Which nouns can you identify?

- University.
- Students.
- Courses.
- Faculty members.
- Departments.
- Academic programmes.

These nouns are possible domain concepts.

But be careful!

**Not every noun should become a class.** 😭

For example:

- University may be represented as a class, configuration or system boundary.
- Academic programme may be a class if it has independent information and behaviour.
- A word like "available" may describe a state rather than a class.
- "Registration" may deserve its own entity if it has attributes, rules and lifecycle.

Noun identification is a discovery technique, not an automatic class-generation algorithm.

## 6.1 Noun-Verb Analysis

A useful technique is to identify:

- Nouns: possible objects or domain concepts.
- Verbs: possible responsibilities, actions or relationships.

Example:

> Students enrol in courses. Faculty members teach courses. Administrators create departments.

| Sentence Element | Candidate |
|---|---|
| Students | Student entity |
| Enrol | Enrolment behaviour |
| Courses | Course entity |
| Faculty members | Faculty entity |
| Teach | Teaching assignment or relationship |
| Administrators | Administrator role/entity |
| Create | Administrative operation |
| Departments | Department entity |

### Visualisation

```text
          REQUIREMENT SENTENCE
                   |
          +--------+--------+
          |                 |
          v                 v
       NOUNS              VERBS
          |                 |
          v                 v
   Candidate Entities   Candidate Actions
          |                 |
          v                 v
      CLASSES          RESPONSIBILITIES
          |                 |
          +--------+--------+
                   |
                   v
             DOMAIN MODEL
```

## 6.2 Candidate classes versus confirmed classes

A candidate class must be evaluated before it becomes part of the final model.

Ask:

1. Does it represent a meaningful domain concept?
2. Does it have its own identity?
3. Does it maintain relevant state?
4. Does it have responsibilities?
5. Does it have relationships with other concepts?
6. Does it need an independent lifecycle?
7. Does the software actually need to represent it?

A class does not need all these characteristics, but they help determine whether the concept deserves an independent representation.

---

# 7. Attributes, Behaviour and Responsibilities 🧩

Once we identify candidate objects, we need to understand what they know and what they do.

## 7.1 Attributes

Attributes represent information associated with an object.

Example:

```text
STUDENT
-------------------------
enrolmentNumber
name
email
department
academicStatus
-------------------------
```

These attributes describe the student's relevant state.

## 7.2 Behaviour

Behaviour represents operations or actions that an object supports.

Example:

```text
STUDENT
-------------------------
enrolmentNumber
name
email
academicStatus
-------------------------
enrol()
withdraw()
updateContactDetails()
viewAcademicRecord()
-------------------------
```

These operations describe possible student-related behaviour.

However, not every action involving a student must be implemented directly inside the Student class.

For example, sending a large batch of notifications may belong to a notification service.

## 7.3 What is responsibility?

A responsibility is an obligation assigned to a software element.

It describes what that element is expected to know or do.

For example:

| Class | Possible Responsibilities |
|---|---|
| Student | Maintain student identity and academic status |
| Course | Maintain course information and rules |
| Enrolment | Represent a student's registration in a course |
| Faculty | Maintain faculty information |
| Department | Manage department information |
| EnrolmentService | Coordinate enrolment operations |
| NotificationService | Deliver notifications through supported channels |

### 🧠 The responsibility test

Ask:

> If this object disappeared, which responsibility would no longer have a proper owner?

This question helps identify missing responsibilities and overloaded classes.

## 7.4 The single-responsibility warning

Imagine this class:

```text
UniversityManager
--------------------------------
registerStudent()
removeStudent()
createCourse()
deleteCourse()
markAttendance()
calculateFees()
publishResults()
sendEmails()
generateReports()
connectDatabase()
authenticateUsers()
--------------------------------
```

This class is trying to do everything.

It has too many unrelated reasons to change.

A better design distributes responsibilities among suitable objects and services.

```text
        UNIVERSITY APPLICATION
                 |
     +-----------+-----------+
     |           |           |
     v           v           v
 Student      Course      Faculty
 Management   Management  Management
     |           |           |
     +-----------+-----------+
                 |
                 v
          Enrolment Service
                 |
       +---------+---------+
       |                   |
       v                   v
 Notification          Academic
 Service               Records
```

This is a conceptual decomposition, not a final architecture.

We will study the formal SOLID Single Responsibility Principle in Module 37.

---

# 8. Understanding Relationships Between Objects 🔗

Objects rarely work alone.

A university system contains objects that interact and maintain relationships.

Consider:

- A student enrols in a course.
- A faculty member teaches a course.
- A department contains academic programmes.
- An enrolment connects a student to a course.

We need to model these relationships.

## 8.1 Association

Association represents a meaningful relationship between independent objects.

Example:

A faculty member teaches a course.

```text
Faculty  ----------------  Course
```

The relationship does not automatically mean one object owns or destroys the other.

## 8.2 Aggregation

Aggregation represents a whole-part relationship in which the parts can exist independently of the whole.

Example:

A department groups faculty members, while faculty members can continue to exist if the department structure changes.

```text
Department ◇──────── Faculty
```

The hollow diamond represents aggregation in UML.

## 8.3 Composition

Composition represents a strong whole-part relationship in which the part's lifecycle is strongly tied to its owning whole within the model.

Example:

A document contains sections that are treated as part of that document's lifecycle.

```text
Document ◆──────── Section
```

The filled diamond represents composition in UML.

These relationships are conceptual modelling tools; programming languages do not automatically enforce UML ownership semantics.

## 8.4 Generalisation

Generalisation represents an inheritance relationship.

Example:

```text
             Person
               △
               |
       +-------+-------+
       |               |
     Student          Faculty
```

Student and Faculty are specialised types of Person in this model.

## 8.5 Dependency

Dependency represents a relationship in which one element uses or depends on another.

Example:

```text
EnrolmentService
       |
       | uses
       v
EnrolmentRepository
```

If the service cannot perform its responsibility without a repository contract, the relationship represents a dependency.

### Quick comparison

| Relationship | Meaning | UML Symbol |
|---|---|---|
| Association | Connected objects | Solid line |
| Aggregation | Weak whole-part | Hollow diamond |
| Composition | Strong whole-part | Filled diamond |
| Generalisation | Inheritance | Hollow triangle |
| Dependency | Uses another element | Dashed arrow |

We will study these relationships in more detail in Modules 21 and 34.

---

# 9. The Hidden Hero: The Enrolment Entity 🎓

Let's examine a common modelling mistake.

Suppose:

- One student can enrol in multiple courses.
- One course can have multiple students.

A beginner might model:

```text
Student  * -------- *  Course
```

This is a many-to-many relationship.

But now the university wants to record:

- Enrolment date.
- Academic year.
- Semester.
- Enrolment status.
- Grade.
- Withdrawal date.

Where should these attributes go?

They belong to the relationship itself.

That means we need an independent concept: **Enrolment**.

### Correct conceptual model

```text
       👨‍🎓 STUDENT
             |
             | 1
             |
             | *
       📄 ENROLMENT
             |
             | *
             |
             | 1
          📚 COURSE
```

More precisely:

- One Student can have many Enrolment records.
- Each Enrolment record belongs to one Student.
- One Course can have many Enrolment records.
- Each Enrolment record refers to one Course.

### Example data

**Student**

| Student ID | Name |
|---|---|
| S101 | Aman |
| S102 | Rahul |

**Course**

| Course ID | Name |
|---|---|
| C101 | Data Structures |
| C102 | Operating Systems |

**Enrolment**

| Enrolment ID | Student | Course | Semester | Status |
|---|---|---|---|---|
| E001 | S101 | C101 | 3 | Active |
| E002 | S101 | C102 | 3 | Active |
| E003 | S102 | C101 | 3 | Active |

Now the relationship has its own information.

This is a powerful modelling technique.

### Why this matters

When a relationship has its own attributes, rules or lifecycle, consider modelling it as an independent entity or association class.

This technique appears in:

- E-commerce order items.
- Employee-project assignments.
- Hotel reservations.
- Banking transactions.
- Course registrations.
- Subscription records.

---

# 10. Object-Oriented Analysis (OOA) 🔍

Now let's formally understand the analysis process.

OOA focuses on understanding the problem domain and identifying the important concepts that the system must represent.

It does not primarily focus on programming language syntax or implementation details.

## 10.1 Main activities in OOA

### Step 1 — Understand the problem

Read the requirement and identify the real-world objective.

Example:

> Build a platform for managing university academic activities.

### Step 2 — Identify stakeholders

Determine who uses or interacts with the system.

Examples:

- Students.
- Faculty.
- Administrators.
- Examination staff.

### Step 3 — Identify requirements

Separate functional and nonfunctional requirements.

### Step 4 — Identify domain concepts

Find important entities.

Examples:

- Student.
- Course.
- Department.
- Enrolment.
- Examination.

### Step 5 — Identify attributes

Determine what information each entity needs.

### Step 6 — Identify responsibilities

Determine what each entity should know or do.

### Step 7 — Identify relationships

Discover how the domain concepts interact.

### Step 8 — Validate the model

Check whether the model correctly represents the requirements.

### OOA workflow

```text
           REQUIREMENT
                |
                v
        PROBLEM UNDERSTANDING
                |
                v
          STAKEHOLDERS
                |
                v
          REQUIREMENTS
                |
                v
        DOMAIN CONCEPTS
                |
                v
          ATTRIBUTES
                |
                v
         RESPONSIBILITIES
                |
                v
          RELATIONSHIPS
                |
                v
         DOMAIN MODEL
                |
                v
         MODEL VALIDATION
```

## 10.2 What is a domain model?

A domain model is a conceptual representation of important domain concepts, their information and their relationships.

For our university system:

```text
                    UNIVERSITY
                        |
                        |
                    DEPARTMENT
                        |
             +----------+----------+
             |                     |
             v                     v
           STUDENT              FACULTY
             |                     |
             |                     |
             v                     v
          ENROLMENT  --------   COURSE
             |
             v
        ACADEMIC RECORD
```

This is a simplified conceptual illustration.

A proper model would specify the relationships and multiplicities explicitly.

## 10.3 Domain model versus database model

These are not the same thing.

| Domain Model | Database Model |
|---|---|
| Represents business concepts | Represents stored data structures |
| Focuses on domain meaning | Focuses on persistence |
| May include behaviour and rules | Focuses on tables, columns and constraints |
| Independent of database technology | Influenced by database technology |
| Used during analysis and design | Used during data-storage design |

For example, a domain model may represent `Student`, `Course` and `Enrolment` as conceptual entities.

A relational database might represent them as tables with primary keys, foreign keys and constraints.

The two models should be consistent, but they do not have to be identical.

---

# 11. Object-Oriented Design (OOD) 📐

Once we understand the problem, we can design the software solution.

OOD focuses on translating the analysis model into a software design.

It considers:

- Classes.
- Interfaces.
- Responsibilities.
- Methods.
- Object interactions.
- Dependencies.
- Design constraints.
- Architecture.
- Implementation feasibility.

## 11.1 Main activities in OOD

1. Select suitable software classes.
2. Assign responsibilities.
3. Define attributes and operations.
4. Define interfaces and contracts.
5. Design relationships.
6. Determine object collaboration.
7. Identify dependencies.
8. Define architectural boundaries.
9. Consider error handling and security.
10. Validate the design against requirements.

## 11.2 OOA versus OOD

| OOA | OOD |
|---|---|
| Understands the problem | Designs the solution |
| Focuses on domain concepts | Focuses on software elements |
| Identifies candidate entities | Defines classes and interfaces |
| Discovers responsibilities | Assigns implementation responsibilities |
| Models real-world relationships | Models software relationships |
| Technology-independent in principle | Can consider technology constraints |
| Produces an analysis model | Produces a design model |

### 🧠 The easiest memory trick

**OOA = What exists in the problem?**

**OOD = How should the software represent and manage it?**

---

# 12. Boundary, Control and Entity Objects 🎭

A useful analysis and design technique is to classify objects according to their roles.

Three common categories are:

1. Entity objects.
2. Boundary objects.
3. Control objects.

This classification is associated with boundary-control-entity analysis.

## 12.1 Entity Objects

Entity objects represent important domain information.

Examples:

- Student.
- Course.
- Faculty.
- Enrolment.
- Examination.

They often maintain state and domain rules.

```text
          ENTITY OBJECT
        -----------------
        Student
        Course
        Enrolment
        Examination
```

## 12.2 Boundary Objects

Boundary objects manage interactions between the system and external actors or systems.

Examples:

- Student registration screen.
- Login form.
- REST API endpoint.
- External payment interface.

```text
      👨‍🎓 STUDENT
             |
             v
      Registration Screen
             |
             v
        SYSTEM BOUNDARY
```

Boundary objects help separate external communication from internal domain logic.

## 12.3 Control Objects

Control objects coordinate a use case or workflow.

Examples:

- EnrolmentController.
- RegistrationCoordinator.
- ExaminationWorkflow.

A control object coordinates operations between boundary and entity objects.

### Complete interaction

```text
        👨‍🎓 STUDENT
              |
              v
      🖥️ BOUNDARY OBJECT
       Registration Screen
              |
              v
       ⚙️ CONTROL OBJECT
       Enrolment Controller
              |
       +------+------+
       |             |
       v             v
   👨‍🎓 Student   📚 Course
       |             |
       +------+------+
              |
              v
       📄 ENROLMENT
        ENTITY OBJECT
```

This is a conceptual separation of responsibilities.

In modern applications, frameworks may organise these roles differently. A controller, application service, domain entity and repository are not automatically identical to these categories.

---

# 13. CRC Cards — Class, Responsibility and Collaboration 🗂️

Now let's learn a practical technique used to reason about class responsibilities.

CRC stands for:

- **C — Class**
- **R — Responsibility**
- **C — Collaborator**

A CRC card is a lightweight way of documenting what a class does and which other classes it works with.

## 13.1 Example: Student CRC Card

| Category | Details |
|---|---|
| Class | Student |
| Responsibilities | Maintain student identity, academic status and contact information |
| Collaborators | Enrolment, AcademicRecord |

## 13.2 Example: Enrolment CRC Card

| Category | Details |
|---|---|
| Class | Enrolment |
| Responsibilities | Represent registration, maintain status and registration details |
| Collaborators | Student, Course |

## 13.3 Example: EnrolmentService CRC Card

| Category | Details |
|---|---|
| Class | EnrolmentService |
| Responsibilities | Coordinate enrolment requests and validate business rules |
| Collaborators | StudentRepository, CourseRepository, EnrolmentRepository |

### Visualisation

```text
        CLASS: ENROLMENT
       -------------------
       RESPONSIBILITIES:
       - Maintain status
       - Record registration date
       - Track withdrawal

       COLLABORATORS:
       - Student
       - Course
```

## 13.4 Why CRC cards are useful

They help us:

- Discover missing responsibilities.
- Identify overloaded classes.
- Find unnecessary dependencies.
- Understand collaborations.
- Discuss designs before coding.
- Refine class boundaries.

CRC cards are a design aid, not a mandatory artefact for every software project.

---

# 14. Responsibility Assignment and Design Quality 🧠

A good design gives each responsibility to an appropriate object or component.

Consider:

```text
class Student {
    void register();
    void calculateUniversityRevenue();
    void sendBulkEmails();
    void createDepartment();
    void generateAllReports();
}
```

This design places unrelated responsibilities inside Student.

A more sensible conceptual separation might be:

```text
Student
  |
  +-- Student identity and academic state

EnrolmentService
  |
  +-- Coordinate course enrolment

NotificationService
  |
  +-- Deliver notifications

DepartmentService
  |
  +-- Coordinate department operations

ReportingService
  |
  +-- Generate reports
```

Notice that we are not simply dividing methods into more classes.

We are assigning responsibilities according to meaningful domain and application boundaries.

## 14.1 Information Expert Principle

The Information Expert principle suggests assigning a responsibility to the object that has the information necessary to fulfil it.

Example:

Who knows a student's enrolment status?

The Enrolment object is a natural expert for its own status.

Who knows a course's capacity?

The Course or a suitable course-capacity domain component may own that information.

Who should coordinate a complex enrolment workflow involving several repositories?

An application service may be appropriate.

The principle is a design guideline, not an instruction to put every operation inside a data-holding entity.

## 14.2 Low coupling and high cohesion

A useful design generally aims for:

- High cohesion: related responsibilities belong together.
- Controlled coupling: components depend on as few unnecessary details as possible.

We will study both concepts deeply in Module 35.

---

# 15. Domain Rules and Business Invariants ⚖️

A domain model should not merely store information.

It should also represent important business rules.

Consider course enrolment.

Possible rules:

1. A student cannot enrol in a closed course.
2. A student cannot enrol twice in the same course offering.
3. A course cannot exceed its allowed capacity.
4. A student must satisfy prerequisite requirements.
5. A withdrawn enrolment should not be treated as active.

These rules are part of the domain.

## 15.1 What is a business rule?

A business rule is a statement that defines or constrains how an organisation operates.

Examples:

- Only authorised faculty may publish examination marks.
- A student must satisfy prerequisites before enrolling.
- A bank account cannot complete a withdrawal that violates its balance policy.
- An order cannot be shipped before the required fulfilment conditions are met.

## 15.2 What is an invariant?

An invariant is a condition that must remain true at defined system boundaries.

For example:

```text
ACTIVE ENROLMENT
        |
        v
Must refer to:
- A valid student
- A valid course offering
- A permitted registration state
```

A more precise rule might be:

```text
For every active enrolment:
student exists
AND course offering exists
AND registration is permitted
```

Mathematically:

\[
Active(e) \Rightarrow Exists(Student(e)) \land Exists(CourseOffering(e))
\]

This is a simplified logical expression, not a complete university policy.

## 15.3 Why invariants matter

Without business rules, software may store technically valid but logically incorrect data.

For example:

```text
Student ID: S101
Course ID: C101
Status: Active
Course Capacity: 50
Current Enrolments: 72
```

If the university enforces a strict capacity limit, the system has violated a business rule.

Design should identify these conditions before implementation.

---

# 16. Abstraction Boundaries and System Scope 🚧

Not every external system should become part of our software.

Suppose our university platform uses an external payment gateway.

We may need to interact with it, but we do not necessarily need to implement the gateway itself.

This brings us to **system boundaries**.

## 16.1 What is a system boundary?

A system boundary defines what belongs inside the system being designed and what remains external.

Example:

```text
+------------------------------------------------+
|          UNIVERSITY MANAGEMENT SYSTEM          |
|                                                |
|  Student Management                            |
|  Course Management                             |
|  Enrolment Management                          |
|  Examination Management                        |
|  Notification Coordination                    |
|                                                |
+------------------------------------------------+
       |                    |
       v                    v
 External Payment       External Email
 Provider               Provider
```

The payment provider and email provider are outside our application's boundary.

Our application interacts with them through defined interfaces or APIs.

## 16.2 Why system boundaries matter

They help determine:

- What we must build.
- What we can reuse.
- Which dependencies are external.
- Where security controls are required.
- Which teams own which components.
- Which interfaces must be designed.

A poorly defined boundary often leads to duplicated work and unclear responsibilities.

---

# 17. UML and OOAD: How They Connect 📐

UML stands for **Unified Modeling Language**.

It is a standardised visual modelling language used to describe software systems.

UML is not a programming language.

It does not automatically generate a correct application merely because we draw a diagram.

Instead, UML helps us communicate and reason about system structure and behaviour.

### UML diagram categories

| Category | Examples | Purpose |
|---|---|---|
| Structural | Class, Object, Component, Package | Show system structure |
| Behavioural | Activity, State Machine, Use Case | Show behaviour |
| Interaction | Sequence, Communication | Show object interactions |

In this module, we are introducing UML as a design communication tool.

The detailed UML diagrams will be covered in Modules 32 and 33.

---

# 18. From Analysis Model to Design Model 🔄

Let's put everything together using our university platform.

## 18.1 Analysis model

At the analysis level, we identify concepts:

```text
Student
Faculty
Department
Course
Enrolment
Examination
AcademicRecord
```

We also identify important relationships and business rules.

## 18.2 Design model

At the design level, we refine these concepts into software responsibilities and collaborations.

```text
                 UNIVERSITY PLATFORM
                          |
           +--------------+--------------+
           |              |              |
           v              v              v
     StudentDomain   CourseDomain   FacultyDomain
           |              |              |
           +--------------+--------------+
                          |
                          v
                   EnrolmentService
                          |
           +--------------+--------------+
           |              |              |
           v              v              v
     StudentRepo     CourseRepo     EnrolmentRepo
                          |
                          v
                    Data Storage
```

This is a simplified conceptual design.

It demonstrates how analysis concepts can become software components, while implementation concerns such as persistence are introduced in the design model.

## 18.3 The complete transformation

```text
REAL-WORLD UNIVERSITY
          |
          v
    PROBLEM DOMAIN
          |
          v
   STAKEHOLDER ANALYSIS
          |
          v
  FUNCTIONAL REQUIREMENTS
          |
          v
 NONFUNCTIONAL REQUIREMENTS
          |
          v
     USE CASES
          |
          v
    DOMAIN CONCEPTS
          |
          v
   OBJECT-ORIENTED ANALYSIS
          |
          v
    RESPONSIBILITIES
          |
          v
   OBJECT-ORIENTED DESIGN
          |
          v
  CLASSES + INTERFACES + SERVICES
          |
          v
    UML + ARCHITECTURE
          |
          v
      IMPLEMENTATION
```

---

# 19. Multi-Language Engineering Perspective 🌐

OOAD is not limited to C++ or Java.

The concepts of requirements analysis, domain modelling, responsibilities and object collaboration apply across programming languages.

However, the implementation model differs.

Consider a simple domain concept: Student.

## 19.1 C++ representation

```cpp
#include <string>

class Student {
private:
    std::string name;
    std::string enrolmentNumber;

public:
    Student(std::string studentName, std::string id)
        : name(std::move(studentName)),
          enrolmentNumber(std::move(id)) {}

    const std::string& getName() const {
        return name;
    }
};
```

C++ allows explicit control over object lifetime, ownership and value semantics.

## 19.2 Java representation

```java
public class Student {
    private final String name;
    private final String enrolmentNumber;

    public Student(String name, String enrolmentNumber) {
        this.name = name;
        this.enrolmentNumber = enrolmentNumber;
    }

    public String getName() {
        return name;
    }
}
```

Java uses managed object references and a garbage-collected runtime.

## 19.3 Python representation

```python
class Student:
    def __init__(self, name: str, enrolment_number: str):
        self.name = name
        self.enrolment_number = enrolment_number

    def get_name(self) -> str:
        return self.name
```

Python uses dynamic object semantics and supports optional static type checking.

## 19.4 TypeScript representation

```typescript
class Student {
    constructor(
        public readonly name: string,
        public readonly enrolmentNumber: string
    ) {}
}
```

TypeScript adds static type checking to JavaScript and compiles to JavaScript.

### Important observation

The syntax differs, but the domain concept remains the same.

```text
          DOMAIN CONCEPT
              Student
                 |
      +----------+----------+
      |          |          |
      v          v          v
     C++        Java      Python
      |          |          |
      v          v          v
    Class      Class      Class
      |          |          |
      +----------+----------+
                 |
                 v
       SAME DOMAIN MEANING
```

**Design the domain correctly first; choose an implementation model appropriate to the target language.**

Do not assume every language needs the same class hierarchy.

Go may use structs and interfaces.

Rust may use structs, enums and traits.

Swift may use structures, classes and protocols.

JavaScript may use objects, prototypes and functions.

OOAD remains useful even when the target language is not conventionally class-oriented.

---

# 20. Practical Coding and Modelling Laboratory 🧪

The following laboratories gradually build your OOAD ability.

## Lab 01 — Identify the Problem Domain

**Scenario:** Library Management System.

Identify:

- Main entities.
- Stakeholders.
- Functional requirements.
- Nonfunctional requirements.

Expected output:

`LAB-01-PROBLEM-DOMAIN.md`

## Lab 02 — Requirement Classification

Classify at least 20 requirements into functional and nonfunctional categories.

Expected output:

`LAB-02-REQUIREMENTS.md`

## Lab 03 — Noun-Verb Analysis

Given a paragraph describing an e-commerce platform:

1. Identify nouns.
2. Identify verbs.
3. Generate candidate classes.
4. Identify candidate responsibilities.
5. Remove irrelevant concepts.

Expected output:

`LAB-03-NOUN-VERB-ANALYSIS.md`

## Lab 04 — Stakeholder Analysis

Analyse an online examination platform.

Identify students, teachers, administrators, examiners and system operators.

Expected output:

`LAB-04-STAKEHOLDERS.md`

## Lab 05 — Use Case Specification

Create a detailed use case for student registration.

Include:

- Actor.
- Goal.
- Preconditions.
- Trigger.
- Main flow.
- Alternative flow.
- Exceptions.
- Postconditions.

Expected output:

`LAB-05-USE-CASE.md`

## Lab 06 — Domain Model

Create a domain model for a banking system.

Include:

- Customer.
- Account.
- Transaction.
- Branch.
- Card.

Expected output:

`LAB-06-DOMAIN-MODEL.md`

## Lab 07 — Attributes and Responsibilities

Design candidate classes for an e-commerce system.

Identify their information and responsibilities.

Expected output:

`LAB-07-RESPONSIBILITIES.md`

## Lab 08 — Association Entity

Model:

- Students.
- Courses.
- Enrolments.

Give Enrolment its own attributes and rules.

Expected output:

`LAB-08-ASSOCIATION-ENTITY.md`

## Lab 09 — CRC Cards

Create CRC cards for:

- Student.
- Course.
- Enrolment.
- Faculty.
- NotificationService.

Expected output:

`LAB-09-CRC-CARDS.md`

## Lab 10 — Boundary, Control and Entity

Model an online examination workflow.

Identify boundary, control and entity responsibilities.

Expected output:

`LAB-10-BCE-MODEL.md`

## Lab 11 — Business Rules and Invariants

Model a banking withdrawal operation.

Identify preconditions, postconditions and invariants.

Expected output:

`LAB-11-BUSINESS-RULES.md`

## Lab 12 — Complete Mini OOAD Exercise

Design a small library management application from requirements to a validated domain model.

Expected output:

`LAB-12-LIBRARY-OOAD.md`

---

# 21. Problem-Solving Challenges 🧠🔥

These challenges test whether you can reason about unfamiliar requirements.

### Challenge 01 — Hospital Management

A hospital wants to manage:

- Doctors.
- Patients.
- Appointments.
- Prescriptions.
- Departments.
- Medical records.

Tasks:

1. Identify candidate classes.
2. Identify their responsibilities.
3. Identify important relationships.
4. Identify stakeholders.
5. Write five functional requirements.
6. Write five nonfunctional requirements.

### Challenge 02 — E-commerce Platform

A customer can place multiple orders.

An order can contain multiple products.

Each order item has its own quantity and price at purchase time.

Questions:

1. Why is a direct Customer-to-Product relationship insufficient?
2. What should an OrderItem represent?
3. Should OrderItem have its own identity?
4. Which object should manage order totals?
5. Which component should handle payment coordination?

### Challenge 03 — Banking System

A customer owns multiple accounts.

An account records deposits, withdrawals and transfers.

Tasks:

1. Identify the domain entities.
2. Model the Transaction concept.
3. Identify business invariants.
4. Identify responsibilities.
5. Explain which operations require coordinated state changes.

### Challenge 04 — AI Companion Platform

Design the analysis model for a personal AI assistant with:

- User profiles.
- Conversations.
- Messages.
- Memory.
- AI model providers.
- Voice services.
- Notification services.
- Tool integrations.

Tasks:

1. Identify domain entities.
2. Separate external systems from internal components.
3. Identify use cases.
4. Identify service responsibilities.
5. Identify important business rules.
6. Produce a domain model.

---

# 22. Professional Engineering Workflow 💼

OOAD is not only a classroom activity.

In professional software development, design decisions must be documented, discussed, reviewed and maintained.

Follow this workflow:

```text
        📥 TASK RECEIVED
               |
               v
       READ REQUIREMENTS
               |
               v
       CLARIFY AMBIGUITIES
               |
               v
       IDENTIFY STAKEHOLDERS
               |
               v
       ANALYSE DOMAIN
               |
               v
       CREATE DOMAIN MODEL
               |
               v
       ASSIGN RESPONSIBILITIES
               |
               v
       REVIEW DESIGN
               |
               v
       DOCUMENT DECISIONS
               |
               v
       PLAN IMPLEMENTATION
```

## 22.1 Requirements traceability

Every important design element should be connected to a requirement or justified design decision.

Example:

| Requirement ID | Requirement | Design Element |
|---|---|---|
| FR-001 | Register students | StudentRegistration workflow |
| FR-002 | Enrol students in courses | EnrolmentService |
| FR-003 | Publish results | ResultManagement component |
| NFR-001 | Protect academic records | Authentication and authorisation controls |
| NFR-002 | Maintainability | Modular component boundaries |

This is called requirements traceability.

It helps determine why a component exists and which requirements it supports.

## 22.2 Git and GitHub practice

For the project:

1. Create a feature branch.
2. Add the requirement specification.
3. Commit the domain model.
4. Add the use cases.
5. Add CRC cards.
6. Create a pull request.
7. Review the design.
8. Update documentation based on feedback.

Suggested branch:

```bash
git switch -c feature/stage-vi-ooa-domain-model
```

Suggested commits:

```bash
git add PROJECT_REQUIREMENTS.md
git commit -m "docs: add university system requirements"

git add DOMAIN_MODEL.md
git commit -m "docs: add university domain model"

git add CRC_CARDS.md
git commit -m "docs: document class responsibilities"
```

These commands assume the repository has already been initialised and the files have been prepared.

## 22.3 Design review checklist

Before approving a design, ask:

- Does the model represent the actual requirements?
- Are important entities missing?
- Are unnecessary entities present?
- Are responsibilities clearly assigned?
- Are relationships correct?
- Are business rules represented?
- Are external systems identified?
- Are system boundaries clear?
- Are dependencies justified?
- Can the design be tested?
- Can the design accommodate likely changes?

---

# 23. Industry Applications 🌍

OOAD is used in many software engineering domains.

| Industry | Example |
|---|---|
| Banking | Account, Customer, Transaction modelling |
| Healthcare | Patient, Doctor, Appointment modelling |
| E-commerce | Product, Cart, Order and Payment modelling |
| Education | Student, Course, Enrolment modelling |
| Transportation | Vehicle, Route, Reservation modelling |
| Enterprise Software | Employee, Department, Workflow modelling |
| AI Systems | Conversation, Memory, Model and Tool modelling |
| Operating Systems | Process, Thread, Resource and Device modelling |
| Gaming | Player, Entity, Inventory and Behaviour modelling |
| Cloud Platforms | Service, Tenant, Resource and Deployment modelling |

OOAD is particularly useful when the problem contains complex entities, relationships, rules and interactions.

For simple scripts, a complete OOAD process may be unnecessary.

The goal is not to add ceremony to every project.

The goal is to use the right level of modelling for the problem.

---

# 24. Common Beginner Mistakes 🚨

| Mistake | Why It Is Wrong | Better Approach |
|---|---|---|
| Every noun becomes a class | Many nouns are irrelevant or merely attributes | Evaluate candidate concepts |
| Every verb becomes a method | Some verbs describe external workflows or services | Assign responsibilities carefully |
| Starting coding immediately | Requirements may be misunderstood | Analyse before designing |
| Confusing OOA with OOD | Problem understanding and solution design differ | Maintain conceptual separation |
| Treating domain and database models as identical | They serve different purposes | Model each for its own objective |
| Creating one giant manager class | Responsibilities become overloaded | Distribute responsibilities |
| Putting every operation inside entities | Some workflows belong to application services | Separate domain and coordination responsibilities |
| Ignoring business rules | Software may accept invalid states | Identify invariants and constraints |
| Confusing association with ownership | A relationship does not imply lifecycle control | Model lifecycle semantics explicitly |
| Overengineering | Unnecessary abstractions increase complexity | Start with the simplest adequate model |
| Ignoring stakeholders | The design may solve the wrong problem | Validate requirements with stakeholders |
| Designing only for one language | Domain design becomes unnecessarily tied to syntax | Separate domain concepts from implementation details |

---

# 25. Mathematical and Logical Foundations 🧮

OOAD is not primarily a mathematics-heavy subject, but logical reasoning is essential.

Let's understand some useful foundations.

## 25.1 Sets and entities

Suppose:

\[
S = \{s_1,s_2,s_3\}
\]

represents a set of students.

And:

\[
C = \{c_1,c_2,c_3\}
\]

represents a set of courses.

An enrolment relationship can be represented as:

\[
E \subseteq S \times C
\]

This means enrolment records connect students with courses.

For example:

\[
E = \{(s_1,c_1),(s_1,c_2),(s_2,c_1)\}
\]

One student can be associated with multiple courses.

One course can be associated with multiple students.

## 25.2 Multiplicity

Multiplicity describes how many instances may participate in a relationship.

Examples:

- One department may have many faculty members.
- One student may have many enrolments.
- Each enrolment may refer to exactly one student.

Typical UML multiplicities:

| Notation | Meaning |
|---|---|
| `1` | Exactly one |
| `0..1` | Zero or one |
| `*` | Zero or more |
| `1..*` | One or more |
| `2..5` | Between two and five |

## 25.3 Preconditions and postconditions

A precondition must be true before an operation executes.

A postcondition describes what must be true after successful execution.

For example:

```text
Operation: enrol(student, course)

PRECONDITIONS:
- Student exists.
- Course exists.
- Student is eligible.
- Registration is open.

POSTCONDITIONS:
- An enrolment record exists.
- Its status is Active.
- The operation has been recorded.
```

## 25.4 State transition

An enrolment may move through several states.

```text
        PENDING
           |
           v
         ACTIVE
        /      \
       v        v
  WITHDRAWN   COMPLETED
```

This is a simplified state model.

The exact transitions must follow the university's rules.

---

# 26. Stage VI Project Assignment — Module 31 🏗️

## Assignment ID: `STAGE-VI-M31-A01`

### Assignment Name

University Management System — Object-Oriented Analysis.

### Objective

Analyse a university management requirement and produce a structured problem-domain model before beginning implementation.

### Scenario

A university wants a platform to manage students, faculty, departments, courses, enrolments, examinations and academic records.

### Requirements

Your system must support:

1. Student registration.
2. Faculty management.
3. Department management.
4. Course creation.
5. Student enrolment.
6. Faculty-course assignment.
7. Attendance management.
8. Examination management.
9. Result publication.
10. Academic record access.

### Required analysis

You must identify:

- Stakeholders.
- Functional requirements.
- Nonfunctional requirements.
- Use cases.
- Candidate domain entities.
- Attributes.
- Responsibilities.
- Collaborators.
- Relationships.
- Business rules.
- Invariants.
- System boundaries.

### Required deliverables

```text
STAGE-VI-M31-A01/
│
├── README.md
├── PROJECT_REQUIREMENTS.md
├── STAKEHOLDER_ANALYSIS.md
├── FUNCTIONAL_REQUIREMENTS.md
├── NONFUNCTIONAL_REQUIREMENTS.md
├── USE_CASES.md
├── DOMAIN_MODEL.md
├── ENTITY_RESPONSIBILITIES.md
├── CRC_CARDS.md
├── RELATIONSHIP_ANALYSIS.md
├── BUSINESS_RULES.md
├── SYSTEM_BOUNDARIES.md
├── DESIGN_ASSUMPTIONS.md
└── ANALYSIS_REVIEW.md
```

### Evaluation criteria

| Criterion | Weight |
|---|---:|
| Problem understanding | 10% |
| Stakeholder analysis | 10% |
| Requirements quality | 15% |
| Use case modelling | 10% |
| Domain modelling | 15% |
| Responsibilities and CRC cards | 15% |
| Relationship analysis | 10% |
| Business rules and invariants | 10% |
| Documentation quality | 5% |
| **Total** | **100%** |

### Completion condition

The assignment is complete when another developer can understand the problem domain and the expected system behaviour using your documentation without needing you to explain every decision verbally.

---

# 27. Advanced Engineering Challenge 🔥

## Challenge ID: `STAGE-VI-M31-C01`

### Challenge Name

Modelling a Modular AI Companion Platform.

### Scenario

Design the analysis model of an AI companion platform that supports:

- User identity.
- Conversations.
- Messages.
- Long-term memory.
- AI model providers.
- Voice interactions.
- Search services.
- Notification providers.
- Tool integrations.
- User preferences.

### Tasks

1. Identify the stakeholders.
2. Define the system boundary.
3. Identify internal and external entities.
4. Write functional requirements.
5. Write nonfunctional requirements.
6. Create major use cases.
7. Identify domain entities.
8. Assign responsibilities.
9. Create CRC cards.
10. Identify important relationships.
11. Define domain invariants.
12. Identify external integrations.
13. Explain which responsibilities belong to entities and which belong to services.
14. Identify major design assumptions.

### Advanced question

Suppose the platform supports multiple AI model providers.

Should the `Conversation` object directly communicate with every provider implementation?

Or should provider selection and communication be handled through a separate abstraction?

Explain your reasoning.

This question introduces design thinking that will become particularly important in Modules 24, 35, 37 and 41.

---

# 28. Technical Assessment 📝

Answer these questions without looking at the document.

### Section A — Fundamentals

1. Define Object-Oriented Analysis and Design.
2. Explain the difference between OOA and OOD.
3. What is a problem domain?
4. What is a stakeholder?
5. Differentiate functional and nonfunctional requirements.
6. What is a use case?
7. What is a domain model?
8. What is a candidate class?
9. Why should not every noun become a class?
10. What is a responsibility?

### Section B — Modelling

11. Explain association, aggregation and composition.
12. What is multiplicity?
13. What is generalisation?
14. What is dependency?
15. Explain entity, boundary and control objects.
16. What are CRC cards?
17. Explain the Information Expert principle.
18. What is an invariant?
19. What is a system boundary?
20. Differentiate a domain model from a database model.

### Section C — Engineering Application

21. Model a many-to-many Student-Course relationship.
22. Explain why Enrolment may need to become an independent entity.
23. Design the analysis model of a banking system.
24. Identify business rules for an examination system.
25. Explain how OOA leads to OOD.
26. Explain why a large manager class may be problematic.
27. Describe requirements traceability.
28. Explain why OOAD should not be tied to one programming language.
29. Describe the purpose of UML in software design.
30. Explain how to validate a domain model.

---

# 29. Professional Assessment 🤝

You must demonstrate that you can perform the work of a developer participating in a real design activity.

| Skill | Evidence |
|---|---|
| Requirement Analysis | Structured requirement documents |
| Stakeholder Understanding | Stakeholder matrix |
| Domain Modelling | Domain model |
| Responsibility Assignment | CRC cards |
| Use Case Design | Use case specifications |
| Business Rule Analysis | Invariant documentation |
| Design Communication | Review-ready documentation |
| Collaboration | GitHub pull request and review |
| Technical Reasoning | Justification of design decisions |

---

# 30. Mastery and Progress Tracker 📊

Track technical and professional progress independently.

| Learning Area | Status |
|---|---|
| Problem Domain | ⬜ Not Started |
| Stakeholder Analysis | ⬜ Not Started |
| Functional Requirements | ⬜ Not Started |
| Nonfunctional Requirements | ⬜ Not Started |
| Use Cases | ⬜ Not Started |
| Candidate Class Identification | ⬜ Not Started |
| Attributes and Responsibilities | ⬜ Not Started |
| Domain Modelling | ⬜ Not Started |
| OOA | ⬜ Not Started |
| OOD | ⬜ Not Started |
| Entity-Boundary-Control | ⬜ Not Started |
| CRC Cards | ⬜ Not Started |
| Business Rules | ⬜ Not Started |
| Invariants | ⬜ Not Started |
| System Boundaries | ⬜ Not Started |
| Multi-Language Understanding | ⬜ Not Started |
| Professional Documentation | ⬜ Not Started |
| Assignment | ⬜ Not Started |
| Engineering Challenge | ⬜ Not Started |

## Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Analysis Exercises Completed |
| L3 | Independent Domain Model Produced |
| L4 | Complex Problem Modelled |
| L5 | Design Decisions Defended Professionally |

Do not mark a topic complete merely because you have read it.

Demonstrate it through an exercise, design document or implementation.

---

# 31. Completion Criteria 🎓

You can consider Module 31 complete when you can:

- [ ] Explain OOAD using your own words.
- [ ] Distinguish analysis from design.
- [ ] Understand a new problem domain.
- [ ] Identify relevant stakeholders.
- [ ] Write functional requirements.
- [ ] Write nonfunctional requirements.
- [ ] Develop use cases.
- [ ] Identify candidate classes.
- [ ] Identify attributes and responsibilities.
- [ ] Build a domain model.
- [ ] Understand object relationships.
- [ ] Identify entity, boundary and control roles.
- [ ] Prepare CRC cards.
- [ ] Identify business rules.
- [ ] Define invariants.
- [ ] Establish system boundaries.
- [ ] Trace requirements to design elements.
- [ ] Complete `STAGE-VI-M31-A01`.
- [ ] Present your analysis to another developer.
- [ ] Defend important modelling decisions.

---

# 32. Recommended Learning Resources 📖

Use official specifications and documentation when exploring implementation details.

- UML specification: https://www.omg.org/spec/UML/
- OMG standards: https://www.omg.org/spec/
- ISO/IEC/IEEE software life-cycle standards: https://www.iso.org/
- PlantUML documentation: https://plantuml.com/
- Mermaid documentation: https://mermaid.js.org/
- diagrams.net: https://www.diagrams.net/

For OOAD, UML and software architecture, also study established textbooks and case studies. Tool documentation alone cannot teach sound design judgement.

---

# 33. The Final Mental Model 🧠

Let's compress the entire module into one mental picture.

Imagine receiving a task from a software company.

You do not immediately write code.

You first understand the problem.

You identify the people involved.

You discover the requirements.

You find the important domain concepts.

You decide what those concepts know and do.

You identify how they collaborate.

You define the business rules.

You create a model that communicates your understanding.

Then you transform that analysis into a software design.

```text
       🧠 UNDERSTAND
       What is the problem?
              |
              v
       👥 IDENTIFY
       Who is involved?
              |
              v
       📋 ANALYSE
       What is required?
              |
              v
       🔍 DISCOVER
       What concepts exist?
              |
              v
       🧩 ORGANISE
       Who owns which responsibility?
              |
              v
       🔗 CONNECT
       How do objects relate?
              |
              v
       ⚖️ VALIDATE
       What rules must always hold?
              |
              v
       📐 DESIGN
       How should software be organised?
              |
              v
       💻 IMPLEMENT
       Build the actual system.
```

## Golden Rules of Module 31 🏆

1. Never confuse a real-world concept with its software representation.
2. Understand the problem before designing the solution.
3. Requirements describe expected system behaviour and constraints.
4. Not every noun deserves a class.
5. Not every verb deserves a method.
6. Every class should have meaningful responsibilities.
7. Relationships must represent actual domain semantics.
8. Business rules should be identified before implementation.
9. A domain model is not automatically a database schema.
10. OOA and OOD are related but distinct activities.
11. Good design separates responsibilities without creating unnecessary complexity.
12. Design decisions should be explainable and reviewable.

---

# 34. Module Status 🚀

| Item | Status |
|---|---|
| Conceptual Foundations | Documentation Complete |
| Requirements Engineering | Documentation Complete |
| Stakeholder Analysis | Documentation Complete |
| Use Case Modelling | Documentation Complete |
| Domain Modelling | Documentation Complete |
| Object-Oriented Analysis | Documentation Complete |
| Object-Oriented Design | Documentation Complete |
| CRC and Responsibility Assignment | Documentation Complete |
| Multi-Language Perspective | Documentation Complete |
| Professional Workflow | Documentation Complete |
| Practical Labs | Pending Execution |
| Stage VI Project Assignment | Pending Execution |
| Advanced Engineering Challenge | Pending Execution |
| Mastery Assessment | Pending Execution |

**Next Module: Module 32 — UML Class and Object Diagrams** 📐

In the next module, we will learn to convert our understanding of classes, objects and relationships into formal UML structural diagrams, including visibility, multiplicity, inheritance, association, aggregation and composition.

**Remember:** A good programmer knows how to write code. A good software engineer first understands what deserves to be built and why. 🧠💻
