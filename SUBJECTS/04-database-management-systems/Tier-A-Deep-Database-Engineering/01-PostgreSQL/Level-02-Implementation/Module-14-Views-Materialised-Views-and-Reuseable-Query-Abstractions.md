# 🧠 Module 14 — Views, Materialized Views and Reusable Query Abstractions

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `14-views-materialized-views-and-reusable-query-abstractions.md`

---

# 🎯 1. Mission Brief — Build Reusable Database Interfaces

Imagine you are developing a university management system. 🎓

Your database contains:

- Students.
- Departments.
- Courses.
- Enrollments.
- Semester results.
- Teachers.
- Attendance.
- Examination records.

Now imagine that the university dashboard repeatedly needs this report:

| Student | Department | Total Courses | Average Marks |
|---|---|---:|---:|
| Aman | CSE | 4 | 89.5 |
| Riya | CSE | 5 | 92.0 |
| Rahul | IT | 3 | 78.5 |

To generate this report, you may need multiple JOINs, aggregations and subqueries. 🧩

Should every developer rewrite the same complicated SQL query whenever the dashboard needs this information?

Absolutely not. 😭

PostgreSQL provides a feature called a **VIEW**.

A view allows you to save a SQL query under a database object name and reuse it like a table in many queries.

But there's another problem.

What if the report requires millions of rows and expensive calculations?

Recalculating everything every time may be inefficient.

That's where **MATERIALIZED VIEWS** become useful.

### 🎮 What you'll master

1. Understand database views.
2. Create and manage views.
3. Use views in SELECT queries.
4. Understand updatable views.
5. Learn CHECK OPTION.
6. Understand view dependencies.
7. Explore view security.
8. Understand materialized views.
9. Refresh materialized views.
10. Index materialized views.
11. Understand concurrent refresh.
12. Compare views, materialized views and tables.
13. Build a university reporting system.
14. Understand production use cases and performance trade-offs.

---

# 🗺️ 2. Knowledge Map — Connect Previous Modules

Let's see how this module connects to our previous SQL journey. 🔗

```text
MODULE 08 — SELECT AND FILTERING
          |
          v
MODULE 09 — EXPRESSIONS AND FUNCTIONS
          |
          v
MODULE 10 — AGGREGATION
          |
          v
MODULE 11 — JOINS
          |
          v
MODULE 12 — SUBQUERIES AND CTEs
          |
          v
MODULE 13 — WINDOW FUNCTIONS
          |
          v
MODULE 14 — VIEWS AND MATERIALIZED VIEWS
          |
          v
REUSABLE DATABASE INTERFACES
```

We already know how to write complex SQL queries.

Now we'll learn how to turn those queries into reusable database objects. 🧠

---

# 🎬 3. The Restaurant Analogy — Understanding a View

Imagine a restaurant kitchen. 🍽️

The kitchen stores hundreds of ingredients:

- Vegetables.
- Rice.
- Spices.
- Sauces.
- Oil.
- Flour.

Customers don't want to inspect every ingredient separately.

They want a prepared dish called:

**Special Vegetable Biryani.**

The restaurant combines multiple ingredients into one useful output.

A database view works similarly.

It combines information from one or more underlying tables and presents it through a named query.

### Visualise the architecture

```text
              DATABASE
                  |
       ┌──────────┼──────────┐
       |          |          |
       v          v          v
    STUDENTS   DEPARTMENTS  RESULTS
       |          |          |
       └──────────┼──────────┘
                  |
                  v
             SQL QUERY
                  |
                  v
            STUDENT VIEW
                  |
                  v
          APPLICATION DASHBOARD
```

The view presents a simplified interface to the underlying data.

---

# 🧩 4. What Is a Database View?

A **VIEW** is a named database object defined by a SELECT query.

In PostgreSQL, a normal view stores the query definition rather than storing a separate copy of its result rows.

When a query accesses the view, PostgreSQL generally expands the view definition into the surrounding query and plans the combined statement.

### Basic syntax

```sql
CREATE VIEW view_name AS
SELECT column1, column2
FROM table_name
WHERE condition;
```

Let's understand every part.

| Component | Meaning |
|---|---|
| CREATE VIEW | Creates a view |
| view_name | Name of the view |
| AS | Introduces the query definition |
| SELECT | Defines the result |
| FROM | Identifies source tables |
| WHERE | Applies filtering conditions |

### Your first view

Suppose we have a table:

```sql
CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks NUMERIC(5,2)
);
```

Create a view:

```sql
CREATE VIEW student_basic_view AS
SELECT
    student_id,
    student_name,
    department
FROM students;
```

Congratulations! 🎉

You've created your first PostgreSQL view.

Now use it like a table:

```sql
SELECT *
FROM student_basic_view;
```

You can also filter its output:

```sql
SELECT *
FROM student_basic_view
WHERE department = 'CSE';
```

You don't need to repeat the original SELECT query.

---

# 🔍 5. How Does a View Actually Work?

