# Chapter 37 — Database Programming 🗄️🐍

> **Course:** Python Programming  
> **Module:** 04 — Python Programming  
> **Section:** 09 — Practical Engineering  
> **Level:** Beginner → Intermediate  
> **Primary Language:** Python 3  
> **Core Technologies:** Database Fundamentals, SQL, SQLite, CRUD, Transactions, Database Security

---

# 🎯 Chapter Mission — Python Ko Permanent Memory Dete Hain! 🧠

Imagine karo tumne ek Student Management System banaya. 🎓

Students register karte hain, marks update hote hain, courses assign hote hain aur attendance record hoti hai.

Ab question: ye saara data kahan store hoga?

Kya hum sab kuch Python variables mein rakhenge?

Bilkul nahi yaar! 😂 Application band hote hi ordinary in-memory variables ka data disappear ho sakta hai.

Humein ek aisa system chahiye jo data ko persistently store kare, organise kare aur zaroorat padne par retrieve kar sake.

**That system is called a Database.** 🗄️

Is chapter mein hum cover karenge:

1. Database fundamentals.
2. DBMS and RDBMS.
3. Relational database concepts.
4. Tables, rows, columns and keys.
5. SQL fundamentals.
6. SQLite with Python.
7. Database connections and cursors.
8. CRUD operations.
9. Parameterised queries.
10. Transactions and ACID properties.
11. Constraints and relationships.
12. Database normalisation.
13. Joins and aggregation.
14. Indexing and performance.
15. Database security.
16. A complete Student Management System.

**End goal:** Tum Python application ko database se connect karke persistent, structured data management implement kar paoge. 🔥

---

# 1. What Is a Database? 🗄️

## 1.1 Definition

A database is an organised collection of data that can be stored, accessed, managed and updated efficiently.

Simple language mein:

**Database ek organised storage system hai jahan application apna important data permanently manage kar sakti hai.** 📦

Examples:

- Student records.
- Bank transactions.
- E-commerce orders.
- Hospital patient records.
- Employee information.
- Social media accounts.
- Product inventories.

### Real-world example

Suppose ek college mein 5,000 students hain.

Har student ka data:

- Student ID.
- Name.
- Email.
- Course.
- Semester.
- Admission date.

Is information ko properly organise aur retrieve karna zaroori hai.

Database isi problem ko solve karta hai.

## 1.2 Database vs Ordinary File Storage

Python mein hum files bhi use kar sakte hain.

Example:

```python
student = {
    "id": 101,
    "name": "Aman",
    "course": "CSE"
}
```

Is data ko JSON file mein save karna possible hai.

Lekin jab application mein thousands ya millions of records ho jaate hain, tab searching, concurrent updates, relationships aur consistency manage karna difficult ho sakta hai.

| Feature | Ordinary File | Database |
|---|---|---|
| Data storage | Yes | Yes |
| Structured queries | Limited/manual | Supported |
| Relationships | Manually managed | Database-supported |
| Concurrent access | Requires careful handling | DBMS mechanisms |
| Transactions | Application-dependent | Transaction support |
| Indexing | Application-dependent | Database indexing |
| Access control | File permissions | Database security features |
| Large-scale data management | Can become difficult | Designed for structured management |

**Important:** Files are not obsolete. Databases and files solve different problems, and real systems commonly use both.

---

# 2. What Is a DBMS? ⚙️

DBMS stands for **Database Management System**.

A DBMS is software used to create, store, retrieve, modify and manage databases.

Think of it as the software layer responsible for managing database operations.

### Common DBMS software

| DBMS | Category |
|---|---|
| SQLite | Embedded relational database |
| MySQL | Relational DBMS |
| PostgreSQL | Relational DBMS |
| Microsoft SQL Server | Relational DBMS |
| Oracle Database | Relational DBMS |
| MongoDB | Document-oriented NoSQL database |
| Redis | In-memory data structure store |

### DBMS responsibilities

A DBMS commonly handles:

- Data storage.
- Query processing.
- Data retrieval.
- Data modification.
- Transaction management.
- Concurrency control.
- Integrity constraints.
- Access control.
- Backup and recovery mechanisms.

### Database vs DBMS

| Database | DBMS |
|---|---|
| Organised collection of data | Software managing the data |
| Contains stored information | Provides operations to access and manage information |
| Example: Student database | Example: SQLite |

**Remember:** Database is the data; DBMS is the software that manages it. 🧠

---

# 3. Relational Database Fundamentals 📊

A relational database stores data in relations, commonly represented as tables.

Relational databases are based on the relational model introduced by Edgar F. Codd.

Let's understand the structure.

## 3.1 Table

A table represents a collection of related records.

Example: `students`

| student_id | name | course | semester |
|---:|---|---|---:|
| 101 | Aman | CSE | 3 |
| 102 | Rahul | IT | 3 |
| 103 | Sneha | CSE | 4 |

## 3.2 Row

A row represents one record in a table.

Example:

| student_id | name | course | semester |
|---:|---|---|---:|
| 101 | Aman | CSE | 3 |

This represents one student's record.

## 3.3 Column

A column represents an attribute of the records.

Examples:

- `student_id`
- `name`
- `course`
- `semester`

## 3.4 Schema

A database schema describes the logical structure of a database.

It can include:

- Tables.
- Columns.
- Data types.
- Constraints.
- Relationships.
- Indexes.
- Views.

Example:

```sql
CREATE TABLE students (
    student_id INTEGER,
    name TEXT,
    course TEXT,
    semester INTEGER
);
```

This SQL statement defines a table structure.

## 3.5 Primary Key

A primary key uniquely identifies each row in a table.

Example:

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Sneha |

Here `student_id` can act as the primary key.

Properties:

- Must uniquely identify records.
- Cannot contain NULL values.
- A table has one primary key constraint, which may consist of multiple columns.

## 3.6 Foreign Key

A foreign key establishes a relationship between tables.

Suppose we have:

**students**

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |

**courses**

| course_id | course_name | student_id |
|---:|---|---:|
| 1 | Data Structures | 101 |
| 2 | Operating Systems | 101 |
| 3 | DBMS | 102 |

The `student_id` in `courses` can reference the primary key in `students`.

This creates a relationship between the tables.

### Important distinction

- Primary key identifies a record.
- Foreign key references a key in another table or the same table.

---

# 4. Types of Databases 🧩

Databases can be categorised in different ways.

## 4.1 Relational Databases

Relational databases organise data into related tables.

