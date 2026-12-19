
# Chapter 29 — JDBC, Database Connectivity & SQL Integration

### ☕ Java Programming Internship — Day 29

**Role:** Junior Java Backend Developer Intern  
**Department:** Database Engineering & Backend Development  
**Level:** Beginner → Intermediate → Engineering Challenge

---

# 🎯 1. Learning Objectives

By the end of this chapter, you will understand:

| No. | Topic |
|---|---|
| 1 | Introduction to Databases |
| 2 | File Storage vs Database |
| 3 | Database Fundamentals |
| 4 | Relational Database Concepts |
| 5 | Tables, Rows and Columns |
| 6 | Primary Keys |
| 7 | Foreign Keys |
| 8 | SQL Fundamentals |
| 9 | DDL, DML, DQL and TCL |
| 10 | Introduction to JDBC |
| 11 | JDBC Architecture |
| 12 | JDBC Drivers |
| 13 | JDBC Workflow |
| 14 | DriverManager |
| 15 | Connection Interface |
| 16 | Statement |
| 17 | PreparedStatement |
| 18 | ResultSet |
| 19 | CRUD Operations |
| 20 | INSERT |
| 21 | SELECT |
| 22 | UPDATE |
| 23 | DELETE |
| 24 | SQL Injection |
| 25 | Transactions |
| 26 | Commit and Rollback |
| 27 | Batch Processing |
| 28 | Connection Pooling |
| 29 | Database Exception Handling |
| 30 | Student Management System Project |

---

# 🧸 PART A — DATABASE FUNDAMENTALS

# 2. What Is a Database?

Imagine tumhare paas ek school hai.

School mein students ka data hai:

```text
Aman  → CSE → 90 Marks

Rahul → ECE → 80 Marks

Sneha → IT  → 95 Marks
```

Ab principal ko information systematically store karni hai.

Har baar notebook mein search karna difficult ho sakta hai.

Isliye hum ek organized digital storage system use karte hain.

That is a database.

### Definition

A Database is an organized collection of data that can be stored, accessed, managed and updated efficiently.

Simple language:

**Database ek digital cupboard hai jisme information systematically rakhi jaati hai.** 🗄️

### Examples

- Student Database.
- Banking Database.
- Hospital Database.
- Railway Reservation Database.
- E-commerce Database.
- Employee Database.

### Real-Life Applications

| Application | Database Stores |
|---|---|
| Instagram | Users, posts, comments |
| Banking App | Accounts, transactions |
| College Portal | Students, subjects, marks |
| Amazon | Products, customers, orders |
| Railway System | Trains, passengers, bookings |
| Hospital | Patients, doctors, appointments |

---

# 3. What Is DBMS?

DBMS stands for:

**Database Management System.**

Imagine database ek cupboard hai.

Lekin cupboard ko manage karne ke liye ek manager bhi chahiye.

That manager is the DBMS.

### Definition

A DBMS is software used to create, store, retrieve, update and manage databases.

Examples:

- MySQL.
- PostgreSQL.
- Oracle Database.
- Microsoft SQL Server.
- SQLite.

### Database vs DBMS

| Database | DBMS |
|---|---|
| Organized collection of data | Software that manages data |
| Stores information | Provides tools to manage information |
| Example: Student database | Example: MySQL |

### Simple Diagram

```text
          USER
            |
            ▼
           DBMS
            |
            ▼
         DATABASE
            |
            ▼
       STORED DATA
```

---

# 4. What Is RDBMS?

RDBMS stands for:

**Relational Database Management System.**

It stores structured data in tables and supports relationships between tables.

Example:

### Student Table

| ID | Name | Department |
|---:|---|---|
| 1 | Aman | CSE |
| 2 | Rahul | ECE |
| 3 | Sneha | IT |

### Marks Table

| Student_ID | Subject | Marks |
|---:|---|---:|
| 1 | Java | 90 |
| 2 | Java | 80 |
| 3 | Java | 95 |

Notice something?

Student table mein ID hai.

Marks table mein Student_ID hai.

These identifiers allow us to establish relationships between tables.

This is the relational model.

---

# 5. What Is a Table?

A table stores related data in rows and columns.

Example:

### Students

| ID | Name | Age | Marks |
|---:|---|---:|---:|
| 101 | Aman | 20 | 90 |
| 102 | Rahul | 21 | 80 |
| 103 | Sneha | 20 | 95 |

### What Is a Row?

A row represents one record.

Example:

```text
101 | Aman | 20 | 90
```

This is one student's record.

### What Is a Column?

A column represents an attribute.

Examples:

- ID
- Name
- Age
- Marks

### What Is a Field?

A field is an individual value at a row-column intersection.

Example:

```text
Aman
```

is the Name field value for student 101.

### Important Terminology

| Term | Meaning |
|---|---|
| Table | Collection of related records |
| Row | One record |
| Column | One attribute |
| Field | Individual value |
| Schema | Database structure |
| Record | A row of data |

---

# 6. What Is a Primary Key?

Imagine college mein do students ka same name ho sakta hai.

```text
Aman
Aman
```

Ab kaun sa Aman?

Confusion! 😂

Isliye har student ko unique ID dete hain.

Example:

| Student_ID | Name |
|---:|---|
| 101 | Aman |
| 102 | Aman |

Student_ID is the Primary Key.

### Definition

A Primary Key is a column or combination of columns that uniquely identifies each row in a table.

### Primary Key Properties

1. Values must be unique.
2. Primary key columns cannot contain NULL.
3. A table has only one primary key constraint.
4. A primary key may contain multiple columns (composite primary key).

Example:

```sql
CREATE TABLE Students (

    student_id INT PRIMARY KEY,

    name VARCHAR(100),

    marks INT

);
```

Here:

```sql
student_id INT PRIMARY KEY
```

defines the primary key.

---

# 7. What Is a Foreign Key?

Imagine do tables hain:

### Departments

| Department_ID | Department_Name |
|---:|---|
| 1 | CSE |
| 2 | ECE |
| 3 | IT |

### Students

| Student_ID | Name | Department_ID |
|---:|---|---:|
| 101 | Aman | 1 |
| 102 | Rahul | 2 |
| 103 | Sneha | 3 |

Students table ka Department_ID, Departments table ko reference karta hai.

This is a Foreign Key.

### Definition

A Foreign Key is a column or set of columns that references a candidate key, usually the primary key, in another table or the same table.

Example:

```sql
CREATE TABLE Departments (

    department_id INT PRIMARY KEY,

    department_name VARCHAR(100)

);
```

```sql
CREATE TABLE Students (

    student_id INT PRIMARY KEY,

    name VARCHAR(100),

    department_id INT,

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)

);
```

### Why Foreign Keys?

They help maintain referential integrity.

Meaning:

A student cannot reference a department that does not exist, unless the relationship design explicitly permits such a value.

### Primary Key vs Foreign Key

| Primary Key | Foreign Key |
|---|---|
| Uniquely identifies rows | References another table's key |
| Cannot be NULL | Can be NULL unless restricted |
| Unique | Can contain repeated values |
| One primary key constraint per table | Multiple foreign key constraints possible |

---

# 8. Other Important Database Keys

### Candidate Key

A minimal set of attributes that can uniquely identify a row.

### Super Key

Any set of attributes that uniquely identifies a row, including candidate keys and their supersets.

### Composite Key

A key consisting of multiple columns.

