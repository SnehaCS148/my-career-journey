# SQLite L1 — Module 02 🧩
# Relational Theory, Data Modelling and SQL Foundations 🧠

> 🏛️ Subject: 04 — Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🏆 Tier: A — Deep Engineering  
> 🎯 Level: L1 — Understand  
> 📚 Module: 02 of 05  
> 🔬 Focus: Relational Model, Keys, Functional Dependencies, ER Modelling, Normalisation, Relational Algebra and SQL Foundations

---

# 1. Welcome to Database Design Engineering! 🎓

Imagine you are developing a university management application. 🧑‍💻

The application must manage:

- Students.
- Teachers.
- Departments.
- Courses.
- Subjects.
- Enrolments.
- Examination results.
- Attendance.

Initially, everything seems simple. 😎

You might think:

"Let's create one huge table and store everything there!" 😂

Something like this:

| Student ID | Student Name | Department | Course | Teacher | Marks |
|---|---|---|---|---|---:|
| 101 | Aman | CSE | DBMS | Rahul | 85 |
| 102 | Riya | IT | Python | Sneha | 91 |
| 103 | Arjun | CSE | DBMS | Rahul | 78 |

Looks fine, right? 🤔

But now imagine:

- Aman studies five subjects.
- Each subject has multiple students.
- A teacher teaches multiple courses.
- A department has hundreds of students.

Suddenly, the table becomes repetitive and difficult to maintain. 😵

You may accidentally store incorrect information, update one place but forget another, or lose important information while deleting a record. ⚠️

This is where relational database theory becomes important. 🧠

**Database design is not simply deciding which columns to create; it is deciding how information should be represented and how different facts should relate to each other.** 🚀

---

# 2. What Is the Relational Data Model? 🧩

The relational model is a database model in which information is represented using relations. 📚

In practical SQL systems, relations are commonly represented using tables. 📊

The relational model was introduced by Edgar F. Codd in 1970. 🧠

Its central idea is simple:

Instead of storing everything as unrelated files, represent data through structured relations and define how those relations connect. 🔗

## 2.1 Understanding a relation through an example

Consider this table:

### STUDENT

| Student_ID | Name | Department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Riya | IT |
| 103 | Arjun | ECE |

In relational terminology:

- The complete relation is `STUDENT`.
- Each row is a tuple.
- Each column is an attribute.
- Each attribute has an associated domain.

Let's decode these terms individually. 🔍

## 2.2 Relation 📊

A relation is a set of tuples defined over a collection of attributes in the mathematical relational model. 🧠

For our example:

```text
STUDENT(Student_ID, Name, Department)
```

This represents the logical structure of the relation. 🧩

In SQL, a table is commonly used to represent such a relation, but SQL tables can contain duplicate rows unless constraints prevent them. ⚠️

Therefore, a SQL table is not automatically identical to a mathematical relation. 🔬

## 2.3 Tuple 👤

A tuple represents one complete record in a relation. 📄

Example:

```text
(101, Aman, CSE)
```

This tuple describes one student. 🧑‍🎓

In ordinary SQL terminology, we generally call this a row. 🧠

## 2.4 Attribute 🏷️

An attribute is a named property of a relation. 🧩

For example:

```text
STUDENT
|
+-- Student_ID
+-- Name
+-- Department
```

These three names are attributes. 🎯

In ordinary SQL terminology, they correspond to columns. 📊

## 2.5 Domain 🔢

A domain defines the permitted set of values for an attribute. 🧠

For example:

| Attribute | Possible domain |
|---|---|
| Student_ID | Positive integer identifiers |
| Name | Valid student-name strings |
| Semester | Integer values from 1 to 8 |
| Marks | Numeric values within the defined grading range |

A domain is a conceptual restriction on valid values. 🔐

In SQL, data types and constraints help implement domain restrictions. ⚙️

For example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    semester INTEGER CHECK (semester BETWEEN 1 AND 8),
    marks REAL CHECK (marks BETWEEN 0 AND 100)
);
```

Notice that we are not merely storing data. 🧠

We are defining which values are acceptable. 🔐

## 2.6 Relation Schema 📐

A relation schema defines the structure of a relation. 🧩

Example:

```text
STUDENT(Student_ID, Name, Department)
```

It describes the relation's attributes rather than the actual student records. 📚

## 2.7 Relation Instance 📸

A relation instance represents the actual data stored at a particular moment. 🧠

For example:

```text
STUDENT at Time T1:

101 | Aman | CSE
102 | Riya | IT
```

After inserting another student:

```text
STUDENT at Time T2:

101 | Aman  | CSE
102 | Riya  | IT
103 | Arjun | ECE
```

The schema may remain unchanged while the relation instance changes. 🔄

### Quick comparison ❤️

| Term | Meaning | SQL equivalent |
|---|---|---|
| Relation | Logical collection of tuples | Table |
| Tuple | One record | Row |
| Attribute | Named property | Column |
| Domain | Permitted values | Type and constraints |
| Relation schema | Logical structure | Table definition |
| Relation instance | Data at a moment | Current table contents |

---

# 3. Degree and Cardinality 📊

Two important relational concepts frequently appear in university examinations. 🎓

## 3.1 Degree

The degree of a relation is the number of attributes it contains. 🧩

Consider:

| Student_ID | Name | Department | Semester |
|---|---|---|---|

There are four attributes. 🧠

Therefore:

```text
Degree = 4
```

## 3.2 Cardinality

The cardinality of a relation is the number of tuples it contains. 📊

Consider:

| Student_ID | Name |
|---:|---|
| 101 | Aman |
| 102 | Riya |
| 103 | Arjun |

There are three tuples. 🧠

Therefore:

```text
Cardinality = 3
```

### Visual memory trick 🎯

```text
                TABLE
          +----------------+
          | ID | Name | Age|
          +----------------+
          | 1  | A    | 19 |
          | 2  | B    | 20 |
          | 3  | C    | 18 |
          +----------------+

          Columns = DEGREE = 3

          Rows    = CARDINALITY = 3