Examples:

- SQLite.
- MySQL.
- PostgreSQL.
- Oracle Database.

Common characteristics:

- Structured schema.
- SQL querying.
- Relationships.
- Constraints.
- Transaction support.

## 4.2 NoSQL Databases

NoSQL databases use data models other than the traditional relational table model.

Common categories include:

| Type | Data Model | Example |
|---|---|---|
| Document | JSON-like documents | MongoDB |
| Key-value | Key-value pairs | Redis |
| Wide-column | Column families | Cassandra |
| Graph | Nodes and relationships | Neo4j |

NoSQL does not mean "no structure" or "no queries".

It describes a broad family of database systems with different data models and design trade-offs.

## 4.3 SQL vs NoSQL

| SQL Databases | NoSQL Databases |
|---|---|
| Commonly relational | Multiple data models |
| Tables and relationships | Documents, key-value, graph, etc. |
| Often predefined schemas | Schema flexibility varies |
| SQL query language | Query mechanisms vary |
| Strong relational modelling | Often designed around particular access patterns |

### Which one should you use?

It depends on:

- Data structure.
- Query patterns.
- Consistency requirements.
- Transaction requirements.
- Scalability needs.
- Operational complexity.

There is no universal winner. 😎

---

# 5. Introduction to SQL 📝

SQL stands for **Structured Query Language**.

It is a language used to define, query and manipulate data in relational database systems.

SQL is not Python.

Python is a general-purpose programming language, whereas SQL is primarily designed for working with relational data.

## 5.1 Main Categories of SQL Commands

SQL commands are commonly classified into several categories.

| Category | Full Form | Purpose |
|---|---|---|
| DDL | Data Definition Language | Define database structures |
| DML | Data Manipulation Language | Modify data |
| DQL | Data Query Language | Retrieve data |
| DCL | Data Control Language | Control permissions |
| TCL | Transaction Control Language | Manage transactions |

These categories are common educational classifications. Exact command classification can vary across references and database systems.

### DDL Commands

Examples:

```sql
CREATE
ALTER
DROP
TRUNCATE
```

Used to define or modify database structures.

### DML Commands

Examples:

```sql
INSERT
UPDATE
DELETE
```

Used to modify records.

### DQL Commands

Example:

```sql
SELECT
```

Used to retrieve records.

### DCL Commands

Examples:

```sql
GRANT
REVOKE
```

Used for permission management in systems that support these commands.

### TCL Commands

Examples:

```sql
COMMIT
ROLLBACK
SAVEPOINT
```

Used for transaction control.

---

# 6. SQLite — Our First Database Engine 🐍

Now let's move from theory to actual Python implementation!

We'll start with SQLite.

## 6.1 What Is SQLite?

SQLite is a lightweight, embedded relational database engine.

Unlike traditional client-server database systems, SQLite generally runs inside the application process.

It stores an entire database in a file.

Example:

```text
students.db
```

### Why SQLite?

- Lightweight.
- No separate database server required.
- Built into Python's standard library through `sqlite3`.
- Supports SQL.
- Supports transactions.
- Excellent for learning and small-to-medium embedded applications.

### SQLite use cases

- Desktop applications.
- Mobile applications.
- Local application storage.
- Prototypes.
- Testing.
- Embedded systems.

SQLite is not automatically the right choice for every high-concurrency, multi-server backend. Database selection depends on workload and deployment requirements.

## 6.2 Import sqlite3

Python provides the `sqlite3` module.

```python
import sqlite3

print("SQLite module imported successfully!")
```

No additional pip installation is required.

## 6.3 Creating a Database

```python
import sqlite3

connection = sqlite3.connect("students.db")

print("Database connected successfully!")

connection.close()
```

What happens?

1. Python imports SQLite support.
2. `connect()` opens or creates the database file.
3. A connection object is returned.
4. `close()` closes the connection.

**Important:** SQLite may create the database file if it does not already exist.

---

# 7. Database Connection and Cursor 🎯

Two important concepts:

1. Connection.
2. Cursor.

## 7.1 Connection Object

A connection represents an active connection to a database.

It allows Python to interact with the database.

Example:

```python
import sqlite3

connection = sqlite3.connect("students.db")
```

## 7.2 Cursor Object

A cursor is an object used to execute SQL statements and retrieve query results.

Example:

```python
cursor = connection.cursor()
```

### Architecture

```text
       PYTHON APPLICATION
                |
                v
          CONNECTION
                |
                v
            CURSOR
                |
                v
          SQL STATEMENT
                |
                v
           SQLITE DB
```

## 7.3 Executing SQL

```python
import sqlite3

connection = sqlite3.connect("students.db")

cursor = connection.cursor()

cursor.execute("""
    CREATE TABLE IF NOT EXISTS students (
        student_id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        course TEXT NOT NULL,
        semester INTEGER
    )
""")

connection.commit()

connection.close()

print("Students table created!")
```

### Explanation

`CREATE TABLE` creates the table.

`IF NOT EXISTS` avoids an error when the table already exists.

`INTEGER PRIMARY KEY` defines the primary key.

`TEXT NOT NULL` requires a non-NULL text value.

`commit()` saves the transaction.

---

# 8. CRUD Operations — The Heart of Database Programming 🔥

CRUD stands for:

- Create.
- Read.
- Update.
- Delete.

These are the four fundamental data operations.

Almost every database-backed application performs some form of CRUD.

Let's implement them using SQLite.

## 8.1 CREATE — Insert Records

SQL:

```sql
INSERT INTO students (
    name,
    course,
    semester
)
VALUES (
    'Aman',
    'CSE',
    3
);
```

Python:

```python
import sqlite3

connection = sqlite3.connect("students.db")

cursor = connection.cursor()

cursor.execute("""
    INSERT INTO students (
        name,
        course,
        semester
    )
    VALUES (?, ?, ?)
""", ("Aman", "CSE", 3))

connection.commit()

connection.close()

print("Student inserted successfully!")
```

### Why use `?`

The question marks are parameter placeholders supported by SQLite's Python interface.

They allow values to be bound separately from SQL query text.

This is safer than constructing SQL using string concatenation.

---

## 8.2 READ — Retrieve Records

SQL:

```sql
SELECT * FROM students;
```

Python:

```python
import sqlite3

connection = sqlite3.connect("students.db")

cursor = connection.cursor()

cursor.execute(
    "SELECT * FROM students"
)

students = cursor.fetchall()

for student in students:
    print(student)

connection.close()
```

