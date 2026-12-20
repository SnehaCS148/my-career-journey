# 🧩 MODULE 02 — RELATIONAL THEORY, SQL FOUNDATIONS AND DATA MODELLING

**Subject:** 04 — Database Management Systems & Database Engineering  
**Technology:** MySQL  
**Tier:** A — Deep Engineering  
**Level:** L1 — Understand  
**Module:** 02 of 05  
**Difficulty:** Beginner → Intermediate → Advanced Conceptual Understanding

---

# 🧭 1. Our Mission — Become a Database Architect! 🏗️

Imagine that you have been hired to design a database for a university. 🎓

The university gives you the following requirements:

- Store student information.
- Store department information.
- Store teacher information.
- Store courses.
- Register students for courses.
- Record examination results.
- Track attendance.

Your first instinct might be to create one enormous table.

Something like this:

| Student ID | Student Name | Department | Teacher | Course | Marks |
|---|---|---|---|---|---:|
| 101 | Aman | CSE | Dr. Sharma | DBMS | 85 |
| 102 | Riya | ECE | Dr. Verma | Networks | 90 |
| 103 | Kabir | CSE | Dr. Sharma | DBMS | 78 |

Looks simple, right? 😁

But what happens when:

- A student registers for five courses?
- A course has 100 students?
- A department changes its name?
- A teacher teaches multiple courses?
- A student changes departments?
- A course is discontinued?

Your single table starts becoming difficult to manage.

**The real engineering challenge is not storing information. It is organising information correctly.**

That is the purpose of relational database theory and data modelling.

## What will we learn?

```text
             RELATIONAL THEORY
                     │
       ┌─────────────┼─────────────┐
       ▼             ▼             ▼
   RELATIONAL      KEYS         RELATIONSHIPS
     MODEL          │             │
       │             ▼             ▼
       │        IDENTIFICATION  CONNECTIONS
       │             │             │
       └─────────────┼─────────────┘
                     ▼
             FUNCTIONAL
             DEPENDENCIES
                     │
                     ▼
               NORMALISATION
                     │
                     ▼
               ER MODELLING
                     │
                     ▼
              RELATIONAL ALGEBRA
                     │
                     ▼
             DATABASE BLUEPRINT
```

---

# 🧠 PART 01 — UNDERSTANDING THE RELATIONAL MODEL

# 2. What Is a Relational Database?

A relational database is a database that organises information using the relational model.

The relational model represents information through relations.

In practical SQL databases, relations are commonly represented using tables.

Let's take a simple example.

### STUDENT relation

| student_id | name | age | department |
|---:|---|---:|---|
| 101 | Aman | 20 | CSE |
| 102 | Riya | 19 | ECE |
| 103 | Kabir | 21 | CSE |

This table represents a collection of student information.

But relational theory has specific terminology for its components.

## 2.1 Relation

A relation is a set of tuples defined over a collection of attributes.

In practical database discussions, we commonly use the word table to represent it.

For example:

`STUDENT`

## 2.2 Tuple

A tuple is an individual ordered collection of attribute values in a relation.

In a table representation, a tuple corresponds to a row.

Example:

```text
(101, Aman, 20, CSE)
```

This is one student record.

## 2.3 Attribute

An attribute represents a named property of a relation.

In a table, attributes are represented by columns.

Examples:

- student_id
- name
- age
- department

## 2.4 Domain

A domain defines the permitted values for an attribute.

For example:

```text
age → non-negative integer values
```

A student's age should not contain arbitrary text such as:

```text
"blue"
```

The domain defines what kind of values are logically valid.

## 2.5 Relation Schema

A relation schema describes the structure of a relation.

Example:

```text
STUDENT(
    student_id,
    name,
    age,
    department
)
```

It describes the relation's attributes.

## 2.6 Relation Instance

A relation instance represents the actual tuples present in a relation at a particular time.

For example, the current rows in the STUDENT table form its current instance.

### 🧠 Visual memory trick

```text
             RELATION
          ┌─────────────┐
          │ ATTRIBUTES  │  ← Columns
          ├─────────────┤
          │   TUPLES    │  ← Rows
          │   TUPLES    │
          │   TUPLES    │
          └─────────────┘
```

Remember:

| Relational theory | Common table terminology |
|---|---|
| Relation | Table |
| Tuple | Row |
| Attribute | Column |
| Domain | Permitted value set |
| Relation schema | Table structure |
| Relation instance | Current table contents |

### Important theoretical distinction

The mathematical relational model is based on sets, so duplicate tuples are not part of a pure relation.

SQL tables, however, can contain duplicate rows unless constraints or query operations prevent them.

Therefore, do not assume that every property of mathematical relations automatically applies to SQL tables.

---

# 3. Degree and Cardinality of a Relation

These two terms are extremely important in database theory and examinations.

## 3.1 Degree

Degree means the number of attributes in a relation.

Consider:

| student_id | name | age | department |
|---|---|---:|---|

There are four attributes.

Therefore:

**Degree = 4**

## 3.2 Cardinality

Cardinality means the number of tuples in a relation instance.

Consider:

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |
| 103 | Kabir |

There are three tuples.

Therefore:

**Cardinality = 3**

### Memory trick 🧠

- Degree → Count columns.
- Cardinality → Count rows.

```text
              STUDENT
       ┌────────┬───────┐
       │ ID     │ NAME  │
       ├────────┼───────┤
       │ 101    │ Aman  │
       │ 102    │ Riya  │
       │ 103    │ Kabir │
       └────────┴───────┘
          ↑         ↑
       2 columns  3 rows

       Degree = 2
       Cardinality = 3
```

---

# 4. Properties of a Relation

The classical relational model has several important properties.

### Property 01 — Each relation has a unique name

Within a relational schema, relation names identify the corresponding relations.

### Property 02 — Attribute names are distinct within a relation

A relation cannot have two different attributes with the same attribute name.

### Property 03 — Attribute values come from their domains

Each attribute has an associated domain of permitted values.

### Property 04 — Each cell contains one value in the classical model

A relation follows the concept of atomic attribute values.

This is closely connected with First Normal Form.

### Property 05 — Tuples are distinct in a mathematical relation

A pure relation is a set of tuples.

SQL tables can permit duplicate rows, so practical SQL behaviour needs separate consideration.

### Property 06 — Tuple ordering has no relational meaning

The mathematical relation does not depend on row order.