```

Degree counts columns. 🧩

Cardinality counts rows. 📊

---

# 4. Properties of Relations 🧠

In the classical relational model, a relation has specific properties. 📚

1. Each relation has a distinct name. 🏷️
2. Each attribute has a distinct name within that relation. 🧩
3. Each tuple contains one value for each attribute. 📄
4. Attribute values belong to their defined domains. 🔐
5. Tuple ordering has no logical significance. 🔄
6. Attribute ordering has no logical significance in the mathematical model. 🧠
7. Duplicate tuples are not permitted in a mathematical relation. ⚠️

However, SQL commonly operates with bag or multiset semantics, meaning duplicate rows can exist. 🔬

For example:

```sql
SELECT department
FROM students;
```

This query may return:

```text
CSE
CSE
IT
ECE
```

To remove duplicate results:

```sql
SELECT DISTINCT department
FROM students;
```

The important lesson is that the mathematical relational model and practical SQL behaviour are related but not identical. 🧠

---

# 5. Keys — How Do We Identify Records? 🔑

Imagine your university has 5,000 students. 🎓

Several students may have the same name. 😵

For example:

| Student_ID | Name |
|---:|---|
| 101 | Aman |
| 102 | Aman |
| 103 | Riya |

If you search only by name, you cannot uniquely identify the first Aman. 🤷‍♂️

We need a reliable identifier. 🔑

That is the job of keys. 🧠

## 5.1 Super Key

A super key is a set of one or more attributes that uniquely identifies every tuple in a relation. 🎯

Consider:

```text
STUDENT(Student_ID, Name, Email, Phone)
```

Assume `Student_ID` and `Email` are individually unique. 🔐

Possible super keys include:

```text
{Student_ID}

{Email}

{Student_ID, Name}

{Email, Phone}

{Student_ID, Email, Name}
```

Why are combinations also super keys? 🤔

Because if an attribute set already uniquely identifies a row, adding more attributes does not remove that uniqueness. 🧠

## 5.2 Candidate Key

A candidate key is a minimal super key. 🎯

Minimal means that no attribute can be removed without losing the uniqueness property. 🧠

Suppose:

```text
STUDENT(Student_ID, Email, Name)
```

Assume both `Student_ID` and `Email` are independently unique. 🔐

Candidate keys:

```text
{Student_ID}
{Email}
```

But:

```text
{Student_ID, Email}
```

is not minimal because either attribute alone is sufficient. ⚠️

## 5.3 Primary Key

A primary key is the candidate key selected as the main identifier for a relation. 🔑

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE
);
```

Here:

- `student_id` is the primary key.
- `email` is another candidate key under the assumption that every student has a unique non-NULL email.
- `email` is enforced as a unique alternate identifier.

In SQLite, `INTEGER PRIMARY KEY` has special rowid behaviour for ordinary rowid tables. 🌳

We will investigate that internal detail in Module 04. 🔬

## 5.4 Alternate Key

An alternate key is a candidate key that was not selected as the primary key. 🧠

Example:

```text
Candidate keys:
    Student_ID
    Email

Selected primary key:
    Student_ID

Alternate key:
    Email
```

## 5.5 Composite Key

A composite key consists of multiple attributes used together to identify a record uniquely. 🧩

Imagine an enrolment system. 🎓

A student can enrol in multiple courses. 📚

A course can contain multiple students. 👥

We can identify an enrolment using:

```text
(Student_ID, Course_ID)
```

Example:

| Student_ID | Course_ID | Semester |
|---:|---|---|
| 101 | DBMS | 3 |
| 101 | Python | 3 |
| 102 | DBMS | 3 |

The combination identifies each enrolment. 🔐

SQL implementation:

```sql
CREATE TABLE enrolments (
    student_id INTEGER,
    course_id TEXT,
    semester INTEGER,
    PRIMARY KEY (student_id, course_id)
);
```

## 5.6 Natural Key

A natural key is an attribute or combination of attributes that has a meaningful business identity. 🧠

Examples may include:

- A verified national identifier where legally appropriate.
- A business registration number.
- A globally assigned ISBN.

Natural keys require careful selection because real-world identifiers may change, be sensitive or have domain-specific constraints. ⚠️

## 5.7 Surrogate Key

A surrogate key is an artificial identifier introduced for database identification. 🧩

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

Here, `student_id` can act as a surrogate identifier. 🔑

It does not need to carry real-world meaning. 🧠

## 5.8 Foreign Key

A foreign key connects one relation to another by referencing a key in the parent relation. 🔗

Imagine two tables:

### DEPARTMENTS

| Department_ID | Department_Name |
|---|---|
| 1 | CSE |
| 2 | IT |
| 3 | ECE |

### STUDENTS

| Student_ID | Name | Department_ID |
|---:|---|---:|
| 101 | Aman | 1 |
| 102 | Riya | 2 |
| 103 | Arjun | 1 |

The `Department_ID` in STUDENTS references the department table. 🔗

This prevents a student from referencing a nonexistent department when foreign-key enforcement is active and the constraint is satisfied. 🔐

SQLite implementation:

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
```

Important: SQLite foreign-key enforcement is configured per connection and should be explicitly enabled in application connections. ⚠️

### Foreign key actions

SQLite supports referential actions such as:

- CASCADE.
- RESTRICT.
- SET NULL.
- SET DEFAULT.
- NO ACTION.

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER,

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE SET NULL
);
```

If the referenced department is deleted, the student's `department_id` is set to NULL, provided the resulting row satisfies all other constraints. 🔐

---

# 6. Key Types — Complete Comparison Table 📚

