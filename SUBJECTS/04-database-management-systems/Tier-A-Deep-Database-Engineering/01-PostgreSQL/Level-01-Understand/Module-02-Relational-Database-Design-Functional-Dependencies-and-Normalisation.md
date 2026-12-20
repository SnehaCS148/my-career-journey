# 🐘 PostgreSQL L1 — Module 02: Relational Database Design, Functional Dependencies and Normalisation

> 🧠 Learn to transform messy data into a well-designed database using mathematical reasoning and practical engineering.

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L1 — Understand  
**Module:** 02 — Relational Database Design, Functional Dependencies and Normalisation  
**Difficulty:** Beginner → Intermediate → Engineering Foundations

---

# 🌱 0. The Mission: Become a Database Architect

Imagine you're hired by a university to build its student management system. 🏫

The university gives you this spreadsheet:

| Student ID | Student Name | Department | Course ID | Course Name | Teacher |
|---|---|---|---|---|---|
| 101 | Aman | CSE | C01 | DBMS | Sharma |
| 101 | Aman | CSE | C02 | OS | Verma |
| 102 | Rahul | ECE | C01 | DBMS | Sharma |
| 103 | Priya | CSE | C01 | DBMS | Sharma |
| 103 | Priya | CSE | C03 | Networks | Singh |

At first glance, everything looks fine. 😎

All the information is in one place, and we can read it easily.

But now imagine the university has:

- 50,000 students.
- 500 courses.
- 2,000 teachers.
- Multiple semesters.
- Millions of registration records.

Suddenly, the same information gets repeated thousands of times. 😵‍💫

Now the university asks you to perform some operations.

### 🔴 Problem A — Updating Information

Suppose the teacher of DBMS changes from Sharma to Mehta.

How many rows must you update?

Every row containing the DBMS course information.

If you update some rows but forget others, the database contains contradictory information.

### 🔴 Problem B — Inserting Information

The university introduces a new course:

```text
Course ID: C04
Course Name: Artificial Intelligence
Teacher: Kapoor
```

But nobody has registered for it yet.

Can you insert the course without inventing a student record?

Your table structure might make this difficult.

### 🔴 Problem C — Deleting Information

Suppose Rahul is the only student registered for a particular course.

If you delete Rahul's registration and your table stores course information only in registration records, you might accidentally lose the only copy of that course's details.

### 🧠 The Big Question

Why are these problems happening?

Because we have mixed several different types of information into one table without carefully analysing their dependencies.

This is where **relational database design** and **normalisation** become important.

Our mission is to understand the rules that help prevent these problems.

---

# 🧩 PART 1 — WHAT IS DATABASE DESIGN?

## 1.1 Database Design in Simple Language

Database design is the process of deciding:

- What information must be stored.
- How that information should be organised.
- Which entities should exist.
- What attributes belong to each entity.
- How different entities are related.
- Which constraints must be enforced.
- How the design should support application requirements.

Think of building a house. 🏠

Before constructing walls, you need a blueprint.

Similarly, before creating database tables, you need a data model.

```text
       REAL-WORLD REQUIREMENT
                 │
                 ▼
        UNDERSTAND THE DATA
                 │
                 ▼
        IDENTIFY ENTITIES
                 │
                 ▼
        IDENTIFY ATTRIBUTES
                 │
                 ▼
       IDENTIFY RELATIONSHIPS
                 │
                 ▼
       DEFINE KEYS AND RULES
                 │
                 ▼
          DATABASE SCHEMA
                 │
                 ▼
       POSTGRESQL IMPLEMENTATION
```

💡 **Engineering principle:** A database schema should represent the actual requirements of the system, not merely the shape of the first spreadsheet someone gives you.

## 1.2 Three Important Levels of Database Design

Database design is commonly understood through three levels.

### 1️⃣ Conceptual Design

This describes what information the system needs without committing to a particular DBMS implementation.

Example:

```text
UNIVERSITY
│
├── STUDENT
├── DEPARTMENT
├── COURSE
└── TEACHER
```

At this stage, we identify entities and relationships.

### 2️⃣ Logical Design

This describes the data structures and relationships more precisely.

Example:

```text
STUDENT(
    Student_ID,
    Student_Name,
    Department_ID
)

DEPARTMENT(
    Department_ID,
    Department_Name
)
```

We identify keys, constraints, and relationships.

Relational theory, functional dependencies, and normalisation are particularly important at this level.

### 3️⃣ Physical Design

This describes how the logical design is implemented in a particular DBMS.

For PostgreSQL, this includes decisions about:

- Data types.
- Indexes.
- Storage.
- Partitioning.
- Physical access patterns.
- Performance-related configuration.

We will investigate physical design more deeply in later modules.

### 🧠 Visual Memory

```text
CONCEPTUAL → WHAT DATA EXISTS?
     │
     ▼
LOGICAL    → HOW IS DATA STRUCTURED?
     │
     ▼
PHYSICAL   → HOW IS IT IMPLEMENTED?
```

---

# 🧬 PART 2 — FUNCTIONAL DEPENDENCIES

Now we reach the mathematical heart of normalisation.

Don't worry; we'll build this slowly. 😄

## 2.1 First, Understand a Simple Rule

Imagine a university has student records.

| Student ID | Student Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Priya |

Suppose every student ID uniquely identifies one student.

If I tell you:

```text
Student ID = 101
```

You can determine:

```text
Student Name = Aman
```

The student ID determines the student name.

This is called a **functional dependency**.

## 2.2 Formal Definition

A functional dependency is a constraint between attributes in a relation.

It is written as:

```text
X → Y
```

Read it as:

**X functionally determines Y.**

Here:

- `X` is the determinant.
- `Y` is the dependent attribute set.

For example:

```text
Student_ID → Student_Name
```

This means that whenever two tuples have the same Student_ID, they must also have the same Student_Name.

### 🧠 Important: What It Does NOT Mean

It does not mean that the student ID is calculated mathematically from the student name.

It means that the database's valid data must follow a particular rule.

For example:

| Student ID | Student Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Aman |

This is valid under the dependency:

```text
Student_ID → Student_Name
```

Why?

Each student ID still determines exactly one student name.

However, this would violate the dependency:

| Student ID | Student Name |
|---|---|
| 101 | Aman |
| 101 | Rahul |

The same student ID determines two different names.

That violates the stated rule.

## 2.3 A Real-Life Analogy: Identity Card

Imagine an identity card system.

```text
IDENTITY CARD
│
├── ID: 501
├── Name: Aman
└── Department: CSE
```

