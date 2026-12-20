# PostgreSQL L1 — Module 19: Views, Materialized Views, Rules and Database Object Dependencies 🧠

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** Module 18 — System Catalogues, Information Schema and Database Metadata Engineering  
> **Next Module:** Module 20 — PostgreSQL Schema Evolution, DDL, ALTER TABLE and Database Migration Engineering

---

# 🎯 1. Learning Mission — Build Reusable Database Interfaces

Imagine you are developing a university management system. 🏫

Your database contains these tables:

```text
university
│
├── students
│   ├── student_id
│   ├── name
│   └── email
│
├── courses
│   ├── course_id
│   └── course_name
│
├── enrollments
│   ├── enrollment_id
│   ├── student_id
│   └── course_id
│
└── examination_results
    ├── result_id
    ├── student_id
    └── marks
```

Now your application needs to display:

- Student names.
- Their enrolled courses.
- Their examination marks.
- Their average marks.
- Their academic performance.

To obtain this information, you might write a query involving multiple JOIN operations, aggregation and filtering.

But imagine writing that query every time a different application component needs the same information. 😭

You need a reusable database interface.

That is where a **VIEW** becomes useful.

And when calculating a particular report repeatedly becomes expensive, a **MATERIALIZED VIEW** may be useful.

## 1.1 What You Will Learn

By the end of this module, you should understand:

1. What database views are.
2. Why views exist.
3. How PostgreSQL processes views.
4. Simple and complex views.
5. Updatable and non-updatable views.
6. `CREATE VIEW` and `CREATE OR REPLACE VIEW`.
7. View security and privileges.
8. `WITH CHECK OPTION`.
9. Materialized views.
10. Refreshing materialized views.
11. Concurrent refresh.
12. Indexes on materialized views.
13. PostgreSQL rules.
14. Database object dependencies.
15. `pg_depend`.
16. `DROP`, `RESTRICT` and `CASCADE`.
17. Real-world reporting architecture.
18. Building a reusable university reporting layer.

---

# 🌉 2. Knowledge Bridge — Connecting Previous Modules

Before building anything, connect the concepts we already know. 🔗

| Previous module | What we learned | Connection to this module |
|---|---|---|
| Module 05 | SQL execution pipeline | Views participate in query processing |
| Module 06 | Relational algebra | Views represent reusable relational queries |
| Module 09 | Constraints | Views can interact with underlying table constraints |
| Module 13 | Transactions and isolation | View queries execute within transaction visibility rules |
| Module 14 | Locking | View operations can acquire locks on underlying relations |
| Module 16 | VACUUM and ANALYZE | Materialized view maintenance has storage and statistics implications |
| Module 17 | Physical storage | Materialized views store actual relation data |
| Module 18 | System catalogues | PostgreSQL records view definitions and object dependencies |

### Important Connection

A normal view is not simply another copy of a table.

A materialized view is much closer to a stored result table.

Keep this difference in your mind throughout the module. 🧠

---

# 🪟 3. What Is a Database View?

A database view is a named database object defined by a query.

Think of it as a **saved window into your database**. 🪟

A view presents selected information from one or more underlying relations.

For example, suppose your database contains a students table:

```sql
CREATE TABLE university.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT,
    age INTEGER
);
```

You want an interface that displays only student names and email addresses.

You could repeatedly execute:

```sql
SELECT
    student_id,
    name,
    email
FROM university.students;
```

Instead, create a view:

```sql
CREATE VIEW university.student_directory AS
SELECT
    student_id,
    name,
    email
FROM university.students;
```

Now query it:

```sql
SELECT *
FROM university.student_directory;
```

It behaves like a relation from the perspective of many SQL queries.

But internally, an ordinary view stores its defining query rather than maintaining a separate copy of the result rows.

## 3.1 Visualise a Normal View

Imagine this:

```text
          UNDERLYING TABLE
        university.students
                 |
                 |
                 v
          SAVED SQL QUERY
                 |
                 v
        university.student_directory
                 |
                 v
          APPLICATION QUERY
                 |
                 v
            QUERY RESULT
```

The view is a reusable query interface.

It is not normally an independent physical copy of the source table's rows.

## 3.2 Why Do Views Exist?

Views solve several practical problems.

| Problem | How a view helps |
|---|---|
| Repeated SQL queries | Reuse a named query |
| Complex joins | Hide query complexity behind an interface |
| Data exposure | Expose selected columns instead of an entire table |
| Application abstraction | Separate application queries from underlying table structure |
| Reporting | Provide a consistent reporting interface |
| Maintenance | Centralise frequently reused query definitions |

### A Simple Analogy

Imagine a restaurant kitchen. 🍽️

The kitchen contains hundreds of ingredients, but customers do not need to inspect the entire kitchen.

They see a menu containing selected dishes.

A database view works similarly.

The underlying tables contain the complete data, while the view exposes a selected representation.

---

# 🛠️ 4. Creating Your First View

Let's build a small university database interface.

## 4.1 Create the Schema

```sql
CREATE SCHEMA view_lab;
```

## 4.2 Create a Students Table

```sql
CREATE TABLE view_lab.students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    age INTEGER
);
```

## 4.3 Insert Sample Data

```sql
INSERT INTO view_lab.students
    (student_id, name, email, age)
VALUES
    (101, 'Aman', 'aman@example.com', 20),
    (102, 'Riya', 'riya@example.com', 21),
    (103, 'Arjun', 'arjun@example.com', 19);
```

## 4.4 Create a View

```sql
CREATE VIEW view_lab.student_directory AS
SELECT
    student_id,
    name,
    email
FROM view_lab.students;
```

## 4.5 Query the View

```sql
SELECT *
FROM view_lab.student_directory;
```

Expected logical result:

| student_id | name | email |
|---:|---|---|
| 101 | Aman | aman@example.com |
| 102 | Riya | riya@example.com |
| 103 | Arjun | arjun@example.com |

The view presents the selected columns.

## 4.6 Does the View Store These Rows Separately?

For an ordinary PostgreSQL view, no.

The view stores a query definition.

When you query it, PostgreSQL processes that definition as part of the larger query.

This is why an ordinary view is often described as a **virtual table**.

Remember, however, that a view can involve expensive underlying operations.

Saving the query definition does not automatically make its execution faster.

---

# 🔬 5. How PostgreSQL Processes a View Internally

Now let's move beyond beginner SQL and understand the engineering behind a view. 🧠

Remember Module 05?

We studied the SQL execution pipeline:

```text
SQL
 |
 v
PARSING
 |
 v
SEMANTIC ANALYSIS
 |
 v
QUERY REWRITING
 |
 v
PLANNING
 |
 v
EXECUTION
```