| Key | Main purpose |
|---|---|
| Super Key | Uniquely identifies tuples |
| Candidate Key | Minimal super key |
| Primary Key | Selected candidate key |
| Alternate Key | Candidate key not selected as primary |
| Composite Key | Uses multiple attributes |
| Natural Key | Uses meaningful real-world data |
| Surrogate Key | Artificial identifier |
| Foreign Key | References a key in another relation |

### Common examination trap ⚠️

Every candidate key is a super key. 🧠

Every primary key is a candidate key. 🧠

But every super key is not a candidate key because it may contain unnecessary attributes. 🎯

---

# 7. Integrity Constraints — Rules That Protect Data 🔐

A database should not accept every possible value. 🧠

Imagine a student record with:

```text
Student_ID = NULL
Name = NULL
Marks = -500
Semester = 25
```

Such records may violate the application's rules. 😵

Integrity constraints help prevent invalid database states. 🛡️

## 7.1 Domain Integrity

Values must belong to the permitted domain. 🔢

Example:

```sql
marks INTEGER CHECK (marks BETWEEN 0 AND 100)
```

## 7.2 Entity Integrity

A primary key must uniquely identify each record and cannot be NULL. 🔑

Example:

```sql
student_id INTEGER PRIMARY KEY
```

SQLite has specific primary-key compatibility behaviours, particularly in ordinary rowid tables, so not every declaration spelling behaves identically. ⚠️

## 7.3 Referential Integrity

A foreign key must reference a valid parent key, subject to the constraint's NULL and action rules. 🔗

## 7.4 UNIQUE Constraint

Prevents duplicate non-NULL values for the constrained key. 🔐

Example:

```sql
email TEXT UNIQUE
```

SQLite permits multiple NULL values in a UNIQUE constraint because NULL values are not considered equal for that constraint. ⚠️

## 7.5 NOT NULL Constraint

Prevents NULL values.

```sql
name TEXT NOT NULL
```

## 7.6 CHECK Constraint

Validates a condition.

```sql
marks INTEGER CHECK (marks >= 0 AND marks <= 100)
```

## 7.7 DEFAULT Constraint

Provides a default value when a column is omitted from an INSERT statement.

```sql
semester INTEGER DEFAULT 1
```

### Constraint summary

```text
             DATABASE INTEGRITY
                     |
          +----------+----------+
          |          |          |
          v          v          v
        DOMAIN     ENTITY    REFERENTIAL
       INTEGRITY  INTEGRITY   INTEGRITY
          |          |          |
          v          v          v
       Valid      Valid       Valid
       Values      Keys      References
```

---

# 8. Functional Dependencies — The Logic Behind Database Design 🧠

Now comes one of the most important concepts in DBMS. 🔥

Functional dependencies help us understand relationships between attributes. 🧩

Imagine this table:

| Student_ID | Student_Name | Department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Riya | IT |
| 103 | Arjun | ECE |

If each student ID identifies exactly one student name, then:

```text
Student_ID → Student_Name
```

The arrow means that Student_ID functionally determines Student_Name. 🧠

It does not mean that the student ID is calculated mathematically from the name. 😂

It means that two rows having the same Student_ID must have the same Student_Name under the assumed database rules. 🎯

## 8.1 Formal definition

A functional dependency:

```text
X → Y
```

holds in a relation when any two tuples that agree on attributes X must also agree on attributes Y. 🧠

Here:

- X is the determinant.
- Y is the dependent attribute set.

## 8.2 Real-world example

Consider:

```text
STUDENT(Student_ID, Name, Department_ID)
```

Functional dependencies:

```text
Student_ID → Name

Student_ID → Department_ID
```

Together:

```text
Student_ID → Name, Department_ID
```

The student identifier determines the student's name and department assignment. 🎯

This assumes each student has one department assignment in the model. ⚠️

## 8.3 Trivial functional dependency

A functional dependency is trivial when the right-hand attributes are a subset of the left-hand attributes. 🧠

Example:

```text
(Student_ID, Name) → Name
```

Because `Name` is already part of the left-hand side. 🎯

## 8.4 Non-trivial functional dependency

A functional dependency is non-trivial when the right-hand attributes are not a subset of the left-hand attributes. 🧠

Example:

```text
Student_ID → Name
```

## 8.5 Full functional dependency

An attribute is fully functionally dependent on a composite determinant when it depends on the entire determinant and not on a proper subset of it. 🔬

Example:

```text
(Student_ID, Course_ID) → Grade
```

Assume the grade is determined by the student's enrolment in a particular course. 🎓

Neither Student_ID alone nor Course_ID alone determines the grade. 🧠

## 8.6 Partial functional dependency

A partial dependency occurs when a non-prime attribute depends on a proper subset of a candidate key. ⚠️

Consider:

```text
ENROLMENT(
    Student_ID,
    Course_ID,
    Student_Name,
    Grade
)
```

Assume the candidate key is:

```text
(Student_ID, Course_ID)
```

Functional dependencies:

```text
Student_ID → Student_Name

(Student_ID, Course_ID) → Grade
```

Student_Name depends only on Student_ID, which is part of the composite key. 🧠

Therefore, Student_Name has a partial dependency on the composite key. 🎯

## 8.7 Transitive dependency

A transitive dependency exists when an attribute depends on another non-key attribute through a chain of functional dependencies. 🔗

Example:

```text
Student_ID → Department_ID

Department_ID → Department_Name
```

Therefore:

```text
Student_ID → Department_Name
```

The department name is transitively dependent on Student_ID through Department_ID. 🧠

---

# 9. Attribute Closure — Finding What a Key Determines 🔍

Attribute closure is an important technique used in functional-dependency problems. 🎓

The closure of an attribute set X, written X⁺, is the set of all attributes functionally determined by X under the given functional dependencies. 🧠

## Example

Consider relation:

```text
R(A, B, C, D)
```

Functional dependencies:

```text
A → B

B → C

C → D
```

Find:

```text
A⁺
```

### Step 1

Start with the original attribute:

```text
A⁺ = {A}
```

### Step 2

Since:

```text
A → B
```

