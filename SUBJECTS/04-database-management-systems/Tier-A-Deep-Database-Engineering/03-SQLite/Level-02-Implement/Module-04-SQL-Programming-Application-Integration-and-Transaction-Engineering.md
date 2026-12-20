# SQLite L2 — Module 04 🐍
## SQL Programming, Application Integration and Transaction Engineering 🔌

> 🏛️ Subject: Database Management Systems & Database Engineering  
> 🗄️ Technology: SQLite  
> 🎯 Tier: A — Deep Engineering  
> 🧠 Level: L2 — Implement  
> 📚 Module: 04 of 05  
> 🐍 Primary language: Python  
> 📝 Database language: SQL  
> 🏆 Mission: Build a reliable application layer that communicates with SQLite safely, efficiently and consistently.

---

# 1. Welcome to Application Integration 🧠

Imagine you have built a university database. 🎓

It contains:

- Students. 👨‍🎓
- Departments. 🏛️
- Courses. 📚
- Enrolments. 📝

But there is a problem. 🤔

Your database is sitting quietly inside a file. 🗄️

How will a student register through your application? 👤

How will the application retrieve their profile? 🔍

How will a teacher update examination results? 📝

How will the application save information without corrupting existing records? 🔐

The answer is **application-database integration**. 🔌

It is the process of connecting application code with a database so that software can store, retrieve, update and delete information reliably. 🧠

## 1.1 The Complete Communication Pipeline 🏗️

```text
              HUMAN USER 👤
                   |
                   v
            APPLICATION UI
                   |
                   v
          APPLICATION LOGIC
                   |
                   v
           SERVICE LAYER
                   |
                   v
          REPOSITORY LAYER
                   |
                   v
          DATABASE CONNECTION
                   |
                   v
              SQL QUERY
                   |
                   v
             SQLITE ENGINE
                   |
                   v
            DATABASE FILE
```

Let's understand the responsibilities. 🧩

| Component | Responsibility |
|---|---|
| User interface | Receives user input |
| Application logic | Implements application rules |
| Service layer | Coordinates business operations |
| Repository layer | Performs database access |
| Connection layer | Manages SQLite connections |
| SQL | Describes database operations |
| SQLite engine | Executes database operations |
| Database file | Stores persistent information |

Imagine a restaurant. 🍽️

- Customer = User. 👤
- Waiter = Application interface. 🧑🏻‍🍳
- Manager = Service layer. 🧠
- Order register = Repository layer. 📋
- Kitchen = Database engine. 🔥

The customer does not directly walk into the kitchen and start modifying the inventory. 😂

Similarly, a well-designed application should have controlled database access. 🔐

---

# 2. Understanding CRUD — The Four Fundamental Operations 🔄

CRUD is one of the most important concepts in application development. 🧠

CRUD represents four basic data operations:

| Letter | Operation | Meaning |
|---|---|---|
| C | Create | Insert new information |
| R | Read | Retrieve information |
| U | Update | Modify existing information |
| D | Delete | Remove information |

Almost every database-backed application uses these operations. 🚀

Examples:

- Instagram creates posts. 📸
- A banking application reads balances. 🏦
- A learning application updates progress. 🎓
- A task manager deletes completed or unwanted records. 📋

Let's implement all four using SQLite and Python. 🐍

## 2.1 Create — INSERT ➕

Suppose a new student registers. 👨‍🎓

We need to insert their information into the database. 📝

SQL:

```sql
INSERT INTO students (
    name,
    email,
    age,
    department_id
)
VALUES (
    'Aman',
    'aman@example.com',
    20,
    1
);
```

Python:

```python
import sqlite3

connection = sqlite3.connect("university.db")

connection.execute("""
    INSERT INTO students (
        name,
        email,
        age,
        department_id
    )
    VALUES (?, ?, ?, ?)
""", (
    "Aman",
    "aman@example.com",
    20,
    1
))

connection.commit()
connection.close()
```

### What happened? 🔍

1. Python opened a database connection. 🔌
2. Python sent an SQL statement. 📝
3. SQLite executed the INSERT operation. ⚙️
4. Python committed the transaction. 🔄
5. The connection closed. 🔒

Notice the question marks. 🤔

They are parameter placeholders. 🔐

They separate user-provided values from SQL syntax, helping prevent SQL injection. 🛡️

## 2.2 Read — SELECT 🔍

Now suppose we want to retrieve all students. 👨‍🎓

SQL:

```sql
SELECT *
FROM students;
```

Python:

```python
import sqlite3

connection = sqlite3.connect("university.db")

students = connection.execute("""
    SELECT *
    FROM students
""").fetchall()

for student in students:
    print(student)

connection.close()
```

Possible output:

```text
(1, 'Aman', 'aman@example.com', 20, 1)
(2, 'Riya', 'riya@example.com', 19, 1)
(3, 'Dev', 'dev@example.com', 21, 2)
```

The exact records depend on your database. 📌

## 2.3 Update — UPDATE ✏️

Suppose a student changes their email address. 📧

SQL:

```sql
UPDATE students
SET email = 'aman.singh@example.com'
WHERE id = 1;
```

Python:

```python
connection.execute("""
    UPDATE students
    SET email = ?
    WHERE id = ?
""", (
    "aman.singh@example.com",
    1
))

connection.commit()
```

### A very important warning ⚠️

What happens if you forget WHERE? 😭

```sql
UPDATE students
SET email = 'new@example.com';
```

Every student's email may be updated to the same value. 🚨

Before executing an UPDATE or DELETE, always understand the rows that the condition will affect. 🔍

## 2.4 Delete — DELETE ❌

Suppose we need to remove a student record. 👨‍🎓

SQL:

```sql
DELETE FROM students
WHERE id = 1;
```

Python:

```python
connection.execute("""
    DELETE FROM students
    WHERE id = ?
""", (1,))

connection.commit()
```

### Professional rule 🧠