Possible output:

```text
(1, 'Aman', 'CSE', 3)
```

### Important Fetch Methods

| Method | Purpose |
|---|---|
| `fetchone()` | Retrieves one row |
| `fetchmany(size)` | Retrieves up to a specified number of rows |
| `fetchall()` | Retrieves all remaining rows |

Example:

```python
cursor.execute(
    "SELECT * FROM students"
)

student = cursor.fetchone()

print(student)
```

### Important

`fetchall()` loads all remaining rows into memory.

For very large results, process rows incrementally or use `fetchmany()`.

---

## 8.3 UPDATE — Modify Records

SQL:

```sql
UPDATE students
SET semester = 4
WHERE student_id = 1;
```

Python:

```python
import sqlite3

connection = sqlite3.connect("students.db")

cursor = connection.cursor()

cursor.execute("""
    UPDATE students
    SET semester = ?
    WHERE student_id = ?
""", (4, 1))

connection.commit()

print("Rows updated:", cursor.rowcount)

connection.close()
```

### Warning! ⚠️

What happens if you forget the `WHERE` clause?

```sql
UPDATE students
SET semester = 4;
```

Every row may be updated.

Director ki emergency meeting yahin se shuru hoti hai! 😂

Always understand the scope of an UPDATE operation before executing it.

---

## 8.4 DELETE — Remove Records

SQL:

```sql
DELETE FROM students
WHERE student_id = 1;
```

Python:

```python
import sqlite3

connection = sqlite3.connect("students.db")

cursor = connection.cursor()

cursor.execute("""
    DELETE FROM students
    WHERE student_id = ?
""", (1,))

connection.commit()

print("Rows deleted:", cursor.rowcount)

connection.close()
```

### Warning

Without a WHERE clause:

```sql
DELETE FROM students;
```

All records in the table may be deleted.

The table structure remains, but its rows are removed.

---

# 9. Parameterised Queries and SQL Injection 🔐

This topic is extremely important.

Never treat SQL query construction casually.

## 9.1 Unsafe Query Construction

Consider:

```python
name = input("Enter student name: ")

query = (
    "SELECT * FROM students "
    f"WHERE name = '{name}'"
)
```

This combines user input directly into SQL.

An attacker may supply specially crafted input that changes the meaning of the query.

This vulnerability is called **SQL Injection**.

## 9.2 Safe Parameterised Query

Use placeholders:

```python
import sqlite3

name = input("Enter student name: ")

connection = sqlite3.connect("students.db")

cursor = connection.cursor()

cursor.execute(
    "SELECT * FROM students WHERE name = ?",
    (name,)
)

results = cursor.fetchall()

for result in results:
    print(result)

connection.close()
```

The SQL statement and parameter values are handled separately.

### Why is this safer?

The database driver binds values as data rather than interpreting them as SQL syntax.

### Important distinction

Parameterisation is for values.

It generally cannot be used directly for SQL identifiers such as table names or column names.

If an application needs dynamic identifiers, use strict allowlists and carefully constructed SQL.

**Golden rule: Never concatenate untrusted user input into SQL statements.** 🔐

---

# 10. WHERE, ORDER BY, LIMIT and Filtering 🔎

Database applications frequently need filtered results.

Let's understand common SQL clauses.

## 10.1 WHERE

Filters records based on a condition.

```sql
SELECT *
FROM students
WHERE course = 'CSE';
```

Python:

```python
cursor.execute(
    "SELECT * FROM students WHERE course = ?",
    ("CSE",)
)
```

## 10.2 ORDER BY

Sorts query results.

```sql
SELECT *
FROM students
ORDER BY name ASC;
```

Descending order:

```sql
SELECT *
FROM students
ORDER BY student_id DESC;
```

## 10.3 LIMIT

Restricts the number of returned rows.

```sql
SELECT *
FROM students
LIMIT 5;
```

## 10.4 AND and OR

```sql
SELECT *
FROM students
WHERE course = 'CSE'
AND semester = 3;
```

```sql
SELECT *
FROM students
WHERE course = 'CSE'
OR course = 'IT';
```

## 10.5 LIKE

Performs pattern matching.

```sql
SELECT *
FROM students
WHERE name LIKE 'A%';
```

This matches names beginning with A.

Common wildcard characters:

- `%` — zero or more characters.
- `_` — exactly one character.

Example:

```sql
SELECT *
FROM students
WHERE name LIKE '_man';
```

---

# 11. Aggregate Functions and GROUP BY 📊

Databases can calculate summaries directly.

This avoids unnecessarily transferring large datasets into Python.

## 11.1 COUNT()

Counts rows.

```sql
SELECT COUNT(*)
FROM students;
```

## 11.2 AVG()

Calculates an average.

```sql
SELECT AVG(semester)
FROM students;
```

## 11.3 MAX() and MIN()

```sql
SELECT MAX(semester)
FROM students;
```

```sql
SELECT MIN(semester)
FROM students;
```

## 11.4 SUM()

```sql
SELECT SUM(semester)
FROM students;
```

## 11.5 GROUP BY

Groups rows with matching values.

```sql
SELECT course, COUNT(*)
FROM students
GROUP BY course;
```

Possible output:

```text
CSE | 25
IT  | 18
ECE | 20
```

The values are illustrative.

## 11.6 HAVING

Filters grouped results.

```sql
SELECT course, COUNT(*)
FROM students
GROUP BY course
HAVING COUNT(*) > 10;
```

### WHERE vs HAVING

| WHERE | HAVING |
|---|---|
| Filters individual rows | Filters groups |
| Applied before grouping in logical query processing | Applied after grouping |
| Does not normally filter aggregate results directly | Commonly filters aggregate results |

---

# 12. Relationships and SQL JOINs 🔗

Real-world databases often contain multiple related tables.

Suppose we have two tables.

### students

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |
| 103 | Sneha |

### enrollments

| enrollment_id | student_id | course |
|---:|---:|---|
| 1 | 101 | Data Structures |
| 2 | 101 | DBMS |
| 3 | 102 | Operating Systems |

We want to retrieve student names with their courses.

This is where JOIN becomes useful.

## 12.1 INNER JOIN

Returns matching rows from both tables.

```sql
SELECT
    students.name,
    enrollments.course
FROM students
INNER JOIN enrollments
ON students.student_id = enrollments.student_id;
```

Result:

| name | course |
|---|---|
| Aman | Data Structures |
| Aman | DBMS |
| Rahul | Operating Systems |