Add B:

```text
A⁺ = {A, B}
```

### Step 3

Since:

```text
B → C
```

Add C:

```text
A⁺ = {A, B, C}
```

### Step 4

Since:

```text
C → D
```

Add D:

```text
A⁺ = {A, B, C, D}
```

### Final answer 🎯

```text
A⁺ = {A, B, C, D}
```

Since A determines every attribute in the relation, A is a candidate key if it is also minimal. 🏆

In this example, A alone is minimal, so it is a candidate key. 🔐

---

# 10. Armstrong's Axioms — Rules of Functional Dependencies 📐

Armstrong's axioms are inference rules used to derive functional dependencies. 🧠

There are three fundamental axioms. 📚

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

then:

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

then:

```text
X → Z
```

Example:

```text
Student_ID → Department_ID

Department_ID → Department_Name
```

Therefore:

```text
Student_ID → Department_Name
```

These axioms are sound and complete for reasoning about functional dependencies. 🧠

---

# 11. Relationships — How Tables Connect 🔗

Real applications rarely contain only one table. 🧩

A university database may contain students, departments, courses and teachers. 🎓

We must define how these entities relate to one another. 🔗

## 11.1 One-to-One Relationship

One record in Entity A relates to at most one record in Entity B, and vice versa, under the relationship's intended rules. 🧠

Example:

```text
PERSON
  |
  | 1
  |
  | 1
  v
PASSPORT
```

Possible implementation:

```sql
CREATE TABLE persons (
    person_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE passports (
    passport_id INTEGER PRIMARY KEY,
    person_id INTEGER NOT NULL UNIQUE,
    passport_number TEXT NOT NULL UNIQUE,

    FOREIGN KEY (person_id)
        REFERENCES persons(person_id)
);
```

The UNIQUE constraint prevents one person ID from appearing in multiple passport rows. 🔐

## 11.2 One-to-Many Relationship

One record in Entity A can relate to many records in Entity B. 🧠

Example:

```text
DEPARTMENT
    |
    | 1
    |
    +----------+
    |          |
    v          v
 STUDENT 1  STUDENT 2
```

One department can contain many students. 🎓

Implementation:

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
```

The foreign key is stored on the many side. 🧠

## 11.3 Many-to-Many Relationship

Many students can enrol in many courses. 📚

A direct foreign key in only one of the two tables cannot represent this relationship correctly without a suitable repeated structure. ⚠️

We introduce an associative or junction table. 🔗

```text
STUDENTS                COURSES
   |                       |
   |                       |
   +----------+------------+
              |
              v
          ENROLMENTS
```

Example:

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);

CREATE TABLE enrolments (
    student_id INTEGER,
    course_id INTEGER,
    enrolment_date TEXT,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

The junction table represents individual enrolment relationships. 🎯

## 11.4 Self-Referencing Relationship

An entity can relate to another record in the same table. 🧠

Example: an employee reports to another employee.

```text
EMPLOYEE
   |
   +---- MANAGER_ID
              |
              v
        EMPLOYEE TABLE
```

Implementation:

```sql
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    manager_id INTEGER,

    FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
);
```

This represents a self-referencing foreign key. 🔗

---

# 12. ER Modelling — Designing Before Coding 🏗️

ER stands for Entity-Relationship. 🧠

An ER model represents the important entities in a system and the relationships between them. 🔗

Think of it as an architectural blueprint before constructing a building. 🏢

You would not normally build a complicated building without understanding its layout. 😂

Similarly, we should not blindly create database tables before understanding the application domain. 🧠

## 12.1 Entity

An entity is a distinguishable object or concept about which information is stored. 🧩

Examples:

- Student.
- Teacher.
- Department.
- Course.
- Examination.

## 12.2 Attributes

Attributes describe an entity. 🏷️

Example:

```text
STUDENT
|
+-- Student_ID
+-- Name
+-- Email
+-- Date_of_Birth
+-- Department_ID
```

## 12.3 Strong Entity

A strong entity can be identified using its own attributes and does not depend on another entity for its identity. 🧠

Example:

```text
STUDENT(Student_ID, Name)
```

## 12.4 Weak Entity

A weak entity depends on an identifying relationship with another entity for its identification. 🔗

Example:

A dependent record may be identified using an employee ID together with a dependent-specific name or sequence. 👨‍👩‍👧

Its identification requires the owner entity's key. 🧠

## 12.5 Types of Attributes

| Attribute type | Meaning | Example |
|---|---|---|
| Simple | Cannot be meaningfully divided in the model | Age |
| Composite | Can be divided into components | Address |
| Single-valued | One value per entity | Date of birth |
| Multi-valued | Multiple values per entity | Phone numbers |
| Derived | Calculated from other attributes | Age from birth date |
| Key attribute | Helps identify an entity | Student_ID |

## 12.6 ER notation

Common Chen-style ER notation includes:

- Rectangle: Entity.
- Ellipse: Attribute.
- Diamond: Relationship.
- Double rectangle: Weak entity.
- Double ellipse: Multivalued attribute.
- Underlined attribute: Key attribute.

Different ER diagram notations exist, so notation should be identified when interpreting a diagram. 📐

---

# 13. Database Anomalies — Why Poor Design Becomes Dangerous 🚨

Now imagine that we store everything in one large table. 😵

Consider:

### UNIVERSITY_RECORD

| Student_ID | Student_Name | Course_ID | Course_Name | Teacher |
|---:|---|---|---|---|
| 101 | Aman | DB01 | DBMS | Rahul |
| 101 | Aman | PY01 | Python | Sneha |
| 102 | Riya | DB01 | DBMS | Rahul |
| 103 | Arjun | DB01 | DBMS | Rahul |

Notice the repeated values. 🔁

Aman's name appears multiple times. 😬

DBMS appears multiple times. 😬

Rahul appears multiple times. 😬

This can cause three important anomalies. 🚨

## 13.1 Insertion Anomaly

An insertion anomaly occurs when we cannot conveniently insert one fact without requiring another unrelated fact. ⚠️

Example:

A new course is introduced, but no student has enrolled yet. 📚

If the only place to store course information is the combined student-course table, inserting the course becomes awkward or impossible without inventing student information. 😵

## 13.2 Update Anomaly

Suppose teacher Rahul's name is corrected to Dr. Rahul. ✏️

The name appears in multiple records. 🔁

If you update only two rows but forget the third, the database becomes inconsistent. ⚠️

## 13.3 Deletion Anomaly

Suppose Arjun is the only student enrolled in a particular course. 🎓

If deleting Arjun's enrolment also deletes the only stored record containing that course's information, you lose course information accidentally. 😢

### Memory trick ❤️

```text
              DATABASE ANOMALIES
                      |
          +-----------+-----------+
          |           |           |
          v           v           v
       INSERT       UPDATE      DELETE
          |           |           |
          v           v           v
       Cannot       Repeated     Unwanted
       insert       changes      information
       cleanly      required     loss
