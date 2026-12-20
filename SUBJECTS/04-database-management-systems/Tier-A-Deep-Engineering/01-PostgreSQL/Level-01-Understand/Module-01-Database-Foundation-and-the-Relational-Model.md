# 🐘 PostgreSQL L1 — Module 01: Database Foundations and the Relational Model

> 🧠 From understanding data to thinking like a database engineer.

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L1 — Understand  
**Module:** 01 — Database Foundations and the Relational Model  
**Difficulty:** Beginner → Intermediate → Engineering Foundations  

---

# 🌱 0. Before We Begin — A Small Challenge

Imagine your school has 5,000 students. 🏫

The school needs to remember every student's:

- Name.
- Roll number.
- Age.
- Department.
- Phone number.
- Attendance.
- Examination marks.
- Fee payments.

Now imagine the school principal asks you:

**"Build a system that stores all this information and lets us find any student's records whenever we need them."**

You open your laptop and create a text file:

```text
101 Aman 20 CSE 9876543210
102 Rahul 21 ECE 9876543211
103 Priya 20 IT 9876543212
```

Congratulations, you've created your first extremely primitive data-storage system. 😭

But now the principal asks:

1. 🔍 Find all CSE students.
2. 📊 Calculate the average age of students.
3. ✏️ Change a student's phone number.
4. 🔐 Prevent unauthorised people from viewing student records.
5. 🔗 Find all students enrolled in a particular course.
6. ⚡ Handle 100 people accessing the system simultaneously.
7. 💾 Recover the information if the computer crashes.

Suddenly, your little text file is having an existential crisis. 💀

This is exactly the kind of problem database systems are designed to solve.

Our objective in this module is to understand the foundations behind that solution.

---

# 🧠 PART 1 — UNDERSTANDING DATA

## 1.1 What Is Data?

Data consists of facts, observations, measurements, or symbols that can be recorded and processed.

For example:

```text
Aman
20
101
CSE
```

These values are data.

However, without context, we don't necessarily know what each value represents.

Consider this:

| Value | Meaning |
|---|---|
| Aman | Student name |
| 20 | Student age |
| 101 | Roll number |
| CSE | Department |

Now the values have meaning.

### 🧩 Visualise It: The Information Transformation Machine

```text
          RAW DATA
              │
              ▼
     ┌──────────────────┐
     │ Add Context      │
     │ Add Relationships│
     │ Add Meaning      │
     └──────────────────┘
              │
              ▼
         INFORMATION
```

💡 **Remember:** Data represents facts, while information is data interpreted within a meaningful context.

## 1.2 Data Is Not Always Text

A common beginner mistake is assuming that all data is text.

In reality, databases work with different kinds of values.

| Data category | Example | Typical database representation |
|---|---|---|
| Integer | 100 | INTEGER |
| Decimal | 98.75 | NUMERIC |
| Text | Aman | TEXT |
| Date | 2026-12-20 | DATE |
| Time | 10:30:00 | TIME |
| Boolean | TRUE | BOOLEAN |
| Structured document | JSON object | JSONB |
| Binary data | File bytes | BYTEA |

PostgreSQL supports many more data types, which we'll study in a later module.

### 🧠 Why Does Data Type Matter?

Imagine storing someone's age as text.

```text
"20"
"9"
"100"
```

These values look like numbers, but text and numbers behave differently.

For example, numeric sorting produces:

```text
9
20
100
```

Lexicographical text sorting can produce a different order:

```text
100
20
9
```

The database needs to understand what kind of information it is handling.

That is why data types matter.

---

# 📦 PART 2 — DATABASES AND DATABASE MANAGEMENT SYSTEMS

## 2.1 What Is a Database?

A database is an organised collection of related data stored so that it can be accessed, managed, and maintained.

Let's imagine a university database.

```text
              UNIVERSITY DATABASE
                       │
        ┌──────────────┼──────────────┐
        │              │              │
        ▼              ▼              ▼
     STUDENTS       TEACHERS        COURSES
        │              │              │
        ▼              ▼              ▼
     Records        Records         Records
```

A database provides a structured way of organising information.

## 2.2 What Is a DBMS?

A Database Management System is software that allows users and applications to create, access, modify, and manage databases.

Examples:

- PostgreSQL.
- MySQL.
- SQLite.
- Oracle Database.
- Microsoft SQL Server.
- MongoDB.

### 🏛️ The Library Analogy

Imagine a huge library.

| Library concept | Database concept |
|---|---|
| Books | Stored data |
| Book collection | Database |
| Library management system | DBMS |
| Librarian | Database administrator or management software, depending on the analogy |
| Searching the catalogue | Querying data |
| Restricted section | Access-controlled data |

The library contains books, but the management system controls how those books are organised and accessed.

Similarly, a database contains data, while the DBMS provides mechanisms to manage it.

## 2.3 Database vs DBMS vs Database Application

These are three different things.

| Component | Example | Responsibility |
|---|---|---|
| Database | University database | Stores university data |
| DBMS | PostgreSQL | Manages the database |
| Application | Student portal | Provides functionality to users |

Visualise the complete arrangement:

```text
        👤 STUDENT
             │
             ▼
      STUDENT PORTAL
        APPLICATION
             │
             ▼
       POSTGRESQL
           DBMS
             │
             ▼
       UNIVERSITY
         DATABASE
```

The application communicates with the DBMS, and the DBMS manages the database.

---

# 🧯 PART 3 — WHY NOT JUST USE FILES?

This is an important engineering question.

If files can store information, why do we need database systems?

Let's investigate.

## 3.1 The File-Based Approach