Never treat DELETE as an ordinary harmless query. ⚠️

In a production application, deletion may affect:

- Foreign-key relationships. 🔗
- Audit records. 🧾
- Learning progress. 🎓
- Business reports. 📊
- Synchronisation systems. 🌐

Understand the consequences before deleting records. 🔐

---

# 3. Understanding Python's sqlite3 Module 🐍

Python provides a built-in module named `sqlite3` for interacting with SQLite. 🧠

It allows Python applications to:

- Open connections. 🔌
- Execute SQL. 📝
- Bind parameters. 🔐
- Retrieve results. 📥
- Manage transactions. 🔄
- Handle database exceptions. 🚨

## 3.1 Basic Connection

```python
import sqlite3

connection = sqlite3.connect("university.db")
```

## 3.2 Cursor

A cursor is an object used to execute SQL statements and retrieve their results. 🧠

Example:

```python
cursor = connection.cursor()

cursor.execute("""
    SELECT *
    FROM students
""")

students = cursor.fetchall()
```

You can also execute statements directly through the connection object. 🔌

```python
students = connection.execute("""
    SELECT *
    FROM students
""").fetchall()
```

Both approaches are supported by Python's SQLite interface. 🐍

## 3.3 Fetching Query Results

Python provides several common retrieval methods. 📥

| Method | Meaning |
|---|---|
| `fetchone()` | Retrieves one row |
| `fetchmany(n)` | Retrieves up to n rows |
| `fetchall()` | Retrieves all remaining rows |

Example:

```python
cursor = connection.execute("""
    SELECT id, name
    FROM students
""")

first_student = cursor.fetchone()

print(first_student)
```

For a large result set, fetching everything at once may consume unnecessary memory. ⚠️

You can iterate through the cursor instead. 🔄

```python
cursor = connection.execute("""
    SELECT id, name
    FROM students
""")

for student in cursor:
    print(student)
```

---

# 4. Understanding Row Objects — Make Query Results Readable 🧩

By default, Python's SQLite interface commonly returns rows as tuples. 📦

Example:

```python
(1, "Aman", "aman@example.com")
```

What if you want to access values by column name? 🤔

Use `sqlite3.Row`. 🧠

```python
import sqlite3

connection = sqlite3.connect("university.db")

connection.row_factory = sqlite3.Row

student = connection.execute("""
    SELECT id, name, email
    FROM students
    WHERE id = ?
""", (1,)).fetchone()

if student:
    print(student["name"])
    print(student["email"])

connection.close()
```

Now you can access selected columns using their names. 😎

This can make application code more readable. 🧠

---

# 5. SQL Query Engineering — Retrieve the Right Information 🔍

Real applications rarely retrieve every row from a table. 🧠

They need specific information according to user requests. 🎯

Let's explore advanced query patterns. 🚀

## 5.1 Filtering with WHERE

```sql
SELECT *
FROM students
WHERE age >= 20;
```

This retrieves students whose age is at least 20. 🎯

## 5.2 Multiple Conditions

```sql
SELECT *
FROM students
WHERE age >= 18
AND department_id = 1;
```

The AND operator requires both conditions to be true. 🧠

Another example:

```sql
SELECT *
FROM students
WHERE department_id = 1
OR department_id = 2;
```

The OR operator accepts records satisfying either condition. 🔀

## 5.3 Pattern Matching with LIKE

```sql
SELECT *
FROM students
WHERE name LIKE 'A%';
```

This finds names beginning with A under the applicable LIKE comparison behaviour. 🔍

Common patterns:

| Pattern | Meaning |
|---|---|
| `'A%'` | Starts with A |
| `'%a'` | Ends with a |
| `'%man%'` | Contains man |
| `'A___'` | A followed by three characters |

SQLite's default LIKE behaviour is case-insensitive for ASCII characters, but Unicode case-folding behaviour is not equivalent to full Unicode-aware case-insensitive matching. ⚠️

## 5.4 Sorting with ORDER BY

```sql
SELECT *
FROM students
ORDER BY name ASC;
```

Ascending order is used here. 🔤

Descending:

```sql
SELECT *
FROM students
ORDER BY age DESC;
```

Without ORDER BY, SQL does not guarantee a particular row order. ⚠️

Never depend on accidental result ordering. 🧠

## 5.5 LIMIT and OFFSET

Suppose you want to display five students per page. 📄

```sql
SELECT *
FROM students
ORDER BY id
LIMIT 5;
```

Next page:

```sql
SELECT *
FROM students
ORDER BY id
LIMIT 5 OFFSET 5;
```

This is a basic form of pagination. 📚

For large datasets, keyset pagination can be more efficient and stable than large OFFSET values. 🚀

---

# 6. JOINs — Combine Information from Different Tables 🔗

Imagine we have:

```text
STUDENTS
+----+------+---------------+
| id | name | department_id |
+----+------+---------------+
| 1  | Aman | 1             |
| 2  | Riya | 1             |
| 3  | Dev  | 2             |
+----+------+---------------+


DEPARTMENTS
+----+----------------------+
| id | name                 |
+----+----------------------+
| 1  | Computer Science     |
| 2  | Information Tech     |
| 3  | Electronics          |
+----+----------------------+
```

What if we want to display student names and their department names together? 🤔

The information exists in two tables. 🧩

We use JOIN. 🔗

## 6.1 INNER JOIN

```sql
SELECT
    students.name,
    departments.name AS department_name
FROM students
INNER JOIN departments
    ON students.department_id = departments.id;
```

INNER JOIN returns matching rows from both sides. 🎯

Conceptual visualisation:

```text
STUDENTS          DEPARTMENTS
    |                  |
    +--------+---------+
             |
             v
        INNER JOIN
             |
             v
       MATCHING ROWS
```

## 6.2 LEFT JOIN

```sql
SELECT
    students.name,
    departments.name AS department_name
FROM students
LEFT JOIN departments
    ON students.department_id = departments.id;
```