If the ID is unique, it determines the associated person's attributes.

```text
ID → Name
ID → Department
ID → Other fixed personal attributes
```

But the reverse may not hold.

For example:

```text
Name ↛ ID
```

Two different people may share the same name.

The crossed arrow indicates that the functional dependency does not generally hold.

---

# 🔍 PART 3 — UNDERSTANDING FUNCTIONAL DEPENDENCIES MATHEMATICALLY

Let's go deeper.

Consider relation:

```text
STUDENT(
    Student_ID,
    Student_Name,
    Department
)
```

Suppose its current data is:

| Student ID | Student Name | Department |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Priya | CSE |
| 104 | Neha | IT |

We assume the business rule:

**Every student ID identifies exactly one student name and department.**

Therefore:

```text
Student_ID → Student_Name, Department
```

This is one functional dependency with multiple attributes on the right-hand side.

It is also equivalent to:

```text
Student_ID → Student_Name

Student_ID → Department
```

## 3.1 Determinant

The left-hand side of a functional dependency is called the determinant.

For:

```text
Student_ID → Student_Name
```

The determinant is:

```text
Student_ID
```

## 3.2 Dependent Attributes

The attributes on the right-hand side are determined by the determinant.

For:

```text
Student_ID → Student_Name, Department
```

The dependent attributes are:

- Student_Name.
- Department.

## 3.3 Functional Dependency Is About Rules, Not Accidental Data

This distinction is extremely important.

Consider:

| Student ID | Student Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Priya |

We cannot conclude that:

```text
Student_Name → Student_ID
```

is valid merely because the names happen to be different in this small sample.

The university may later admit another student named Aman.

Functional dependencies must be derived from the real-world rules and constraints of the system.

💡 **Golden rule:** Never discover a functional dependency merely by looking at a small sample and assuming the pattern will always hold.

---

# 🧠 PART 4 — TYPES OF FUNCTIONAL DEPENDENCIES

Let's study the major types.

## 4.1 Trivial Functional Dependency

A functional dependency is trivial if the right-hand side is a subset of the left-hand side.

Example:

```text
{Student_ID, Name} → Name
```

Why?

Because `Name` is already included in the left-hand side.

Another example:

```text
{A, B} → A
```

The dependency is always satisfied.

### Memory Trick

If everything on the right already exists on the left, the dependency is trivial. 😄

## 4.2 Non-Trivial Functional Dependency

A functional dependency is non-trivial when at least one attribute on the right-hand side is not included in the left-hand side.

Example:

```text
Student_ID → Student_Name
```

Here, Student_Name is not part of Student_ID.

Therefore, it is non-trivial.

## 4.3 Completely Non-Trivial Functional Dependency

A dependency is completely non-trivial when the left-hand and right-hand sides have no attributes in common.

Example:

```text
Student_ID → Student_Name
```

The two attribute sets are disjoint.

## 4.4 Full Functional Dependency

An attribute is fully functionally dependent on a set of attributes when it depends on the entire determinant and not on any proper subset of that determinant.

Consider:

```text
RESULT(
    Student_ID,
    Course_ID,
    Marks
)
```

Assume each student can have one result per course.

The dependency is:

```text
{Student_ID, Course_ID} → Marks
```

Can Student_ID alone determine Marks?

No.

A student can receive different marks in different courses.

Can Course_ID alone determine Marks?

No.

A course contains multiple students with different marks.

Therefore, both attributes are required.

This is a full functional dependency.

### Visualise It

```text
Student_ID ───────┐
                 ├──────▶ Marks
Course_ID ────────┘

Neither attribute alone is sufficient.
The combination is required.
```

## 4.5 Partial Functional Dependency

A partial dependency occurs when a non-prime attribute depends on only part of a composite candidate key.

Consider:

```text
RESULT(
    Student_ID,
    Course_ID,
    Student_Name,
    Course_Name,
    Marks
)
```

Assume:

```text
{Student_ID, Course_ID}
```

is the candidate key.

Functional dependencies:

```text
Student_ID → Student_Name

Course_ID → Course_Name

{Student_ID, Course_ID} → Marks
```

Notice:

- Student_Name depends only on Student_ID.
- Course_Name depends only on Course_ID.
- Marks depends on the complete composite key.

Therefore, the first two are partial dependencies relative to the composite key.

### 🧠 Visualise the Problem

```text
              COMPOSITE KEY
          ┌───────────────┐
          │               │
          ▼               ▼
     Student_ID       Course_ID
          │               │
          ▼               ▼
     Student_Name     Course_Name

          BOTH TOGETHER
                │
                ▼
              Marks
```

This problem is central to understanding Second Normal Form.

## 4.6 Transitive Functional Dependency

A transitive dependency occurs when an attribute is functionally determined through another non-key attribute.

Consider:

```text
EMPLOYEE(
    Employee_ID,
    Department_ID,
    Department_Name
)
```

Suppose:

```text
Employee_ID → Department_ID

Department_ID → Department_Name
```

Therefore, by transitivity:

```text
Employee_ID → Department_Name
```

### Visualise the Chain

```text
Employee_ID
     │
     ▼
Department_ID
     │
     ▼
Department_Name
```

The employee ID determines the department name through Department_ID.

This type of dependency is important when understanding Third Normal Form.

---

# 🧰 PART 5 — ARM YOURSELF WITH ARMSTRONG'S AXIOMS

Armstrong's axioms are inference rules used to derive functional dependencies.

They form a sound and complete inference system for functional dependencies.

Sounds complicated?

Let's make it simple. 😄

Imagine you know certain database rules.

You want to derive other rules logically from them.

Armstrong's axioms provide the mathematical tools to do that.

## 5.1 Reflexivity Rule

If Y is a subset of X, then:

```text
X → Y
```

Example:

```text
{Student_ID, Name} → Student_ID
```

The dependency is trivial.

## 5.2 Augmentation Rule

If:

```text
X → Y
```

Then:

```text
XZ → YZ
```

Example:

Given:

```text
Student_ID → Student_Name
```

We can derive:

```text
{Student_ID, Course_ID}
→
{Student_Name, Course_ID}
```

We added Course_ID to both sides.

## 5.3 Transitivity Rule

If:

```text
X → Y

Y → Z
```

Then:

```text
X → Z
```

Example:

```text
Employee_ID → Department_ID

Department_ID → Department_Name
```

Therefore:

```text
Employee_ID → Department_Name
```

## 5.4 Three Common Derived Rules