If an application requires a particular output order, SQL must explicitly request it using `ORDER BY`.

### Property 07 — Attribute ordering has no mathematical significance

The meaning of a relation does not depend on the physical position of its attributes.

---

# 🔑 PART 02 — KEYS: HOW DATABASES IDENTIFY RECORDS

# 5. Why Do We Need Keys?

Imagine a college has three students:

| Name | Age | Department |
|---|---:|---|
| Aman | 20 | CSE |
| Aman | 20 | CSE |
| Riya | 19 | ECE |

How do we uniquely identify the two Aman records?

Their names, ages and departments are identical.

We need something that uniquely identifies each student.

This is the purpose of a key.

A key is an attribute or combination of attributes used to identify tuples.

Let's understand different types.

---

## 5.1 Super Key

A super key is a set of one or more attributes that uniquely identifies every tuple in a relation.

Consider:

| student_id | email | name |
|---:|---|---|
| 101 | aman@example.com | Aman |
| 102 | riya@example.com | Riya |
| 103 | kabir@example.com | Kabir |

Assume `student_id` and `email` are individually unique.

Possible super keys include:

- `{student_id}`
- `{email}`
- `{student_id, name}`
- `{email, name}`
- `{student_id, email}`
- `{student_id, email, name}`

Why?

Because each set contains at least one attribute that uniquely identifies the student.

A super key can contain unnecessary attributes.

## 5.2 Candidate Key

A candidate key is a minimal super key.

Minimal means that removing any attribute from the candidate key would destroy its uniqueness property.

In our example:

- `{student_id}` is a candidate key.
- `{email}` is a candidate key.

But:

- `{student_id, name}` is not a candidate key because `name` is unnecessary.

### Visual relationship

```text
                  SUPER KEYS
                      │
         ┌────────────┼────────────┐
         ▼            ▼            ▼
      {ID}         {EMAIL}       {ID,NAME}
         │            │
         ▼            ▼
     CANDIDATE     CANDIDATE
        KEY           KEY
```

Every candidate key is a super key.

But every super key is not necessarily a candidate key.

## 5.3 Primary Key

A primary key is the candidate key selected as the principal identifier of a relation.

Example:

```text
STUDENT
student_id  PRIMARY KEY
email       UNIQUE
name
```

Here:

- `student_id` is the primary key.
- `email` is another candidate key, assuming it is non-null and unique.

### Primary key characteristics

- Must uniquely identify each row.
- Cannot contain NULL.
- A table has one primary-key constraint.
- The primary key may consist of multiple columns.

## 5.4 Alternate Key

Candidate keys that are not selected as the primary key are called alternate keys.

Example:

```text
Candidate keys:
1. student_id
2. email

Selected primary key:
student_id

Alternate key:
email
```

## 5.5 Composite Key

A composite key uses more than one attribute.

Consider a registration table.

| student_id | course_id | semester |
|---:|---:|---|
| 101 | 501 | 3 |
| 101 | 502 | 3 |
| 102 | 501 | 3 |

Suppose a student can register for a particular course only once in a semester.

Then:

```text
(student_id, course_id, semester)
```

may form a composite candidate key.

No individual column is necessarily unique.

But the combination is unique.

## 5.6 Natural Key

A natural key is derived from a meaningful real-world attribute.

Examples:

- Government-issued identifier.
- Product code.
- Official registration number.

Natural keys require careful assessment.

They may be difficult to change, may contain sensitive information or may not always be globally unique.

## 5.7 Surrogate Key

A surrogate key is an artificial identifier created for database identification.

Example:

```text
student_id = 101
```

It may have no independent real-world meaning.

It is commonly generated using a sequence or an AUTO_INCREMENT mechanism in MySQL.

### Natural vs Surrogate

| Natural key | Surrogate key |
|---|---|
| Derived from real-world data | Artificial identifier |
| Has business meaning | Usually has no business meaning |
| May change | Usually designed to remain stable |
| May expose sensitive information | Can avoid exposing natural identifiers |

### Important engineering lesson

Do not automatically assume surrogate keys are always better.

Choose identifiers based on uniqueness, stability, privacy, integration requirements and workload.

---

# 6. Foreign Keys — Connecting Different Tables

A foreign key establishes a relationship between tables by referencing a candidate key in another table.

Consider two tables.

### DEPARTMENT

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |

### STUDENT

| student_id | name | department_id |
|---:|---|---:|
| 101 | Aman | 10 |
| 102 | Riya | 20 |
| 103 | Kabir | 10 |

Here:

- `DEPARTMENT.department_id` is a primary key.
- `STUDENT.department_id` is a foreign key.

```text
             DEPARTMENT
       ┌───────────────────┐
       │ department_id PK  │
       │ department_name   │
       └─────────┬─────────┘
                 │
                 │ Referenced by
                 │
                 ▼
              STUDENT
       ┌───────────────────┐
       │ student_id PK     │
       │ name              │
       │ department_id FK  │
       └───────────────────┘
```

### What does a foreign key protect?

Suppose someone attempts to insert:

```text
student_id = 104
name = Rahul
department_id = 999
```

But department 999 does not exist.

A properly enforced foreign-key constraint prevents this invalid reference.

This maintains referential integrity.

## 6.1 Referential Actions

Foreign-key relationships can define actions for changes to referenced records.

Common actions include:

- RESTRICT.
- NO ACTION.
- CASCADE.
- SET NULL.

Conceptually:

### ON DELETE CASCADE

Deleting a referenced parent record may cause matching child records to be deleted.

### ON DELETE SET NULL

Deleting a referenced parent may set the child foreign-key value to NULL, provided the column permits NULL.

### RESTRICT

Prevents deletion or modification when dependent records exist.

MySQL's exact handling of these actions, including `NO ACTION`, must be understood according to InnoDB behaviour and the selected version.

**Engineering warning:** Cascading deletes can affect many records. Never choose them without understanding the consequences.

---

# 🧬 PART 03 — FUNCTIONAL DEPENDENCIES

# 7. What Is a Functional Dependency?

Now we enter one of the most important concepts in relational database theory.

Imagine a student table.

| student_id | name | department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Riya | ECE |
| 103 | Kabir | CSE |

If we know the student ID, we can determine the student's name and department.

This relationship is called a functional dependency.

### Definition

A functional dependency exists between attribute sets X and Y when each value of X determines exactly one value of Y in a relation.

Notation:

```text
X → Y
```

Read this as:

"X functionally determines Y."

Example:

```text
student_id → name
student_id → department
```

## 7.1 Determinant

The left-hand side of a functional dependency is called the determinant.

For:

```text
student_id → name
```

`student_id` is the determinant.

## 7.2 Dependent Attributes

The right-hand side contains the dependent attributes.

For:

```text
student_id → name
```

`name` is functionally dependent on `student_id`.

### Mental model

Think of a student ID as a unique locker number.

If the locker number uniquely identifies a student, knowing that number determines which student record we mean.

---

# 8. Types of Functional Dependencies

## 8.1 Trivial Functional Dependency

A functional dependency X → Y is trivial if Y is a subset of X.

Example:

```text
(student_id, name) → name
```

This is trivial because `name` is already present in the left-hand side.

## 8.2 Non-Trivial Functional Dependency

A dependency is non-trivial when Y is not a subset of X.

Example:

```text
student_id → name
```

The right-hand side is not contained in the left-hand side.

## 8.3 Full Functional Dependency

An attribute is fully functionally dependent on a composite determinant when it depends on the entire determinant and not on a proper subset.

Example:

```text
(student_id, course_id) → grade
```

Assume:

- A student's grade depends on both student and course.
- Student alone does not determine the grade.
- Course alone does not determine the grade.

Then `grade` is fully functionally dependent on the combination.

## 8.4 Partial Dependency

A partial dependency occurs when a non-prime attribute depends on only part of a composite candidate key.

Example:

```text
(student_id, course_id) → student_name
```

But:

```text
student_id → student_name
```

Therefore, `student_name` depends only on part of the composite key.

This is a partial dependency.

## 8.5 Transitive Dependency

A transitive dependency occurs when one attribute determines another through an intermediate attribute.

Example:

```text
student_id → department_id

department_id → department_name
```

Therefore:

```text
student_id → department_name
```

The department name is transitively dependent on the student ID through department ID.

### Visualisation

```text
STUDENT_ID
    │
    │ Determines
    ▼
DEPARTMENT_ID
    │
    │ Determines
    ▼
DEPARTMENT_NAME
```

This concept becomes especially important in Third Normal Form.

---

# 9. Attribute Closure

Attribute closure is used to determine which attributes can be functionally determined by a given attribute set.

Notation:

```text
X+
```

It means the closure of X under a given set of functional dependencies.

Let's solve an example.

### Given relation

```text
R(A, B, C, D)
```

### Functional dependencies

```text
A → B
B → C
C → D
```

Find:

```text
A+
```

### Step-by-step solution

Start:

```text
A+ = {A}
```

Apply:

```text
A → B
```

Now:

```text
A+ = {A, B}
```

Apply:

```text
B → C
```

Now:

```text
A+ = {A, B, C}
```

Apply:

```text
C → D
```

Now:

```text
A+ = {A, B, C, D}
```

No further attributes can be added.

Therefore:

```text
A+ = {A, B, C, D}
```

Since A determines every attribute in R, A is a super key.

Because A is a single attribute, it is also minimal in this example and therefore a candidate key.

### Algorithm to remember

```text
ATTRIBUTE CLOSURE

1. Start with X+ = X.
2. Find dependencies whose left side is contained in X+.
3. Add their right-side attributes.
4. Repeat until no new attribute can be added.
5. The final set is X+.
```

---

# 10. Armstrong's Axioms

Armstrong's axioms are inference rules used to derive functional dependencies.

They form a sound and complete basis for reasoning about functional dependencies.

There are three primary axioms.

## 10.1 Reflexivity

If Y is a subset of X, then:

```text
X → Y
```

Example:

```text
(A, B) → A
```

## 10.2 Augmentation

If:

```text
X → Y
```

Then:

```text
XZ → YZ
```

Example:

```text
A → B
```

Therefore:

```text
AC → BC
```

## 10.3 Transitivity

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
A → B
B → C
```

Therefore:

```text
A → C
```

### Derived rules

Using these axioms, we can derive:

- Union.
- Decomposition.
- Pseudotransitivity.

These rules are particularly useful in functional-dependency problems.

---

# 🏗️ PART 04 — DATABASE RELATIONSHIPS

# 11. What Is a Relationship?

A relationship describes an association between entities.

For example:

- A student belongs to a department.
- A teacher teaches a course.
- A student registers for courses.

Different relationships have different cardinalities.

## 11.1 One-to-One Relationship

One record in Entity A corresponds to at most one record in Entity B, and vice versa.

Example:

```text
PERSON ───────── PASSPORT
  1                    1
```

Possible implementation:

- PERSON table.
- PASSPORT table.
- Unique foreign key in PASSPORT.

## 11.2 One-to-Many Relationship

One record in Entity A can be associated with multiple records in Entity B.

Example:

```text
DEPARTMENT
    │
    │ 1
    │
    ▼
STUDENTS
    N
```

One department can contain many students.

But each student belongs to one department under this particular model.

Implementation:

The foreign key is placed in the STUDENT table.

## 11.3 Many-to-Many Relationship

Many records in Entity A can be associated with many records in Entity B.

Example:

- A student can register for multiple courses.
- A course can contain multiple students.

```text
STUDENTS             COURSES
   │                    │
   │                    │
   └────────┬───────────┘
            │
            ▼
       REGISTRATION
```

A junction table resolves the many-to-many relationship.

### Example

STUDENT:

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |

COURSE:

| course_id | course_name |
|---:|---|
| 501 | DBMS |
| 502 | Networks |

REGISTRATION:

| student_id | course_id |
|---:|---:|
| 101 | 501 |
| 101 | 502 |
| 102 | 501 |

The registration table connects students and courses.

## 11.4 Self-Referencing Relationship

An entity can be related to another record of the same entity type.

Example:

An employee may report to another employee.

```text
EMPLOYEE
   │
   ├── employee_id
   ├── name
   └── manager_id
```

Here, `manager_id` references another employee's `employee_id`.

## 11.5 Optional and Mandatory Participation

A relationship may be optional or mandatory.

Example:

A student may or may not be assigned to a hostel.

But every hostel room assignment must reference a valid student under a particular model.

Participation constraints help represent these business rules.

---

# 🗺️ PART 05 — ENTITY RELATIONSHIP MODELLING

# 12. What Is an ER Model?

An Entity Relationship Model is a conceptual way to represent the structure of a database.

It helps us understand:

- What entities exist.
- What attributes they contain.
- How entities are related.
- What constraints apply.

Before creating SQL tables, we can design an ER model.

This is similar to drawing a building blueprint before constructing the building.

### Real-world analogy 🏢

```text
REAL WORLD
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
DEFINE CONSTRAINTS
    │
    ▼