LEFT JOIN preserves rows from the left table, including those without a matching department. 🔍

The department columns are NULL when no match exists. 🫧

## 6.3 RIGHT JOIN and FULL OUTER JOIN

SQLite supports RIGHT JOIN and FULL OUTER JOIN in SQLite 3.39.0 and later. 📌

For older versions, you may need alternative query patterns. ⚠️

RIGHT JOIN preserves the right-side rows, while FULL OUTER JOIN preserves unmatched rows from both sides. 🧠

## 6.4 CROSS JOIN

```sql
SELECT
    students.name,
    courses.title
FROM students
CROSS JOIN courses;
```

This produces combinations of rows from both tables. 🔀

If there are 10 students and 5 courses, the result can contain 50 combinations. 📊

## 6.5 SELF JOIN

A table can also be joined with itself. 🔁

Imagine employees and managers are stored in one table. 👥

```sql
CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    manager_id INTEGER,
    FOREIGN KEY (manager_id)
        REFERENCES employees(id)
);
```

Query:

```sql
SELECT
    employee.name AS employee_name,
    manager.name AS manager_name
FROM employees AS employee
LEFT JOIN employees AS manager
    ON employee.manager_id = manager.id;
```

This is a self join. 🧠

---

# 7. Aggregation — Turn Raw Data into Useful Information 📊

Imagine a university wants to know how many students are enrolled in each department. 🎓

Instead of retrieving every student individually, we can calculate totals. 🧮

## 7.1 COUNT

```sql
SELECT COUNT(*)
FROM students;
```

Counts the number of rows. 🔢

## 7.2 SUM

```sql
SELECT SUM(credits)
FROM courses;
```

Calculates the total credits across course rows. 🧮

## 7.3 AVG

```sql
SELECT AVG(age)
FROM students;
```

Calculates the average age. 📊

## 7.4 MIN and MAX

```sql
SELECT
    MIN(age),
    MAX(age)
FROM students;
```

Retrieves the minimum and maximum ages. 🎯

## 7.5 GROUP BY

```sql
SELECT
    department_id,
    COUNT(*) AS total_students
FROM students
GROUP BY department_id;
```

This groups records by department. 🧩

## 7.6 HAVING

Suppose we want departments containing at least two students. 👥

```sql
SELECT
    department_id,
    COUNT(*) AS total_students
FROM students
GROUP BY department_id
HAVING COUNT(*) >= 2;
```

Remember:

- WHERE filters rows before grouping. 🔍
- HAVING filters groups after aggregation. 📊

---

# 8. Subqueries and CTEs — Organise Complex Queries 🧠

Sometimes one SQL query needs the result of another query. 🔄

This is where subqueries become useful. 🧩

## 8.1 Subquery

Find students older than the average student age:

```sql
SELECT *
FROM students
WHERE age > (
    SELECT AVG(age)
    FROM students
);
```

The inner query calculates the average age. 🧮

The outer query retrieves students older than that average. 🔍

## 8.2 EXISTS

Suppose we want students who have at least one enrolment. 📚

```sql
SELECT *
FROM students AS s
WHERE EXISTS (
    SELECT 1
    FROM enrolments AS e
    WHERE e.student_id = s.id
);
```

EXISTS checks whether the subquery returns at least one row. 🧠

## 8.3 Common Table Expressions

A CTE allows you to define a named temporary result within a SQL statement. 🧩

Example:

```sql
WITH department_counts AS (
    SELECT
        department_id,
        COUNT(*) AS total_students
    FROM students
    GROUP BY department_id
)
SELECT *
FROM department_counts
WHERE total_students >= 2;
```

The CTE makes the query easier to understand. 😎

## 8.4 Recursive CTE

Recursive CTEs are useful for hierarchical data. 🌳

For example, organisational reporting structures. 🏢

```sql
WITH RECURSIVE numbers(n) AS (
    SELECT 1

    UNION ALL

    SELECT n + 1
    FROM numbers
    WHERE n < 5
)
SELECT *
FROM numbers;
```

Expected result:

```text
1
2
3
4
5
```

Recursive CTEs are supported by SQLite. 🧠

---

# 9. Window Functions — Analyse Rows Without Collapsing Them 🪟

Imagine a university wants to rank students according to their marks. 🎓

A normal GROUP BY may collapse multiple records into groups. 📊

Window functions allow calculations across related rows while preserving individual rows. 🧠

Example table:

```text
STUDENT_MARKS
+---------+-------+
| student | marks |
+---------+-------+
| Aman    |  90   |
| Riya    |  95   |
| Dev     |  80   |
+---------+-------+
```

Query:

```sql
SELECT
    student,
    marks,
    RANK() OVER (
        ORDER BY marks DESC
    ) AS rank_position
FROM student_marks;
```

Possible result:

```text
Riya | 95 | 1
Aman | 90 | 2
Dev  | 80 | 3
```

Other useful functions include:

- ROW_NUMBER(). 🔢
- RANK(). 🏆
- DENSE_RANK(). 🥇
- LAG(). ⏮️
- LEAD(). ⏭️
- SUM() OVER(). 🧮
- AVG() OVER(). 📊

Window functions were introduced in SQLite 3.25.0. 📌

---

# 10. UPSERT — Insert or Update Intelligently 🔄

Imagine a user already exists in the database. 👤

The application receives updated profile information. 📧

Should it always attempt a normal INSERT? 🤔

That may produce a uniqueness error. 🚨

SQLite supports UPSERT syntax. 🧠

Example:

```sql
INSERT INTO users (
    email,
    username
)
VALUES (
    'aman@example.com',
    'aman'
)
ON CONFLICT(email)
DO UPDATE SET
    username = excluded.username;
```

This means:

- Insert a new user if the email does not exist. ➕
- Update the username if the email conflicts. ✏️

The `excluded` reference represents the row that was proposed for insertion. 🧠

UPSERT support was introduced in SQLite 3.24.0. 📌

