# Module 32 — UML Class and Object Diagrams 📐🏗️

> **Subject 03:** Object-Oriented Programming & Multi-Language Software Engineering 💻  
> **Stage VI:** Design and Architecture 🏛️  
> **Module:** 32 of 48 📚  
> **Technical Track:** UML Structural Modelling ⚙️  
> **Professional Track:** Software Design Documentation and Communication 🤝  
> **Training Level:** L2 → L3 🚀

---

# 1. Welcome to UML Structural Modelling! 🧠

Imagine that you join a software development team.

Your team lead gives you this requirement:

> Develop a University Management System that manages students, faculty members, departments, courses and enrolments.

You already know how to identify these concepts from Module 31.

You might even create the following classes:

```cpp
class Student {};
class Faculty {};
class Department {};
class Course {};
class Enrolment {};
```

But now your team lead asks:

- How are these classes connected?
- Which attributes belong to each class?
- Which methods are public or private?
- Can one student enrol in multiple courses?
- Can one course have hundreds of students?
- Does Enrolment belong to Student or Course?
- Which classes inherit from another class?
- Which classes implement interfaces?

You could explain everything verbally.

But imagine explaining a system containing 200 classes to 15 developers.

Your brain would probably file a resignation letter. 😭

We need a better way to communicate software structure.

That is where **UML Class Diagrams and Object Diagrams** enter the picture. 🎯

## 1.1 What is UML?

UML stands for **Unified Modeling Language**.

It is a standardised visual modelling language used to describe, visualise, specify and document software systems.

Think of UML as a common visual language that software engineers can use to communicate system designs.

Just as English allows people to communicate through words, UML allows developers to communicate software structures through standardised symbols and relationships.

### 🏗️ Real-world analogy

Imagine an architect designing a building.

The architect creates drawings showing:

- Rooms.
- Doors.
- Windows.
- Stairs.
- Walls.
- Connections.
- Dimensions.

A construction team studies these drawings before building.

Software engineers use UML diagrams in a similar way.

```text
       🏠 BUILDING ENGINEERING

       Architect
           |
           v
      Building Blueprint
           |
           v
      Construction Team
           |
           v
       Actual Building


       💻 SOFTWARE ENGINEERING

       Software Designer
           |
           v
        UML Diagram
           |
           v
       Development Team
           |
           v
       Actual Software
```

**Important:** UML diagrams describe and communicate a model. They do not automatically guarantee that the implementation is correct. 📌

---

# 2. Where Do Class and Object Diagrams Fit in UML? 🗺️

UML contains several diagram types.

They help us understand different aspects of a software system.

For example:

| Diagram | What It Represents |
|---|---|
| Class Diagram | Classes, attributes, operations and relationships |
| Object Diagram | Actual object instances and links |
| Use Case Diagram | Actors and system functionality |
| Sequence Diagram | Interactions over time |
| Activity Diagram | Workflows and activities |
| State Machine Diagram | States and transitions |
| Component Diagram | Software components and dependencies |
| Deployment Diagram | Physical deployment structure |

UML diagrams can be broadly grouped into structural and behavioural categories.

## 2.1 Structural diagrams

Structural diagrams describe the relatively static structure of a system.

They answer questions such as:

- What elements exist?
- How are elements connected?
- What does each element contain?
- What is the system's organisation?

Examples:

- Class Diagram.
- Object Diagram.
- Component Diagram.
- Package Diagram.
- Deployment Diagram.

## 2.2 Behavioural diagrams

Behavioural diagrams describe what happens within a system.

They answer questions such as:

- What does the system do?
- How do objects communicate?
- What happens after an event?
- How does a workflow progress?

Examples:

- Use Case Diagram.
- Activity Diagram.
- State Machine Diagram.
- Sequence Diagram.

### Visual classification

```text
                  UML
                   |
          +--------+--------+
          |                 |
          v                 v
      STRUCTURAL         BEHAVIOURAL
       DIAGRAMS           DIAGRAMS
          |                 |
     +----+----+       +----+------+
     |         |       |           |
     v         v       v           v
   CLASS     OBJECT  USE CASE   SEQUENCE
   DIAGRAM   DIAGRAM DIAGRAM    DIAGRAM
```

In this module, our primary focus is the first two:

**Class Diagrams and Object Diagrams.** 📐

---

# 3. Understanding a Class Diagram 🧩

A UML Class Diagram represents the static structure of an object-oriented system.

It describes:

- Classes.
- Attributes.
- Operations.
- Visibility.
- Relationships.
- Inheritance.
- Interfaces.
- Multiplicity.
- Dependencies.

Let's start with the most basic class representation.

## 3.1 The three-compartment class box

A conventional UML class box has three main compartments.

```text
+--------------------------------+
|            Student             |
+--------------------------------+
| - name: String                 |
| - enrolmentNumber: String      |
| - email: String                |
+--------------------------------+
| + enrol(): void                |
| + withdraw(): void             |
| + updateEmail(): void          |
+--------------------------------+
```

Let's understand each part.

### Compartment 1 — Class Name

```text
+----------------------+
|       Student        |
+----------------------+
```

The first compartment contains the class name.

Examples:

- Student.
- Course.
- Faculty.
- Department.
- Enrolment.

### Compartment 2 — Attributes

```text
+-----------------------------+
| - name: String              |
| - age: Integer              |
| - enrolmentNumber: String   |
+-----------------------------+
```

Attributes describe information maintained by a class.

The general notation is:

```text
visibility attributeName: Type
```

Example:

```text
- name: String
+ age: Integer
# department: Department
```

### Compartment 3 — Operations

```text
+-----------------------------+
| + enrol(): void             |
| + withdraw(): void          |
| + getName(): String         |
+-----------------------------+
```

Operations represent the behaviours exposed or defined by a class.

The general notation is:

```text
visibility operationName(parameters): ReturnType
```

Example:

```text
+ calculateAttendance(): double
```

This means the operation is public, accepts no explicitly listed parameters and returns a double.

---

# 4. UML Visibility Symbols 🔐

Remember the access modifiers from Module 08?

UML uses symbols to represent visibility.

| Symbol | Visibility | Meaning |
|---|---|---|
| `+` | Public | Accessible according to the language's public-access rules |
| `-` | Private | Restricted to the defining class under the language's rules |
| `#` | Protected | Accessible according to protected-access rules |
| `~` | Package | Accessible within the relevant package or namespace scope in UML modelling |