Example:

```sql
PRIMARY KEY (student_id, subject_id)
```

### Unique Key

A constraint that ensures values are unique.

Exact NULL behavior can differ between database systems.

---

# 📁 PART B — FILE STORAGE VS DATABASE

# 9. Why Not Just Use Files?

Imagine storing 1 million student records in a simple text file.

You want to find:

"All students from CSE who scored above 80."

You may have to read and inspect a huge amount of data.

A relational database can use SQL queries and indexes to make such operations more efficient.

### Comparison

| File Storage | Database |
|---|---|
| Stores raw or structured file content | Manages structured data |
| Manual parsing may be required | SQL queries available |
| Relationships require custom logic | Supports relational constraints |
| Concurrency management is your responsibility | Provides transaction and concurrency mechanisms |
| Basic file operations | Indexing and query optimization |
| Suitable for simple documents | Suitable for structured application data |

### Important

Files are not useless!

They are still excellent for:

- Images.
- Videos.
- PDFs.
- Logs.
- Configuration files.
- Backups.
- Data exchange.

Databases are generally preferable for structured records requiring querying, relationships and transactional updates.

---

# 🧠 PART C — SQL FUNDAMENTALS

# 10. What Is SQL?

SQL stands for:

**Structured Query Language.**

Imagine database ek library hai.

SQL is the language through which you communicate with that library.

You can tell it:

- Create a table.
- Insert student data.
- Find a student.
- Update marks.
- Delete a record.

### Definition

SQL is a language used to define, query and manipulate data in relational database systems.

Example:

```sql
SELECT * FROM Students;
```

Meaning:

"Students table ke saare records dikhao."

---

# 11. Types of SQL Commands

SQL commands are commonly classified into categories.

| Category | Full Form | Purpose |
|---|---|---|
| DDL | Data Definition Language | Define database structure |
| DML | Data Manipulation Language | Insert, update and delete data |
| DQL | Data Query Language | Retrieve data |
| DCL | Data Control Language | Manage privileges |
| TCL | Transaction Control Language | Manage transactions |

### 1. DDL

Examples:

```sql
CREATE
ALTER
DROP
TRUNCATE
```

### 2. DML

Examples:

```sql
INSERT
UPDATE
DELETE
```

### 3. DQL

Example:

```sql
SELECT
```

### 4. DCL

Examples:

```sql
GRANT
REVOKE
```

### 5. TCL

Examples:

```sql
COMMIT
ROLLBACK
SAVEPOINT
```

Some textbooks classify SELECT differently, but the above is a common academic classification.

---

# 12. Creating a Database

MySQL example:

```sql
CREATE DATABASE CollegeDB;
```

Select database:

```sql
USE CollegeDB;
```

### Creating a Table

```sql
CREATE TABLE Students (

    student_id INT PRIMARY KEY,

    name VARCHAR(100),

    age INT,

    department VARCHAR(50),

    marks DECIMAL(5,2)

);
```

### Understanding Data Types

| Data Type | Purpose |
|---|---|
| INT | Integer |
| BIGINT | Large integer |
| VARCHAR(n) | Variable-length text |
| CHAR(n) | Fixed-length text |
| DECIMAL(p,s) | Exact decimal value |
| DATE | Date |
| TIME | Time |
| TIMESTAMP | Date and time |

Exact supported types and behavior vary between database systems.

---

# 13. INSERT Command

Adds records to a table.

```sql
INSERT INTO Students

(student_id, name, age, department, marks)

VALUES

(101, 'Aman', 20, 'CSE', 90.00);
```

Insert multiple records:

```sql
INSERT INTO Students

(student_id, name, age, department, marks)

VALUES

(102, 'Rahul', 21, 'ECE', 80.00),

(103, 'Sneha', 20, 'IT', 95.00),

(104, 'Priya', 19, 'CSE', 85.00);
```

---

# 14. SELECT Command

Retrieves records.

```sql
SELECT * FROM Students;
```

`*` means all columns.

Specific columns:

```sql
SELECT name, marks
FROM Students;
```

### WHERE Clause

```sql
SELECT *
FROM Students
WHERE marks > 80;
```

### ORDER BY

```sql
SELECT *
FROM Students
ORDER BY marks DESC;
```

### LIMIT

MySQL example:

```sql
SELECT *
FROM Students
LIMIT 3;
```

### COUNT()

```sql
SELECT COUNT(*)
FROM Students;
```

### AVG()

```sql
SELECT AVG(marks)
FROM Students;
```

### GROUP BY

```sql
SELECT department, AVG(marks)
FROM Students
GROUP BY department;
```

### HAVING

```sql
SELECT department, AVG(marks)
FROM Students
GROUP BY department
HAVING AVG(marks) > 80;
```

---

# 15. UPDATE Command

Updates existing records.

```sql
UPDATE Students

SET marks = 95

WHERE student_id = 101;
```

### Important Warning

Never casually run:

```sql
UPDATE Students
SET marks = 95;
```

Without a WHERE clause, this updates every row.

Manager: "Sabke marks 95 kaise ho gaye?" 😂

---

# 16. DELETE Command

Deletes records.

```sql
DELETE FROM Students
WHERE student_id = 101;
```

### Important Warning

```sql
DELETE FROM Students;
```

Deletes all rows in the table.

The table itself remains.

### DELETE vs TRUNCATE vs DROP

| DELETE | TRUNCATE | DROP |
|---|---|---|
| Deletes selected rows or all rows | Removes all rows | Removes database object |
| WHERE supported | WHERE not supported | Removes table structure too |
| DML classification commonly used | DDL classification commonly used | DDL |
| Transaction behavior depends on DBMS | Depends on DBMS | Depends on DBMS |

---

# 17. SQL Constraints

Constraints enforce rules on data.

| Constraint | Purpose |
|---|---|
| PRIMARY KEY | Unique row identity |
| FOREIGN KEY | Referential integrity |
| NOT NULL | Disallow NULL |
| UNIQUE | Ensure uniqueness |
| CHECK | Enforce condition |
| DEFAULT | Provide default value |

Example:

```sql
CREATE TABLE Students (

    student_id INT PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    email VARCHAR(150) UNIQUE,

    age INT CHECK (age >= 16),

    marks DECIMAL(5,2) DEFAULT 0

);
```

---

# 18. What Is a JOIN?

Imagine two tables.

### Students

| ID | Name | Department_ID |
|---:|---|---:|
| 101 | Aman | 1 |
| 102 | Rahul | 2 |
| 103 | Sneha | 1 |

### Departments

| ID | Department |
|---:|---|
| 1 | CSE |
| 2 | ECE |

Now you want:

```text
Aman  → CSE

Rahul → ECE

Sneha → CSE
```

JOIN combines related records from multiple tables.

### INNER JOIN

```sql
SELECT
    Students.name,
    Departments.department

FROM Students

INNER JOIN Departments

ON Students.department_id = Departments.id;
```

### Other JOIN Types

- INNER JOIN.
- LEFT JOIN.
- RIGHT JOIN.
- FULL OUTER JOIN.

Support and syntax details vary by DBMS.

---

# ⚡ PART D — INTRODUCTION TO JDBC

# 19. What Is JDBC?

JDBC stands for:

**Java Database Connectivity.**

Imagine Java ek student hai.

Database ek teacher hai.

Dono ki languages alag hain.