This is an important architectural concept.

Suppose you create:

```sql
CREATE VIEW cse_students AS
SELECT *
FROM students
WHERE department = 'CSE';
```

Then execute:

```sql
SELECT *
FROM cse_students;
```

Conceptually, PostgreSQL can expand the view definition into the outer query.

```text
APPLICATION QUERY
       |
       v
SELECT * FROM cse_students
       |
       v
VIEW DEFINITION
       |
       v
SELECT * FROM students
WHERE department = 'CSE'
       |
       v
QUERY PLANNER
       |
       v
EXECUTION PLAN
       |
       v
RESULT
```

### Important observation

A normal view does not automatically create a stored copy of the query's output.

If the underlying table changes, a later query against the view can reflect those changes according to the transaction's visibility rules.

### Example

```sql
INSERT INTO students (
    student_name,
    department,
    marks
)
VALUES (
    'Aman',
    'CSE',
    89
);
```

Now:

```sql
SELECT *
FROM cse_students;
```

The newly inserted CSE student can appear in the view.

No manual refresh is required for a normal view.

---

# 🏗️ 6. Creating Views from Multiple Tables

Views become especially useful when information is distributed across related tables.

Let's use our university example.

### Students table

```sql
CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department_id INTEGER NOT NULL
);
```

### Departments table

```sql
CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);
```

### Enrollments table

```sql
CREATE TABLE enrollments (
    enrollment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_name TEXT NOT NULL
);
```

### Results table

```sql
CREATE TABLE results (
    result_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    marks NUMERIC(5,2) CHECK (marks BETWEEN 0 AND 100)
);
```

Now create a view combining student and department information:

```sql
CREATE VIEW student_department_view AS
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON d.department_id = s.department_id;
```

Use it:

```sql
SELECT *
FROM student_department_view;
```

### Visualisation

```text
STUDENTS                  DEPARTMENTS
   |                           |
   | student_id                | department_id
   | department_id ------------|
   |                           |
   └──────────┬────────────────┘
              |
              v
             JOIN
              |
              v
    STUDENT_DEPARTMENT_VIEW
              |
              v
        APPLICATION
```

A view can hide complicated joins behind a simple reusable name.

---

# 🧠 7. Views as an Abstraction Layer

Let's understand the word **abstraction**.

Suppose a frontend developer needs a student's name and department.

Without a view:

```sql
SELECT
    s.student_name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON d.department_id = s.department_id;
```

With a view:

```sql
SELECT
    student_name,
    department_name
FROM student_department_view;
```

The second query is simpler.

The frontend developer doesn't need to know the complete internal relationship between the tables.

### Three architectural layers

```text
┌───────────────────────────────┐
│       APPLICATION LAYER       │
│                               │
│  Frontend / Backend / APIs    │
└───────────────┬───────────────┘
                |
                v
┌───────────────────────────────┐
│      DATABASE VIEW LAYER      │
│                               │
│  Reusable query abstractions  │
└───────────────┬───────────────┘
                |
                v
┌───────────────────────────────┐
│        STORAGE LAYER          │
│                               │
│  Tables / Indexes / Data      │
└───────────────────────────────┘
```

Views can help separate application-facing data interfaces from the underlying table structure.

However, they don't automatically solve every schema migration or compatibility problem.

Applications still need deliberate interface versioning and testing.

---

# 🔄 8. Updating and Managing Views

PostgreSQL provides commands for managing views.

## 8.1 CREATE OR REPLACE VIEW

Suppose your existing view contains:

```sql
CREATE VIEW student_basic_view AS
SELECT
    student_id,
    student_name
FROM students;
```

Now you want to add the department column.

You can use:

```sql
CREATE OR REPLACE VIEW student_basic_view AS
SELECT
    student_id,
    student_name,
    department
FROM students;
```

PostgreSQL allows replacing the query definition.

### Important limitation

`CREATE OR REPLACE VIEW` has compatibility rules.

Existing output columns generally need to retain their names, order and data types.

New columns can generally be appended after existing columns.

It is not a universal mechanism for arbitrarily changing an existing view's interface.

## 8.2 Rename a view

```sql
ALTER VIEW student_basic_view
RENAME TO student_summary_view;
```

## 8.3 Change view ownership

```sql
ALTER VIEW student_summary_view
OWNER TO database_admin;
```

The target role must exist, and the executing role must have the necessary ownership and role privileges.

## 8.4 Drop a view

```sql
DROP VIEW student_summary_view;
```

## 8.5 Drop with CASCADE

```sql
DROP VIEW student_summary_view CASCADE;
```

This can also remove dependent objects.

Be extremely careful with CASCADE in production systems. ⚠️

Prefer checking dependencies before removing database objects.

---

# ✏️ 9. Are Views Updatable?

Here's an interesting question.

We already know how to retrieve data through a view.

But can we insert, update or delete data through a view?

Sometimes, yes.

PostgreSQL supports automatically updatable views under specific conditions.