```

Normalisation helps reduce these problems. 🧠

---

# 14. Normalisation — Organising Data Properly 📐

Normalisation is the process of organising relations to reduce redundancy and undesirable dependencies. 🧠

The main objective is to create a logically consistent database structure. 🎯

Let's understand each normal form.

## 14.1 First Normal Form — 1NF

A relation is in First Normal Form when its attributes contain values that are atomic under the chosen relational design. 🧠

Atomic means one value per cell for the intended attribute domain. 🎯

### Incorrect design

| Student_ID | Name | Phone_Numbers |
|---:|---|---|
| 101 | Aman | 9876, 8765 |
| 102 | Riya | 7654 |

The phone number column stores multiple values in one cell. ⚠️

### Improved design

| Student_ID | Name | Phone_Number |
|---:|---|---|
| 101 | Aman | 9876 |
| 101 | Aman | 8765 |
| 102 | Riya | 7654 |

This represents each phone number as a separate value. 🧠

For a properly designed database, we might instead use a separate phone table. 🔗

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

CREATE TABLE student_phones (
    student_id INTEGER NOT NULL,
    phone_number TEXT NOT NULL,

    PRIMARY KEY (student_id, phone_number),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
);
```

## 14.2 Second Normal Form — 2NF

A relation must first be in 1NF. 🧠

It must also have no partial dependency of a non-prime attribute on any candidate key. 🎯

In simple terms, a non-key attribute should depend on the entire candidate key, not only a part of a composite candidate key. 🔬

### Example

Consider:

```text
ENROLMENT(
    Student_ID,
    Course_ID,
    Student_Name,
    Course_Name,
    Grade
)
```

Candidate key:

```text
(Student_ID, Course_ID)
```

Functional dependencies:

```text
Student_ID → Student_Name

Course_ID → Course_Name

(Student_ID, Course_ID) → Grade
```

Problem:

Student_Name depends only on Student_ID. ⚠️

Course_Name depends only on Course_ID. ⚠️

These are partial dependencies. 🧠

### Decomposition

```text
STUDENTS
---------
Student_ID
Student_Name


COURSES
-------
Course_ID
Course_Name


ENROLMENTS
----------
Student_ID
Course_ID
Grade
```

Now the attributes are placed in relations according to their dependencies. 🎯

## 14.3 Third Normal Form — 3NF

A relation is in 3NF if it is in 2NF and has no prohibited transitive dependency of non-prime attributes on candidate keys. 🧠

The formal condition is:

For every non-trivial functional dependency:

```text
X → A
```

at least one of the following must hold:

1. X is a super key. 🔑
2. A is a prime attribute. 🎯

A prime attribute belongs to at least one candidate key. 🧠

### Example

Consider:

```text
STUDENT(
    Student_ID,
    Student_Name,
    Department_ID,
    Department_Name
)
```

Functional dependencies:

```text
Student_ID → Student_Name

Student_ID → Department_ID

Department_ID → Department_Name
```

The department name depends on Department_ID rather than directly on the student identifier. 🔗

This creates a transitive dependency:

```text
Student_ID
     |
     v
Department_ID
     |
     v
Department_Name
```

### Improved design

```text
STUDENTS
--------
Student_ID
Student_Name
Department_ID


DEPARTMENTS
-----------
Department_ID
Department_Name
```

Now department information is stored separately. 🎯

## 14.4 Boyce-Codd Normal Form — BCNF

BCNF is a stronger normal form than 3NF. 🔬

A relation is in BCNF when every non-trivial functional dependency:

```text
X → Y
```

has X as a super key. 🔑

### Example

Consider:

```text
R(Student, Course, Instructor)
```

Assume the functional dependencies:

```text
(Student, Course) → Instructor

Instructor → Course
```

Interpretation:

- A student taking a course has an instructor.
- Each instructor teaches only one course in this model.

Candidate keys:

```text
(Student, Course)

(Student, Instructor)
```

The dependency:

```text
Instructor → Course
```

violates BCNF because Instructor alone is not a super key. ⚠️

A suitable decomposition is:

```text
INSTRUCTOR_COURSE
-----------------
Instructor
Course


STUDENT_INSTRUCTOR
------------------
Student
Instructor
```

The decomposition is lossless under the stated dependencies. 🧠

It may not preserve every original dependency directly, so BCNF decomposition must be evaluated carefully. 🔬

## 14.5 Fourth Normal Form — 4NF

4NF addresses non-trivial multivalued dependencies. 🧠

A relation is in 4NF when every non-trivial multivalued dependency has a super key as its determinant. 🎯

Example:

A student independently has several hobbies and several languages. 🌍

If hobbies and languages are independent, storing every combination in one table creates unnecessary combinations. ⚠️

We can decompose the data into:

```text
STUDENT_HOBBIES

STUDENT_LANGUAGES
```

## 14.6 Fifth Normal Form — 5NF