JDBC ek translator/communication mechanism ki tarah kaam karta hai.

Java JDBC API use karke database se communicate karti hai.

### Definition

JDBC is a Java API that allows Java applications to connect to databases, execute SQL statements and process results.

JDBC is part of Java's standard database connectivity platform.

Main package:

```java
java.sql
```

Additional package:

```java
javax.sql
```

### JDBC Applications

- Banking software.
- Student Management Systems.
- Inventory systems.
- E-commerce applications.
- Employee management.
- Backend REST APIs.

---

# 20. JDBC Architecture

Basic architecture:

```text
          JAVA APPLICATION
                  |
                  ▼
              JDBC API
                  |
                  ▼
              JDBC DRIVER
                  |
                  ▼
              DATABASE
```

### Explanation

1. Java application sends requests.
2. JDBC API provides standard interfaces.
3. JDBC driver communicates with the database.
4. Database executes SQL.
5. Results return through JDBC.

### Important

JDBC is an API, not a database.

It does not store data itself.

---

# 21. JDBC Drivers

A JDBC Driver is software that implements JDBC interfaces for a particular database.

Common JDBC driver categories:

### Type 1 — JDBC-ODBC Bridge Driver

Uses ODBC to communicate with databases.

Historically important but obsolete and removed from modern JDK distributions.

### Type 2 — Native API Driver

Uses database-specific native libraries.

### Type 3 — Network Protocol Driver

Uses a middleware server to communicate with databases.

### Type 4 — Thin Driver

Communicates directly using the database's network protocol.

This is the common modern approach.

### Example Drivers

| Database | JDBC Driver |
|---|---|
| MySQL | MySQL Connector/J |
| PostgreSQL | PostgreSQL JDBC Driver |
| Oracle | Oracle JDBC Driver |
| SQLite | SQLite JDBC Driver |

---

# 22. JDBC Workflow

A typical JDBC workflow:

```text
1. Add JDBC Driver
        |
        ▼
2. Establish Connection
        |
        ▼
3. Create SQL Statement
        |
        ▼
4. Execute SQL
        |
        ▼
5. Process ResultSet
        |
        ▼
6. Close Resources
```

Let's implement each step.

---

# 🛠️ PART E — JDBC ENVIRONMENT SETUP

# 23. Installing a Database

For this internship, we will use MySQL as our example database.

You need:

1. JDK.
2. MySQL Server.
3. MySQL JDBC Driver.
4. Java IDE or terminal.
5. Database credentials.

### MySQL

Official website:

https://dev.mysql.com/downloads/

### MySQL Connector/J

Official JDBC driver:

https://dev.mysql.com/downloads/connector/j/

### Important

Installing MySQL Server and adding the JDBC driver are two separate tasks.

MySQL Server stores and manages the database.

Connector/J allows Java to communicate with MySQL.

---

# 24. Adding JDBC Driver to a Maven Project

If you use Maven, add this dependency inside `pom.xml`.

```xml
<dependencies>

    <dependency>

        <groupId>com.mysql</groupId>

        <artifactId>mysql-connector-j</artifactId>

        <version>9.5.0</version>

    </dependency>

</dependencies>
```

Use a Connector/J release compatible with your MySQL Server and Java runtime.

For Gradle:

```gradle
dependencies {

    implementation("com.mysql:mysql-connector-j:9.5.0")

}
```

### What Is a Dependency?

A dependency is an external library required by your application.

Here:

```text
mysql-connector-j
```

is the JDBC driver library.

### Without Driver?

Your Java application may not be able to establish the intended MySQL connection because the required driver is unavailable.

---

# 25. JDBC Connection URL

A JDBC URL tells Java how to connect to a database.

MySQL example:

```java
String url =
    "jdbc:mysql://localhost:3306/CollegeDB";
```

Let's understand it.

```text
jdbc:mysql://localhost:3306/CollegeDB
   |       |       |       |       |
   |       |       |       |       |
   |       |       |       |       └── Database
   |       |       |       └────────── Port
   |       |       └────────────────── Host
   |       └────────────────────────── Database protocol
   └────────────────────────────────── JDBC
```

Common MySQL default port:

```text
3306
```

PostgreSQL commonly uses:

```text
5432
```

---

# 26. DriverManager

Java provides:

```java
java.sql.DriverManager
```

It manages JDBC drivers and provides methods to establish connections.

Example:

```java
Connection connection =
    DriverManager.getConnection(
        url,
        username,
        password
    );
```

### Definition

DriverManager is a JDBC class that manages registered drivers and helps applications obtain database connections.

### Important

Modern JDBC drivers are normally discovered automatically through the service-provider mechanism when the driver is available on the classpath.

Older examples often use:

```java
Class.forName("com.mysql.cj.jdbc.Driver");
```

This is generally unnecessary with a properly configured modern JDBC driver.

---

# 27. Connection Interface

Java provides:

```java
java.sql.Connection
```

It represents an active database connection/session.

Example:

```java
Connection connection =
    DriverManager.getConnection(
        url,
        username,
        password
    );
```

Important methods:

| Method | Purpose |
|---|---|
| createStatement() | Creates Statement |
| prepareStatement() | Creates PreparedStatement |
| prepareCall() | Creates CallableStatement |
| setAutoCommit() | Controls auto-commit |
| commit() | Commits transaction |
| rollback() | Rolls back transaction |
| close() | Closes connection |
| isClosed() | Checks connection state |

---

# 28. First JDBC Connection Program

Let's connect Java to MySQL.

Assumptions:

- MySQL Server is running.
- Database `CollegeDB` exists.
- Username and password are configured correctly.
- MySQL Connector/J is available.

```java
import java.sql.*;

public class Main {

    public static void main(String[] args) {

        String url =
            "jdbc:mysql://localhost:3306/CollegeDB";

        String username = "root";

        String password = System.getenv("DB_PASSWORD");

        try (

            Connection connection =
                DriverManager.getConnection(
                    url,
                    username,
                    password
                )

        ) {

            System.out.println(
                "Database connected successfully!"
            );

        } catch (SQLException e) {

            e.printStackTrace();

        }

    }

}
```

### Expected Output

```text
Database connected successfully!
```

If connection succeeds.

### Important Security Rule

Do not hardcode database passwords in source code or commit them to GitHub.

Use environment variables or a secure secrets-management mechanism.

---

# 🧩 PART F — STATEMENT

# 29. What Is Statement?

A Statement is used to execute SQL commands.

Java provides:

```java
java.sql.Statement
```

Example:

```java
Statement statement =
    connection.createStatement();
```

Then:

```java
statement.executeQuery("SELECT * FROM Students");
```

### Definition

Statement is a JDBC interface used to execute static SQL statements against a database.

### Important Methods

| Method | Purpose |
|---|---|
| executeQuery() | Executes a query returning a ResultSet |
| executeUpdate() | Executes INSERT, UPDATE, DELETE and some DDL statements |
| execute() | Executes SQL when result type may vary |

---

# 30. executeQuery()

Used for SQL queries that return a ResultSet.

Example:

```java
ResultSet result =
    statement.executeQuery(
        "SELECT * FROM Students"
    );
```

Usually used for SELECT queries.

---

# 31. executeUpdate()

Used for:

- INSERT.
- UPDATE.
- DELETE.
- Some DDL statements.

Example:

```java
int rows =
    statement.executeUpdate(
        "UPDATE Students SET marks = 95 WHERE student_id = 101"
    );

System.out.println(rows);
```