### Example

Create a simple view:

```sql
CREATE VIEW cse_students AS
SELECT
    student_id,
    student_name,
    department,
    marks
FROM students
WHERE department = 'CSE';
```

Now try inserting through it:

```sql
INSERT INTO cse_students (
    student_name,
    department,
    marks
)
VALUES (
    'Riya',
    'CSE',
    92
);
```

For a suitable automatically updatable view, PostgreSQL can redirect the insertion to the underlying table.

### Why does this work?

The view is based on one underlying table and directly exposes its columns.

PostgreSQL can identify where the inserted values belong.

### A view may not be automatically updatable when it contains features such as:

- GROUP BY.
- HAVING.
- DISTINCT.
- Aggregate functions.
- Window functions.
- Set operations.
- Certain joins.
- Certain computed expressions.

The exact PostgreSQL rules are more detailed than this list, but these are common reasons a view is not automatically updatable.

---

# 🛡️ 10. CHECK OPTION — Control What Enters a Filtered View

Now imagine a view that only displays CSE students.

```sql
CREATE VIEW cse_students AS
SELECT
    student_id,
    student_name,
    department
FROM students
WHERE department = 'CSE';
```

What happens if someone inserts an IT student through this view?

```sql
INSERT INTO cse_students (
    student_name,
    department
)
VALUES (
    'Rahul',
    'IT'
);
```

Without an applicable check option, an automatically updatable view can allow a row that doesn't satisfy the view condition to be inserted into the underlying table.

The inserted row simply won't appear in the view afterward.

That can be confusing. 😵

### Add WITH CHECK OPTION

```sql
CREATE OR REPLACE VIEW cse_students AS
SELECT
    student_id,
    student_name,
    department
FROM students
WHERE department = 'CSE'
WITH CHECK OPTION;
```

Now PostgreSQL checks whether changes made through the view satisfy its condition.

An IT student inserted through this view will be rejected.

### Visualise the rule

```text
         INSERT THROUGH VIEW
                 |
                 v
          Is department CSE?
                 |
          ┌──────┴──────┐
          |             |
         YES            NO
          |             |
          v             v
        ACCEPT         REJECT
```

### LOCAL vs CASCADED CHECK OPTION

PostgreSQL supports:

- `LOCAL`
- `CASCADED`

These matter when views are built on other views.

`LOCAL` checks the conditions associated with the current view level.

`CASCADED` checks the current view and applicable underlying view conditions.

If no option is specified, PostgreSQL uses CASCADED behaviour.

Example:

```sql
CREATE VIEW cse_students AS
SELECT *
FROM students
WHERE department = 'CSE'
WITH CASCADED CHECK OPTION;
```

CHECK OPTION is a view-update constraint, not a replacement for table-level constraints.

---

# 🔐 11. View Security — Who Can See What?

Views can help implement controlled data access.

Imagine a university database contains:

| student_id | student_name | marks | phone_number |
|---:|---|---:|---|
| 1 | Aman | 89 | Private |
| 2 | Riya | 92 | Private |

A public dashboard may need names and marks, but not phone numbers.

We can create:

```sql
CREATE VIEW public_student_results AS
SELECT
    student_id,
    student_name,
    marks
FROM students;
```

Grant access to the view:

```sql
GRANT SELECT
ON public_student_results
TO reporting_user;
```

The reporting role does not automatically receive permission to query the underlying table.

This can help expose only selected columns and rows.

### Important security warning

A view is not automatically a complete security boundary.

You must understand ownership, underlying permissions, view options, row-level security and role membership.

### PostgreSQL security_invoker

By default, PostgreSQL views generally check underlying relation permissions using the view owner's privileges.

PostgreSQL 15 introduced the `security_invoker` view option.

Example:

```sql
CREATE VIEW public_student_results
WITH (security_invoker = true)
AS
SELECT
    student_id,
    student_name,
    marks
FROM students;
```

With `security_invoker = true`, underlying relation permissions and applicable row-level security policies are checked using the invoking user.

This is useful when the intended security model requires caller-based access checks.

### security_barrier

PostgreSQL also supports the `security_barrier` view option.

Example:

```sql
CREATE VIEW public_student_results
WITH (security_barrier = true)
AS
SELECT
    student_id,
    student_name,
    marks
FROM students;
```

A security-barrier view restricts certain optimiser transformations that could otherwise allow expressions to be evaluated before the view's security qualifications.

This can help prevent information leakage through unsafe functions or predicates.

It may also restrict optimisation opportunities.

### Engineering rule

Never assume that hiding a column in a view alone guarantees complete security.

Test access using the actual application roles.

---

# 🔗 12. View Dependencies

Database objects often depend on other database objects.

Example:

```text
STUDENTS TABLE
      |
      v
STUDENT_BASIC_VIEW
      |
      v
STUDENT_REPORT_VIEW
      |
      v
APPLICATION REPORT
```

If you remove the underlying table, dependent views may become invalid or prevent the operation.