---

# 11. RETURNING — Retrieve Affected Rows Immediately 📥

Sometimes you insert a record and immediately need its generated ID. 🆔

SQLite supports RETURNING in modern versions. 📌

Example:

```sql
INSERT INTO students (
    name,
    email
)
VALUES (
    'Aman',
    'aman@example.com'
)
RETURNING id, name, email;
```

This returns information about the affected row. 📥

Python:

```python
cursor = connection.execute("""
    INSERT INTO students (name, email)
    VALUES (?, ?)
    RETURNING id, name
""", ("Aman", "aman@example.com"))

student = cursor.fetchone()

print(student)
```

RETURNING was introduced in SQLite 3.35.0. 📌

Check your runtime version before relying on it. 🔍

---

# 12. Prepared Statements and Parameter Binding 🔐

Let's revisit SQL injection from Module 02. 🧠

Suppose a login application receives:

```text
Username: aman
```

Unsafe:

```python
query = f"""
    SELECT *
    FROM users
    WHERE username = '{username}'
"""
```

Safe:

```python
cursor = connection.execute("""
    SELECT *
    FROM users
    WHERE username = ?
""", (username,))
```

The database driver binds the supplied value separately from SQL syntax. 🔐

## 12.1 Named Parameters

Python also supports named parameters. 🧩

```python
cursor = connection.execute("""
    SELECT *
    FROM users
    WHERE username = :username
""", {
    "username": "aman"
})
```

Named parameters can improve readability when a query has many inputs. 🧠

## 12.2 Why Parameterisation Is Important

Parameter binding helps prevent user input from changing the intended SQL structure. 🛡️

It also makes query code easier to maintain. 🧩

**Rule:** Never construct SQL by concatenating untrusted values into query text. 🔐

---

# 13. Transaction Engineering — Protect Multi-Step Operations 🔄

Now imagine a banking application. 🏦

Account A has ₹5,000. 💰

Account B has ₹2,000. 💰

You want to transfer ₹500 from A to B. 🔄

Two operations are required:

1. Subtract ₹500 from A. ➖
2. Add ₹500 to B. ➕

What if the first operation succeeds but the second fails? 😵‍💫

The money disappears from the combined account balances. 🚨

This is why we need transactions. 🧠

## 13.1 What Is a Transaction? 🎯

A transaction is a logical unit of database work that is treated as one controlled operation. 🔄

The goal is to ensure that related changes succeed or fail together. 🛡️

## 13.2 ACID Properties

| Property | Meaning |
|---|---|
| Atomicity | All operations succeed together or roll back |
| Consistency | Valid database rules remain satisfied |
| Isolation | Concurrent transactions are controlled |
| Durability | Committed changes survive failures according to configured guarantees |

Let's visualise a transfer. 👀

```text
             TRANSFER ₹500
                    |
                    v
             BEGIN TRANSACTION
                    |
             +------+------+
             |             |
             v             v
        DEBIT A        CREDIT B
             |             |
             +------+------+
                    |
                    v
               BOTH VALID?
                /       \
              YES       NO
               |         |
               v         v
             COMMIT   ROLLBACK
               |         |
               v         v
          TRANSFER    NO PARTIAL
          COMPLETE    TRANSFER
```

This is the basic transaction concept. 🧠

## 13.3 BEGIN

```sql
BEGIN;
```

Starts a transaction. 🔄

SQLite also supports:

```sql
BEGIN DEFERRED;
BEGIN IMMEDIATE;
BEGIN EXCLUSIVE;
```

These modes affect when locks are acquired and how transactions interact with other connections. 🔒

## 13.4 COMMIT

```sql
COMMIT;
```

Makes the transaction's changes committed. 🔐

## 13.5 ROLLBACK

```sql
ROLLBACK;
```

Cancels the transaction's uncommitted changes. 🔄

## 13.6 SAVEPOINT

Sometimes you need a controlled rollback to an intermediate point. 🎯

SQLite supports SAVEPOINT. 🧠

```sql
BEGIN;

INSERT INTO students (name, email)
VALUES ('Aman', 'aman@example.com');

SAVEPOINT before_course;

INSERT INTO courses (title, credits)
VALUES ('DBMS', 4);

ROLLBACK TO before_course;

COMMIT;
```

The course insertion is undone, while the earlier student insertion remains part of the transaction. 🔄

SAVEPOINT is useful for nested or partially recoverable transaction workflows. 🧩

---

# 14. Implement a Safe Banking Transaction 🏦

Let's build a practical example. 😎

First, create the accounts table:

```sql
CREATE TABLE accounts (
    id INTEGER PRIMARY KEY,
    owner TEXT NOT NULL,
    balance_paise INTEGER NOT NULL
        CHECK (balance_paise >= 0)
);
```

Insert two accounts:

```sql
INSERT INTO accounts (owner, balance_paise)
VALUES
    ('Aman', 500000),
    ('Riya', 200000);
```

Now implement a transfer. 🔄

```python
import sqlite3


def transfer_money(
    database_path,
    sender_id,
    receiver_id,
    amount_paise
):
    if amount_paise <= 0:
        raise ValueError("Amount must be positive")

    if sender_id == receiver_id:
        raise ValueError("Accounts must be different")

    connection = sqlite3.connect(
        database_path,
        timeout=5
    )

    try:
        connection.execute("BEGIN IMMEDIATE")

        debit = connection.execute("""
            UPDATE accounts
            SET balance_paise = balance_paise - ?
            WHERE id = ?
              AND balance_paise >= ?
        """, (
            amount_paise,
            sender_id,
            amount_paise
        ))

        if debit.rowcount != 1:
            raise ValueError(
                "Sender does not exist or has insufficient funds"
            )

        credit = connection.execute("""
            UPDATE accounts
            SET balance_paise = balance_paise + ?
            WHERE id = ?
        """, (
            amount_paise,
            receiver_id
        ))

        if credit.rowcount != 1:
            raise ValueError("Receiver does not exist")

        connection.commit()

        return True

    except Exception:
        connection.rollback()
        raise

    finally:
        connection.close()
```