The returned integer indicates the affected-row count for applicable statements.

---

# 32. execute()

Can execute SQL statements whose result type is not known in advance.

Example:

```java
boolean hasResult =
    statement.execute("SELECT * FROM Students");
```

If true, the first result is a ResultSet.

If false, there is no ResultSet as the first result; there may instead be an update count or no result.

---

# ⚠️ PART G — PREPAREDSTATEMENT

# 33. What Is PreparedStatement?

Imagine a student searches for their result.

They enter:

```text
101
```

Your application creates SQL using user input.

Bad approach:

```java
String sql =
    "SELECT * FROM Students WHERE student_id = " + id;
```

Why is this dangerous?

Because user input is being directly combined with SQL code.

An attacker may provide specially crafted input to change the meaning of the query.

This is called SQL Injection.

### Solution

Use PreparedStatement.

### Definition

PreparedStatement is a JDBC interface used to execute parameterized SQL statements.

It allows values to be supplied separately from SQL structure.

### Example

```java
String sql =
    "SELECT * FROM Students WHERE student_id = ?";

PreparedStatement statement =
    connection.prepareStatement(sql);

statement.setInt(1, 101);
```

Execute:

```java
ResultSet result =
    statement.executeQuery();
```

### Understanding the Question Mark

```sql
SELECT * FROM Students WHERE student_id = ?
```

`?` is a parameter placeholder.

```java
statement.setInt(1, 101);
```

Meaning:

Set the first parameter to 101.

Important: JDBC parameter indexes begin at 1, not 0.

### Common Setter Methods

| Method | Data Type |
|---|---|
| setInt() | Integer |
| setLong() | Long |
| setString() | String |
| setDouble() | Double |
| setBigDecimal() | BigDecimal |
| setDate() | SQL Date |
| setBoolean() | Boolean |
| setNull() | SQL NULL |

---

# 34. Statement vs PreparedStatement

Very important AKTU and interview topic.

| Statement | PreparedStatement |
|---|---|
| Executes SQL directly | Executes parameterized SQL |
| SQL is usually constructed as a string | Values are bound separately |
| More vulnerable to injection when concatenating user input | Protects parameter values from being interpreted as SQL syntax |
| Useful for simple static SQL | Useful for repeated or parameterized queries |
| No parameter setter methods | Provides setInt(), setString(), etc. |

### Important

PreparedStatement does not automatically make every dynamic SQL query safe.

Table names, column names and SQL keywords generally cannot be bound using `?`.

For dynamic identifiers, use strict allowlists and controlled SQL construction.

---

# 35. SQL Injection

Imagine a login query:

```sql
SELECT *
FROM Users
WHERE username = 'aman'
AND password = '1234';
```

An unsafe application concatenates user input directly into SQL.

A malicious user may provide input that changes the query's logic.

### Unsafe Java Code

```java
String sql =
    "SELECT * FROM Users WHERE username = '" +
    username +
    "'";
```

### Safe Java Code

```java
String sql =
    "SELECT * FROM Users WHERE username = ?";

PreparedStatement statement =
    connection.prepareStatement(sql);

statement.setString(1, username);
```

### Professional Rule

Use PreparedStatement for user-supplied values.

For passwords, do not store or compare plain-text passwords. Use an established password-hashing mechanism with appropriate parameters.

---

# 📦 PART H — RESULTSET

# 36. What Is ResultSet?

Imagine database returns:

| ID | Name | Marks |
|---:|---|---:|
| 101 | Aman | 90 |
| 102 | Rahul | 80 |
| 103 | Sneha | 95 |

Java needs a way to read these records.

That is ResultSet.

### Definition

ResultSet is a JDBC interface that represents tabular data returned by a database query.

Example:

```java
ResultSet result =
    statement.executeQuery(
        "SELECT * FROM Students"
    );
```

### Important Methods

| Method | Purpose |
|---|---|
| next() | Moves to next row |
| getInt() | Reads integer column |
| getString() | Reads String column |
| getDouble() | Reads double column |
| getLong() | Reads long column |
| getBigDecimal() | Reads decimal column |
| getDate() | Reads SQL date |
| getObject() | Reads generic value |
| close() | Closes ResultSet |

---

# 37. Understanding next()

Initially, the ResultSet cursor is positioned before the first row.

```text
Before First Row
       |
       ▼
   [101 Aman]
   [102 Rahul]
   [103 Sneha]
```

Calling:

```java
result.next();
```

moves the cursor to the first row.

Next call moves to the second row.

When no more rows remain, it returns false.

### Example

```java
while (result.next()) {

    System.out.println(
        result.getString("name")
    );

}
```

Output:

```text
Aman
Rahul
Sneha
```

---

# 38. Reading Data Using JDBC

```java
import java.sql.*;

public class Main {

    public static void main(String[] args) {

        String url =
            "jdbc:mysql://localhost:3306/CollegeDB";

        String username = "root";

        String password = System.getenv("DB_PASSWORD");

        String sql =
            "SELECT student_id, name, marks FROM Students";

        try (

            Connection connection =
                DriverManager.getConnection(
                    url,
                    username,
                    password
                );

            PreparedStatement statement =
                connection.prepareStatement(sql);

            ResultSet result =
                statement.executeQuery()

        ) {

            while (result.next()) {

                int id =
                    result.getInt("student_id");

                String name =
                    result.getString("name");

                double marks =
                    result.getDouble("marks");

                System.out.println(
                    id + " | " + name + " | " + marks
                );

            }

        } catch (SQLException e) {

            e.printStackTrace();

        }

    }

}
```

### Expected Output

```text
101 | Aman | 90.0

102 | Rahul | 80.0

103 | Sneha | 95.0
```

---

# 🛠️ PART I — CRUD OPERATIONS

# 39. What Is CRUD?

CRUD represents four basic database operations.

| Letter | Operation | Purpose |
|---|---|---|
| C | Create | Insert records |
| R | Read | Retrieve records |
| U | Update | Modify records |
| D | Delete | Remove records |

Almost every database-backed application uses CRUD.

Examples:

- Student Management System.
- Employee Management System.
- Inventory System.
- Banking System.
- E-commerce Platform.

Let's implement each operation.

---

# 40. CREATE — INSERT Student

```java
public static void addStudent(

    Connection connection,

    int id,

    String name,

    int age,

    String department,

    double marks

) throws SQLException {

    String sql = """

        INSERT INTO Students

        (student_id, name, age, department, marks)

        VALUES (?, ?, ?, ?, ?)

    """;

    try (
        PreparedStatement statement =
            connection.prepareStatement(sql)
    ) {

        statement.setInt(1, id);

        statement.setString(2, name);

        statement.setInt(3, age);

        statement.setString(4, department);

        statement.setDouble(5, marks);

        int rows =
            statement.executeUpdate();

        System.out.println(
            rows + " student inserted!"
        );

    }

}
```

### Usage

```java
addStudent(
    connection,
    101,
    "Aman",
    20,
    "CSE",
    90
);
```

Output:

```text
1 student inserted!
```

---

# 41. READ — SELECT Students