CREATE ER DIAGRAM
    │
    ▼
RELATIONAL SCHEMA
    │
    ▼
SQL IMPLEMENTATION
```

---

# 13. Entity

An entity is a distinguishable real-world object or concept about which information is stored.

Examples:

- Student.
- Teacher.
- Department.
- Course.
- Employee.
- Product.
- Order.

An entity type describes a category of similar entities.

An entity instance represents one particular entity.

Example:

- Student is an entity type.
- Aman with student ID 101 is an entity instance.

## 13.1 Strong Entity

A strong entity can be uniquely identified using its own attributes.

Example:

```text
STUDENT
student_id
name
age
```

The student has its own identifier.

## 13.2 Weak Entity

A weak entity depends on an identifying relationship with an owner entity.

Example:

A dependent record may be identified using an employee ID and dependent name.

```text
EMPLOYEE
    │
    │ Identifies
    ▼
DEPENDENT
```

A weak entity does not have a complete independent identifier under the chosen model.

---

# 14. Attributes in ER Modelling

## 14.1 Simple Attribute

Cannot be meaningfully divided into smaller attributes for the intended model.

Example:

```text
age
```

## 14.2 Composite Attribute

Can be divided into smaller meaningful attributes.

Example:

```text
ADDRESS
  ├── house_number
  ├── street
  ├── city
  └── postal_code
```

## 14.3 Single-Valued Attribute

An attribute with one value for each entity instance.

Example:

```text
date_of_birth
```

## 14.4 Multivalued Attribute

An attribute that may have multiple values for one entity.

Example:

A student may have multiple phone numbers.

In a relational implementation, these values are commonly represented using a separate related table.

## 14.5 Derived Attribute

An attribute that can be calculated from other information.

Example:

Age can be derived from date of birth and the current date.

### Important distinction

Storing a derived value may be useful for some workloads, but it creates consistency and maintenance considerations.

---

# 15. ER Diagram Symbols

Traditional Chen notation commonly uses:

| Symbol | Meaning |
|---|---|
| Rectangle | Entity |
| Double rectangle | Weak entity |
| Oval | Attribute |
| Underlined attribute | Key attribute |
| Double oval | Multivalued attribute |
| Dashed oval | Derived attribute |
| Diamond | Relationship |
| Double diamond | Identifying relationship |
| Line | Connection |

Other notations, such as Crow's Foot, represent cardinality differently.

Always identify which notation is being used.

---

# 16. Complete University ER Model

Let's design a university system.

### Entities

1. STUDENT.
2. DEPARTMENT.
3. TEACHER.
4. COURSE.
5. REGISTRATION.
6. EXAMINATION.

### Conceptual diagram

```text
                 DEPARTMENT
                      │
             ┌────────┴────────┐
             │                 │
             ▼                 ▼
          STUDENT            TEACHER
             │                 │
             │                 │
             ▼                 ▼
        REGISTRATION         COURSE
             ▲                 │
             │                 │
             └─────────────────┘
                     │
                     ▼
                EXAMINATION
```

This is a high-level conceptual sketch.

A complete ER diagram must define each relationship's cardinality and participation constraints.

### Example relationship rules

- One department has many students.
- One department has many teachers.
- One teacher may teach multiple courses.
- One student may register for multiple courses.
- One course may have multiple students.
- Registration records connect students and courses.

### Engineering question

Where should the foreign key be placed?

For one-to-many relationships, it is normally placed on the many side.

For many-to-many relationships, introduce an associative or junction relation.

---

# 🔄 PART 06 — NORMALISATION

# 17. What Is Normalisation?

Normalisation is a database design process used to organise relations and reduce undesirable redundancy and modification anomalies.

Imagine storing this table:

| Student ID | Student | Course | Teacher | Department |
|---:|---|---|---|---|
| 101 | Aman | DBMS | Sharma | CSE |
| 101 | Aman | Networks | Verma | CSE |
| 102 | Riya | DBMS | Sharma | ECE |

Problems appear when information is repeatedly stored.

Normalisation helps identify how information should be separated into related relations.

### Three major problems

1. Insertion anomaly.
2. Update anomaly.
3. Deletion anomaly.

Let's understand them.

---

# 18. Database Anomalies

## 18.1 Insertion Anomaly

Suppose a new course is created, but no student has registered for it.

If course information exists only in a student-registration table, we may be unable to insert the course without inventing a student record or using NULLs.

That is an insertion anomaly.

## 18.2 Update Anomaly

Suppose the teacher's name is repeated in 100 rows.

If the teacher changes their name, all 100 rows may need modification.

If some rows are missed, the database becomes inconsistent.

That is an update anomaly.

## 18.3 Deletion Anomaly

Suppose the last student enrolled in a course is deleted.

If course information exists only in that student's row, deleting the student may accidentally remove the only stored information about the course.

That is a deletion anomaly.

### Visual memory trick

```text
            BADLY DESIGNED TABLE
                     │
          ┌──────────┼──────────┐
          ▼          ▼          ▼
       INSERT      UPDATE     DELETE
       PROBLEM     PROBLEM    PROBLEM
          │          │          │
          └──────────┼──────────┘
                     ▼
                ANOMALIES
```

---

# 19. First Normal Form — 1NF

A relation is in First Normal Form when each attribute value is atomic according to the chosen relational model and repeating groups are not represented as multiple values inside one attribute.

Consider:

### Not properly structured

| student_id | name | phone_numbers |
|---:|---|---|
| 101 | Aman | 9876, 8765 |
| 102 | Riya | 7654 |

The phone_numbers column contains multiple phone numbers in one cell.

This is not atomic under the intended model.

### Better representation

STUDENT:

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |

STUDENT_PHONE:

| student_id | phone_number |
|---:|---|
| 101 | 9876 |
| 101 | 8765 |
| 102 | 7654 |

Now each phone-number field contains one value.

### 1NF checklist

- Each attribute contains atomic values.
- No repeating groups.
- Each row can be identified.
- Attributes follow their intended domains.

**Remember:** Atomicity depends on the intended domain and operations; it does not mean that every string must be split into individual characters.

---

# 20. Second Normal Form — 2NF

A relation is in Second Normal Form when:

1. It is already in 1NF.
2. Every non-prime attribute is fully functionally dependent on every candidate key.

In simple examination problems, this is commonly explained as eliminating partial dependencies on parts of composite candidate keys.

Consider:

```text
REGISTRATION(
    student_id,
    course_id,
    student_name,
    course_name,
    grade
)
```

Candidate key:

```text
(student_id, course_id)
```

Functional dependencies:

```text
student_id → student_name