5NF concerns join dependencies and decomposition into smaller relations without losing information. 🔬

It is relevant to more specialised relational-design scenarios. 🧠

---

# 15. Normalisation Summary 📚

| Normal Form | Main concern |
|---|---|
| 1NF | Atomic attribute values |
| 2NF | No partial dependency of non-prime attributes on candidate keys |
| 3NF | No prohibited transitive dependency; formal FD condition |
| BCNF | Every non-trivial determinant is a super key |
| 4NF | Multivalued dependencies |
| 5NF | Join dependencies |

### One important warning ⚠️

Normalisation does not mean splitting every table into as many tables as possible. 😂

It means choosing a sound logical structure that reduces redundancy and preserves the required information and dependencies. 🧠

---

# 16. Lossless Decomposition and Dependency Preservation 🔬

When a relation is decomposed into smaller relations, two important properties must be investigated. 🧠

## 16.1 Lossless decomposition

A decomposition is lossless when joining the decomposed relations reconstructs exactly the original relation without introducing spurious tuples. 🎯

Imagine:

```text
ORIGINAL RELATION
       |
       v
   DECOMPOSITION
       |
    +--+--+
    |     |
    v     v
 TABLE A TABLE B
    |     |
    +--+--+
       |
       v
      JOIN
       |
       v
 ORIGINAL INFORMATION
```

A lossless decomposition preserves the original information. 🧠

## 16.2 Dependency preservation

A decomposition is dependency-preserving when the original functional dependencies can be enforced by checking dependencies within the decomposed relations without needing to join them. 🔐

A decomposition can be lossless without preserving every original functional dependency. ⚠️

This is one reason why database normalisation requires careful analysis rather than blindly applying formulas. 🔬

---

# 17. Denormalisation — When Repetition Is an Engineering Choice ⚖️

Normalisation reduces unnecessary redundancy. 🧠

But sometimes applications deliberately introduce controlled redundancy to improve read performance or simplify frequently executed queries. 🚀

This is called denormalisation. 🎯

Example:

Imagine an application frequently displays:

```text
Student Name
Course Name
Teacher Name
Latest Score
```

A highly normalised design may require multiple joins. 🔗

A read-optimised design may maintain a summary or materialised representation of frequently accessed information. 📊

SQLite does not provide built-in materialised views in the same way as PostgreSQL, but applications can maintain summary tables or other derived structures. ⚙️

### Denormalisation trade-offs

| Advantage | Disadvantage |
|---|---|
| Faster reads in some workloads | Additional storage |
| Fewer joins in selected queries | More complex updates |
| Simplified read models | Risk of stale data |
| Better fit for selected workloads | More consistency responsibilities |

Denormalisation should be driven by measured requirements, not guesses. 🔬

---

# 18. Relational Algebra — The Mathematical Foundation of Queries 🧮

Relational algebra is a procedural mathematical query language used to describe operations over relations. 🧠

It provides important theoretical foundations for relational query processing. 📚

Let's learn the core operations. 🚀

## 18.1 Selection — σ

Selection chooses tuples that satisfy a condition. 🔍

Example:

```text
σ Department = 'CSE' (STUDENT)
```

Meaning:

Retrieve students whose department is CSE. 🎯

SQL equivalent:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

## 18.2 Projection — π

Projection selects specified attributes. 🧩

Example:

```text
π Name, Department (STUDENT)
```

SQL equivalent:

```sql
SELECT DISTINCT name, department
FROM students;
```

The DISTINCT is included because classical relational projection eliminates duplicate tuples, whereas ordinary SQL projection may preserve duplicates. ⚠️

## 18.3 Union — ∪

Union combines tuples from compatible relations. 🔗

```text
R ∪ S
```

SQL:

```sql
SELECT student_id FROM current_students

UNION

SELECT student_id FROM former_students;
```

UNION removes duplicates. 🧠

## 18.4 Set Difference — −

Set difference returns tuples present in one relation but not the other. 🎯

```text
R − S
```

SQL:

```sql
SELECT student_id FROM applicants

EXCEPT

SELECT student_id FROM enrolled_students;
```

SQLite supports EXCEPT. 🧠

## 18.5 Cartesian Product — ×

Cartesian product combines every tuple from one relation with every tuple from another. 🔗

If relation A has 3 rows and relation B has 4 rows, the Cartesian product contains:

```text
3 × 4 = 12 tuples
```

SQL:

```sql
SELECT *
FROM students
CROSS JOIN courses;
```

## 18.6 Join — ⋈

A join combines related tuples from multiple relations based on a condition. 🔗

Example:

```sql
SELECT
    students.name,
    departments.department_name
FROM students
JOIN departments
    ON students.department_id = departments.department_id;
```

## 18.7 Rename — ρ

Rename changes the name of a relation or its attributes in relational algebra. 🏷️

SQL uses aliases:

```sql
SELECT s.name
FROM students AS s;
```

## 18.8 Relational Division — ÷

Relational division is useful for queries involving "all" conditions. 🧠

Example:

Find students who have enrolled in every required course. 🎓

Relational division expresses this type of requirement mathematically. 🔬

In SQL, such problems are commonly implemented using nested NOT EXISTS queries. 🧩

---

# 19. SQL — Structured Query Language 💻

SQL is the language used to define, manipulate and query relational databases. 🧠

SQLite implements its own SQL dialect, with features and syntax that may differ from other DBMS products. 🐍

## 19.1 SQL is declarative

Imagine you want students from the CSE department. 🎓

You write:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

You describe what result you want. 🎯

The database engine determines how to execute the query. ⚙️

This is the central idea of declarative query languages. 🧠

## 19.2 SQL command categories

SQL statements are commonly grouped into educational categories. 📚