These are frequently used in database-theory problems.

### Union Rule

If:

```text
X → Y

X → Z
```

Then:

```text
X → YZ
```

### Decomposition Rule

If:

```text
X → YZ
```

Then:

```text
X → Y

X → Z
```

### Pseudotransitivity Rule

If:

```text
X → Y

WY → Z
```

Then:

```text
WX → Z
```

### 🧠 Armstrong's Axiom Memory Map

```text
          FUNCTIONAL DEPENDENCIES
                    │
          ┌─────────┼─────────┐
          │         │         │
          ▼         ▼         ▼
      REFLEXIVITY AUGMENTATION TRANSITIVITY
          │         │         │
          └─────────┼─────────┘
                    │
                    ▼
             DERIVED RULES
                    │
          ┌─────────┼─────────┐
          ▼         ▼         ▼
         UNION  DECOMPOSITION PSEUDOTRANSITIVITY
```

These rules will help us calculate attribute closures and candidate keys.

---

# 🔐 PART 6 — ATTRIBUTE CLOSURE

This is one of the most useful tools for solving functional-dependency problems.

## 6.1 What Is Attribute Closure?

The closure of an attribute set X, written as:

```text
X+
```

is the set of all attributes functionally determined by X under a given set of functional dependencies.

In simpler words:

**If you know the values of X, what other attributes can you logically determine?**

Let's solve a problem.

## 6.2 Worked Example

Consider relation:

```text
R(A, B, C, D, E)
```

Functional dependencies:

```text
A → B

B → C

AC → D

D → E
```

Find:

```text
A+
```

### Step 1 — Start with A

```text
A+ = {A}
```

We initially know only A.

### Step 2 — Apply A → B

Since A determines B:

```text
A+ = {A, B}
```

### Step 3 — Apply B → C

Since we now know B, we can determine C.

```text
A+ = {A, B, C}
```

### Step 4 — Apply AC → D

We know both A and C.

Therefore, we can determine D.

```text
A+ = {A, B, C, D}
```

### Step 5 — Apply D → E

We know D, so we can determine E.

```text
A+ = {A, B, C, D, E}
```

### Final Answer

```text
A+ = {A, B, C, D, E}
```

Since the closure contains every attribute of R, A is a super key.

Because A contains only one attribute, it has no proper non-empty subset that could be a smaller super key.

Therefore, A is also a candidate key.

### 🧠 Attribute Closure Algorithm

```text
START
  │
  ▼
Initialize X+ = X
  │
  ▼
Find dependencies whose
left side is contained in X+
  │
  ▼
Add their right-side
attributes to X+
  │
  ▼
Did X+ change?
  │
 ┌┴─────────┐
 │          │
 YES        NO
 │          │
 ▼          ▼
Repeat    STOP
```

### Pseudocode

```text
closure(X, F):

    result = X

    repeat:
        previous = result

        for each dependency A → B in F:
            if A is a subset of result:
                result = result ∪ B

    until result = previous

    return result
```

## 6.3 How Does Closure Help Find Candidate Keys?

Suppose relation R contains attributes:

```text
R(A, B, C, D)
```

Functional dependencies:

```text
A → B

B → C

C → D
```

Find the closure of A.

```text
A+ = {A, B, C, D}
```

A determines every attribute.

Therefore:

```text
Candidate Key = {A}
```

## 6.4 Find Candidate Keys Using Closure

Consider:

```text
R(A, B, C, D)
```

Dependencies:

```text
A → B

B → A

AC → D

D → C
```

Let's investigate.

### Test A+

Start:

```text
A+ = {A}
```

Using A → B:

```text
A+ = {A, B}
```

We cannot derive C or D.

So A is not a super key.

### Test AC+

Start:

```text
AC+ = {A, C}
```

Using A → B:

```text
AC+ = {A, B, C}
```

Using AC → D:

```text
AC+ = {A, B, C, D}
```

Therefore, AC is a super key.

Check its minimality:

- A alone is not a super key.
- C alone is not a super key.

Therefore:

```text
AC is a candidate key.
```

### Test BC+

Start:

```text
BC+ = {B, C}
```

Using B → A:

```text
BC+ = {A, B, C}
```

Using AC → D:

```text
BC+ = {A, B, C, D}
```

Therefore:

```text
BC is also a candidate key.
```

### Final Answer

```text
Candidate Keys:

{A, C}
{B, C}
```

💡 This is why attribute closure is so useful: it lets us prove whether an attribute set is a key rather than guessing.

---

# 🧬 PART 7 — WHAT IS NORMALISATION?

Now we can finally understand normalisation properly.

## 7.1 Definition

Normalisation is the process of organising relational schemas to reduce undesirable redundancy and prevent certain insertion, update, and deletion anomalies.

It uses principles based on functional dependencies and other relational constraints.

Think of it as organising a messy cupboard. 🧹

```text
BEFORE
┌───────────────────────────┐
│ Clothes + Books + Food    │
│ Everything mixed together│
│ Repeated information     │
│ Difficult to maintain    │
└───────────────────────────┘

             │
             ▼
        NORMALISATION

             │
             ▼

AFTER
┌───────────────┐
│ Clothes       │
├───────────────┤
│ Books         │
├───────────────┤
│ Food          │
└───────────────┘
```

In database design, we separate information according to its dependencies and relationships.

## 7.2 Why Do We Need Normalisation?

Consider this table:

| Student ID | Student Name | Department ID | Department Name |
|---|---|---|---|
| 101 | Aman | 1 | CSE |
| 102 | Rahul | 1 | CSE |
| 103 | Priya | 2 | ECE |
| 104 | Neha | 1 | CSE |

Notice that the CSE department information appears repeatedly.

Suppose:

```text
Student_ID → Student_Name, Department_ID

Department_ID → Department_Name
```

The department name depends on Department_ID, not directly on the student's identity.

We can separate the information into two relations.

**STUDENTS**

| Student ID | Student Name | Department ID |
|---|---|---|
| 101 | Aman | 1 |
| 102 | Rahul | 1 |
| 103 | Priya | 2 |
| 104 | Neha | 1 |

**DEPARTMENTS**

| Department ID | Department Name |
|---|---|
| 1 | CSE |
| 2 | ECE |

Now the department name is stored once in its own relation.

This reduces unnecessary repetition.

---

# 🚨 PART 8 — THREE DATABASE ANOMALIES

Before studying normal forms, understand the problems they help prevent.

## 8.1 Insertion Anomaly