course_id → course_name

(student_id, course_id) → grade
```

Observe:

`student_name` depends only on `student_id`.

`course_name` depends only on `course_id`.

These are partial dependencies.

### Decomposition

STUDENT:

| student_id | student_name |
|---:|---|
| 101 | Aman |
| 102 | Riya |

COURSE:

| course_id | course_name |
|---:|---|
| 501 | DBMS |
| 502 | Networks |

REGISTRATION:

| student_id | course_id | grade |
|---:|---:|---|
| 101 | 501 | A |
| 101 | 502 | B |
| 102 | 501 | A |

Now student information depends on student ID, course information depends on course ID, and grade depends on the full registration key.

### Memory trick

1NF → Atomic values.

2NF → Remove partial dependency of non-prime attributes.

---

# 21. Third Normal Form — 3NF

A relation is in Third Normal Form when:

1. It is already in 2NF.
2. For every non-trivial functional dependency X → A, either:
   - X is a super key, or
   - A is a prime attribute.

A prime attribute belongs to at least one candidate key.

For simpler intuition, 3NF addresses problematic transitive dependencies involving non-prime attributes.

Consider:

```text
STUDENT(
    student_id,
    student_name,
    department_id,
    department_name
)
```

Functional dependencies:

```text
student_id → student_name

student_id → department_id

department_id → department_name
```

Therefore:

```text
student_id → department_name
```

through `department_id`.

This creates a transitive dependency.

### Decomposition

STUDENT:

| student_id | student_name | department_id |
|---:|---|---:|
| 101 | Aman | 10 |
| 102 | Riya | 20 |

DEPARTMENT:

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |

Now department information is stored separately.

### Memory trick

3NF → Remove the relevant transitive dependency problems.

But remember the formal definition is more precise than the simplified classroom phrase.

---

# 22. Boyce-Codd Normal Form — BCNF

BCNF is a stronger normal form than 3NF.

A relation is in BCNF if, for every non-trivial functional dependency:

```text
X → Y
```

X must be a super key.

In other words:

**Every determinant of a non-trivial functional dependency must be a super key.**

### Example

Consider:

```text
R(Student, Course, Instructor)
```

Assume:

1. Each student can register for multiple courses.
2. Each course has one instructor.
3. Each instructor teaches exactly one course.

Functional dependencies:

```text
(Student, Course) → Instructor

Instructor → Course
```

Candidate keys include:

```text
(Student, Course)
(Student, Instructor)
```

Now examine:

```text
Instructor → Course
```

Instructor is not a super key because it does not determine Student.

Therefore, the relation violates BCNF.

### Possible decomposition

Create:

```text
INSTRUCTOR_COURSE(Instructor, Course)

STUDENT_INSTRUCTOR(Student, Instructor)
```

This removes the problematic dependency from the original relation.

**Important:** BCNF decomposition is lossless under the relevant decomposition condition, but it may not preserve every functional dependency.

This is an important trade-off in advanced database design.

---

# 23. Higher Normal Forms — Awareness

Our L1 programme introduces the important foundations.

You should also recognise the existence of higher normal forms.

### Fourth Normal Form — 4NF

Deals with problematic non-trivial multivalued dependencies.

### Fifth Normal Form — 5NF

Deals with join dependencies and decompositions that cannot be further losslessly decomposed in the relevant sense.

### Domain-Key Normal Form — DKNF

A theoretical ideal where all constraints follow from domain constraints and key constraints.

These are advanced topics that may be studied further when needed.

---

# 24. Lossless Decomposition

When a relation is decomposed into smaller relations, we should be able to reconstruct the original information through joins without introducing spurious tuples.

This is called lossless decomposition.

Imagine:

Original relation:

```text
STUDENT(student_id, name, department_id, department_name)
```

Decomposed into:

```text
STUDENT(student_id, name, department_id)

DEPARTMENT(department_id, department_name)
```

Joining them using `department_id` reconstructs the original relationship information, assuming the intended keys and dependencies are maintained.

### Important distinction

A decomposition can be:

- Lossless.
- Lossy.

Lossless decomposition preserves the original relation information through the specified join.

Lossy decomposition may introduce spurious combinations or fail to reconstruct the original relation correctly.

---

# 25. Dependency Preservation

A decomposition is dependency-preserving if the original functional dependencies can be enforced by checking the decomposed relations individually, without requiring joins.

Why does this matter?

Imagine a database design where checking a business rule requires joining multiple tables every time.

That may complicate enforcement.

Good decomposition should consider both:

- Losslessness.
- Dependency preservation.

BCNF decomposition may not always preserve all functional dependencies, while 3NF synthesis can produce dependency-preserving decompositions under the standard assumptions.

---

# 🧰 PART 07 — DENORMALISATION

# 26. What Is Denormalisation?

Normalisation reduces redundancy.

But sometimes highly normalised schemas require multiple joins for frequently used queries.

Denormalisation intentionally introduces controlled redundancy or precomputed information to improve particular workloads.

Imagine an online shopping application.

To display an order summary, the system may need:

- Order details.
- Customer details.
- Product details.
- Pricing information.

Repeated joins may become expensive for a particular reporting workload.

A carefully designed system may store selected repeated information in an order snapshot.

### Example

ORDER:

| order_id | customer_id | customer_name | total |
|---:|---:|---|---:|
| 501 | 101 | Aman | 1500 |
| 502 | 102 | Riya | 2000 |

The customer name is repeated.

Why might this be acceptable?

Because the name recorded in an order may represent the customer's name at the time of purchase.

The business requirement is not necessarily to display the customer's current name.

### Normalisation vs Denormalisation

| Normalisation | Denormalisation |
|---|---|
| Reduces redundancy | Introduces controlled redundancy |
| Supports integrity | May improve selected read workloads |
| Often uses more relations | May use wider or precomputed structures |
| Can require more joins | Can reduce joins for selected queries |
| Simplifies some updates | Increases consistency responsibility |

### Golden engineering rule 🧠

Do not denormalise simply because a table has too many joins.

First understand the workload, measure performance and identify the actual bottleneck.

---

# 🔬 PART 08 — RELATIONAL ALGEBRA

# 27. What Is Relational Algebra?

Relational algebra is a formal procedural query language for relational databases.

It provides operations that take relations as input and produce relations as output.

Think of it as a mathematical language for manipulating tables.

It forms an important theoretical foundation for relational query processing.

Let's explore the major operators.

---

# 28. Selection — σ

Selection chooses tuples that satisfy a condition.

Notation:

```text
σ condition (Relation)
```

Example:

Find students belonging to CSE.

```text
σ department = 'CSE' (STUDENT)
```

### Input

| student_id | name | department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Riya | ECE |
| 103 | Kabir | CSE |

### Output

| student_id | name | department |
|---:|---|---|
| 101 | Aman | CSE |
| 103 | Kabir | CSE |

### SQL equivalent

```sql
SELECT *
FROM student
WHERE department = 'CSE';
```

Selection filters rows.

---

# 29. Projection — π

Projection chooses specific attributes from a relation.

Notation:

```text
π attribute_list (Relation)
```

Example:

Retrieve only student names.

```text
π name (STUDENT)
```

### SQL equivalent

```sql
SELECT name
FROM student;
```

In classical relational algebra, projection eliminates duplicate tuples because relations are sets.

SQL normally retains duplicates unless `DISTINCT` is specified.

---

# 30. Union — ∪

Union combines tuples from two union-compatible relations.

Notation:

```text
R ∪ S
```

The relations must have compatible schemas.

Example:

Students registered in either Course A or Course B.

### SQL equivalent

```sql
SELECT student_id
FROM course_a