### Memory trick

```text
+  = PUBLIC      🌍
-  = PRIVATE     🔒
#  = PROTECTED   🛡️
~  = PACKAGE     📦
```

### Example

```text
+--------------------------------+
|             Student            |
+--------------------------------+
| - name: String                 |
| - passwordHash: String         |
| # academicStatus: Status      |
| ~ internalCode: String         |
+--------------------------------+
| + getName(): String            |
| + enrol(): void                |
| - validateData(): boolean     |
+--------------------------------+
```

Interpretation:

- `name` is private.
- `passwordHash` is private.
- `academicStatus` is protected.
- `internalCode` is package-visible.
- `getName()` is public.
- `validateData()` is private.

**Important:** UML visibility is a modelling notation. Its meaning should be mapped carefully to the access rules of the implementation language.

For example, Python does not enforce Java-style private and protected access modifiers.

---

# 5. Attribute and Operation Notation in Detail 🧠

Now let's understand the notation more deeply.

## 5.1 Attribute notation

General form:

```text
[visibility] name: Type [multiplicity] = defaultValue
```

Example:

```text
- age: Integer = 18
- email: String
- courses: Course [0..*]
```

The exact details may vary according to the UML modelling context and notation profile.

### Attribute examples

| UML Attribute | Meaning |
|---|---|
| `- name: String` | Private string attribute |
| `+ age: Integer` | Public integer attribute |
| `# balance: Decimal` | Protected decimal attribute |
| `- active: Boolean = true` | Private boolean with default |
| `- courses: Course [0..*]` | Attribute representing zero or more courses |

## 5.2 Operation notation

General form:

```text
[visibility] operationName(parameters): ReturnType
```

Example:

```text
+ enrol(course: Course): Enrolment
```

This represents an operation named `enrol`.

It accepts a `Course` parameter and returns an `Enrolment`.

Another example:

```text
- validateEligibility(course: Course): Boolean
```

This represents a private validation operation returning a Boolean.

## 5.3 Static members

UML uses underlining to represent static features.

Example:

```text
+--------------------------------+
|             Student            |
+--------------------------------+
| - name: String                 |
| _+ totalStudents: Integer_     |
+--------------------------------+
| + getName(): String            |
| _+ getTotalStudents(): Integer_|
+--------------------------------+
```

The underlining represents static members.

Static members belong to the class-level model rather than an individual object instance.

In a rendered UML diagram, apply actual text underlining rather than treating underscores as UML symbols.

## 5.4 Abstract classes and abstract operations

UML represents abstract classifiers and operations using italics or `{abstract}` notation.

Example:

```text
+--------------------------------+
|         PaymentMethod          |
|           {abstract}           |
+--------------------------------+
| - amount: Decimal              |
+--------------------------------+
| + process(): Boolean           |
|   {abstract}                   |
+--------------------------------+
```

A concrete subclass may implement the abstract operation.

## 5.5 Derived attributes

A derived attribute is calculated from other information.

UML commonly prefixes its name with `/`.

Example:

```text
+--------------------------------+
|            Student             |
+--------------------------------+
| - dateOfBirth: Date            |
| / age: Integer                 |
+--------------------------------+
```

Here, age is derived from the date of birth and the relevant current date.

The slash communicates that the attribute is derived, not necessarily independently stored.

---

# 6. Let's Build Our First Complete Class Diagram 🏗️

Suppose we are designing a simple Student Management System.

Requirements:

1. Every student has a name.
2. Every student has an enrolment number.
3. Every student has an email address.
4. Students can view their profiles.
5. Students can update their email addresses.

Our class diagram:

```text
+------------------------------------+
|              Student               |
+------------------------------------+
| - name: String                     |
| - enrolmentNumber: String          |
| - email: String                    |
+------------------------------------+
| + viewProfile(): void              |
| + updateEmail(email: String): void |
+------------------------------------+
```

Let's understand the diagram.

- `Student` is the class.
- `name` stores the student's name.
- `enrolmentNumber` stores a unique institutional identifier.
- `email` stores contact information.
- `viewProfile()` represents a public operation.
- `updateEmail()` accepts a string parameter.

### Why is this useful?

A developer can understand the intended structure without reading the actual source code.

The diagram also gives us a starting point for implementation.

---

# 7. Understanding Object Diagrams 📸

Now comes a very important distinction.

A class diagram describes a class.

An object diagram describes particular object instances at a specific point in time.

Think of a class as a cookie cutter.

Objects are the actual cookies created using that cutter. 🍪

```text
          CLASS
        Student
            |
       +----+----+
       |         |
       v         v
   OBJECT 1   OBJECT 2
   Aman       Rahul
```

## 7.1 What is an object?

An object is an instance of a class.

For example:

```java
Student s1 = new Student("Aman", "S101");
Student s2 = new Student("Rahul", "S102");
```

Here:

- `Student` is the class.
- `s1` refers to an object.
- `s2` refers to another object.
- Both objects are instances of Student.

## 7.2 UML object notation

An object name is commonly underlined and written as:

```text
objectName:ClassName
```

Example:

```text
+-------------------------+
| aman:Student            |
+-------------------------+
| name = "Aman"           |
| enrolmentNumber = S101  |
| email = aman@example.com|
+-------------------------+
```

The underlined header identifies an instance specification.

The object contains actual values rather than general attribute definitions.

## 7.3 Class diagram versus object diagram

| Class Diagram | Object Diagram |
|---|---|
| Represents classes | Represents object instances |
| Describes possible attributes | Shows attribute values |
| Describes operations | Usually focuses on instance structure |
| Models general structure | Models a particular snapshot |
| Relatively static model | Snapshot at a particular moment |

### Visual comparison

**Class Diagram:**

```text
+---------------------------+
|          Student          |
+---------------------------+
| - name: String            |
| - enrolmentNumber: String |
+---------------------------+
| + enrol(): void           |
+---------------------------+
```

**Object Diagram:**

```text
+---------------------------+
| aman:Student              |
+---------------------------+
| name = "Aman"             |
| enrolmentNumber = "S101"  |
+---------------------------+
```

Remember:

**Class = Blueprint.**

**Object = Actual instance.**

---

# 8. Object Identity and Object Links 🔗