### Why is this better? 🧠

- Rejects invalid transfer amounts. 🚫
- Rejects transfers to the same account. 🔍
- Starts a write transaction. 🔒
- Checks whether the sender has enough money. 💰
- Checks whether the receiver exists. 👤
- Commits only after both updates succeed. 🔄
- Rolls back when an error occurs. 🛡️

This is an educational transaction implementation, not a complete banking system. ⚠️

A production financial system additionally needs idempotency, transaction ledgers, auditability, reconciliation, authorisation, currency handling, fraud controls and carefully defined operational guarantees. 🔐

---

# 15. Application Architecture — Stop Writing Everything in One File 🏗️

Imagine writing your complete application inside one Python file. 😵‍💫

It contains:

- Login logic. 🔐
- User registration. 👤
- Database connections. 🔌
- SQL queries. 📝
- Business rules. 🧠
- Reports. 📊
- Error handling. 🚨

Soon it becomes difficult to maintain. 😭

Professional applications separate responsibilities. 🧩

## 15.1 Layered Architecture

```text
                PRESENTATION
                     |
                     v
                API / UI LAYER
                     |
                     v
                 SERVICE LAYER
                     |
                     v
               REPOSITORY LAYER
                     |
                     v
               DATABASE LAYER
                     |
                     v
                   SQLITE
```

### Presentation Layer 🎨

Handles what the user sees and interacts with. 👀

### API Layer 🌐

Receives application requests and returns responses. 📡

### Service Layer 🧠

Implements business workflows and coordinates operations. ⚙️

### Repository Layer 📚

Contains database retrieval and persistence operations. 🗄️

### Database Layer 🔌

Manages connections, SQL execution and transaction boundaries. 🔐

---

# 16. Repository Pattern — Separate Data Access from Business Logic 📚

Imagine your learning application needs to retrieve a student. 🎓

Without a repository, SQL may appear throughout the application. 😵‍💫

With a repository, database operations have a dedicated location. 🧠

## 16.1 What Is a Repository? 🎯

A repository is an application component that provides an organised interface for accessing and modifying stored data. 🗄️

It hides the details of SQL operations from the rest of the application. 🔐

## 16.2 Example

Create:

```text
student_repository.py
```

```python
import sqlite3


class StudentRepository:

    def __init__(self, database_path):
        self.database_path = database_path

    def get_by_id(self, student_id):
        with sqlite3.connect(
            self.database_path
        ) as connection:

            connection.row_factory = sqlite3.Row

            return connection.execute("""
                SELECT id, name, email
                FROM students
                WHERE id = ?
            """, (student_id,)).fetchone()

    def create(self, name, email):
        with sqlite3.connect(
            self.database_path
        ) as connection:

            cursor = connection.execute("""
                INSERT INTO students (name, email)
                VALUES (?, ?)
                RETURNING id
            """, (name, email))

            return cursor.fetchone()[0]

    def update_email(self, student_id, email):
        with sqlite3.connect(
            self.database_path
        ) as connection:

            cursor = connection.execute("""
                UPDATE students
                SET email = ?
                WHERE id = ?
            """, (email, student_id))

            return cursor.rowcount

    def delete(self, student_id):
        with sqlite3.connect(
            self.database_path
        ) as connection:

            cursor = connection.execute("""
                DELETE FROM students
                WHERE id = ?
            """, (student_id,))

            return cursor.rowcount
```

The repository gives the application a consistent data-access interface. 🧩

**Version note:** This example uses RETURNING, so use SQLite 3.35.0 or newer. 📌

---

# 17. Service Layer — Where Business Rules Belong 🧠

A repository handles persistence. 🗄️

But should it decide whether a user is allowed to register for a course? 🤔

That is usually a business-rule responsibility. 🎯

A service layer coordinates those rules. 🧠

Example:

```python
class StudentService:

    def __init__(self, student_repository):
        self.student_repository = student_repository

    def register_student(self, name, email):
        if not name.strip():
            raise ValueError("Name is required")

        if "@" not in email:
            raise ValueError("Invalid email format")

        return self.student_repository.create(
            name.strip(),
            email.strip()
        )
```

This example uses basic validation for teaching purposes. 🧪

Real email validation and account registration require more robust rules. 🔐

## 17.1 Repository vs Service

| Repository | Service |
|---|---|
| Retrieves records | Coordinates business operations |
| Inserts records | Validates workflows |
| Updates records | Applies business rules |
| Deletes records | Coordinates transactions |
| Encapsulates SQL | Encapsulates application behaviour |

Separating these responsibilities makes applications easier to test and maintain. 🚀

---

# 18. Dependency Injection — Make Components Replaceable 🧩

Imagine the service directly creates its own repository. 🤔

Then testing becomes more difficult because the service is tightly coupled to a specific implementation. 🔗

Dependency injection means providing a component with the dependencies it needs rather than forcing it to create those dependencies internally. 🧠

Example:

```python
repository = StudentRepository(
    "university.db"
)

service = StudentService(repository)
```

The service receives the repository from outside. 🔌

This makes it easier to replace the repository with a test implementation or a different persistence mechanism. 🧪

---

# 19. Application Integration with FastAPI 🌐

Now let's connect SQLite to a real web backend. 😎

Since DHritii uses FastAPI in its backend architecture, understanding this pattern is useful. 🚀

We will build a small educational API. 🧠

## 19.1 Project Structure

```text
university_api/
|
+-- app/
|   |
|   +-- main.py
|   +-- database.py
|   +-- models.py
|   +-- repository.py
|   +-- services.py
|
+-- data/
|   |
|   +-- university.db
|
+-- requirements.txt
```

## 19.2 Install FastAPI

```bash
python -m pip install fastapi uvicorn
```