PostgreSQL tracks database dependencies through its system catalogues.

You can inspect view definitions using:

```sql
SELECT
    schemaname,
    viewname,
    definition
FROM pg_views
WHERE schemaname = 'public';
```

Another option:

```sql
SELECT
    table_schema,
    table_name,
    view_definition
FROM information_schema.views
WHERE table_schema = 'public';
```

To inspect the definition of a particular view in `psql`:

```sql
\d+ student_basic_view
```

For more advanced dependency investigation, PostgreSQL's system catalogue includes:

- `pg_class`
- `pg_rewrite`
- `pg_depend`
- `pg_namespace`

Understanding dependencies is important when performing schema migrations.

---

# ⚡ 13. The Big Problem — Expensive Reports

Now imagine your university has:

- 10 million students.
- 100 million examination records.
- 50 million enrollment records.

The management dashboard needs a report containing:

- Department-wise average marks.
- Total students.
- Highest marks.
- Lowest marks.
- Course enrollment totals.

The report query may require large scans, joins and aggregations.

A normal view does not store a separate copy of the report's results.

It represents a query that is planned and executed when accessed.

So repeated report requests may require expensive calculations repeatedly.

What if we could store the calculated result? 🤔

That's where materialized views enter the story.

---

# 💾 14. What Is a Materialized View?

A **MATERIALIZED VIEW** stores the result of a query as a database object.

Unlike a normal view, its query result is physically stored.

### Visual comparison

```text
NORMAL VIEW
───────────

Base Tables
     |
     v
View Query
     |
     v
Calculate Result
     |
     v
Return Result


MATERIALIZED VIEW
─────────────────

Base Tables
     |
     v
View Query
     |
     v
Calculate Result
     |
     v
STORE RESULT
     |
     v
Future Queries Read Stored Result
```

### Basic syntax

```sql
CREATE MATERIALIZED VIEW materialized_view_name AS
SELECT ...
FROM ...
WITH DATA;
```

`WITH DATA` means PostgreSQL executes the defining query and populates the materialized view during creation.

You can also create it using:

```sql
CREATE MATERIALIZED VIEW student_report AS
SELECT
    department,
    AVG(marks) AS average_marks,
    COUNT(*) AS total_students
FROM students
GROUP BY department;
```

Now query it:

```sql
SELECT *
FROM student_report;
```

The result is stored rather than recalculated from the underlying tables for every ordinary SELECT against the materialized view.

---

# 🔄 15. Normal View vs Materialized View

This is one of the most important comparisons in the module.

| Feature | Normal View | Materialized View |
|---|---|---|
| Stores query definition | Yes | Yes |
| Stores result rows separately | No | Yes |
| Result calculated on access | Based on current query and visible data | Reads stored result |
| Automatically reflects base-table changes | On subsequent queries | No |
| Refresh required | No | Yes, to update stored results |
| Indexes on result rows | Not directly as a separate relation | Yes |
| Storage consumption | No separate result storage | Uses storage |
| Useful for | Reusable query abstraction | Expensive reports and precomputed results |

### The simplest memory trick

**VIEW = Query abstraction.**

**MATERIALIZED VIEW = Stored query result.**

Remember this distinction forever. ❤️

---

# 🕒 16. Data Freshness — Why Materialized Views Become Stale

Imagine a materialized view contains this result:

| Department | Average Marks |
|---|---:|
| CSE | 85 |
| IT | 80 |

Now a student receives new marks.

The underlying table changes.

But the materialized view still contains its previously stored result.

Why?

Because PostgreSQL does not automatically refresh a materialized view after every underlying table modification.

### Visualise the problem

```text
TIME 1
──────

STUDENTS TABLE
      |
      v
MATERIALIZED VIEW
      |
      v
CSE Average = 85


TIME 2
──────

STUDENT MARKS CHANGE
      |
      v
STUDENTS TABLE UPDATED
      |
      X
MATERIALIZED VIEW UNCHANGED
      |
      v
CSE Average still = 85


TIME 3
──────

REFRESH MATERIALIZED VIEW
      |
      v
RECALCULATE RESULT
      |
      v
CSE Average = New Value
```

This is called a **stale materialized view**.

### Important engineering concept

Materialized views trade freshness for potentially faster reads.

The acceptable delay depends on the application's business requirements.

For a university dashboard, refreshing every few minutes may be acceptable.

For a real-time payment balance, stale data may be unacceptable.

---

# 🔄 17. Refreshing a Materialized View

PostgreSQL provides:

```sql
REFRESH MATERIALIZED VIEW student_report;
```

This reruns the materialized view's defining query and replaces its stored contents with the refreshed result.

### Example

```sql
INSERT INTO students (
    student_name,
    department,
    marks
)
VALUES (
    'Neha',
    'CSE',
    95
);
```

Refresh:

```sql
REFRESH MATERIALIZED VIEW student_report;
```

Now:

```sql
SELECT *
FROM student_report;
```