An insertion anomaly occurs when the structure of a table makes it difficult to insert one fact without inserting another unrelated fact.

Example:

A new department is created:

```text
Department_ID = 3
Department_Name = Mechanical
```

But no students have joined it yet.

If the only table is:

```text
STUDENTS(
    Student_ID,
    Student_Name,
    Department_ID,
    Department_Name
)
```

you may be unable to store the department independently without inventing a student.

That is an insertion anomaly.

## 8.2 Update Anomaly

An update anomaly occurs when the same fact is stored in multiple places and must be updated consistently.

Example:

| Student ID | Department ID | Department Name |
|---|---|---|
| 101 | 1 | CSE |
| 102 | 1 | CSE |
| 103 | 1 | CSE |

Suppose CSE is renamed.

You must update every row.

If one row remains unchanged, the database becomes inconsistent.

## 8.3 Deletion Anomaly

A deletion anomaly occurs when deleting one record unintentionally removes another fact that should have been retained.

Example:

| Student ID | Course ID | Course Name |
|---|---|---|
| 101 | C01 | DBMS |

If this is the only record containing the course information, deleting the student's registration might also remove the only stored representation of the course.

The course itself should be represented independently.

### 🧠 The Three-Anomaly Memory Machine

```text
              BAD DATABASE DESIGN
                       │
          ┌────────────┼────────────┐
          │            │            │
          ▼            ▼            ▼
       INSERT        UPDATE       DELETE
       ANOMALY       ANOMALY      ANOMALY
          │            │            │
          ▼            ▼            ▼
       Can't add    Must update   Lose another
       one fact     many copies   important fact
       alone
```

---

# 🥇 PART 9 — FIRST NORMAL FORM (1NF)

Let's start with the first normal form.

## 9.1 Definition

A relation is in First Normal Form when its attributes contain values that are atomic with respect to the chosen relational model and each tuple has a single value for each attribute.

In a conventional relational design, this means avoiding repeating groups and multi-valued fields.

## 9.2 Understand Through an Example

Consider:

| Student ID | Name | Phone Numbers |
|---|---|---|
| 101 | Aman | 9876, 8765 |
| 102 | Rahul | 7654 |

The Phone Numbers column contains multiple values in one field.

This is not a conventional 1NF design.

Why?

Because we are treating a single attribute as a container for a list of phone numbers.

## 9.3 Convert into 1NF

One possible design:

**STUDENTS**

| Student ID | Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |

**STUDENT_PHONES**

| Student ID | Phone Number |
|---|---|
| 101 | 9876 |
| 101 | 8765 |
| 102 | 7654 |

Now each phone number is represented as an individual value.

### 🧠 Visual Transformation

```text
BEFORE — MULTIPLE VALUES IN ONE FIELD

┌───────────┬─────────────┐
│ Student   │ Phone       │
├───────────┼─────────────┤
│ Aman      │ 9876, 8765  │
└───────────┴─────────────┘

               │
               ▼

AFTER — SEPARATE RECORDS

┌───────────┬─────────────┐
│ Student   │ Phone       │
├───────────┼─────────────┤
│ Aman      │ 9876        │
│ Aman      │ 8765        │
└───────────┴─────────────┘
```

## 9.4 PostgreSQL Implementation

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE student_phones (
    student_id INTEGER REFERENCES students(student_id),
    phone_number TEXT NOT NULL,
    PRIMARY KEY (student_id, phone_number)
);
```

Notice that we used TEXT for phone numbers.

Why?

Phone numbers are identifiers, not quantities used for arithmetic.

Storing them as text avoids issues with leading zeros, formatting, and country prefixes.

## 9.5 Important Clarification About Atomicity

Atomicity does not mean every value must be a single character or that complex types are forbidden.

For example, a full address may be considered one attribute in one application and several attributes in another.

The correct representation depends on the operations and semantics required by the system.

PostgreSQL supports arrays and JSONB, but using them does not automatically make a schema good or bad.

The relational design question is whether the chosen representation satisfies the intended model and access requirements.

### 🎯 1NF Checklist

A conventional 1NF design should:

- Avoid repeating groups.
- Represent each attribute value according to its defined domain.
- Avoid storing lists as an unstructured substitute for related records.
- Give each row a reliable way to be identified through an appropriate key.

---

# 🥈 PART 10 — SECOND NORMAL FORM (2NF)

Now we move one step further.

## 10.1 Definition

A relation is in Second Normal Form if:

1. It is in 1NF.
2. Every non-prime attribute is fully functionally dependent on every candidate key.

Let's decode this.

- **Prime attribute:** An attribute that belongs to at least one candidate key.
- **Non-prime attribute:** An attribute that does not belong to any candidate key.
- **Full dependency:** The attribute depends on the entire candidate key, not just part of it.

## 10.2 The Main Problem: Partial Dependency

Consider:

```text
RESULT(
    Student_ID,
    Course_ID,
    Student_Name,
    Course_Name,
    Marks
)
```

Assume the candidate key is:

```text
{Student_ID, Course_ID}
```

Functional dependencies:

```text
Student_ID → Student_Name

Course_ID → Course_Name

{Student_ID, Course_ID} → Marks
```

Look carefully.

Student_Name depends only on Student_ID.

Course_Name depends only on Course_ID.

But our candidate key contains both attributes.

Therefore, the non-prime attributes Student_Name and Course_Name are partially dependent on the candidate key.

The relation violates 2NF.

## 10.3 Why Is This Bad?

Imagine Student_ID 101 registers for five courses.

The student's name is repeated five times.

Similarly, the course name may be repeated for every student registered in that course.

This creates redundancy and update anomalies.

## 10.4 Convert into 2NF

Decompose the relation into three relations.

### STUDENTS

| Student_ID | Student_Name |
|---|---|
| 101 | Aman |
| 102 | Rahul |

### COURSES

| Course_ID | Course_Name |
|---|---|
| C01 | DBMS |
| C02 | OS |

### RESULTS

| Student_ID | Course_ID | Marks |
|---|---|---:|
| 101 | C01 | 85 |
| 101 | C02 | 90 |
| 102 | C01 | 78 |

Now:

```text
STUDENT_ID → STUDENT_NAME

COURSE_ID → COURSE_NAME