## 19.3 Database Connection Dependency

Create:

```text
app/database.py
```

```python
import sqlite3
from pathlib import Path

DATABASE_PATH = Path("data/university.db")


def get_connection():
    DATABASE_PATH.parent.mkdir(
        parents=True,
        exist_ok=True
    )

    connection = sqlite3.connect(
        DATABASE_PATH,
        timeout=5
    )

    connection.row_factory = sqlite3.Row

    connection.execute(
        "PRAGMA foreign_keys = ON"
    )

    connection.execute(
        "PRAGMA busy_timeout = 5000"
    )

    try:
        yield connection

    finally:
        connection.close()
```

This generator can be used as a FastAPI dependency. 🔌

## 19.4 Create the API

Create:

```text
app/main.py
```

```python
from fastapi import FastAPI, Depends, HTTPException
from pydantic import BaseModel
import sqlite3

from app.database import get_connection


app = FastAPI(
    title="University Database API"
)


class StudentCreate(BaseModel):
    name: str
    email: str


@app.get("/")
def home():
    return {
        "message": "University API is running"
    }


@app.get("/students")
def get_students(
    connection: sqlite3.Connection = Depends(get_connection)
):
    rows = connection.execute("""
        SELECT id, name, email
        FROM students
        ORDER BY id
    """).fetchall()

    return [dict(row) for row in rows]


@app.post("/students")
def create_student(
    student: StudentCreate,
    connection: sqlite3.Connection = Depends(get_connection)
):
    try:
        cursor = connection.execute("""
            INSERT INTO students (name, email)
            VALUES (?, ?)
            RETURNING id, name, email
        """, (
            student.name,
            student.email
        ))

        row = cursor.fetchone()
        connection.commit()

        return dict(row)

    except sqlite3.IntegrityError:
        connection.rollback()

        raise HTTPException(
            status_code=409,
            detail="Student already exists or violates a constraint"
        )
```

Run:

```bash
uvicorn app.main:app --reload
```

The application should now expose HTTP endpoints for retrieving and creating students. 🌐

You can inspect the API documentation at:

```text
http://127.0.0.1:8000/docs
```

### Important production considerations ⚠️

This is a teaching implementation, not a complete production API. 🧠

Before deployment, add:

- Database initialisation and migrations. 🧩
- Authentication and authorisation. 🔐
- Request validation and domain-specific errors. 🛡️
- Structured logging. 📝
- Tests. 🧪
- Carefully defined transaction boundaries. 🔄
- A strategy for SQLite write contention. 🔒

For asynchronous FastAPI routes, remember that Python's standard `sqlite3` API is synchronous. ⚠️

Do not run blocking database operations directly on an event loop in a way that stalls other requests. 🧠

Use an appropriate synchronous execution strategy, threadpool integration or an asynchronous SQLite library when justified by the application architecture. 🔌

---

# 20. Application Integration with JavaScript and TypeScript 🌐

SQLite is not limited to Python. 😎

Applications written in JavaScript and TypeScript can also use SQLite through suitable libraries. 🧠

For example, Node.js projects may use:

- `better-sqlite3`. 📦
- `sqlite3`. 📦
- Node.js built-in SQLite support where available in the selected runtime. ⚙️

The exact API and runtime support vary. 📌

## 20.1 Example with better-sqlite3

Install:

```bash
npm install better-sqlite3
```

Example:

```javascript
const Database = require("better-sqlite3");

const db = new Database("university.db");

const insertStudent = db.prepare(`
    INSERT INTO students (name, email)
    VALUES (?, ?)
`);

const result = insertStudent.run(
    "Aman",
    "aman@example.com"
);

console.log(result.lastInsertRowid);

db.close();
```

The prepared statement accepts values separately from SQL text. 🔐

## 20.2 Why Learn Multiple Language Integrations? 🤔

Because database engineering is not tied to one programming language. 🧠

You may use:

- Python for backend services. 🐍
- TypeScript for web applications. 🌐
- C or C++ for systems software. ⚙️
- Rust for performance-sensitive tools. 🦀
- Kotlin for Android applications. 📱

The database concepts remain relevant even when the programming language changes. 🚀

---

# 21. Transaction Boundaries in Application Architecture 🔄

A common engineering mistake is allowing individual repository methods to commit independently when multiple operations must succeed together. ⚠️

Imagine registering a student and enrolling them in a mandatory course. 🎓

Two operations are required:

1. Create the student. 👤
2. Create the enrolment. 📚

If the second operation fails, the application may be left in an incomplete state. 🚨

The service should coordinate one transaction. 🧠

## 21.1 Transaction-Aware Service Example

```python
import sqlite3


def register_and_enrol(
    database_path,
    name,
    email,
    course_id
):
    connection = sqlite3.connect(database_path)

    try:
        connection.execute("BEGIN IMMEDIATE")

        student_cursor = connection.execute("""
            INSERT INTO students (name, email)
            VALUES (?, ?)
        """, (name, email))

        student_id = student_cursor.lastrowid

        connection.execute("""
            INSERT INTO enrolments (
                student_id,
                course_id
            )
            VALUES (?, ?)
        """, (student_id, course_id))

        connection.commit()

        return student_id

    except Exception:
        connection.rollback()
        raise

    finally:
        connection.close()
```

Both operations are part of one transaction. 🔐

If the course does not exist, the foreign-key constraint can reject the enrolment and the student insertion is rolled back. 🛡️

This is the type of consistency guarantee we want in real applications. 🧠

---

# 22. Idempotency — Prevent Accidental Duplicate Operations 🔁

Imagine a user clicks a payment button twice. 😵‍💫

Or a network request is retried because the response was lost. 🌐

The same operation may reach the backend more than once. 🚨

This can create duplicate records or duplicate business actions. ⚠️

Idempotency means that repeating an operation with the same identity does not produce repeated unintended effects. 🧠

## 22.1 Example: Request Tracking