Sneha does not appear because she has no matching enrollment.

## 12.2 LEFT JOIN

Returns all rows from the left table and matching rows from the right table.

```sql
SELECT
    students.name,
    enrollments.course
FROM students
LEFT JOIN enrollments
ON students.student_id = enrollments.student_id;
```

Now Sneha appears with a NULL course value.

## 12.3 RIGHT JOIN

Returns all rows from the right table and matching rows from the left table.

SQLite's support for RIGHT JOIN depends on the SQLite version; it was introduced in SQLite 3.39.0.

## 12.4 FULL OUTER JOIN

Returns matching and non-matching rows from both sides.

SQLite supports FULL OUTER JOIN in SQLite 3.39.0 and later.

### JOIN Comparison

| JOIN | Behaviour |
|---|---|
| INNER JOIN | Only matching rows |
| LEFT JOIN | All left rows plus matches |
| RIGHT JOIN | All right rows plus matches |
| FULL OUTER JOIN | All rows from both sides |

**JOINs are fundamental to relational database programming.** 🔥

---

# 13. Database Constraints 🛡️

Constraints enforce rules on stored data.

They help maintain data integrity.

## 13.1 NOT NULL

Prevents a column from storing NULL.

```sql
name TEXT NOT NULL
```

## 13.2 UNIQUE

Requires unique values.

```sql
email TEXT UNIQUE
```

## 13.3 PRIMARY KEY

Uniquely identifies records.

```sql
student_id INTEGER PRIMARY KEY
```

## 13.4 FOREIGN KEY

Enforces a relationship with another table.

```sql
FOREIGN KEY (student_id)
REFERENCES students(student_id)
```

## 13.5 CHECK

Enforces a condition.

```sql
semester INTEGER CHECK(
    semester BETWEEN 1 AND 8
)
```

### Why constraints matter

Suppose a student record contains:

```text
semester = 25
```

If the database has an appropriate CHECK constraint, it can reject the invalid value.

Validation should exist at multiple layers:

- User interface.
- Application logic.
- Database constraints.

**Never rely only on frontend validation.** 🔐

---

# 14. Database Normalisation 🧠

Database normalisation is the process of organising relational data to reduce undesirable redundancy and modification anomalies.

Let's understand with an example.

## 14.1 Unnormalised Data

Imagine a table:

| student_id | student_name | course1 | course2 |
|---:|---|---|---|
| 101 | Aman | DBMS | OS |
| 102 | Rahul | DSA | COA |

Problems:

- Fixed number of course columns.
- Difficult to add more courses.
- Repeated structural patterns.
- Complicated querying.

A better design separates entities.

### students

| student_id | name |
|---:|---|
| 101 | Aman |
| 102 | Rahul |

### courses

| course_id | course_name |
|---:|---|
| 1 | DBMS |
| 2 | OS |
| 3 | DSA |

### enrollments

| student_id | course_id |
|---:|---:|
| 101 | 1 |
| 101 | 2 |
| 102 | 3 |

Now relationships are represented more cleanly.

## 14.2 First Normal Form — 1NF

A relation is in 1NF when its attributes contain values from their defined domains without repeating groups or non-atomic collections in individual cells under the traditional introductory formulation.

Example of a problematic design:

| student_id | courses |
|---:|---|
| 101 | DBMS, OS, DSA |

A better design stores course enrolments as separate rows.

## 14.3 Second Normal Form — 2NF

A relation is in 2NF when it is in 1NF and every non-prime attribute is fully functionally dependent on each candidate key.

It primarily addresses partial dependencies on composite candidate keys.

## 14.4 Third Normal Form — 3NF

A relation is in 3NF when it is in 2NF and non-prime attributes do not have inappropriate transitive dependencies on candidate keys.

A common simplified explanation:

Non-key attributes should depend on the key, the whole key and nothing but the key.

### Why normalisation matters

- Reduces unnecessary duplication.
- Improves consistency.
- Prevents modification anomalies.
- Makes relationships clearer.

### Important engineering note

Normalisation is a design tool, not a requirement to split every possible column into separate tables.

Some systems intentionally use denormalisation for performance or reporting.

---

# 15. Transactions and ACID Properties ⚙️

This is one of the most important database concepts.

Imagine a banking transfer.

Account A has ₹5,000.

Account B has ₹2,000.

You transfer ₹1,000 from A to B.

Two operations must happen:

1. Subtract ₹1,000 from A.
2. Add ₹1,000 to B.

What if the application crashes after subtracting money but before adding it?

That's a serious consistency problem! 😨

Transactions solve this class of problem.

## 15.1 What Is a Transaction?

A transaction is a logical unit of database work that is committed or rolled back as a unit.

Example:

```sql
BEGIN;

UPDATE accounts
SET balance = balance - 1000
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 1000
WHERE account_id = 2;

COMMIT;
```

If an error occurs before committing, the transaction can be rolled back.

## 15.2 ACID Properties

ACID represents four important transaction properties.

### A — Atomicity

A transaction is treated as an indivisible unit.

Either its changes are committed together, or they are rolled back.

### C — Consistency

A transaction should preserve defined database integrity rules.

It moves the database from one valid state to another, assuming the transaction and constraints are correctly designed.

### I — Isolation

Concurrent transactions should not interfere in ways that violate the database's isolation guarantees.

The exact behaviour depends on the database isolation model.

### D — Durability

Once a transaction is committed, its changes are expected to survive failures covered by the database's durability guarantees.

### ACID Summary

| Property | Meaning |
|---|---|
| Atomicity | All-or-nothing transaction |
| Consistency | Preserve integrity |
| Isolation | Control concurrent interaction |
| Durability | Committed changes persist |

## 15.3 Python Transaction Example

```python
import sqlite3

connection = sqlite3.connect("bank.db")

try:

    cursor = connection.cursor()

    cursor.execute(
        "UPDATE accounts SET balance = balance - ? "
        "WHERE account_id = ?",
        (1000, 1)
    )

    cursor.execute(
        "UPDATE accounts SET balance = balance + ? "
        "WHERE account_id = ?",
        (1000, 2)
    )

    connection.commit()

    print("Transfer completed!")

except sqlite3.Error:

    connection.rollback()

    print("Transaction rolled back.")

finally:

    connection.close()
```

This is a simplified demonstration.

A production transfer must also validate account existence, sufficient funds, currency rules, transaction identity and concurrency behaviour.

---