UNION

SELECT student_id
FROM course_b;
```

`UNION` removes duplicate result rows in SQL.

`UNION ALL` preserves duplicates.

---

# 31. Set Difference — −

Set difference returns tuples present in the first relation but not the second.

Notation:

```text
R − S
```

Example:

Students registered in Course A but not Course B.

### SQL equivalent

```sql
SELECT student_id
FROM course_a

WHERE student_id NOT IN (
    SELECT student_id
    FROM course_b
);
```

In real SQL, NULL behaviour can affect `NOT IN`, so `NOT EXISTS` is often safer when nullable values are possible.

---

# 32. Cartesian Product — ×

The Cartesian product combines every tuple of one relation with every tuple of another relation.

Notation:

```text
R × S
```

Suppose:

R contains 2 rows.

S contains 3 rows.

Then:

```text
|R × S| = 2 × 3 = 6
```

### Visualisation

```text
R = {A, B}

S = {1, 2, 3}

R × S:

A,1
A,2
A,3
B,1
B,2
B,3
```

### SQL equivalent

```sql
SELECT *
FROM R
CROSS JOIN S;
```

Cartesian products can produce very large result sets.

Use them intentionally.

---

# 33. Rename — ρ

Rename changes the name of a relation or its attributes in relational algebra.

Notation:

```text
ρ NewName (R)
```

Renaming is useful when the same relation participates multiple times in an expression.

SQL uses aliases:

```sql
SELECT
    s.name
FROM student AS s;
```

---

# 34. Join — ⋈

A join combines related tuples from two relations.

Example:

STUDENT:

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Riya |

DEPARTMENT:

| department_id | department_name |
|---:|---|
| 10 | CSE |
| 20 | ECE |

Assume STUDENT also contains department_id.

A join combines matching records.

### Relational algebra

```text
STUDENT ⋈ STUDENT.department_id = DEPARTMENT.department_id DEPARTMENT
```

### SQL

```sql
SELECT
    s.name,
    d.department_name
FROM student AS s
JOIN department AS d
    ON s.department_id = d.department_id;
```

Important join types include:

- Theta join.
- Equi join.
- Natural join.

In practical SQL, we also use:

- INNER JOIN.
- LEFT JOIN.
- RIGHT JOIN.
- CROSS JOIN.

Outer joins extend the basic relational algebra operation with NULL-extended unmatched rows.

---

# 35. Division — ÷

Division is used for queries involving universal conditions.

For example:

Find students who completed every required course.

This is more advanced than ordinary selection or join.

### Concept

If:

```text
REGISTRATION(Student, Course)
```

and:

```text
REQUIRED_COURSES(Course)
```

Then:

```text
REGISTRATION ÷ REQUIRED_COURSES
```

produces students associated with every required course.

### Why is it important?

It helps express queries involving words such as:

- Every.
- All.
- Each required.
- All specified conditions.

These problems frequently appear in relational algebra examinations.

---

# 🧠 PART 09 — RELATIONAL ALGEBRA AND SQL CONNECTION

# 36. How Does Relational Algebra Connect to SQL?

Relational algebra provides a formal foundation for relational query processing.

SQL provides a practical declarative language used by applications.

Consider this question:

"Find the names of all CSE students."

### Relational algebra

```text
π name (σ department = 'CSE' (STUDENT))
```

### SQL

```sql
SELECT name
FROM student
WHERE department = 'CSE';
```

The conceptual relationship is:

```text
BUSINESS QUESTION
       │
       ▼
RELATIONAL OPERATIONS
       │
       ▼
      SQL
       │
       ▼
QUERY PROCESSING
       │
       ▼
QUERY RESULT
```

However, SQL includes features such as duplicates, NULLs, aggregation and outer joins that require more expressive semantics than basic classical relational algebra.

---

# 🏗️ PART 10 — DATABASE MODELLING ENGINEERING

# 37. Three Levels of Data Modelling

Before implementing a database, engineers commonly work through three levels of modelling.

## 37.1 Conceptual Data Model

Focus:

"What information does the business need?"

Example:

```text
UNIVERSITY
  ├── STUDENT
  ├── DEPARTMENT
  ├── TEACHER
  └── COURSE
```

No detailed storage or database-specific implementation is necessary.

## 37.2 Logical Data Model

Focus:

"How should information and relationships be structured?"

This introduces:

- Attributes.
- Keys.
- Relationships.
- Constraints.
- Normalisation.

Example:

```text
STUDENT(
    student_id,
    name,
    department_id
)