The result reflects the refreshed calculation.

### WITH NO DATA

You can also create or refresh a materialized view without populating its data.

```sql
CREATE MATERIALIZED VIEW student_report_empty AS
SELECT
    department,
    AVG(marks) AS average_marks
FROM students
GROUP BY department
WITH NO DATA;
```

The materialized view is initially unpopulated.

Trying to read it before it is populated causes PostgreSQL to report that the materialized view has not been populated.

Populate it later:

```sql
REFRESH MATERIALIZED VIEW student_report_empty;
```

Or create a new unpopulated version of the result:

```sql
REFRESH MATERIALIZED VIEW student_report_empty
WITH NO DATA;
```

An unpopulated materialized view cannot be queried normally until it is populated again.

---

# 🚦 18. Concurrent Refresh — Keep Readers Working

Consider a dashboard with thousands of users.

You need to refresh its materialized view.

A normal refresh:

```sql
REFRESH MATERIALIZED VIEW student_report;
```

can block concurrent readers of that materialized view while the refresh operation runs.

PostgreSQL provides:

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY student_report;
```

This allows concurrent SELECT queries to continue reading the materialized view during the refresh.

### But there is an important requirement

To use `CONCURRENTLY`, the materialized view must already be populated and must have at least one qualifying UNIQUE index that:

- Uses only column names.
- Includes all rows.
- Is not a partial index.
- Is not an expression index.

Example:

```sql
CREATE UNIQUE INDEX student_report_department_uidx
ON student_report(department);
```

Now:

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY student_report;
```

### Compare

| Normal refresh | Concurrent refresh |
|---|---|
| Blocks concurrent readers of the materialized view | Allows concurrent SELECT access |
| Does not require the qualifying UNIQUE index | Requires a qualifying UNIQUE index |
| Can be simpler and efficient | Has additional processing overhead |
| Useful when blocking is acceptable | Useful when read availability matters |

### Important limitations

- Only one refresh of a particular materialized view can run at a time.
- `CONCURRENTLY` cannot be combined with `WITH NO DATA`.
- The materialized view must already be populated.
- The UNIQUE index requirement must be satisfied.

A concurrent refresh is not automatically faster.

Choose it based on availability requirements and workload.

---

# 📇 19. Indexing Materialized Views

Materialized views store their result rows.

Therefore, PostgreSQL allows indexes on them.

Example:

```sql
CREATE INDEX idx_student_report_average
ON student_report(average_marks);
```

Now queries filtering on the indexed column may benefit:

```sql
SELECT *
FROM student_report
WHERE average_marks > 80;
```

A unique index can also be useful for concurrent refresh requirements.

### Important distinction

You cannot directly create an ordinary index on a normal view as though it were a stored table.

You generally index the underlying base tables or use a materialized view when separately stored result rows are appropriate.

### Engineering trade-off

Indexes improve some read operations but consume storage and add maintenance overhead.

Materialized views also need refresh work.

So your total system cost includes:

```text
MATERIALIZED VIEW COST
          |
   ┌──────┼──────────┐
   |      |          |
   v      v          v
 Storage Indexes  Refresh Work
```

Do not create indexes without considering the queries that will use them.

---

# 🏭 20. Real-World Applications of Materialized Views

Materialized views are especially useful when expensive calculations are repeated frequently and some delay in freshness is acceptable.

| Industry | Example |
|---|---|
| E-commerce | Daily product sales summary |
| Banking | Historical reporting aggregates |
| Education | Department performance dashboard |
| SaaS | Monthly customer usage reports |
| Logistics | Shipment performance summaries |
| Healthcare analytics | Historical statistical summaries |
| Finance | Periodic revenue and expense reports |
| Retail | Store-wise sales analytics |

### Example — E-commerce reporting

Suppose the application repeatedly needs:

- Product name.
- Total orders.
- Total quantity sold.
- Total revenue.

A materialized view can store this expensive summary.

```sql
CREATE MATERIALIZED VIEW product_sales_summary AS
SELECT
    p.product_id,
    p.product_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue
FROM products AS p
LEFT JOIN order_items AS oi
    ON oi.product_id = p.product_id
LEFT JOIN orders AS o
    ON o.order_id = oi.order_id
GROUP BY
    p.product_id,
    p.product_name;
```

This is illustrative SQL; a real schema should also define order status, cancelled orders, currency and revenue-recognition rules.

The dashboard can then query the precomputed result:

```sql
SELECT *
FROM product_sales_summary
ORDER BY total_revenue DESC;
```

---

# ⚖️ 21. View vs Materialized View vs Table

Let's compare all three.

| Feature | Table | View | Materialized View |
|---|---|---|---|
| Stores independent data rows | Yes | No | Yes |
| Defined by a SELECT query | No | Yes | Yes |
| Automatically follows source changes | Not applicable | Yes, when queried | No |
| Can have indexes | Yes | Not directly | Yes |
| Supports direct data modification | Yes | Sometimes, depending on view | Not like an ordinary updatable view |
| Needs refresh | No | No | When updated results are required |
| Main purpose | Store application data | Query abstraction | Precomputed query results |