Suppose our university stores student information in three files.

```text
university/
│
├── students.txt
├── attendance.txt
└── fees.txt
```

The files might contain:

**students.txt**

```text
101,Aman,CSE
102,Rahul,ECE
103,Priya,IT
```

**attendance.txt**

```text
101,85
102,90
103,95
```

**fees.txt**

```text
101,PAID
102,PENDING
103,PAID
```

This arrangement works for a small demonstration.

But problems appear as the system grows.

## 3.2 Problem 1 — Data Redundancy

Data redundancy means unnecessary duplication of data.

Imagine the student's name and department are stored repeatedly in several files.

```text
students.txt
101,Aman,CSE

attendance.txt
101,Aman,CSE,85

fees.txt
101,Aman,CSE,PAID
```

The same information is repeated.

### 😵 Why Is This a Problem?

Suppose Aman changes his department from CSE to IT.

You must update every file containing his department.

If you forget one file, the system contains conflicting information.

A database design aims to reduce unnecessary duplication.

## 3.3 Problem 2 — Data Inconsistency

Data inconsistency occurs when different parts of a system contain conflicting representations of the same information.

Example:

| File | Student | Department |
|---|---|---|
| Students | Aman | CSE |
| Attendance | Aman | IT |
| Fees | Aman | CSE |

Which department does Aman actually belong to?

Your system doesn't know.

This is a serious data-quality problem.

## 3.4 Problem 3 — Difficult Data Retrieval

Suppose the principal asks:

"Find all students from CSE who have attendance above 80% and whose fees are paid."

With ordinary text files, your application must manually:

1. Read the student file.
2. Find CSE students.
3. Read the attendance file.
4. Match student identifiers.
5. Check attendance.
6. Read the fees file.
7. Match records again.
8. Produce the final result.

This is possible, but becomes complicated as data and requirements grow.

A relational database allows us to express such retrieval using SQL.

## 3.5 Problem 4 — Data Isolation

Different files may use different formats.

For example:

```text
students.csv
101,Aman,CSE
```

```json
{
  "student_id": 101,
  "attendance": 85
}
```

```text
101:PAID
```

Now the application must understand multiple formats and implement the relationships between them.

This increases complexity.

## 3.6 Problem 5 — Concurrent Access

Imagine two employees update the same student's record simultaneously.

Employee A changes the phone number.

Employee B changes the address.

If the application uses poorly coordinated file operations, one update might overwrite another.

This is called a lost-update problem in relevant concurrent-update scenarios.

Database systems provide transaction and concurrency-control mechanisms to manage these situations.

## 3.7 Problem 6 — Security

A file-based application might provide limited control over who can access individual records.

Database systems provide more sophisticated access-control mechanisms.

For example:

```text
ADMIN
  ├── Read all records
  ├── Insert records
  ├── Update records
  └── Delete records

TEACHER
  ├── Read student records
  ├── Update attendance
  └── View results

STUDENT
  ├── View own profile
  └── View own results
```

PostgreSQL supports roles and privileges to implement database-level access control.

Application-level authorisation is still necessary for many systems.

## 3.8 Problem 7 — Recovery

Suppose your application crashes during an important update.

How do you know whether the update was completed?

How do you recover the previous valid state?

Database systems provide transaction management, logging, and recovery mechanisms.

PostgreSQL uses Write-Ahead Logging to support crash recovery and durability.

We'll study these mechanisms at L3 and L5.

### 🎯 Comparison: Files vs DBMS

| Requirement | Basic file-based application | DBMS |
|---|---|---|
| Store information | Yes | Yes |
| Structured querying | Must be implemented | Built-in query capabilities |
| Relationships | Application-managed | Database constraints and queries |
| Concurrency control | Must be implemented | Built-in mechanisms |
| Transactions | Must be implemented | Transaction support |
| Access control | Depends on application and OS | Database-level privileges |
| Recovery | Must be implemented | Database recovery mechanisms |
| Scalability | Depends on implementation | Purpose-built management mechanisms |

💡 **Important:** Files are not bad, and databases are not always necessary.

Files are excellent for configuration, logs, documents, and many other workloads.

The engineering decision depends on the requirements.

---

# 🧬 PART 4 — UNDERSTANDING THE RELATIONAL MODEL

Now we reach the central topic of this module.

## 4.1 What Does Relational Mean?

The relational model is a mathematical model for organising and manipulating data.

It was introduced by Edgar F. Codd in 1970.

Its central idea is that data can be represented through relations.

A relation is commonly visualised as a table.

Consider:

| Roll No. | Name | Department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Priya | IT |

This is a tabular representation of a relation.

However, the relational model is more precise than simply saying "a table is a relation".

Let's understand its components.

## 4.2 Relation

A relation is a set of tuples defined over a collection of attributes.

In simple language, it is a mathematical representation of related data.

For example:

```text
STUDENT(
    Roll_No,
    Name,
    Department
)
```

The relation has three attributes.

Its tuples represent individual student records.

### 📐 Mathematical Perspective

Suppose we define three domains:

```text
D1 = Set of valid roll numbers
D2 = Set of valid student names
D3 = Set of valid department names
```

A relation can be viewed as a subset of the Cartesian product:

```text
R ⊆ D1 × D2 × D3
```

Don't panic. 😭

Let's decode this.

- `D1` represents possible roll numbers.
- `D2` represents possible names.
- `D3` represents possible department names.
- `×` represents the Cartesian product.
- `⊆` means subset.

The Cartesian product contains every possible combination of values from the specified domains.

A relation contains only the valid combinations representing the actual data.