Views connect directly to this pipeline.

## 5.1 What Happens When You Query a View?

Suppose we execute:

```sql
SELECT *
FROM view_lab.student_directory;
```

PostgreSQL does not normally retrieve a separately stored result table.

Instead, it expands the view definition into the query-processing process.

Conceptually:

```sql
SELECT *
FROM (
    SELECT
        student_id,
        name,
        email
    FROM view_lab.students
) AS student_directory;
```

This is a conceptual representation of view expansion, not necessarily the exact internal query tree.

PostgreSQL has a query-rewrite system that processes view definitions.

The planner then works with the resulting query structure.

## 5.2 Why Is This Important?

Suppose your view contains:

```sql
CREATE VIEW view_lab.adult_students AS
SELECT *
FROM view_lab.students
WHERE age >= 18;
```

You execute:

```sql
SELECT name
FROM view_lab.adult_students
WHERE student_id = 101;
```

PostgreSQL can reason about both the view's condition and your outer query.

Conceptually, the combined query becomes:

```sql
SELECT name
FROM view_lab.students
WHERE age >= 18
AND student_id = 101;
```

The planner can optimise the combined query.

This is one reason normal views do not automatically make queries faster or slower.

Performance depends on the underlying query, data, indexes, statistics and chosen execution plan.

## 5.3 Query Optimisation Still Matters

Inspect the execution plan:

```sql
EXPLAIN
SELECT *
FROM view_lab.student_directory
WHERE student_id = 101;
```

For actual execution measurements:

```sql
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM view_lab.student_directory
WHERE student_id = 101;
```

Remember:

- `EXPLAIN` does not execute the query.
- `EXPLAIN ANALYZE` executes it.
- Planner costs are not milliseconds.
- The presence of a view does not guarantee an index scan.

We learned these details in Module 05. 🔗

---

# 🧩 6. Types of Views — Simple and Complex Views

Views can represent different levels of query complexity.

A useful conceptual classification is:

- Simple views.
- Complex views.

These are descriptive categories rather than separate PostgreSQL storage types.

## 6.1 Simple View

A simple view may select columns from one table without joins or aggregation.

Example:

```sql
CREATE VIEW view_lab.student_basic_info AS
SELECT
    student_id,
    name,
    age
FROM view_lab.students;
```

This view exposes a straightforward representation of the underlying table.

## 6.2 Complex View

A complex view may contain:

- Multiple table joins.
- Aggregation.
- Grouping.
- Subqueries.
- Expressions.
- Set operations.

Example:

```sql
CREATE TABLE view_lab.courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT NOT NULL
);
```

```sql
CREATE TABLE view_lab.enrollments (
    enrollment_id BIGINT PRIMARY KEY,
    student_id BIGINT REFERENCES view_lab.students(student_id),
    course_id INTEGER REFERENCES view_lab.courses(course_id)
);
```

Insert data:

```sql
INSERT INTO view_lab.courses
    (course_id, course_name)
VALUES
    (1, 'Database Systems'),
    (2, 'Operating Systems');
```

```sql
INSERT INTO view_lab.enrollments
    (enrollment_id, student_id, course_id)
VALUES
    (1001, 101, 1),
    (1002, 101, 2),
    (1003, 102, 1);
```

Now create a complex view:

```sql
CREATE VIEW view_lab.student_course_report AS
SELECT
    s.student_id,
    s.name,
    c.course_name
FROM view_lab.students AS s
JOIN view_lab.enrollments AS e
    ON e.student_id = s.student_id
JOIN view_lab.courses AS c
    ON c.course_id = e.course_id;
```

Query it:

```sql
SELECT *
FROM view_lab.student_course_report;
```

Expected logical result:

| student_id | name | course_name |
|---:|---|---|
| 101 | Aman | Database Systems |
| 101 | Aman | Operating Systems |
| 102 | Riya | Database Systems |

One student appears multiple times because each enrollment creates a matching row.

This is an important reminder about join cardinality and SQL's duplicate-preserving behaviour.

---

# ✏️ 7. Can We Modify Data Through a View?

This is an important question.

Suppose you have:

```sql
CREATE VIEW view_lab.student_basic_info AS
SELECT
    student_id,
    name,
    age
FROM view_lab.students;
```

Can you execute:

```sql
UPDATE view_lab.student_basic_info
SET age = 22
WHERE student_id = 101;
```

Yes, PostgreSQL supports automatically updatable views under specific conditions.

The update is applied to the underlying table.

## 7.1 What Is an Updatable View?

An updatable view allows certain data-modification operations through the view.

For automatically updatable PostgreSQL views, the defining query must satisfy specific requirements.

Broadly, the view must be a simple view based on a single underlying relation without disqualifying query features.

Features that generally prevent automatic updating include:

- Aggregate functions.
- `GROUP BY`.
- `HAVING`.
- `DISTINCT`.
- Set operations.
- Certain window functions.
- Certain grouping constructs.
- Other query structures that make the target row ambiguous.

The precise PostgreSQL rules should be checked for the particular view definition.

## 7.2 Why Can a Simple View Be Updated?

Consider:

```sql
CREATE VIEW view_lab.student_names AS
SELECT
    student_id,
    name
FROM view_lab.students;
```

When you update:

```sql
UPDATE view_lab.student_names
SET name = 'Aman Singh'
WHERE student_id = 101;
```

PostgreSQL can identify the corresponding row in `students`.

The operation can therefore be mapped to the underlying relation.

## 7.3 Why Is a Complex View Usually Not Automatically Updatable?

Consider:

```sql
CREATE VIEW view_lab.course_enrollment_count AS
SELECT
    course_id,
    COUNT(*) AS enrollment_count
FROM view_lab.enrollments
GROUP BY course_id;
```

Suppose the view returns:

| course_id | enrollment_count |
|---:|---:|
| 1 | 2 |
| 2 | 1 |

Now imagine you execute:

```sql
UPDATE view_lab.course_enrollment_count
SET enrollment_count = 100
WHERE course_id = 1;
```

Which original enrollment rows should PostgreSQL modify?

Should it insert 98 new rows?

Change existing rows?

Delete some rows?

The result is an aggregate, not a direct representation of one underlying row.

There is no obvious automatic mapping.

That is why aggregate views are not automatically updatable.

---

# 🧰 8. INSTEAD OF Triggers — Custom View Modification

What if you want a complex view to support modifications?

PostgreSQL provides `INSTEAD OF` triggers for views.