{STUDENT_ID, COURSE_ID} → MARKS
```

The partial dependencies have been removed from the original result relation.

### 🧠 The 2NF Transformation

```text
             ORIGINAL TABLE
                    │
                    ▼
           COMPOSITE CANDIDATE KEY
             ┌──────┴──────┐
             │             │
             ▼             ▼
        STUDENT_ID     COURSE_ID
             │             │
             ▼             ▼
        STUDENT_NAME   COURSE_NAME
             │             │
             └──────┬──────┘
                    │
              DECOMPOSE
                    │
        ┌───────────┼───────────┐
        ▼           ▼           ▼
     STUDENTS    COURSES      RESULTS
```

## 10.5 Important Exam Concept

If every candidate key of a relation consists of a single attribute, and the relation is in 1NF, it automatically satisfies 2NF.

Why?

A single-attribute key has no proper non-empty subset that could determine a non-prime attribute through a partial dependency.

### 🎯 2NF Checklist

- Relation must already satisfy 1NF.
- Identify all candidate keys.
- Identify prime and non-prime attributes.
- Check whether non-prime attributes depend on complete candidate keys.
- Remove partial dependencies where they violate 2NF.

---

# 🥉 PART 11 — THIRD NORMAL FORM (3NF)

Now we investigate transitive dependencies.

## 11.1 Definition

A relation is in Third Normal Form if, for every non-trivial functional dependency:

```text
X → A
```

at least one of these conditions holds:

1. X is a super key.
2. A is a prime attribute.

This is the formal definition.

A common intuitive description is:

**A relation in 2NF should not contain inappropriate transitive dependencies of non-prime attributes on candidate keys.**

The formal definition is more precise, especially when multiple candidate keys exist.

## 11.2 Understand Through an Example

Consider:

```text
EMPLOYEE(
    Employee_ID,
    Employee_Name,
    Department_ID,
    Department_Name
)
```

Assume:

```text
Employee_ID → Employee_Name, Department_ID

Department_ID → Department_Name
```

Therefore:

```text
Employee_ID → Department_Name
```

through Department_ID.

Our employee table stores department information repeatedly.

## 11.3 Why Is This a Problem?

Suppose the university has 100 employees in CSE.

The department name appears 100 times.

If the department is renamed, many rows must be updated.

This creates an update anomaly.

## 11.4 Convert into 3NF

Separate the department information.

**EMPLOYEES**

| Employee_ID | Employee_Name | Department_ID |
|---|---|---|
| 1 | Aman | 10 |
| 2 | Rahul | 10 |
| 3 | Priya | 20 |

**DEPARTMENTS**

| Department_ID | Department_Name |
|---|---|
| 10 | CSE |
| 20 | ECE |

Now:

```text
Employee_ID → Employee_Name, Department_ID

Department_ID → Department_Name
```

The department name is stored in the department relation.

### 🧠 Visualise the Transformation

```text
BEFORE

Employee_ID
     │
     ▼
Department_ID
     │
     ▼
Department_Name


AFTER

EMPLOYEES                  DEPARTMENTS
┌──────────────┐           ┌──────────────────┐
│ Employee_ID  │           │ Department_ID    │
│ Employee_Name│           │ Department_Name  │
│ Department_ID│──────────▶│                  │
└──────────────┘           └──────────────────┘
```

## 11.5 Formal 3NF Example

Consider:

```text
R(A, B, C)
```

Functional dependencies:

```text
A → B

B → C
```

Assume A is the only candidate key.

Then:

```text
A+ = {A, B, C}
```

The dependency:

```text
B → C
```

violates 3NF because:

- B is not a super key.
- C is non-prime.

Therefore, the relation is not in 3NF.

A decomposition is:

```text
R1(A, B)

R2(B, C)
```

This separates the dependency structure.

### 🎯 3NF Checklist

- Relation must be in 2NF.
- Examine all relevant non-trivial functional dependencies.
- Check whether the determinant is a super key.
- If it is not, check whether the dependent attribute is prime.
- Decompose relations that violate the formal 3NF condition.

---

# 🏆 PART 12 — BOYCE-CODD NORMAL FORM (BCNF)

Now we reach a stricter normal form.

BCNF stands for **Boyce-Codd Normal Form**.

It is named after Raymond Boyce and Edgar F. Codd.

## 12.1 Definition

A relation is in BCNF if, for every non-trivial functional dependency:

```text
X → Y
```

X is a super key.

That's the entire rule.

Every non-trivial determinant must be a super key.

## 12.2 Why Do We Need BCNF?

Because 3NF can allow certain dependencies where the determinant is not a super key, provided the dependent attribute is prime.

BCNF removes this allowance.

Therefore:

```text
BCNF is stricter than 3NF.
```

Every relation in BCNF is in 3NF, but not every relation in 3NF is in BCNF.

## 12.3 A Classic Example

Consider:

```text
R(Student, Course, Instructor)
```

Assume the business rules:

1. A student can take multiple courses.
2. Each instructor teaches only one course.
3. A course may be taught by multiple instructors.
4. A student takes a particular course from a particular instructor at most once.

Functional dependencies:

```text
{Student, Instructor} → Course

Course → Instructor
```

Let's identify candidate keys.

### Find {Student, Instructor}+

Start:

```text
{Student, Instructor}+ = {Student, Instructor}
```

Using:

```text
{Student, Instructor} → Course
```

We get:

```text
{Student, Instructor, Course}
```

Therefore:

```text
{Student, Instructor}
```

is a candidate key.

### Find {Student, Course}+

Using:

```text
Course → Instructor
```

we obtain Instructor.

Therefore:

```text
{Student, Course}+ =
{Student, Course, Instructor}
```

So `{Student, Course}` is also a candidate key.

### Now Examine:

```text
Course → Instructor
```

Is Course a super key?

No.

A course can be taught by multiple instructors.

Is Instructor a prime attribute?

Yes.

Instructor belongs to candidate key `{Student, Instructor}`.

Therefore, this dependency satisfies the formal 3NF condition.

But it violates BCNF because Course is not a super key.

### 🎯 Conclusion

The relation is in 3NF but not BCNF.

This is an important example demonstrating that 3NF and BCNF are not identical.

## 12.4 BCNF Decomposition

We can decompose the relation into:

```text
COURSE_INSTRUCTOR(Course, Instructor)

STUDENT_COURSE(Student, Course)
```

Now inspect the dependencies.

In `COURSE_INSTRUCTOR`:

```text
Course → Instructor
```

Course is a key for this relation.

In `STUDENT_COURSE`, there is no non-trivial projected functional dependency under the given assumptions.

The decomposition is in BCNF.

### 🧠 Normal Form Ladder

```text
              UNNORMALISED
                    │
                    ▼
                   1NF
                    │
                    ▼
                   2NF
                    │
                    ▼
                   3NF
                    │
                    ▼
                  BCNF