### 🧠 Why Does This Matter?

Because the relational model has mathematical foundations.

SQL is not merely a way to write commands against spreadsheets.

It is a practical language for working with relational data and other database features.

---

# 📊 PART 5 — ANATOMY OF A RELATIONAL TABLE

Let's inspect a table carefully.

```text
                  STUDENTS
     ┌──────────┬─────────┬─────┬────────────┐
     │ Roll_No  │ Name    │ Age │ Department │
     ├──────────┼─────────┼─────┼────────────┤
     │ 101      │ Aman    │ 20  │ CSE        │
     │ 102      │ Rahul   │ 21  │ ECE        │
     │ 103      │ Priya   │ 20  │ IT         │
     └──────────┴─────────┴─────┴────────────┘
```

## 5.1 Attribute

An attribute represents a property of a relation.

In our table:

- Roll_No.
- Name.
- Age.
- Department.

These are attributes.

In an SQL table, they correspond to columns.

## 5.2 Tuple

A tuple is an individual record in a relation.

Example:

```text
(101, Aman, 20, CSE)
```

This tuple represents one student's data.

In an SQL table, a tuple corresponds to a row.

## 5.3 Domain

A domain is the set of permitted values associated with an attribute.

For example:

```text
Age Domain:
Positive integers within an application-defined range.
```

```text
Department Domain:
{CSE, ECE, IT, ME, CE}
```

A database can enforce domains through data types and constraints.

## 5.4 Degree

The degree of a relation is the number of attributes it contains.

Our table contains:

1. Roll_No.
2. Name.
3. Age.
4. Department.

Therefore:

```text
Degree = 4
```

## 5.5 Cardinality

The cardinality of a relation is the number of tuples it contains.

Our example contains three records.

Therefore:

```text
Cardinality = 3
```

### 🧠 Quick Memory Trick

```text
DEGREE      → Number of columns
CARDINALITY → Number of rows
```

### 🎓 AKTU Examination Example

Consider relation:

```text
EMPLOYEE(Emp_ID, Name, Salary, Department)
```

It contains 500 records.

Find:

- Degree = 4.
- Cardinality = 500.

This is a straightforward examination question, but understanding the terms is more important than memorising the answer.

---

# 🧪 PART 6 — PROPERTIES OF RELATIONS

A mathematical relation has properties that distinguish it from an arbitrary spreadsheet.

Let's understand them.

## 6.1 Unique Tuples

A relation is a set of tuples.

A set does not contain duplicate elements.

Therefore, a mathematical relation does not contain duplicate tuples.

Example:

```text
(101, Aman, CSE)
(102, Rahul, ECE)
(103, Priya, IT)
```

These are different tuples.

A mathematical relation does not contain the exact same tuple twice.

⚠️ SQL tables, however, can contain duplicate rows unless constraints or query semantics prevent them.

This is an important distinction between relational theory and practical SQL behaviour.

## 6.2 Order of Tuples Is Not Significant

In relational theory, tuples do not have a guaranteed order.

These two presentations represent the same relation:

```text
101 Aman
102 Rahul
103 Priya
```

```text
103 Priya
101 Aman
102 Rahul
```

The ordering differs, but the set of tuples is identical.

Similarly, an SQL query without `ORDER BY` does not guarantee a particular result order.

Use:

```sql
SELECT *
FROM students
ORDER BY roll_no;
```

when you need a defined ordering.

## 6.3 Order of Attributes Is Not Significant in Relational Theory

A relation is defined by its named attributes.

Changing their presentation order does not change the logical relationship if the attribute identities and corresponding values are preserved.

SQL table definitions do have a physical/logical column order in their schema representation, but applications should generally refer to columns by name rather than depending on implicit positions.

## 6.4 Atomic Values and First Normal Form

A classical relational model assumes values are atomic with respect to the chosen domains.

Consider:

| Roll No. | Name | Phone Numbers |
|---|---|---|
| 101 | Aman | 9876, 8765 |

This stores multiple phone numbers in one field.

A conventional relational design might instead use:

**STUDENTS**

| Roll No. | Name |
|---|---|
| 101 | Aman |

**STUDENT_PHONES**

| Roll No. | Phone |
|---|---|
| 101 | 9876 |
| 101 | 8765 |

This separates the repeated values into individual records.

The concept connects to First Normal Form, which we will study later.

⚠️ Atomicity is relative to the data model and intended operations.

PostgreSQL also supports arrays and JSON values, so it is not correct to assume that every PostgreSQL column must contain only a single simple scalar value.

---

# 🔑 PART 7 — KEYS: HOW DATABASES IDENTIFY RECORDS

Now imagine our university has two students named Rahul.

| Roll No. | Name | Department |
|---:|---|---|
| 101 | Rahul | CSE |
| 102 | Rahul | ECE |

If someone asks for Rahul's records, which Rahul do they mean?

A name alone is not necessarily sufficient to identify a student.

We need keys.

## 7.1 Super Key

A super key is a set of one or more attributes that uniquely identifies each tuple in a relation.

Consider:

```text
STUDENT(Roll_No, Email, Name)
```

Suppose both `Roll_No` and `Email` are individually unique.

Then these are super keys:

```text
{Roll_No}
{Email}
{Roll_No, Name}
{Email, Name}
{Roll_No, Email}
```

Why?

Because each set contains at least one attribute that uniquely identifies a record.

A super key may contain unnecessary attributes.

## 7.2 Candidate Key

A candidate key is a minimal super key.

Minimal means no attribute can be removed without losing the ability to uniquely identify records.

In our example:

```text
{Roll_No}
{Email}
```

Both are candidate keys.

But:

```text
{Roll_No, Name}
```

is not a candidate key because `Name` is unnecessary.

### 🧠 Visualise the Relationship

```text
             ALL SUPER KEYS
                   │
          Remove unnecessary
              attributes
                   │
                   ▼
             CANDIDATE KEYS
```

Every candidate key is a super key, but not every super key is a candidate key.

## 7.3 Primary Key

A primary key is the candidate key selected to identify records in a relation.

Suppose we select `Roll_No`.

```text
STUDENT
┌─────────┬────────┐
│ Roll_No │ Name   │
├─────────┼────────┤
│ 101     │ Rahul  │
│ 102     │ Rahul  │
└─────────┴────────┘
```

The primary key must uniquely identify each record.

In PostgreSQL:

```sql
CREATE TABLE students (
    roll_no INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);
```

PostgreSQL enforces primary-key uniqueness and non-nullability.

## 7.4 Alternate Key

Candidate keys that are not selected as the primary key are commonly called alternate keys.

Example:

```text
Candidate Keys:
{Roll_No}
{Email}
```

If `Roll_No` is selected as the primary key, `Email` is an alternate key.

In PostgreSQL, you can enforce the uniqueness of the alternate key:

```sql
CREATE TABLE students (
    roll_no INTEGER PRIMARY KEY,
    email TEXT UNIQUE,
    name TEXT NOT NULL
);
```

## 7.5 Foreign Key

A foreign key is an attribute or set of attributes that references a candidate key in another table, or in the same table.

Consider:

**DEPARTMENTS**

| Department_ID | Department_Name |
|---:|---|
| 1 | CSE |
| 2 | ECE |

**STUDENTS**

| Roll_No | Name | Department_ID |
|---:|---|---:|
| 101 | Aman | 1 |
| 102 | Rahul | 2 |
| 103 | Priya | 1 |

The `Department_ID` in `STUDENTS` references the department records.

```text
DEPARTMENTS                    STUDENTS
┌───────────────┐              ┌─────────┬───────────────┐
│ Department_ID │◀─────────────│ Dept_ID │ Roll_No       │
├───────────────┤              ├─────────┼───────────────┤
│ 1             │              │ 1       │ 101           │
│ 2             │              │ 2       │ 102           │
└───────────────┘              │ 1       │ 103           │
                               └─────────┴───────────────┘
```

The relationship is enforced using a foreign-key constraint.

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE students (
    roll_no INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(department_id)
);
```

Now the database can prevent a student from referencing a nonexistent department.

## 7.6 Composite Key

Sometimes one attribute is not sufficient to uniquely identify a record.

Consider a student-course registration table.

| Student_ID | Course_ID | Semester |
|---:|---:|---|
| 101 | 501 | 3 |
| 101 | 502 | 3 |
| 102 | 501 | 3 |

The combination of `Student_ID` and `Course_ID` may uniquely identify each registration, assuming a student can register for a particular course only once in this table.

This is a composite key.

```sql
CREATE TABLE registrations (
    student_id INTEGER,
    course_id INTEGER,
    semester INTEGER,
    PRIMARY KEY (student_id, course_id)
);
```

### 🔥 Key Comparison Table

| Key | Meaning |
|---|---|
| Super Key | Any attribute set that uniquely identifies a tuple |
| Candidate Key | Minimal super key |
| Primary Key | Selected candidate key |
| Alternate Key | Candidate key not selected as primary |
| Foreign Key | Attribute set referencing a key in another relation |
| Composite Key | Key consisting of multiple attributes |

---

# 🔗 PART 8 — RELATIONSHIPS BETWEEN TABLES

Real-world information is connected.

A student belongs to a department.

A teacher teaches courses.

A student registers for courses.

A course may have multiple students.

These connections are called relationships.

## 8.1 One-to-One Relationship

One record in Table A is associated with at most one record in Table B, and vice versa, under the defined relationship.

Example:

```text
PERSON                    PASSPORT
┌──────────┐              ┌──────────────┐
│ Person_ID│─────────────▶│ Passport_ID  │
└──────────┘              └──────────────┘
```

A simplified example is a person-to-passport relationship.

The actual business rules may allow a person to have no passport, but the one-to-one constraint still governs the relationship.

## 8.2 One-to-Many Relationship

One record in Table A can be associated with multiple records in Table B.

Example:

```text
         DEPARTMENT
              │
      ┌───────┼───────┐
      │       │       │
      ▼       ▼       ▼
   STUDENT STUDENT STUDENT
```

One department can contain many students.

A foreign key in the student table can represent this relationship.

## 8.3 Many-to-Many Relationship

Many records in Table A can be associated with many records in Table B.

Example:

```text
       STUDENTS              COURSES
          │                    │
          │                    │
          └──── REGISTRATION ──┘
```

One student can register for multiple courses.

One course can have multiple students.

We commonly represent this using an associative or junction table.

**STUDENTS**

| Student_ID | Name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |

**COURSES**

| Course_ID | Course_Name |
|---:|---|
| 501 | DBMS |
| 502 | Operating Systems |

**REGISTRATIONS**

| Student_ID | Course_ID |
|---:|---:|
| 101 | 501 |
| 101 | 502 |
| 102 | 501 |

Visualise:

```text
STUDENTS
   │
   │ One-to-Many
   ▼
REGISTRATIONS
   ▲
   │ Many-to-One
   │