These triggers allow you to define what should happen when an INSERT, UPDATE or DELETE is attempted through the view.

Let's understand the concept.

Imagine a view combines student and course information.

An application sends an INSERT into that view.

Instead of PostgreSQL directly modifying an underlying table, the trigger function can decide which base tables should receive the changes.

Conceptually:

```text
APPLICATION
    |
    v
INSERT INTO VIEW
    |
    v
INSTEAD OF TRIGGER
    |
    +------------------+
    |                  |
    v                  v
STUDENTS TABLE    ENROLLMENTS TABLE
```

A trigger function controls the operation.

Example structure:

```sql
CREATE FUNCTION view_lab.handle_student_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO view_lab.students (
        student_id,
        name,
        email,
        age
    )
    VALUES (
        NEW.student_id,
        NEW.name,
        NEW.email,
        NEW.age
    );

    RETURN NEW;
END;
$$;
```

Attach it to a suitable view:

```sql
CREATE VIEW view_lab.student_insert_interface AS
SELECT
    student_id,
    name,
    email,
    age
FROM view_lab.students;
```

```sql
CREATE TRIGGER student_insert_trigger
INSTEAD OF INSERT
ON view_lab.student_insert_interface
FOR EACH ROW
EXECUTE FUNCTION view_lab.handle_student_insert();
```

Now an INSERT through the view can be handled by the trigger.

### Important Engineering Note

This example demonstrates the mechanism.

A production implementation must also consider:

- Duplicate identifiers.
- Constraint violations.
- Permission handling.
- Transaction behaviour.
- Appropriate error messages.
- Correct trigger return values.
- INSERT, UPDATE and DELETE semantics.

Do not create triggers simply because a view is complex.

Use them only when a deliberate application requirement justifies the extra behaviour.

---

# 🔐 9. View Security — Controlling What Users Can See

Views are also useful for security.

Imagine a university database stores:

```text
students
│
├── student_id
├── name
├── email
├── phone
├── address
└── emergency_contact
```

A faculty member may need:

- Student ID.
- Name.
- Email.

But should not automatically receive access to every personal field.

We can expose a restricted view:

```sql
CREATE VIEW view_lab.faculty_student_directory AS
SELECT
    student_id,
    name,
    email
FROM view_lab.students;
```

Now a role can be granted access to the view:

```sql
GRANT SELECT
ON view_lab.faculty_student_directory
TO faculty_role;
```

The faculty role also needs the appropriate underlying privileges for the view's security behaviour, which depends on the view's owner and security configuration.

## 9.1 What Is the Default View Security Behaviour?

PostgreSQL views normally check underlying relation permissions using the view owner's privileges, while access to the view itself is checked for the querying user.

This allows a view owner to expose a controlled interface without granting direct access to all underlying tables.

However, security requires careful design.

Do not assume that selecting fewer columns automatically makes every view secure.

Consider:

- View ownership.
- Underlying object privileges.
- Row-level security policies.
- Security-barrier behaviour.
- Functions used in view expressions.
- Information leakage through predicates and errors.

## 9.2 Security Invoker Views

PostgreSQL supports:

```sql
CREATE VIEW view_lab.invoker_student_directory
WITH (security_invoker = true)
AS
SELECT
    student_id,
    name,
    email
FROM view_lab.students;
```

A security-invoker view uses the querying user's permissions for underlying relations.

This changes the permission model.

It is useful when the intended behaviour is that each querying role must have its own underlying table permissions.

The `security_invoker` option is PostgreSQL-specific.

## 9.3 Security Barrier Views

PostgreSQL also supports security-barrier views.

Example:

```sql
CREATE VIEW view_lab.public_student_directory
WITH (security_barrier = true)
AS
SELECT
    student_id,
    name
FROM view_lab.students
WHERE age >= 18;
```

A security-barrier view constrains certain planner transformations involving potentially unsafe user-supplied expressions.

This can help protect against information leakage when views enforce security policies.

It does not replace proper privileges, safe functions or row-level security.

---

# 🧱 10. WITH CHECK OPTION — Enforcing View Conditions

Let's say we create this view:

```sql
CREATE VIEW view_lab.adult_students AS
SELECT
    student_id,
    name,
    age
FROM view_lab.students
WHERE age >= 18;
```

The view displays students whose age is at least 18.

But what happens if someone updates a row through the view and changes the age to 15?

For an automatically updatable view, the change could make the row disappear from the view.

That can be surprising.

## 10.1 Introduce WITH CHECK OPTION

```sql
CREATE OR REPLACE VIEW view_lab.adult_students AS
SELECT
    student_id,
    name,
    age
FROM view_lab.students
WHERE age >= 18
WITH CHECK OPTION;
```

Now PostgreSQL checks that modifications made through the view continue to satisfy the view's condition.

For example:

```sql
UPDATE view_lab.adult_students
SET age = 15
WHERE student_id = 101;
```

This modification is rejected because the resulting row does not satisfy the view condition.

## 10.2 Two Types of Check Option

PostgreSQL supports:

- `LOCAL CHECK OPTION`
- `CASCADED CHECK OPTION`

### LOCAL CHECK OPTION

Checks the condition of the current view.

### CASCADED CHECK OPTION

Checks the current view and applicable underlying views in the view hierarchy.

If a view is based on another view, cascaded checking can be important.

### Visualise It

```text
BASE TABLE
    |
    v
VIEW A: age >= 18
    |
    v
VIEW B: age <= 25
    |
    v
APPLICATION
```

A cascaded check considers applicable conditions through the view hierarchy.

Remember that CHECK OPTION applies to automatically updatable views and does not turn arbitrary complex views into updatable views.

---

# 🔄 11. CREATE VIEW vs CREATE OR REPLACE VIEW

You will often need to change an existing view.

PostgreSQL supports:

```sql
CREATE VIEW
```

and:

```sql
CREATE OR REPLACE VIEW
```

## 11.1 CREATE VIEW

Creates a new view.

```sql
CREATE VIEW view_lab.young_students AS
SELECT
    student_id,
    name
FROM view_lab.students
WHERE age < 21;
```

If the view already exists, PostgreSQL reports an error.

## 11.2 CREATE OR REPLACE VIEW

Replaces the definition of an existing view.

```sql
CREATE OR REPLACE VIEW view_lab.young_students AS
SELECT
    student_id,
    name,
    age
FROM view_lab.students
WHERE age < 22;
```

This is useful when updating a view definition.

However, PostgreSQL imposes compatibility restrictions.

In particular, existing output columns must retain compatible names, order and types; additional columns can be appended.

If you need to fundamentally change a view's output structure, a controlled migration may be necessary.