```

Each step imposes additional restrictions.

---

# ⚖️ PART 13 — LOSSLESS DECOMPOSITION

Normalisation frequently involves splitting one relation into smaller relations.

But there's a serious question:

**Can we reconstruct the original information after splitting?**

This leads to lossless decomposition.

## 13.1 What Is Decomposition?

Suppose we have:

```text
R(A, B, C)
```

We split it into:

```text
R1(A, B)

R2(B, C)
```

This process is called decomposition.

## 13.2 What Is a Lossless Join?

A decomposition is lossless if joining the decomposed relations reconstructs exactly the original relation.

There must be no loss of information and no spurious tuples.

## 13.3 Simple Example

Original relation:

**STUDENT_DEPARTMENT**

| Student_ID | Department_ID | Department_Name |
|---|---|---|
| 101 | 1 | CSE |
| 102 | 1 | CSE |
| 103 | 2 | ECE |

Decompose into:

**STUDENTS**

| Student_ID | Department_ID |
|---|---|
| 101 | 1 |
| 102 | 1 |
| 103 | 2 |

**DEPARTMENTS**

| Department_ID | Department_Name |
|---|---|
| 1 | CSE |
| 2 | ECE |

Join them using Department_ID.

We reconstruct:

| Student_ID | Department_ID | Department_Name |
|---|---|---|
| 101 | 1 | CSE |
| 102 | 1 | CSE |
| 103 | 2 | ECE |

The original information is preserved.

## 13.4 The Formal Binary Lossless Condition

For a decomposition of R into R1 and R2, the decomposition is lossless with respect to functional dependencies F if:

```text
(R1 ∩ R2) → R1
```

or:

```text
(R1 ∩ R2) → R2
```

is implied by F.

In other words, the common attributes must functionally determine all attributes of at least one decomposed relation.

For our example:

```text
R1 = {Student_ID, Department_ID}

R2 = {Department_ID, Department_Name}
```

The intersection is:

```text
R1 ∩ R2 = {Department_ID}
```

We know:

```text
Department_ID → Department_Name
```

Therefore, Department_ID determines all attributes of R2.

The decomposition is lossless.

### 🧠 Visualise It

```text
             ORIGINAL RELATION
                     │
                DECOMPOSE
                     │
          ┌──────────┴──────────┐
          │                     │
          ▼                     ▼
        TABLE A               TABLE B
          │                     │
          └──────────┬──────────┘
                     │
                  JOIN
                     │
                     ▼
             RECONSTRUCTED DATA
                     │
                     ▼
              EXACT ORIGINAL
```

---

# 🔗 PART 14 — DEPENDENCY PRESERVATION

Lossless decomposition is not the only requirement.

We also care about dependency preservation.

## 14.1 What Does It Mean?

A decomposition is dependency-preserving if all the original functional dependencies can be enforced by checking the decomposed relations individually, without needing to join them.

Let's use an example.

Original relation:

```text
R(A, B, C)
```

Dependencies:

```text
A → B

B → C
```

Suppose we decompose into:

```text
R1(A, B)

R2(B, C)
```

The first dependency can be checked in R1.

The second can be checked in R2.

Therefore, both dependencies are preserved.

## 14.2 Why Is This Important?

Imagine enforcing a business rule requires joining several large tables every time data changes.

That may be more complex and expensive than enforcing the rule directly in one relation.

Dependency preservation can simplify integrity enforcement.

## 14.3 Lossless vs Dependency Preserving

| Property | Main question |
|---|---|
| Lossless decomposition | Can we reconstruct the original relation without spurious tuples? |
| Dependency preservation | Can we enforce the original dependencies using the decomposed relations individually? |

These are different properties.

A decomposition can be lossless without being dependency-preserving.

A good database design considers both.

---

# 🧮 PART 15 — A COMPLETE NORMALISATION WORKED EXAMPLE

Now let's combine everything.

Consider the relation:

```text
ENROLLMENT(
    Student_ID,
    Student_Name,
    Course_ID,
    Course_Name,
    Instructor_ID,
    Instructor_Name,
    Marks
)
```

Assume the following business rules:

1. Every Student_ID identifies one student name.
2. Every Course_ID identifies one course name.
3. Every Instructor_ID identifies one instructor name.
4. Every course is assigned to one instructor in this simplified model.
5. A student can register for multiple courses.
6. Each student has one result per course.

Functional dependencies:

```text
Student_ID → Student_Name

Course_ID → Course_Name, Instructor_ID

Instructor_ID → Instructor_Name

{Student_ID, Course_ID} → Marks
```

## Step 1 — Identify Candidate Key

The combination:

```text
{Student_ID, Course_ID}
```

determines:

- Student_Name through Student_ID.
- Course_Name through Course_ID.
- Instructor_ID through Course_ID.
- Instructor_Name through Instructor_ID.
- Marks through the complete combination.

Therefore:

```text
{Student_ID, Course_ID}
```

is a candidate key under the stated assumptions.

## Step 2 — Identify Partial Dependencies

The candidate key is composite.

But:

```text
Student_ID → Student_Name
```

and:

```text
Course_ID → Course_Name, Instructor_ID
```

depend on only part of the key.

Therefore, the relation violates 2NF.

## Step 3 — Decompose

Create:

**STUDENTS**

```text
STUDENTS(
    Student_ID,
    Student_Name
)
```

**COURSES**

```text
COURSES(
    Course_ID,
    Course_Name,
    Instructor_ID,
    Instructor_Name
)
```

**ENROLLMENTS**

```text
ENROLLMENTS(
    Student_ID,
    Course_ID,
    Marks
)
```

## Step 4 — Check for Transitive Dependency

In COURSES:

```text
Course_ID → Instructor_ID

Instructor_ID → Instructor_Name
```

Therefore:

```text
Course_ID → Instructor_Name
```

through Instructor_ID.

The instructor name is transitively dependent on Course_ID.

This violates 3NF because Instructor_ID is not a super key of COURSES and Instructor_Name is non-prime.

## Step 5 — Decompose Again

Create:

**INSTRUCTORS**

```text
INSTRUCTORS(
    Instructor_ID,
    Instructor_Name
)
```

**COURSES**

```text
COURSES(
    Course_ID,
    Course_Name,
    Instructor_ID
)
```

**STUDENTS**

```text
STUDENTS(
    Student_ID,
    Student_Name
)
```

**ENROLLMENTS**

```text
ENROLLMENTS(
    Student_ID,
    Course_ID,
    Marks
)
```

## Step 6 — Final Relationships

```text
          STUDENTS
              │
              │
              ▼
         ENROLLMENTS
              ▲
              │
              │
            COURSES
              │
              ▼
          INSTRUCTORS