COURSES
```

### 🧠 Important Concept

A many-to-many relationship is commonly implemented using two one-to-many relationships connected through a junction table.

This is a foundational database-design pattern.

---

# 🧮 PART 9 — RELATIONAL ALGEBRA: THE MATHEMATICAL FOUNDATION OF QUERIES

Now we move into a concept that connects database theory, AKTU examinations, GATE, and SQL.

Relational algebra is a procedural query language based on operations over relations.

It provides mathematical foundations for retrieving and transforming relational data.

Let's understand the major operators.

## 9.1 Selection — σ

Selection chooses tuples that satisfy a condition.

Imagine:

**STUDENTS**

| Roll_No | Name | Department |
|---:|---|---|
| 101 | Aman | CSE |
| 102 | Rahul | ECE |
| 103 | Priya | CSE |

We want only CSE students.

Relational algebra:

```text
σ Department = 'CSE' (STUDENTS)
```

Result:

| Roll_No | Name | Department |
|---:|---|---|
| 101 | Aman | CSE |
| 103 | Priya | CSE |

### SQL Equivalent

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

**Remember:** Selection chooses rows.

## 9.2 Projection — π

Projection chooses particular attributes.

Suppose we need only student names.

Relational algebra:

```text
π Name (STUDENTS)
```

Result:

| Name |
|---|
| Aman |
| Rahul |
| Priya |

### SQL Equivalent

```sql
SELECT name
FROM students;
```

**Remember:** Projection chooses columns.

⚠️ Classical relational projection removes duplicate tuples, whereas SQL's ordinary `SELECT` can preserve duplicates unless `DISTINCT` is specified.

## 9.3 Union — ∪

Union combines tuples from two compatible relations.

```text
CSE_STUDENTS ∪ ECE_STUDENTS
```

For classical union, the relations must be union-compatible.

That means they must have compatible structures and corresponding domains.

### SQL Equivalent

```sql
SELECT name FROM cse_students
UNION
SELECT name FROM ece_students;
```

SQL `UNION` removes duplicate result rows.

`UNION ALL` preserves duplicates.

## 9.4 Set Difference — −

Set difference returns tuples present in the first relation but not in the second.

```text
A − B
```

Example:

```text
REGISTERED_STUDENTS − EXAM_ATTENDED_STUDENTS
```

This identifies students registered for the exam but not present in the attendance relation.

### SQL Equivalent

```sql
SELECT student_id FROM registered_students
EXCEPT
SELECT student_id FROM exam_attended_students;
```

## 9.5 Cartesian Product — ×

The Cartesian product combines every tuple from one relation with every tuple from another relation.

Suppose:

**A**

| ID |
|---:|
| 1 |
| 2 |

**B**

| Subject |
|---|
| DBMS |
| OS |

Then:

```text
A × B
```

produces:

| ID | Subject |
|---:|---|
| 1 | DBMS |
| 1 | OS |
| 2 | DBMS |
| 2 | OS |

If relation A has 2 tuples and relation B has 2 tuples:

```text
Result cardinality = 2 × 2 = 4
```

### SQL Equivalent

```sql
SELECT *
FROM A
CROSS JOIN B;
```

## 9.6 Rename — ρ

Rename changes the name of a relation or its attributes in relational algebra.

For example:

```text
ρ STUDENT_INFO (STUDENTS)
```

This represents the relation under a different name.

In SQL, aliases provide similar naming convenience:

```sql
SELECT s.name
FROM students AS s;
```

## 9.7 Join — ⋈

A join combines related tuples from multiple relations.

Suppose:

**STUDENTS**

| Student_ID | Name | Department_ID |
|---:|---|---:|
| 101 | Aman | 1 |
| 102 | Rahul | 2 |

**DEPARTMENTS**

| Department_ID | Department_Name |
|---:|---|
| 1 | CSE |
| 2 | ECE |

We want student names with their department names.

Relational algebra:

```text
STUDENTS ⋈ STUDENTS.Department_ID =
DEPARTMENTS.Department_ID DEPARTMENTS
```

SQL:

```sql
SELECT
    s.name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON s.department_id = d.department_id;
```

Result:

| Name | Department_Name |
|---|---|
| Aman | CSE |
| Rahul | ECE |

### 🧠 Relational Algebra Memory Map

```text
             RELATIONAL ALGEBRA
                     │
       ┌─────────────┼─────────────┐
       │             │             │
       ▼             ▼             ▼
   SELECTION      PROJECTION      UNION
      σ               π             ∪
       │             │             │
    Choose         Choose       Combine
     rows          columns       results
       │             │             │
       └─────────────┼─────────────┘
                     │
           ┌─────────┴─────────┐
           │                   │
           ▼                   ▼
       PRODUCT                JOIN
          ×                    ⋈