| Category | Meaning | Examples |
|---|---|---|
| DDL | Data Definition Language | CREATE, ALTER, DROP |
| DML | Data Manipulation Language | INSERT, UPDATE, DELETE |
| DQL | Data Query Language | SELECT |
| DCL | Data Control Language | GRANT, REVOKE |
| TCL | Transaction Control Language | COMMIT, ROLLBACK |

DQL is a common educational grouping, not a universally separate category in every SQL classification. ⚠️

SQLite also does not implement a traditional server-side GRANT/REVOKE account-management system like MySQL or PostgreSQL. 🔐

## 19.3 DDL — Data Definition Language 🏗️

DDL defines database structures. 🧩

Example:

```sql
CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

Other examples:

```sql
ALTER TABLE courses
ADD COLUMN duration INTEGER;
```

```sql
DROP TABLE courses;
```

## 19.4 DML — Data Manipulation Language ✏️

DML modifies records. 🔄

INSERT:

```sql
INSERT INTO courses
VALUES (1, 'Database Systems');
```

UPDATE:

```sql
UPDATE courses
SET course_name = 'Advanced Database Systems'
WHERE course_id = 1;
```

DELETE:

```sql
DELETE FROM courses
WHERE course_id = 1;
```

## 19.5 DQL — Data Query Language 🔍

DQL retrieves information. 📊

```sql
SELECT *
FROM courses;
```

## 19.6 TCL — Transaction Control Language 🔐

TCL controls transaction boundaries. 🧠

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE account_id = 2;

COMMIT;
```

If the operation must be cancelled:

```sql
ROLLBACK;
```

We will study SQLite transaction behaviour in Module 05. 🔬

---

# 20. Building a University Database — Complete Conceptual Design 🎓

Now let's combine the concepts. 🚀

We will design a small university database. 🧠

## 20.1 Identify the entities

Our system needs:

- Students.
- Departments.
- Courses.
- Teachers.
- Enrolments.

## 20.2 Identify relationships

```text
DEPARTMENT
    |
    | 1
    |
    | N
    v
 STUDENTS


TEACHER
   |
   | 1
   |
   | N
   v
 COURSES


STUDENTS
   |
   | M
   |
   | N
   v
 COURSES

   |
   v
ENROLMENTS
```

The student-course many-to-many relationship is resolved through ENROLMENTS. 🔗

## 20.3 Implement the schema

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    email TEXT UNIQUE,
    department_id INTEGER NOT NULL,

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE teachers (
    teacher_id INTEGER PRIMARY KEY,
    teacher_name TEXT NOT NULL
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    teacher_id INTEGER NOT NULL,

    FOREIGN KEY (teacher_id)
        REFERENCES teachers(teacher_id)
);

CREATE TABLE enrolments (
    student_id INTEGER NOT NULL,
    course_id INTEGER NOT NULL,
    grade TEXT,

    PRIMARY KEY (student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);
```

## 20.4 Insert sample data

```sql
INSERT INTO departments
VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'ECE');

INSERT INTO students
VALUES
(101, 'Aman', 'aman@example.com', 1),
(102, 'Riya', 'riya@example.com', 2),
(103, 'Arjun', 'arjun@example.com', 1);

INSERT INTO teachers
VALUES
(201, 'Rahul'),
(202, 'Sneha');

INSERT INTO courses
VALUES
(301, 'Database Systems', 201),
(302, 'Python Programming', 202);

INSERT INTO enrolments
VALUES
(101, 301, 'A'),
(101, 302, 'B'),
(102, 301, 'A'),
(103, 301, 'B');
```

## 20.5 Retrieve related information

```sql
SELECT
    students.student_name,
    courses.course_name,
    enrolments.grade
FROM enrolments
JOIN students
    ON enrolments.student_id = students.student_id
JOIN courses
    ON enrolments.course_id = courses.course_id;
```

This query combines multiple relations using their keys. 🔗

The result represents student-course enrolment information without storing the student name and course name repeatedly in the enrolment table. 🧠

---

# 21. Practical Exercises 🧪

## Exercise 1 — Key identification

Consider:

```text
EMPLOYEE(
    Employee_ID,
    Email,
    Name,
    Department
)
```

Assume Employee_ID and Email are individually unique. 🔐

Identify:

1. Candidate keys.
2. Primary key if Employee_ID is selected.
3. Alternate key.
4. One possible super key containing unnecessary attributes.

## Exercise 2 — Functional dependencies

Given:

```text
R(A, B, C, D)
```

Functional dependencies:

```text
A → B

B → C

C → D
```

Find:

1. A⁺.
2. B⁺.
3. Candidate key.
4. Whether A determines every attribute.

## Exercise 3 — Normalisation

Consider:

| Order_ID | Customer_Name | Product_ID | Product_Name | Quantity |
|---:|---|---|---|---:|
| 1 | Aman | P01 | Keyboard | 2 |
| 1 | Aman | P02 | Mouse | 1 |
| 2 | Riya | P01 | Keyboard | 1 |

Assume each order belongs to one customer and each product ID identifies one product. 🧠

Identify:

1. Repeated information.
2. Functional dependencies.
3. Candidate key.
4. Potential update anomaly.
5. A suitable decomposition.

## Exercise 4 — Relationship modelling

Design a database for:

- Students.
- Subjects.
- Teachers.
- Examinations.

Identify the entities, attributes, primary keys, foreign keys and relationships. 🎓

## Exercise 5 — Relational algebra

Given STUDENT:

| ID | Name | Department |
|---:|---|---|
| 1 | Aman | CSE |
| 2 | Riya | IT |
| 3 | Arjun | CSE |

Write relational algebra expressions to:

1. Select CSE students.
2. Project student names.
3. Select IT students.
4. Retrieve student ID and department.

---

# 22. AKTU Examination Preparation 🎓

## Important short-answer questions

1. Define the relational model.
2. What is a relation?
3. Define tuple and attribute.
4. Differentiate degree and cardinality.
5. Define super key and candidate key.
6. What is a primary key?
7. Explain foreign-key constraints.
8. Define functional dependency.
9. What is attribute closure?
10. State Armstrong's axioms.
11. Define normalisation.
12. What is a partial dependency?
13. Define transitive dependency.
14. What is BCNF?
15. Define lossless decomposition.

## Important long-answer questions

1. Explain the relational model with an example. 📚
2. Explain different types of keys with examples. 🔑
3. Explain functional dependencies and attribute closure. 🧠
4. Describe Armstrong's axioms with examples. 📐
5. Explain 1NF, 2NF and 3NF with suitable examples. 📊
6. Explain BCNF and compare it with 3NF. 🔬
7. Explain database anomalies. 🚨
8. Explain ER modelling and relationship cardinalities. 🧩
9. Explain relational algebra operations with examples. 🧮
10. Explain lossless decomposition and dependency preservation. 🎯

---

# 23. GATE-Oriented Reasoning Practice 🧠

### Question 1 — Candidate keys

Given:

```text
R(A, B, C)
```

Functional dependencies:

```text
A → B

