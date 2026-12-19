# Module 05 — Object-Oriented Analysis and Problem Modelling 🧠

![Module](https://img.shields.io/badge/Module-05-9b72cf)
![Stage](https://img.shields.io/badge/Stage-I%20%7C%20Foundations-e8a0bf)
![Focus](https://img.shields.io/badge/Focus-Analysis%20%26%20Modelling-6c9bcf)
![Training](https://img.shields.io/badge/Training-Technical%20%2B%20Professional-7b9acc)

> **Core philosophy:** Before building software, understand the problem, identify the people and entities involved, discover their responsibilities, define their relationships and design a model that accurately represents the required system. 🚀

---

# 01. Module Introduction and Learning Objectives 🎯

## 1.1 The problem with immediately writing code 😭

Imagine your college principal gives you this requirement:

> Develop a University Management System that manages students, faculty, departments, courses and academic records. 🎓

You open VS Code, create `main.cpp` and immediately start writing:

```cpp
class Student {};
class Teacher {};
class Course {};
```

But wait. 🤨

How did you decide these classes were necessary?

What information should they contain?

Can a student register for multiple courses?

Can one faculty member teach multiple courses?

Can a department contain multiple faculty members?

Who is allowed to modify examination marks?

What happens when a student leaves the university?

You cannot answer these questions merely by knowing C++ syntax.

You need to understand the actual problem first.

This is the purpose of Object-Oriented Analysis and Problem Modelling.

## 1.2 What is Object-Oriented Analysis?

Object-Oriented Analysis (OOA) is the process of examining a problem domain to identify its important objects, concepts, responsibilities, relationships and requirements.

In simpler language:

**OOA means understanding what the software needs to represent and what it needs to accomplish.** 🧠

## 1.3 What is Object-Oriented Design?

Object-Oriented Design (OOD) takes the understanding developed during analysis and turns it into a software design.

It determines:

- Which classes should exist.
- What attributes they should contain.
- What operations they should provide.
- How they should communicate.
- What relationships should connect them.
- How responsibilities should be distributed.

### OOA versus OOD

| Object-Oriented Analysis | Object-Oriented Design |
|---|---|
| Understands the problem | Designs the solution |
| Identifies domain concepts | Defines software classes |
| Studies requirements | Defines interfaces and operations |
| Identifies responsibilities | Assigns responsibilities |
| Understands relationships | Designs class relationships |
| Focuses on WHAT | Focuses on HOW |

**Memory trick:** OOA discovers the world; OOD designs the software representation of that world. 🌍

## 1.4 Learning objectives

By completing this module, you should be able to:

### Technical objectives 💻

1. Understand OOA and OOD.
2. Identify objects and entities in a problem.
3. Identify object attributes.
4. Identify object behaviours and operations.
5. Assign responsibilities to objects.
6. Identify relationships between objects.
7. Understand association.
8. Understand aggregation.
9. Understand composition.
10. Understand inheritance relationships.
11. Identify system boundaries.
12. Understand domain modelling.
13. Create basic UML diagrams.
14. Develop a domain model.
15. Translate requirements into an initial object-oriented design.

### Professional objectives 🧑🏻‍💻

1. Understand stakeholder requirements.
2. Conduct basic requirement analysis.
3. Identify functional requirements.
4. Identify non-functional requirements.
5. Document software requirements.
6. Identify missing or ambiguous requirements.
7. Prioritise features.
8. Define project scope.
9. Create design documentation.
10. Explain and defend design decisions.

---

# 02. Prerequisites and Knowledge Connections 🔗

Let's connect everything we've learned.

| Previous module | What we learned | Connection to Module 05 |
|---|---|---|
| Module 01 | Introduction to OOP | Why object-oriented modelling exists |
| Module 02 | Programming paradigms | Choosing an appropriate programming approach |
| Module 03 | Objects, identity, state and behaviour | Identifying domain objects |
| Module 04 | Four pillars of OOP | Designing object responsibilities and relationships |

You already know what an object is.

Now we need to learn how to discover which objects should exist in a real software system.

---

# 03. Real-World Problem and Industry Context 🌍

## 3.1 Software engineering starts with a problem

Consider an online shopping application. 🛒

What does it need?

- Customers.
- Products.
- Shopping carts.
- Orders.
- Payments.
- Delivery information.

These are concepts from the real-world problem domain.

The software needs to represent and manage them.

Now consider the relationships:

```text
Customer places Order.

Order contains Products.

Order has Payment information.

Order has Delivery information.
```

Notice something important.

We haven't written any code yet.

But we are already discovering the structure of the application.

That's problem modelling.

## 3.2 What is a problem domain?

A problem domain is the real-world subject area or environment that the software is intended to address.

Examples:

| Application | Problem domain |
|---|---|
| Banking application | Banking and financial transactions |
| University system | Education and academic administration |
| Hospital system | Healthcare administration |
| Shopping application | Retail and commerce |
| Railway reservation | Transportation and ticketing |
| Android device manager | Mobile device management |

The problem domain provides the concepts that guide the software model.

## 3.3 Why do companies perform requirement analysis?

Imagine spending three months developing a feature only to discover that the client wanted something completely different.

Painful. Very painful. 😭

Requirement analysis helps prevent:

- Misunderstood expectations.
- Missing functionality.
- Unnecessary features.
- Expensive redesign.
- Incorrect business rules.
- Communication failures.

**Professional principle:** Building the wrong software perfectly is still building the wrong software.

---

# 04. Conceptual Foundations 📚

# 4.1 Understanding stakeholders 👥

A stakeholder is a person, group or organisation that can affect a software project or is affected by it.

Consider our university system.

Potential stakeholders:

- Students.
- Faculty members.
- Department heads.
- Administrators.
- Examination authorities.
- University management.
- Technical support staff.

Different stakeholders have different expectations.

### Stakeholder requirement example

| Stakeholder | Requirement |
|---|---|
| Student | View registered courses |
| Faculty | Manage assigned courses |
| Administrator | Manage student records |
| Examination authority | Publish examination results |
| Department head | View department information |

A software engineer must understand these different perspectives.

## 4.1.1 Stakeholder versus user

A user directly interacts with a system.

A stakeholder may influence or be affected by the system without directly using it.

For example, a university regulator may be a stakeholder even if they never log into the university application.

---

# 4.2 Understanding requirements 📋

A requirement describes something that a system must provide or satisfy.

Requirements are commonly divided into two major categories.

## 4.2.1 Functional requirements

Functional requirements describe what a system must do.

Examples:

- Register students.
- Add faculty members.
- Create courses.
- Enrol students in courses.
- Record examination marks.
- Generate academic reports.

Think of them as the system's responsibilities.

## 4.2.2 Non-functional requirements

Non-functional requirements describe qualities, constraints or conditions under which a system must operate.

Examples:

- Security.
- Reliability.
- Performance.
- Maintainability.
- Availability.
- Usability.
- Scalability.

### Comparison

| Functional requirement | Non-functional requirement |
|---|---|
| Describes system behaviour | Describes system qualities or constraints |
| What should the system do? | How well or under what conditions should it work? |
| Register a student | Protect student information |
| Generate a result | Generate results within a specified response time |
| Manage courses | Support the expected number of concurrent users |

### Important distinction

A requirement such as:

> The system should load a student's result within two seconds under the specified workload.

Contains a measurable performance target.

A requirement such as:

> The system should be fast.

Is too vague to verify properly.

Professional requirements should be clear and testable.

---

# 4.3 Understanding entities and objects 📦

Now we reach one of the most important parts of the module.

What is an entity?

An entity is a distinguishable concept or thing that matters within the problem domain.

In a university system, examples include:

- Student.
- Faculty.
- Department.
- Course.
- Examination.
- Result.

These concepts may become classes or other software structures during design.

### Entity discovery

Consider this sentence:

> A student registers for a course offered by a department.

Extract the important nouns:

```text
Student
Course
Department
```

These are candidate domain entities.

Now extract the actions:

```text
registers
offered
```

These suggest possible relationships and responsibilities.

### Visualisation

```text
       REAL-WORLD REQUIREMENT
                 |
                 v
      "Student registers for
       a course offered by
          a department."
                 |
        +--------+--------+
        |                 |
        v                 v
      NOUNS              ACTIONS
        |                 |
        v                 v
    Candidate         Candidate
     Entities        Relationships
        |                 |
        +--------+--------+
                 |
                 v
            DOMAIN MODEL
```

### Important warning ⚠️

Not every noun becomes a class.

For example:

> The student registers online.

The word "online" does not automatically mean you need an `Online` class.

You must understand whether a concept has independent identity, state, behaviour or domain significance.

---

# 4.4 Attributes — What does an object know? 🧾

An attribute represents information associated with an object.

Consider a student.

What information describes a student?

- Student ID.
- Name.
- Email.
- Date of birth.
- Registration status.

These can become attributes.

Example:

```cpp
class Student {
private:
    int studentId;
    std::string name;
    std::string email;
};
```

### Attribute discovery

Ask:

1. What information describes this entity?
2. Which information must be stored?
3. Which information can be calculated?
4. Which information is required to identify the entity?
5. Which information is sensitive?

### Example

| Entity | Possible attributes |
|---|---|
| Student | ID, name, email |
| Faculty | ID, name, designation |
| Department | ID, name, location |
| Course | Code, title, credits |
| Examination | ID, date, type |

Attributes should represent meaningful domain information, not arbitrary implementation details.

---

# 4.5 Behaviour and operations — What can an object do? ⚙️

Behaviour represents actions an object performs or operations it supports.

For example:

A student may:

- Register for a course.
- Withdraw from a course.
- View results.

A course may:

- Add an enrolment.
- Remove an enrolment.
- Display course information.

Example:

```cpp
class Student {
public:
    void registerCourse();
    void withdrawCourse();
    void viewResults();
};
```

### Attribute versus behaviour

| Attribute | Behaviour |
|---|---|
| Represents information | Represents an operation |
| Name | registerCourse() |
| Age | updateProfile() |
| Balance | withdraw() |
| Battery percentage | charge() |

### Brain trick 🧠

Ask:

- What does this object KNOW? → Attributes.
- What can this object DO? → Behaviours.

---

# 4.6 Responsibilities — What should an object be responsible for? 🎯

This is where software design starts becoming interesting.

A responsibility describes what an object is expected to know, do or guarantee.

Consider a `BankAccount`.

Possible responsibilities:

- Maintain its balance.
- Accept valid deposits.
- Process valid withdrawals.
- Provide balance information.

Should the bank account itself generate the entire bank's monthly financial report?

Probably not.

That responsibility may belong to a separate reporting component.

### Responsibility assignment

```text
              BANKING SYSTEM
                    |
          +---------+---------+
          |         |         |
          v         v         v
       Account   Customer   Report
          |         |         |
          v         v         v
       Balance    Profile   Reporting
       Deposits   Details   Generation
       Withdrawals
```

Each component has a meaningful role.

## 4.6.1 High cohesion

Cohesion describes how strongly the responsibilities within a component relate to each other.

High cohesion means a component's responsibilities are closely related.

For example:

A `Student` class managing student identity and student-specific information has a coherent responsibility.

A `Student` class that also sends emails, processes payments, manages university servers and generates payroll has poor cohesion.

## 4.6.2 Low coupling

Coupling describes the degree of dependency between software components.

Low coupling means components depend less heavily on one another's internal details.

A well-designed application aims for:

- High cohesion.
- Low coupling.

We will study these ideas more deeply in Module 35.

---

# 4.7 System boundaries 🚧

A system boundary defines what is included within the system and what belongs outside it.

Imagine a university management application.

Inside its boundary:

- Student registration.
- Course management.
- Faculty records.
- Examination records.

Outside its boundary might be:

- An external payment gateway.
- An external email delivery service.
- A third-party identity provider.

### Visualisation

```text
       EXTERNAL ENVIRONMENT

      +-----------------------+
      |                       |
      |   UNIVERSITY SYSTEM   |
      |                       |
      |  +-----------------+  |
      |  | Student Module  |  |
      |  +-----------------+  |
      |                       |
      |  +-----------------+  |
      |  | Course Module   |  |
      |  +-----------------+  |
      |                       |
      |  +-----------------+  |
      |  | Result Module   |  |
      |  +-----------------+  |
      |                       |
      +-----------------------+
                |
                v
        External Services
```

A boundary helps clarify responsibilities and integration requirements.

---

# 4.8 Object relationships 🔗

Objects rarely exist in complete isolation.

A student interacts with courses.

A faculty member belongs to a department.

An order contains products.

A car contains an engine.

We need ways to describe these relationships.

The major relationships introduced here are:

1. Association.
2. Aggregation.
3. Composition.
4. Inheritance.

---

## 4.8.1 Association

Association represents a relationship between independent objects.

Example:

```text
Student -------- Course
```

A student registers for a course.

Neither entity must own the lifecycle of the other.

### Code example

```cpp
class Course;

class Student {
public:
    void registerCourse(const Course& course);
};

class Course {
public:
    std::string courseName;
};
```

This is only an illustrative interface; a complete enrolment implementation would also need to represent and validate the relationship.

### UML notation

Association is commonly represented by a solid line.

```text
Student ---------------- Course
```

---

## 4.8.2 Aggregation

Aggregation is a whole-part relationship in which the parts can exist independently of the whole.

Example:

```text
Department ◇------ Faculty
```

A department has faculty members.

Faculty members can still exist as entities independently of a particular department.

The hollow diamond is placed near the whole.

### Example

```text
       DEPARTMENT
            ◇
            |
            |
          FACULTY
```

Aggregation represents a relatively weak ownership relationship.

---

## 4.8.3 Composition

Composition is a stronger whole-part relationship.

The part's lifecycle is conceptually controlled by the whole in the domain model.

Example:

```text
House ◆------ Room
```

A room is modelled as a component of a particular house.

The filled diamond is placed near the whole.

### Visualisation

```text
             HOUSE
               ◆
               |
          +----+----+
          |         |
          v         v
        ROOM      ROOM
```

**Important:** Composition is a modelling relationship, not a universal claim that the programming language automatically destroys every part whenever the whole is destroyed.

Actual lifecycle behaviour depends on the implementation and domain requirements.

### C++ example

```cpp
#include <iostream>
#include <string>

class Room {
private:
    std::string name;

public:
    explicit Room(std::string roomName)
        : name(std::move(roomName)) {}

    void show() const {
        std::cout << name << '\n';
    }
};

class House {
private:
    Room bedroom{"Bedroom"};
    Room kitchen{"Kitchen"};

public:
    void showRooms() const {
        bedroom.show();
        kitchen.show();
    }
};

int main() {
    House house;
    house.showRooms();
}
```

The `Room` objects are stored as members of the `House` object.

Their lifetimes are tied to the containing `House` object's lifetime in this implementation.

---

## 4.8.4 Inheritance

Inheritance represents a specialised type relationship.

Example:

```text
       Vehicle
          ▲
          |
         Car
```

A car is a vehicle.

This is an IS-A relationship.

```cpp
class Vehicle {};

class Car : public Vehicle {};
```

### Relationship comparison

| Relationship | Meaning | Example |
|---|---|---|
| Association | Objects are related | Student and Course |
| Aggregation | Whole has independently existing parts | Department and Faculty |
| Composition | Whole strongly owns parts | House and Room |
| Inheritance | One type is a specialised form of another | Car and Vehicle |

### Memory trick 💗

- Association = Connected.
- Aggregation = Has parts.
- Composition = Strongly owns parts.
- Inheritance = Is a type of.

---

# 4.9 Multiplicity and cardinality 🔢

A relationship may connect one object to one or multiple objects.

Multiplicity describes how many instances can participate in a relationship.

Common UML multiplicities:

| Notation | Meaning |
|---|---|
| `1` | Exactly one |
| `0..1` | Zero or one |
| `0..*` | Zero or many |
| `1..*` | One or many |
| `2..5` | Between two and five |

### Example

A department may have multiple faculty members.

```text
Department 1 -------- 0..* Faculty
```

A course may have multiple enrolled students.

```text
Course 1 -------- 0..* Student
```

But these multiplicities must come from actual requirements.

Do not invent cardinalities simply because they look convenient.

---

# 4.10 Domain modelling 🧩

A domain model is a conceptual representation of important concepts in a problem domain and the relationships between them.

It helps the engineering team understand the system before implementation.

Consider:

```text
University
    |
    +---- Department
    |         |
    |         +---- Faculty
    |
    +---- Student
    |
    +---- Course
              |
              +---- Enrolment
```

This is an introductory conceptual model.

A real system may require additional entities and relationships.

## Why introduce an Enrolment entity?

Consider the relationship:

```text
Student registers for Course.
```

A student can register for multiple courses.

A course can have multiple students.

This is a many-to-many relationship.

But what if we also need to store:

- Registration date.
- Semester.
- Enrolment status.
- Grade.

These attributes belong to the relationship itself.

We can represent that relationship as a separate entity called `Enrolment`.

### Improved model

```text
Student 1 -------- 0..* Enrolment
                         |
                         |
                    0..* Course
```

A more precise interpretation:

- Each enrolment belongs to one student.
- Each enrolment refers to one course.
- A student may have multiple enrolments.
- A course may have multiple enrolments.

This is a major modelling insight.

**Sometimes a relationship needs its own object.** 🧠

---

# 4.11 Use cases — What should users be able to accomplish? 🎯

A use case describes a goal or interaction that an actor performs with a system.

Example:

Actor: Student.

Use case: Register for a course.

### Simple scenario

1. Student logs into the system.
2. Student views available courses.
3. Student selects a course.
4. System checks registration rules.
5. System creates an enrolment.
6. System confirms registration.

This describes an interaction without committing to a specific programming language.

### Use case diagram concept

```text
             +------------------------+
             |  UNIVERSITY SYSTEM     |
             |                        |
 Student ----|---- Register Course    |
             |                        |
 Student ----|---- View Results       |
             |                        |
 Faculty ----|---- Manage Results     |
             |                        |
 Admin ------|---- Manage Students    |
             |                        |
             +------------------------+
```

The rectangle represents the system boundary.

The actors are external participants.

The use cases represent goals supported by the system.

---

# 4.12 UML — Unified Modeling Language 📐

UML stands for Unified Modeling Language.

It is a standard visual modelling language used to describe and communicate software systems.

UML provides different diagram types for different perspectives.

Examples:

| Diagram | Purpose |
|---|---|
| Class diagram | Structure of classes and relationships |
| Object diagram | Snapshot of objects and links |
| Use case diagram | Actors and system functionality |
| Sequence diagram | Interactions over time |
| Activity diagram | Workflow and activities |
| State machine diagram | Object states and transitions |

We will study UML diagrams in detail in Modules 32 and 33.

For now, focus on understanding the class diagram.

## 4.12.1 UML class diagram structure

A UML class is commonly represented using three compartments.

```text
+---------------------------+
|          Student          |
+---------------------------+
| - studentId: int          |
| - name: String            |
| - email: String           |
+---------------------------+
| + registerCourse(): void  |
| + viewResults(): void     |
+---------------------------+
```

The compartments represent:

1. Class name.
2. Attributes.
3. Operations.

### UML visibility symbols

| Symbol | Meaning |
|---|---|
| `+` | Public |
| `-` | Private |
| `#` | Protected |
| `~` | Package visibility |

These are UML visibility symbols, not programming-language keywords.

---

# 05. Mathematical and Logical Foundations 🧮

## 5.1 Entity identification as classification

Suppose we have a collection of domain concepts:

```text
Student
Course
Department
Faculty
Registration
Email
```

We need to determine which concepts belong in our model.

A simple conceptual classification:

```text
Domain Entity:
Student, Course, Department, Faculty, Registration

Supporting Concept:
Email
```

But this classification depends on requirements.

An email address may be a simple value attribute in one application and a separately managed entity in another.

The modelling decision depends on domain significance.

## 5.2 Relationships as sets

Suppose:

```text
Students = {S1, S2, S3}

Courses = {C1, C2}
```

An enrolment relationship can be represented as:

```text
Enrolments = {
    (S1, C1),
    (S1, C2),
    (S2, C1),
    (S3, C2)
}
```

This means:

- S1 is enrolled in C1 and C2.
- S2 is enrolled in C1.
- S3 is enrolled in C2.

This is a mathematical representation of a many-to-many relationship.

## 5.3 Functional requirements as predicates

Consider:

```text
A student may register for a course
only when registration is open.
```

We can represent this logically:

```text
Register(student, course)
    is permitted only if
RegistrationOpen(course) = true
```

This is an example of converting natural-language requirements into logical rules.

## 5.4 Object responsibility as input-output behaviour

Consider:

```text
withdrawCourse(student, course)
```

The operation may:

- Accept a student and course.
- Verify enrolment.
- Check withdrawal eligibility.
- Update enrolment status.
- Return a result.

This helps us understand the operation's responsibility and contract.

---

# 06. Internal Working and Architecture ⚙️

## 6.1 From requirements to software architecture

Let's trace the complete journey.

```text
       BUSINESS PROBLEM
              |
              v
       STAKEHOLDER ANALYSIS
              |
              v
        REQUIREMENTS
              |
              v
       DOMAIN DISCOVERY
              |
              v
      ENTITY IDENTIFICATION
              |
              v
    ATTRIBUTE IDENTIFICATION
              |
              v
   RESPONSIBILITY ASSIGNMENT
              |
              v
    RELATIONSHIP MODELLING
              |
              v
       UML REPRESENTATION
              |
              v
       OBJECT DESIGN
              |
              v
      IMPLEMENTATION PLAN
```

Each stage reduces uncertainty.

## 6.2 Analysis model versus design model

An analysis model describes the problem domain.

A design model introduces implementation-oriented decisions.

Example:

### Analysis perspective

```text
Student registers for Course.
```

### Design perspective

```cpp
class EnrolmentService {
public:
    RegistrationResult registerStudent(
        StudentId student,
        CourseId course
    );
};
```

The analysis describes the required relationship.

The design describes a possible software responsibility.

These are related but not identical.

## 6.3 Why not place everything inside one class?

Imagine:

```cpp
class University {
public:
    void registerStudent();
    void manageFaculty();
    void processPayment();
    void generateResults();
    void sendEmails();
    void manageCourses();
    void createReports();
};
```

This class has too many unrelated responsibilities.

A better design distributes responsibilities across appropriate components.

For example:

```text
University System
       |
       +---- StudentService
       |
       +---- CourseService
       |
       +---- FacultyService
       |
       +---- ExaminationService
       |
       +---- NotificationService
```

This is an introductory modular design model.

The exact architecture depends on project scale and requirements.

---

# 07. Multi-Language Concept Comparison 🌐

Object-oriented analysis is not restricted to one programming language.

The same domain model can be implemented in different languages.

Consider the conceptual entity:

```text
Student
- ID
- Name
- Email
```

### C++

```cpp
class Student {
private:
    int id;
    std::string name;
    std::string email;
};
```

### Java

```java
class Student {
    private int id;
    private String name;
    private String email;
}
```

### Python

```python
class Student:
    def __init__(self, student_id, name, email):
        self.student_id = student_id
        self.name = name
        self.email = email
```

### TypeScript

```typescript
class Student {
    constructor(
        private id: number,
        private name: string,
        private email: string
    ) {}
}
```

Notice that the domain concept remains the same.

The language-specific implementation changes.

### Comparative insight

| Concern | C++ | Java | Python | TypeScript |
|---|---|---|---|---|
| Class modelling | Classes and structs | Classes | Classes | Classes |
| Access control | Public/private/protected | Access modifiers | Mostly conventions and properties | Access modifiers |
| Interfaces | Abstract classes and design contracts | Native interfaces | Protocols and ABCs | Native interfaces |
| Memory model | Explicit lifetime and ownership tools | Garbage collection | Automatic memory management | JavaScript runtime memory management |
| Type checking | Static | Static | Dynamic | Static checking with runtime JavaScript |

---

# 08. Language-Specific Implementation Laboratory 💻

## Lab 01 — Convert a requirement into entities

Requirement:

> A library allows members to borrow books and return them.

Identify:

```text
Member
Book
Loan
```

Possible attributes:

```text
Member:
- memberId
- name

Book:
- bookId
- title

Loan:
- loanId
- issueDate
- dueDate
- returnDate
```

Possible operations:

```text
Member:
- borrowBook()
- returnBook()

Book:
- checkAvailability()

Loan:
- calculateOverdueDays()
```

Discuss whether each operation belongs in the identified class or a separate service.

## Lab 02 — Build a C++ domain model

```cpp
#include <string>
#include <vector>

class Student {
private:
    int id;
    std::string name;

public:
    Student(int studentId, std::string studentName)
        : id(studentId), name(std::move(studentName)) {}

    int getId() const {
        return id;
    }

    const std::string& getName() const {
        return name;
    }
};

class Course {
private:
    std::string code;
    std::string title;

public:
    Course(std::string courseCode, std::string courseTitle)
        : code(std::move(courseCode)),
          title(std::move(courseTitle)) {}
};

class Enrolment {
private:
    int studentId;
    std::string courseCode;
    std::string status;

public:
    Enrolment(int student,
              std::string course,
              std::string enrolmentStatus)
        : studentId(student),
          courseCode(std::move(course)),
          status(std::move(enrolmentStatus)) {}
};
```

This is an initial domain-model implementation.

A production system would need stronger identifiers, validation, relationship management and persistence.

## Lab 03 — Python domain model

```python
class Student:
    def __init__(self, student_id, name):
        self.student_id = student_id
        self.name = name


class Course:
    def __init__(self, course_code, title):
        self.course_code = course_code
        self.title = title


class Enrolment:
    def __init__(self, student, course, status):
        self.student = student
        self.course = course
        self.status = status
```

The relationship is represented using object references.

---

# 09. Visualisation and Worked Examples 🎨

## 9.1 The software engineer's detective board 🕵️

Imagine you are investigating a software problem.

You receive a requirement document.

Your job is to extract information.

```text
              REQUIREMENT DOCUMENT
                       |
                       v
                FIND THE ACTORS
                       |
                       v
                FIND THE NOUNS
                       |
                       v
                FIND THE VERBS
                       |
                       v
             IDENTIFY RESPONSIBILITIES
                       |
                       v
              CONNECT RELATIONSHIPS
                       |
                       v
                CREATE THE MODEL
```

Nouns help discover candidate entities.

Verbs help discover actions and relationships.

But this is only a discovery technique, not an automatic rule that every noun becomes a class.

## 9.2 Interactive domain modelling laboratory 🧩

Use this mini laboratory to practise identifying entities, attributes, responsibilities and relationships from a university requirement.







---

# 10. Practical Coding Laboratory 🧪

## Lab 01 — Requirement extraction

Read:

> A hospital allows patients to book appointments with doctors. Doctors belong to departments. Patients can view their appointment history.

Identify:

- Stakeholders.
- Functional requirements.
- Non-functional requirements.
- Entities.
- Attributes.
- Operations.
- Relationships.

## Lab 02 — Design a library model

Identify:

```text
Library
Book
Member
Loan
Librarian
```

Determine:

- Which entities have independent identity?
- Which relationships are associations?
- Which entities should own other entities?
- Does the loan relationship require its own entity?

## Lab 03 — Implement the model

Implement your library model in C++20 and Python.

Focus on representing the domain correctly before adding databases or user interfaces.

## Lab 04 — UML practice

Draw:

1. A class diagram.
2. A use case diagram.
3. An object diagram.

Use a simple university or library system.

---

# 11. Problem-Solving and Optimisation 🧩

## 11.1 A repeatable modelling process

When you receive an unfamiliar requirement, follow this process.

### Step 1 — Understand the problem

Ask:

- What is the system supposed to achieve?
- Who needs it?
- What problems does it solve?

### Step 2 — Identify stakeholders

List everyone affected by the system.

### Step 3 — Extract requirements

Separate functional and non-functional requirements.

### Step 4 — Identify domain entities

Discover the important concepts.

### Step 5 — Identify attributes

Determine what information each entity needs.

### Step 6 — Identify behaviours

Determine what operations are required.

### Step 7 — Assign responsibilities

Make sure every responsibility belongs somewhere sensible.

### Step 8 — Discover relationships

Identify association, aggregation, composition and inheritance where appropriate.

### Step 9 — Model the system

Create diagrams and written documentation.

### Step 10 — Validate the design

Check whether the model actually satisfies the requirements.

## 11.2 Common modelling mistakes 🚫

| Mistake | Why it is problematic |
|---|---|
| Every noun becomes a class | Produces unnecessary entities |
| Every shared attribute causes inheritance | Creates incorrect type relationships |
| One class manages everything | Creates low cohesion |
| Relationships are ignored | Produces incomplete domain models |
| Requirements are vague | Makes validation difficult |
| Multiplicity is guessed | Creates incorrect constraints |
| Implementation begins too early | Can cause expensive redesign |

---

# 12. Requirements and Design Exercise 📋

## Project: University Management System

### Project ID

`STAGE-I-P01`

### Business problem

The university wants a system to manage students, faculty, departments, courses and academic activities.

## 12.1 Stakeholder identification

| Stakeholder | Primary concern |
|---|---|
| Student | Academic information |
| Faculty | Teaching and academic records |
| Administrator | University records |
| Department head | Department operations |
| Examination authority | Examination results |

## 12.2 Functional requirements

| ID | Requirement |
|---|---|
| FR-01 | Register students |
| FR-02 | Maintain faculty records |
| FR-03 | Manage departments |
| FR-04 | Create and manage courses |
| FR-05 | Associate students with courses |
| FR-06 | Associate faculty with departments |
| FR-07 | Maintain academic information |
| FR-08 | Provide academic record access |

## 12.3 Non-functional requirements

| ID | Requirement |
|---|---|
| NFR-01 | Protect sensitive student information |
| NFR-02 | Maintain data consistency |
| NFR-03 | Support future feature expansion |
| NFR-04 | Provide understandable interfaces |
| NFR-05 | Support reliable academic operations |

These are initial requirements; a real project must refine them into measurable acceptance criteria.

## 12.4 Candidate entities

```text
University
Student
Faculty
Department
Course
Enrolment
Examination
Result
```

## 12.5 Initial relationship model

```text
              UNIVERSITY
                  |
       +----------+----------+
       |          |          |
       v          v          v
   STUDENT     FACULTY   DEPARTMENT
       |          |          |
       |          |          |
       v          |          v
   ENROLMENT      |        COURSE
       |          |          |
       +----------+----------+
```

This is a conceptual overview, not a complete UML class diagram.

A more detailed model should explicitly specify the relationships and multiplicities.

## 12.6 Professional deliverables

Create the following documents:

```text
PROJECT_REQUIREMENTS.md
DOMAIN_MODEL.md
ENTITY_RESPONSIBILITIES.md
CLASS_DIAGRAM.md
DESIGN_DECISIONS.md
PROJECT_REVIEW.md
```

Each document should answer a different engineering question.

### PROJECT_REQUIREMENTS.md

What must the system do?

### DOMAIN_MODEL.md

Which concepts and relationships exist?

### ENTITY_RESPONSIBILITIES.md

What should each entity know and do?

### CLASS_DIAGRAM.md

How are the designed classes connected?

### DESIGN_DECISIONS.md

Why were particular modelling choices made?

### PROJECT_REVIEW.md

Does the design satisfy the requirements?

---

# 13. Software Development Workflow 🏗️

## 13.1 Professional requirement-to-design workflow

```text
           CLIENT / STAKEHOLDER
                    |
                    v
            REQUIREMENT GATHERING
                    |
                    v
             REQUIREMENT REVIEW
                    |
                    v
             DOMAIN ANALYSIS
                    |
                    v
           OBJECT IDENTIFICATION
                    |
                    v
          RESPONSIBILITY ASSIGNMENT
                    |
                    v
             DESIGN MODELLING
                    |
                    v
              DESIGN REVIEW
                    |
                    v
              IMPLEMENTATION
                    |
                    v
                TESTING
                    |
                    v
               DELIVERY
```

## 13.2 Requirements validation

Before implementing a requirement, ask:

1. Is it understandable?
2. Is it necessary?
3. Is it testable?
4. Is it feasible?
5. Does it conflict with another requirement?
6. Is the responsible stakeholder identified?

## 13.3 Example of a design decision

**Decision:** Represent student-course registration through an `Enrolment` entity.

**Reason:** The relationship contains its own registration date and status.

**Alternative considered:** Store course identifiers directly inside the student record.

**Why rejected:** This becomes less suitable when registration needs independent attributes, history and lifecycle management.

This is the beginning of professional design documentation.

---

# 14. Git and GitHub Practice 🐙

## 14.1 Suggested repository structure

```text
university-management-model/
│
├── README.md
│
├── requirements/
│   ├── PROJECT_REQUIREMENTS.md
│   └── STAKEHOLDERS.md
│
├── analysis/
│   ├── DOMAIN_MODEL.md
│   └── ENTITY_RESPONSIBILITIES.md
│
├── design/
│   ├── CLASS_DIAGRAM.md
│   └── DESIGN_DECISIONS.md
│
└── review/
    └── PROJECT_REVIEW.md
```

## 14.2 Git workflow

```bash
git switch -c feature/university-domain-model

git add .

git commit -m "Add university domain analysis and modelling"

git push -u origin feature/university-domain-model
```

Open a pull request and explain:

- What problem was analysed?
- Which entities were identified?
- Which relationships were selected?
- What assumptions were made?
- What design decisions need review?

---

# 15. Testing and Quality Assurance 🧪

Analysis and modelling should also be validated.

## 15.1 Requirement validation

Check whether every requirement has been represented in the design.

Example:

| Requirement | Represented? |
|---|---|
| Register students | Yes |
| Manage courses | Yes |
| Track enrolment | Yes |
| Maintain faculty | Yes |
| View academic records | Needs detailed modelling |

## 15.2 Relationship validation

Check:

- Can a student have multiple enrolments?
- Can a course have multiple students?
- Can an enrolment exist without a valid student?
- Can a result be associated with the correct examination?
- Are lifecycle assumptions valid?

## 15.3 Consistency validation

Check whether terminology is consistent.

For example, avoid using these names interchangeably without explanation:

```text
StudentRegistration
CourseEnrollment
CourseAdmission
```

If they represent the same concept, choose one consistent domain term.

---

# 16. Debugging and Code Review 🔍

Consider this design:

```cpp
class Student {
public:
    void sendEmail();
    void processPayment();
    void generateFacultySalary();
    void manageCourseDatabase();
};
```

### What is wrong?

The class has several unrelated responsibilities.

### Better direction

```text
Student
  |
  +---- Student Profile

NotificationService
  |
  +---- Email Delivery

PaymentService
  |
  +---- Payment Processing

PayrollService
  |
  +---- Salary Processing

CourseService
  |
  +---- Course Management
```

This separates responsibilities into more coherent components.

### Review challenge

A developer proposes:

```text
Student inherits from Course.
```

Ask:

Does a student represent a specialised type of course?

No.

The relationship is incorrect.

A student registers for a course; that is a relationship, not inheritance.

---

# 17. Industry Applications 🌍

## 17.1 Android applications 📱

During Android development, engineers identify:

- Users.
- Devices.
- Accounts.
- Permissions.
- Services.
- Notifications.

They then design domain models and component relationships.

## 17.2 E-commerce systems 🛒

Typical domain concepts include:

- Customer.
- Product.
- Cart.
- Order.
- Payment.
- Shipment.

An order may contain order items, and each order item can represent a product and quantity.

## 17.3 Banking systems 🏦

Important entities include:

- Customer.
- Account.
- Transaction.
- Payment.
- Branch.
- Loan.

Domain modelling helps express financial rules and transaction relationships.

## 17.4 Operating systems 🖥️

Systems software also needs modelling.

Examples include:

- Process.
- Thread.
- File.
- Device.
- Memory region.
- User account.

Not every system component must become a class; the appropriate programming paradigm depends on the system's requirements and constraints.

## 17.5 Open-source engineering 🌐

When joining an unfamiliar repository, developers must discover:

- What problem the project solves.
- Which components exist.
- How components interact.
- Where responsibilities belong.
- Which architectural constraints must be preserved.

This is essentially practical system analysis.

---

# 18. Internship-Style Assignment 🧑🏻‍💻

## Assignment ID: STAGE-I-M05-A01

### Project: Library Management Domain Analysis

**Training level:** L1 — Guided Developer Training.

### Scenario

A library wants software to manage books, members, borrowing and returning.

### Your responsibilities

**Task A — Stakeholder analysis**

Identify library users, librarians and administrators.

**Task B — Requirement analysis**

Write at least:

- 8 functional requirements.
- 5 non-functional requirements.

**Task C — Entity identification**

Identify all major domain entities.

**Task D — Attribute identification**

Assign meaningful attributes.

**Task E — Behaviour identification**

Identify operations.

**Task F — Relationship modelling**

Determine which relationships are associations, aggregations, compositions or inheritance relationships.

**Task G — UML modelling**

Create an initial class diagram.

**Task H — Design review**

Identify incomplete requirements and potential modelling problems.

### Expected deliverables

```text
STAKEHOLDER_ANALYSIS.md
LIBRARY_REQUIREMENTS.md
LIBRARY_DOMAIN_MODEL.md
ENTITY_RESPONSIBILITIES.md
LIBRARY_CLASS_DIAGRAM.md
DESIGN_REVIEW.md
```

### Acceptance criteria

- Requirements are understandable and testable.
- Entities represent meaningful domain concepts.
- Attributes are relevant.
- Responsibilities are sensibly distributed.
- Relationships are justified.
- Multiplicities are documented.
- Design decisions are explained.

---

# 19. Engineering Challenge 🚀

## Challenge: Design a Miniature Social Networking System

### Scenario

Design a social networking platform where:

- Users create accounts.
- Users publish posts.
- Users comment on posts.
- Users follow other users.
- Users receive notifications.

### Your mission

Develop a domain model without immediately writing implementation code.

### Candidate entities

```text
User
Post
Comment
Follow
Notification
```

### Questions

1. Does every post belong to a user?
2. Can one user create multiple posts?
3. Can one post have multiple comments?
4. Should a follow relationship have its own entity?
5. Should a notification reference its recipient?
6. Which responsibilities belong to the user?
7. Which operations belong to a separate service?
8. How should user relationships be represented?
9. Which information is sensitive?
10. What happens when an account is deleted?

### Advanced extension

Compare three possible designs:

- Traditional class-based domain model.
- Composition-oriented model.
- Data-oriented model.

Explain which design best fits the identified requirements and why.

---

# 20. Technical and Professional Assessment 📝

## Technical Assessment

### T1 — Conceptual Questions

1. Define Object-Oriented Analysis.
2. Define Object-Oriented Design.
3. What is a problem domain?
4. What is an entity?
5. What is an attribute?
6. What is a responsibility?
7. What is a domain model?
8. What is UML?
9. What is association?
10. What is composition?

### T2 — Comparison Questions

1. Differentiate OOA and OOD.
2. Differentiate functional and non-functional requirements.
3. Differentiate entities and attributes.
4. Differentiate association and aggregation.
5. Differentiate aggregation and composition.
6. Differentiate inheritance and association.
7. Differentiate stakeholder and user.

### T3 — Logical Questions

1. Why should every noun not automatically become a class?
2. Why can a relationship require its own entity?
3. Why is responsibility assignment important?
4. Why is a vague requirement difficult to test?
5. Why should system boundaries be defined?

### T4 — Modelling Questions

Model:

1. Library Management System.
2. Hospital Management System.
3. Online Shopping System.
4. University Management System.

### T5 — Engineering Questions

Produce a complete initial domain model for a system of your choice.

Explain your entities, responsibilities, relationships and design decisions.

## Professional Assessment

| Assessment | Expected capability |
|---|---|
| P1 — Requirements Analysis | Understand stakeholder needs |
| P2 — Domain Discovery | Identify important concepts |
| P3 — Responsibility Assignment | Distribute responsibilities |
| P4 — Design Documentation | Produce clear modelling documents |
| P5 — Design Presentation | Defend modelling decisions |

---

# 21. Mastery and Progress Tracker 📈

| Level | Meaning |
|---|---|
| L0 | Not Started |
| L1 | Concepts Understood |
| L2 | Implementation Completed |
| L3 | Standard Problems Solved |
| L4 | Unfamiliar Problems Solved |
| L5 | Advanced Mastery Demonstrated |

## Module 05 checklist

- [ ] Understand OOA.
- [ ] Understand OOD.
- [ ] Understand problem domains.
- [ ] Identify stakeholders.
- [ ] Identify functional requirements.
- [ ] Identify non-functional requirements.
- [ ] Identify domain entities.
- [ ] Identify attributes.
- [ ] Identify behaviours.
- [ ] Assign responsibilities.
- [ ] Understand system boundaries.
- [ ] Understand association.
- [ ] Understand aggregation.
- [ ] Understand composition.
- [ ] Understand inheritance relationships.
- [ ] Understand multiplicity.
- [ ] Create domain models.
- [ ] Understand basic UML.
- [ ] Complete the library modelling assignment.
- [ ] Complete the social networking engineering challenge.

### Mastery record

```text
Module: 05

Title:
Object-Oriented Analysis and Problem Modelling

Documentation Status: Not Started

Conceptual Mastery: L0
Analysis Mastery: L0
Design Mastery: L0
Implementation Mastery: L0
Professional Mastery: L0

Technical Assessment: Pending
Professional Assessment: Pending

Engineering Evidence: Pending

Overall Mastery: L0
```

---

# 22. Completion Criteria and Next Steps 🏁

## 22.1 When is this module complete?

You should be able to:

- Analyse an unfamiliar software requirement.
- Identify relevant stakeholders.
- Separate functional and non-functional requirements.
- Discover domain entities.
- Identify attributes and behaviours.
- Assign responsibilities.
- Model object relationships.
- Understand UML notation.
- Create an initial domain model.
- Document design decisions.
- Review a model for missing requirements and incorrect relationships.

## 22.2 Common misconceptions 🚫

| Misconception | Correct understanding |
|---|---|
| Every noun should become a class | Only meaningful domain concepts should become model elements |
| OOA and OOD are identical | Analysis understands the problem; design structures the solution |
| Every relationship is inheritance | Most relationships are associations or other forms of connection |
| Composition means automatic memory destruction in every language | It is a domain ownership/lifecycle modelling concept |
| Every entity needs many attributes | Only relevant information should be modelled |
| UML is a programming language | UML is a modelling language |
| Requirements are just feature lists | They also include constraints, quality expectations and business rules |
| Design should begin with code | Analysis should clarify the problem before implementation |

## 22.3 Next module ➡️

**Module 06 — Choosing the Right Programming Paradigm.**

In Module 02, we learned different programming paradigms.

Now we'll bring that knowledge into engineering decisions.

We'll examine:

- When OOP is appropriate.
- When procedural programming is better.
- When functional programming is useful.
- How multiparadigm systems work.
- How language selection depends on requirements.
- How performance, memory, maintainability and ecosystem affect decisions.
- How professional engineers justify technology choices.

---

# Final Mental Model 🧠

Remember this entire module through one sequence:

```text
              REAL-WORLD PROBLEM
                       |
                       v
                  STAKEHOLDERS
                       |
                       v
                  REQUIREMENTS
                       |
                       v
                    ENTITIES
                       |
                       v
                   ATTRIBUTES
                       |
                       v
                   BEHAVIOURS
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
                   UML DESIGN
                       |
                       v
               SOFTWARE ENGINEERING
```

You don't begin by asking:

> Which class should I write first?

You begin by asking:

> What problem am I solving, who has this problem, and what must the software represent to solve it correctly? 🧠

That's the mindset of a software engineer.

---

## Module 05 — Final Reminder 💗

One day, you'll open a repository you've never seen before.

There will be thousands of lines of code, hundreds of files and unfamiliar architectural decisions.

Your first job won't be to rewrite everything.

It will be to understand the problem, discover the domain, identify the components and understand why the system was designed that way. 🔍

That ability starts here.

**Understand the problem before designing the solution. Understand the solution before implementing the code.** 🚀