```

---

# 🧠 PART 10 — RELATIONAL ALGEBRA VS SQL

These concepts are related, but not identical.

| Relational algebra | SQL |
|---|---|
| Mathematical query language | Practical database query language |
| Based on set operations | Supports set and bag-oriented behaviour |
| Selection uses σ | WHERE |
| Projection uses π | SELECT column list |
| Union uses ∪ | UNION |
| Difference uses − | EXCEPT |
| Cartesian product uses × | CROSS JOIN |
| Join uses ⋈ | JOIN |

### 🧪 Mini Challenge

Given:

```text
STUDENTS(Roll_No, Name, Department, Age)
```

Write the relational algebra expression and SQL query for:

**Find the names of students older than 19.**

Relational algebra:

```text
π Name (σ Age > 19 (STUDENTS))
```

SQL:

```sql
SELECT name
FROM students
WHERE age > 19;
```

Notice the order of operations in the relational algebra expression.

First, we select qualifying students.

Then, we project their names.

---

# 🧬 PART 11 — INTEGRITY CONSTRAINTS

A database should not blindly accept every value.

Imagine a student table contains:

| Roll_No | Age |
|---:|---:|
| 101 | 20 |
| 102 | -5 |
| 103 | 500 |

These values might be technically representable as integers, but they violate reasonable application rules.

Integrity constraints help protect the validity of data.

## 11.1 Domain Constraint

A domain constraint controls which values are valid for an attribute.

For example, age must be a positive integer within an application-defined range.

```sql
CREATE TABLE students (
    roll_no INTEGER PRIMARY KEY,
    age INTEGER CHECK (age BETWEEN 1 AND 120)
);
```

## 11.2 Entity Integrity

The entity-integrity principle states that primary-key values cannot be NULL.

Why?

Because a primary key must identify a record.

A missing identifier cannot fulfil that responsibility.

PostgreSQL enforces this rule for primary keys.

## 11.3 Referential Integrity

Referential integrity ensures that foreign-key references satisfy the declared relationship.

Example:

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE students (
    roll_no INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id)
);
```

If department ID 999 does not exist, inserting a student referencing it will fail under the default foreign-key behaviour.

## 11.4 NOT NULL Constraint

Prevents a column from containing NULL.

```sql
name TEXT NOT NULL
```

## 11.5 UNIQUE Constraint

Ensures that values in a column or column combination satisfy uniqueness rules.

```sql
email TEXT UNIQUE
```

## 11.6 CHECK Constraint

Ensures that a Boolean condition is satisfied.

```sql
age INTEGER CHECK (age >= 18)
```

## 11.7 DEFAULT Constraint

Provides a default value when an insert does not supply one.

```sql
status TEXT DEFAULT 'ACTIVE'
```

### 🛡️ The Integrity Shield

```text
          INSERT / UPDATE
                 │
                 ▼
        ┌─────────────────┐
        │ Constraint      │
        │ Validation      │
        └────────┬────────┘
                 │
          ┌──────┴──────┐
          │             │
          ▼             ▼
       VALID         INVALID
          │             │
          ▼             ▼
       ACCEPT        REJECT
```

Constraints help move data validation closer to the database.

Application validation is still useful, but critical integrity rules should not depend solely on application code.

---

# 🔬 PART 12 — NULL: THE VALUE THAT IS NOT REALLY A VALUE

This topic deserves special attention.

Imagine:

| Student | Phone |
|---|---|
| Aman | 9876543210 |
| Rahul | NULL |
| Priya | 8765432100 |

What does NULL mean?

It represents a missing or unknown value in SQL's data model.

It does not mean:

- Zero.
- Empty string.
- False.
- A literal word "NULL".

### 🧠 Visualise NULL

```text
        PHONE NUMBER
             │
      ┌──────┴──────┐
      │             │
      ▼             ▼
   KNOWN          UNKNOWN
      │             │
      ▼             ▼
   9876543210      NULL
```

## 12.1 Why Does NULL Exist?

Sometimes we simply don't know a value.

For example:

- The user has not supplied a phone number.
- A delivery date is not yet known.
- A measurement was not recorded.

## 12.2 Why Is NULL Special?

Consider:

```sql
SELECT *
FROM students
WHERE phone = NULL;
```

This is not the correct way to test for NULL.

SQL uses three-valued logic.

The result of many comparisons involving NULL is UNKNOWN rather than TRUE or FALSE.

Use:

```sql
SELECT *
FROM students
WHERE phone IS NULL;
```

To find known phone numbers:

```sql
SELECT *
FROM students
WHERE phone IS NOT NULL;
```

### 🎯 Remember

```text
NULL ≠ 0
NULL ≠ ''
NULL ≠ FALSE
NULL ≠ 'NULL'
```

This concept becomes particularly important in joins, filtering, constraints, and query logic.

---

# 🏗️ PART 13 — FROM RELATIONAL THEORY TO POSTGRESQL

Now let's connect the theory with the technology we are learning.

PostgreSQL implements relational database concepts through SQL and database objects.

Consider this theoretical relation:

```text
STUDENT(Roll_No, Name, Department)
```

Its PostgreSQL implementation might be:

```sql
CREATE TABLE students (
    roll_no INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    department TEXT NOT NULL
);
```

Insert records:

```sql
INSERT INTO students
    (roll_no, name, department)
VALUES
    (101, 'Aman', 'CSE'),
    (102, 'Rahul', 'ECE'),
    (103, 'Priya', 'IT');
```

Retrieve records:

```sql
SELECT *
FROM students;
```

Find CSE students:

```sql
SELECT *
FROM students
WHERE department = 'CSE';
```

Find only names:

```sql
SELECT name
FROM students;
```

Sort students:

```sql
SELECT *
FROM students
ORDER BY roll_no;
```

PostgreSQL lets us translate database requirements into executable SQL.

However, SQL is not a direct copy of classical relational algebra.

SQL has additional features, NULL semantics, duplicate-preserving behaviour in many operations, and implementation-specific capabilities.

Understanding this distinction is important for advanced DBMS study.

---

# 🧪 PART 14 — PRACTICAL LAB 01: DESIGN YOUR FIRST RELATIONAL DATABASE

Now stop reading for a moment.

We're going to design something.

## 🎯 Problem Statement

Build the conceptual database design for a small university.

The university wants to maintain:

- Students.
- Departments.
- Courses.
- Teachers.
- Course registrations.

## Step 1 — Identify Entities

An entity represents a distinguishable real-world object or concept about which we want to store information.