Objects can be connected to other objects.

An object diagram represents these connections using links.

A link is an instance-level representation of an association between classifiers.

Consider:

- Aman is a Student.
- Data Structures is a Course.
- Aman is enrolled in Data Structures.

### Object diagram

```text
+----------------------+
| aman:Student         |
+----------------------+
| name = "Aman"        |
| id = "S101"          |
+----------------------+
          |
          |
          |
+----------------------+
| ds:Course            |
+----------------------+
| name = "Data Struct."|
| code = "CS301"       |
+----------------------+
```

The line represents a link between the two objects.

If the model includes an explicit Enrolment entity, the object diagram can represent that as well.

```text
+------------------+
| aman:Student     |
+------------------+
         |
         |
+------------------+
| e1:Enrolment     |
+------------------+
| status = Active  |
| semester = 3     |
+------------------+
         |
         |
+------------------+
| ds:Course        |
+------------------+
| code = CS301     |
+------------------+
```

This snapshot communicates an actual enrolment relationship.

---

# 9. Relationships in Class Diagrams 🔗

Now we reach one of the most important parts of this module.

Classes are not isolated boxes.

They interact and depend on one another.

UML provides different relationship notations to represent these connections.

The major relationships we will study are:

1. Association.
2. Aggregation.
3. Composition.
4. Generalisation.
5. Realisation.
6. Dependency.

Let's understand them individually.

---

# 10. Association — Objects Connected to Each Other 🤝

Association represents a structural relationship between classifiers.

Imagine a faculty member teaches a course.

```text
+------------------+          +------------------+
| Faculty          |----------| Course           |
+------------------+          +------------------+
```

The solid line represents association.

It does not automatically mean ownership.

It simply says that the model recognises a relationship between Faculty and Course.

## 10.1 Association with role names

A more informative diagram includes role names.

```text
+------------------+       teaches       +------------------+
| Faculty          |--------------------| Course           |
+------------------+                     +------------------+
```

Role names help explain the purpose of a relationship from each end.

## 10.2 Association with direction

A navigable association can indicate that one object can navigate to or access another through the modelled relationship.

Example:

```text
Student --------------------> Department
```

This suggests that Student can navigate to Department.

Navigability should not be confused with ownership or lifecycle control.

## 10.3 Association class

Sometimes the relationship itself has attributes.

Example:

A student enrols in a course.

The relationship contains:

- Registration date.
- Semester.
- Status.
- Grade.

UML can represent this with an association class.

Alternatively, the model may represent Enrolment as an ordinary domain class connected to Student and Course.

The second approach is often easier to implement and reason about when the relationship has a substantial independent lifecycle.

---

# 11. Multiplicity — How Many Objects Can Participate? 🔢

Multiplicity describes the number of instances that can participate in a relationship.

It is one of the most important UML concepts.

Let's understand it through everyday examples.

### Example 1 — One-to-One

One person has one university identity card.

```text
Person  1 ---------------- 1  IdentityCard
```

This represents exactly one instance at each end under the model's assumptions.

### Example 2 — One-to-Many

One department has multiple faculty members.

```text
Department  1 -------- 0..*  Faculty
```

Interpretation:

- A faculty member belongs to one department in this simplified model.
- A department can have zero or more faculty members.

### Example 3 — Many-to-Many

Students can enrol in multiple courses, and courses can contain multiple students.

```text
Student  0..* -------- 0..*  Course
```

This is a many-to-many association.

In a richer domain model, Enrolment may be represented as an independent class.

## 11.1 Common multiplicity values

| Notation | Meaning | Example |
|---|---|---|
| `1` | Exactly one | One required department |
| `0..1` | Zero or one | Optional advisor |
| `*` | Zero or more | Any number of courses |
| `0..*` | Zero or more | Optional collection |
| `1..*` | One or more | At least one member |
| `2..5` | Two through five | Limited number of reviewers |
| `3` | Exactly three | Three required components |

### Visual memory trick

```text
1       = Exactly one
0..1    = Optional one
0..*    = Any number, including zero
1..*    = At least one
2..5    = Minimum two, maximum five
```

## 11.2 Why multiplicity matters

Suppose you model:

```text
Department 1 -------- 1 Faculty
```

This implies a one-to-one relationship.

But if a department can have 40 faculty members, the diagram is wrong.

A wrong multiplicity can lead to incorrect assumptions during implementation.

## 11.3 Multiplicity is not a database constraint by itself

A UML multiplicity communicates a design constraint.

It does not automatically enforce that constraint in a database or programming language.

The implementation must enforce the intended rules through suitable mechanisms.

---

# 12. Aggregation — A Weak Whole-Part Relationship ◇

Aggregation represents a whole-part relationship where the parts can exist independently of the whole.

UML notation:

**Hollow diamond** at the whole end.

Example:

A department groups faculty members.

```text
+------------------+     ◇--------- +------------------+
| Department       |                | Faculty          |
+------------------+                +------------------+
```

The diamond is placed at the Department end.

This indicates that Department is the aggregate or whole in the model.

### Real-world analogy

Think of a sports club.

A club contains members.

If the club is closed, its members still exist as people.

The whole does not necessarily control the lifetime of the parts.

### Important nuance

UML aggregation has comparatively weak and context-dependent semantics.

Do not assume it automatically means a programming language should use a particular pointer, collection or database relationship.

---

# 13. Composition — A Strong Whole-Part Relationship ◆

Composition represents a stronger whole-part relationship.

UML notation:

**Filled diamond** at the whole end.

Example:

A document contains sections that are treated as parts of that document's lifecycle.

```text
+------------------+     ◆--------- +------------------+
| Document         |                | Section          |
+------------------+                +------------------+
```

The diamond belongs to Document.

### Real-world analogy

Think of a page inside a particular document.

In a model where sections are owned exclusively by that document, deleting the document may also remove its sections.

### Important distinction

Composition is a modelling statement about ownership and lifecycle within the model.

It is not automatically equivalent to:

- A C++ destructor.
- A Java garbage collector.
- A database cascade delete.
- A Rust ownership rule.

Those are implementation mechanisms that may be used to enforce the intended semantics.

### Aggregation vs Composition