# 16. Python Database Context Managers 🐍

Python's SQLite connection supports context-manager usage.

Example:

```python
import sqlite3

with sqlite3.connect("students.db") as connection:

    cursor = connection.cursor()

    cursor.execute(
        "SELECT * FROM students"
    )

    records = cursor.fetchall()

    for record in records:
        print(record)
```

The connection context manager manages transaction commit or rollback behaviour when leaving the block.

**Important:** The connection context manager does not itself close the connection.

For explicit resource closure, use a `try/finally` pattern or a suitable context-management wrapper.

Example:

```python
import sqlite3
from contextlib import closing

with closing(
    sqlite3.connect("students.db")
) as connection:

    with connection:

        cursor = connection.cursor()

        cursor.execute(
            "SELECT * FROM students"
        )

        print(cursor.fetchall())
```

Here:

- `closing()` ensures the connection is closed.
- The inner connection context manages transaction behaviour.

This distinction matters in production-quality code.

---

# 17. Database Indexing and Performance ⚡

Suppose a database contains 10 million student records.

You execute:

```sql
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

Without an appropriate index, the database may need to examine many rows.

An index can help locate matching records more efficiently.

## 17.1 What Is an Index?

A database index is an auxiliary data structure that helps the database locate records efficiently.

Example:

```sql
CREATE INDEX idx_students_email
ON students(email);
```

Now the database can use the index for suitable queries.

## 17.2 Benefits

- Faster lookups.
- Improved filtering.
- Better join performance in suitable cases.
- Faster ordering in some query plans.

## 17.3 Trade-offs

Indexes are not free.

They can:

- Consume additional storage.
- Increase INSERT overhead.
- Increase UPDATE overhead.
- Increase DELETE overhead.
- Require maintenance.

### Important

An index does not guarantee that every query becomes faster.

The database query planner chooses whether an index is useful.

## 17.4 Query Plan

SQLite provides:

```sql
EXPLAIN QUERY PLAN
SELECT *
FROM students
WHERE email = 'aman@example.com';
```

This helps inspect the query strategy chosen by SQLite.

**Professional rule:** Measure query performance and inspect query plans before adding indexes everywhere. 🔥

---

# 18. SQLite Data Types and NULL Handling 📦

SQLite uses a dynamic type system with storage classes.

Common storage classes:

| Storage Class | Description |
|---|---|
| NULL | Missing or NULL value |
| INTEGER | Signed integer |
| REAL | Floating-point number |
| TEXT | Text data |
| BLOB | Binary data |

SQLite also uses type affinity in its column declarations.

For example:

```sql
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    price REAL,
    stock INTEGER
);
```

### What Is NULL?

NULL represents missing or unknown data.

It is not the same as:

- Zero.
- Empty string.
- False.

Use:

```sql
SELECT *
FROM students
WHERE email IS NULL;
```

Do not write:

```sql
WHERE email = NULL;
```

Use `IS NULL` or `IS NOT NULL`.

---

# 19. Database Security Fundamentals 🔐

Database security is not optional.

Applications often store sensitive information.

Examples:

- Personal information.
- Financial records.
- Authentication data.
- User activity.
- Private messages.

## 19.1 SQL Injection Prevention

Use parameterised queries.

Never concatenate untrusted values into SQL.

## 19.2 Least Privilege

Give database users only the permissions required for their responsibilities.

A reporting service generally should not need permission to delete every database record.

## 19.3 Protect Sensitive Data

Avoid storing passwords as plain text.

Use a dedicated password-hashing algorithm such as Argon2id, scrypt or bcrypt through a well-maintained library.

Do not use ordinary SHA-256 alone as a password-storage strategy.

## 19.4 Database Backups

A backup strategy should consider:

- Backup frequency.
- Retention.
- Encryption.
- Storage location.
- Restoration testing.
- Recovery objectives.

A backup that has never been tested is not a fully verified recovery strategy.

## 19.5 Avoid Exposing Database Files

For SQLite applications, protect database files through appropriate filesystem permissions and deployment controls.

Do not place sensitive database files in publicly accessible directories.

---

# 20. Industry Reality Check 🏢🔥

## Scenario: The Student Management System Is Losing Updates

**This is a hypothetical engineering simulation, not a claim about a real organisation.**

Imagine a college launches a student portal.

Students can update their profiles.

Initially, everything works.

After some time, users report:

> "I updated my profile, but the old information is still appearing!"

The engineering team must investigate.

### Step 1 — Reproduce the Problem

Identify:

- Which student record is affected?
- Which field was updated?
- Did the API return success?
- Does the problem happen consistently?

Never debug based only on vague reports.

### Step 2 — Inspect the API Request

Example:

```http
PATCH /students/101
Content-Type: application/json

{
    "semester": 4
}
```

Verify the request payload.

### Step 3 — Inspect the SQL Query

Potential implementation:

```sql
UPDATE students
SET semester = ?
WHERE student_id = ?;
```

Check the bound values.

Could the application be passing the wrong student ID?

### Step 4 — Check Transaction Behaviour

Was the transaction committed?

If the application performs an update but fails before commit, the changes may be rolled back.

### Step 5 — Inspect Database Constraints

Could a constraint reject the update?

Check:

- NOT NULL.
- UNIQUE.
- CHECK.
- FOREIGN KEY.

### Step 6 — Check Concurrency

Could two operations update the same record?

Investigate transaction boundaries and concurrency behaviour.

### Step 7 — Check Caching

Maybe the database is correct, but the application is showing cached information.

Inspect:

- API responses.
- Application cache.
- Local storage.
- Database query results.

## Root-Cause Matrix

| Layer | Possible Failure | Investigation |
|---|---|---|
| Frontend | Incorrect field submitted | Inspect request |
| API | Incorrect payload handling | Backend logs |
| SQL | Incorrect WHERE condition | Query inspection |
| Transaction | Missing commit or rollback | Transaction tracing |
| Constraints | Invalid data rejected | Database error |
| Concurrency | Conflicting updates | Transaction analysis |
| Cache | Old information displayed | Cache inspection |

### Engineering Lesson

A database-backed application requires correctness across multiple layers.

A successful UI action does not prove that data was persisted correctly.

**Trace the data from frontend request to SQL operation to committed database state.** 🕵️

---

# 21. Mini Project — Student Management System 🎓

Ab theory ko combine karke ek proper Python project banate hain!

## Project Objective

Create a command-line Student Management System using Python and SQLite.

### Features

- Add student.
- Display all students.
- Search student.
- Update student.
- Delete student.
- Store records persistently.

## Step 1 — Project Structure

```text
student-management/
│
├── main.py
├── database.py
├── requirements.txt
└── students.db
```

No third-party package is required.

`students.db` will be created automatically when the application runs.

## Step 2 — database.py

```python
import sqlite3