Our entities:

```text
STUDENT
DEPARTMENT
COURSE
TEACHER
REGISTRATION
```

## Step 2 — Identify Attributes

**STUDENT**

```text
Student_ID
Name
Email
Date_Of_Birth
Department_ID
```

**DEPARTMENT**

```text
Department_ID
Department_Name
```

**COURSE**

```text
Course_ID
Course_Name
Credits
Department_ID
Teacher_ID
```

**TEACHER**

```text
Teacher_ID
Teacher_Name
Email
```

**REGISTRATION**

```text
Student_ID
Course_ID
Semester
Registration_Date
```

## Step 3 — Identify Primary Keys

| Entity | Primary key |
|---|---|
| STUDENT | Student_ID |
| DEPARTMENT | Department_ID |
| COURSE | Course_ID |
| TEACHER | Teacher_ID |
| REGISTRATION | Student_ID + Course_ID, under the stated uniqueness assumption |

## Step 4 — Identify Foreign Keys

| Table | Foreign key | References |
|---|---|---|
| STUDENT | Department_ID | DEPARTMENT |
| COURSE | Department_ID | DEPARTMENT |
| COURSE | Teacher_ID | TEACHER |
| REGISTRATION | Student_ID | STUDENT |
| REGISTRATION | Course_ID | COURSE |

## Step 5 — Understand Relationships

```text
                 DEPARTMENT
                  /      \
                 /        \
                ▼          ▼
            STUDENTS     COURSES
                ▲          ▲
                │          │
                └────┬─────┘
                     │
               REGISTRATIONS

              TEACHER
                  │
                  ▼
                COURSES
```

This is a simplified conceptual diagram.

The exact cardinalities and business rules must be defined before implementing the schema.

## Step 6 — Write PostgreSQL DDL

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

CREATE TABLE teachers (
    teacher_id INTEGER PRIMARY KEY,
    teacher_name TEXT NOT NULL,
    email TEXT UNIQUE
);

CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    date_of_birth DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL,
    credits INTEGER CHECK (credits > 0),
    department_id INTEGER REFERENCES departments(department_id),
    teacher_id INTEGER REFERENCES teachers(teacher_id)
);