## 11.3 DROP VIEW

```sql
DROP VIEW view_lab.young_students;
```

To avoid an error if it does not exist:

```sql
DROP VIEW IF EXISTS view_lab.young_students;
```

Be careful with dependent objects.

We will examine dependencies later.

---

# ⚡ 12. What Is a Materialized View?

Now we reach an important distinction.

A normal view stores a query definition.

A materialized view stores the result of a query.

Think of it like this:

### Normal View

```text
QUERY DEFINITION
       |
       v
EXECUTE WHEN QUERIED
       |
       v
CURRENT RESULT FROM UNDERLYING DATA
```

### Materialized View

```text
QUERY DEFINITION
       |
       v
EXECUTE DURING REFRESH
       |
       v
STORE RESULT IN DATABASE
       |
       v
READ STORED RESULT
```

A PostgreSQL materialized view stores its query result as a database relation.

It is useful when:

- A report is expensive to calculate.
- The same aggregate is requested frequently.
- Slightly stale data is acceptable.
- Read performance matters more than immediate freshness.

## 12.1 Create a Materialized View

Let's create a course enrollment report.

```sql
CREATE MATERIALIZED VIEW view_lab.course_enrollment_summary AS
SELECT
    course_id,
    COUNT(*) AS total_enrollments
FROM view_lab.enrollments
GROUP BY course_id;
```

Query it:

```sql
SELECT *
FROM view_lab.course_enrollment_summary;
```

The result is stored.

Unlike an ordinary view, PostgreSQL does not automatically rerun the defining query every time you SELECT from the materialized view.

## 12.2 Add More Data to the Source Table

```sql
INSERT INTO view_lab.enrollments (
    enrollment_id,
    student_id,
    course_id
)
VALUES
    (1004, 103, 1);
```

Now query the materialized view:

```sql
SELECT *
FROM view_lab.course_enrollment_summary;
```

The newly inserted enrollment will not automatically appear in the materialized view.

Why?

Because the stored result has not been refreshed.

---

# 🔄 13. Refreshing a Materialized View

To update the stored result, PostgreSQL provides:

```sql
REFRESH MATERIALIZED VIEW
```

Example:

```sql
REFRESH MATERIALIZED VIEW
view_lab.course_enrollment_summary;
```

Now query again:

```sql
SELECT *
FROM view_lab.course_enrollment_summary;
```

The new result reflects the source data visible to the refresh operation.

## 13.1 Materialized View Lifecycle

```text
SOURCE TABLES
     |
     v
MATERIALIZED VIEW QUERY
     |
     v
INITIAL RESULT STORED
     |
     v
SOURCE DATA CHANGES
     |
     v
MATERIALIZED VIEW BECOMES STALE
     |
     v
REFRESH MATERIALIZED VIEW
     |
     v
NEW RESULT STORED
```

This is the central lifecycle of a materialized view.

## 13.2 Does PostgreSQL Automatically Refresh It?

No.

PostgreSQL does not automatically refresh a materialized view whenever the underlying source tables change.

You must arrange refresh operations yourself.

Common approaches include:

- Scheduled jobs.
- Application-controlled refresh.
- Background workers.
- External job schedulers.
- Data pipeline orchestration.

The refresh strategy should match the application's freshness requirements.

---

# 🚦 14. REFRESH CONCURRENTLY — Refresh Without Blocking Ordinary Readers

A normal refresh has an important operational consequence.

```sql
REFRESH MATERIALIZED VIEW
view_lab.course_enrollment_summary;
```

A normal refresh acquires an `ACCESS EXCLUSIVE` lock on the materialized view.

That lock blocks ordinary SELECT operations against the materialized view while the refresh is running.

For reporting applications, that may be undesirable.

PostgreSQL offers:

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY
```

This allows concurrent SELECT operations to continue while the refresh is performed.

## 14.1 Important Requirement

To use concurrent refresh, the materialized view must already be populated and must have at least one qualifying unique index.

The index must:

- Use ordinary column names rather than expressions.
- Include all rows, meaning it cannot be partial.
- Provide a suitable unique key.

Let's create one:

```sql
CREATE UNIQUE INDEX
course_enrollment_summary_course_id_idx
ON view_lab.course_enrollment_summary(course_id);
```

Now:

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY
view_lab.course_enrollment_summary;
```

## 14.2 Normal vs Concurrent Refresh

| Property | Normal refresh | Concurrent refresh |
|---|---|---|
| Refresh command | `REFRESH MATERIALIZED VIEW` | `REFRESH MATERIALIZED VIEW CONCURRENTLY` |
| Ordinary SELECT during refresh | Blocked by the required lock | Can continue |
| Unique index requirement | No | Yes, suitable qualifying unique index |
| Existing populated view required | No | Yes |
| Operational complexity | Lower | Higher |
| Suitable for | Controlled maintenance windows | Reporting workloads needing reader availability |

Concurrent refresh is not automatically faster.

It has additional work and resource costs.

Choose it based on the workload.

## 14.3 WITH NO DATA

PostgreSQL also supports:

```sql
CREATE MATERIALIZED VIEW view_lab.empty_report AS
SELECT
    course_id,
    COUNT(*) AS total_enrollments
FROM view_lab.enrollments
GROUP BY course_id
WITH NO DATA;
```

This creates the materialized view without initially populating its rows.

Such a materialized view is unpopulated and cannot be queried normally until refreshed.

Populate it:

```sql
REFRESH MATERIALIZED VIEW
view_lab.empty_report;
```

Remember that concurrent refresh cannot be used on an unpopulated materialized view.

---

# ⚖️ 15. Views vs Materialized Views

This is one of the most important comparison topics.

| Feature | Normal view | Materialized view |
|---|---|---|
| Stores query definition | Yes | Yes |
| Stores query result rows | No separate result storage | Yes |
| Reads underlying data when queried | Yes, through its expanded query | Not for ordinary SELECT |
| Automatically reflects source changes | Yes, subject to transaction visibility | No |
| Explicit refresh required | No | Yes |
| Separate storage for result | No | Yes |
| Can have indexes of its own | No ordinary indexes on the view itself | Yes |
| Typical use | Reusable query interface | Precomputed reporting results |
| Data freshness | Based on underlying data visible to query | Based on last successful refresh |

### The Most Important Difference

A normal view provides a reusable query interface.

A materialized view provides a stored query result that must be refreshed.

Do not confuse the two.

---

# 🏢 16. Real-World Example — University Analytics Dashboard

Imagine a university dashboard displaying:

- Total students.
- Total courses.
- Enrollments per course.
- Average marks.
- Highest marks.
- Department-wise performance.

Some reports may involve millions of rows and expensive aggregation.

Running every aggregation repeatedly can consume significant database resources.

A materialized view may help.

## 16.1 Create a Marks Table

```sql
CREATE TABLE view_lab.examination_results (
    result_id BIGINT PRIMARY KEY,
    student_id BIGINT NOT NULL
        REFERENCES view_lab.students(student_id),
    course_id INTEGER NOT NULL
        REFERENCES view_lab.courses(course_id),
    marks NUMERIC(5,2) NOT NULL
        CHECK (marks BETWEEN 0 AND 100)
);
```

Insert sample data:

```sql
INSERT INTO view_lab.examination_results (
    result_id,
    student_id,
    course_id,
    marks
)
VALUES
    (1, 101, 1, 88.50),
    (2, 102, 1, 76.00),
    (3, 103, 1, 91.00),
    (4, 101, 2, 84.00);
```

## 16.2 Create a Materialized Analytics Report

```sql
CREATE MATERIALIZED VIEW
view_lab.course_performance_summary AS
SELECT
    c.course_id,
    c.course_name,
    COUNT(r.result_id) AS total_results,
    AVG(r.marks) AS average_marks,
    MAX(r.marks) AS highest_marks,
    MIN(r.marks) AS lowest_marks
FROM view_lab.courses AS c
LEFT JOIN view_lab.examination_results AS r
    ON r.course_id = c.course_id
GROUP BY
    c.course_id,
    c.course_name;
```

Query it:

```sql
SELECT *
FROM view_lab.course_performance_summary;
```

The dashboard can read this stored summary.

## 16.3 Add an Index

```sql
CREATE UNIQUE INDEX
course_performance_summary_course_id_idx
ON view_lab.course_performance_summary(course_id);
```

Now the materialized view is eligible for concurrent refresh, subject to the other requirements.

## 16.4 Refresh the Report

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY
view_lab.course_performance_summary;
```

This is a basic reporting architecture.

### Engineering Trade-Off

Materialized views improve read efficiency for suitable workloads, but they introduce:

- Refresh cost.
- Additional storage.
- Potentially stale results.
- Index maintenance.
- Scheduling requirements.
- Resource consumption during refresh.

A materialized view is not a free performance upgrade.

---

# 🧠 17. Materialized Views and Incremental Maintenance

Now let's understand a limitation.

Suppose a materialized view contains the average marks for one million students.

One student changes their marks.

Should PostgreSQL automatically recalculate the entire materialized view?

Native PostgreSQL materialized views use refresh operations to rebuild their stored result rather than providing automatic built-in incremental view maintenance for ordinary materialized views.

A full refresh can therefore be expensive.

## 17.1 What Is Incremental View Maintenance?

Incremental view maintenance means updating a stored query result using changes to its source data rather than recomputing the complete result.

Conceptually:

```text
OLD SOURCE DATA
       |
       v
OLD MATERIALIZED RESULT
       |
       v
SMALL SOURCE CHANGE
       |
       v
CALCULATE RESULT DIFFERENCE
       |
       v
UPDATE ONLY AFFECTED RESULT
```

This can be more efficient for certain workloads.

However, implementing correct incremental maintenance can be complex.

It must account for:

- Inserts.
- Updates.
- Deletes.
- Aggregation.
- Joins.
- Duplicate rows.
- Transaction consistency.
- Concurrent changes.

Native PostgreSQL materialized views do not automatically provide this general incremental-maintenance mechanism.

Specialised extensions and external data-processing systems may provide related functionality.

Do not confuse `REFRESH MATERIALIZED VIEW CONCURRENTLY` with incremental refresh.

Concurrent refresh improves reader availability; it does not mean only changed rows are recalculated.

---

# 📜 18. What Are PostgreSQL Rules?

Now we move to another database feature.

PostgreSQL has a query-rewrite system that supports rules.

A rule defines how certain query operations are rewritten.

Rules are associated with database relations and can apply to SELECT, INSERT, UPDATE or DELETE operations.

## 18.1 Understanding the Idea

Imagine a user executes:

```sql
INSERT INTO some_table VALUES (...);
```

A rule can instruct PostgreSQL to rewrite the operation into a different query action.

Conceptually:

```text
USER QUERY
    |
    v
QUERY REWRITE SYSTEM
    |
    v
APPLICABLE RULES
    |
    v
REWRITTEN QUERY
    |
    v