```

## Step 7 — PostgreSQL Implementation

```sql
CREATE TABLE instructors (
    instructor_id INTEGER PRIMARY KEY,
    instructor_name TEXT NOT NULL
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    instructor_id INTEGER NOT NULL
        REFERENCES instructors(instructor_id)
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL
);

CREATE TABLE enrollments (
    student_id INTEGER REFERENCES students(student_id),
    course_id INTEGER REFERENCES courses(course_id),
    marks NUMERIC(5,2) CHECK (marks BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_id)
);
```

### 🏆 What Did We Achieve?

We separated:

- Student facts.
- Course facts.
- Instructor facts.
- Student-course registration facts.

Each fact now has a more appropriate place.

This reduces unnecessary duplication and makes the schema easier to maintain.

---

# ⚠️ PART 16 — DOES MORE NORMALISATION ALWAYS MEAN BETTER PERFORMANCE?

Here's where real-world engineering becomes interesting. 😎

A common beginner misconception is:

**"If normalisation is good, then more normalisation must always be better."**

Not necessarily.

Normalisation improves logical data organisation and helps prevent anomalies.

However, decomposing data into more relations may require additional joins for some queries.

Consider a reporting application that repeatedly needs:

```text
Student Name
Course Name
Instructor Name
Marks
```

With a normalised design, the query may involve multiple joins.

For some workloads, denormalisation may improve read performance.

## 16.1 What Is Denormalisation?

Denormalisation is the deliberate introduction of controlled redundancy or precomputed data to improve specific access patterns.

Examples include:

- Storing a frequently needed summary.
- Maintaining a materialized view.
- Duplicating selected read-optimised fields.
- Creating reporting tables.

However, denormalisation creates consistency and update responsibilities.

### 🧠 Engineering Trade-Off

```text
          NORMALISATION
                │
       ┌────────┴────────┐
       │                 │
       ▼                 ▼
 Less unnecessary   More relations
   redundancy        and joins
       │                 │
       └────────┬────────┘
                │
                ▼
         ENGINEERING
          TRADE-OFF
                │
                ▼
       WORKLOAD-BASED DESIGN
```

## 16.2 Example: E-Commerce

Imagine an order table.

A normalised design might store:

- Order.
- Customer.
- Product.
- Order items.

But an order may also need to preserve the product name and price at the time of purchase.

Why?

Because the current product name or price might change later.

A historical order should still represent what the customer actually purchased.

This is an intentional historical snapshot, not automatically a design mistake.

### 💡 Professional Principle

Normalisation is a tool for logical correctness.

Denormalisation is an engineering decision based on measured requirements.

Never denormalise simply because joins look scary. 😭

---

# 🧪 PART 17 — PRACTICAL LAB: NORMALISE A MESSY UNIVERSITY DATABASE

## 🎯 Mission

You have received this table:

```text
UNIVERSITY_RECORDS(
    Student_ID,
    Student_Name,
    Department_ID,
    Department_Name,
    Course_ID,
    Course_Name,
    Instructor_ID,
    Instructor_Name,
    Marks
)
```

Assume:

```text
Student_ID → Student_Name, Department_ID

Department_ID → Department_Name

Course_ID → Course_Name, Instructor_ID

Instructor_ID → Instructor_Name

{Student_ID, Course_ID} → Marks
```

### Task 1 — Identify the Candidate Key

Find the candidate key using attribute closure.

### Task 2 — Identify Partial Dependencies

Determine which non-prime attributes depend on only part of the composite key.

### Task 3 — Convert into 2NF

Decompose the relation to remove partial dependencies.

### Task 4 — Convert into 3NF

Identify transitive dependencies and decompose further.

### Task 5 — Check BCNF

For every non-trivial functional dependency, check whether the determinant is a super key.

### Task 6 — Check Losslessness

Verify whether the decompositions preserve the original information.

### Task 7 — Check Dependency Preservation

Determine whether the original functional dependencies can be enforced through the decomposed relations without joins.

### Task 8 — Implement in PostgreSQL

Write:

- CREATE TABLE statements.
- Primary-key constraints.
- Foreign-key constraints.
- Appropriate UNIQUE constraints.
- Appropriate CHECK constraints.

### Task 9 — Test Your Design

Try inserting:

1. A student with an invalid department.
2. A course with an invalid instructor.
3. Duplicate student-course registration.
4. Marks outside the valid range.

Observe which constraints reject the invalid data.

### Task 10 — Explain Your Architecture

Write a short design document explaining:

- Why each relation exists.
- Why each primary key was selected.
- Why each foreign key was selected.
- Which anomalies were eliminated.
- Which business assumptions were made.

---

# 🧠 PART 18 — AKTU AND GATE EXAMINATION CONNECTION

These topics are foundational for database-theory questions.

## 📘 AKTU Preparation

| Topic | What you should be able to do |
|---|---|
| Functional dependency | Define and identify dependencies |
| Types of dependencies | Explain trivial, non-trivial, full, and partial |
| Armstrong's axioms | State and apply inference rules |
| Attribute closure | Calculate closure |
| Candidate keys | Identify candidate keys using closure |
| Normalisation | Explain 1NF, 2NF, 3NF, and BCNF |
| Anomalies | Explain insertion, update, and deletion anomalies |
| Lossless decomposition | Explain and verify losslessness |
| Dependency preservation | Explain the preservation property |

## 📗 GATE Preparation

Focus on problem-solving rather than only definitions.

You should be able to:

- Compute attribute closures.
- Find candidate keys.
- Derive functional dependencies.
- Identify prime attributes.
- Test 2NF, 3NF, and BCNF.
- Find valid decompositions.
- Test lossless join conditions.
- Analyse dependency preservation.
- Distinguish between 3NF and BCNF.

### 🎯 Examination Strategy

For a normalisation problem, follow this order:

```text
1. Write the relation.
        ↓
2. List functional dependencies.
        ↓
3. Find candidate keys.
        ↓
4. Identify prime attributes.
        ↓
5. Check 1NF.
        ↓
6. Check 2NF.
        ↓
7. Check 3NF.
        ↓
8. Check BCNF.
        ↓
9. Decompose where necessary.
        ↓