B → C
```

Which attribute is a candidate key?

A. A  
B. B  
C. C  
D. BC

**Answer: A** 🎯

Explanation:

A determines B, and B determines C. 🧠

Therefore:

```text
A⁺ = {A, B, C}
```

A is a candidate key. 🔐

### Question 2 — Normalisation

A relation is in 3NF but not BCNF when:

A. Every determinant is a super key.  
B. Some non-trivial dependency has a determinant that is not a super key, but its dependent attribute is prime.  
C. The relation contains no candidate keys.  
D. The relation has no functional dependencies.

**Answer: B** 🎯

### Question 3 — Degree and cardinality

A relation contains 8 attributes and 250 tuples. 📊

Find:

```text
Degree = 8

Cardinality = 250
```

### Question 4 — Armstrong's axioms

Given:

```text
A → B

B → C
```

Which dependency can be derived?

A. C → A  
B. A → C  
C. B → A  
D. C → B

**Answer: B** 🎯

By transitivity:

```text
A → C
```

---

# 24. Common Mistakes to Avoid ⚠️

1. Confusing a candidate key with a super key. 🧠
2. Assuming every unique attribute must be a primary key. 🔑
3. Forgetting that candidate keys must be minimal. 🎯
4. Confusing degree with cardinality. 📊
5. Assuming SQL tables automatically eliminate duplicates. ⚠️
6. Treating foreign keys as ordinary text references. 🔗
7. Confusing partial and transitive dependencies. 🧩
8. Assuming BCNF and 3NF are equivalent. 🔬
9. Decomposing tables without checking losslessness. 🛡️
10. Normalising every relation without considering the application requirements. ⚙️
11. Forgetting to enable SQLite foreign-key enforcement on a connection. 🔐
12. Assuming a database schema is complete merely because its CREATE TABLE statements execute successfully. 🧠

---

# 25. Module 02 Mastery Checklist 🏆

## Relational model

- [ ] Explain relations.
- [ ] Explain tuples and attributes.
- [ ] Understand domains.
- [ ] Differentiate schema and instance.
- [ ] Calculate degree and cardinality.
- [ ] Understand SQL duplicate-row behaviour.

## Keys and constraints

- [ ] Identify super keys.
- [ ] Identify candidate keys.
- [ ] Select primary keys.
- [ ] Identify alternate keys.
- [ ] Understand composite keys.
- [ ] Differentiate natural and surrogate keys.
- [ ] Understand foreign keys.
- [ ] Apply integrity constraints.

## Functional dependencies

- [ ] Identify functional dependencies.
- [ ] Understand trivial dependencies.
- [ ] Understand full dependencies.
- [ ] Understand partial dependencies.
- [ ] Understand transitive dependencies.
- [ ] Calculate attribute closures.
- [ ] Apply Armstrong's axioms.

## Database design

- [ ] Identify entities and attributes.
- [ ] Design ER diagrams.
- [ ] Model one-to-one relationships.
- [ ] Model one-to-many relationships.
- [ ] Model many-to-many relationships.
- [ ] Identify database anomalies.
- [ ] Apply 1NF, 2NF and 3NF.
- [ ] Understand BCNF.
- [ ] Understand lossless decomposition.
- [ ] Understand dependency preservation.

## SQL foundations

- [ ] Understand DDL.
- [ ] Understand DML.
- [ ] Understand DQL as an educational grouping.
- [ ] Understand TCL.
- [ ] Translate relational operations into SQL.
- [ ] Implement a relational schema.

## Practical mastery

- [ ] Design the university database.
- [ ] Implement its tables.
- [ ] Add integrity constraints.
- [ ] Insert sample records.
- [ ] Execute relationship-based queries.
- [ ] Document design decisions.
- [ ] Explain why the schema is structured this way.

---

# 26. Knowledge Bridge — Module 03 🚀

We now understand how relational databases represent information and how to design their structures. 🧠

But there is another important question. 🤔

**When SQLite stores a value in a column, what does that value actually look like internally?** 🔬

For example:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT,
    marks REAL
);
```

What happens if we insert a number into a TEXT-affinity column? 🔢

Does SQLite have a dedicated Boolean storage class? 🤔

How does it represent dates? 📅

What exactly is type affinity? 🧠

How does NULL behave in comparisons? 🔍

These questions lead us to the next module. 🚀

## Next Module

**SQLite L1 — Module 03: SQLite Data Types, SQL Semantics and Query Engineering** 🐍

We will explore SQLite's dynamic type system, storage classes, type affinity, expressions, SQL behaviour and advanced querying. 🔬

---

# Final Thought ❤️

Database design is like designing the rules of a city. 🏙️

Keys identify the buildings, relationships connect different places, constraints enforce rules and normalisation prevents unnecessary duplication. 🧠

A badly designed database may work initially, but as the application grows, its design problems become expensive. ⚠️

**A good database engineer designs the structure before the data becomes difficult to manage.** 🚀