DEPARTMENT(
    department_id,
    department_name
)
```

## 37.3 Physical Data Model

Focus:

"How will the chosen DBMS implement the design?"

This includes:

- MySQL data types.
- Primary-key definitions.
- Foreign-key constraints.
- Indexes.
- Storage engines.
- Partitioning decisions.
- Physical storage considerations.

### Comparison

| Model | Primary concern |
|---|---|
| Conceptual | Business meaning |
| Logical | Data organisation |
| Physical | DBMS implementation |

### Mental model

```text
      WHAT DO WE NEED?
             │
             ▼
       CONCEPTUAL MODEL
             │
             ▼
     HOW IS IT CONNECTED?
             │
             ▼
        LOGICAL MODEL
             │
             ▼
      HOW WILL IT BE BUILT?
             │
             ▼
        PHYSICAL MODEL
             │
             ▼
          MYSQL
```

---

# 38. Naming Conventions and Data Ownership

A good database is not just mathematically correct.

It should also be understandable and maintainable.

### Naming conventions

Prefer:

```text
student_id
department_id
course_id
created_at
updated_at
```

Avoid inconsistent naming such as:

```text
StudID
departmentNumber
courseid
creationDate
```

A consistent naming strategy improves readability.

### Data ownership

Every important piece of information should have a clear owner.

For example:

- Student identity belongs to the student domain.
- Department details belong to the department domain.
- Course details belong to the course domain.
- Registration details belong to the registration domain.

This becomes particularly important in larger applications and distributed systems.

---

# 🧪 PART 11 — PRACTICAL DATABASE DESIGN WORKSHOP

# 39. Project: University Database Blueprint

Now let's apply everything.

We will design a conceptual and logical database for a university.

## Step 1 — Identify entities

```text
STUDENT
DEPARTMENT
TEACHER
COURSE
REGISTRATION
EXAMINATION
```

## Step 2 — Identify attributes

### STUDENT

```text
student_id
name
email
date_of_birth
department_id
```

### DEPARTMENT

```text
department_id
department_name
```

### TEACHER

```text
teacher_id
name
email
department_id
```

### COURSE

```text
course_id
course_name
credits
department_id
teacher_id
```

### REGISTRATION

```text
registration_id
student_id
course_id
semester
registration_date
```

### EXAMINATION

```text
exam_id
registration_id
exam_type
marks
```

These are initial design proposals.

Real requirements may require additional entities and constraints.

## Step 3 — Identify primary keys

| Table | Primary key |
|---|---|
| STUDENT | student_id |
| DEPARTMENT | department_id |
| TEACHER | teacher_id |
| COURSE | course_id |
| REGISTRATION | registration_id |
| EXAMINATION | exam_id |

## Step 4 — Identify foreign keys

| Table | Foreign key | References |
|---|---|---|
| STUDENT | department_id | DEPARTMENT |
| TEACHER | department_id | DEPARTMENT |
| COURSE | department_id | DEPARTMENT |
| COURSE | teacher_id | TEACHER |
| REGISTRATION | student_id | STUDENT |
| REGISTRATION | course_id | COURSE |
| EXAMINATION | registration_id | REGISTRATION |

## Step 5 — Identify relationships

```text
DEPARTMENT 1 ───── N STUDENT

DEPARTMENT 1 ───── N TEACHER

DEPARTMENT 1 ───── N COURSE

TEACHER 1 ──────── N COURSE

STUDENT 1 ──────── N REGISTRATION

COURSE 1 ───────── N REGISTRATION

REGISTRATION 1 ─── N EXAMINATION
```

## Step 6 — Identify business constraints

Examples:

- Student email should be unique if the business requires unique email addresses.
- Every student must reference a valid department if department assignment is mandatory.
- A student should not register for the same course twice in the same semester.
- Examination marks must fall within the permitted range.
- Every examination record must belong to a valid registration.

These constraints should be translated into suitable database constraints and application validation rules.

## Step 7 — Check normalisation

Ask:

- Are any attributes storing multiple values?
- Are there partial dependencies?
- Are there transitive dependencies?
- Are there unnecessary repeated facts?
- Are decompositions lossless?
- Are important dependencies preserved?

## Step 8 — Prepare the final ER diagram

Your final diagram should contain:

- Entities.
- Attributes.
- Primary keys.
- Foreign keys.
- Relationships.
- Cardinalities.
- Participation constraints.

---

# 🎓 PART 12 — AKTU EXAMINATION PREPARATION

# 40. Important Short-Answer Questions

1. Define relation.
2. Define tuple.
3. Define attribute.
4. What is a domain?
5. Define relation schema.
6. Define relation cardinality.
7. Define relation degree.
8. What is a super key?
9. What is a candidate key?
10. Define primary key.
11. What is a foreign key?
12. Define functional dependency.
13. What is partial dependency?
14. What is transitive dependency?
15. Define 1NF.
16. Define 2NF.
17. Define 3NF.
18. What is BCNF?
19. What is lossless decomposition?
20. Define an ER diagram.
21. Explain one-to-many relationships.
22. What is relational algebra?
23. Explain the selection operator.
24. Explain the projection operator.

# 41. Important Long-Answer Questions

1. Explain the relational model and its properties.
2. Discuss different types of keys with examples.
3. Explain functional dependencies and their types.
4. Explain attribute closure with a suitable example.
5. Discuss Armstrong's axioms.
6. Explain ER modelling and its components.
7. Explain different relationship cardinalities.
8. Explain normalisation and its objectives.
9. Explain 1NF, 2NF and 3NF with examples.
10. Explain BCNF with a suitable example.
11. Explain lossless decomposition and dependency preservation.
12. Explain relational algebra operators with examples.
13. Compare normalisation and denormalisation.
14. Explain conceptual, logical and physical data models.

---

# 🧠 PART 13 — GATE-STYLE PRACTICE

## Question 01 — Attribute Closure

Given:

```text
R(A, B, C, D)

F = {
    A → B,
    B → C,
    C → D
}
```

Find A+.

**Solution:**

```text
A+ = {A}

A → B

A+ = {A, B}

B → C

A+ = {A, B, C}

C → D

A+ = {A, B, C, D}
```

Therefore:

```text
A+ = {A, B, C, D}
```

A is a candidate key.

## Question 02 — Degree and Cardinality

A relation has 6 attributes and 20 tuples.

Find:

- Degree.
- Cardinality.

**Answer:**

```text
Degree = 6
Cardinality = 20
```

## Question 03 — Candidate Keys

Given:

```text
R(A, B, C)