10. Verify losslessness and
    dependency preservation.
```

This systematic method reduces mistakes in lengthy questions.

---

# 🏭 PART 19 — REAL INDUSTRY PROBLEMS

Normalisation is not just an examination topic.

It influences the reliability of production systems.

## Problem A — E-Commerce Product Data

An application stores:

```text
Order_ID
Customer_Name
Product_Name
Product_Price
Quantity
```

A product name appears in thousands of orders.

The product's current price changes.

Should historical orders change too?

Not necessarily.

You need to distinguish:

- Current product information.
- Historical transaction information.

This is a data-modelling problem.

## Problem B — Hospital Patient Records

A hospital stores:

- Patients.
- Doctors.
- Appointments.
- Prescriptions.
- Departments.

Should the patient's address be copied into every prescription record?

Usually, no.

But historical address snapshots may be required for certain legal or operational reasons.

The correct decision depends on the business rules.

## Problem C — Payment Systems

A payment record should preserve important historical facts:

- Amount.
- Currency.
- Payment status.
- Transaction reference.
- Relevant timestamps.

Changing the customer's current profile must not silently rewrite historical payment facts.

This demonstrates why database design must distinguish current entity attributes from historical event data.

## Problem D — Analytics Platforms

A reporting system may need to calculate totals across millions of transactions.

A fully normalised transactional schema may not be the ideal structure for every analytical query.

Possible approaches include:

- Materialized views.
- Summary tables.
- Star schemas.
- Data warehouses.
- Analytical database systems.

We will explore these architectural choices later in Subject 04.

---

# 🧠 PART 20 — ACTIVE RECALL CHALLENGE

Try answering these questions without looking at the explanations.

## Level 1 — Foundations

1. What is database design?
2. What are conceptual, logical, and physical design?
3. What is a functional dependency?
4. What is a determinant?
5. What is a dependent attribute?
6. Why are functional dependencies based on business rules?

## Level 2 — Functional Dependencies

7. What is a trivial dependency?
8. What is a non-trivial dependency?
9. What is a full functional dependency?
10. What is a partial dependency?
11. What is a transitive dependency?
12. Explain Armstrong's axioms.
13. What is attribute closure?
14. How can closure help identify candidate keys?

## Level 3 — Normalisation

15. What is normalisation?
16. What are insertion anomalies?
17. What are update anomalies?
18. What are deletion anomalies?
19. Explain 1NF.
20. Explain 2NF.
21. Explain 3NF.
22. Explain BCNF.
23. Why is BCNF stricter than 3NF?

## Level 4 — Decomposition

24. What is decomposition?
25. What is lossless decomposition?
26. What are spurious tuples?
27. What is dependency preservation?
28. Can a lossless decomposition fail to preserve dependencies?
29. Why should we evaluate both properties?

## Level 5 — Engineering

30. What is denormalisation?
31. Why might denormalisation improve read performance?
32. What consistency problems can denormalisation introduce?
33. Why should historical transaction data be modelled carefully?
34. Does every application require the same degree of normalisation?

---

# 🏆 PART 21 — MODULE MASTERY CHECKLIST

You complete this module only when you can demonstrate the following competencies.

| Competency | Evidence |
|---|---|
| Database design | Convert requirements into a conceptual and logical model |
| Functional dependencies | Identify dependencies from business rules |
| Dependency reasoning | Apply Armstrong's axioms |
| Attribute closure | Calculate closures correctly |
| Candidate keys | Identify all candidate keys for small relations |
| 1NF | Identify and remove repeating groups |
| 2NF | Identify and remove partial dependencies |
| 3NF | Identify and resolve dependencies violating 3NF |
| BCNF | Check every non-trivial determinant |
| Lossless decomposition | Verify lossless joins |
| Dependency preservation | Evaluate preserved dependencies |
| PostgreSQL implementation | Implement the resulting relational design |
| Engineering judgement | Explain normalisation and denormalisation trade-offs |

### 🚫 What Does Not Count as Mastery?

- Memorising definitions without understanding them.
- Copying a normalisation solution.
- Identifying candidate keys by guessing.
- Assuming every repeated value is automatically an error.
- Applying normalisation without understanding the business rules.

### 🏅 What Counts as Mastery?

You receive a messy real-world data structure, identify its functional dependencies, derive candidate keys, analyse anomalies, produce an appropriate decomposition, verify its properties, and implement the design in PostgreSQL.

That is database engineering.

---

# 🔗 PART 22 — KNOWLEDGE BRIDGE TO THE NEXT MODULE

Let's connect our learning journey.

```text
MODULE 01
DATABASE FOUNDATIONS
        │
        ▼
RELATIONAL MODEL
        │
        ▼
KEYS AND RELATIONSHIPS
        │
        ▼
MODULE 02
FUNCTIONAL DEPENDENCIES
        │
        ▼
ATTRIBUTE CLOSURE
        │
        ▼
CANDIDATE KEYS
        │
        ▼
NORMALISATION
        │
        ▼
LOSSLESS DECOMPOSITION
        │
        ▼
DEPENDENCY PRESERVATION
        │
        ▼
POSTGRESQL SCHEMA DESIGN
```

Now we understand how to organise data logically.

But how does PostgreSQL represent different types of values?

How should we choose between INTEGER, BIGINT, NUMERIC, TEXT, VARCHAR, DATE, TIMESTAMP, BOOLEAN, JSONB, UUID, and other types?

What happens when we select the wrong data type?

How do NULL values behave?

How do PostgreSQL's type system and constraints work together?

Those questions lead to our next module.

# ➡️ NEXT MODULE

**PostgreSQL L1 — Module 03: PostgreSQL Data Types, Domains, NULL Semantics and Type System** 🐘

We'll learn how PostgreSQL represents information, how to choose appropriate types, how type conversion works, and how to avoid common data-modelling mistakes.

---

# 💙 A FINAL MESSAGE FROM YOUR DATABASE BUDDY

Here's something worth remembering. 🥹

A badly designed database can work perfectly during a small demonstration.

It may even work when you have 100 users.

But when the system grows, the hidden problems begin appearing:

- Conflicting records.
- Repeated information.
- Difficult updates.
- Broken relationships.
- Expensive queries.
- Complicated migrations.

A good database engineer thinks about these problems before they become production incidents.

And now you have learned the mathematical tools that help prevent many of them.

**Don't just learn how to create tables. Learn how to prove that your tables represent the data correctly.** 🧠

That's the difference between knowing SQL and understanding database engineering. 🐘🚀