```java
public static void getStudents(
    Connection connection
) throws SQLException {

    String sql =
        "SELECT * FROM Students";

    try (

        PreparedStatement statement =
            connection.prepareStatement(sql);

        ResultSet result =
            statement.executeQuery()

    ) {

        while (result.next()) {

            System.out.println(
                result.getInt("student_id") +
                " | " +
                result.getString("name") +
                " | " +
                result.getString("department") +
                " | " +
                result.getDouble("marks")
            );

        }

    }

}
```

---

# 42. UPDATE — Modify Student

```java
public static void updateMarks(

    Connection connection,

    int id,

    double marks

) throws SQLException {

    String sql = """

        UPDATE Students

        SET marks = ?

        WHERE student_id = ?

    """;

    try (
        PreparedStatement statement =
            connection.prepareStatement(sql)
    ) {

        statement.setDouble(1, marks);

        statement.setInt(2, id);

        int rows =
            statement.executeUpdate();

        System.out.println(
            rows + " student updated!"
        );

    }

}
```

Usage:

```java
updateMarks(connection, 101, 98);
```

---

# 43. DELETE — Remove Student

```java
public static void deleteStudent(

    Connection connection,

    int id

) throws SQLException {

    String sql =
        "DELETE FROM Students WHERE student_id = ?";

    try (
        PreparedStatement statement =
            connection.prepareStatement(sql)
    ) {

        statement.setInt(1, id);

        int rows =
            statement.executeUpdate();

        System.out.println(
            rows + " student deleted!"
        );

    }

}
```

Usage:

```java
deleteStudent(connection, 101);
```

### Important

Always use appropriate authorization and validation before allowing destructive operations.

---

# 🧠 PART J — DATABASE TRANSACTIONS

# 44. What Is a Transaction?

Imagine bank transfer.

Aman sends ₹1,000 to Rahul.

Two operations must happen:

1. Deduct ₹1,000 from Aman.
2. Add ₹1,000 to Rahul.

What if the first operation succeeds but the second fails?

Aman loses ₹1,000.

Rahul gets nothing.

Disaster! 💀

A transaction groups operations so they can be committed together or rolled back.

### Definition

A Database Transaction is a logical unit of work containing one or more database operations.

### ACID Properties

Transactions are commonly described using four ACID properties.

#### A — Atomicity

All operations succeed together or the transaction is rolled back.

#### C — Consistency

A transaction preserves defined database constraints and invariants.

#### I — Isolation

Concurrent transactions are controlled according to the database's isolation level.

#### D — Durability

Committed changes survive failures according to the database's durability guarantees.

### Memory Trick

```text
A → All or Nothing

C → Consistent Data

I → Isolation

D → Durable Changes
```

---

# 45. Auto-Commit

By default, JDBC connections generally operate with auto-commit enabled.

Meaning:

Each completed statement is committed as an individual transaction.

Check:

```java
connection.getAutoCommit();
```

Disable auto-commit:

```java
connection.setAutoCommit(false);
```

Now you can control transaction completion manually.

---

# 46. commit()

Commits the current transaction.

```java
connection.commit();
```

After a successful commit, the database makes the transaction's changes committed according to its guarantees.

---

# 47. rollback()

Rolls back the current transaction.

```java
connection.rollback();
```

It discards uncommitted changes in the current transaction.

### Complete Transaction Example

```java
import java.sql.*;

public class Main {

    public static void main(String[] args) {

        String url =
            "jdbc:mysql://localhost:3306/CollegeDB";

        String username = "root";

        String password = System.getenv("DB_PASSWORD");

        try (

            Connection connection =
                DriverManager.getConnection(
                    url,
                    username,
                    password
                )

        ) {

            connection.setAutoCommit(false);

            try {

                String debitSQL = """

                    UPDATE Accounts

                    SET balance = balance - ?

                    WHERE account_id = ?

                """;

                String creditSQL = """

                    UPDATE Accounts

                    SET balance = balance + ?

                    WHERE account_id = ?

                """;

                try (

                    PreparedStatement debit =
                        connection.prepareStatement(debitSQL);

                    PreparedStatement credit =
                        connection.prepareStatement(creditSQL)

                ) {

                    debit.setBigDecimal(
                        1,
                        new java.math.BigDecimal("1000.00")
                    );

                    debit.setInt(2, 101);

                    int debitRows =
                        debit.executeUpdate();

                    if (debitRows != 1) {

                        throw new SQLException(
                            "Debit account not found"
                        );

                    }

                    credit.setBigDecimal(
                        1,
                        new java.math.BigDecimal("1000.00")
                    );

                    credit.setInt(2, 102);

                    int creditRows =
                        credit.executeUpdate();

                    if (creditRows != 1) {

                        throw new SQLException(
                            "Credit account not found"
                        );

                    }

                }

                connection.commit();

                System.out.println(
                    "Transaction successful!"
                );

            } catch (SQLException e) {

                connection.rollback();

                System.out.println(
                    "Transaction rolled back!"
                );

                throw e;

            }

        } catch (SQLException e) {

            e.printStackTrace();

        }

    }

}
```

### Important Engineering Details

This is an educational example.

A real banking system also needs:

- Sufficient balance validation.
- Database constraints.
- Correct isolation.
- Concurrency control.
- Idempotency.
- Audit logs.
- Authorization.
- Deadlock handling.
- Reliable transaction boundaries.

For financial values, use BigDecimal rather than double.

---

# 48. What Is Savepoint?

A Savepoint marks an intermediate position within a transaction.

Example:

```java
Savepoint savepoint =
    connection.setSavepoint();
```

Rollback to it:

```java
connection.rollback(savepoint);
```

This allows partial rollback within a transaction.

Support and behavior can depend on the database and driver.

---

# ⚡ PART K — BATCH PROCESSING

# 49. What Is Batch Processing?

Imagine you need to insert 10,000 students.

Should you send 10,000 separate database requests?

That may create unnecessary communication overhead.

Instead, JDBC supports batch processing.

### Definition

Batch Processing allows multiple SQL operations to be grouped and submitted together.

### Example

```java
import java.sql.*;

public class Main {

    public static void main(String[] args) {

        String url =
            "jdbc:mysql://localhost:3306/CollegeDB";

        String username = "root";

        String password = System.getenv("DB_PASSWORD");

        String sql = """

            INSERT INTO Students

            (student_id, name, age, department, marks)

            VALUES (?, ?, ?, ?, ?)

        """;

        try (

            Connection connection =
                DriverManager.getConnection(
                    url,
                    username,
                    password
                );

            PreparedStatement statement =
                connection.prepareStatement(sql)

        ) {

            connection.setAutoCommit(false);

            for (int i = 1; i <= 5; i++) {

                statement.setInt(1, 200 + i);

                statement.setString(2, "Student" + i);

                statement.setInt(3, 20);

                statement.setString(4, "CSE");

                statement.setDouble(5, 80 + i);

                statement.addBatch();

            }

            int[] results =
                statement.executeBatch();

            connection.commit();

            System.out.println(
                "Inserted batch size: " + results.length
            );

        } catch (SQLException e) {

            e.printStackTrace();

        }

    }

}
```

### Important

For production systems, explicitly handle rollback if batch execution or commit fails.

Batch performance depends on:

- Database.
- JDBC driver.
- Network.
- Batch size.
- Transaction configuration.

---

# 🏊 PART L — CONNECTION POOLING

# 50. What Is Connection Pooling?

Imagine a restaurant.

Har customer ke liye restaurant naya kitchen build kare?

Obviously nahi! 😂

Instead, kitchen resources are reused.