F = {
    A → B,
    B → C
}
```

Find the candidate key.

**Solution:**

```text
A+ = {A, B, C}
```

A determines all attributes.

Therefore, A is a candidate key.

B cannot determine A.

C cannot determine A.

Thus:

```text
Candidate key = A
```

## Question 04 — Normalisation

A relation contains:

```text
(Student_ID, Course_ID, Student_Name, Course_Name, Grade)
```

Functional dependencies:

```text
Student_ID → Student_Name

Course_ID → Course_Name

(Student_ID, Course_ID) → Grade
```

Identify partial dependencies.

**Answer:**

```text
Student_ID → Student_Name

Course_ID → Course_Name
```

Both depend on only part of the composite key.

The relation violates 2NF under the given assumptions.

## Question 05 — Relationship Modelling

A student can enrol in multiple courses, and a course can contain multiple students.

What relationship exists?

**Answer:** Many-to-many.

A junction table such as REGISTRATION is required in a conventional relational implementation.

---

# 🧪 PART 14 — INDEPENDENT CHALLENGES

## Challenge 01 — Key Identification

Given:

| employee_id | email | name | department |
|---:|---|---|---|
| 1 | a@example.com | Aman | CSE |
| 2 | b@example.com | Riya | ECE |
| 3 | c@example.com | Kabir | CSE |

Assume both `employee_id` and `email` are unique.

Identify:

- Super keys.
- Candidate keys.
- Primary key.
- Alternate key.

## Challenge 02 — Functional Dependency

Given:

```text
R(A, B, C, D, E)

F = {
    A → B,
    B → C,
    CD → E
}
```

Find:

- A+.
- CD+.
- Candidate keys.

## Challenge 03 — ER Modelling

Design an ER model for an online learning platform containing:

- Users.
- Courses.
- Lessons.
- Enrolments.
- Assessments.
- Submissions.

Identify all major relationships.

## Challenge 04 — Normalisation

Take the following relation:

```text
ORDER(
    order_id,
    customer_id,
    customer_name,
    product_id,
    product_name,
    quantity,
    unit_price
)
```

Assume:

```text
order_id → customer_id

customer_id → customer_name

product_id → product_name, unit_price

(order_id, product_id) → quantity
```

Identify dependencies and propose a suitable decomposition.

Do not forget to check whether the decomposition is lossless and whether the relevant dependencies are preserved.

---

# 🏆 PART 15 — MODULE 02 MASTERY CHECKLIST

Before completing this module, make sure you can explain:

### Relational foundations

- [ ] Relation.
- [ ] Tuple.
- [ ] Attribute.
- [ ] Domain.
- [ ] Relation schema.
- [ ] Relation instance.
- [ ] Degree.
- [ ] Cardinality.
- [ ] Properties of relations.

### Keys

- [ ] Super key.
- [ ] Candidate key.
- [ ] Primary key.
- [ ] Alternate key.
- [ ] Composite key.
- [ ] Natural key.
- [ ] Surrogate key.
- [ ] Foreign key.
- [ ] Referential integrity.

### Functional dependencies

- [ ] Functional dependency.
- [ ] Determinant.
- [ ] Trivial dependency.
- [ ] Non-trivial dependency.
- [ ] Full dependency.
- [ ] Partial dependency.
- [ ] Transitive dependency.
- [ ] Attribute closure.
- [ ] Armstrong's axioms.

### Data modelling

- [ ] One-to-one relationship.
- [ ] One-to-many relationship.
- [ ] Many-to-many relationship.
- [ ] Self-referencing relationship.
- [ ] Strong entity.
- [ ] Weak entity.
- [ ] Simple attribute.
- [ ] Composite attribute.
- [ ] Multivalued attribute.
- [ ] Derived attribute.
- [ ] ER diagram.
- [ ] Conceptual data model.
- [ ] Logical data model.
- [ ] Physical data model.

### Normalisation

- [ ] Insertion anomaly.
- [ ] Update anomaly.
- [ ] Deletion anomaly.
- [ ] 1NF.
- [ ] 2NF.
- [ ] 3NF.
- [ ] BCNF.
- [ ] Lossless decomposition.
- [ ] Dependency preservation.
- [ ] Denormalisation.

### Relational algebra

- [ ] Selection.
- [ ] Projection.
- [ ] Union.
- [ ] Difference.
- [ ] Cartesian product.
- [ ] Rename.
- [ ] Join.
- [ ] Division.

---

# 🔗 16. BRIDGE TO MODULE 03

We now understand how to organise information logically.

We can:

- Identify entities.
- Define relationships.
- Choose keys.
- Understand dependencies.
- Normalise relations.
- Build ER diagrams.
- Express relational operations mathematically.

But our next question is:

**How do we represent this logical design using actual MySQL data types and SQL?**

For example:

Should student age use INT or SMALLINT?

Should a person's name use CHAR or VARCHAR?

Should examination marks use FLOAT or DECIMAL?

What exactly is NULL?

How does MySQL compare strings?

How does SQL process expressions?

These questions bring us to:

## 🍎 NEXT MODULE 03 — MYSQL DATA TYPES, SQL LANGUAGE AND QUERY SEMANTICS

We will explore:

1. SQL foundations and language categories.
2. Numeric data types.
3. Character and binary types.
4. Temporal types.
5. JSON and specialised types.
6. NULL semantics.
7. Character sets and collations.
8. SQL operators and expressions.
9. SQL functions.
10. Query semantics.

---

# ❤️ FINAL MESSAGE

Database design is like designing a city's road network. 🏙️

If the roads are poorly planned, traffic becomes difficult to manage.

If the relationships are poorly designed, data becomes difficult to maintain.

If the identifiers are poorly chosen, records become difficult to reference.

If dependencies are ignored, anomalies start appearing.

If normalisation is misunderstood, the database may become unnecessarily complicated or inconsistent.

So remember:

**A good database is not simply a collection of tables. It is a carefully engineered model of real-world information.** 🧠

Keep questioning every design decision.

Don't just ask:

"Can I store this information?"

Also ask:

"Should I store it here?"

"Does this attribute depend on this key?"

"Can this relationship produce invalid data?"

"Will this design remain maintainable when the application grows?"

That's how database engineering thinking develops. 😎

**MySQL L1 — Module 02: Complete Learning Document.** 🍎