| Aggregation | Composition |
|---|---|
| Hollow diamond | Filled diamond |
| Weak whole-part relationship | Strong whole-part relationship |
| Parts can exist independently | Parts are strongly lifecycle-dependent on the whole |
| Shared or independent lifecycle is possible | Ownership is exclusive in the model |
| Example: Club and Members | Example: Document and owned Sections |

---

# 14. Generalisation — Inheritance in UML △

Generalisation represents an inheritance relationship.

It communicates an IS-A relationship.

Example:

- Student is a Person.
- Faculty is a Person.

```text
                 +----------------+
                 |     Person     |
                 +----------------+
                        △
                        |
                +-------+-------+
                |               |
         +-------------+  +-------------+
         |   Student   |  |   Faculty   |
         +-------------+  +-------------+
```

The hollow triangle points towards the more general classifier.

### Meaning

Person is the general classifier.

Student and Faculty are specialised classifiers.

They inherit or specialise the general characteristics of Person according to the model.

## 14.1 Generalisation versus realisation

These are not the same.

- Generalisation: one classifier specialises another.
- Realisation: a classifier implements a specification, commonly an interface.

We will study realisation next.

---

# 15. Realisation — Implementing an Interface Dashed Triangle △

Realisation represents a relationship where a classifier implements or fulfils a specification.

A common example is a class implementing an interface.

```text
              +----------------------+
              |    <<interface>>     |
              |    Notification      |
              +----------------------+
              | + send(): void       |
              +----------------------+
                         △
                         |
                         |
                    - - - -
                         |
              +----------------------+
              | EmailNotification    |
              +----------------------+
              | + send(): void       |
              +----------------------+
```

The dashed line and hollow triangle represent realisation.

This means EmailNotification fulfils the Notification interface contract.

### Multiple implementations

```text
             <<interface>>
              Notification
                   △
                   |
             - - - - - -
             |          |
             |          |
          Email       SMS
      Notification Notification
```

This is useful when different classes implement the same contract.

### Remember

| Relationship | UML Representation |
|---|---|
| Generalisation | Solid line + hollow triangle |
| Realisation | Dashed line + hollow triangle |

---

# 16. Dependency — One Element Uses Another - - ->

Dependency represents a relationship in which one model element relies on another.

Example:

An EnrolmentService uses a NotificationService.

```text
+------------------+
| EnrolmentService |
+------------------+
          |
          | - - - - - >
          |
+--------------------+
| NotificationService|
+--------------------+
```

The dashed arrow points towards the supplier or dependency.

### Everyday analogy

You use a calculator to perform a calculation.

Your work depends on the calculator for that operation.

Similarly, a service may depend on another component to fulfil its responsibilities.

### Dependency examples

- A controller uses a service.
- A service uses a repository.
- A component calls an external API.
- A method accepts another object as a parameter.

### Association versus dependency

| Association | Dependency |
|---|---|
| Structural relationship | Usage relationship |
| Often represents a maintained connection | Often represents a temporary or usage dependency |
| Solid line | Dashed arrow |
| Can have multiplicity | Usually does not express multiplicity in the same way |
| Represents connected classifiers | Represents reliance on another element |

The exact implementation and duration of a dependency depend on the design.

---

# 17. Complete UML Relationship Cheat Sheet 🧠

| Relationship | Symbol | Meaning |
|---|---|---|
| Association | Solid line | Structural connection |
| Directed association | Solid line with arrow | Navigability |
| Aggregation | Hollow diamond | Weak whole-part |
| Composition | Filled diamond | Strong whole-part |
| Generalisation | Solid line + hollow triangle | Inheritance |
| Realisation | Dashed line + hollow triangle | Implements specification |
| Dependency | Dashed arrow | Uses or depends on |

### Visual memory map

```text
ASSOCIATION       A -------- B

AGGREGATION       A ◇------- B

COMPOSITION       A ◆------- B

GENERALISATION    A --------▷ B

REALISATION       A - - - -▷ B

DEPENDENCY        A - - - -> B
```

In generalisation and realisation, the triangle points towards the general classifier or specification.

---

# 18. Abstract Classes and Interfaces in Class Diagrams 🧬

Let's combine UML with what we learned in Module 24.

## 18.1 Abstract class

An abstract class cannot be instantiated directly when it has abstract operations that remain unimplemented.

Example:

```text
+--------------------------------+
|          PaymentMethod         |
|           {abstract}           |
+--------------------------------+
| # amount: Decimal              |
+--------------------------------+
| + process(): Boolean           |
|   {abstract}                   |
+--------------------------------+
```

## 18.2 Interface

UML represents an interface using the `<<interface>>` stereotype.

Example:

```text
+--------------------------------+
|        <<interface>>           |
|          PaymentGateway        |
+--------------------------------+
| + processPayment(): Boolean    |
| + refund(): Boolean            |
+--------------------------------+
```

A class may realise this interface.

```text
       <<interface>>
       PaymentGateway
             △
             |
          - - -
             |
     +------------------+
     | CardGateway      |
     +------------------+
     | + processPayment()|
     | + refund()       |
     +------------------+
```

### Important

UML provides a language-independent way to describe these concepts.

The exact implementation differs across C++, Java, Python, C#, Kotlin, Swift, Go and Rust.

For example:

- Java uses interfaces.
- C++ often uses abstract base classes.
- Python can use ABCs or Protocols.
- Go uses implicit interfaces.
- Rust uses traits.

The diagram describes the intended relationship, not identical language syntax.

---

# 19. Association Classes — When a Relationship Has Its Own Identity 🧩

Let's revisit our Student-Course example.

A student can enrol in many courses.

A course can have many students.

But every enrolment has its own information.

```text
Student 0..* -------- 0..* Course
```

We could attach an association class:

```text
Student 0..* -------- 0..* Course
                 |
                 |
            +----------------+
            |   Enrolment    |
            +----------------+
            | semester       |
            | status         |
            | registeredOn   |
            +----------------+
```

The association class represents information associated with the relationship itself.

### When should we use one?

Use an association class when the relationship needs its own attributes or constraints.

Examples:

- Student-Course enrolment.
- Employee-Project assignment.
- User-Role assignment.
- Product-Order association.
- Doctor-Patient appointment relationship.

### Association class versus ordinary class

Both can model a relationship with its own information.

An ordinary association entity is often preferable when the relationship has:

- Its own identity.
- Its own lifecycle.
- Independent operations.
- Relationships with other entities.