Database connections are relatively expensive to establish.

Connection pooling maintains reusable connections.

### Definition

Connection Pooling is a technique in which a group of database connections is maintained and reused by applications.

### Without Pooling

```text
Request 1 → Create Connection → Close

Request 2 → Create Connection → Close

Request 3 → Create Connection → Close
```

Repeated connection creation creates overhead.

### With Pooling

```text
           CONNECTION POOL
          /       |       \
         ▼        ▼        ▼
     Connection Connection Connection
         |        |        |
         ▼        ▼        ▼
      Request  Request  Request
```

### Popular Connection Pool

HikariCP is a commonly used JDBC connection-pooling library.

Official project:

https://github.com/brettwooldridge/HikariCP

### Example

Maven dependency:

```xml
<dependency>

    <groupId>com.zaxxer</groupId>

    <artifactId>HikariCP</artifactId>

    <version>7.0.2</version>

</dependency>
```

Example configuration:

```java
import com.zaxxer.hikari.*;

public class DatabaseConfig {

    public static HikariDataSource createDataSource() {

        HikariConfig config =
            new HikariConfig();

        config.setJdbcUrl(
            "jdbc:mysql://localhost:3306/CollegeDB"
        );

        config.setUsername("root");

        config.setPassword(
            System.getenv("DB_PASSWORD")
        );

        config.setMaximumPoolSize(10);

        return new HikariDataSource(config);

    }

}
```

Usage:

```java
try (
    HikariDataSource dataSource =
        DatabaseConfig.createDataSource();

    Connection connection =
        dataSource.getConnection()
) {

    System.out.println("Connection acquired!");

}
```

### Important

In a real application, create and manage one shared DataSource at application startup.

Do not create a new pool for every request.

Closing a pooled connection normally returns it to the pool rather than physically closing the underlying database connection.

---

# 🧯 PART M — JDBC EXCEPTION HANDLING

# 51. What Is SQLException?

JDBC operations can fail.

Examples:

- Database unavailable.
- Invalid SQL.
- Authentication failure.
- Connection timeout.
- Constraint violation.
- Network interruption.

Java provides:

```java
java.sql.SQLException
```

### Example

```java
try {

    Connection connection =
        DriverManager.getConnection(
            url,
            username,
            password
        );

} catch (SQLException e) {

    System.out.println(e.getMessage());

    System.out.println(e.getSQLState());

    System.out.println(e.getErrorCode());

}
```

### Important Methods

| Method | Purpose |
|---|---|
| getMessage() | Error message |
| getSQLState() | SQL state code |
| getErrorCode() | Database-specific error code |
| getNextException() | Retrieves next chained SQLException |

### Professional Practice

Do not expose raw database exception details to end users.

Log useful technical details securely, and return appropriate application-level errors.

---

# 🏢 PART N — HYPOTHETICAL INDUSTRY REALITY CHECK

# 52. Industry Scenario — College Management Backend

Imagine a software company is building a college management backend.

The application supports:

- Student registration.
- Department management.
- Marks management.
- Student search.
- Result updates.
- Student deletion.

### Hypothetical Production Problem

Users complain:

"Sometimes student registration fails."

Possible causes:

1. Duplicate primary key.
2. Database server unavailable.
3. Invalid foreign key.
4. Missing required field.
5. Connection pool exhaustion.
6. SQL injection vulnerability.
7. Transaction failure.
8. Incorrect SQL query.

### Engineering Solution

1. Validate data before database insertion.
2. Use primary and foreign key constraints.
3. Use PreparedStatement.
4. Use proper transaction boundaries.
5. Reuse connections through pooling.
6. Handle SQLException properly.
7. Log errors securely.
8. Test concurrent requests.
9. Monitor database performance.

### Testing Strategy

| Test Case | Expected Behavior |
|---|---|
| Valid registration | Student inserted |
| Duplicate ID | Constraint violation handled |
| Missing name | Validation/constraint failure |
| Invalid department | Foreign key violation |
| Invalid search ID | No record returned |
| Database offline | Connection failure handled |
| SQL injection input | Treated as parameter value |
| Update missing student | Zero rows affected |
| Transaction failure | Rollback |
| Large batch | Batch execution handled |

### Career Connection

JDBC is important for:

- Java Backend Engineering.
- Enterprise Applications.
- Database Programming.
- Android Applications using remote APIs.
- Data Processing Systems.
- Legacy Application Maintenance.

Modern backend applications often use JDBC indirectly through frameworks and libraries such as Spring JDBC, JPA and Hibernate.

Understanding JDBC fundamentals helps you understand what those abstractions are doing.

---

# 🛠️ PART O — COMPLETE INTERNSHIP PROJECT

# 53. Project — Java Student Management System Using MySQL

Now we combine everything.

### Features

1. Add Student.
2. Display Students.
3. Search Student by ID.
4. Update Marks.
5. Delete Student.
6. Database Connection.
7. PreparedStatement.
8. ResultSet.
9. Exception Handling.

### Step 1 — Create Database

```sql
CREATE DATABASE CollegeDB;

USE CollegeDB;
```

### Step 2 — Create Table

```sql
CREATE TABLE Students (

    student_id INT PRIMARY KEY,

    name VARCHAR(100) NOT NULL,

    age INT NOT NULL,

    department VARCHAR(50) NOT NULL,

    marks DECIMAL(5,2) NOT NULL

);
```

### Step 3 — Java Program