```sql
CREATE TABLE processed_requests (
    request_id TEXT PRIMARY KEY,
    result TEXT NOT NULL,
    processed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

A request identifier can be used to detect repeated requests. 🔐

An application must still design the transaction carefully so that recording the request and performing the business operation are committed together. 🔄

Idempotency is particularly important for:

- Payments. 💰
- Synchronisation. 🌐
- Registration. 👤
- Message processing. 📨
- Background jobs. ⚙️

---

# 23. Error Handling in Application Integration 🚨

Applications must translate database failures into controlled application behaviour. 🧠

For example:

| Database problem | Possible application response |
|---|---|
| Unique constraint violation | HTTP 409 Conflict |
| Missing record | HTTP 404 Not Found |
| Invalid input | HTTP 400 or 422 |
| Temporary database contention | Retry or controlled service error |
| Database unavailable | HTTP 503 where appropriate |
| Unexpected database failure | HTTP 500 with internal logging |

Do not expose raw internal database errors to ordinary users. ⚠️

A user should receive a meaningful message, while detailed diagnostics are recorded securely in application logs. 🔐

## 23.1 Structured Logging

Example:

```python
import logging
import sqlite3

logging.basicConfig(level=logging.INFO)

logger = logging.getLogger("database")


def get_student(connection, student_id):
    try:
        return connection.execute("""
            SELECT *
            FROM students
            WHERE id = ?
        """, (student_id,)).fetchone()

    except sqlite3.Error:
        logger.exception(
            "Failed to retrieve student"
        )
        raise
```

`logger.exception()` records exception information while handling the exception. 📝

Avoid logging passwords, encryption keys, private tokens or sensitive personal data. 🔐

---

# 24. Testing Database-Backed Applications 🧪

A database application that has never been tested is an unfinished engineering project. ⚠️

We need to verify that:

- Records can be created. ➕
- Records can be retrieved. 🔍
- Updates work correctly. ✏️
- Deletions behave as intended. ❌
- Constraints reject invalid data. 🔐
- Transactions roll back correctly. 🔄
- SQL injection attempts do not alter query structure. 🛡️

## 24.1 Why Use an In-Memory Database? 🧠

SQLite supports:

```python
connection = sqlite3.connect(":memory:")
```

This creates a temporary in-memory database. 🧠

It is useful for isolated tests. 🧪

However, each independent `:memory:` connection normally receives its own separate database. ⚠️

Do not expect two ordinary in-memory connections to share the same data. 🔍

## 24.2 Example Unit Test

Install:

```bash
python -m pip install pytest
```

Create:

```text
test_students.py
```

```python
import sqlite3


def create_test_database():
    connection = sqlite3.connect(":memory:")

    connection.execute("""
        CREATE TABLE students (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE
        )
    """)

    return connection


def test_student_creation():
    connection = create_test_database()

    connection.execute("""
        INSERT INTO students (name, email)
        VALUES (?, ?)
    """, ("Aman", "aman@example.com"))

    result = connection.execute("""
        SELECT name
        FROM students
        WHERE email = ?
    """, ("aman@example.com",)).fetchone()

    assert result[0] == "Aman"

    connection.close()


def test_duplicate_email_rejected():
    connection = create_test_database()

    connection.execute("""
        INSERT INTO students (name, email)
        VALUES (?, ?)
    """, ("Aman", "aman@example.com"))

    try:
        connection.execute("""
            INSERT INTO students (name, email)
            VALUES (?, ?)
        """, ("Riya", "aman@example.com"))

    except sqlite3.IntegrityError:
        pass

    else:
        raise AssertionError("Duplicate email was accepted")

    connection.close()
```

Run:

```bash
pytest -v
```

You have now created automated database tests. 🏆

## 24.3 What Should a Professional Test Suite Include? 🎯

| Test category | Purpose |
|---|---|
| Unit tests | Test individual components |
| Repository tests | Verify SQL and persistence |
| Service tests | Verify business rules |
| Integration tests | Test complete application workflows |
| Constraint tests | Verify database integrity rules |
| Transaction tests | Verify commit and rollback behaviour |
| Concurrency tests | Investigate lock contention |
| Migration tests | Verify schema upgrades |

---

# 25. Common Integration Mistakes 🚨

| Mistake | Consequence | Better engineering approach |
|---|---|---|
| SQL inside every application component | Tight coupling | Use a repository or data-access layer |
| String-built queries | SQL injection | Parameter binding |
| Missing transaction boundaries | Partial business operations | Coordinate transactions |
| Commit after every tiny operation | Incomplete multi-step workflows | Commit at the correct unit-of-work boundary |
| Unclosed connections | Resource and locking problems | Define ownership and closure |
| Fetching huge datasets at once | Memory pressure | Iterate or paginate |
| Ignoring database exceptions | Unpredictable behaviour | Handle errors deliberately |
| Retrying everything | Duplicate side effects | Use safe, bounded retry policies |
| Sharing connections carelessly | Thread and transaction conflicts | Control connection ownership |
| No automated tests | Hidden regressions | Build database and integration tests |

---

# 26. Practical Engineering Project — University Management API 🎓

Now combine the module into one working project. 😎

## Project Structure

```text
sqlite-university/
|
+-- app/
|   |
|   +-- main.py
|   +-- database.py
|   +-- repository.py
|   +-- services.py
|   +-- schemas.py
|
+-- data/
|   |
|   +-- university.db
|
+-- tests/
|   |
|   +-- test_students.py
|   +-- test_courses.py
|   +-- test_transactions.py
|
+-- requirements.txt
+-- README.md
```

## Required Features 🚀

### Student Management 👨‍🎓

- Register students. ➕
- Retrieve students. 🔍
- Update student information. ✏️
- Delete students. ❌

### Course Management 📚

- Create courses. 🆕
- Retrieve courses. 📖
- Update course information. ✏️
- Delete courses. ❌

### Enrolment Management 📝

- Enrol students in courses. 🔗
- Prevent duplicate enrolments. 🔐
- Retrieve student enrolments. 🔍
- Remove enrolments safely. 🧹

### Reliability Features 🛡️

- Parameterised SQL. 🔐
- Transaction management. 🔄
- Foreign-key enforcement. 🔗
- Error handling. 🚨
- Automated tests. 🧪
- Health checks. 🩺

### Engineering Deliverables 📦

1. Working SQLite database. 🗄️
2. Python database layer. 🐍
3. Repository implementation. 📚
4. Service layer. 🧠
5. API endpoints. 🌐
6. Automated tests. 🧪
7. Architecture diagram. 🗺️
8. Project README. 📝

---

# 27. Industry Case Study — DHritii Companion OS 🧠

Let's connect these concepts to a real product architecture. 🚀

DHritii Companion OS has learning, notes, tasks and other application modules. 🧩

Imagine a user creates a note while offline. 📱

The application must:

1. Accept the note. 📝
2. Validate the input. 🔍
3. Store it locally. 🗄️
4. Confirm the transaction. 🔐
5. Display the saved note. 👀
6. Synchronise it later if the product supports that workflow. 🌐

A suitable local data-access architecture could look like this. 🏗️

```text
                DHRITII APPLICATION
                        |
             +----------+----------+
             |          |          |
             v          v          v
           NOTES      LEARNING    TASKS
           MODULE     MODULE      MODULE
             |          |          |
             +----------+----------+
                        |
                        v
                  SERVICE LAYER
                        |
                        v
                 REPOSITORY LAYER
                        |
                        v
                SQLITE CONNECTION
                        |
                        v
                  SQLITE DATABASE
                        |
                        v
                 LOCAL DEVICE DATA