DATABASE = "students.db"


def get_connection():

    connection = sqlite3.connect(DATABASE)

    connection.execute(
        "PRAGMA foreign_keys = ON"
    )

    return connection


def create_table():

    with get_connection() as connection:

        connection.execute("""
            CREATE TABLE IF NOT EXISTS students (

                student_id INTEGER PRIMARY KEY AUTOINCREMENT,

                name TEXT NOT NULL,

                email TEXT NOT NULL UNIQUE,

                course TEXT NOT NULL,

                semester INTEGER NOT NULL
                CHECK(semester BETWEEN 1 AND 8)

            )
        """)


def add_student(name, email, course, semester):

    with get_connection() as connection:

        connection.execute("""
            INSERT INTO students (
                name,
                email,
                course,
                semester
            )
            VALUES (?, ?, ?, ?)
        """, (name, email, course, semester))


def get_all_students():

    with get_connection() as connection:

        cursor = connection.execute("""
            SELECT *
            FROM students
            ORDER BY student_id
        """)

        return cursor.fetchall()


def search_student(student_id):

    with get_connection() as connection:

        cursor = connection.execute("""
            SELECT *
            FROM students
            WHERE student_id = ?
        """, (student_id,))

        return cursor.fetchone()


def update_student(student_id, name, course, semester):

    with get_connection() as connection:

        cursor = connection.execute("""
            UPDATE students
            SET name = ?,
                course = ?,
                semester = ?
            WHERE student_id = ?
        """, (name, course, semester, student_id))

        return cursor.rowcount


def delete_student(student_id):

    with get_connection() as connection:

        cursor = connection.execute("""
            DELETE FROM students
            WHERE student_id = ?
        """, (student_id,))

        return cursor.rowcount
```

### Understanding the database module

`get_connection()` creates a connection.

`create_table()` creates the table if it does not exist.

`add_student()` inserts a record.

`get_all_students()` retrieves all records.

`search_student()` retrieves one student.

`update_student()` modifies an existing student.

`delete_student()` removes a student.

The connection context manager commits successful transactions and rolls back when an exception escapes the block.

## Step 3 — main.py

```python
from database import (
    create_table,
    add_student,
    get_all_students,
    search_student,
    update_student,
    delete_student
)


def display_students():

    students = get_all_students()

    if not students:

        print("\nNo students found.")

        return

    print("\nSTUDENT RECORDS")
    print("-" * 60)

    for student in students:

        print(
            f"ID: {student[0]} | "
            f"Name: {student[1]} | "
            f"Email: {student[2]} | "
            f"Course: {student[3]} | "
            f"Semester: {student[4]}"
        )


def main():

    create_table()

    while True:

        print("\nSTUDENT MANAGEMENT SYSTEM")
        print("1. Add Student")
        print("2. View Students")
        print("3. Search Student")
        print("4. Update Student")
        print("5. Delete Student")
        print("6. Exit")

        choice = input("\nEnter choice: ").strip()

        try:

            if choice == "1":

                name = input("Name: ").strip()
                email = input("Email: ").strip()
                course = input("Course: ").strip()
                semester = int(input("Semester: "))

                if not name or not email or not course:
                    raise ValueError("Fields cannot be empty.")

                add_student(
                    name,
                    email,
                    course,
                    semester
                )

                print("Student added successfully!")

            elif choice == "2":

                display_students()

            elif choice == "3":

                student_id = int(
                    input("Enter student ID: ")
                )

                student = search_student(student_id)

                if student:
                    print(student)
                else:
                    print("Student not found.")

            elif choice == "4":

                student_id = int(
                    input("Student ID: ")
                )

                name = input("New name: ").strip()
                course = input("New course: ").strip()
                semester = int(
                    input("New semester: ")
                )

                updated = update_student(
                    student_id,
                    name,
                    course,
                    semester
                )

                if updated:
                    print("Student updated!")
                else:
                    print("Student not found.")

            elif choice == "5":

                student_id = int(
                    input("Student ID: ")
                )

                deleted = delete_student(student_id)

                if deleted:
                    print("Student deleted!")
                else:
                    print("Student not found.")

            elif choice == "6":

                print("Application closed.")

                break

            else:

                print("Invalid choice.")

        except ValueError as error:

            print("Invalid input:", error)

        except Exception as error:

            print("Operation failed:", error)


if __name__ == "__main__":

    main()
```

## Step 4 — Execute

```bash
python main.py
```

Possible menu:

```text
STUDENT MANAGEMENT SYSTEM

1. Add Student
2. View Students
3. Search Student
4. Update Student
5. Delete Student
6. Exit

Enter choice:
```

### What did we build?

A complete basic CRUD application.

It stores records in a database file.

Close the application, reopen it and the records remain available. 🎉

### Engineering improvements

Before treating this as production-ready, add:

- Email format validation.
- Better input validation.
- Dedicated logging.
- More specific exception handling.
- Automated tests.
- Database backup strategy.
- Configuration management.
- Proper application layering.
- Migration strategy.

The current project is a learning implementation, not a production-grade student information system.

---

# 22. Testing Database Applications 🧪

Database code must be tested.

A function returning a value does not automatically prove that the database operation is correct.

Test:

- Record insertion.
- Record retrieval.
- Record modification.
- Record deletion.
- Duplicate email handling.
- Invalid semester rejection.
- Missing student handling.
- Transaction rollback.

## Example Unit Test Using pytest

Install:

```bash
python -m pip install pytest
```

Create:

```text
test_database.py
```

Example:

```python
import sqlite3
import pytest


@pytest.fixture
def connection():

    connection = sqlite3.connect(":memory:")

    connection.execute("""
        CREATE TABLE students (
            student_id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            email TEXT UNIQUE
        )
    """)

    yield connection

    connection.close()


def test_insert_student(connection):

    connection.execute("""
        INSERT INTO students (
            student_id,
            name,
            email
        )
        VALUES (?, ?, ?)
    """, (101, "Aman", "aman@example.com"))

    result = connection.execute("""
        SELECT name
        FROM students
        WHERE student_id = ?
    """, (101,)).fetchone()

    assert result == ("Aman",)