CREATE TABLE registrations (
    student_id INTEGER REFERENCES students(student_id),
    course_id INTEGER REFERENCES courses(course_id),
    semester INTEGER NOT NULL CHECK (semester > 0),
    registration_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (student_id, course_id)
);
```

This is a foundational schema, not a complete production university design.

For example, a production system might need academic-year information, course sections, repeated registrations, registration status, and more sophisticated constraints.

### 🏆 Lab Completion Criteria

You should be able to:

- Explain every table.
- Explain every column.
- Identify primary keys.
- Identify foreign keys.
- Explain each relationship.
- Explain why the registration table exists.
- Identify at least three possible integrity constraints.
- Explain one limitation of the current design.

---

# 🎓 PART 15 — AKTU AND GATE CONNECTION

This module supports important foundational concepts in DBMS.

## AKTU-Oriented Topics

| Topic | Typical examination expectation |
|---|---|
| Database and DBMS | Definitions and differences |
| Relational model | Explain relation, tuple, attribute |
| Degree and cardinality | Numerical or conceptual questions |
| Keys | Explain different types of keys |
| Integrity constraints | Definitions and examples |
| Relational algebra | Solve expressions |
| Selection and projection | Perform relational operations |
| Union and difference | Apply set operations |
| Joins | Explain and solve relational queries |
| NULL | Explain missing-value behaviour |

## GATE-Oriented Topics

For GATE, focus particularly on:

- Candidate-key identification.
- Super-key identification.
- Functional dependencies.
- Relational algebra expressions.
- Set operations.
- Join cardinality.
- NULL behaviour.
- Relational schema reasoning.
- Query equivalence.
- Constraint-based problem solving.

### 🧠 Important Academic Note

This module establishes the foundation.

Functional dependencies, normalisation, relational calculus, and more advanced relational algebra deserve dedicated modules rather than being rushed into one lesson.

---

# 🏭 PART 16 — INDUSTRY ENGINEERING CHALLENGES

Now let's think beyond examinations.

## Challenge 1 — Duplicate Student Records

The university has accidentally created:

```text
101, Aman, aman@gmail.com
102, Aman, aman@gmail.com
```

Questions:

- Is this necessarily an invalid design?
- Should email be unique?
- Can two people share an email address?
- What business rule should determine uniqueness?

**Engineering lesson:** Constraints should represent real business rules, not arbitrary assumptions.

## Challenge 2 — Missing Department

A student references department ID 999, but that department does not exist.

**Engineering solution:** Use referential integrity through a foreign-key constraint.

## Challenge 3 — Changing a Department Name

The university changes "Computer Science" to "Computer Science and Engineering".

If department names are repeated across many student records, updating all of them becomes difficult.

**Engineering lesson:** Separate entities and reference them using keys where appropriate.

## Challenge 4 — Two Users Registering Simultaneously

A course has only one remaining seat.

Two students attempt to register simultaneously.

Both requests may initially observe that one seat remains.

**Engineering question:** How can the system prevent overbooking?

Potential solutions involve transactions, constraints, appropriate locking, and carefully designed concurrency control.

We'll investigate these topics in later modules.

---

# 🧠 PART 17 — ACTIVE RECALL: TEST YOUR UNDERSTANDING

Don't immediately search for the answers.

Try explaining every question aloud.

## Level 1 — Foundation

1. What is data?
2. What is information?
3. What is a database?
4. What is a DBMS?
5. What is the difference between a database and a DBMS?
6. Why do applications need persistent storage?

## Level 2 — Relational Model

7. What is a relation?
8. What is an attribute?
9. What is a tuple?
10. What is a domain?
11. What is the degree of a relation?
12. What is its cardinality?
13. Why is a mathematical relation different from an arbitrary spreadsheet?

## Level 3 — Keys

14. What is a super key?
15. What is a candidate key?
16. What is a primary key?
17. What is an alternate key?
18. What is a foreign key?
19. What is a composite key?
20. Can a table have multiple candidate keys?

## Level 4 — Relationships

21. Explain one-to-one relationships.
22. Explain one-to-many relationships.
23. Explain many-to-many relationships.
24. Why do we use junction tables?
25. How do foreign keys represent relationships?

## Level 5 — Relational Algebra

26. What does selection do?
27. What does projection do?
28. Explain union.
29. Explain set difference.
30. Explain Cartesian product.
31. What is a join?
32. How does relational algebra connect with SQL?

## Level 6 — Engineering

33. What is data redundancy?
34. What is data inconsistency?
35. Why is concurrent access difficult?
36. What is referential integrity?
37. Why do we use constraints?
38. Why is NULL different from zero?
39. Why should a database schema reflect business rules?
40. Why is SQL not identical to classical relational algebra?

---

# 🧩 PART 18 — ENGINEERING THINKING EXERCISES

These exercises are deliberately different from ordinary textbook questions.

## Exercise A — Find the Design Mistake

Consider:

| Student_ID | Name | Course_1 | Course_2 | Course_3 |
|---:|---|---|---|---|
| 101 | Aman | DBMS | OS | CN |
| 102 | Rahul | DBMS | CN | NULL |

Identify at least three problems with this design.

Think about:

- Repeating groups.
- Adding a fourth course.
- Searching for students registered in OS.
- Updating course information.
- Representing a variable number of registrations.

## Exercise B — Design a Better Structure

Propose a design using:

```text
STUDENTS
COURSES
REGISTRATIONS
```

Explain the relationships and keys.

## Exercise C — Find Candidate Keys

Consider:

```text
EMPLOYEE(
    Employee_ID,
    Email,
    Name,
    Department
)
```

Assume:

- Employee_ID is unique.
- Email is unique.
- Name is not unique.
- Department is not unique.

Identify:

1. Candidate keys.
2. One possible primary key.
3. One alternate key.
4. Two super keys that are not candidate keys.

## Exercise D — Relational Algebra

Given:

```text
EMPLOYEE(Emp_ID, Name, Salary, Department)
```

Write relational algebra expressions for:

1. Find employees earning more than 50,000.
2. Find only employee names.
3. Find employees in the CSE department.
4. Find names of CSE employees earning more than 50,000.

## Exercise E — SQL Translation

Translate Exercise D into PostgreSQL SQL queries.

---

# 🏆 PART 19 — MODULE MASTERY REQUIREMENTS

Reading this document is not sufficient to complete the module.

You must demonstrate that you can apply the concepts.

| Competency | Required evidence |
|---|---|
| Data fundamentals | Explain data and information with examples |
| Database foundations | Differentiate database, DBMS, and application |
| Relational model | Explain relation, tuple, attribute, domain |
| Relational structure | Calculate degree and cardinality |
| Keys | Identify candidate, primary, foreign, and composite keys |
| Relationships | Model all three major relationship types |
| Relational algebra | Solve selection, projection, union, difference, product, and join |
| Integrity | Design appropriate constraints |
| PostgreSQL connection | Translate relational concepts into basic SQL |
| Engineering thinking | Diagnose flawed database designs |

### Completion Standard

You should be able to design a small relational database from a written problem statement without blindly copying a tutorial.

You should also be able to explain why you selected each key, relationship, and constraint.

---

# 🔗 PART 20 — KNOWLEDGE BRIDGE TO THE NEXT MODULE

Let's connect everything we learned.

```text
               DATA
                 │
                 ▼
              DATABASE
                 │
                 ▼
               DBMS
                 │
                 ▼
          RELATIONAL MODEL
                 │
                 ▼
        TABLES AND ATTRIBUTES
                 │
                 ▼
            KEYS AND
           RELATIONSHIPS
                 │
                 ▼
         RELATIONAL ALGEBRA
                 │
                 ▼
        INTEGRITY CONSTRAINTS
                 │
                 ▼
          POSTGRESQL SQL
```

Now we know how relational data is structured.

But we haven't yet answered some important questions.

- How do we decide which tables should exist?
- How do we identify functional dependencies?
- Why does repeated information create anomalies?
- How can we design schemas that reduce unnecessary redundancy?
- What exactly are 1NF, 2NF, 3NF, and BCNF?
- How do we determine whether a decomposition is lossless?

These questions lead us to the next module.

## ➡️ Next Module

**PostgreSQL L1 — Module 02: Relational Database Design, Functional Dependencies and Normalisation** 🧬

We'll investigate how professional engineers transform messy real-world data into well-structured relational schemas.

---

# 💙 FINAL MESSAGE

If you understood this module, you've taken a significant step.

You are no longer looking at a database as just a place where rows and columns live.

You now understand that relational databases have mathematical foundations, logical structures, identifiers, relationships, and integrity rules.

And here's a little secret. 😎

**A good database engineer does not start by writing SQL.**

They start by understanding the problem, identifying the data, discovering relationships, defining constraints, and designing a structure that correctly represents reality.

SQL comes after that.

Keep that mindset, and you'll be building systems rather than merely writing database commands. 🐘🚀
