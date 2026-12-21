# 🧠 APACHE CASSANDRA — LEVEL 01
# MODULE 01: DATABASE AND DISTRIBUTED SYSTEMS FOUNDATIONS

### 🌱 From Zero Knowledge to Distributed Systems Thinking

![Level](https://img.shields.io/badge/Level-01%20Understand-blue)
![Module](https://img.shields.io/badge/Module-01-purple)
![Difficulty](https://img.shields.io/badge/Difficulty-Beginner%20to%20Intermediate-green)
![Focus](https://img.shields.io/badge/Focus-Database%20%7C%20Distributed%20Systems-orange)

> 💡 **Our mission:** Understand how computers store, organise, manage, distribute and retrieve information — and discover why distributed databases like Apache Cassandra exist.

---

# 💌 00. A Message Before We Begin

Hey future engineer! 👋🏻

Welcome to Module 01.

Imagine karo tum ek application develop kar rahe ho.

Application mein users hain, profiles hain, messages hain, photos hain, transactions hain aur thousands of other records hain.

Ab ek simple question:

**Ye saara data store kahan hoga?** 🤔

Kya tum har user's information ek separate text file mein save karoge?

Kya tum manually har file search karoge?

Kya tum ek computer par millions of records store karoge?

Aur agar woh computer suddenly band ho gaya toh?

💀 Congratulations! Tumhari application ka data-access system ab serious trouble mein hai.

Yahi problems solve karne ke liye database systems develop hue.

Lekin story yahin finish nahi hoti.

Jab applications millions of users tak pahunchti hain, ek single database server bhi insufficient ho sakta hai.

Tab distributed systems ki need arise hoti hai.

Aur eventually hum Apache Cassandra tak pahunchte hain.

```text
         🧑‍💻 APPLICATION
                |
                ▼
          📦 DATA STORAGE
                |
                ▼
          🗄️ DATABASE
                |
                ▼
       🌐 DISTRIBUTED SYSTEM
                |
                ▼
       🏛️ APACHE CASSANDRA
```

Is module mein hum is complete journey ko samjhenge.

**No assumptions. No blind memorisation. No skipping fundamentals.**

---

# 🎯 01. Module Learning Objectives

Module complete hone ke baad tum:

### Database Knowledge

- Data aur information mein difference explain kar sakoge.
- Database aur DBMS samajh sakoge.
- File system aur database compare kar sakoge.
- Different database models identify kar sakoge.
- SQL aur NoSQL ka difference explain kar sakoge.

### Computer Systems Knowledge

- Client-server architecture understand kar sakoge.
- Server, client aur node ka meaning samajh sakoge.
- Computer networks ka database systems mein role explain kar sakoge.
- Centralised aur distributed architecture compare kar sakoge.

### Distributed Systems Knowledge

- Distributed computing understand kar sakoge.
- Horizontal aur vertical scaling compare kar sakoge.
- Replication aur partitioning ke fundamentals samajh sakoge.
- Availability, reliability aur fault tolerance differentiate kar sakoge.
- CAP theorem ki foundational understanding develop kar sakoge.

### Cassandra Readiness

- Apache Cassandra ki need explain kar sakoge.
- Cassandra ke strengths aur limitations identify kar sakoge.
- Cassandra ko other database categories se compare kar sakoge.
- Cassandra ke architecture ko samajhne ke liye required foundation build kar loge.

---

# 🗺️ 02. Complete Module Learning Map

Hum random topics nahi padhenge.

Har concept previous concept par build hoga.

```text
                  🧠 MODULE 01
                       |
                       ▼
                WHAT IS DATA?
                       |
                       ▼
               WHAT IS DATABASE?
                       |
                       ▼
                WHAT IS DBMS?
                       |
                       ▼
              DATABASE MODELS
                       |
                       ▼
                 SQL vs NoSQL
                       |
                       ▼
              COMPUTER SYSTEMS
                       |
                       ▼
              CLIENT-SERVER MODEL
                       |
                       ▼
             DISTRIBUTED COMPUTING
                       |
                       ▼
             DISTRIBUTED DATABASES
                       |
                       ▼
                CAP THEOREM
                       |
                       ▼
              WHY CASSANDRA?
                       |
                       ▼
                  🏆 CAPSTONE
```

## 📚 Topic Index

| Section | Topic |
|---|---|
| 01 | Understanding Data and Information |
| 02 | Understanding Databases |
| 03 | File Systems vs Databases |
| 04 | DBMS and Its Responsibilities |
| 05 | Database Models |
| 06 | SQL and NoSQL |
| 07 | Database Architecture |
| 08 | Client-Server Architecture |
| 09 | Computer Networks and Communication |
| 10 | Distributed Computing |
| 11 | Centralised vs Distributed Systems |
| 12 | Scaling: Vertical and Horizontal |
| 13 | Distributed Database Fundamentals |
| 14 | Partitioning and Replication |
| 15 | Availability, Reliability and Fault Tolerance |
| 16 | CAP Theorem |
| 17 | Distributed Database Use Cases |
| 18 | Introduction to Apache Cassandra |
| 19 | Engineering Case Studies |
| 20 | Practical Labs and Capstone Project |

---

# 🧩 PART 01 — UNDERSTANDING DATA

# 03. What Is Data?

Let's start with the smallest building block.

**Data means raw facts, values or observations.**

For example:

```text
Aman
20
CSE
85
Varanasi
```

Ye sab data hai.

Lekin kya tumhe pata hai ki 85 kis cheez ka score hai?

Kis student ka age 20 hai?

CSE department mein kitne students hain?

Not yet.

Because data ko context nahi diya gaya hai.

### 🧠 Visualise It

Imagine karo tumhare paas ek box hai.

Us box mein random numbers, names aur symbols pade hain.

```text
       📦 DATA BOX

       20
       Aman
       85
       CSE
       2026
       91
```

Tumhare paas information hai, lekin organised meaning nahi.

Ab in values ko context dete hain.

```text
Name       : Aman
Age        : 20
Department : CSE
Marks      : 85
Year       : 2026
```

Ab data meaningful ho gaya.

### Technical Definition

Data is a collection of raw facts, values, observations or symbols that can be stored and processed by a computer.

### Real-World Examples

| Domain | Example of Data |
|---|---|
| Education | Student name, roll number, marks |
| Banking | Account number, transaction amount |
| Healthcare | Patient ID, temperature, test results |
| E-commerce | Product ID, price, quantity |
| Social Media | User ID, post text, likes |
| IoT | Sensor readings, timestamps |

### 🧪 Mini Challenge

Identify which of these are data:

1. 101
2. Aman
3. 45.6
4. True
5. 2026-12-21

**Answer:** All five are possible data values.

A computer can represent information using numbers, characters, Boolean values, timestamps and many other formats.

---

# 04. What Is Information?

Data becomes information when it is organised, interpreted or processed in a meaningful context.

Example:

Raw data:

```text
75
85
90
```

Information:

```text
Student marks:
Mathematics = 75
Science     = 85
Computer    = 90

Total       = 250
Average     = 83.33
```

Now we understand what the values represent.

### 🔬 Data Transformation

```text
     RAW DATA
        |
        ▼
   PROCESSING
        |
        ▼
   ORGANISATION
        |
        ▼
   MEANINGFUL
   INFORMATION
```

### Data vs Information

| Data | Information |
|---|---|
| Raw facts | Processed or interpreted facts |
| May lack context | Has meaningful context |
| Input to processing | Often output of processing |
| Example: 85 | Example: Student scored 85 marks |

### Important Engineering Connection

Applications collect data.

Databases store and manage data.

Application logic processes data.

Users consume meaningful information.

For example:

```text
Student enters marks
        |
        ▼
Application receives data
        |
        ▼
Database stores records
        |
        ▼
Application calculates average
        |
        ▼
Student sees result
```

A database does not automatically understand the real-world meaning of every value.

The application and database schema together give stored values structure and meaning.

---

# 05. Types of Data

Every piece of information is not stored in the same format.

Let's understand three major categories.

## 5.1 Structured Data

Structured data follows a predefined organisation.

Usually, it can be represented using rows and columns.

Example:

| Student ID | Name | Department | Marks |
|---|---|---|---:|
| 101 | Aman | CSE | 85 |
| 102 | Riya | IT | 91 |
| 103 | Rahul | ECE | 78 |

Notice something?

Every record follows the same structure.

```text
STUDENT TABLE

┌────────────┬────────┬────────────┬───────┐
│ Student ID │ Name   │ Department │ Marks │
├────────────┼────────┼────────────┼───────┤
│ 101        │ Aman   │ CSE        │ 85    │
│ 102        │ Riya   │ IT         │ 91    │
│ 103        │ Rahul  │ ECE        │ 78    │
└────────────┴────────┴────────────┴───────┘
```

Common examples:

- Banking records.
- Employee information.
- Student databases.
- Inventory records.
- Transaction tables.

Relational databases are commonly used for structured data.

## 5.2 Semi-Structured Data

Semi-structured data does not necessarily follow a fixed table structure.

However, it contains labels, keys, tags or other organisational information.

Example: JSON.

```json
{
  "student_id": 101,
  "name": "Aman",
  "department": "CSE",
  "skills": [
    "Python",
    "Java",
    "C++"
  ]
}
```

Notice:

- Every field has a key.
- Values have different data types.
- Some records may contain additional fields.
- Nested structures are possible.

Common examples:

- JSON documents.
- XML documents.
- Application logs.
- API responses.

## 5.3 Unstructured Data

Unstructured data does not follow a predefined tabular structure.

Examples:

- Images.
- Videos.
- Audio recordings.
- PDFs.
- Free-form documents.

Imagine an image uploaded to a social media application.

The actual image content is not a normal row of text values.

It may be stored in object storage, while its metadata is stored in a database.

### 🧠 Data Type Comparison

| Type | Organisation | Example |
|---|---|---|
| Structured | Fixed schema | Relational table |
| Semi-structured | Flexible organisation | JSON |
| Unstructured | No fixed tabular structure | Image or video |

### 💡 Engineering Insight

A single application can use all three data types.

Example: Instagram-like application.

```text
SOCIAL MEDIA APPLICATION
         |
    ┌────┼───────────┐
    |    |           |
    ▼    ▼           ▼
 USERS  POSTS      MEDIA
 TABLE  JSON       IMAGES
    |    |           |
    └────┼───────────┘
         |
      METADATA
```

Database architecture depends on what data is stored and how the application accesses it.

---

# 🧩 PART 02 — UNDERSTANDING DATABASES

# 06. What Is a Database?

Let's use a school example.

Imagine a school with 2,000 students.

Every student has:

- Name.
- Roll number.
- Class.
- Section.
- Contact details.
- Marks.
- Attendance.

Where will the school store all this information?

One option is separate files.

But managing thousands of records manually is difficult.

A database provides an organised system for storing and accessing data.

### Technical Definition

A database is an organised collection of data that can be stored, accessed, managed and updated electronically.

### Simple Visualisation

```text
             🏫 SCHOOL
                |
                ▼
          STUDENT DATA
                |
                ▼
          🗄️ DATABASE
                |
      ┌─────────┼─────────┐
      |         |         |
      ▼         ▼         ▼
   STUDENTS  TEACHERS  RESULTS
```

### Why Do We Need Databases?

1. Organised data storage.
2. Faster data retrieval.
3. Easier updates.
4. Controlled access.
5. Reduced unnecessary duplication.
6. Data integrity.
7. Concurrent access.
8. Backup and recovery.
9. Security.
10. Reliable application development.

### Real-World Example

When you log in to an application:

```text
You enter username and password
              |
              ▼
       Application Server
              |
              ▼
       Database Query
              |
              ▼
      User Record Retrieved
              |
              ▼
       Authentication Logic
              |
              ▼
        Login Result
```

The database stores the relevant user records.

The application handles authentication logic and decides whether access should be granted.

---

# 07. Database vs File System

Before databases became common, applications often stored data in ordinary files.

A file system is responsible for organising files and directories on storage devices.

Examples:

- NTFS.
- FAT32.
- ext4.
- APFS.

A database system can use files internally, but it adds a higher-level data management layer.

### Imagine Two Schools

**School A: File-based storage**

Every department keeps separate files.

```text
       SCHOOL A
          |
    ┌─────┼─────┐
    |     |     |
    ▼     ▼     ▼
  File  File  File
  001   002   003
```

**School B: Database-based storage**

Records are managed through a database system.

```text
       SCHOOL B
           |
           ▼
        DATABASE
           |
      ┌────┼────┐
      |    |    |
      ▼    ▼    ▼
    STUDENT TEACHER RESULT
```

### Comparison

| Feature | File System | Database System |
|---|---|---|
| Storage | Files and directories | Structured database objects |
| Querying | Application must locate and process data | Database query mechanisms |
| Relationships | Usually handled by application logic | Supported by suitable database models |
| Concurrency | Requires application-level coordination or file locking | Database-managed concurrency mechanisms |
| Integrity | Mostly application-dependent | Constraints or database-specific mechanisms |
| Transactions | Not generally provided as database transactions | Supported by many DBMSs |
| Security | File permissions and access controls | Database-level access controls, depending on system |
| Recovery | File-system and application mechanisms | Database-specific recovery mechanisms |

### ⚠️ Important Clarification

File systems are not useless or obsolete.

They are excellent for storing:

- Operating system files.
- Documents.
- Images.
- Videos.
- Application binaries.
- Backups.

Databases are designed to manage application data with querying, concurrency and data management capabilities.

Modern applications frequently use both.

---

# 08. Problems With Basic File-Based Data Storage

Let's understand why file-only approaches become difficult.

## Problem 1 — Data Redundancy

Redundancy means unnecessary duplication of data.

Example:

A student's phone number is stored in three files.

```text
File A → Aman → 9876543210
File B → Aman → 9876543210
File C → Aman → 9876543210
```

Now the student changes their number.

What happens if only File A gets updated?

The files now contain inconsistent information.

## Problem 2 — Data Inconsistency

Different files contain conflicting values for the same entity.

```text
File A → Phone: 1111111111
File B → Phone: 2222222222
```

Which number is correct?

The system cannot safely assume without a defined source of truth.

## Problem 3 — Difficult Searching

Suppose there are 10 lakh student records in separate files.

Finding one particular student may require reading many files unless an indexing mechanism exists.

## Problem 4 — Concurrent Access

Imagine two users updating the same record.

Without proper coordination, one update may overwrite another.

This is a classic lost-update problem.

## Problem 5 — Security and Access Control

Different users may need different permissions.

For example:

- Student: view their results.
- Teacher: update marks.
- Administrator: manage student records.

A proper database system can provide centralised access-control mechanisms.

## Problem 6 — Recovery

What happens if the computer crashes during an update?

The application needs a way to detect and recover from incomplete operations.

Database systems provide mechanisms to handle many such situations.

### 🧠 Memory Trick

```text
FILE-BASED CHALLENGES

R → Redundancy
I → Inconsistency
S → Searching difficulties
C → Concurrency issues
S → Security challenges
R → Recovery problems
```

---

# 09. What Is a DBMS?

Database aur DBMS same cheez nahi hain.

This distinction is important.

**Database:** The organised collection of data.

**DBMS:** The software system used to manage databases.

DBMS stands for Database Management System.

### Analogy

Imagine a school library.

- Books = Data.
- Organised book collection = Database.
- Librarian and library management system = DBMS.

The management system helps people locate, organise, update and control access to books.

Similarly, a DBMS helps applications manage data.

### Technical Definition

A Database Management System is software that provides mechanisms to define, create, store, retrieve, update, secure and manage databases.

### DBMS Architecture

```text
          👤 USER
             |
             ▼
       APPLICATION
             |
             ▼
            DBMS
      ┌──────┼──────┐
      |      |      |
      ▼      ▼      ▼
    QUERY  SECURITY TRANSACTION
    ENGINE CONTROL  MANAGEMENT
      |      |      |
      └──────┼──────┘
             |
             ▼
          DATABASE
             |
             ▼
         STORAGE
```

### Responsibilities of a DBMS

#### 1. Data Definition

Defines database structures.

Example:

Creating a table.

#### 2. Data Manipulation

Allows data to be inserted, updated, deleted and retrieved.

#### 3. Data Security

Controls who can access which data.

#### 4. Data Integrity

Helps maintain valid and consistent records.

#### 5. Concurrency Management

Coordinates simultaneous operations.

#### 6. Transaction Management

Supports logical units of work where transactions are implemented.

#### 7. Recovery

Provides mechanisms for recovering from certain failures.

#### 8. Query Processing

Interprets and executes database queries.

### Examples of DBMS Software

| DBMS | Database Category |
|---|---|
| PostgreSQL | Relational |
| MySQL | Relational |
| SQLite | Relational |
| MongoDB | Document-oriented |
| Redis | Key-value / data structure store |
| Apache Cassandra | Wide-column |
| Neo4j | Graph |

### DBMS vs Database

| Database | DBMS |
|---|---|
| Collection of organised data | Software managing the data |
| Contains records | Provides operations on records |
| Example: Student records | Example: PostgreSQL |

---

# 10. CRUD Operations

Almost every application performs four fundamental data operations.

These are called CRUD.

```text
          CRUD
            |
    ┌───────┼────────┐
    |       |        |
    ▼       ▼        ▼
 CREATE   READ    UPDATE
                    |
                    ▼
                  DELETE
```

## C — Create

Add new data.

Example:

A new student registers.

## R — Read

Retrieve existing data.

Example:

Display student profile.

## U — Update

Modify existing data.

Example:

Change phone number.

## D — Delete

Remove data.

Example:

Delete a student record.

### Practical Example

Imagine a student database.

| Operation | Action |
|---|---|
| Create | Register Aman |
| Read | View Aman profile |
| Update | Change Aman department |
| Delete | Remove Aman record |

### Pseudocode

```python
students = {}

# CREATE
students[101] = {
    "name": "Aman",
    "department": "CSE"
}

# READ
print(students[101])

# UPDATE
students[101]["department"] = "IT"

# DELETE
del students[101]
```

This is an in-memory Python example, not a real database implementation.

It demonstrates the CRUD concept.

### 🧪 Exercise

Create a Python dictionary-based student management program.

Requirements:

1. Add a student.
2. Display all students.
3. Update student information.
4. Delete a student.
5. Search by student ID.

Later, we will replace this temporary storage with an actual database.

---

# 🧩 PART 03 — DATABASE MODELS

# 11. What Is a Database Model?

A database model describes how data is logically organised and how different pieces of data relate to each other.

Think of it as a blueprint.

Before constructing a building, an architect creates a design.

Similarly, before developing a database, engineers decide how information should be organised.

Different database models solve different problems.

---

# 12. Hierarchical Database Model

The hierarchical model organises data like a tree.

One parent can have multiple children.

```text
             SCHOOL
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
      CSE      IT       ECE
       |        |        |
      ┌┴┐      ┌┴┐      ┌┴┐
      | |      | |      | |
      ▼ ▼      ▼ ▼      ▼ ▼
     S1 S2    S3 S4    S5 S6
```

### Characteristics

- Tree-like organisation.
- Parent-child relationships.
- One parent can have multiple children.
- A child generally has one parent in the classic model.

### Example

Organisation structure:

```text
CEO
 |
 ├── Engineering Head
 |      ├── Developer A
 |      └── Developer B
 |
 └── Finance Head
        ├── Accountant A
        └── Accountant B
```

### Limitation

Many-to-many relationships are difficult to represent naturally.

---

# 13. Network Database Model

The network model allows records to have more complex relationships.

A record can participate in multiple relationships.

```text
        STUDENT A
         /     \
        /       \
       ▼         ▼
    COURSE 1   COURSE 2
       ▲         ▲
        \       /
         \     /
        STUDENT B
```

Unlike a strict tree, the network model supports more flexible record connections.

### Example

A student can enrol in many courses.

A course can contain many students.

This is a many-to-many relationship.

---

# 14. Relational Database Model

This is one of the most widely used database models.

The relational model organises data into relations, commonly represented as tables.

Let's understand using a student table.

| Student_ID | Name | Department |
|---|---|---|
| 101 | Aman | CSE |
| 102 | Riya | IT |
| 103 | Rahul | ECE |

### Important Terminology

**Table / Relation:** A logical structure containing related records.

**Row / Tuple:** One record.

**Column / Attribute:** A property of the records.

**Primary Key:** An attribute or combination of attributes used to uniquely identify a row.

Example:

`Student_ID` can be the primary key if it is unique and non-null.

### Another Table

| Course_ID | Course_Name |
|---|---|
| C01 | DBMS |
| C02 | Operating Systems |

### Relationship Between Tables

A separate enrolment table can connect students and courses.

| Student_ID | Course_ID |
|---|---|
| 101 | C01 |
| 101 | C02 |
| 102 | C01 |

This demonstrates how relationships can be represented.

### Foreign Key

A foreign key is an attribute or group of attributes referencing a candidate key, commonly the primary key, of another table.

Example:

`Student_ID` in the enrolment table references `Student_ID` in the student table.

### Relational Database Diagram

```text
STUDENTS
---------
Student_ID (PK)
Name
Department
      |
      |
      ▼
ENROLLMENTS
-----------
Student_ID (FK)
Course_ID  (FK)
      |
      |
      ▼
COURSES
-------
Course_ID (PK)
Course_Name
```

PK = Primary Key.

FK = Foreign Key.

### Popular Relational DBMSs

- PostgreSQL.
- MySQL.
- MariaDB.
- Oracle Database.
- Microsoft SQL Server.
- SQLite.

---

# 15. Object-Oriented Database Model

Object-oriented databases organise information using objects.

An object combines data and, in object-oriented programming, behaviour.

Example:

```python
class Student:

    def __init__(self, student_id, name):
        self.student_id = student_id
        self.name = name

    def introduce(self):
        return f"My name is {self.name}"
```

A database following an object-oriented model can store objects and their relationships more directly.

This model is relevant in specialised applications where object identity and complex structures matter.

---

# 16. NoSQL Database Models

NoSQL is an umbrella term for several non-relational database approaches.

It does not mean "no database" or "no query language".

Different NoSQL models organise data differently.

We will study four major categories.

## 16.1 Key-Value Databases

Imagine a dictionary.

Every key maps to a value.

```text
KEY             VALUE

user:101   →    Aman
user:102   →    Riya
user:103   →    Rahul
```

Example:

```python
users = {
    "user:101": "Aman",
    "user:102": "Riya"
}

print(users["user:101"])
```

This is an in-memory Python dictionary, illustrating the concept.

Real key-value databases provide persistent storage and database operations.

Examples:

- Redis.
- Amazon DynamoDB, which supports key-value and document data models.

## 16.2 Document Databases

Document databases store data as documents.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "department": "CSE",
  "skills": [
    "Python",
    "Java"
  ]
}
```

Each document can contain nested structures.

Example:

- MongoDB.

## 16.3 Wide-Column Databases

Now we reach an important concept for Cassandra.

Wide-column databases organise data using rows and columns, but their data models and storage organisation differ from traditional relational tables.

Cassandra is a wide-column database.

Example conceptual record:

```text
PARTITION: student_id = 101

┌──────────────┬─────────────┐
│ Clustering   │ Data        │
├──────────────┼─────────────┤
│ 2025         │ Semester 1  │
│ 2026         │ Semester 2  │
│ 2027         │ Semester 3  │
└──────────────┴─────────────┘
```

This is a conceptual illustration, not an exact Cassandra storage-file representation.

Important Cassandra concepts will be studied in Module 02.

Examples:

- Apache Cassandra.
- ScyllaDB.

## 16.4 Graph Databases

Graph databases represent data using:

- Nodes.
- Relationships / Edges.
- Properties.

Example:

```text
       AMAN
         |
      FRIEND
         |
         ▼
       RIYA
         |
      STUDIES
         |
         ▼
        CSE
```

Useful for:

- Social networks.
- Recommendation systems.
- Knowledge graphs.
- Relationship-heavy applications.

Example:

- Neo4j.

### NoSQL Model Comparison

| Model | Basic Structure | Example |
|---|---|---|
| Key-value | Key → Value | Redis |
| Document | Documents | MongoDB |
| Wide-column | Partitions, rows and columns | Cassandra |
| Graph | Nodes and edges | Neo4j |

---

# 🧩 PART 04 — SQL VS NoSQL

# 17. What Is SQL?

SQL stands for Structured Query Language.

It is a language used to define, manipulate and query data in relational database systems.

Example:

```sql
SELECT *
FROM students;
```

This asks the database to retrieve all columns from the `students` table.

Another example:

```sql
INSERT INTO students
(student_id, name, department)
VALUES
(101, 'Aman', 'CSE');
```

This inserts a new student record.

### SQL Is Not a Database

Important distinction:

- SQL is a query language.
- PostgreSQL is a database management system.
- MySQL is a database management system.

SQL is used by multiple database systems, although syntax and supported features can differ.

---

# 18. What Is NoSQL?

NoSQL commonly refers to non-relational database systems.

These databases use different data models and storage approaches.

Some provide:

- Flexible document structures.
- Key-value access.
- Wide-column organisation.
- Graph relationships.

NoSQL systems are often used in applications requiring particular scalability, availability or data-model characteristics.

However, NoSQL does not automatically mean faster, more scalable or better.

Database selection depends on workload and requirements.

---

# 19. SQL vs NoSQL — Detailed Comparison

| Feature | Relational SQL Systems | NoSQL Systems |
|---|---|---|
| Data model | Relational tables | Multiple possible models |
| Schema | Commonly predefined | Varies by system |
| Relationships | Often represented using keys and joins | Depends on model |
| Transactions | Often strong transaction support | Varies significantly |
| Scaling | Often vertical and/or distributed | Many designed with horizontal scaling in mind |
| Query language | SQL or SQL-like interfaces | Database-specific interfaces |
| Data consistency | Depends on implementation | Depends on implementation |
| Best fit | Structured relational workloads | Workloads suited to specific non-relational models |

### Example Scenario

Suppose you are developing a banking transaction system.

You may need:

- Account balances.
- Transaction records.
- Strong consistency.
- Atomic money transfers.
- Referential integrity.

A relational database may be a natural choice.

Now imagine a large event-ingestion platform receiving millions of sensor events.

You may need:

- High write throughput.
- Distribution across many machines.
- Time-based access patterns.
- Multi-node availability.

A wide-column database such as Cassandra may be worth evaluating.

### Engineering Rule

Never choose a database only because it is popular.

Choose it based on:

1. Access patterns.
2. Data structure.
3. Consistency requirements.
4. Availability requirements.
5. Latency targets.
6. Data volume.
7. Operational complexity.
8. Cost.

---

# 🧩 PART 05 — COMPUTER SYSTEM FOUNDATIONS

# 20. What Is a Computer System?

A computer system is a combination of hardware and software that processes information.

Basic components include:

- CPU.
- RAM.
- Storage.
- Network interface.
- Operating system.
- Applications.

### Visualisation

```text
           COMPUTER SYSTEM
                  |
       ┌──────────┼──────────┐
       |          |          |
       ▼          ▼          ▼
      CPU        RAM       STORAGE
   Processing   Memory      Disk
       |          |          |
       └──────────┼──────────┘
                  |
                  ▼
             OPERATING SYSTEM
                  |
                  ▼
              APPLICATION
```

### Why Does This Matter for Databases?

Databases run on computer systems.

They use:

- CPU for processing.
- RAM for caching and working memory.
- Storage for persistent data.
- Networks for communication.

Database performance depends on all these resources.

For example:

A database may be slow because of disk I/O, not because its query language is slow.

Understanding hardware is essential for database engineering.

---

# 21. What Is a Client?

A client is a computer or software application that requests a service from another system.

Examples:

- Web browser.
- Mobile application.
- Desktop application.
- Backend service.

When you open a website, your browser acts as a client.

It sends requests to a server.

---

# 22. What Is a Server?

A server is a computer or software process that provides services or resources to clients.

Examples:

- Web server.
- Application server.
- Database server.
- File server.

A server is not necessarily a giant machine.

A server can be software running on a laptop, virtual machine or physical computer.

### Client vs Server

| Client | Server |
|---|---|
| Requests services | Provides services |
| Usually initiates requests | Receives and processes requests |
| Example: Browser | Example: Web server |

---

# 23. Client-Server Architecture

This is one of the most important foundations of modern applications.

Imagine you are using a shopping application.

Your phone requests product information.

A server receives that request.

The server may communicate with a database.

Then the response returns to your phone.

### Complete Flow

```text
       📱 CLIENT
     Mobile App
          |
          | Request
          ▼
    🌐 NETWORK
          |
          ▼
    🖥️ APPLICATION SERVER
          |
          | Database Query
          ▼
     🗄️ DATABASE SERVER
          |
          | Result
          ▼
    🖥️ APPLICATION SERVER
          |
          | Response
          ▼
       📱 CLIENT
```

### Example: Login Request

1. User enters credentials.
2. Mobile application sends a request.
3. Application server receives it.
4. Server validates input.
5. Server retrieves the relevant user record.
6. Application logic checks authentication.
7. Server returns a response.

**Security note:** Passwords should never be stored as ordinary plaintext values. Authentication systems should use appropriate password hashing and security practices.

### Important Concept

A database server is not necessarily the same thing as an application server.

The application server executes application logic.

The database server manages database operations.

They may run on separate machines or share a machine in smaller deployments.

---

# 24. Two-Tier and Three-Tier Architecture

## Two-Tier Architecture

```text
       CLIENT
          |
          |
          ▼
       DATABASE
```

The client communicates directly with the database.

## Three-Tier Architecture

```text
      PRESENTATION
           |
           ▼
      APPLICATION
           |
           ▼
        DATABASE
```

### Three Layers

**1. Presentation Layer**

The user interface.

Example: React application.

**2. Application Layer**

Business logic and request processing.

Example: FastAPI backend.

**3. Data Layer**

Persistent data management.

Example: PostgreSQL or Cassandra.

### Why Three-Tier Architecture?

- Better separation of responsibilities.
- Centralised business logic.
- Easier maintenance.
- Improved security boundaries.
- Independent scaling possibilities.

---

# 🧩 PART 06 — NETWORKING AND COMMUNICATION

# 25. Why Do Distributed Databases Need Networks?

Imagine two computers.

Computer A stores some data.

Computer B needs to access it.

How will they communicate?

Through a network.

A computer network connects devices so they can exchange data.

### Basic Network Diagram

```text
       COMPUTER A
            |
            |
       NETWORK
            |
            |
       COMPUTER B
```

Distributed databases depend on communication between nodes.

Without network communication, separate machines cannot coordinate their database responsibilities.

---

# 26. Important Networking Concepts

## 26.1 IP Address

An IP address identifies a network interface for communication using the Internet Protocol.

Example:

```text
192.168.1.10
```

This is an example of a private IPv4 address.

## 26.2 Port

A port identifies a communication endpoint associated with a process or service on a host.

Example:

```text
127.0.0.1:9042
```

Here:

- `127.0.0.1` = Loopback address.
- `9042` = Port commonly used by Cassandra's native transport protocol.

## 26.3 Protocol

A protocol defines rules for communication.

Examples:

- HTTP.
- HTTPS.
- TCP.
- UDP.
- DNS.

Cassandra uses its native transport protocol for client communication.

## 26.4 Latency

Latency is the time taken for an operation or communication to complete.

Example:

A request takes 20 milliseconds to receive a response.

That duration is a form of request latency.

## 26.5 Bandwidth

Bandwidth describes the capacity of a communication channel to transfer data over time.

Latency and bandwidth are different.

A network can have:

- High bandwidth but high latency.
- Low bandwidth but low latency.

Both matter in distributed systems.

## 26.6 Network Failure

A network failure can prevent two systems from communicating even when both machines are running.

This is extremely important.

A distributed database must consider not only machine failures but also communication failures.

---

# 🧩 PART 07 — DISTRIBUTED COMPUTING

# 27. What Is Distributed Computing?

Let's imagine a school with one librarian.

All students visit that librarian.

Now imagine the school grows to 50,000 students.

One librarian may not be able to handle all requests efficiently.

So the school creates multiple library branches.

Each branch performs part of the work.

This is a simple analogy for distributed computing.

### Technical Definition

Distributed computing is a computing approach in which multiple independent computers communicate and coordinate to perform tasks or provide a service.

### Basic Architecture

```text
             APPLICATION
                  |
        ┌─────────┼─────────┐
        |         |         |
        ▼         ▼         ▼
      NODE A    NODE B    NODE C
        |         |         |
        └─────────┼─────────┘
                  |
             COORDINATION
```

Each node is an independent computer or computing instance participating in the system.

### Why Distributed Computing?

1. Handle larger workloads.
2. Improve availability.
3. Increase capacity.
4. Distribute processing.
5. Support geographically distributed systems.
6. Reduce dependence on one machine.

### Important Reality

Distributed systems are more complex than single-machine systems.

They introduce challenges such as:

- Network latency.
- Partial failures.
- Data consistency.
- Synchronisation.
- Coordination.
- Monitoring.
- Operational complexity.

Adding more computers does not automatically make an application faster or more reliable.

The system must be designed correctly.

---

# 28. What Is a Node?

A node is an individual machine or computing instance participating in a distributed system.

Example:

```text
        DISTRIBUTED SYSTEM

       ┌───────────────┐
       │    NODE A     │
       └───────────────┘

       ┌───────────────┐
       │    NODE B     │
       └───────────────┘

       ┌───────────────┐
       │    NODE C     │
       └───────────────┘
```

Each node has its own:

- CPU.
- Memory.
- Storage.
- Operating system.
- Network identity.

In Cassandra, nodes participate in storing and serving distributed data.

---

# 29. What Is a Cluster?

A cluster is a group of connected nodes working together as a system.

```text
                CLUSTER
                   |
          ┌────────┼────────┐
          |        |        |
          ▼        ▼        ▼
        NODE A   NODE B   NODE C
```

A Cassandra cluster consists of Cassandra nodes operating together.

### Node vs Cluster

| Node | Cluster |
|---|---|
| Individual participating machine | Group of connected nodes |
| Has its own resources | Uses resources of participating nodes |
| Can store data | Distributes data across nodes |
| Can fail independently | Must handle node failures |

### Analogy

- One library building = Node.
- Multiple connected library buildings = Cluster.

Easy, right? 😎

---

# 30. Centralised vs Distributed Systems

## Centralised System

All major processing or data management responsibilities are handled by a central system.

```text
             USERS
          /    |    \
         /     |     \
        ▼      ▼      ▼
       ┌───────────────┐
       │ CENTRAL SERVER│
       └───────────────┘
```

### Advantages

- Simpler architecture.
- Easier central management.
- Easier initial deployment.
- Fewer coordination problems.

### Limitations

- Can become a bottleneck.
- Capacity depends heavily on central resources.
- Central failure can affect the entire service.
- Scaling may become expensive.

## Distributed System

Responsibilities are spread across multiple connected nodes.

```text
             USERS
          /    |    \
         /     |     \
        ▼      ▼      ▼

      NODE A  NODE B  NODE C
         \      |      /
          \     |     /
           DISTRIBUTED
              SYSTEM
```

### Advantages

- Multiple machines can contribute capacity.
- Can improve fault tolerance.
- Supports horizontal scaling.
- Can distribute workloads geographically.

### Limitations

- More complex architecture.
- Network failures.
- Coordination overhead.
- Consistency challenges.
- More complicated operations.

### Comparison

| Feature | Centralised | Distributed |
|---|---|---|
| Main architecture | Central system | Multiple connected nodes |
| Complexity | Usually lower | Usually higher |
| Scaling | Often vertical initially | Often horizontal |
| Failure handling | Central dependency can be risky | Can support redundancy |
| Communication | Often local | Network communication between nodes |
| Operations | Simpler initially | More operationally demanding |

---

# 🧩 PART 08 — SCALABILITY

# 31. What Is Scalability?

Imagine your application has 100 users.

Everything works smoothly.

Suddenly, it becomes popular.

Now 1 lakh users arrive.

Your application becomes slow.

Why?

Because your system's resources may not be sufficient for the increased workload.

Scalability is the ability of a system to handle increased workload by increasing or adjusting resources.

Two major approaches:

1. Vertical scaling.
2. Horizontal scaling.

---

# 32. Vertical Scaling — Scale Up

Vertical scaling means increasing the resources of an existing machine.

Example:

```text
       BEFORE
    ┌──────────┐
    │  SERVER  │
    │  4 GB RAM│
    │  2 CPU   │
    └──────────┘

          |
          ▼

       AFTER
    ┌──────────┐
    │  SERVER  │
    │ 32 GB RAM│
    │ 16 CPU   │
    └──────────┘
```

You improve the existing server.

### Advantages

- Relatively straightforward.
- Less distributed coordination.
- Can improve performance.
- Often simpler to manage initially.

### Limitations

- Hardware has limits.
- Larger machines can be expensive.
- A single machine can remain a failure dependency.
- Scaling up may require downtime.

---

# 33. Horizontal Scaling — Scale Out

Horizontal scaling means adding more machines to share workload.

```text
          BEFORE

        ┌────────┐
        │ NODE A │
        └────────┘


          AFTER

    ┌────────┐ ┌────────┐ ┌────────┐
    │ NODE A │ │ NODE B │ │ NODE C │
    └────────┘ └────────┘ └────────┘
```

Instead of making one machine bigger, add more machines.

### Advantages

- More aggregate capacity.
- Can support workload distribution.
- Can provide redundancy.
- Can support geographic distribution.

### Limitations

- Network communication is required.
- Coordination becomes complex.
- Data distribution must be designed.
- More machines mean more operational work.

### Comparison

| Vertical Scaling | Horizontal Scaling |
|---|---|
| Add resources to one machine | Add more machines |
| Scale up | Scale out |
| Hardware ceiling | Cluster capacity can grow |
| Often simpler | More distributed complexity |
| Example: More RAM | Example: Additional nodes |

### Important

Cassandra is designed around distributed, horizontal scaling.

But horizontal scaling is not free.

Poor partition design, overloaded nodes and inefficient queries can still cause performance problems.

---

# 🧩 PART 09 — DISTRIBUTED DATABASE FUNDAMENTALS

# 34. What Is a Distributed Database?

A distributed database stores and manages data across multiple connected computers or nodes.

To the application, it may appear as one logical database service.

But internally, data and database responsibilities can be distributed across machines.

### Visualisation

```text
               APPLICATION
                    |
                    ▼
            DISTRIBUTED DATABASE
                    |
          ┌─────────┼─────────┐
          |         |         |
          ▼         ▼         ▼
       NODE A    NODE B    NODE C
          |         |         |
        DATA A    DATA B    DATA C
```

The exact distribution strategy depends on the database system.

### Why Distributed Databases?

Consider an application generating massive amounts of data.

One machine may not have enough storage, processing capacity or network capacity.

A distributed database can spread data and work across multiple machines.

### Main Characteristics

- Multiple nodes.
- Network communication.
- Distributed data storage.
- Replication and/or partitioning.
- Coordination mechanisms.
- Failure-handling strategies.

---

# 35. Centralised Database vs Distributed Database

| Feature | Centralised Database | Distributed Database |
|---|---|---|
| Storage | Primarily one central database system | Data distributed across multiple nodes |
| Processing | Central resources | Multiple participating nodes |
| Network | Client-server communication | Inter-node and client communication |
| Scaling | Often scale-up oriented | Can support scale-out |
| Failure handling | Central system may be a dependency | Redundancy can improve resilience |
| Complexity | Often simpler | More complex |
| Example | Single-server database deployment | Cassandra cluster |

### Important Clarification

A centralised database can also have backups, replicas and high-availability configurations.

The difference is not simply "one database has backups and the other does not".

We are comparing the overall architecture and distribution of database responsibilities.

---

# 36. Data Partitioning

Now comes a very important concept.

Imagine you have 10 lakh student records.

You want to distribute these records across multiple machines.

Instead of storing everything on one node, you divide the data into smaller portions.

This is called partitioning.

### Simple Example

```text
             STUDENT DATA
                  |
          ┌───────┼───────┐
          |       |       |
          ▼       ▼       ▼
       PART 1  PART 2  PART 3
          |       |       |
          ▼       ▼       ▼
        NODE A  NODE B  NODE C
```

Each node stores a portion of the overall dataset.

### Why Partitioning?

- Distribute storage.
- Distribute workload.
- Improve capacity.
- Support horizontal scaling.

### Partitioning Example

Suppose student IDs range from 1 to 300.

A simple range-based conceptual design could be:

```text
NODE A → IDs 1–100
NODE B → IDs 101–200
NODE C → IDs 201–300
```

This is only an illustrative range-partitioning example.

Cassandra uses partition keys and token-based data distribution rather than this simplistic fixed-range scheme.

### Important Terms

**Partition:** A logical portion of a dataset.

**Partition Key:** A value used to determine the partition in systems such as Cassandra.

**Partitioning Strategy:** The rule used to distribute data.

We will explore Cassandra's partition keys and token distribution in Module 02 and Module 03.

---

# 37. Data Replication

Partitioning divides data.

Replication creates additional copies of data.

Imagine a school storing important records.

If every record exists in only one building and that building becomes inaccessible, the records may become unavailable.

A school could keep copies in multiple buildings.

This is replication.

### Visualisation

```text
             ORIGINAL DATA
                   |
           ┌───────┼───────┐
           |       |       |
           ▼       ▼       ▼
         NODE A  NODE B  NODE C
           |       |       |
           ▼       ▼       ▼
          COPY    COPY    COPY
```

### Why Replication?

1. Improve availability.
2. Increase resilience.
3. Reduce dependence on one copy.
4. Support distributed access.
5. Help recover from failures.

### Replication vs Backup

Very important!

These are not the same.

| Replication | Backup |
|---|---|
| Maintains additional copies for operational use | Preserves recoverable historical or point-in-time data |
| Can improve availability | Supports recovery from data loss or corruption |
| Changes may propagate to replicas | Backups can preserve earlier states |
| Does not replace backup | Does not automatically provide live replication |

If a user accidentally deletes data and the deletion propagates to every replica, replication alone may not help.

This is why production systems still need backups.

---

# 38. Partitioning vs Replication

Remember this difference.

```text
PARTITIONING
-------------
Data is divided into portions.

REPLICATION
-----------
Data is copied to multiple locations.
```

### Comparison

| Feature | Partitioning | Replication |
|---|---|---|
| Main purpose | Distribute data | Maintain copies |
| Data operation | Divide | Duplicate |
| Storage effect | Different portions stored on different nodes | Additional copies consume storage |
| Benefit | Capacity and workload distribution | Availability and resilience |
| Cassandra relevance | Fundamental | Fundamental |

Distributed databases may use both together.

For example, Cassandra partitions data and replicates partitions according to its replication configuration.

---

# 🧩 PART 10 — RELIABILITY AND FAILURE HANDLING

# 39. What Is Availability?

Availability describes whether a system is accessible and able to serve requests when needed.

Imagine a website.

You open it.

It responds.

The service is available for that request.

If the website remains inaccessible for a long period, availability is poor.

### Availability Formula

A common mathematical model is:

\[
Availability = \frac{Uptime}{Uptime + Downtime}
\]

Where:

- Uptime = Time the service is available.
- Downtime = Time the service is unavailable.

### Example

Suppose a service operates for:

- Uptime = 990 hours.
- Downtime = 10 hours.

Then:

\[
Availability = \frac{990}{990+10}
\]

\[
Availability = 0.99 = 99\%
\]

### Common Availability Targets

| Availability | Approximate Downtime per 30-Day Month |
|---|---:|
| 99% | 7.2 hours |
| 99.9% | 43.2 minutes |
| 99.99% | 4.32 minutes |
| 99.999% | 25.9 seconds |

These are mathematical approximations, not guarantees about any particular database.

---

# 40. What Is Reliability?

Reliability describes the ability of a system to operate correctly over a period of time.

A system may be available but still produce incorrect results.

Example:

A banking application responds to every request but calculates balances incorrectly.

It is available, but it is not behaving reliably.

### Availability vs Reliability

| Availability | Reliability |
|---|---|
| Is the service accessible? | Does it operate correctly over time? |
| Focuses on service readiness | Focuses on correct operation |
| Measures uptime-related behaviour | Includes failure-free and correct operation |

---

# 41. What Is Fault Tolerance?

Fault tolerance is the ability of a system to continue providing required service despite certain component failures.

Imagine three database nodes.

```text
      NODE A      NODE B      NODE C
        |            |           |
        |            |           |
      ACTIVE       ACTIVE      ACTIVE
```

Now Node B fails.

```text
      NODE A      NODE B      NODE C
        |            X           |
        |            X           |
      ACTIVE       FAILED      ACTIVE
```

A fault-tolerant architecture may continue operating through the remaining nodes.

But this depends on:

- Data replication.
- Failure type.
- Consistency requirements.
- Number of available replicas.
- Network connectivity.
- System configuration.

### Important

Fault tolerance does not mean a system never fails.

It means the system has mechanisms to handle defined failure scenarios.

---

# 42. Failure Scenarios in Distributed Systems

Distributed systems must handle several kinds of failures.

## 42.1 Hardware Failure

A machine's disk, RAM or motherboard may fail.

## 42.2 Software Failure

A database process may crash because of a bug or resource exhaustion.

## 42.3 Network Failure

Two nodes may be unable to communicate.

## 42.4 Power Failure

A machine or data centre may lose power.

## 42.5 Human Error

An operator may accidentally delete data or apply an incorrect configuration.

### Engineering Lesson

A robust system should be designed around realistic failure scenarios.

Do not assume every machine will always work.

---

# 🧩 PART 11 — CONSISTENCY AND CAP THEOREM

# 43. What Is Consistency?

In distributed systems, consistency can have different meanings depending on context.

At a foundational level, think about multiple copies of the same data.

Suppose three replicas store a student's marks.

```text
NODE A → 85
NODE B → 85
NODE C → 85
```

All copies agree.

Now a change occurs.

```text
NODE A → 90
NODE B → 85
NODE C → 85
```

The copies currently differ.

A distributed database needs rules about how updates become visible and what clients may observe.

Different consistency models provide different guarantees.

### Important

Consistency does not always mean every replica is instantly identical.

Some systems allow temporary differences and later convergence.

The exact guarantee depends on the database and its configuration.

---

# 44. What Is a Network Partition?

Imagine two groups of database nodes.

A network failure prevents communication between them.

```text
       GROUP A                  GROUP B

     ┌─────────┐              ┌─────────┐
     │ NODE A  │              │ NODE C  │
     └─────────┘              └─────────┘
           \                    /
            \                  /
             X NETWORK FAILURE X
            /                  \
     ┌─────────┐              ┌─────────┐
     │ NODE B  │              │ NODE D  │
     └─────────┘              └─────────┘
```

Both groups may still be running.

But they cannot communicate across the failed network link.

This situation is called a network partition.

### Why Is It Important?

The system must decide how to handle requests when communication between parts of the system is interrupted.

Should it continue serving requests?

Should it reject some operations?

Should it wait for communication to recover?

These decisions relate to consistency and availability.

---

# 45. CAP Theorem

Now comes one of the most famous concepts in distributed systems.

CAP stands for:

- C — Consistency.
- A — Availability.
- P — Partition Tolerance.

### 45.1 Consistency

In the CAP theorem's simplified model, every successful read receives the most recent successful write or an error.

### 45.2 Availability

Every request received by a non-failing node receives a non-error response, though that response may not contain the latest data.

### 45.3 Partition Tolerance

The system continues operating despite a network partition separating nodes.

### Visualisation

```text
                CAP
                 |
        ┌────────┼────────┐
        |        |        |
        ▼        ▼        ▼
   CONSISTENCY AVAILABILITY PARTITION
        C        A        P
```

### The Important CAP Insight

During a network partition, a distributed system cannot guarantee both:

- The strict consistency defined by CAP.
- Availability as defined by CAP.

It must choose which guarantee to prioritise for the affected operations.

This is the central idea.

### Example

Imagine two groups of replicas separated by a network partition.

A client sends an update to one group.

Another client reads from the other group.

If the system allows the second group to respond immediately, it might return an older value.

If the system refuses that read because it cannot guarantee the latest value, availability is sacrificed for that operation.

### Important Correction to a Common Misunderstanding

CAP does not mean that a database permanently chooses only two letters out of three in every situation.

The trade-off is specifically about behaviour during a network partition.

When there is no partition, systems can often provide both consistency and availability according to their normal design.

### Cassandra and CAP

Cassandra is generally described as an AP-oriented distributed database design.

However, it supports tunable consistency levels.

This allows applications to select read and write consistency requirements according to their workload.

The behaviour of an actual request depends on:

- Replication factor.
- Read consistency level.
- Write consistency level.
- Replica availability.
- Network conditions.
- Database configuration.

We will study this properly in the Cassandra architecture modules.

---

# 46. CAP vs ACID — Do Not Confuse Them!

Students often mix these concepts.

Let's separate them.

### CAP

A theorem about trade-offs in distributed systems during network partitions.

### ACID

A set of properties associated with database transactions.

| Property | Meaning |
|---|---|
| Atomicity | Transaction succeeds as a whole or is rolled back |
| Consistency | Transaction preserves defined database rules |
| Isolation | Concurrent transactions behave according to isolation guarantees |
| Durability | Committed changes survive specified failures |

### Important

CAP consistency and ACID consistency are not identical concepts.

CAP consistency is about the visibility of data across a distributed system.

ACID consistency concerns maintaining database invariants across transactions.

Do not use these definitions interchangeably.

---

# 🧩 PART 12 — WHY APACHE CASSANDRA?

# 47. What Is Apache Cassandra?

Apache Cassandra is an open-source, distributed, wide-column NoSQL database designed to support large-scale workloads across multiple nodes.

Its architecture is designed around:

- Distributed data storage.
- Peer-to-peer node architecture.
- Horizontal scalability.
- Replication.
- High availability.
- Tunable consistency.

Official project:

https://cassandra.apache.org/

Source code:

https://github.com/apache/cassandra

### Why Was Cassandra Created?

Cassandra was originally developed at Facebook to support large-scale inbox search requirements.

It was later open-sourced and became an Apache project.

Its architecture addresses problems involving large datasets, distributed storage and high availability.

### What Problems Can Cassandra Help Solve?

Consider an application receiving huge amounts of events.

For example:

- IoT sensor data.
- Messaging records.
- User activity.
- Time-series-like event records.
- Large-scale application telemetry.

Cassandra can be a suitable choice when the workload and access patterns align with its design.

---

# 48. Cassandra's Main Characteristics

## 48.1 Distributed Architecture

Cassandra operates across multiple nodes.

## 48.2 Peer-to-Peer Design

Nodes participate as peers rather than depending on one permanent master node for all data operations.

## 48.3 Horizontal Scalability

Additional nodes can increase cluster capacity when the workload and data model distribute effectively.

## 48.4 Replication

Data can be replicated across nodes and data centres.

## 48.5 Tunable Consistency

Applications can configure consistency levels for reads and writes.

## 48.6 Wide-Column Data Model

Data is organised using keyspaces, tables, partitions, rows and columns.

## 48.7 High Write Throughput

Cassandra is designed to support demanding write workloads, provided the data model and cluster are properly engineered.

---

# 49. Cassandra Is Not Always the Best Database

This is important engineering thinking.

A technology can be powerful and still be the wrong choice for a particular problem.

Consider:

| Requirement | Possible Database Direction |
|---|---|
| Complex relational joins | PostgreSQL or another relational DBMS |
| Flexible document storage | MongoDB or another document database |
| Key-value caching | Redis or another key-value store |
| Relationship-heavy graph queries | Neo4j or another graph database |
| Large-scale distributed write workloads | Cassandra may be worth evaluating |

These are starting points, not universal rules.

A real architecture decision requires workload analysis.

### When Cassandra May Be a Poor Fit

- Workloads depend heavily on arbitrary joins.
- The application requires unrestricted relational queries.
- Data access patterns are unknown and constantly unpredictable.
- The workload is small enough that distributed architecture adds unnecessary complexity.
- The team cannot operate and monitor a distributed database reliably.
- Strict transactional requirements do not align with Cassandra's data model and transaction capabilities.

### Engineering Rule

**Do not use Cassandra just because your application has many users.**

Use it when its architecture solves a specific problem better than the alternatives.

---

# 🧠 PART 13 — INDUSTRY CASE STUDIES

# 50. Case Study 01 — Social Media Platform

Imagine a platform with millions of users.

It generates:

- Posts.
- Likes.
- Comments.
- Messages.
- Notifications.
- Activity records.

### Engineering Questions

1. Which data is generated frequently?
2. Which queries must be fast?
3. How will the data be partitioned?
4. Which records need replication?
5. How will the system handle node failures?

### Conceptual Architecture

```text
           SOCIAL APP
                |
                ▼
         APPLICATION API
                |
                ▼
        DISTRIBUTED DATABASE
                |
       ┌────────┼────────┐
       |        |        |
       ▼        ▼        ▼
     NODE A   NODE B   NODE C
       |        |        |
      DATA     DATA     DATA
```

Cassandra can be evaluated for suitable high-volume access patterns, but not every social media feature belongs in Cassandra.

---

# 51. Case Study 02 — IoT Sensor Platform

Imagine a factory with thousands of sensors.

Every sensor continuously sends measurements.

```text
 SENSOR 01 ─┐
 SENSOR 02 ─┤
 SENSOR 03 ─┼──────► DATA INGESTION
 SENSOR 04 ─┤               |
 SENSOR 05 ─┘               ▼
                       DISTRIBUTED
                         STORAGE
                            |
                   ┌────────┼────────┐
                   |        |        |
                   ▼        ▼        ▼
                 NODE A   NODE B   NODE C
```

### Engineering Questions

- How will sensor records be organised?
- What is the expected write rate?
- How will timestamps be handled?
- How should data be partitioned?
- How long should data be retained?
- What happens when a node is unavailable?

Cassandra can be useful for appropriately modelled distributed ingestion workloads.

---

# 52. Case Study 03 — Messaging Application

Imagine a messaging application.

Each conversation generates messages.

The application needs:

- Message storage.
- Conversation history.
- User activity.
- Delivery information.
- Efficient retrieval.

### Questions

- Should messages be partitioned by conversation?
- How should ordering be represented?
- What happens when one replica is unavailable?
- How should old messages be retained?
- What is the acceptable consistency behaviour?

These questions will become relevant when we design Cassandra tables.

---

# 53. Case Study 04 — Multi-Region Application

Imagine your application serves users from:

- India.
- Europe.
- North America.

Network distance can affect latency.

A distributed database can use multiple data centres and replication strategies.

### Conceptual Architecture

```text
                APPLICATION
                     |
          ┌──────────┼──────────┐
          |          |          |
          ▼          ▼          ▼
        INDIA      EUROPE      USA
       DATACENTER DATACENTER DATACENTER
          |          |          |
          ▼          ▼          ▼
        CLUSTER    CLUSTER    CLUSTER
```

This is a conceptual architecture.

Actual deployment requires planning for:

- Network latency.
- Replication strategy.
- Consistency levels.
- Failure domains.
- Security.
- Operational costs.

---

# 🧪 PART 14 — PRACTICAL LABORATORY

Theory time is over.

Ab thoda keyboard bhi chalega. 😎💻

We will complete multiple small experiments before building the capstone.

---

# LAB 01 — Explore Data Using Python

### Objective

Understand how data can be represented and processed.

### Requirements

- Python 3.
- Any code editor.
- Terminal.

### Code

```python
student = {
    "student_id": 101,
    "name": "Aman",
    "department": "CSE",
    "marks": 85
}

print("Student ID:", student["student_id"])
print("Name:", student["name"])
print("Department:", student["department"])
print("Marks:", student["marks"])
```

### Expected Output

```text
Student ID: 101
Name: Aman
Department: CSE
Marks: 85
```

### Challenge

1. Add three more students.
2. Calculate average marks.
3. Search for a student by ID.
4. Update one student's department.
5. Delete one student.

---

# LAB 02 — File-Based Student Storage

### Objective

Understand how an application stores data using files.

### Code

```python
import json

students = [
    {
        "student_id": 101,
        "name": "Aman",
        "department": "CSE"
    },
    {
        "student_id": 102,
        "name": "Riya",
        "department": "IT"
    }
]

with open("students.json", "w", encoding="utf-8") as file:
    json.dump(students, file, indent=4)

print("Student records saved successfully.")
```

### Inspect the File

Open `students.json`.

You should see structured JSON data.

### Questions

1. Where is the data stored?
2. What happens when the application restarts?
3. Can another program read the file?
4. What happens if two programs write to the file simultaneously?
5. How would you search for a student among millions of records?

Do not assume all file-based systems are inefficient.

The objective is to understand the additional challenges that appear as applications grow.

---

# LAB 03 — Build a CRUD Application

### Objective

Understand Create, Read, Update and Delete operations.

### Code

```python
students = {}

def create_student(student_id, name, department):
    if student_id in students:
        print("Student already exists.")
        return

    students[student_id] = {
        "name": name,
        "department": department
    }

def read_student(student_id):
    return students.get(student_id)

def update_student(student_id, department):
    if student_id not in students:
        print("Student not found.")
        return

    students[student_id]["department"] = department

def delete_student(student_id):
    if student_id not in students:
        print("Student not found.")
        return

    del students[student_id]

create_student(101, "Aman", "CSE")

print(read_student(101))

update_student(101, "IT")

print(read_student(101))

delete_student(101)

print(read_student(101))
```

### Challenge

Extend the program:

- Add input validation.
- Prevent duplicate IDs.
- Add search by name.
- Display all students.
- Add JSON persistence.
- Write automated tests.

---

# LAB 04 — Understand Client-Server Communication

### Objective

Understand how a client sends a request to a server.

### Create a Basic HTTP API

Install:

```bash
pip install fastapi uvicorn
```

Create `main.py`:

```python
from fastapi import FastAPI

app = FastAPI()

students = {
    101: {
        "name": "Aman",
        "department": "CSE"
    }
}

@app.get("/")
def home():
    return {
        "message": "Welcome to the Student API"
    }

@app.get("/students/{student_id}")
def get_student(student_id: int):
    student = students.get(student_id)

    if student is None:
        return {
            "error": "Student not found"
        }

    return student
```

Run:

```bash
uvicorn main:app --reload
```

Open:

```text
http://127.0.0.1:8000
```

Try:

```text
http://127.0.0.1:8000/students/101
```

### Understand the Flow

```text
BROWSER
   |
   | HTTP GET
   ▼
FASTAPI SERVER
   |
   | Search record
   ▼
PYTHON DICTIONARY
   |
   | Return data
   ▼
JSON RESPONSE
```

This is a basic application-server example.

It does not yet use a persistent database.

That is intentional.

---

# LAB 05 — Simulate Distributed Nodes

### Objective

Understand the idea of distributing data across multiple nodes.

This is a simplified educational simulation, not a real distributed database.

```python
nodes = {
    "node_a": {},
    "node_b": {},
    "node_c": {}
}

students = [
    {"id": 101, "name": "Aman"},
    {"id": 102, "name": "Riya"},
    {"id": 103, "name": "Rahul"},
    {"id": 104, "name": "Sneha"},
    {"id": 105, "name": "Arjun"},
    {"id": 106, "name": "Neha"}
]

node_names = list(nodes.keys())

for index, student in enumerate(students):
    node = node_names[index % len(node_names)]
    nodes[node][student["id"]] = student

for node_name, records in nodes.items():
    print(f"\n{node_name}")

    for student_id, student in records.items():
        print(student_id, student["name"])
```

### Expected Concept

Different records are assigned to different simulated nodes.

### Challenge

1. Add more nodes.
2. Change the number of students.
3. Simulate a failed node.
4. Try to retrieve records from the remaining nodes.
5. Explain why real databases require more sophisticated partitioning and failure handling.

---

# LAB 06 — Simulate Replication

### Objective

Understand why multiple copies can improve resilience.

This is a basic in-memory illustration.

```python
replicas = {
    "node_a": {},
    "node_b": {},
    "node_c": {}
}

student = {
    "id": 101,
    "name": "Aman",
    "department": "CSE"
}

for node in replicas:
    replicas[node][student["id"]] = student.copy()

for node, records in replicas.items():
    print(node, records)
```

All three simulated nodes contain a copy.

### Challenge

1. Modify one replica.
2. Observe how replicas differ.
3. Implement a simple synchronisation function.
4. Simulate one unavailable node.
5. Explain why production replication requires consistency protocols and failure handling.

---

# 🏆 PART 15 — MODULE CAPSTONE PROJECT

# Database Fundamentals Explorer

### Project Type

Educational + Technical + Interactive Application.

### Difficulty

Beginner → Intermediate.

### Mission

Build an application that teaches database and distributed system fundamentals through interactive visualisations and practical demonstrations.

The application should not merely display definitions.

It should help users understand how systems work.

---

## 15.1 Project Overview

```text
          DATABASE FUNDAMENTALS EXPLORER
                       |
         ┌─────────────┼─────────────┐
         |             |             |
         ▼             ▼             ▼
      DATABASE     DISTRIBUTED    CASSANDRA
     FUNDAMENTALS    SYSTEMS      FOUNDATIONS
         |             |             |
         ▼             ▼             ▼
       LESSONS      SIMULATOR     ARCHITECTURE
         |             |             |
         └─────────────┼─────────────┘
                       |
                       ▼
                  ASSESSMENT
```

## 15.2 Required Features

### Feature 01 — Database Learning Centre

Explain:

- Data.
- Information.
- Database.
- DBMS.
- File system.
- Database models.
- SQL.
- NoSQL.

Include:

- Definitions.
- Examples.
- Visual diagrams.
- Comparison tables.
- Practice questions.

### Feature 02 — Data Structure Visualiser

Allow users to explore:

- Structured data.
- JSON.
- Unstructured data examples.
- Tables.
- Records.
- Fields.

### Feature 03 — Database Model Explorer

Visually demonstrate:

- Hierarchical model.
- Network model.
- Relational model.
- Key-value model.
- Document model.
- Wide-column model.
- Graph model.

### Feature 04 — Client-Server Simulator

Demonstrate:

- Client requests.
- Application server.
- Database server.
- Responses.
- Request failures.

### Feature 05 — Distributed Cluster Simulator

Users should be able to:

- Add simulated nodes.
- View cluster topology.
- Distribute records.
- Simulate node failures.
- Restore node availability.

### Feature 06 — Partitioning and Replication Visualiser

Demonstrate:

- Data partitioning.
- Data replication.
- Replication factor concept.
- Node distribution.
- Data availability.

### Feature 07 — CAP Theorem Explorer

Demonstrate:

- Consistency.
- Availability.
- Network partitions.
- Trade-offs during partition events.

Make sure the simulator clearly distinguishes the simplified teaching model from real distributed database behaviour.

### Feature 08 — Assessment Centre

Include:

- Multiple-choice questions.
- Concept explanations.
- Scenario-based questions.
- Coding challenges.
- Progress tracking.

---

## 15.3 Suggested Technology Stack

| Component | Technology |
|---|---|
| Frontend | React |
| Language | TypeScript |
| Styling | CSS / Tailwind |
| Backend | Python |
| API | FastAPI |
| Data Storage | JSON initially; Cassandra integration in a later stage |
| Testing | Pytest |
| Version Control | Git |
| Repository | GitHub |

You can use another stack if you document the engineering reasoning.

---

## 15.4 Suggested Project Structure

```text
database-fundamentals-explorer/
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── visualizers/
│   │   ├── lessons/
│   │   └── utils/
│   │
│   └── package.json
│
├── backend/
│   ├── app/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── models/
│   │   └── main.py
│   │
│   └── tests/
│
├── docs/
│   ├── architecture.md
│   ├── database-design.md
│   └── concepts.md
│
├── README.md
└── LICENSE
```

---

## 15.5 Engineering Quality Requirements

The project must include:

- Modular architecture.
- Meaningful component separation.
- Input validation.
- Error handling.
- Responsive UI.
- Accessible controls.
- Automated tests.
- Technical documentation.
- Installation instructions.
- Clear diagrams.
- Reproducible setup.

### Code Volume Target

For implementation-heavy project modules, maintain a target of **3,000+ meaningful lines of implementation code**, where the project scope justifies it.

Do not inflate the codebase using:

- Repeated boilerplate.
- Duplicate components.
- Generated code counted as original implementation.
- Unnecessary abstractions.

Code quality matters more than raw line count.

---

# 🧠 PART 16 — PROBLEM-SOLVING CHALLENGES

These challenges are designed to train engineering thinking.

## Challenge 01 — The School Database

A school has:

- 5,000 students.
- 300 teachers.
- 100 classrooms.
- 20 departments.

Design a basic database model.

Answer:

1. Which entities are required?
2. Which attributes should each entity have?
3. What could be primary keys?
4. Which relationships exist?
5. Which records should be connected?

## Challenge 02 — The Growing Application

An application starts with 100 users and grows to 10 lakh users.

Questions:

1. Why might the original server become insufficient?
2. What is vertical scaling?
3. What is horizontal scaling?
4. What challenges appear when multiple nodes are introduced?

## Challenge 03 — Server Failure

A database system has three nodes.

One node becomes unavailable.

Questions:

1. What happens to data stored only on that node?
2. What if replicas exist?
3. Does replication guarantee that every operation succeeds?
4. Why does consistency configuration matter?

## Challenge 04 — Network Partition

Two groups of nodes cannot communicate.

Questions:

1. Are both groups necessarily powered off?
2. Can each group communicate internally?
3. Why might a system reject some requests?
4. What does CAP theorem explain?

## Challenge 05 — Database Selection

Choose a database approach for each application.

| Application | Your Decision |
|---|---|
| Banking transactions | ? |
| Social graph | ? |
| Caching system | ? |
| Large-scale event ingestion | ? |
| Product catalogue | ? |

For every choice, explain:

- Data model.
- Access pattern.
- Consistency requirements.
- Scaling needs.
- Operational trade-offs.

There is not always one universally correct answer.

The quality of your reasoning matters.

---

# 🎤 PART 17 — TECHNICAL INTERVIEW PREPARATION

These questions are important for database fundamentals, CSE interviews and distributed systems discussions.

## Beginner Questions

1. What is data?
2. What is information?
3. What is a database?
4. What is DBMS?
5. Difference between database and DBMS?
6. Difference between file system and database?
7. What are CRUD operations?
8. What is structured data?
9. What is semi-structured data?
10. What is unstructured data?

## Database Model Questions

11. What is a relational database?
12. What is a primary key?
13. What is a foreign key?
14. What is a database schema?
15. What is a NoSQL database?
16. What are the four major NoSQL database models?
17. Difference between document and wide-column databases?
18. What is a graph database?
19. What is a key-value database?
20. What are the limitations of relational databases in some distributed workloads?

## Distributed Systems Questions

21. What is a distributed system?
22. What is a node?
23. What is a cluster?
24. What is client-server architecture?
25. What is horizontal scaling?
26. What is vertical scaling?
27. What is a distributed database?
28. What is partitioning?
29. What is replication?
30. Difference between partitioning and replication?

## Reliability Questions

31. What is availability?
32. What is reliability?
33. What is fault tolerance?
34. What is a network partition?
35. What is consistency?
36. What is CAP theorem?
37. Difference between CAP and ACID?
38. Why is replication not a replacement for backups?
39. Why are distributed systems difficult to operate?
40. Why does network latency matter?

## Cassandra Foundation Questions

41. What is Apache Cassandra?
42. Which database category does Cassandra belong to?
43. Why is Cassandra considered a distributed database?
44. What is peer-to-peer architecture?
45. Why does Cassandra use partitioning?
46. Why does Cassandra use replication?
47. What is tunable consistency?
48. What are Cassandra's major strengths?
49. What are Cassandra's limitations?
50. When should you avoid Cassandra?

### Interview Preparation Rule

Do not memorise one-line answers.

For every question, practise this structure:

```text
DEFINITION
    |
    ▼
HOW IT WORKS
    |
    ▼
REAL-WORLD EXAMPLE
    |
    ▼
ADVANTAGES
    |
    ▼
LIMITATIONS
    |
    ▼
ENGINEERING USE CASE
```

This structure develops much stronger answers.

---

# 📝 PART 18 — MODULE ASSESSMENT

## Assessment A — Conceptual Understanding

Answer without looking at the notes.

1. Explain data and information using your own example.
2. Why do applications need databases?
3. Explain DBMS responsibilities.
4. Compare file systems and database systems.
5. Explain relational and NoSQL database models.
6. Describe client-server architecture.
7. Explain distributed computing.
8. Compare vertical and horizontal scaling.
9. Explain partitioning and replication.
10. Explain CAP theorem.

## Assessment B — Practical Skills

- [ ] Build a Python CRUD program.
- [ ] Store records in JSON.
- [ ] Build a simple FastAPI application.
- [ ] Demonstrate client-server communication.
- [ ] Simulate multiple nodes.
- [ ] Demonstrate data partitioning.
- [ ] Demonstrate basic replication.
- [ ] Write tests for the application.

## Assessment C — Architecture Design

Design a distributed architecture for an IoT sensor application.

Your design must explain:

- Client devices.
- Application services.
- Database nodes.
- Data distribution.
- Replication.
- Network communication.
- Failure handling.

## Assessment D — Explanation Test

Explain these concepts as if teaching a student in Class 10:

- Database.
- DBMS.
- SQL vs NoSQL.
- Distributed systems.
- Node and cluster.
- Partitioning.
- Replication.
- CAP theorem.

If you cannot explain a concept simply, revisit it.

---

# 📖 PART 19 — GLOSSARY

| Term | Meaning |
|---|---|
| Data | Raw facts or values |
| Information | Meaningful interpreted data |
| Database | Organised collection of data |
| DBMS | Software used to manage databases |
| Schema | Definition of database structure |
| Table | Structure containing rows and columns |
| Row | Individual record |
| Column | Attribute or field |
| Primary Key | Unique identifier for a row |
| Foreign Key | Reference to a key in another relation |
| SQL | Structured Query Language |
| NoSQL | Broad category of non-relational databases |
| Node | Individual participating machine |
| Cluster | Group of connected nodes |
| Client | Service requester |
| Server | Service provider |
| Distributed System | Multiple computers coordinating over a network |
| Partitioning | Dividing data into portions |
| Replication | Maintaining multiple copies of data |
| Latency | Time taken for an operation or communication |
| Bandwidth | Data transfer capacity |
| Availability | Ability to serve requests |
| Reliability | Ability to operate correctly over time |
| Fault Tolerance | Ability to handle specified failures |
| Consistency | A defined guarantee about data visibility and correctness |
| Network Partition | Communication separation between groups of nodes |
| CAP Theorem | Distributed-system trade-off during network partitions |
| Horizontal Scaling | Adding more machines |
| Vertical Scaling | Increasing resources of an existing machine |

---

# 📚 PART 20 — RECOMMENDED STUDY RESOURCES

Use official documentation wherever possible.

## Database Foundations

- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [SQLite Documentation](https://www.sqlite.org/docs.html)

## Distributed Systems

- [Designing Data-Intensive Applications — Martin Kleppmann](https://dataintensive.net/)
- [MIT OpenCourseWare](https://ocw.mit.edu/)
- [Computer Networking: A Top-Down Approach](https://gaia.cs.umass.edu/kurose_ross/index.php)

## Apache Cassandra

- [Apache Cassandra Official Documentation](https://cassandra.apache.org/doc/)
- [Apache Cassandra GitHub](https://github.com/apache/cassandra)
- [Cassandra Architecture](https://cassandra.apache.org/doc/latest/cassandra/architecture/overview.html)

## Programming

- [Python Documentation](https://docs.python.org/3/)
- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Git Documentation](https://git-scm.com/doc)

---

# 🏁 PART 21 — FINAL COMPLETION CHECKLIST

## Understanding

- [ ] I understand data and information.
- [ ] I understand structured, semi-structured and unstructured data.
- [ ] I understand databases and DBMS.
- [ ] I understand file-based storage limitations.
- [ ] I understand CRUD operations.
- [ ] I understand major database models.
- [ ] I understand SQL and NoSQL.

## Computer Systems

- [ ] I understand clients and servers.
- [ ] I understand client-server architecture.
- [ ] I understand networking fundamentals.
- [ ] I understand nodes and clusters.
- [ ] I understand distributed computing.

## Distributed Systems

- [ ] I understand centralised and distributed architectures.
- [ ] I understand horizontal and vertical scaling.
- [ ] I understand partitioning.
- [ ] I understand replication.
- [ ] I understand availability.
- [ ] I understand reliability.
- [ ] I understand fault tolerance.
- [ ] I understand consistency.
- [ ] I understand CAP theorem.

## Practical Implementation

- [ ] LAB 01 completed.
- [ ] LAB 02 completed.
- [ ] LAB 03 completed.
- [ ] LAB 04 completed.
- [ ] LAB 05 completed.
- [ ] LAB 06 completed.

## Project

- [ ] Database Fundamentals Explorer architecture designed.
- [ ] Frontend implemented.
- [ ] Backend implemented.
- [ ] Visualisers implemented.
- [ ] Automated tests written.
- [ ] Documentation written.
- [ ] Project reviewed.

## Final Understanding Test

- [ ] I can explain why databases exist.
- [ ] I can explain why distributed systems exist.
- [ ] I can explain how multiple nodes cooperate.
- [ ] I can explain partitioning and replication.
- [ ] I can explain CAP theorem.
- [ ] I can explain why Cassandra exists.
- [ ] I can identify situations where Cassandra is not suitable.

---

# 🎯 FINAL MISSION

Congratulations! 🎉

You have reached the end of the learning material for:

# LEVEL 01 — MODULE 01
## Database and Distributed Systems Foundations

But remember:

**Reading the module is not the same as mastering the module.**

Your actual mission is to convert these concepts into working knowledge.

You should now understand the journey:

```text
           RAW DATA
               |
               ▼
           DATABASE
               |
               ▼
             DBMS
               |
               ▼
        DATABASE MODELS
               |
               ▼
         CLIENT-SERVER
               |
               ▼
       DISTRIBUTED COMPUTING
               |
               ▼
       DISTRIBUTED DATABASE
               |
               ▼
       PARTITION + REPLICATION
               |
               ▼
           CAP THEOREM
               |
               ▼
        APACHE CASSANDRA
```

## 🏆 What Comes Next?

### LEVEL 01 — MODULE 02

# Cassandra Fundamentals and Data Modelling

In the next module, we will enter Cassandra's actual data model.

We will understand:

- Apache Cassandra in greater depth.
- Cassandra vs PostgreSQL, MySQL, MongoDB and Redis.
- Keyspaces.
- Tables.
- Rows and columns.
- Primary keys.
- Partition keys.
- Clustering columns.
- Composite keys.
- Query-driven data modelling.
- Denormalisation.
- Real-world schema design.

And yes, we will write actual Cassandra queries. 💻

---

# 💗 One Last Thing

A good engineer does not simply know which technology to use.

A good engineer understands **why a technology exists, what problem it solves, how it works and where it fails.**

That's the mindset we are developing here.

One concept at a time.

One experiment at a time.

One real engineering problem at a time.

**Let's build the brain of an engineer, not just a collection of memorised definitions.** 🧠🚀

---

**Module:** 01  
**Level:** 01 — Understand  
**Database:** Apache Cassandra (#06)  
**Status:** Learning material prepared  
**Next:** Level 01 — Module 02