def test_duplicate_email_rejected(connection):

    connection.execute("""
        INSERT INTO students
        VALUES (?, ?, ?)
    """, (101, "Aman", "aman@example.com"))

    with pytest.raises(sqlite3.IntegrityError):

        connection.execute("""
            INSERT INTO students
            VALUES (?, ?, ?)
        """, (102, "Rahul", "aman@example.com"))
```

Run:

```bash
python -m pytest -v
```

### Why use `:memory:`?

SQLite's `:memory:` database creates an in-memory database.

It is useful for isolated tests because the test database does not need a persistent file.

Each independent connection to `:memory:` generally gets its own database.

---

# 23. Database Performance and Engineering Trade-offs ⚖️

| Technique | Advantage | Trade-off |
|---|---|---|
| Indexing | Faster suitable queries | Extra storage and write overhead |
| Normalisation | Reduces redundancy | May require more joins |
| Denormalisation | Can simplify or speed read-heavy access | Data duplication and consistency complexity |
| Transactions | Preserves grouped operations | Transaction management overhead |
| Connection pooling | Reuses connections | Requires lifecycle management |
| Pagination | Smaller result sets | Multiple requests |
| Prepared/parameterised queries | Safer query parameter handling | Query structure still needs careful design |
| Caching | Reduces repeated database reads | Cache invalidation complexity |

### Professional rule

Do not optimise blindly.

First measure the actual workload.

Then inspect:

- Query plans.
- Query latency.
- Database locks.
- Index usage.
- Connection utilisation.
- Memory consumption.

---

# 24. AKTU Examination Preparation 🎓

## 24.1 Important Definitions

**Database:** An organised collection of data.

**DBMS:** Software used to create, manage and access databases.

**RDBMS:** A database management system based on the relational model.

**SQL:** A language used to define, manipulate and query relational data.

**Primary Key:** A key that uniquely identifies records in a relation.

**Foreign Key:** An attribute or set of attributes referencing a key in another or the same relation.

**CRUD:** Create, Read, Update and Delete operations.

**Transaction:** A logical unit of database work.

**Normalisation:** A process of organising relational data to reduce redundancy and anomalies.

**Index:** An auxiliary data structure that helps locate database records efficiently.

## 24.2 Important AKTU Questions

### Short Answer Questions

1. Define database.
2. What is DBMS?
3. Differentiate between DBMS and RDBMS.
4. What is a primary key?
5. Define foreign key.
6. What is SQL?
7. What are CRUD operations?
8. Define database transaction.
9. What is an index?
10. What is normalisation?
11. Define SQL injection.
12. What is SQLite?

### Long Answer Questions

1. Explain database architecture and DBMS.
2. Explain relational database concepts with examples.
3. Explain SQL command categories.
4. Explain CRUD operations.
5. Explain primary key and foreign key.
6. Explain SQL JOIN operations.
7. Explain database normalisation and its normal forms.
8. Explain ACID properties of transactions.
9. Explain database indexing and its advantages.
10. Explain SQL injection and its prevention.

### Programming Questions

1. Write a Python program to connect to SQLite.
2. Create a database table using Python.
3. Implement INSERT, SELECT, UPDATE and DELETE.
4. Write a program to search student records.
5. Demonstrate parameterised queries.
6. Implement transaction handling.
7. Develop a Student Management System.

---

# 25. Interview Preparation 💼

### Q1. What is the difference between a database and DBMS?

A database is an organised collection of data.

A DBMS is the software used to manage that data.

### Q2. What is the difference between SQL and SQLite?

SQL is a query language.

SQLite is an embedded relational database engine that supports SQL.

### Q3. What is a primary key?

A primary key uniquely identifies each record in a table and cannot contain NULL values.

### Q4. What is a foreign key?

A foreign key establishes a referential relationship with a key in another or the same table.

### Q5. What are CRUD operations?

Create, Read, Update and Delete are fundamental database operations.

### Q6. What is SQL injection?

SQL injection is a vulnerability in which untrusted input changes the intended meaning of an SQL statement.

### Q7. How can SQL injection be prevented?

Use parameterised queries, appropriate database permissions and safe query construction.

### Q8. What is a database transaction?

A transaction is a logical unit of work that is committed or rolled back as a unit.

### Q9. Explain ACID properties.

Atomicity, Consistency, Isolation and Durability describe important transaction guarantees.

### Q10. What is database indexing?

Indexing uses an auxiliary data structure to improve the efficiency of suitable queries.

### Q11. What is the difference between WHERE and HAVING?

WHERE filters rows before grouping, while HAVING filters groups after grouping.

### Q12. What is database normalisation?

It is the process of organising relational data to reduce redundancy and undesirable modification anomalies.

### Q13. What is the purpose of `commit()`?

It commits the current transaction, making its changes permanent according to the database's transaction guarantees.

### Q14. What is the purpose of `rollback()`?

It discards uncommitted transaction changes.

### Q15. What is the difference between `fetchone()` and `fetchall()`?

`fetchone()` retrieves one row.

`fetchall()` retrieves all remaining rows.

---

# 26. Multiple Choice Questions 📝

**Q1. What does DBMS stand for?**

A. Database Management System  
B. Data Backup Management Software  
C. Database Machine Service  
D. Data Binary Management System  

**Answer:** A

**Q2. Which SQL command retrieves records?**

A. INSERT  
B. SELECT  
C. UPDATE  
D. DELETE  

**Answer:** B

**Q3. Which key uniquely identifies a record?**

A. Foreign Key  
B. Candidate Value  
C. Primary Key  
D. Duplicate Key  

**Answer:** C

**Q4. Which Python module provides SQLite support?**

A. mysql  
B. sqlite3  
C. database  
D. sqlclient  

**Answer:** B

**Q5. Which method saves a transaction?**

A. save()  
B. commit()  
C. store()  
D. persist()  

**Answer:** B

**Q6. Which method retrieves all remaining query rows?**

A. fetchone()  
B. fetchmany()  
C. fetchall()  
D. getall()  

**Answer:** C

**Q7. Which property represents all-or-nothing transaction behaviour?**

A. Consistency  
B. Atomicity  
C. Isolation  
D. Durability  

**Answer:** B

**Q8. Which SQL clause filters grouped results?**

A. WHERE  
B. ORDER BY  
C. HAVING  
D. LIMIT  

**Answer:** C

**Q9. Which command creates an index?**

A. MAKE INDEX  
B. CREATE INDEX  
C. INSERT INDEX  
D. ADD INDEX  

**Answer:** B

**Q10. Which technique helps prevent SQL injection?**

A. String concatenation  
B. Parameterised queries  
C. Removing all spaces  
D. Disabling constraints  

**Answer:** B

---

# 27. Engineering Challenges 🧩

## Beginner

1. Create a SQLite database.
2. Create a students table.
3. Insert five student records.
4. Retrieve all records.
5. Update a student's semester.
6. Delete a student record.

## Intermediate

1. Build a Student Management System.
2. Add email uniqueness validation.
3. Implement student search.
4. Create student and course tables.
5. Implement INNER JOIN.
6. Write tests using an in-memory database.

## Advanced

1. Build a transaction-safe banking simulation.
2. Implement pagination for database queries.
3. Compare query performance with and without indexes.
4. Design a normalised student-course database.
5. Build a reusable database access layer.
6. Implement a migration strategy for schema changes.

---

# 28. Career Connection — Why Database Programming Matters 🚀

Almost every major software system depends on data storage.

| Engineering Domain | Database Usage |
|---|---|
| Backend Development | Persistent application data |
| Android Development | Local and remote application storage |
| Operating Systems | System configuration and metadata |
| E-commerce | Products, orders and payments |
| Banking | Accounts and transactions |
| Data Engineering | Data storage and processing |
| AI Engineering | Datasets and application records |
| Cloud Computing | Managed database services |
| DevOps | Monitoring and operational data |

### Connection to Your Systems Engineering Path

Understanding databases helps you build applications that preserve state.

For Android engineering, SQLite concepts also connect to local application persistence.

Later, you may encounter:

- SQLite internals.
- Database file structures.
- Transaction management.
- Indexing.
- Query optimisation.
- PostgreSQL architecture.
- Database-backed APIs.
- Distributed data systems.

### Career Progression

```text
Python Fundamentals
       |
       v