The modelling choice depends on the domain.

---

# 20. Class Diagram vs Object Diagram: A Deeper Example 📸

Let's build a complete example.

## 20.1 Class Diagram

```text
+----------------------+
| Student              |
+----------------------+
| - id: String         |
| - name: String       |
+----------------------+
| + enrol(): void      |
+----------------------+
          |
          | 1
          |
          | 0..*
+----------------------+
| Enrolment            |
+----------------------+
| - id: String         |
| - status: String     |
| - semester: Integer  |
+----------------------+
| + withdraw(): void   |
+----------------------+
          |
          | 0..*
          |
          | 1
+----------------------+
| Course               |
+----------------------+
| - code: String       |
| - title: String      |
+----------------------+
| + publish(): void    |
+----------------------+
```

This describes the general structure.

## 20.2 Object Diagram

Now suppose:

- Aman is a student.
- Rahul is another student.
- Data Structures is one course.
- Aman and Rahul are enrolled in it.

```text
+----------------------+
| aman:Student         |
+----------------------+
| id = S101            |
| name = Aman          |
+----------------------+
          |
          |
+----------------------+
| e1:Enrolment         |
+----------------------+
| id = E001            |
| status = Active      |
| semester = 3         |
+----------------------+
          |
          |
+----------------------+
| ds:Course            |
+----------------------+
| code = CS301         |
| title = Data Struct. |
+----------------------+
          |
          |
+----------------------+
| e2:Enrolment         |
+----------------------+
| id = E002            |
| status = Active      |
| semester = 3         |
+----------------------+
          |
          |
+----------------------+
| rahul:Student        |
+----------------------+
| id = S102            |
| name = Rahul         |
+----------------------+
```

This is a simplified illustrative snapshot.

A formal object diagram should show the actual links and multiplicities implied by the class model without suggesting that the links themselves form one linear chain.

### The key difference

Class diagrams tell us what structures are allowed or defined.

Object diagrams show a particular configuration of instances and links.

---

# 21. UML Constraints and Stereotypes 🏷️

UML allows additional information to be attached to model elements.

Two useful concepts are constraints and stereotypes.

## 21.1 Constraints

A constraint is a rule or condition that must hold for a model element.

Constraints are commonly written in braces.

Example:

```text
Course
---------------------
capacity: Integer

{capacity > 0}
```

This indicates a condition on capacity.

Another example:

```text
Enrolment
---------------------
status: EnrolmentStatus

{student must be eligible}
```

For more formal constraints, UML can use Object Constraint Language (OCL).

## 21.2 Stereotypes

A stereotype extends the modelling vocabulary by assigning a specialised meaning to an element.

It is written inside guillemets.

Example:

```text
<<interface>>
NotificationService
```

Other common stereotypes include:

- `<<abstract>>`
- `<<enumeration>>`
- `<<service>>`
- `<<entity>>`
- `<<control>>`
- `<<boundary>>`

Some of these are standard or commonly used in particular modelling profiles; others may be project-specific.

### Example: Enumeration

```text
+---------------------------+
|      <<enumeration>>      |
|      EnrolmentStatus      |
+---------------------------+
| Pending                   |
| Active                    |
| Withdrawn                 |
| Completed                 |
+---------------------------+
```

An enumeration represents a fixed set of named values in the model.

---

# 22. Packages and Namespaces in UML 📦

Large systems may contain hundreds of classes.

Placing everything in one diagram creates visual chaos.

We can group related model elements into packages.

Example:

```text
+--------------------------------+
|      package StudentDomain     |
|                                |
|  Student                       |
|  StudentProfile                |
|  AcademicRecord                |
|                                |
+--------------------------------+

+--------------------------------+
|      package CourseDomain      |
|                                |
|  Course                        |
|  Department                    |
|  Enrolment                     |
|                                |
+--------------------------------+
```

Packages help organise model elements.

They can represent logical groupings, not necessarily exact folders or directories.

### Example software organisation

```text
UniversitySystem
       |
       +-- StudentManagement
       |
       +-- CourseManagement
       |
       +-- EnrolmentManagement
       |
       +-- ExaminationManagement
       |
       +-- NotificationManagement
```

This prepares us for architectural modelling in later modules.

---

# 23. Designing a Complete University Management Class Diagram 🏫

Now let's combine the concepts.

Our simplified domain includes:

- Person.
- Student.
- Faculty.
- Department.
- Course.
- Enrolment.
- Examination.
- AcademicRecord.

### Conceptual structural model

```text
                      +----------------+
                      |     Person     |
                      +----------------+
                      | name           |
                      | email          |
                      +----------------+
                              △
                   +----------+----------+
                   |                     |
            +-------------+       +-------------+
            |   Student   |       |   Faculty   |
            +-------------+       +-------------+
                   |                     |
                   |                     |
                   |                     |
                   v                     v
            +-------------+       +-------------+
            | Enrolment   |       | Department  |
            +-------------+       +-------------+
                   |
                   |
                   v
            +-------------+
            |   Course    |
            +-------------+
                   |
                   |
                   v
            +-------------+
            | Examination |
            +-------------+
```

This is a high-level conceptual sketch, not a complete formal class diagram.

A complete design must specify:

- Multiplicity.
- Relationship direction.
- Class attributes.
- Operations.
- Ownership semantics.
- Business constraints.
- Interface realisations.
- Dependencies.

Do not treat a visually connected set of boxes as a finished design.

---

# 24. PlantUML — Turn Text into UML Diagrams 🛠️

Now we move from understanding UML to creating actual diagrams.

One of the most useful tools is **PlantUML**.

PlantUML allows you to write text descriptions that generate diagrams.

This is useful because:

- Diagrams can be version-controlled.
- Changes can be reviewed through Git.
- Diagrams can be generated repeatedly.
- You do not need to manually reposition every shape.
- Diagram source can live directly in your repository.

Documentation:

https://plantuml.com/

## 24.1 Your first PlantUML class diagram

```plantuml
@startuml

class Student {
    - name: String
    - enrolmentNumber: String
    - email: String

    + viewProfile(): void
    + enrol(): void
    + updateEmail(email: String): void
}

@enduml
```

This creates a UML class diagram for Student.

## 24.2 Multiple classes and association