PLANNING AND EXECUTION
```

Rules are part of PostgreSQL's query-rewrite architecture.

Views themselves are implemented using PostgreSQL's rewrite system.

## 18.2 Example of a Rule

Let's create a simple logging table:

```sql
CREATE TABLE view_lab.student_log (
    log_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    message TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Create a table:

```sql
CREATE TABLE view_lab.legacy_students (
    student_id BIGINT PRIMARY KEY,
    name TEXT NOT NULL
);
```

Now define a rule:

```sql
CREATE RULE log_student_insert AS
ON INSERT TO view_lab.legacy_students
DO ALSO
INSERT INTO view_lab.student_log(message)
VALUES ('A student record was inserted');
```

Insert a record:

```sql
INSERT INTO view_lab.legacy_students
    (student_id, name)
VALUES
    (201, 'Neha');
```

The rule adds another query action that inserts a log entry.

Check:

```sql
SELECT *
FROM view_lab.student_log;
```

### Important Warning

This is a teaching demonstration of the rule system, not a recommended production auditing design.

Rules can have surprising semantics because they rewrite queries rather than operating like ordinary row-by-row trigger execution.

For row-level auditing, validation or business logic, triggers are often easier to reason about.

Rules should be used only when their query-rewrite semantics are understood.

---

# ⚖️ 19. Rules vs Triggers vs Views

These concepts are related but serve different purposes.

| Feature | View | Rule | Trigger |
|---|---|---|---|
| Main purpose | Reusable query interface | Rewrite queries | Execute procedural logic in response to events |
| Stores query definition | Yes | Stores rewrite action | Stores trigger definition |
| Automatically stores result rows | No | No | Depends on operations performed |
| Can respond to INSERT/UPDATE/DELETE | Updatable views or triggers | Yes, through rewrite rules | Yes |
| Processing model | Query expansion/rewrite | Query rewrite | Trigger execution |
| Typical use | Abstraction and reporting | Specialised query rewriting | Auditing, validation, controlled side effects |

### Remember

- View = reusable database interface. 🪟
- Rule = query rewriting instruction. 📜
- Trigger = event-driven procedural behaviour. ⚙️

They are not interchangeable.

---

# 🧩 20. Database Object Dependencies

Now we reach a very important engineering problem.

Imagine you create:

```sql
CREATE TABLE view_lab.departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

Then create a view:

```sql
CREATE VIEW view_lab.department_directory AS
SELECT
    department_id,
    department_name
FROM view_lab.departments;
```

The view depends on the table.

Why?

Because the view's query references that table.

If the table disappears, the view may no longer be valid.

This relationship is called an **object dependency**.

## 20.1 Visualise Dependencies

```text
          departments TABLE
                  |
                  |
                  v
        department_directory VIEW
                  |
                  |
                  v
        application reporting
```

The arrow represents a dependency relationship.

The view requires the table definition to remain available.

## 20.2 Real-World Dependency Chains

A database may contain:

```text
BASE TABLES
    |
    v
NORMAL VIEWS
    |
    v
MATERIALIZED VIEWS
    |
    v
REPORTING APPLICATIONS
```

It may also contain:

- Indexes depending on tables.
- Constraints depending on relations.
- Functions depending on types.
- Triggers depending on functions and tables.
- Foreign keys connecting relations.
- Views depending on other views.

A database is therefore not merely a collection of independent objects.

It is a dependency graph.

---

# 🔍 21. pg_depend — Inspecting Object Dependencies

Remember Module 18?

We studied system catalogues.

PostgreSQL uses `pg_depend` to record dependencies between database objects.

This catalogue is important for:

- DROP operations.
- Dependency inspection.
- Schema migration tools.
- Database administration.
- Dependency-aware backup and migration processes.

## 21.1 Explore pg_depend

```sql
SELECT *
FROM pg_depend
LIMIT 20;
```

Important columns include:

| Column | Meaning |
|---|---|
| `classid` | Catalogue containing the dependent object |
| `objid` | Object identifier of the dependent object |
| `objsubid` | Sub-object identifier, such as a column number |
| `refclassid` | Catalogue containing the referenced object |
| `refobjid` | Referenced object identifier |
| `refobjsubid` | Referenced sub-object identifier |
| `deptype` | Dependency type |

## 21.2 What Is deptype?

Dependency types describe the nature of the relationship.

Common types include:

| Code | Meaning |
|---|---|
| `n` | Normal dependency |
| `a` | Automatic dependency |
| `i` | Internal dependency |
| `e` | Extension dependency |
| `P` | Partition primary dependency |
| `S` | Partition secondary dependency |

The exact dependency behaviour depends on the object type and dependency category.

Do not assume every dependency behaves identically during deletion.

## 21.3 Why Does PostgreSQL Track Dependencies?

Suppose you attempt to delete a table that another view depends on.

PostgreSQL needs to know that the view references the table.

Without dependency tracking, database objects could become inconsistent.

Dependency metadata allows PostgreSQL to reject unsafe deletion or remove dependent objects when explicitly instructed.

---

# 🧪 22. Inspecting View Dependencies

Let's create a small dependency chain.

```sql
CREATE TABLE view_lab.department_records (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);
```

```sql
CREATE VIEW view_lab.department_names AS
SELECT
    department_name
FROM view_lab.department_records;
```

Now another view:

```sql
CREATE VIEW view_lab.department_directory AS
SELECT
    department_name
FROM view_lab.department_names;
```

We now have:

```text
department_records
        |
        v
department_names
        |
        v
department_directory
```

## 22.1 Inspect Dependencies

A useful starting point is:

```sql
SELECT
    dependent_class.relname AS dependent_object,
    referenced_class.relname AS referenced_object,
    dependency.deptype
FROM pg_depend AS dependency
JOIN pg_class AS dependent_class
    ON dependent_class.oid = dependency.objid
JOIN pg_class AS referenced_class
    ON referenced_class.oid = dependency.refobjid
WHERE dependency.classid = 'pg_class'::regclass
AND dependency.refclassid = 'pg_class'::regclass;
```

This query demonstrates how dependency identifiers can be resolved.

However, it is not a complete dependency explorer.

Some dependencies involve other catalogue classes, and object identity can require namespace and object-type information.

For a complete database dependency tool, you must handle multiple catalogue classes and object types.

## 22.2 Inspect a View Definition

PostgreSQL provides:

```sql
SELECT
    pg_get_viewdef(
        'view_lab.department_directory'::regclass,
        true
    );
```

This returns a reconstructed view query definition.

It is useful for schema documentation and migration tools.

The result is a decompiled representation, not necessarily the exact original SQL formatting.

---

# 🗑️ 23. DROP, RESTRICT and CASCADE

Now imagine you want to delete a table.

```sql
DROP TABLE view_lab.department_records;
```

But a view depends on it.

PostgreSQL must protect the database from accidental destruction of dependent objects.

This is where `RESTRICT` and `CASCADE` become important.

## 23.1 RESTRICT

```sql
DROP TABLE view_lab.department_records RESTRICT;
```

`RESTRICT` prevents dropping the object if dependent objects require it.

It is the default behaviour for many DROP commands when no alternative is specified.

If a dependent object exists, PostgreSQL rejects the operation.

## 23.2 CASCADE

```sql
DROP TABLE view_lab.department_records CASCADE;
```

`CASCADE` instructs PostgreSQL to remove dependent objects as required.

For example, dependent views may also be dropped.

### Visualise It

```text
              TABLE A
                 |
                 v
               VIEW B
                 |
                 v
               VIEW C
```

If you drop TABLE A with CASCADE, PostgreSQL may also remove dependent objects in the dependency chain.

That is powerful.

And dangerous. 😅

## 23.3 Important Engineering Rule

Never casually execute:

```sql
DROP ... CASCADE;
```

on a production database.

Before using CASCADE:

1. Identify the target object.
2. Investigate its dependencies.
3. Determine which dependent objects will be removed.
4. Review application impact.
5. Prepare a recovery or migration strategy.
6. Use a controlled change process.

CASCADE is not a backup strategy.

---

# 🔐 24. Dependency Types and DROP Behaviour

Not every dependency has identical behaviour.

For example:

- A normal dependency generally requires the referenced object to exist.
- An automatic dependency allows a dependent object to be removed automatically when its owning object is removed.
- An internal dependency represents implementation relationships controlled by PostgreSQL.
- An extension dependency ties an object to an extension's lifecycle.

The dependency system is more sophisticated than simply drawing arrows between tables.

PostgreSQL uses dependency information to determine which objects may be dropped, which objects must be dropped together and which objects cannot be manipulated independently.

For detailed dependency analysis, combine `pg_depend` with:

- `pg_class`.
- `pg_namespace`.
- `pg_proc`.
- `pg_type`.
- `pg_constraint`.
- `pg_rewrite`.
- Other relevant catalogues.

---

# 🛠️ 25. Practical Laboratory — Build a University Reporting Layer

Now we will combine views, materialized views, indexes and dependencies into one practical project. 🚀

We will use the `view_lab` schema created earlier.

## Step 1 — Create a Reusable Student Directory

```sql
CREATE OR REPLACE VIEW view_lab.student_directory AS
SELECT
    student_id,
    name,
    email
FROM view_lab.students;
```

## Step 2 — Create a Student Enrollment View

```sql
CREATE OR REPLACE VIEW view_lab.student_enrollment_report AS
SELECT
    s.student_id,
    s.name,
    c.course_name,
    e.enrollment_date
FROM view_lab.students AS s
JOIN view_lab.enrollments AS e
    ON e.student_id = s.student_id
JOIN view_lab.courses AS c
    ON c.course_id = e.course_id;
```

## Step 3 — Create an Enrollment Summary

```sql
CREATE MATERIALIZED VIEW
view_lab.enrollment_summary AS
SELECT
    c.course_id,
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments
FROM view_lab.courses AS c
LEFT JOIN view_lab.enrollments AS e
    ON e.course_id = c.course_id
GROUP BY
    c.course_id,
    c.course_name;
```

## Step 4 — Add a Unique Index

```sql
CREATE UNIQUE INDEX
enrollment_summary_course_id_idx
ON view_lab.enrollment_summary(course_id);
```

## Step 5 — Insert More Enrollment Data

```sql
INSERT INTO view_lab.enrollments (
    enrollment_id,
    student_id,
    course_id
)
VALUES
    (1005, 103, 2);
```

## Step 6 — Compare the Normal View and Materialized View

Normal view:

```sql
SELECT *
FROM view_lab.student_enrollment_report;
```

Materialized view:

```sql
SELECT *
FROM view_lab.enrollment_summary;
```

The normal view reflects the underlying data visible to the query.

The materialized view continues to show its previously stored result until refreshed.

## Step 7 — Refresh the Materialized View

```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY
view_lab.enrollment_summary;
```

## Step 8 — Inspect View Definitions

```sql
SELECT
    schemaname,
    viewname,
    definition
FROM pg_views
WHERE schemaname = 'view_lab';
```

## Step 9 — Inspect Materialized Views

```sql
SELECT
    schemaname,
    matviewname,
    ispopulated
FROM pg_matviews
WHERE schemaname = 'view_lab';
```

## Step 10 — Inspect Indexes

```sql
SELECT
    schemaname,
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'view_lab'
ORDER BY tablename, indexname;
```

## Step 11 — Inspect Dependencies

Use `pg_depend` and the relevant object catalogues to investigate which database objects depend on the source tables.

Document the dependency chain.

---

# 🏢 26. Industry Engineering — Choosing the Right Architecture

Now imagine a real production system.

A company has:

- An e-commerce application.
- A reporting dashboard.
- An analytics service.
- An administrative panel.
- A scheduled data pipeline.

Each component requires different data access patterns.

Let's examine the engineering choices.

## Scenario A — Reusable Application Interface

The application repeatedly needs customer information.

A normal view can provide a stable, reusable interface.

```text
APPLICATION
    |
    v
CUSTOMER PROFILE VIEW
    |
    v
CUSTOMER TABLE
```

Use a normal view when the application needs current underlying data and query execution is acceptable.

## Scenario B — Expensive Analytics

The reporting dashboard repeatedly calculates daily revenue across millions of transactions.

A materialized view may store precomputed daily summaries.

```text
TRANSACTIONS
     |
     v
AGGREGATION QUERY
     |
     v
MATERIALIZED REVENUE SUMMARY
     |
     v
REPORTING DASHBOARD
```

Use a materialized view when its refresh cost and data freshness characteristics are acceptable.

## Scenario C — Sensitive Information

The application needs customer names but not passwords or private payment details.

A carefully designed view can expose only the required columns.

However, security must also account for ownership, privileges and row-level security.

## Scenario D — Schema Migration

A developer wants to remove a column.

Before changing the schema, the migration tool must investigate dependent views and other objects.

The dependency system helps identify potential breakage.

---

# ⚠️ 27. Common Mistakes and Misconceptions

| Mistake | Correct understanding |
|---|---|
| A normal view stores result rows | It stores a query definition |
| A view automatically improves performance | It provides abstraction, not guaranteed acceleration |
| A materialized view updates automatically | It requires refresh |
| Concurrent refresh means incremental refresh | It improves reader availability, not incremental calculation |
| Every view is updatable | Complex views may not be automatically updatable |
| WITH CHECK OPTION creates an updatable view | It checks qualifying modifications on an automatically updatable view |
| A materialized view cannot have indexes | It can have indexes |
| Every rule behaves like a trigger | Rules rewrite queries |
| CASCADE is harmless | It can remove dependent database objects |
| All dependencies are table-to-view relationships | Dependencies exist between many object types |
| Materialized views are always better for reports | Refresh cost and data freshness must be considered |
| A security view is automatically safe | Ownership, privileges, policies and function behaviour matter |

---

# 🎓 28. AKTU Semester Examination Preparation

These concepts connect with DBMS topics such as views, data independence, SQL, query processing and database security. 📚

## Important Definitions

**1. View**

A named database object defined by a query that presents selected information from underlying relations.

**2. Virtual Table**

A common conceptual description of an ordinary view because it presents query results without storing a separate copy of the result rows.

**3. Materialized View**

A database object that stores the result of a defining query.

**4. View Updatability**

The ability to perform supported INSERT, UPDATE or DELETE operations through a view.

**5. WITH CHECK OPTION**

An option that checks whether modifications made through an automatically updatable view continue to satisfy the view condition.

**6. Query Rewrite Rule**

A PostgreSQL mechanism that rewrites queries according to defined rules.

**7. Object Dependency**

A relationship in which one database object relies on another database object.

**8. pg_depend**

A PostgreSQL system catalogue that records object dependency information.

**9. CASCADE**

A DROP behaviour that removes dependent objects as required.

**10. RESTRICT**

A DROP behaviour that prevents removal when dependent objects require the target object.

## Important Questions

1. Define a view and explain its advantages.
2. Explain the creation and deletion of views.
3. Differentiate simple and complex views.
4. Explain updatable and non-updatable views.
5. Explain `WITH CHECK OPTION`.
6. What is a materialized view?
7. Differentiate normal and materialized views.
8. Explain refreshing a materialized view.
9. Differentiate normal refresh and concurrent refresh.
10. Explain PostgreSQL rules.
11. Differentiate rules and triggers.
12. What are database object dependencies?
13. Explain `pg_depend`.
14. Differentiate `DROP RESTRICT` and `DROP CASCADE`.
15. Explain how views can support data security.

## Diagram Practice

Practise drawing:

- Normal view architecture.
- Materialized view architecture.
- View query processing.
- Updatable view architecture.
- View security architecture.
- Materialized view refresh lifecycle.
- Rule-based query rewriting.
- Database object dependency graph.
- DROP CASCADE dependency chain.

---

# 🎯 29. GATE Preparation — Conceptual Reasoning

Focus on the following distinctions.

| Concept | Important property |
|---|---|
| Normal view | Stores query definition |
| Materialized view | Stores query result |
| View query | Processed using underlying relations |
| Updatable view | Supports mapped modifications under applicable conditions |
| Aggregate view | Generally not automatically updatable |
| WITH CHECK OPTION | Enforces view-condition checks on applicable modifications |
| Concurrent refresh | Allows ordinary readers during refresh |
| Materialized view index | Can improve access to stored result |
| PostgreSQL rule | Participates in query rewriting |
| Trigger | Executes procedural logic in response to events |
| pg_depend | Records dependencies |
| DROP RESTRICT | Prevents unsafe removal |
| DROP CASCADE | Removes dependent objects as required |

### Question 1

Does a normal view store a separate copy of its query result?

**Answer:** No.

### Question 2

Does a materialized view automatically reflect changes to source tables?

**Answer:** No, it requires refreshing.

### Question 3

Can a materialized view have indexes?

**Answer:** Yes.

### Question 4

Does concurrent refresh mean incremental refresh?

**Answer:** No.

### Question 5

What does `WITH CHECK OPTION` enforce?

**Answer:** It checks that modifications through an automatically updatable view continue to satisfy the applicable view condition.

### Question 6

Which catalogue records object dependencies?

**Answer:** `pg_depend`.

### Question 7

What is the difference between RESTRICT and CASCADE?

**Answer:** RESTRICT prevents removal when dependencies exist, while CASCADE removes dependent objects as required.

---

# 🧪 30. Independent Engineering Challenges

Now let's test whether you can apply these concepts without copying the examples. 😎

## Challenge A — The Reusable Interface

Create a view that displays only:

- Student ID.
- Student name.
- Course name.

Do not expose student email addresses.

Explain how this view can simplify application queries.

## Challenge B — The Performance Problem

A dashboard calculates course-wise average marks repeatedly.

Design a materialized view to store the averages.

Add an appropriate index and explain the refresh strategy.

## Challenge C — The Stale Data Incident

A materialized view is showing old results even though the underlying table contains new records.

Investigate the cause.

Write the SQL command required to refresh the result.

## Challenge D — The Security Review

Create a restricted reporting view.

Explain:

- Who owns the view?
- Which role can query it?
- Which underlying privileges are needed?
- When should `security_invoker` be considered?
- What additional protections may be required?

## Challenge E — The Migration Incident

A developer tries to drop a table but PostgreSQL reports dependent objects.

Use metadata and dependency inspection to identify the affected objects.

Explain whether RESTRICT or CASCADE is appropriate.

## Challenge F — The Reporting Architecture

Design a reporting architecture using:

- Base tables.
- Normal views.
- Materialized views.
- Indexes.
- Scheduled refreshes.

Explain why each component exists.

---

# 🏆 31. Mastery Checklist

| Competency | Evidence of mastery |
|---|---|
| View fundamentals | Explain virtual query interfaces |
| CREATE VIEW | Create reusable query definitions |
| View processing | Explain query expansion and planning |
| Simple views | Create single-table views |
| Complex views | Create joins and aggregate views |
| Updatability | Identify automatically updatable views |
| INSTEAD OF triggers | Explain custom view modifications |
| View security | Explain ownership and privileges |
| CHECK OPTION | Explain view-condition enforcement |
| Materialized views | Create stored query results |
| Refresh | Refresh stored results |
| Concurrent refresh | Explain its requirements and locking behaviour |
| Indexes | Index materialized view results |
| Rules | Explain query rewriting |
| Dependencies | Explain object relationships |
| pg_depend | Inspect dependency metadata |
| DROP behaviour | Explain RESTRICT and CASCADE |
| Engineering judgement | Select an appropriate reporting architecture |

**Mastery rule:** You should be able to design a reusable reporting interface, explain its freshness and security characteristics, and investigate its dependencies before modifying the database. 🧠

---

# 🔗 32. Knowledge Bridge — What Comes Next?

We have now learned how to build reusable database interfaces and precomputed reporting structures. 🚀

But databases are not static.

Applications evolve.

A university may introduce a new department, change its grading structure or add new student information.

An e-commerce company may introduce new product categories or redesign its order system.

These changes require modifications to existing database structures.

For example:

```sql
ALTER TABLE students
ADD COLUMN department_id INTEGER;
```

But what happens if:

- A table has millions of rows?
- A column is referenced by multiple views?
- A migration takes too long?
- Existing application code depends on the old structure?
- A migration partially fails?
- A production deployment cannot tolerate long blocking operations?

These are database schema evolution problems.

## Next Module 20

**PostgreSQL Schema Evolution, DDL, ALTER TABLE and Database Migration Engineering** 🛠️

We will explore:

1. What is schema evolution?
2. DDL fundamentals.
3. CREATE, ALTER and DROP.
4. Adding, modifying and removing columns.
5. Changing data types.
6. Adding and validating constraints.
7. Column defaults and generated values.
8. Renaming database objects.
9. Transactional DDL.
10. ALTER TABLE locking behaviour.
11. Safe migrations for large tables.
12. Expand-and-contract migration strategy.
13. Migration versioning.
14. Rollback and recovery planning.
15. Production schema migration incidents.

---

# ❤️ Final Thought — A Database Is More Than a Storage Box

Imagine your database as a large organisation. 🏢

Tables store the actual records.

Views create reusable interfaces.

Materialized views store precomputed information.

Rules participate in query rewriting.

Triggers provide event-driven behaviour.

Dependencies describe how database objects rely on one another.

Together, these mechanisms allow a database to become a structured, reusable and maintainable data platform.

**The real engineering skill is knowing when to expose a query through a view, when to store a precomputed result, how to secure that interface and how to protect dependent objects when the schema changes.** 🧠

And remember: a materialized view that nobody refreshes is basically a very confident report from the past. 😂📊