```

This is a proposed architecture for learning, not a claim about the current repository implementation. 📌

## Important Product Engineering Questions 🤔

- What information must remain available offline? 📱
- Which operations must be atomic? 🔐
- How are duplicate synchronisation requests prevented? 🔁
- How are conflicting edits resolved? ⚖️
- How are local records protected? 🛡️
- How are schema upgrades performed? 🔄
- Which data belongs in local SQLite and which belongs in a shared server database? 🌐

These questions connect database programming with distributed systems engineering. 🧠

---

# 28. AKTU and GATE Preparation 🎓

## Short-answer questions 📝

1. Define CRUD operations. 🔄
2. What is a database cursor? 🔍
3. Explain `fetchone()` and `fetchall()`. 📥
4. What is parameterised SQL? 🔐
5. Define INNER JOIN and LEFT JOIN. 🔗
6. What is a CTE? 🧩
7. Define a window function. 🪟
8. Explain UPSERT. 🔄
9. Define a database transaction. 🧠
10. What are ACID properties? 🔐
11. What is a repository pattern? 📚
12. Define idempotency. 🔁

## Long-answer questions 📚

1. Explain CRUD implementation using Python and SQLite. 🐍
2. Discuss different SQL JOIN operations with examples. 🔗
3. Explain transaction management with a suitable banking example. 🏦
4. Describe layered application architecture for database-backed applications. 🏗️
5. Explain SQL injection prevention using parameterised queries. 🔐
6. Discuss database integration and testing techniques. 🧪

## GATE-oriented conceptual questions 🎯

- Differentiate WHERE and HAVING. 🔍
- Explain the difference between UNION and UNION ALL. 🧩
- How does EXISTS differ from IN? 🧠
- Why are transaction boundaries important? 🔄
- What is the difference between atomicity and durability? 🔐
- Why is idempotency important in distributed applications? 🌐

---

# 29. Module 04 Mastery Checklist 🏆

| Competency | Required evidence |
|---|---|
| CRUD | Working implementation of all four operations |
| Python integration | Working sqlite3 connection layer |
| Result retrieval | fetchone, fetchmany and iteration |
| Query engineering | Filters, joins, aggregation and subqueries |
| Advanced SQL | CTE and window-function experiments |
| Parameterisation | Safe user-input handling |
| Transactions | Successful commit and rollback experiments |
| SAVEPOINT | Working partial rollback experiment |
| Repository pattern | Independent data-access component |
| Service layer | Business-rule implementation |
| API integration | Working FastAPI endpoints |
| Error handling | Controlled database exceptions |
| Idempotency | Duplicate-request protection experiment |
| Testing | Automated test suite |
| Architecture | Documented application-to-database design |

**Mastery condition:** You must be able to build an application that performs database operations safely, preserves business invariants and handles failure without leaving inconsistent data. 🧠

---

# 30. Knowledge Bridge — The Final L2 Mission 🌉

We can now:

- Design database schemas. 🧩
- Enforce data integrity. 🔐
- Create indexes. 🌳
- Write SQL queries. 📝
- Connect applications to SQLite. 🔌
- Implement transactions. 🔄
- Build repositories and services. 🏗️
- Test database-backed applications. 🧪

But how do we know that our application remains reliable when data grows, failures occur and deployment environments change? 🤔

How do we back up the database? 📦

How do we restore it? 🔄

How do we investigate slow queries? 🔍

How do we prepare a database-backed application for real deployment? 🚀

That is our final L2 mission. 🏆

## NEXT — MODULE 05 🛡️

**SQLite Testing, Performance, Backup, Recovery and Deployment Capstone** 🚀

We will combine the complete L2 journey into a tested, maintainable and deployable SQLite application. 🧠

---

# FINAL MESSAGE ❤️

Today you crossed an important engineering boundary. 😎

You moved from understanding database structures to making applications communicate with them. 🔌

You now understand why SQL, application architecture, transactions, testing and error handling must work together. 🧠

Remember this principle:

**A database-backed application is only as reliable as the way it manages its data operations.** 🔐

**SQLite L2 — Module 04: COMPLETE AS LEARNING MATERIAL.** 🏆

**Practical mastery: Pending project implementation and verification.** 🧪