### Which should you choose?

```text
NEED TO STORE ORIGINAL DATA?
           |
           v
          TABLE


NEED REUSABLE QUERY ABSTRACTION?
           |
           v
          VIEW


NEED STORED, PRECOMPUTED RESULTS?
           |
           v
     MATERIALIZED VIEW
```

There is no universal winner.

The correct choice depends on data freshness, query cost, write frequency and application requirements.

---

# 🧪 22. Complete Practical Lab — DHritii University Reporting Layer

Now we'll build a small reporting architecture.

Our goal is to create reusable views and materialized reports for a university management application.

## 22.1 Create the database schema

```sql
CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    course_name TEXT NOT NULL UNIQUE
);

CREATE TABLE enrollments (
    enrollment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_id INTEGER NOT NULL REFERENCES courses(course_id),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    UNIQUE (student_id, course_id)
);

CREATE TABLE results (
    result_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER NOT NULL REFERENCES students(student_id),
    course_id INTEGER NOT NULL REFERENCES courses(course_id),
    marks NUMERIC(5,2) CHECK (marks BETWEEN 0 AND 100),
    UNIQUE (student_id, course_id)
);
```

## 22.2 Insert sample data

```sql
INSERT INTO departments (department_name)
VALUES
    ('CSE'),
    ('IT'),
    ('ECE');

INSERT INTO students (student_name, department_id)
VALUES
    ('Aman', 1),
    ('Riya', 1),
    ('Rahul', 2),
    ('Neha', 2),
    ('Priya', 3);

INSERT INTO courses (course_name)
VALUES
    ('Database Systems'),
    ('Operating Systems'),
    ('Computer Networks');

INSERT INTO enrollments (student_id, course_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 1),
    (3, 2),
    (4, 3),
    (5, 1);

INSERT INTO results (student_id, course_id, marks)
VALUES
    (1, 1, 89),
    (1, 2, 92),
    (2, 1, 95),
    (3, 2, 78),
    (4, 3, 85),
    (5, 1, 91);
```

These IDs assume a fresh database and the shown insertion order.

For reusable scripts, retrieve generated IDs using `RETURNING` or query the relevant unique keys.

## 🔬 Lab 1 — Create a student information view

```sql
CREATE VIEW student_information AS
SELECT
    s.student_id,
    s.student_name,
    d.department_name
FROM students AS s
JOIN departments AS d
    ON d.department_id = s.department_id;
```

Query it:

```sql
SELECT *
FROM student_information;
```

## 🔬 Lab 2 — Create a student course summary view

```sql
CREATE VIEW student_course_summary AS
SELECT
    s.student_id,
    s.student_name,
    COUNT(e.course_id) AS total_courses
FROM students AS s
LEFT JOIN enrollments AS e
    ON e.student_id = s.student_id
GROUP BY
    s.student_id,
    s.student_name;
```

Query:

```sql
SELECT *
FROM student_course_summary;
```

Notice that LEFT JOIN retains students who have no enrollments.

`COUNT(e.course_id)` counts matching course rows, rather than counting the preserved student row.

## 🔬 Lab 3 — Create a department performance view

```sql
CREATE VIEW department_performance AS
SELECT
    d.department_id,
    d.department_name,
    COUNT(DISTINCT s.student_id) AS total_students,
    ROUND(AVG(r.marks), 2) AS average_marks,
    MAX(r.marks) AS highest_marks,
    MIN(r.marks) AS lowest_marks
FROM departments AS d
LEFT JOIN students AS s
    ON s.department_id = d.department_id
LEFT JOIN results AS r
    ON r.student_id = s.student_id
GROUP BY
    d.department_id,
    d.department_name;
```

Query:

```sql
SELECT *
FROM department_performance
ORDER BY average_marks DESC NULLS LAST;
```

A department without results has a NULL average.

## 🔬 Lab 4 — Create a materialized view

```sql
CREATE MATERIALIZED VIEW department_performance_cache AS
SELECT
    d.department_id,
    d.department_name,
    COUNT(DISTINCT s.student_id) AS total_students,
    ROUND(AVG(r.marks), 2) AS average_marks
FROM departments AS d
LEFT JOIN students AS s
    ON s.department_id = d.department_id
LEFT JOIN results AS r
    ON r.student_id = s.student_id
GROUP BY
    d.department_id,
    d.department_name;
```

Query:

```sql
SELECT *
FROM department_performance_cache;
```

## 🔬 Lab 5 — Create an index

```sql
CREATE UNIQUE INDEX department_performance_cache_uidx
ON department_performance_cache(department_id);
```

This also satisfies the relevant unique-index requirement for concurrent refresh, assuming the materialized view is populated.

## 🔬 Lab 6 — Refresh the report

```sql
REFRESH MATERIALIZED VIEW department_performance_cache;
```