```java
import java.sql.*;

public class StudentManagementSystem {

    private static final String URL =
        "jdbc:mysql://localhost:3306/CollegeDB";

    private static final String USER =
        "root";

    private static final String PASSWORD =
        System.getenv("DB_PASSWORD");


    // Establish database connection

    private static Connection getConnection()
        throws SQLException {

        return DriverManager.getConnection(
            URL,
            USER,
            PASSWORD
        );

    }


    // Add Student

    public static void addStudent(
        int id,
        String name,
        int age,
        String department,
        double marks
    ) {

        String sql = """

            INSERT INTO Students

            (student_id, name, age, department, marks)

            VALUES (?, ?, ?, ?, ?)

        """;

        try (

            Connection connection =
                getConnection();

            PreparedStatement statement =
                connection.prepareStatement(sql)

        ) {

            statement.setInt(1, id);

            statement.setString(2, name);

            statement.setInt(3, age);

            statement.setString(4, department);

            statement.setDouble(5, marks);

            int rows =
                statement.executeUpdate();

            System.out.println(
                rows + " student added!"
            );

        } catch (SQLException e) {

            System.out.println(
                "Insert failed: " + e.getMessage()
            );

        }

    }


    // Display Students

    public static void displayStudents() {

        String sql =
            "SELECT * FROM Students";

        try (

            Connection connection =
                getConnection();

            PreparedStatement statement =
                connection.prepareStatement(sql);

            ResultSet result =
                statement.executeQuery()

        ) {

            System.out.println("\nSTUDENT RECORDS");

            while (result.next()) {

                System.out.println(

                    result.getInt("student_id") +
                    " | " +

                    result.getString("name") +
                    " | " +

                    result.getInt("age") +
                    " | " +

                    result.getString("department") +
                    " | " +

                    result.getBigDecimal("marks")

                );

            }

        } catch (SQLException e) {

            System.out.println(
                "Read failed: " + e.getMessage()
            );

        }

    }


    // Search Student

    public static void searchStudent(int id) {

        String sql =
            "SELECT * FROM Students WHERE student_id = ?";

        try (

            Connection connection =
                getConnection();

            PreparedStatement statement =
                connection.prepareStatement(sql)

        ) {

            statement.setInt(1, id);

            try (
                ResultSet result =
                    statement.executeQuery()
            ) {

                if (result.next()) {

                    System.out.println(
                        "Student Found: " +
                        result.getString("name")
                    );

                    System.out.println(
                        "Marks: " +
                        result.getBigDecimal("marks")
                    );

                } else {

                    System.out.println(
                        "Student not found!"
                    );

                }

            }

        } catch (SQLException e) {

            System.out.println(
                "Search failed: " + e.getMessage()
            );

        }

    }


    // Update Marks

    public static void updateMarks(
        int id,
        double marks
    ) {

        String sql = """

            UPDATE Students

            SET marks = ?

            WHERE student_id = ?

        """;

        try (

            Connection connection =
                getConnection();

            PreparedStatement statement =
                connection.prepareStatement(sql)

        ) {

            statement.setDouble(1, marks);

            statement.setInt(2, id);

            int rows =
                statement.executeUpdate();

            System.out.println(
                rows + " record(s) updated!"
            );

        } catch (SQLException e) {

            System.out.println(
                "Update failed: " + e.getMessage()
            );

        }

    }


    // Delete Student

    public static void deleteStudent(int id) {

        String sql =
            "DELETE FROM Students WHERE student_id = ?";

        try (

            Connection connection =
                getConnection();

            PreparedStatement statement =
                connection.prepareStatement(sql)

        ) {

            statement.setInt(1, id);

            int rows =
                statement.executeUpdate();

            System.out.println(
                rows + " record(s) deleted!"
            );

        } catch (SQLException e) {

            System.out.println(
                "Delete failed: " + e.getMessage()
            );

        }

    }


    // Main Method

    public static void main(String[] args) {

        addStudent(
            101,
            "Aman",
            20,
            "CSE",
            90
        );

        addStudent(
            102,
            "Rahul",
            21,
            "ECE",
            80
        );

        addStudent(
            103,
            "Sneha",
            20,
            "IT",
            95
        );

        displayStudents();

        searchStudent(101);

        updateMarks(101, 98);

        displayStudents();

        deleteStudent(102);

        displayStudents();

    }

}
```

### Expected Initial Output

```text
1 student added!

1 student added!

1 student added!


STUDENT RECORDS

101 | Aman | 20 | CSE | 90.00

102 | Rahul | 21 | ECE | 80.00

103 | Sneha | 20 | IT | 95.00


Student Found: Aman

Marks: 90.00
```

Subsequent output shows updated marks and deletion.

### Important Project Limitations

This is an educational JDBC application.

A production application should also implement:

- Input validation.
- A service and repository architecture.
- Connection pooling.
- Proper transaction handling.
- Authorization.
- Secure configuration.
- Logging.
- Database migrations.
- Automated tests.
- Pagination.
- Database constraints.
- Graceful error handling.

Also, this example opens a new connection for each operation. That is acceptable for demonstrating JDBC fundamentals, but a production application should normally use a managed DataSource and connection pool.

---

# 🧠 PART P — PROFESSIONAL DATABASE ENGINEERING PRACTICES

# 54. Senior Developer Rules

### Rule 1 — Use PreparedStatement

Avoid SQL concatenation with user input.

### Rule 2 — Close JDBC Resources

Use try-with-resources for:

- Connection.
- Statement.
- PreparedStatement.
- ResultSet.

### Rule 3 — Never Commit Passwords to GitHub

Use environment variables or secrets management.

### Rule 4 — Use Transactions for Related Operations

Especially when multiple changes must succeed together.

### Rule 5 — Use Connection Pooling

Avoid creating physical database connections repeatedly in high-throughput applications.

### Rule 6 — Validate User Input

Do not rely only on frontend validation.

### Rule 7 — Use Appropriate Data Types

For financial values, use DECIMAL in SQL and BigDecimal in Java.

### Rule 8 — Use Database Constraints

Enforce important invariants at the database level.

### Rule 9 — Avoid SELECT *

Select only required columns when practical.

### Rule 10 — Understand Indexes

Indexes can improve queries but also introduce storage and write overhead.

### Rule 11 — Avoid Exposing SQL Errors to Users

Return safe application-level errors.

### Rule 12 — Test Concurrent Access

Database bugs often appear only under concurrent operations.

---

# 🎓 PART Q — AKTU SEMESTER EXAM PREPARATION

# 55. Important 2-Mark Questions

1. Define Database.
2. What is DBMS?
3. What is RDBMS?
4. Define Primary Key.
5. Define Foreign Key.
6. What is SQL?
7. What is JDBC?
8. What is JDBC Driver?
9. What is DriverManager?
10. What is Connection?
11. What is Statement?
12. What is PreparedStatement?
13. What is ResultSet?
14. What is SQL Injection?
15. Define CRUD.
16. What is a Transaction?
17. Define ACID properties.
18. What is Commit?
19. What is Rollback?
20. What is Batch Processing?
21. What is Connection Pooling?
22. What is SQLException?
23. What is a JDBC URL?

# 56. Important 5-Mark Questions

1. Explain DBMS and RDBMS.
2. Differentiate File Storage and Database.
3. Explain Primary Key and Foreign Key.
4. Explain SQL command categories.
5. Explain JDBC architecture.
6. Explain JDBC Driver types.
7. Explain DriverManager and Connection.
8. Explain Statement interface.
9. Explain PreparedStatement.
10. Differentiate Statement and PreparedStatement.
11. Explain ResultSet.
12. Explain CRUD operations.
13. Explain SQL Injection.
14. Explain ACID properties.
15. Explain Commit and Rollback.
16. Explain Batch Processing.
17. Explain Connection Pooling.

# 57. Important 10-Mark Questions

1. Explain JDBC architecture with a suitable diagram.
2. Explain JDBC connectivity steps with a Java program.
3. Explain JDBC drivers and their types.
4. Explain Statement, PreparedStatement and ResultSet.
5. Develop a Java program to perform CRUD operations using JDBC.
6. Explain SQL Injection and its prevention.
7. Explain database transactions and ACID properties.
8. Explain batch processing in JDBC.
9. Explain Connection Pooling and its advantages.
10. Develop a Student Management System using JDBC and MySQL.

### AKTU Answer-Writing Strategy

For JDBC:

1. Definition.
2. Architecture diagram.
3. Driver explanation.
4. Connection establishment.
5. Statement execution.
6. ResultSet processing.
7. Resource closing.
8. Program.

For PreparedStatement:

1. Definition.
2. Parameter placeholders.
3. Setter methods.
4. Example.
5. Security advantages.

For Transactions:

1. Definition.
2. ACID properties.
3. Auto-commit.
4. Commit.
5. Rollback.
6. Program.

---

# 🧪 PART R — INTERNSHIP ASSIGNMENTS

# 58. Beginner Assignment — Employee Database

Create an Employee table.

Fields:

```text
employee_id

name

department

salary
```

Requirements:

1. Connect Java to MySQL.
2. Insert employee.
3. Display employees.
4. Search by ID.
5. Update salary.
6. Delete employee.
7. Handle duplicate IDs.
8. Use PreparedStatement.

**Skills Tested:**