SQL Fundamentals
       |
       v
SQLite Programming
       |
       v
Database Design
       |
       v
Backend Development
       |
       v
PostgreSQL / MySQL
       |
       v
Distributed Data Systems
```

**A good software engineer does not just process data; they understand how to store, protect and retrieve it correctly.** 🧠

---

# 29. Chapter Completion Checklist ✅

## Conceptual Understanding

- [ ] Define database and DBMS.
- [ ] Explain relational databases.
- [ ] Understand tables, rows and columns.
- [ ] Explain primary and foreign keys.
- [ ] Understand SQL command categories.
- [ ] Explain CRUD operations.
- [ ] Understand SQL filtering and sorting.
- [ ] Explain aggregate functions.
- [ ] Understand JOIN operations.
- [ ] Explain database constraints.
- [ ] Understand normalisation.
- [ ] Explain ACID properties.
- [ ] Understand transactions.
- [ ] Explain indexing.
- [ ] Understand SQL injection prevention.

## Python Implementation

- [ ] Import `sqlite3`.
- [ ] Create a database.
- [ ] Establish a database connection.
- [ ] Create tables.
- [ ] Insert records.
- [ ] Retrieve records.
- [ ] Update records.
- [ ] Delete records.
- [ ] Use parameterised queries.
- [ ] Handle database exceptions.
- [ ] Commit and roll back transactions.
- [ ] Build the Student Management System.
- [ ] Test database operations.

---

# 30. Final Revision — The Complete Database Workflow 🧠

Let's connect everything.

A Python application receives student information through an API.

It validates the data.

Then it stores the record in a database.

Later, another request retrieves that record.

```text
        PYTHON APPLICATION
                 |
                 v
           API REQUEST
                 |
                 v
          INPUT VALIDATION
                 |
                 v
          DATABASE LAYER
                 |
                 v
            SQL QUERY
                 |
                 v
             DBMS
                 |
                 v
            DATABASE
                 |
                 v
         STORED RECORDS
                 |
                 v
          SQL QUERY RESULT
                 |
                 v
        PYTHON APPLICATION
                 |
                 v
          API RESPONSE
```

Every component has a responsibility.

- Python handles application logic.
- APIs provide communication interfaces.
- SQL describes database operations.
- DBMS executes and manages database work.
- Transactions help preserve consistency.
- Constraints protect data integrity.
- Indexes help suitable queries perform efficiently.

**This is how a Python application becomes a persistent, database-backed application.** 🗄️🔥

---

# 31. References & Further Learning 📚

1. Python SQLite Documentation:  
   https://docs.python.org/3/library/sqlite3.html

2. SQLite Official Documentation:  
   https://www.sqlite.org/docs.html

3. SQLite SQL Language Reference:  
   https://www.sqlite.org/lang.html

4. PostgreSQL Documentation:  
   https://www.postgresql.org/docs/

5. MySQL Documentation:  
   https://dev.mysql.com/doc/

6. OWASP SQL Injection Prevention:  
   https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html

7. Python DB-API Specification — PEP 249:  
   https://peps.python.org/pep-0249/

8. SQLite Query Planner:  
   https://www.sqlite.org/queryplanner.html

---

# 🎉 CHAPTER 37 COMPLETED!

YAAAAAR! 😂🔥 Ab Python ke paas permanent memory aa gayi!

Aaj humne sirf SQLite connect nahi kiya. Humne database architecture, SQL, CRUD, relationships, JOINs, normalisation, transactions, ACID properties, indexing aur security fundamentals cover kiye. 🗄️🧠

Ab tum ek application bana sakte ho jo:

- Data persistently store kare. 💾
- Records retrieve kare. 🔎
- Information update kare. ✏️
- Unnecessary records delete kare. 🗑️
- Related tables join kare. 🔗
- Transactions manage kare. ⚙️
- SQL injection se protection implement kare. 🔐

Aur yaad rakhna:

**Database mein data save kar dena easy hai; us data ko correct, consistent, secure aur efficiently accessible rakhna actual engineering hai.** 🚀

## NEXT CHAPTER — CHAPTER 38: Automation, Concurrency & System Scripting 🤖

Agli meeting mein hum Python ko automation engineer banayenge! 😂

Topics:

- System automation.
- File and directory automation.
- Subprocess management.
- Operating system interaction.
- Threads and processes.
- Concurrency fundamentals.
- Background tasks.
- Scheduling and automation workflows.
- Practical system scripting.

**Meeting adjourned! Database connected, transaction committed, aur records safe!** 😂🗄️🐍🔥