For concurrent refresh:

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY department_performance_cache;
```

## 🔬 Lab 7 — Compare normal and materialized views

First:

```sql
SELECT *
FROM department_performance;
```

Then:

```sql
SELECT *
FROM department_performance_cache;
```

Insert a new student and result.

Now query both again.

The normal view can reflect the newly committed data.

The materialized view continues to show its previous stored result until refreshed.

This is the most important practical experiment in the module.

---

# ⚙️ 23. Performance Engineering

Views and materialized views solve different performance and architecture problems.

## 23.1 Normal views

A normal view can improve:

- Query reuse.
- Readability.
- Application abstraction.
- Consistent query definitions.
- Access-control design.

But it does not automatically make an expensive underlying query faster.

PostgreSQL may optimise the view together with the outer query.

## 23.2 Materialized views

Materialized views can improve repeated read workloads by storing precomputed results.

However, they introduce:

- Storage overhead.
- Refresh cost.
- Data freshness delay.
- Index maintenance.
- Additional operational complexity.

## 23.3 Use EXPLAIN

For a normal view:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM department_performance
WHERE department_id = 1;
```

For a materialized view:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM department_performance_cache
WHERE department_id = 1;
```

Compare:

- Execution time.
- Rows scanned.
- Buffer hits.
- Buffer reads.
- Sort operations.
- Index usage.
- Actual versus estimated rows.

Do not conclude that a materialized view is faster from one tiny dataset.

Test realistic data volumes and representative workloads.

---

# 🧯 24. Troubleshooting Guide

| Problem | Possible cause | Solution |
|---|---|---|
| View does not show newly inserted data | Transaction visibility or incorrect source query | Check transaction and underlying data |
| Materialized view shows old data | It hasn't been refreshed | Run REFRESH MATERIALIZED VIEW |
| Cannot update a view | View isn't automatically updatable | Modify base table or use an appropriate INSTEAD OF trigger |
| Inserted row disappears from filtered view | It doesn't satisfy the view condition | Use CHECK OPTION where applicable |
| CREATE OR REPLACE VIEW fails | Incompatible output columns | Preserve existing column interface or migrate carefully |
| Concurrent refresh fails | Missing qualifying UNIQUE index | Create a suitable index |
| Cannot refresh concurrently | Materialized view isn't populated or WITH NO DATA is requested | Populate it and use a valid refresh command |
| DROP VIEW fails | Dependent objects exist | Inspect dependencies |
| CASCADE removes unexpected objects | Dependency chain was not reviewed | Inspect dependencies before destructive changes |
| View query is slow | Underlying query is expensive | Analyse the base query and execution plan |

---

# 🎓 25. AKTU Examination Preparation

## Important theory questions

### Q1. Define a view.

A view is a named database object defined by a SELECT query that provides a virtual representation of data from one or more underlying relations.

### Q2. What is a materialized view?

A materialized view stores the result of its defining query and can be refreshed to update its stored data.

### Q3. Differentiate views and materialized views.

| View | Materialized View |
|---|---|
| Stores query definition | Stores query definition and result rows |
| No separate stored result | Separate stored result |
| Reflects current visible source data when queried | May contain stale data |
| No refresh operation | Requires refresh for updated results |

### Q4. What is CHECK OPTION?

CHECK OPTION ensures that modifications performed through an applicable automatically updatable view satisfy the view's defining condition.

### Q5. Explain REFRESH MATERIALIZED VIEW.

It reruns the defining query and replaces the stored contents of the materialized view.

### Q6. What is the purpose of a UNIQUE index on a materialized view?

A suitable UNIQUE index is required for PostgreSQL's `REFRESH MATERIALIZED VIEW CONCURRENTLY` operation.

### Q7. Can a normal view be indexed directly?

A normal view does not store its result rows as an independent relation, so it cannot be indexed like a table.

---

# 🧠 26. GATE-Style Conceptual Questions

**Q1.** Does a normal PostgreSQL view normally store a separate copy of its result?

**Answer:** No.

**Q2.** Does a materialized view automatically update after a base-table INSERT?

**Answer:** No.

**Q3.** Which command refreshes a materialized view?

**Answer:** `REFRESH MATERIALIZED VIEW`.

**Q4.** Which view option checks modifications against the view condition?

**Answer:** `WITH CHECK OPTION`.

**Q5.** Can PostgreSQL automatically update every view?

**Answer:** No, automatic updatability depends on the view definition and PostgreSQL's rules.

**Q6.** What does `REFRESH MATERIALIZED VIEW CONCURRENTLY` allow?

**Answer:** It allows concurrent SELECT queries to continue accessing the materialized view during refresh.

**Q7.** Does a materialized view support indexes?

**Answer:** Yes.

---

# 🧠 27. Knowledge Check — Test Your Understanding

Try these without looking at the explanations. 😈

### Question 1

Which PostgreSQL object stores a query definition without separately storing its result rows?

A. Table  
B. Normal View  
C. Materialized View  
D. Index

### Question 2

Which command updates a materialized view's stored result?

A. UPDATE VIEW  
B. ALTER VIEW  
C. REFRESH MATERIALIZED VIEW  
D. REBUILD VIEW

### Question 3

Which option can prevent rows that violate a view's condition from being inserted or updated through that view?

A. CASCADE  
B. CHECK OPTION  
C. DISTINCT  
D. MATERIALIZED

### Question 4

Can every view be automatically updated?

A. Yes  
B. No

### Question 5

Which object supports direct indexing of its stored result rows?

A. Normal View  
B. Materialized View  
C. Both as independent result relations  
D. Neither

### Question 6

What is a major disadvantage of materialized views?

A. They cannot store results  
B. They cannot be queried  
C. They may contain stale data  
D. They cannot have indexes

**Answer key:** 1-B, 2-C, 3-B, 4-B, 5-B, 6-C.

---

# 🧪 28. Independent Engineering Challenges

Now let's test your implementation skills. 💪

## Beginner Challenges

1. Create a view containing only student names and departments.
2. Create a view containing students with marks greater than 80.
3. Query a view using WHERE and ORDER BY.
4. Rename an existing view.
5. Replace a view definition.

## Intermediate Challenges

6. Create a view joining students and departments.
7. Create a view showing each student's course count.
8. Create an automatically updatable view.
9. Apply CHECK OPTION to a filtered view.
10. Create a materialized view containing department statistics.

## Advanced Challenges

11. Create a materialized view with multiple JOINs and aggregations.
12. Create indexes on a materialized view.
13. Perform a normal refresh.
14. Perform a concurrent refresh.
15. Inspect dependencies between views.
16. Compare the query plans of a normal view and materialized view.

## Professional Challenge — DHritii Reporting Infrastructure

Build a reusable database reporting layer containing:

- Student information view.
- Department performance view.
- Course enrollment summary view.
- Student examination report.
- Department performance materialized view.
- Monthly academic analytics materialized view.
- Proper indexes.
- Refresh procedure documentation.
- Database role permissions.
- Dependency documentation.

For each object, document:

1. Business requirement.
2. SQL definition.
3. Source tables.
4. Output columns.
5. Security requirements.
6. Freshness requirements.
7. Query performance.
8. Maintenance strategy.

---

# 🏆 29. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| View fundamentals | Explain normal views |
| CREATE VIEW | Create reusable queries |
| Multi-table views | Combine related tables |
| View replacement | Use CREATE OR REPLACE VIEW |
| View management | Rename and drop views |
| Updatable views | Identify automatically updatable definitions |
| CHECK OPTION | Enforce view conditions |
| Security | Configure appropriate role access |
| Dependencies | Inspect dependent objects |
| Materialized views | Store precomputed query results |
| Refresh | Refresh stored results |
| Concurrent refresh | Satisfy UNIQUE index requirements |
| Materialized indexes | Improve suitable read workloads |
| Performance | Compare execution plans |
| Practical implementation | Build the DHritii reporting layer |

### Mastery levels

- **Level 1 — Understand:** Explain views and materialized views.
- **Level 2 — Implement:** Create, query, manage and refresh them.
- **Level 3 — Engineer:** Debug, secure and optimise reporting objects.
- **Level 4 — Professional readiness:** Design a reusable database reporting architecture.

---

# 🔗 30. Knowledge Bridge — Module 15

Congratulations! 🎉

You can now create reusable query interfaces and store precomputed analytical results.

But a database can do much more than retrieve and present information.

Imagine your university application needs to execute the same business logic repeatedly:

- Calculate student grades.
- Validate course registration.
- Automatically update audit information.
- Generate reusable calculations.
- Enforce database-side workflows.

Would you write every operation independently in every application endpoint?

That creates duplicated logic and maintenance problems.

PostgreSQL provides programmable database objects to solve these requirements.

## Next Module 15 — User-Defined Functions, Procedures and Triggers

We'll explore:

- What database functions are.
- CREATE FUNCTION.
- PostgreSQL function syntax.
- SQL-language functions.
- PL/pgSQL fundamentals.
- Parameters and return types.
- Variables and control flow.
- IF, CASE and LOOP.
- Procedures and CALL.
- Transactions in procedures.
- Triggers and trigger events.
- BEFORE and AFTER triggers.
- Row-level and statement-level triggers.
- NEW and OLD records.
- Audit logging.
- Practical university automation system.
- Security and performance considerations.

---

# ❤️ Final Engineering Reminder

A database is not just a place where information sleeps. 😴

It can expose clean interfaces, simplify complicated queries, support controlled access and prepare expensive analytical results for repeated use.

Remember:

**VIEW = Reusable query interface.**

**MATERIALIZED VIEW = Stored query result.**

**REFRESH = Update the stored result.**

Keep experimenting, keep debugging, and keep building. 🚀

One day, the complicated database architecture that looks scary today will become something you can design yourself. 😎