```plantuml
@startuml

class Student {
    - name: String
    - id: String
}

class Course {
    - code: String
    - title: String
}

Student "1" -- "0..*" Course : studies

@enduml
```

This is a simple illustration of a one-to-many association.

## 24.3 Inheritance

```plantuml
@startuml

abstract class Person {
    - name: String
    - email: String
}

class Student {
    - enrolmentNumber: String
}

class Faculty {
    - employeeId: String
}

Person <|-- Student
Person <|-- Faculty

@enduml
```

The `<|--` notation represents generalisation.

## 24.4 Interface realisation

```plantuml
@startuml

interface Notification {
    + send(message: String): void
}

class EmailNotification {
    + send(message: String): void
}

class SMSNotification {
    + send(message: String): void
}

Notification <|.. EmailNotification
Notification <|.. SMSNotification

@enduml
```

The `<|..` notation represents realisation.

## 24.5 Aggregation

```plantuml
@startuml

class Department
class Faculty

Department o-- Faculty : groups

@enduml
```

The `o--` notation represents aggregation.

## 24.6 Composition

```plantuml
@startuml

class Document
class Section

Document *-- Section : contains

@enduml
```

The `*--` notation represents composition.

## 24.7 Dependency

```plantuml
@startuml

class EnrolmentService
class NotificationService

EnrolmentService ..> NotificationService : uses

@enduml
```

The `..>` notation represents dependency.

## 24.8 A complete mini-example

```plantuml
@startuml

class Student {
    - id: String
    - name: String
    + viewProfile(): void
}

class Course {
    - code: String
    - title: String
    + publish(): void
}

class Enrolment {
    - enrolmentId: String
    - semester: Integer
    - status: String
    + withdraw(): void
}

Student "1" -- "0..*" Enrolment
Course "1" -- "0..*" Enrolment

@enduml
```

This models Student and Course through an independent Enrolment class.

**Professional tip:** Keep diagrams focused. A single diagram should communicate a particular structural concern clearly rather than showing every class in the entire application.

---

# 25. Mermaid — UML-Like Modelling Inside Markdown 📝

Mermaid is another useful diagramming tool.

It supports class diagrams directly inside Markdown documents.

Documentation:

https://mermaid.js.org/

Example:

```mermaid
classDiagram
    class Student {
        -String name
        -String enrolmentNumber
        +viewProfile()
        +enrol()
    }

    class Course {
        -String code
        -String title
        +publish()
    }

    class Enrolment {
        -String status
        -int semester
        +withdraw()
    }

    Student "1" --> "0..*" Enrolment
    Course "1" --> "0..*" Enrolment
```

### PlantUML vs Mermaid

| PlantUML | Mermaid |
|---|---|
| Dedicated UML-focused language | General Markdown-friendly diagramming language |
| Rich UML modelling support | Convenient built-in class diagram syntax |
| Useful for larger UML models | Useful for lightweight repository documentation |
| Extensive customisation | Convenient GitHub Markdown integration |
| Separate rendering setup may be needed | Supported by many Markdown environments |

Use whichever tool best supports your project and workflow.

---

# 26. Multi-Language Engineering Perspective 🌐

UML is language-independent, but its model must eventually be translated into a specific language.

Let's examine a simple model.

```text
+----------------------+
| Student              |
+----------------------+
| - name: String       |
| - id: String         |
+----------------------+
| + enrol(): void      |
+----------------------+
```

### C++

```cpp
#include <string>

class Student {
private:
    std::string name;
    std::string id;

public:
    void enrol() {
        // Enrolment behaviour
    }
};
```

### Java

```java
class Student {
    private String name;
    private String id;

    public void enrol() {
        // Enrolment behaviour
    }
}
```

### Python

```python
class Student:
    def __init__(self, name, student_id):
        self.name = name
        self.id = student_id

    def enrol(self):
        pass
```

### TypeScript

```typescript
class Student {
    constructor(
        private name: string,
        private id: string
    ) {}

    enrol(): void {
        // Enrolment behaviour
    }
}
```

The UML model communicates the intended structure.

The language determines how that structure is implemented.

### Important limitations

Do not assume that:

- Every UML class must become a programming-language class.
- Every association must become a direct object reference.
- Every composition must use a particular memory-management technique.
- Every interface must have identical syntax across languages.

A UML model is a design abstraction.

Implementation must respect the semantics of the chosen language.

---

# 27. UML Design Quality and Common Mistakes 🚨

A diagram can be syntactically correct and still communicate a bad design.

Let's examine common mistakes.

| Mistake | Why It Is Problematic | Better Approach |
|---|---|---|
| Missing multiplicity | Relationship cardinality becomes unclear | Specify multiplicities |
| Incorrect diamond position | Whole-part ownership becomes misleading | Place diamond at the whole |
| Confusing aggregation and composition | Lifecycle assumptions become incorrect | Analyse ownership and lifecycle |
| Wrong inheritance direction | Specialisation becomes reversed | Triangle points to the general classifier |
| Using dependency instead of association everywhere | Structural relationships become unclear | Model relationship semantics |
| Showing every method | Diagram becomes unreadable | Include design-relevant operations |
| Missing types | Attributes become ambiguous | Specify attribute types |
| Treating object diagram as class diagram | Instance and classifier levels get mixed | Use correct UML element names |
| Too many classes in one diagram | Structure becomes visually overwhelming | Divide into focused diagrams |
| Modelling implementation details too early | Analysis becomes language-dependent | Separate analysis and implementation concerns |
| Treating UML as executable truth | Diagrams may diverge from code | Keep models reviewed and updated |

## 27.1 The diagram readability rule

A good class diagram should help someone understand the system faster than reading the corresponding implementation.

If your diagram is harder to understand than your code, simplify it.

---

# 28. Practical Engineering Laboratory 🧪

Complete these labs in order.

## Lab 01 — First Class Diagram

Create a Student class with:

- Name.
- Enrolment number.
- Email.
- Profile viewing operation.
- Email updating operation.

**Deliverable:** `LAB-01-STUDENT-CLASS.md`

## Lab 02 — Visibility Modelling

Create classes demonstrating:

- Public attributes.
- Private attributes.
- Protected attributes.
- Package-visible attributes.

**Deliverable:** `LAB-02-VISIBILITY.md`

## Lab 03 — Static and Abstract Members

Create a class diagram containing:

- Static attributes.
- Static operations.
- Abstract class.
- Abstract operation.

**Deliverable:** `LAB-03-STATIC-ABSTRACT.md`

## Lab 04 — Object Diagram

Create an object diagram containing:

- Two students.
- Two courses.
- Three enrolment instances.

**Deliverable:** `LAB-04-OBJECT-DIAGRAM.md`

## Lab 05 — Association and Multiplicity

Model:

- One department with many faculty members.
- One faculty member assigned to multiple courses.

**Deliverable:** `LAB-05-ASSOCIATION.md`

## Lab 06 — Aggregation and Composition

Create two examples:

- Club and members.
- Document and sections.

Explain the lifecycle differences.

**Deliverable:** `LAB-06-OWNERSHIP-RELATIONSHIPS.md`

## Lab 07 — Inheritance and Realisation

Create:

- Person.
- Student.
- Faculty.
- Notification interface.
- EmailNotification.
- SMSNotification.

**Deliverable:** `LAB-07-GENERALISATION-REALISATION.md`

## Lab 08 — Association Class

Model:

- Students.
- Courses.
- Enrolments.

Include enrolment date, status and semester.

**Deliverable:** `LAB-08-ASSOCIATION-CLASS.md`

## Lab 09 — Dependency Modelling

Model:

- EnrolmentService.
- StudentRepository.
- CourseRepository.
- NotificationService.

**Deliverable:** `LAB-09-DEPENDENCY.md`

## Lab 10 — Package Diagram Introduction

Group classes into:

- Student Management.
- Course Management.
- Enrolment Management.
- Notification Management.

**Deliverable:** `LAB-10-PACKAGES.md`

## Lab 11 — Complete University Class Diagram

Create a complete structural model containing:

- Person.
- Student.
- Faculty.
- Department.
- Course.
- Enrolment.
- Examination.
- AcademicRecord.

**Deliverable:** `LAB-11-UNIVERSITY-CLASS-DIAGRAM.md`

## Lab 12 — Multi-Language Mapping

Implement one small class model in:

- C++.
- Java.
- Python.
- TypeScript.

Compare how each language represents the same design.

**Deliverable:** `LAB-12-MULTI-LANGUAGE-MAPPING.md`

---

# 29. Professional Engineering Assignment 💼

## Assignment ID: `STAGE-VI-M32-A01`

### Name: University Management System — UML Structural Blueprint

### Objective

Create a professional UML structural model for the University Management System introduced in Module 31.

### Required scope

The system must represent:

1. Students.
2. Faculty.
3. Departments.
4. Courses.
5. Enrolments.
6. Examinations.
7. Academic records.
8. Notifications.

### Required diagrams

| Diagram | Purpose |
|---|---|
| Class Diagram | Show classes, attributes, operations and relationships |
| Object Diagram | Show a concrete system snapshot |
| Relationship Diagram | Explain important relationships and multiplicities |
| Package Diagram | Organise the model into logical groups |

### Required deliverables

```text
STAGE-VI-M32-A01/
│
├── README.md
├── UML_CLASS_DIAGRAM.md
├── UML_OBJECT_DIAGRAM.md
├── CLASS_SPECIFICATIONS.md
├── VISIBILITY_SPECIFICATION.md
├── RELATIONSHIP_SPECIFICATION.md
├── MULTIPLICITY_ANALYSIS.md
├── INTERFACE_SPECIFICATION.md
├── PACKAGE_DIAGRAM.md
├── PLANTUML_SOURCE/
│   ├── university-class-diagram.puml
│   ├── university-object-diagram.puml
│   └── university-package-diagram.puml
└── DESIGN_REVIEW.md
```

### Evaluation criteria

| Category | Weight |
|---|---:|
| Class identification | 10% |
| Attributes and operations | 10% |
| Visibility and abstraction | 10% |
| Relationships | 15% |
| Multiplicity | 10% |
| Inheritance and interfaces | 10% |
| Object diagram correctness | 10% |
| Package organisation | 5% |
| Diagram readability | 10% |
| Documentation | 10% |
| **Total** | **100%** |

---

# 30. Advanced Engineering Challenge 🔥

## Challenge ID: `STAGE-VI-M32-C01`

### Name: Modular AI Companion Platform — UML Structural Design

Design a structural model for an AI companion platform.

The system includes:

- User.
- Conversation.
- Message.
- Memory.
- AIModelProvider.
- VoiceProvider.
- SearchProvider.
- NotificationProvider.
- ToolIntegration.
- UserPreference.

### Tasks

1. Create a class diagram.
2. Identify interfaces and abstract classes.
3. Model conversation-message relationships.
4. Model user-memory relationships.
5. Represent external service integrations.
6. Define multiplicity.
7. Identify composition candidates.
8. Identify aggregation candidates.
9. Model dependency direction.
10. Create an object diagram for one example conversation.
11. Organise the classes into packages.
12. Explain why your design supports future extensions.

### Advanced design question

Suppose the AI platform supports five different model providers.

Should every conversation class contain separate methods for every provider?

Or should the model provider implementations fulfil a shared contract?

Represent your decision using UML.

Explain the advantages and trade-offs.

---

# 31. Technical Assessment 📝

## Section A — Fundamentals

1. Define UML.
2. What is a class diagram?
3. What is an object diagram?
4. Differentiate structural and behavioural diagrams.
5. Explain the three compartments of a UML class box.
6. Explain UML visibility symbols.
7. What is an attribute?
8. What is an operation?
9. How are static members represented?
10. How are abstract classes represented?

## Section B — Relationships

11. Define association.
12. Define aggregation.
13. Define composition.
14. Differentiate aggregation and composition.
15. What is generalisation?
16. What is realisation?
17. Define dependency.
18. Explain multiplicity.
19. What is an association class?
20. What is a navigable association?

## Section C — Application

21. Draw a class diagram for a library management system.
22. Draw an object diagram containing two students and one course.
23. Model a one-to-many relationship.
24. Model a many-to-many relationship using an association class.
25. Explain the position of the UML composition diamond.
26. Explain generalisation and realisation with examples.
27. Create a diagram containing an abstract class and two subclasses.
28. Model an interface with three implementations.
29. Explain the difference between a class diagram and an object diagram.
30. Create a UML package structure for an e-commerce application.

---

# 32. Professional Assessment 🤝