- JDBC.
- SQL.
- Connection.
- PreparedStatement.
- ResultSet.
- CRUD.

---

# 59. Intermediate Assignment — Banking Database

Create:

```text
Accounts
```

Fields:

```text
account_id

account_holder

balance
```

Requirements:

1. Create account.
2. Deposit money.
3. Withdraw money.
4. Transfer money.
5. Check balance.
6. Use transactions.
7. Use commit and rollback.
8. Prevent invalid transactions.
9. Use BigDecimal.
10. Test concurrent operations.

**Skills Tested:**

- Transactions.
- ACID.
- PreparedStatement.
- SQL constraints.
- Concurrency.

---

# 60. Engineering Challenge — Database Access Layer

Build a reusable database access layer.

Requirements:

1. Create a database configuration component.
2. Use a connection pool.
3. Implement repository classes.
4. Implement CRUD methods.
5. Use PreparedStatement.
6. Handle transactions.
7. Implement batch operations.
8. Validate data.
9. Implement logging.
10. Write integration tests.
11. Handle database outages.
12. Document the architecture.

### Expected Architecture

```text
          JAVA APPLICATION
                  |
                  ▼
             SERVICE LAYER
                  |
                  ▼
           REPOSITORY LAYER
                  |
                  ▼
             JDBC API
                  |
                  ▼
           CONNECTION POOL
                  |
                  ▼
               DATABASE
```

---

# 🧠 PART S — FINAL KNOWLEDGE CHECK

Try answering without looking at the notes.

### Database Fundamentals

1. What is a Database?
2. What is DBMS?
3. What is RDBMS?
4. Differentiate DBMS and RDBMS.
5. What is a table?
6. What is a row?
7. What is a column?
8. What is a primary key?
9. What is a foreign key?
10. What is a composite key?

### SQL

11. Define SQL.
12. Explain DDL.
13. Explain DML.
14. Explain DQL.
15. Explain DCL.
16. Explain TCL.
17. Write an INSERT query.
18. Write a SELECT query.
19. Explain WHERE.
20. Explain GROUP BY.
21. Explain HAVING.
22. Explain JOIN.
23. Differentiate DELETE, TRUNCATE and DROP.
24. What are SQL constraints?

### JDBC Fundamentals

25. What is JDBC?
26. Explain JDBC architecture.
27. What is JDBC Driver?
28. Explain the four JDBC driver types.
29. What is DriverManager?
30. What is Connection?
31. Explain JDBC workflow.
32. What is JDBC URL?

### JDBC Interfaces

33. What is Statement?
34. What is PreparedStatement?
35. Differentiate Statement and PreparedStatement.
36. What is ResultSet?
37. Explain next().
38. Differentiate executeQuery() and executeUpdate().
39. What is execute()?
40. Why should JDBC resources be closed?

### Security and Transactions

41. What is SQL Injection?
42. How does PreparedStatement help prevent SQL Injection?
43. What is a Database Transaction?
44. Explain ACID.
45. Explain auto-commit.
46. Explain commit().
47. Explain rollback().
48. What is Savepoint?
49. What is Batch Processing?
50. What is Connection Pooling?

### Engineering

51. What is SQLException?
52. Why should credentials not be hardcoded?
53. Why is BigDecimal preferred for financial values?
54. What is a database index?
55. Why are foreign keys useful?
56. Why is connection pooling useful?
57. What happens when a database connection fails?
58. Why are integration tests important?
59. What is the difference between JDBC and ORM?
60. Explain the architecture of a database-backed Java application.

---

# 🏁 61. INTERNSHIP DAY 29 — COMPLETION CHECKLIST

| Skill | Expected Ability |
|---|---|
| Database Fundamentals | Explain DBMS and RDBMS |
| Relational Model | Understand tables and relationships |
| Primary Key | Identify unique records |
| Foreign Key | Establish relationships |
| SQL | Write basic queries |
| DDL | Create database structures |
| DML | Insert, update and delete |
| DQL | Retrieve records |
| JDBC | Explain database connectivity |
| JDBC Drivers | Understand driver types |
| DriverManager | Establish connections |
| Connection | Manage database sessions |
| Statement | Execute static SQL |
| PreparedStatement | Execute parameterized SQL |
| ResultSet | Process query results |
| CRUD | Implement basic operations |
| SQL Injection | Understand and prevent injection |
| Transactions | Understand ACID |
| Commit/Rollback | Manage transaction outcomes |
| Batch Processing | Execute grouped operations |
| Connection Pooling | Reuse connections |
| Exception Handling | Handle database failures |
| Security | Protect credentials and data |
| Engineering | Build a JDBC application |

---

# 🎉 CONGRATULATIONS, JUNIOR JAVA BACKEND DEVELOPER!

Aaj tumne Java ko database se connect karna sikha diya. 😂

Remember these essential JDBC patterns:

### Connection

```java
Connection connection =
    DriverManager.getConnection(
        url,
        username,
        password
    );
```

### PreparedStatement

```java
PreparedStatement statement =
    connection.prepareStatement(
        "SELECT * FROM Students WHERE student_id = ?"
    );
```

### Set Parameter

```java
statement.setInt(1, 101);
```

### Execute Query

```java
ResultSet result =
    statement.executeQuery();
```

### Read Result

```java
while (result.next()) {

    System.out.println(
        result.getString("name")
    );

}
```

### Insert / Update / Delete

```java
int rows =
    statement.executeUpdate();
```

### Commit

```java
connection.commit();
```

### Rollback

```java
connection.rollback();
```

---

# 🧠 SENIOR ENGINEER'S FINAL ADVICE

A beginner says:

"I want to save a student."

A programmer says:

"I will write an INSERT query."

A Java developer says:

"I will use PreparedStatement."

A backend engineer asks:

- Is the input valid?
- Is the database connection available?
- Is the SQL parameterized?
- Are constraints defined?
- What happens if insertion fails?
- Is the operation transactional?
- Is the connection properly managed?
- Can concurrent requests cause problems?
- Are credentials secure?
- Is the query efficient?
- Is the system observable and testable?

**JDBC is not merely a way to connect Java with MySQL. It teaches you how applications communicate with persistent data systems, execute transactions and maintain data integrity.**

That is an important foundation for backend and systems engineering. 🚀

---

# 🚀 NEXT INTERNSHIP DAY — FINAL CHAPTER!

## Chapter 30 — Java Engineering Project: Student Management System 🎓

This is the final chapter of Java Programming Fundamentals.

We will combine concepts from all previous chapters:

1. Java Fundamentals Revision.
2. Object-Oriented Programming.
3. Encapsulation.
4. Inheritance.
5. Polymorphism.
6. Abstraction.
7. Interfaces.
8. Exception Handling.
9. Generics.
10. Collections.
11. Lambda Expressions.
12. Stream API.
13. Optional.
14. File Handling.
15. Serialization.
16. JDBC.
17. SQL.
18. Database Transactions.
19. Project Architecture.
20. Testing.
21. Debugging.
22. Git and Documentation.
23. Industry-Style Project Structure.

### Final Project Goal

Build a complete Java Student Management System with:

- Student Registration.
- Student Login.
- Student Records.
- Department Management.
- Marks Management.
- Search and Filtering.
- Sorting.
- Database Persistence.
- Report Generation.
- Exception Handling.
- Validation.
- Testing.

**Next mission: Theory ko ek actual Java software project mein convert karna!** 😂💻