| Skill | Evidence |
|---|---|
| UML Fundamentals | Correct notation |
| Class Modelling | Accurate class specifications |
| Object Modelling | Valid instance snapshot |
| Relationships | Correct semantic modelling |
| Multiplicity | Correct cardinality |
| Inheritance | Correct generalisation |
| Interfaces | Correct realisation |
| Ownership | Justified aggregation and composition |
| Diagramming | Readable PlantUML or Mermaid |
| Documentation | Version-controlled specifications |
| Design Review | Ability to explain and defend choices |

---

# 33. Mastery and Progress Tracker 📊

| Learning Area | Status |
|---|---|
| UML Fundamentals | ⬜ Not Started |
| Structural vs Behavioural Diagrams | ⬜ Not Started |
| Class Diagrams | ⬜ Not Started |
| Class Compartments | ⬜ Not Started |
| Visibility | ⬜ Not Started |
| Attributes and Operations | ⬜ Not Started |
| Static and Abstract Members | ⬜ Not Started |
| Object Diagrams | ⬜ Not Started |
| Object Identity and Links | ⬜ Not Started |
| Association | ⬜ Not Started |
| Multiplicity | ⬜ Not Started |
| Aggregation | ⬜ Not Started |
| Composition | ⬜ Not Started |
| Generalisation | ⬜ Not Started |
| Realisation | ⬜ Not Started |
| Dependency | ⬜ Not Started |
| Association Classes | ⬜ Not Started |
| Constraints and Stereotypes | ⬜ Not Started |
| Package Organisation | ⬜ Not Started |
| PlantUML | ⬜ Not Started |
| Mermaid | ⬜ Not Started |
| Multi-Language Mapping | ⬜ Not Started |
| Assignment | ⬜ Not Started |
| Engineering Challenge | ⬜ Not Started |

### Mastery Levels

| Level | Description |
|---|---|
| L0 | Not Started |
| L1 | UML Notation Understood |
| L2 | Basic Diagrams Created |
| L3 | Complete Structural Models Produced |
| L4 | Complex Models Reviewed and Improved |
| L5 | Professional Design Decisions Defended |

---

# 34. Completion Criteria 🎓

Module 32 is complete when you can:

- [ ] Explain the purpose of UML.
- [ ] Identify structural and behavioural diagrams.
- [ ] Create class diagrams.
- [ ] Represent attributes and operations.
- [ ] Use visibility symbols correctly.
- [ ] Represent static and abstract features.
- [ ] Create object diagrams.
- [ ] Explain object links.
- [ ] Model associations.
- [ ] Apply multiplicity.
- [ ] Model aggregation and composition.
- [ ] Model generalisation and realisation.
- [ ] Represent dependencies.
- [ ] Use association classes.
- [ ] Understand constraints and stereotypes.
- [ ] Organise packages.
- [ ] Generate diagrams using PlantUML.
- [ ] Create Markdown diagrams using Mermaid.
- [ ] Complete `STAGE-VI-M32-A01`.
- [ ] Present and defend your structural design.

---

# 35. Recommended Learning Resources 📖

- UML specification — https://www.omg.org/spec/UML/
- Object Management Group — https://www.omg.org/
- PlantUML — https://plantuml.com/
- Mermaid — https://mermaid.js.org/
- diagrams.net — https://www.diagrams.net/
- UML modelling reference — https://www.uml-diagrams.org/

Use the UML specification for formal notation and semantics, and practical diagramming tools for implementation.

---

# 36. The Final Mental Model 🧠

Let's summarise the entire module in one visualisation.

```text
             🧠 UML STRUCTURAL MODELLING
                         |
             +-----------+-----------+
             |                       |
             v                       v
        CLASS DIAGRAM           OBJECT DIAGRAM
             |                       |
             v                       v
        Class Blueprint         Instance Snapshot
             |                       |
       +-----+-----+                 |
       |     |     |                 |
       v     v     v                 v
    Class  Attributes            Object Values
    Names  Operations            Object Links
       |     |     |                 |
       +-----+-----+-----------------+
                         |
                         v
                 RELATIONSHIPS
                         |
       +--------+--------+--------+--------+
       |        |        |        |        |
       v        v        v        v        v
   Association Aggreg. Composition Inherit. Dependency
                         |
                         v
                 MULTIPLICITY
                         |
                         v
                STRUCTURAL MODEL
                         |
                         v
                SOFTWARE DESIGN
```

## Golden Rules 🏆

1. UML is a modelling language, not a programming language.
2. A class diagram describes classifiers and their structure.
3. An object diagram shows instances and links at a particular snapshot.
4. Class names, attributes and operations have different compartments.
5. Visibility symbols communicate access.
6. Multiplicity defines how many instances participate in a relationship.
7. Association does not automatically imply ownership.
8. Aggregation and composition have different lifecycle semantics.
9. Generalisation represents specialisation.
10. Realisation represents fulfilment of a specification.
11. Dependency represents usage or reliance.
12. An association class models information belonging to a relationship.
13. Diagrams should be readable, accurate and consistent.
14. UML must be translated carefully into the semantics of the target language.
15. A diagram should communicate design decisions, not merely decorate documentation.

---

# 37. Module Status 🚀

| Component | Status |
|---|---|
| UML Fundamentals | Documentation Complete |
| Class Diagram Concepts | Documentation Complete |
| Object Diagram Concepts | Documentation Complete |
| Visibility and Operations | Documentation Complete |
| UML Relationships | Documentation Complete |
| Multiplicity | Documentation Complete |
| Abstract Classes and Interfaces | Documentation Complete |
| Constraints and Stereotypes | Documentation Complete |
| PlantUML | Documentation Complete |
| Mermaid | Documentation Complete |
| Multi-Language Perspective | Documentation Complete |
| Practical Labs | Pending Execution |
| Professional Assignment | Pending Execution |
| Advanced Engineering Challenge | Pending Execution |
| Mastery Assessment | Pending Execution |

**Next Module: Module 33 — UML Sequence, Activity and State Diagrams** 🎬

In Module 32, we learned how software is structurally organised.

In Module 33, we will learn how objects communicate, how workflows execute and how system states change over time.

**Module 32 takeaway:** A class diagram shows the blueprint of your software; an object diagram shows what that blueprint looks like when actual objects exist and interact. 🧠📐
