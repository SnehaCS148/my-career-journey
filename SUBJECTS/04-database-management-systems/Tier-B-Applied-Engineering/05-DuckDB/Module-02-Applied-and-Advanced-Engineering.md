# 🦆 DuckDB — Module 02
## Applied & Advanced Engineering

> 🌱 **Our mission:** Learn how to use DuckDB to build real data-processing systems—not just execute `SELECT * FROM students` and proudly declare ourselves database engineers. 😂

---

# 🧭 Module 02 — Learning Map

In Module 01, we studied DuckDB's internal architecture, execution engine, storage, transactions, and fundamental concepts.

Now we will learn how to apply those concepts.

| No. | Learning Area | What We Will Learn |
|---|---|---|
| 01 | Advanced SQL | CTEs, subqueries, set operations, conditional logic |
| 02 | Analytical SQL | Window functions, ranking, moving averages, time-series analysis |
| 03 | Data Modeling | Normalization, denormalization, star schema, fact and dimension tables |
| 04 | Data Ingestion | CSV, JSON, Parquet, Python objects, bulk loading |
| 05 | Data Transformation | Cleaning, validation, deduplication, type conversion |
| 06 | Python Integration | Relations, DataFrames, Arrow, lazy execution |
| 07 | Advanced Python API | Prepared statements, Appender, UDFs, exception handling |
| 08 | Data Export | CSV, Parquet, JSON, partitioned datasets |
| 09 | ETL and ELT | Building complete data pipelines |
| 10 | Performance Engineering | Query profiling, optimization, parallelism, memory tuning |
| 11 | Advanced Query Processing | Joins, aggregations, sorting, window execution |
| 12 | Transactions & Reliability | Atomic pipelines, rollback, recovery, idempotency |
| 13 | Concurrency | Multiple connections, threads, process boundaries |
| 14 | Extensions | Installing, loading, developing, and securing extensions |
| 15 | External Data Systems | PostgreSQL, SQLite, MySQL, remote storage |
| 16 | Lakehouse Engineering | DuckLake, Iceberg, Delta Lake, object storage |
| 17 | Security | SQL injection, file access, secrets, extension security |
| 18 | Testing | Unit tests, integration tests, data-quality tests |
| 19 | Production Engineering | Logging, monitoring, deployment, failure handling |
| 20 | Complete Project | Build an end-to-end analytical data platform |

**Important:** We will explain each term when it first appears. No mysterious technical vocabulary will be thrown at you and abandoned like a villain in the final episode. 😭

---

# 01. Advanced SQL Engineering

## 1.1 Why do we need advanced SQL?

Imagine you have a table containing one million sales records.

Your manager asks:

- Which product generated the highest revenue?
- Which customers purchased more than five times?
- What was the monthly revenue growth?
- Which products performed better than the previous month?
- What percentage of total revenue came from each category?

Basic SQL can answer simple questions.

But complex analytical questions require more expressive SQL techniques.

**Advanced SQL** means using SQL features that help us express complex data operations clearly and efficiently.

Let's create a small dataset that we will reuse.

### Our example database

```sql
CREATE TABLE sales (
    sale_id INTEGER,
    customer_id INTEGER,
    product VARCHAR,
    category VARCHAR,
    quantity INTEGER,
    price DECIMAL(10, 2),
    sale_date DATE
);
```

Insert some sample records:

```sql
INSERT INTO sales VALUES
(1, 101, 'Laptop', 'Electronics', 1, 55000, '2026-01-05'),
(2, 102, 'Mouse', 'Accessories', 2, 500, '2026-01-06'),
(3, 101, 'Keyboard', 'Accessories', 1, 1500, '2026-01-10'),
(4, 103, 'Laptop', 'Electronics', 1, 55000, '2026-02-03'),
(5, 104, 'Monitor', 'Electronics', 2, 12000, '2026-02-05'),
(6, 102, 'Mouse', 'Accessories', 1, 500, '2026-02-12'),
(7, 105, 'Keyboard', 'Accessories', 2, 1500, '2026-03-01'),
(8, 101, 'Monitor', 'Electronics', 1, 12000, '2026-03-15');
```

Before continuing, understand two important terms.

- **Record:** One complete row of data.
- **Field:** One individual value stored in a column.

For example, this is one record:

```text
1 | 101 | Laptop | Electronics | 1 | 55000 | 2026-01-05
```

And `customer_id` is a field containing the customer's identifier.

---

## 1.2 Common Table Expressions (CTEs)

### What is a CTE?

CTE stands for **Common Table Expression**.

A CTE is a temporary, named result set that exists only while a particular SQL statement executes.

Think of it as a temporary worksheet.

Instead of writing one enormous SQL query, we divide the work into smaller named steps.

### Without a CTE

```sql
SELECT
    customer_id,
    SUM(quantity * price) AS total_spent
FROM sales
GROUP BY customer_id
HAVING SUM(quantity * price) > 10000;
```

This works.

But imagine a query containing several calculations and multiple joins. It can become difficult to understand.

### With a CTE

```sql
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(quantity * price) AS total_spent
    FROM sales
    GROUP BY customer_id
)

SELECT *
FROM customer_spending
WHERE total_spent > 10000;
```

Let's understand every part.

```sql
WITH customer_spending AS (...)
```

- `WITH` starts a CTE definition.
- `customer_spending` is the name we give to the temporary result.
- `AS` introduces the query that produces that result.

Inside the parentheses, we calculate the spending of every customer.

Then:

```sql
SELECT *
FROM customer_spending
WHERE total_spent > 10000;
```

We query the named result just like a table.

### Multiple CTEs

We can define multiple CTEs in the same query.

```sql
WITH product_revenue AS (
    SELECT
        product,
        SUM(quantity * price) AS revenue
    FROM sales
    GROUP BY product
),

high_revenue_products AS (
    SELECT *
    FROM product_revenue
    WHERE revenue > 10000
)

SELECT *
FROM high_revenue_products
ORDER BY revenue DESC;
```

Execution conceptually follows this dependency:

```text
                sales
                  |
                  ▼
          product_revenue
                  |
                  ▼
       high_revenue_products
                  |
                  ▼
             Final Result
```

The database optimizer is free to transform the execution plan. A CTE should not automatically be thought of as a physically stored temporary table.

### Recursive CTEs

A recursive CTE is a CTE that references its own result.

It is useful for hierarchical data.

**Hierarchical data** means data organized into parent-child relationships.

Examples:

- Organization charts.
- Folder structures.
- Category trees.
- Employee reporting relationships.

Consider this employee table:

```sql
CREATE TABLE employees (
    employee_id INTEGER,
    employee_name VARCHAR,
    manager_id INTEGER
);
```

Example data:

```sql
INSERT INTO employees VALUES
(1, 'CEO', NULL),
(2, 'Engineering Head', 1),
(3, 'Backend Lead', 2),
(4, 'Frontend Lead', 2),
(5, 'Backend Developer', 3);
```

We want to find all employees under the CEO.

```sql
WITH RECURSIVE employee_tree AS (

    SELECT
        employee_id,
        employee_name,
        manager_id,
        0 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.employee_name,
        e.manager_id,
        t.level + 1
    FROM employees e
    JOIN employee_tree t
        ON e.manager_id = t.employee_id
)

SELECT *
FROM employee_tree
ORDER BY level, employee_id;
```

Let's understand the two sections.

**1. Anchor query**

```sql
SELECT ...
FROM employees
WHERE manager_id IS NULL
```

The anchor query identifies the starting record.

Here, the CEO has no manager, so the CEO becomes the root.

**2. Recursive query**

```sql
SELECT ...
FROM employees e
JOIN employee_tree t
    ON e.manager_id = t.employee_id
```

The recursive query finds employees whose manager is already present in the previous result.

The process repeats until no more matching employees are found.

Visualization:

```text
Level 0          CEO
                  |
                  ▼
Level 1     Engineering Head
                  |
             ┌────┴────┐
             ▼         ▼
Level 2  Backend     Frontend
          Lead        Lead
             |
             ▼
Level 3  Backend Developer
```

**Important engineering warning:** Recursive queries can become expensive or fail to terminate if the hierarchy contains cycles.

A cycle means an item eventually points back to itself through its descendants.

For example:

```text
A → B → C → A
```

Always consider cycle detection and termination when working with recursive hierarchies.

---

## 1.3 Subqueries

A **subquery** is a SQL query placed inside another SQL query.

It is useful when one query needs the result of another query.

Think of it as asking a smaller question before answering the main question.

### Example: Products with above-average prices

```sql
SELECT *
FROM sales
WHERE price > (
    SELECT AVG(price)
    FROM sales
);
```

The inner query:

```sql
SELECT AVG(price)
FROM sales;
```

calculates the average price.

The outer query compares each record against that result.

### Scalar subquery

A scalar subquery returns exactly one value.

For example:

```sql
SELECT
    product,
    price
FROM sales
WHERE price = (
    SELECT MAX(price)
    FROM sales
);
```

The inner query returns the maximum price.

### Correlated subquery

A correlated subquery refers to a column from the outer query.

Example:

```sql
SELECT *
FROM sales s
WHERE price > (
    SELECT AVG(price)
    FROM sales x
    WHERE x.category = s.category
);
```

For each outer record, the inner query calculates the average price for the same category.

The result identifies sales records whose price is greater than their category's average.

The optimizer may transform correlated subqueries into joins or other efficient plans. Do not assume that the database literally executes the inner query independently for every row.

### EXISTS

`EXISTS` checks whether a subquery returns at least one row.

```sql
SELECT *
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);
```

This finds customers who have made at least one purchase.

`SELECT 1` is commonly used because we only care whether a matching row exists, not which columns it contains.

### NOT EXISTS

```sql
SELECT *
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);
```

This finds customers who have never purchased anything.

### IN and NOT IN

```sql
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM sales
);
```

`IN` checks whether a value belongs to a returned set.

**A subtle but important issue:** `NOT IN` can behave unexpectedly if the subquery returns `NULL`.

SQL uses three-valued logic:

- TRUE
- FALSE
- UNKNOWN

Therefore, for anti-matching operations, `NOT EXISTS` is often safer than `NOT IN` when nullable values are involved.

---

## 1.4 Set Operations

Set operations combine the results of multiple queries.

Before using them, remember that both queries must produce compatible column structures.

### UNION

Combines results and removes duplicate rows.

```sql
SELECT customer_id FROM sales
UNION
SELECT customer_id FROM archived_sales;
```

### UNION ALL

Combines results without removing duplicates.

```sql
SELECT customer_id FROM sales
UNION ALL
SELECT customer_id FROM archived_sales;
```

`UNION ALL` generally avoids the extra duplicate-removal work.

Use it when duplicates are acceptable or when you know the input sets do not overlap.

### INTERSECT

Returns rows that appear in both results.

```sql
SELECT customer_id FROM current_customers
INTERSECT
SELECT customer_id FROM premium_customers;
```

### EXCEPT

Returns rows present in the first result but absent from the second.

```sql
SELECT customer_id FROM all_customers
EXCEPT
SELECT customer_id FROM blocked_customers;
```

### Visual comparison

```text
UNION
A + B = A and B, duplicates removed

UNION ALL
A + B = A and B, duplicates preserved

INTERSECT
A ∩ B = common rows

EXCEPT
A - B = rows only in A
```

---

## 1.5 Conditional Logic: CASE

`CASE` allows SQL to make decisions.

It behaves similarly to `if / else if / else` in programming languages.

```sql
SELECT
    product,
    price,

    CASE
        WHEN price >= 50000 THEN 'Premium'
        WHEN price >= 10000 THEN 'Mid-range'
        ELSE 'Budget'
    END AS price_category

FROM sales;
```

Explanation:

- `CASE` starts the conditional expression.
- `WHEN` introduces a condition.
- `THEN` specifies the output when that condition is true.
- `ELSE` specifies the fallback output.
- `END` closes the expression.
- `AS` assigns a column alias.

### Conditional aggregation

We can combine `CASE` with aggregate functions.

```sql
SELECT
    category,

    SUM(
        CASE
            WHEN price >= 10000
            THEN quantity * price
            ELSE 0
        END
    ) AS expensive_product_revenue

FROM sales
GROUP BY category;
```

This calculates revenue from products meeting the specified price condition.

### FILTER clause

DuckDB also supports the `FILTER` clause for conditional aggregation.

```sql
SELECT
    category,

    SUM(quantity * price)
        FILTER (WHERE price >= 10000)
        AS expensive_revenue

FROM sales
GROUP BY category;
```

This is often cleaner than writing a `CASE` expression inside every aggregate.

---

## 1.6 NULL Handling

`NULL` means a value is missing or unknown.

It is not the same as:

- Zero.
- An empty string.
- The word `"NULL"`.
- Boolean FALSE.

Consider:

```sql
CREATE TABLE users (
    user_id INTEGER,
    name VARCHAR,
    age INTEGER
);

INSERT INTO users VALUES
(1, 'Aman', 20),
(2, 'Riya', NULL),
(3, 'Karan', 22);
```

This query is incorrect for finding missing ages:

```sql
SELECT *
FROM users
WHERE age = NULL;
```

Why?

Because SQL does not compare `NULL` using ordinary equality.

Correct:

```sql
SELECT *
FROM users
WHERE age IS NULL;
```

Find non-missing ages:

```sql
SELECT *
FROM users
WHERE age IS NOT NULL;
```

### COALESCE

`COALESCE` returns the first non-NULL value.

```sql
SELECT
    name,
    COALESCE(age, 0) AS age
FROM users;
```

If age is missing, the result becomes zero.

Be careful: replacing a missing age with zero is not necessarily correct business logic.

A missing age does not mean the person is zero years old. 😭

### NULLIF

`NULLIF(a, b)` returns NULL when both values are equal; otherwise, it returns the first value.

Example:

```sql
SELECT NULLIF(10, 10);
```

Result:

```text
NULL
```

A practical use is preventing division by zero:

```sql
SELECT
    revenue / NULLIF(quantity, 0) AS average_price
FROM product_metrics;
```

When quantity is zero, the denominator becomes NULL instead of zero.

---

# 02. Analytical SQL & Window Functions

## 2.1 What is analytical SQL?

Analytical SQL is used to examine patterns, trends, relationships, and summaries in data.

For example:

- Ranking customers by spending.
- Finding monthly revenue growth.
- Calculating running totals.
- Comparing current and previous purchases.
- Measuring moving averages.

One of the most important tools for this work is the **window function**.

## 2.2 What is a window function?

A window function calculates a result using a group of related rows while preserving individual rows in the output.

This is different from ordinary aggregation.

### Ordinary aggregation

```sql
SELECT
    category,
    SUM(quantity * price) AS revenue
FROM sales
GROUP BY category;
```

This combines multiple records into one row per category.

### Window aggregation

```sql
SELECT
    sale_id,
    category,
    quantity * price AS sale_amount,

    SUM(quantity * price)
        OVER (PARTITION BY category)
        AS category_revenue

FROM sales;
```

This keeps every original sale record while adding the category's total revenue.

Visual difference:

```text
GROUP BY

10 rows
   |
   ▼
3 category summaries


WINDOW FUNCTION

10 rows
   |
   ▼
10 rows + additional calculations
```

A window function uses the `OVER` clause.

The `OVER` clause defines the group of rows over which the function calculates its result.

---

## 2.3 PARTITION BY

`PARTITION BY` divides records into separate logical groups.

It is similar to grouping data, but it does not collapse the rows.

```sql
SELECT
    sale_id,
    category,
    price,

    AVG(price)
        OVER (PARTITION BY category)
        AS category_average

FROM sales;
```

All Electronics records form one partition.

All Accessories records form another.

The average is calculated separately for each partition.

---

## 2.4 ORDER BY inside a window

`ORDER BY` determines the logical order in which rows are considered by the window function.

```sql
SELECT
    sale_id,
    sale_date,
    quantity * price AS amount,

    SUM(quantity * price)
        OVER (
            ORDER BY sale_date, sale_id
        ) AS running_revenue

FROM sales;
```

This produces a running total.

A **running total** means the accumulated sum up to the current row.

Example:

```text
Sale Amount     Running Total

100             100
200             300
150             450
250             700
```

The second record includes the first and second amounts.

The third includes the first three.

---

## 2.5 ROWS and RANGE Frames

A **window frame** defines exactly which rows around the current row participate in a window calculation.

Consider this query:

```sql
SELECT
    sale_date,
    quantity * price AS amount,

    AVG(quantity * price)
        OVER (
            ORDER BY sale_date
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ) AS moving_average

FROM sales;
```

Let's decode it.

- `ROWS` means the frame is defined using physical row positions in the ordered result.
- `2 PRECEDING` means two rows before the current row.
- `CURRENT ROW` includes the current row.
- Therefore, the frame contains up to three rows.

A **moving average** calculates an average over a changing window of records.

It helps smooth short-term fluctuations.

### RANGE

`RANGE` defines frame boundaries using ordering values and their peer groups rather than simply counting physical rows.

Rows with the same ordering value can belong to the same peer group.

For example, when ordering by date, multiple records on the same date may be peers.

`ROWS` and `RANGE` are not interchangeable. Choose based on whether your business rule concerns row positions or values.

---

## 2.6 Ranking Functions

Ranking functions assign positions to rows.

DuckDB supports several ranking-related functions.

### ROW_NUMBER

Assigns a unique sequential number to each row in the window ordering.

```sql
SELECT
    product,
    price,

    ROW_NUMBER() OVER (
        ORDER BY price DESC, product
    ) AS row_number

FROM sales;
```

Example:

```text
Product       Price       Row Number

Laptop        55000       1
Monitor       12000       2
Keyboard      1500        3
Mouse         500         4
```

If two rows have the same price, the additional `product` ordering helps make the ordering deterministic.

### RANK

Assigns equal ranks to tied values and leaves gaps afterward.

```sql
SELECT
    product,
    price,

    RANK() OVER (
        ORDER BY price DESC
    ) AS ranking

FROM sales;
```

Example:

```text
Score     RANK

100       1
100       1
90        3
80        4
```

Notice that rank 2 is skipped.

### DENSE_RANK

Like `RANK`, but does not leave gaps.

```text
Score     DENSE_RANK

100       1
100       1
90        2
80        3
```

### NTILE

Divides ordered records into a specified number of approximately equal-sized groups.

```sql
SELECT
    customer_id,
    NTILE(4) OVER (
        ORDER BY customer_id
    ) AS group_number
FROM sales;
```

This creates four groups, commonly called quartile-style buckets when the input is appropriately ordered.

---

## 2.7 LAG and LEAD

These functions access values from neighboring rows.

### LAG

Returns a value from an earlier row.

```sql
SELECT
    sale_date,
    quantity * price AS revenue,

    LAG(quantity * price) OVER (
        ORDER BY sale_date, sale_id
    ) AS previous_revenue

FROM sales;
```

### LEAD

Returns a value from a later row.

```sql
SELECT
    sale_date,
    quantity * price AS revenue,

    LEAD(quantity * price) OVER (
        ORDER BY sale_date, sale_id
    ) AS next_revenue

FROM sales;
```

Real-world applications:

- Month-over-month comparisons.
- Detecting changes in user behavior.
- Comparing previous transactions.
- Identifying gaps in time-series data.

### Calculate change

```sql
WITH revenue_changes AS (
    SELECT
        sale_date,
        quantity * price AS revenue,

        LAG(quantity * price) OVER (
            ORDER BY sale_date, sale_id
        ) AS previous_revenue

    FROM sales
)

SELECT
    sale_date,
    revenue,
    previous_revenue,
    revenue - previous_revenue AS revenue_change
FROM revenue_changes;
```

---

## 2.8 FIRST_VALUE and LAST_VALUE

`FIRST_VALUE` returns the first value in a window frame.

`LAST_VALUE` returns the last value in a window frame.

Example:

```sql
SELECT
    sale_date,
    price,

    FIRST_VALUE(price) OVER (
        ORDER BY sale_date, sale_id
    ) AS first_price

FROM sales;
```

A subtle trap exists with `LAST_VALUE`.

The default frame may end at the current row, depending on the window specification.

Therefore, if you want the final value across the complete partition, explicitly define the frame:

```sql
SELECT
    sale_date,
    price,

    LAST_VALUE(price) OVER (
        ORDER BY sale_date, sale_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS final_price

FROM sales;
```

- `UNBOUNDED PRECEDING`: start at the first row.
- `UNBOUNDED FOLLOWING`: end at the last row.

---

## 2.9 Practical Analytical Challenge

Find the highest-revenue product in every category.

```sql
WITH product_revenue AS (
    SELECT
        category,
        product,
        SUM(quantity * price) AS revenue
    FROM sales
    GROUP BY category, product
),

ranked_products AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY revenue DESC, product
        ) AS position
    FROM product_revenue
)

SELECT *
FROM ranked_products
WHERE position = 1;
```

What happened?

1. Calculate revenue per product.
2. Divide products into category partitions.
3. Rank products inside each category.
4. Keep only the first-ranked product.

This is a common analytical engineering pattern.

---

# 03. Data Modeling for Analytical Systems

## 3.1 What is data modeling?

Data modeling is the process of deciding how information should be organized, related, and stored.

Imagine building a school management system.

You need to store:

- Students.
- Courses.
- Teachers.
- Enrollments.
- Attendance.
- Marks.

If everything is stored in one enormous table, duplication and inconsistencies can become difficult to manage.

Data modeling helps prevent that.

---

## 3.2 Relational Modeling

A relational database stores information in tables.

Tables can be related through keys.

### Primary key

A primary key uniquely identifies a record.

```sql
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR
);
```

No two customer records can have the same primary-key value, and a primary-key value cannot be NULL.

### Foreign key

A foreign key establishes a relationship with a key in another table.

```sql
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
```

This expresses that an order belongs to a customer.

### Why relationships matter

Without relationships, the same customer details might be repeated across thousands of orders.

That creates duplication.

---

## 3.3 Normalization

Normalization is the process of organizing relational data to reduce unnecessary duplication and prevent data anomalies.

An **anomaly** is an undesirable problem caused by poorly organized data.

Three common anomalies:

**Insertion anomaly:** You cannot insert one kind of information without inserting unrelated information.

**Update anomaly:** The same information appears in many rows, and updating only some rows creates inconsistency.

**Deletion anomaly:** Deleting one record accidentally removes information that should have been preserved.

### First Normal Form (1NF)

A table should have atomic values in its columns and no repeating groups.

Atomic means that a field contains one value at the chosen level of modeling.

Bad example:

```text
student_id | phone_numbers
1          | 99999, 88888
```

Better:

```text
student_id | phone_number
1          | 99999
1          | 88888
```

### Second Normal Form (2NF)

A table must satisfy 1NF, and every non-key attribute must depend on the whole candidate key—not just part of a composite key.

A **composite key** is a key made from multiple columns.

Suppose:

```text
student_id | course_id | student_name | course_name
```

If the key is `(student_id, course_id)`:

- `student_name` depends only on `student_id`.
- `course_name` depends only on `course_id`.

These attributes do not depend on the whole composite key.

They should be separated into their respective entity tables.

### Third Normal Form (3NF)

A table must satisfy 2NF and avoid inappropriate transitive dependencies among non-key attributes.

A **transitive dependency** occurs when a non-key attribute depends on another non-key attribute rather than directly on the key.

Example:

```text
employee_id | department_id | department_name
```

If `department_name` depends on `department_id`, storing it repeatedly with every employee creates unnecessary duplication.

Move department information into a separate table.

---

## 3.4 Denormalization

Denormalization intentionally introduces some redundancy to improve read performance or simplify analytical queries.

It does not mean randomly duplicating data.

It means making a deliberate trade-off.

For analytical workloads, repeatedly joining many small tables can be expensive or inconvenient.

A denormalized analytical table may already contain commonly used descriptive fields.

**Example:**

Instead of joining customer, product, and order tables every time, an analytical dataset may contain:

```text
order_id
customer_name
customer_city
product_name
product_category
quantity
price
order_date
```

Advantages:

- Simpler analytical queries.
- Fewer joins.
- Easier reporting.

Disadvantages:

- More duplicated information.
- Larger datasets.
- More complicated update pipelines.
- Possible inconsistency if the duplicated attributes are not maintained correctly.

DuckDB is frequently used for analytical workloads where denormalized datasets are useful.

---

## 3.5 Star Schema

A star schema is a common analytical data model.

It contains:

- A central fact table.
- Multiple surrounding dimension tables.

### Fact table

A fact table stores measurable business events.

Examples:

- Sales transactions.
- Payments.
- Website visits.
- Product shipments.

A sales fact table might contain:

```text
sale_id
customer_id
product_id
date_id
quantity
revenue
```

### Dimension table

A dimension table stores descriptive information used to understand facts.

Examples:

- Customer details.
- Product descriptions.
- Date attributes.
- Store locations.

Example:

```text
              dim_customer
                    |
                    |
dim_product --- fact_sales --- dim_date
                    |
                    |
                 dim_store
```

### Why is it called a star?

Because the central fact table connects to multiple dimension tables, producing a star-like structure.

### Build a small star schema

```sql
CREATE TABLE dim_product (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR,
    category VARCHAR
);

CREATE TABLE dim_customer (
    customer_id INTEGER PRIMARY KEY,
    customer_name VARCHAR,
    city VARCHAR
);

CREATE TABLE fact_sales (
    sale_id INTEGER PRIMARY KEY,
    product_id INTEGER,
    customer_id INTEGER,
    sale_date DATE,
    quantity INTEGER,
    revenue DECIMAL(12, 2)
);
```

Analytical query:

```sql
SELECT
    p.category,
    c.city,
    SUM(f.revenue) AS total_revenue
FROM fact_sales f
JOIN dim_product p
    ON f.product_id = p.product_id
JOIN dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY p.category, c.city;
```

---

## 3.6 Slowly Changing Dimensions

A slowly changing dimension (SCD) is a technique for handling changes in descriptive information over time.

Imagine a customer changes their city.

Should historical sales reports show the customer's old city or new city?

That depends on the business requirement.

### Type 1

Overwrite the old value.

```text
Customer 101
Old City: Delhi
New City: Mumbai
```

Only Mumbai remains.

Use it when historical values do not need to be preserved.

### Type 2

Preserve historical versions.

```text
customer_id | city   | valid_from | valid_to
101         | Delhi  | 2025-01-01 | 2026-06-30
101         | Mumbai | 2026-07-01 | NULL
```

`valid_from` identifies when a version becomes valid.

`valid_to` identifies when that version stops being valid.

A NULL `valid_to` can represent the current version.

Type 2 allows historical reports to reconstruct the customer's location at a particular time.

**Engineering note:** DuckDB can store and query these structures. Maintaining SCD history is a data-pipeline responsibility; it is not automatically handled just because the table exists.

---

# 04. Data Ingestion Engineering

## 4.1 What is data ingestion?

Data ingestion means bringing data from an external source into a system so it can be processed.

External sources may include:

- CSV files.
- JSON documents.
- Parquet datasets.
- Python DataFrames.
- APIs.
- Other databases.
- Object storage.

Imagine receiving a daily CSV export from an e-commerce platform.

You want DuckDB to read it, clean it, and generate reports.

That is a data-ingestion workflow.

---

## 4.2 CSV Ingestion

CSV means Comma-Separated Values.

It is a text format used to represent tabular data.

Example:

```csv
id,name,age
1,Aman,20
2,Riya,21
3,Karan,22
```

DuckDB can query CSV files directly.

```sql
SELECT *
FROM read_csv_auto('students.csv');
```

`read_csv_auto` automatically attempts to infer the structure of the CSV.

**Schema inference** means examining the input and estimating its column names and data types.

For example:

```text
id      → INTEGER
name    → VARCHAR
age     → INTEGER
```

### Explicit CSV configuration

Automatic inference is convenient, but production pipelines should understand their source data.

```sql
SELECT *
FROM read_csv(
    'students.csv',
    header = true,
    delim = ',',
    auto_detect = true
);
```

Important options:

- `header`: whether the first row contains column names.
- `delim`: the field separator.
- `auto_detect`: whether DuckDB should infer types and other CSV properties.

### Creating a table from CSV

```sql
CREATE TABLE students AS
SELECT *
FROM read_csv_auto('students.csv');
```

This reads the file and creates a persistent database table.

### Common CSV problems

**Problem 1: Wrong delimiter**

A file may use semicolons instead of commas.

```sql
SELECT *
FROM read_csv(
    'students.csv',
    delim = ';'
);
```

**Problem 2: Incorrect type inference**

A column may contain values like:

```text
100
200
UNKNOWN
300
```

The database cannot safely interpret all values as integers.

You may need to read the column as text first and validate it.

**Problem 3: Missing values**

Empty fields can represent missing information.

Do not automatically interpret every empty value as zero.

**Problem 4: Quoted delimiters**

Example:

```csv
id,name
1,"Singh, Aman"
```

A proper CSV parser understands that the comma inside the quoted value is part of the name, not a new column separator.

---

## 4.3 JSON Ingestion

JSON means JavaScript Object Notation.

It is a text format used to represent structured information.

Example:

```json
{
  "student_id": 101,
  "name": "Aman",
  "skills": ["C++", "Python", "SQL"],
  "active": true
}
```

JSON is frequently used by web APIs.

DuckDB can read JSON files using:

```sql
SELECT *
FROM read_json_auto('students.json');
```

### Why is JSON different from CSV?

CSV naturally represents rows and columns.

JSON can represent:

- Objects.
- Arrays.
- Nested objects.
- Nested arrays.
- Numbers.
- Strings.
- Booleans.
- Null values.

This makes JSON flexible, but nested structures may require more careful transformations.

### Example: Nested JSON

```json
{
  "student_id": 101,
  "name": "Aman",
  "address": {
    "city": "Varanasi",
    "country": "India"
  }
}
```

The `address` field contains another object.

DuckDB supports nested types such as STRUCT and LIST.

A STRUCT represents a collection of named fields.

A LIST represents an ordered collection of values.

For example:

```sql
SELECT
    struct_pack(
        name := 'Aman',
        age := 20
    ) AS student;
```

A list:

```sql
SELECT [10, 20, 30] AS marks;
```

### Extracting JSON values

DuckDB provides JSON functions for extracting values from JSON data.

Conceptual example:

```sql
SELECT
    json_extract_string(
        '{"name":"Aman"}',
        '$.name'
    ) AS student_name;
```

The JSON path `$.name` identifies the `name` property at the root of the JSON object.

---

## 4.4 Parquet Ingestion

Parquet is a columnar file format designed for efficient analytical workloads.

Unlike a conventional row-oriented CSV layout, Parquet organizes data by columns inside row groups.

### Why does this matter?

Suppose a dataset has 100 columns.

Your query needs only three:

```sql
SELECT
    customer_id,
    revenue,
    sale_date
FROM 'sales.parquet';
```

A columnar format can avoid reading unrelated columns when the file structure and query allow it.

This reduces unnecessary I/O.

### Read Parquet

```sql
SELECT *
FROM read_parquet('sales.parquet');
```

### Create a table

```sql
CREATE TABLE sales
AS
SELECT *
FROM read_parquet('sales.parquet');
```

### Read multiple Parquet files

```sql
SELECT *
FROM read_parquet('data/*.parquet');
```

The wildcard matches multiple files.

The files must have compatible schemas or be handled using appropriate schema-unification options.

### Inspect Parquet metadata

DuckDB provides metadata functions for inspecting Parquet files.

For example:

```sql
SELECT *
FROM parquet_metadata('sales.parquet');
```

Metadata describes structural information such as row groups, columns, compression, and statistics.

### CSV versus JSON versus Parquet

| Feature | CSV | JSON | Parquet |
|---|---|---|---|
| Structure | Tabular | Nested | Columnar |
| Human-readable | Yes | Yes | Generally no |
| Nested data | Limited | Natural | Supported |
| Analytical scanning | Often less efficient | Depends on structure | Often highly efficient |
| Schema | Usually inferred or supplied | Inferred or supplied | Stored in file metadata |
| Typical use | Data exchange | APIs and documents | Analytics and storage |

---

## 4.5 In-Memory Data Ingestion

DuckDB can query Python objects without first exporting them to CSV.

Example:

```python
import duckdb
import pandas as pd

df = pd.DataFrame({
    "name": ["Aman", "Riya", "Karan"],
    "marks": [90, 85, 92]
})

result = duckdb.sql("""
    SELECT *
    FROM df
    WHERE marks > 88
""")

print(result.fetchall())
```

DuckDB can recognize supported Python objects in the Python environment.

This is useful for analytical workflows because data does not need to be written to an intermediate file just to be queried.

However, the object must remain accessible while the query is being constructed and executed.

---

# 05. Data Cleaning and Transformation

## 5.1 What is data cleaning?

Data cleaning is the process of identifying and correcting or handling invalid, incomplete, inconsistent, or duplicated information.

Real-world data is rarely perfect.

Imagine this CSV:

```csv
student_id,name,age,city
1,Aman,20,Varanasi
2,Riya,,Delhi
3,Karan,22,delhi
3,Karan,22,delhi
4,Meera,unknown,Mumbai
```

Problems:

- Missing age.
- Inconsistent capitalization.
- Duplicate student.
- Invalid age value.

A database engineer must decide how to handle each problem.

---

## 5.2 Trimming Whitespace

Whitespace includes spaces, tabs, and certain other spacing characters.

Example:

```text
"Aman"
" Aman"
"Aman "
```

These strings may look identical to a human, but they are not necessarily identical values.

Use:

```sql
SELECT
    TRIM(name) AS clean_name
FROM students;
```

Related functions:

```sql
LTRIM(name)
RTRIM(name)
```

- `LTRIM`: removes leading whitespace.
- `RTRIM`: removes trailing whitespace.

---

## 5.3 Standardizing Text

Standardization means converting values into a consistent representation.

```sql
SELECT
    LOWER(city) AS normalized_city
FROM students;
```

`LOWER` converts text to lowercase.

Other useful functions:

```sql
UPPER(name)
LENGTH(name)
REPLACE(city, 'Delhi', 'New Delhi')
```

Example:

```sql
SELECT
    REPLACE(
        LOWER(TRIM(city)),
        'delhi',
        'new delhi'
    ) AS standardized_city
FROM students;
```

Be careful: replacing values should follow business rules. Two similar-looking names are not necessarily the same entity.

---

## 5.4 Type Conversion

A type conversion changes a value from one data type to another.

Example:

```sql
SELECT
    CAST('2026-12-21' AS DATE);
```

DuckDB also supports shorthand casting:

```sql
SELECT
    '2026-12-21'::DATE;
```

### TRY_CAST

`TRY_CAST` attempts a conversion and returns NULL if the conversion fails.

```sql
SELECT
    TRY_CAST('unknown' AS INTEGER);
```

Result:

```text
NULL
```

This is useful when importing imperfect data.

But do not silently ignore every failed conversion.

A pipeline should measure and report how many values failed.

---

## 5.5 Deduplication

A duplicate is a repeated record according to a chosen definition of uniqueness.

Two records may be duplicates because they share:

- The same primary identifier.
- The same email address.
- The same combination of business fields.

Example:

```sql
SELECT DISTINCT *
FROM students;
```

`DISTINCT` removes duplicate output rows.

However, real deduplication often needs a business rule.

Suppose multiple records have the same student ID but different update timestamps.

We may want the latest record.

```sql
WITH ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY student_id
            ORDER BY updated_at DESC
        ) AS row_num
    FROM student_updates
)

SELECT *
FROM ranked
WHERE row_num = 1;
```

This keeps one latest record per student.

For deterministic results, add a unique tie-breaker if multiple records share the same timestamp.

---

## 5.6 Data Validation

Validation means checking whether data satisfies expected rules.

Examples:

- Age must be non-negative.
- Email must not be empty.
- Quantity must be positive.
- Sale date must be valid.
- Customer ID must exist.

Example:

```sql
SELECT *
FROM students
WHERE
    age < 0
    OR age > 120
    OR name IS NULL;
```

This identifies suspicious records.

### Constraints

Constraints enforce rules at the database level.

```sql
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR NOT NULL,
    price DECIMAL(10, 2) CHECK (price >= 0)
);
```

- `PRIMARY KEY`: unique, non-NULL identifier.
- `NOT NULL`: prevents missing values.
- `CHECK`: requires a Boolean condition to be satisfied.

Constraints are valuable because they protect data even when it is inserted by different applications.

---

# 06. Python Integration Engineering

## 6.1 Why integrate Python with DuckDB?

Python is widely used for:

- Data analysis.
- Machine learning.
- Automation.
- Scientific computing.
- API development.
- Data engineering.

DuckDB provides SQL-based analytical processing.

Together, they form a useful data-engineering stack.

```text
        Python Application
                |
                ▼
          DuckDB Client
                |
                ▼
         DuckDB Engine
                |
       ┌────────┼────────┐
       ▼        ▼        ▼
      CSV    Parquet   DataFrames
```

Install:

```bash
pip install duckdb pandas pyarrow
```

`pyarrow` provides Python access to Apache Arrow, a columnar in-memory data interchange format.

---

## 6.2 Connecting to DuckDB

```python
import duckdb

con = duckdb.connect("analytics.duckdb")
```

This opens or creates a persistent database file.

An in-memory database:

```python
con = duckdb.connect(":memory:")
```

An in-memory database is temporary. Its data does not persist after the database instance is closed and discarded.

### Execute a query

```python
result = con.execute("""
    SELECT 10 + 20 AS answer
""")

print(result.fetchall())
```

Output:

```text
[(30,)]
```

### Understanding fetch methods

`fetchall()` returns all remaining result rows.

`fetchone()` returns the next row.

`fetchmany(size)` returns up to the requested number of rows.

Why does this matter?

Imagine a query returns 50 million rows.

Calling `fetchall()` may attempt to materialize all those rows in Python memory.

That can consume enormous amounts of RAM.

For large outputs, prefer processing batches or exporting the result to a file.

---

## 6.3 Connection Management

A connection represents an application's access to a database instance.

It provides the interface through which SQL commands are executed.

Good practice:

```python
import duckdb

con = duckdb.connect("analytics.duckdb")

try:
    con.execute("""
        CREATE TABLE IF NOT EXISTS students (
            id INTEGER,
            name VARCHAR
        )
    """)
finally:
    con.close()
```

Closing a connection releases resources associated with it.

For larger applications, centralize connection lifecycle management instead of creating and destroying connections unnecessarily.

---

## 6.4 DuckDB Relations

A Relation is a Python API object representing a relational query result.

It can represent a table, a file scan, or a transformation.

Example:

```python
import duckdb

relation = duckdb.read_csv("students.csv")

relation.show()
```

You can transform the relation:

```python
high_scores = relation.filter("marks > 80")
```

Then:

```python
high_scores.show()
```

### Lazy execution

Lazy execution means that an operation can be described before the system actually performs the full computation.

For example:

```python
relation = duckdb.read_csv("students.csv")

filtered = relation.filter("marks > 80")

selected = filtered.project("name, marks")
```

These operations construct a relational computation.

The work is generally performed when the result is requested, such as through:

```python
selected.show()
```

or:

```python
selected.fetchall()
```

This allows DuckDB to optimize the combined operations rather than treating every intermediate transformation as a mandatory materialized dataset.

---

## 6.5 Pandas Integration

Pandas is a Python library for manipulating tabular data.

A pandas DataFrame represents data as labeled rows and columns.

Example:

```python
import pandas as pd
import duckdb

df = pd.DataFrame({
    "student": ["Aman", "Riya", "Karan"],
    "marks": [90, 85, 95]
})

result = duckdb.sql("""
    SELECT *
    FROM df
    WHERE marks >= 90
""")

print(result.fetchall())
```

DuckDB can query supported DataFrame objects directly.

### When should we use Pandas?

Use pandas when:

- Python-oriented transformations are convenient.
- You need its rich data manipulation ecosystem.
- Your dataset fits comfortably into memory.

### When should we use DuckDB SQL?

Use DuckDB when:

- SQL expresses the transformation more clearly.
- You need to scan large columnar files.
- You need joins and aggregations over substantial datasets.
- You want to export analytical results efficiently.

They are complementary tools, not enemies.

---

## 6.6 Apache Arrow Integration

Apache Arrow is a columnar memory format designed for efficient data exchange between systems.

A **memory format** defines how data is represented in RAM.

Arrow is useful because different tools can exchange compatible columnar data without always converting everything into unrelated internal representations.

Example:

```python
import duckdb
import pyarrow as pa

table = pa.table({
    "name": ["Aman", "Riya"],
    "marks": [90, 85]
})

result = duckdb.from_arrow(table)

result.show()
```

### What is zero-copy?

Zero-copy means transferring access to data without copying its underlying buffers.

It can reduce memory movement and improve performance.

But zero-copy is not guaranteed in every integration or operation.

Conversions, type mismatches, ownership requirements, or transformations may require copying.

---

## 6.7 Exporting Results to Python

Fetch a result:

```python
result = con.execute("""
    SELECT *
    FROM students
""").fetchall()
```

Convert to pandas:

```python
df = con.execute("""
    SELECT *
    FROM students
""").df()
```

Export to Arrow:

```python
arrow_table = con.execute("""
    SELECT *
    FROM students
""").fetch_arrow_table()
```

For large datasets, remember that materializing results in Python can increase memory consumption.

Choose the output representation based on the next processing step.

---

# 07. Advanced Python API

## 7.1 Parameterized Queries

A parameterized query separates SQL code from user-supplied values.

This is important for both security and correctness.

Bad:

```python
name = input("Enter name: ")

query = f"""
    SELECT *
    FROM students
    WHERE name = '{name}'
"""

con.execute(query)
```

This inserts user input directly into SQL.

An attacker may supply SQL syntax instead of an ordinary name.

This is called **SQL injection**.

Correct:

```python
name = input("Enter name: ")

con.execute(
    "SELECT * FROM students WHERE name = ?",
    [name]
)
```

The `?` is a parameter placeholder.

DuckDB binds the supplied value separately from the SQL syntax.

Named parameters are also supported in appropriate APIs.

**Important:** Parameters are for values, not arbitrary SQL identifiers such as table names or column names. Dynamic identifiers need separate validation and safe SQL construction.

---

## 7.2 Prepared Statements

A prepared statement is a SQL statement that is prepared for execution with parameters supplied separately.

It is useful when executing the same query repeatedly with different values.

```python
query = """
    SELECT *
    FROM sales
    WHERE customer_id = ?
"""

for customer_id in [101, 102, 103]:
    result = con.execute(
        query,
        [customer_id]
    ).fetchall()

    print(result)
```

Potential advantages:

- Safer parameter handling.
- Reduced repeated parsing and planning overhead in suitable workloads.
- Cleaner application code.

Do not assume prepared statements make every query faster.

Their benefits depend on query size, repetition, planning cost, and execution time.

---

## 7.3 Bulk Insertion

A naive approach inserts records one by one.

```python
for row in records:
    con.execute(
        "INSERT INTO students VALUES (?, ?)",
        row
    )
```

This can create unnecessary overhead when processing large datasets.

**Bulk insertion** means inserting many records through a more efficient operation.

Example:

```python
con.executemany(
    "INSERT INTO students VALUES (?, ?)",
    records
)
```

For large analytical ingestion, consider:

- Registering a DataFrame.
- Using DuckDB's `append` method.
- Using the Appender API.
- Reading the source file directly.

Choose based on data size, input format, and API overhead.

---

## 7.4 Appender API

The Appender API is designed for efficiently adding rows to a table.

An Appender buffers incoming values before flushing them into the database.

**Buffering** means temporarily collecting data in memory before writing it in a larger operation.

Example:

```python
import duckdb

con = duckdb.connect("analytics.duckdb")

con.execute("""
    CREATE TABLE people (
        id INTEGER,
        name VARCHAR
    )
""")

with con.appender("people") as appender:
    appender.append_row(1, "Aman")
    appender.append_row(2, "Riya")
    appender.append_row(3, "Karan")
```

When the `with` block exits successfully, the buffered rows are flushed.

If an exception leaves the block, buffered rows are discarded.

### Important Appender details

- An Appender belongs to a connection.
- It targets a particular table.
- Values are buffered.
- A row must supply the expected number of values in the correct column order.
- Constraints may be checked when buffered values are flushed.
- Flush errors must be handled.

The Appender is not a replacement for every ingestion method.

If you already have a large CSV or Parquet file, querying the file directly may be simpler and more efficient.

---

## 7.5 User-Defined Functions (UDFs)

A User-Defined Function is a function created by the application developer.

It allows custom logic to be called from SQL.

For example, suppose we want to classify student marks.

```python
def grade(marks):
    if marks >= 90:
        return "A"

    if marks >= 75:
        return "B"

    return "C"
```

Register it:

```python
con.create_function(
    "grade",
    grade
)
```

Use it in SQL:

```sql
SELECT
    name,
    marks,
    grade(marks) AS grade
FROM students;
```

### Scalar UDF

A scalar function returns one output value for each input row.

Example:

```text
Input: 90
Output: A
```

### Native Python UDF

A native Python UDF processes Python values through the Python execution interface.

This is convenient for custom Python logic but can involve significant overhead when called for many individual values.

### Arrow UDF

An Arrow UDF receives batches represented as PyArrow arrays.

A batch is a group of values processed together.

Example:

```python
import pyarrow as pa

def add_ten(values):
    return values + 10

con.create_function(
    "add_ten",
    add_ten,
    parameters=[int],
    return_type=int,
    type="arrow"
)
```

Then:

```sql
SELECT add_ten(20);
```

Arrow UDFs can be more efficient for suitable batch-oriented operations.

### Null handling

By default, DuckDB handles NULL inputs according to its default null-handling behavior.

If the Python function needs to inspect NULL values itself, configure the function's `null_handling` appropriately.

### Exception handling

A Python exception may cause the SQL query to fail.

DuckDB also provides an option to return NULL for certain UDF exceptions.

Use that behavior only when losing the individual result is acceptable.

### Side effects

A function has side effects if it changes something outside its returned value.

Examples:

- Writing a file.
- Modifying global state.
- Sending a network request.

Functions with side effects should be declared appropriately so the optimizer does not make invalid assumptions about repeated calls or evaluation order.

**Engineering rule:** Prefer built-in DuckDB SQL functions for ordinary transformations. Use UDFs when custom logic genuinely requires them.

---

# 08. Data Export & Interoperability

## 8.1 What is data export?

Data export means writing processed information into an external representation or storage location.

Examples:

- Exporting reports to CSV.
- Saving analytical results as Parquet.
- Producing JSON for APIs.
- Creating datasets for machine learning.

---

## 8.2 Exporting CSV

```sql
COPY (
    SELECT *
    FROM sales
)
TO 'sales_export.csv'
(HEADER, DELIMITER ',');
```

`COPY` is DuckDB's SQL command for copying data between database relations and external files.

### Why use CSV?

- Easy to inspect.
- Supported by many applications.
- Convenient for simple data exchange.

### Limitations

- No strong native schema metadata.
- Repeated data types must be inferred or supplied.
- Large analytical datasets may be less efficient than columnar alternatives.

---

## 8.3 Exporting Parquet

```sql
COPY (
    SELECT *
    FROM sales
)
TO 'sales_export.parquet'
(FORMAT PARQUET);
```

Parquet is especially useful for analytical data exchange.

Advantages:

- Columnar organization.
- Compression.
- Schema metadata.
- Efficient selective column reading.

### Compression

Compression reduces the number of bytes required to store data.

DuckDB supports configurable Parquet compression options.

The best choice depends on:

- Storage cost.
- CPU availability.
- Read performance.
- Write performance.
- Compatibility with downstream tools.

Do not assume that maximum compression always means maximum performance.

---

## 8.4 Exporting JSON

```sql
COPY (
    SELECT *
    FROM sales
)
TO 'sales.json'
(FORMAT JSON);
```

JSON is useful when the destination expects structured documents or API-compatible data.

Remember that JSON output may be larger and more expensive to parse than Parquet for analytical workloads.

---

## 8.5 Partitioned Parquet Datasets

A partitioned dataset stores data in multiple files organized by one or more column values.

For example:

```text
sales_data/
    year=2025/
        data_1.parquet
        data_2.parquet

    year=2026/
        data_1.parquet
        data_2.parquet
```

Why partition?

Suppose a query only needs 2026 data.

A partition-aware scan may avoid unrelated 2025 files.

Example:

```sql
COPY (
    SELECT
        *,
        YEAR(sale_date) AS sale_year
    FROM sales
)
TO 'sales_data'
(FORMAT PARQUET, PARTITION_BY (sale_year));
```

Partitioning should be designed carefully.

Too many tiny partitions can create:

- Excessive file counts.
- Metadata overhead.
- Inefficient query planning.
- Poor storage layout.

Partition on useful, commonly filtered attributes—not every available column.

---

# 09. Building ETL and ELT Pipelines

## 9.1 What is ETL?

ETL stands for:

- Extract.
- Transform.
- Load.

It describes a data integration process.

### Extract

Retrieve data from its source.

Examples:

- Read CSV.
- Download JSON.
- Query PostgreSQL.
- Fetch API records.

### Transform

Clean and reshape the data.

Examples:

- Remove duplicates.
- Convert types.
- Calculate revenue.
- Validate records.
- Join multiple datasets.

### Load

Write the transformed data into the destination.

---

## 9.2 What is ELT?

ELT stands for:

- Extract.
- Load.
- Transform.

The main difference is the order of operations.

In ETL, transformation happens before loading into the destination.

In ELT, raw data is first loaded into the target system, and transformation happens afterward.

DuckDB can support either pattern.

### ETL architecture

```text
Source
  |
  ▼
Extract
  |
  ▼
Transform
  |
  ▼
Load
  |
  ▼
Destination
```

### ELT architecture

```text
Source
  |
  ▼
Extract
  |
  ▼
Load Raw Data
  |
  ▼
Transform in DuckDB
  |
  ▼
Analytics Tables
```

---

## 9.3 Build a basic pipeline

Suppose we receive a file named:

```text
incoming_sales.csv
```

Our goal:

1. Read raw data.
2. Clean values.
3. Validate records.
4. Calculate revenue.
5. Remove duplicates.
6. Save the cleaned data as Parquet.

### Step 1: Read the source

```sql
CREATE OR REPLACE TABLE raw_sales AS
SELECT *
FROM read_csv_auto('incoming_sales.csv');
```

### Step 2: Standardize values

```sql
CREATE OR REPLACE TABLE standardized_sales AS
SELECT
    TRY_CAST(sale_id AS INTEGER) AS sale_id,
    TRY_CAST(customer_id AS INTEGER) AS customer_id,
    TRIM(product) AS product,
    LOWER(TRIM(category)) AS category,
    TRY_CAST(quantity AS INTEGER) AS quantity,
    TRY_CAST(price AS DECIMAL(10, 2)) AS price,
    TRY_CAST(sale_date AS DATE) AS sale_date
FROM raw_sales;
```

### Step 3: Validate

```sql
CREATE OR REPLACE TABLE valid_sales AS
SELECT *
FROM standardized_sales
WHERE
    sale_id IS NOT NULL
    AND customer_id IS NOT NULL
    AND quantity > 0
    AND price >= 0
    AND sale_date IS NOT NULL;
```

### Step 4: Remove duplicates

```sql
CREATE OR REPLACE TABLE clean_sales AS
SELECT *
FROM (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY sale_id
            ORDER BY sale_date DESC
        ) AS row_number
    FROM valid_sales
)
WHERE row_number = 1;
```

This assumes `sale_id` identifies one business event and that the selected ordering is an appropriate rule for resolving duplicates.

### Step 5: Add calculated fields

```sql
CREATE OR REPLACE TABLE analytics_sales AS
SELECT
    *,
    quantity * price AS revenue
FROM clean_sales;
```

### Step 6: Export

```sql
COPY analytics_sales
TO 'analytics_sales.parquet'
(FORMAT PARQUET);
```

We have now created a basic analytical pipeline.

---

## 9.4 Idempotency

Idempotency means that repeating an operation produces the same intended final state as performing it once.

This property is extremely important in data engineering.

Imagine a scheduled pipeline fails after writing half its output.

You restart it.

If restarting duplicates records, the pipeline is unsafe.

A simple full-refresh pattern:

```sql
CREATE OR REPLACE TABLE analytics_sales AS
SELECT ...
FROM source_data;
```

This replaces the target table's contents with the newly computed result.

However, full refreshes are not always appropriate.

For larger incremental datasets, use a reliable key-based strategy.

### Incremental processing

Incremental processing means processing only newly arrived or changed records rather than rebuilding the entire dataset.

Common approaches:

- Watermarks.
- Change timestamps.
- Unique business keys.
- Batch identifiers.
- Source change logs.

A **watermark** is a recorded progress boundary, such as the latest successfully processed timestamp.

Example:

```text
Last processed timestamp:
2026-12-20 23:59:59
```

The next run retrieves records after that boundary.

But timestamps alone can be dangerous.

Late-arriving data, clock differences, and corrections to older records may be missed.

A production pipeline may use overlapping time windows and deduplication to improve reliability.

---

## 9.5 Pipeline Checkpoints

A checkpoint records a successfully completed stage or progress boundary.

Example:

```text
Batch 001 → Extracted
Batch 001 → Validated
Batch 001 → Loaded
```

If a failure occurs, the pipeline can identify the last successful stage.

A checkpoint is not automatically equivalent to a DuckDB storage checkpoint.

Here, we are discussing application-level pipeline progress.

These are two different concepts:

- **Application checkpoint:** records workflow progress.
- **Database checkpoint:** synchronizes database storage state, including WAL contents, to the database file.

Do not confuse them.

---

# 10. Performance Engineering

## 10.1 Why performance engineering?

A query that works on 100 rows may behave very differently on 100 million rows.

Performance engineering is the practice of measuring, understanding, and improving execution cost.

The goal is not to make SQL look clever.

The goal is to make the workload efficient while preserving correctness.

---

## 10.2 Query Profiling

Profiling means measuring how a query executes and where its time or resources are spent.

DuckDB provides:

```sql
EXPLAIN
SELECT *
FROM sales
WHERE category = 'Electronics';
```

`EXPLAIN` displays the planned physical operators without executing the query.

A physical operator is a specific execution operation, such as a table scan, filter, join, or aggregate.

### EXPLAIN ANALYZE

```sql
EXPLAIN ANALYZE
SELECT
    category,
    SUM(quantity * price)
FROM sales
GROUP BY category;
```

`EXPLAIN ANALYZE` executes the query and reports profiling information.

It can reveal:

- Operator structure.
- Actual cardinalities.
- Timing information.
- Rows processed.
- Execution bottlenecks.

**Cardinality** means the number of rows produced or processed by an operation.

Example:

```text
TABLE SCAN
    1,000,000 rows
        |
        ▼
FILTER
    100,000 rows
        |
        ▼
AGGREGATE
    20 rows
```

The filter reduces the number of rows passed to the aggregation.

### Estimated versus actual cardinality

An estimated cardinality is the optimizer's prediction of how many rows an operation will produce.

Actual cardinality is what the operation really produces.

Large differences may indicate that the optimizer has inaccurate information about the data distribution.

### Wall-clock time versus CPU time

Wall-clock time is the actual elapsed time experienced by the user.

CPU time measures processor time consumed by computation.

With parallel execution, the sum of operator CPU times can exceed wall-clock time because multiple threads may run simultaneously.

---

## 10.3 Predicate Pushdown

A predicate is a condition used to filter records.

Example:

```sql
WHERE category = 'Electronics'
```

Predicate pushdown means moving a filter closer to the data source so unnecessary rows can be eliminated earlier.

Consider:

```sql
SELECT *
FROM read_parquet('sales.parquet')
WHERE category = 'Electronics';
```

DuckDB may push the filter into the Parquet scan.

This can reduce unnecessary data reading and processing.

### Why is it useful?

Suppose:

```text
Total dataset: 10 million rows
Matching rows: 100,000
```

Processing only relevant data can be much cheaper than carrying all 10 million rows through the pipeline.

The actual benefit depends on file layout, available statistics, predicate selectivity, and the storage source.

---

## 10.4 Projection Pushdown

Projection means selecting particular columns.

Projection pushdown means requesting only the necessary columns from the data source.

Example:

```sql
SELECT
    customer_id,
    revenue
FROM read_parquet('sales.parquet');
```

If the source is columnar, DuckDB may avoid reading unrelated columns.

This is one reason Parquet is so useful for analytics.

---

## 10.5 Join Optimization

A JOIN combines related records from two relations.

Example:

```sql
SELECT *
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id;
```

The optimizer decides how to execute the join.

Common physical join algorithms include:

### Hash Join

A hash join uses a hash table to match join keys.

A hash table is a data structure that maps keys to locations or values using a hash function.

Conceptually:

1. Build a hash table from one input.
2. Scan the other input.
3. Look up matching keys.
4. Produce matching rows.

Hash joins are common for equality joins.

### Nested Loop Join

A nested loop join compares records from one input against records from another.

Conceptually:

```text
For every row in A:
    For every row in B:
        Compare join condition
```

This can become expensive for large inputs.

However, nested loop joins are useful for certain non-equality joins or small inputs.

### Merge Join

A merge join processes sorted inputs by advancing through their keys.

It can be effective when the inputs are already sorted or sorting is otherwise worthwhile.

Do not assume one algorithm is always best. The optimizer chooses based on the query and available information.

---

## 10.6 Join Cardinality Explosion

Imagine:

```text
Table A: 1,000 rows
Table B: 1,000 rows
```

If every row in A matches every row in B, the result contains:

```text
1,000 × 1,000 = 1,000,000 rows
```

This is a many-to-many relationship.

A join can unexpectedly multiply records when keys are not unique.

Before optimizing a slow join, verify that the join condition represents the intended relationship.

---

## 10.7 Memory Tuning

DuckDB uses memory for:

- Query execution.
- Sorting.
- Hash tables.
- Aggregation.
- Caching.
- Intermediate data.

You can configure a memory limit:

```sql
SET memory_limit = '4GB';
```

This controls DuckDB's managed memory limit, not necessarily every byte consumed by the complete process.

Python objects, native libraries, operating-system memory, and other components also use RAM.

### Temporary directory

When an operation needs more memory than available, DuckDB may spill intermediate data to disk.

Spilling means writing temporary intermediate results to storage rather than keeping everything in RAM.

Configure the temporary directory:

```sql
SET temp_directory = '/tmp/duckdb_temp';
```

The directory must exist or be usable by the process.

### Why does spilling matter?

Imagine sorting 100 million records.

The complete sorting state may not fit in memory.

Spilling allows DuckDB to process larger workloads using disk-backed temporary data.

However, disk access is generally slower than RAM access.

Avoid unnecessary spilling by choosing sensible workload sizes and settings.

---

## 10.8 Thread Tuning

DuckDB can execute operations using multiple threads.

Set the number of threads:

```sql
SET threads = 4;
```

More threads can improve performance when the workload has enough parallel work.

But more threads do not always mean faster execution.

Reasons include:

- CPU core limits.
- Memory bandwidth.
- Disk throughput.
- Network bottlenecks.
- Synchronization overhead.
- Small workloads that cannot benefit from parallelism.

Measure performance on the actual hardware.

---

## 10.9 Benchmarking

A benchmark is a repeatable measurement used to compare performance.

A useful benchmark controls:

- Input dataset.
- Query.
- Hardware.
- Software version.
- Configuration.
- Warm-up behavior.
- Number of repetitions.

Example:

```sql
EXPLAIN ANALYZE
SELECT
    category,
    SUM(quantity * price)
FROM sales
GROUP BY category;
```

Repeat the test under controlled conditions.

Do not compare two results when one run uses cached data and the other reads everything from storage without acknowledging the difference.

### Benchmark correctness

A faster query is not better if it produces incorrect results.

Always verify:

1. Output correctness.
2. Row counts.
3. NULL handling.
4. Duplicate behavior.
5. Numeric precision.
6. Performance.

---

# 11. Advanced Execution Patterns

## 11.1 Materialization

Materialization means producing and storing an intermediate result rather than only describing it as part of a larger computation.

Example:

```sql
CREATE TEMP TABLE high_value_sales AS
SELECT *
FROM sales
WHERE quantity * price > 10000;
```

This creates a temporary table.

Why materialize?

- Reuse the result several times.
- Separate complex pipeline stages.
- Inspect intermediate results.
- Avoid repeating expensive computation when appropriate.

But materialization consumes resources and may add storage I/O.

A CTE and a materialized table are not the same thing.

A CTE is a named query expression. A temporary table is a stored relation.

---

## 11.2 Pipelining

Pipelining means passing rows or vectors from one execution operator to another without necessarily writing every intermediate result to persistent storage.

Example:

```text
Table Scan
    |
    ▼
Filter
    |
    ▼
Projection
    |
    ▼
Output
```

The filter can consume data from the scan and pass qualifying data to the projection.

This avoids unnecessary intermediate storage.

### Blocking operators

A blocking operator needs substantial input before it can produce its final output.

Examples commonly include:

- Sorting.
- Many forms of aggregation.
- Hash-join build phases.
- Window functions.

Why?

A sort generally needs to know how records compare across the complete input.

A global aggregate may need to combine information from all input records.

DuckDB supports larger-than-memory processing for several important blocking operations, but some combinations and complex aggregate states may still exceed available memory.

---

## 11.3 Table Functions

A table function returns a relation—a set of rows and columns.

Example:

```sql
SELECT *
FROM read_csv_auto('students.csv');
```

Here, `read_csv_auto` behaves as a table function.

Another example:

```sql
SELECT *
FROM range(10);
```

`range` generates a sequence of values.

Table functions allow external or generated data to participate directly in SQL queries.

They are a powerful extension point for database systems.

---

## 11.4 Macros

A SQL macro is a reusable SQL expression or query template.

It helps avoid repeating the same SQL logic.

Example:

```sql
CREATE MACRO double_value(x) AS x * 2;
```

Use it:

```sql
SELECT double_value(10);
```

Result:

```text
20
```

A table macro can produce a relation.

Example:

```sql
CREATE MACRO high_value_sales(minimum_amount) AS TABLE
    SELECT *
    FROM sales
    WHERE quantity * price > minimum_amount;
```

Use:

```sql
SELECT *
FROM high_value_sales(10000);
```

Macros are useful for reusable SQL logic.

They are not identical to Python UDFs:

- SQL macros expand SQL expressions or queries.
- Python UDFs call application-defined Python logic.

---

# 12. Transactions and Reliability Engineering

## 12.1 Why transactions matter in pipelines

Imagine importing 10,000 records.

The first 5,000 are inserted successfully.

Then the pipeline fails.

Should the database keep the first 5,000 rows or roll back the entire operation?

That is a transaction-management decision.

A transaction groups database operations into a unit of work.

---

## 12.2 BEGIN, COMMIT, ROLLBACK

```sql
BEGIN TRANSACTION;

INSERT INTO students VALUES
(1, 'Aman'),
(2, 'Riya');

COMMIT;
```

`BEGIN TRANSACTION` starts the transaction.

`COMMIT` makes the transaction's changes permanent according to the database's transaction and durability guarantees.

If something goes wrong:

```sql
BEGIN TRANSACTION;

INSERT INTO students VALUES (3, 'Karan');

ROLLBACK;
```

`ROLLBACK` cancels the uncommitted changes in the transaction.

### Atomicity

Atomicity means a transaction behaves as an all-or-nothing unit.

Either the transaction commits successfully, or its uncommitted changes are rolled back.

### Consistency

Consistency means transactions preserve the database's declared integrity rules.

For example, primary-key and check constraints must remain satisfied.

### Isolation

Isolation controls how concurrent transactions interact.

### Durability

Durability means committed changes survive the failures covered by the database's durability guarantees.

Together, these properties form ACID.

---

## 12.3 Atomic Pipeline Design

A safer pipeline separates data preparation from final publication.

Conceptual flow:

```text
Incoming Data
      |
      ▼
Temporary Staging
      |
      ▼
Validation
      |
      ▼
Transaction
      |
      ▼
Publish Final Data
```

Example:

```sql
CREATE TEMP TABLE staged_sales AS
SELECT *
FROM read_csv_auto('incoming_sales.csv');

BEGIN TRANSACTION;

CREATE OR REPLACE TABLE final_sales AS
SELECT *
FROM staged_sales
WHERE
    sale_id IS NOT NULL
    AND quantity > 0;

COMMIT;
```

If a statement fails, handle the transaction appropriately.

For application code, use explicit exception handling and ensure that failed transactions are rolled back before the connection is reused.

A transaction cannot automatically undo external actions such as sending an email or uploading a file to another service.

This is why distributed workflows need additional reliability strategies.

---

## 12.4 Retry Safety

A retry occurs when an operation is attempted again after failure.

A retry is safe only when repeating the operation does not create unintended side effects.

Consider:

```sql
INSERT INTO sales
SELECT *
FROM incoming_sales;
```

If this operation is repeated without deduplication, it may duplicate records.

Safer approaches may include:

- Unique business identifiers.
- Validation before insertion.
- Replacing a complete output table.
- Tracking processed batch IDs.
- Upsert logic where supported and appropriate.

A retry-safe design is a major production-engineering skill.

---

# 13. Concurrency Engineering

## 13.1 What is concurrency?

Concurrency means multiple operations make progress during overlapping periods.

Example:

```text
Thread A → Query customer data
Thread B → Query product data
Thread C → Query revenue
```

DuckDB supports parallel execution within queries and concurrent operations within a process.

But concurrency has boundaries.

---

## 13.2 Connections and Threads

A connection is an interface to a database instance.

A thread is an independent execution path inside a process.

A single connection cannot safely execute simultaneous calls from multiple threads without respecting the API's usage rules.

In Python, a connection call made while that connection is busy may raise a resource-in-use error.

A separate cursor creates a separate connection context for the same database instance.

Example:

```python
import duckdb
from concurrent.futures import ThreadPoolExecutor

con = duckdb.connect("analytics.duckdb")

def run_query():
    cursor = con.cursor()

    try:
        return cursor.execute("""
            SELECT COUNT(*)
            FROM sales
        """).fetchone()
    finally:
        cursor.close()

with ThreadPoolExecutor(max_workers=4) as executor:
    results = list(
        executor.map(
            lambda _: run_query(),
            range(4)
        )
    )

print(results)

con.close()
```

The example gives each task its own cursor.

A cursor has its own transaction and session settings, while global database settings remain shared.

---

## 13.3 Threads versus Processes

A process is an independently running program with its own memory space.

A thread runs inside a process and shares that process's memory.

This distinction matters greatly for DuckDB.

### Multiple threads in one process

DuckDB supports concurrent work through separate connections or cursors, using its transaction and concurrency mechanisms.

Conflicting writes can still fail.

### Multiple processes accessing one native database file

The ordinary native DuckDB file is not designed for unrestricted concurrent read-write access from multiple independent processes.

For multi-process access, use supported read-only access patterns or an architecture designed for multiple clients and writers.

Examples include:

- A DuckDB server-style deployment using Quack.
- DuckLake with a suitable catalog and storage setup.

Do not simply open the same writable DuckDB file from multiple unrelated processes and assume that it behaves like a network database server.

---

## 13.4 Optimistic Concurrency Control

Optimistic concurrency control assumes that conflicts are relatively uncommon.

Instead of locking every record for the entire duration of a transaction, the database detects conflicting changes.

A conflict occurs when concurrent transactions attempt incompatible modifications.

Example:

```text
Transaction A reads row 10
Transaction B reads row 10

Transaction A updates row 10
Transaction B updates row 10

Both attempt to commit
```

The database must prevent an invalid final state.

One transaction may fail with a write conflict.

The application must then decide whether to retry.

**Important:** Appending new rows generally has different conflict behavior from updating the same existing rows. Do not assume every concurrent write operation conflicts in the same way.

---

# 14. Extensions and Custom Functionality

## 14.1 What is an extension?

An extension is a separately packaged component that adds functionality to DuckDB.

Examples include:

- Additional file formats.
- Database connectors.
- Spatial functionality.
- Cryptographic functions.
- Specialized data-processing features.

Extensions make DuckDB modular.

Instead of including every possible capability in the core engine, DuckDB can load additional functionality when needed.

---

## 14.2 Install and Load

Example:

```sql
INSTALL spatial;
LOAD spatial;
```

`INSTALL` obtains the extension.

`LOAD` makes it available to the current DuckDB database instance.

Some core extensions can be installed or loaded automatically when a feature is first used.

### Python example

```python
import duckdb

con = duckdb.connect()

con.install_extension("spatial")
con.load_extension("spatial")
```

The exact availability of extensions depends on the DuckDB version, platform, and distribution.

---

## 14.3 Why extensions matter

Suppose you need geospatial analysis.

Geospatial data represents locations and shapes on Earth.

Examples:

- Coordinates.
- Roads.
- Cities.
- Boundaries.
- Geographic polygons.

The Spatial extension provides additional geospatial capabilities.

This allows DuckDB to participate in workflows that would otherwise require a separate specialized processing tool.

---

## 14.4 Extension Security

An extension is executable code.

Installing an untrusted extension can introduce security risks.

A malicious extension could potentially:

- Read sensitive files.
- Access application resources.
- Execute unwanted operations.
- Compromise the application process.

Engineering practices:

1. Use trusted extension sources.
2. Avoid unsigned extensions unless there is a justified and reviewed reason.
3. Restrict file and network permissions.
4. Keep dependencies updated.
5. Audit extensions used in production.

Never load unknown native code just because a tutorial says it is cool. 😭

---

# 15. Connecting External Database Systems

## 15.1 Why connect databases?

Organizations often store data in multiple systems.

For example:

```text
PostgreSQL → Customer Data
MySQL      → Application Data
SQLite     → Local Application Data
Parquet    → Historical Analytics
```

An analytical application may need to combine information from several sources.

DuckDB can connect to supported external databases and query or import their data.

---

## 15.2 PostgreSQL Integration

PostgreSQL is a relational database management system commonly used for transactional applications.

DuckDB provides a PostgreSQL extension.

A typical workflow:

```sql
INSTALL postgres;
LOAD postgres;
```

Then attach a PostgreSQL database using the supported connection configuration.

Conceptually:

```sql
ATTACH 'dbname=application_db host=localhost'
AS pg_db (TYPE POSTGRES);
```

You can then access supported attached database objects through the attached catalog.

The exact connection string, authentication, and available operations depend on the environment and extension version.

### Why is this useful?

Suppose customer transactions are stored in PostgreSQL, but you need to analyze a large Parquet archive.

DuckDB can bring both sources into an analytical query workflow.

---

## 15.3 SQLite Integration

SQLite is an embedded relational database.

DuckDB can use its SQLite extension to interact with SQLite databases.

This is useful for:

- Local application data.
- Small embedded databases.
- Importing existing SQLite datasets.
- Combining local records with analytical files.

Do not confuse SQLite and DuckDB.

SQLite is commonly used for transactional application workloads.

DuckDB is designed primarily for analytical workloads.

They have different design priorities.

---

## 15.4 Remote Data Access

DuckDB can work with data stored outside the local machine.

Examples include:

- HTTP endpoints.
- Amazon S3.
- Azure storage.
- Google Cloud Storage.

The HTTPFS extension provides functionality for accessing remote filesystems and HTTP resources.

Typical workflow:

```sql
INSTALL httpfs;
LOAD httpfs;
```

Then query a supported remote object using the appropriate URI and authentication configuration.

Example URI shape:

```text
s3://bucket-name/path/file.parquet
```

Remote access introduces additional engineering concerns:

- Authentication.
- Network latency.
- Retry behavior.
- Object permissions.
- Network reliability.
- Request costs.
- Credential management.

A local Parquet scan and a remote Parquet scan may have very different performance characteristics.

---

# 16. Lakehouse Engineering

## 16.1 What is a Data Lake?

A data lake is a storage environment that holds large amounts of data in its original or processed formats.

It may contain:

- CSV.
- JSON.
- Parquet.
- Images.
- Logs.
- Other files.

Object storage is commonly used for this purpose.

An object is a stored data item identified through a storage key rather than a conventional local filesystem path.

Examples include objects stored in Amazon S3.

---

## 16.2 What is a Data Warehouse?

A data warehouse is a system designed to organize and serve structured data for reporting and analytical workloads.

A traditional warehouse commonly provides:

- Structured tables.
- SQL querying.
- Schema management.
- Data governance.
- Transactional or analytical guarantees depending on the system.

---

## 16.3 What is a Lakehouse?

A lakehouse combines aspects of data lakes and data warehouses.

It aims to preserve flexible, relatively open data storage while providing table-level management and reliability features.

Typical lakehouse capabilities include:

- Schema metadata.
- Transaction support.
- Snapshot management.
- Consistent reads.
- Data versioning.
- Table-level organization.

---

## 16.4 DuckLake

DuckLake is an open lakehouse table format designed to work with DuckDB.

Its design separates:

- Data storage.
- Table metadata and catalog management.

A catalog is a system that stores information about tables, schemas, snapshots, and other logical database objects.

DuckLake can use object storage for data files and a supported catalog backend for metadata.

Why is that useful?

Because managing a collection of Parquet files manually becomes difficult when several applications need consistent table-level information.

DuckLake provides a more structured way to manage analytical tables.

### Important distinction

A folder containing Parquet files is not automatically a fully managed lakehouse table.

A lakehouse format adds metadata and table-management semantics beyond simply storing files.

---

## 16.5 Apache Iceberg

Apache Iceberg is an open table format for large analytical datasets.

It provides table metadata and snapshot-based management over data files.

A snapshot is a consistent representation of a table at a particular point in its history.

This supports capabilities such as:

- Historical snapshots.
- Schema evolution.
- Partition evolution.
- Consistent table reads.

DuckDB can work with supported Iceberg workflows through its available integration capabilities.

---

## 16.6 Delta Lake

Delta Lake is an open table format that adds transaction-log-based management to data stored in files.

Its transaction log records changes and table metadata.

This enables table operations that are more reliable than simply writing unrelated files into a folder.

DuckDB's Delta Lake capabilities depend on the current integration and version.

Always verify supported read/write operations before designing a production pipeline around a particular format.

---

## 16.7 When should we choose what?

| Requirement | Possible Choice |
|---|---|
| Local analytical database | DuckDB native database |
| Simple analytical file storage | Parquet |
| Open table format with snapshots | Iceberg |
| Delta transaction-log ecosystem | Delta Lake |
| DuckDB-oriented lakehouse workflows | DuckLake |
| Multiple clients accessing DuckDB | Suitable server-style or catalog-backed architecture |

The best choice depends on the required concurrency model, governance, storage, ecosystem, and operational constraints.

---

# 17. Security Engineering

## 17.1 SQL Injection

SQL injection occurs when untrusted input is interpreted as SQL syntax.

Bad:

```python
username = input("Username: ")

query = (
    "SELECT * FROM users "
    + "WHERE username = '"
    + username
    + "'"
)
```

An attacker may enter text designed to alter the SQL statement.

Correct:

```python
con.execute(
    "SELECT * FROM users WHERE username = ?",
    [username]
)
```

Use parameterized queries.

---

## 17.2 File Access Security

DuckDB can read and write external files.

This is powerful, but it creates a security responsibility.

Suppose an application accepts a user-supplied file path.

A malicious user might attempt to access files outside the intended directory.

This is a path traversal risk.

Example of a suspicious path:

```text
../../private/secrets.txt
```

Do not accept arbitrary file paths from untrusted users.

Instead:

- Restrict allowed directories.
- Validate paths.
- Use application-controlled file locations.
- Apply operating-system permissions.
- Avoid exposing arbitrary file-reading SQL.

---

## 17.3 Secrets Management

A secret is sensitive information used to authenticate or authorize access.

Examples:

- Database passwords.
- API keys.
- Cloud access keys.
- Tokens.

Never hard-code secrets into source code.

Bad:

```python
password = "my_super_secret_password"
```

Better:

```python
import os

password = os.environ["DATABASE_PASSWORD"]
```

Environment variables are one option, but production systems may use dedicated secret-management services.

Never print credentials in logs or commit them to GitHub.

---

## 17.4 Least Privilege

The principle of least privilege means giving a component only the permissions it needs.

For example:

An analytics process that only reads source data should not automatically receive permission to modify or delete source files.

Use:

- Read-only access where appropriate.
- Restricted directories.
- Limited cloud credentials.
- Separate development and production environments.

---

# 18. Testing Data Systems

## 18.1 Why test data pipelines?

A pipeline can execute without errors and still produce incorrect data.

For example:

- Revenue is calculated incorrectly.
- Duplicates are introduced.
- NULL values are silently lost.
- A join multiplies rows.
- A date conversion changes the meaning of a record.

Testing checks whether the output matches expected behavior.

---

## 18.2 Unit Testing

A unit test checks a small piece of functionality independently.

Example:

```python
def calculate_revenue(quantity, price):
    return quantity * price
```

Test:

```python
def test_calculate_revenue():
    assert calculate_revenue(2, 100) == 200
```

A unit test should be small and focused.

---

## 18.3 SQL Integration Testing

An integration test checks whether multiple components work together.

Example:

```python
import duckdb

def test_sales_query():
    con = duckdb.connect(":memory:")

    con.execute("""
        CREATE TABLE sales (
            quantity INTEGER,
            price INTEGER
        )
    """)

    con.execute("""
        INSERT INTO sales VALUES
        (2, 100),
        (3, 200)
    """)

    result = con.execute("""
        SELECT SUM(quantity * price)
        FROM sales
    """).fetchone()[0]

    assert result == 800

    con.close()
```

This checks:

- Table creation.
- Data insertion.
- SQL execution.
- Aggregate correctness.

---

## 18.4 Data Quality Testing

Data quality testing checks whether data satisfies expected properties.

Example:

```sql
SELECT COUNT(*)
FROM sales
WHERE sale_id IS NULL;
```

Expected result:

```text
0
```

Check duplicate IDs:

```sql
SELECT
    sale_id,
    COUNT(*) AS occurrences
FROM sales
GROUP BY sale_id
HAVING COUNT(*) > 1;
```

Check invalid revenue:

```sql
SELECT *
FROM sales
WHERE quantity < 0
   OR price < 0;
```

---

## 18.5 Regression Testing

Regression testing checks whether a change breaks previously correct behavior.

Suppose you optimize a query.

Before deploying the change, compare its output with the previous implementation.

A performance improvement must not silently change business results.

---

# 19. Production Engineering

## 19.1 Development versus Production

Development is the environment where engineers write and test software.

Production is the environment where the software performs real work for users or business processes.

A development script might simply read a CSV and print a report.

A production pipeline must also handle:

- Missing input files.
- Invalid records.
- Disk-space problems.
- Permission errors.
- Unexpected schema changes.
- Partial failures.
- Retry behavior.
- Monitoring.
- Data correctness.

---

## 19.2 Logging

Logging means recording meaningful events about application execution.

Example:

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

logging.info("Starting sales pipeline")
```

Useful pipeline logs:

```text
Pipeline started
Source file discovered
Rows read: 100000
Invalid rows: 25
Duplicates removed: 120
Output rows: 99855
Pipeline completed
```

Do not log sensitive personal data or credentials.

---

## 19.3 Error Handling

Errors are expected in real systems.

Example:

```python
import duckdb
import logging

logging.basicConfig(level=logging.INFO)

con = duckdb.connect("analytics.duckdb")

try:
    con.execute("""
        SELECT *
        FROM read_csv_auto('incoming_sales.csv')
    """)

    logging.info("Data loaded successfully")

except duckdb.Error:
    logging.exception("DuckDB operation failed")
    raise

finally:
    con.close()
```

`try` contains the operation that may fail.

`except` handles the exception.

`logging.exception` records the exception information and stack trace.

`finally` executes cleanup logic whether the operation succeeds or fails.

---

## 19.4 Monitoring

Monitoring means observing the health and behavior of a running system.

Useful metrics include:

- Pipeline duration.
- Rows processed.
- Failed records.
- Memory usage.
- Disk usage.
- Query latency.
- Export size.
- Error rate.

A monitoring system should answer:

1. Is the pipeline running?
2. Is it producing correct outputs?
3. Is it becoming slower?
4. Is it failing repeatedly?
5. Is it approaching resource limits?

---

## 19.5 Backup and Recovery

A backup is a recoverable copy of data.

Recovery is the process of restoring data or service after a failure.

For DuckDB systems, do not assume that copying an actively modified database file is always a safe backup procedure.

Use an appropriate backup or export procedure for the deployment model.

For file-based analytical workflows, a backup strategy might include:

- Database backups.
- Parquet exports.
- Source-data retention.
- Versioned object storage.
- Recovery testing.

A backup that has never been tested is merely a hopeful file. 😭

---

# 20. Complete Practical Project
## 🚀 Project: Student Analytics Intelligence Platform

Now we combine the concepts.

We will build a small analytical platform using:

- Python.
- DuckDB.
- SQL.
- CSV.
- Parquet.
- Pandas.
- Data validation.
- Window functions.
- Query profiling.

### Project objective

Build a system that can:

1. Import student records.
2. Clean invalid data.
3. Detect duplicates.
4. Calculate academic performance.
5. Rank students.
6. Analyze subject-level performance.
7. Export reports.
8. Profile analytical queries.

---

## 20.1 Project Structure

```text
student-analytics/
│
├── data/
│   ├── raw/
│   │   └── students.csv
│   │
│   └── processed/
│
├── reports/
│
├── src/
│   ├── database.py
│   ├── ingestion.py
│   ├── cleaning.py
│   ├── analytics.py
│   └── main.py
│
├── tests/
│   └── test_analytics.py
│
├── requirements.txt
└── README.md
```

### Why separate files?

This is called modular design.

Modular design divides a program into smaller components with clear responsibilities.

- `database.py`: database connection.
- `ingestion.py`: reading source data.
- `cleaning.py`: data preparation.
- `analytics.py`: SQL analysis.
- `main.py`: application entry point.
- `tests/`: automated verification.

This makes the application easier to understand, test, and maintain.

---

## 20.2 Install Dependencies

```bash
pip install duckdb pandas pyarrow pytest
```

`pytest` is a Python testing framework.

Create:

```text
requirements.txt
```

Add:

```text
duckdb
pandas
pyarrow
pytest
```

For reproducible production environments, pin tested dependency versions instead of relying indefinitely on unconstrained latest versions.

---

## 20.3 Create Sample Dataset

Create:

```text
data/raw/students.csv
```

```csv
student_id,name,subject,marks,semester
1,Aman,DBMS,92,3
2,Riya,DBMS,88,3
3,Karan,DBMS,95,3
4,Meera,DBMS,78,3
1,Aman,Python,90,3
2,Riya,Python,85,3
3,Karan,Python,96,3
4,Meera,Python,82,3
```

---

## 20.4 Database Connection

`src/database.py`

```python
import duckdb

def get_connection():
    return duckdb.connect(
        "student_analytics.duckdb"
    )
```

This function creates a connection to the project's persistent database.

---

## 20.5 Ingestion

`src/ingestion.py`

```python
from database import get_connection

def ingest_students():
    con = get_connection()

    try:
        con.execute("""
            CREATE OR REPLACE TABLE raw_students AS
            SELECT *
            FROM read_csv_auto(
                'data/raw/students.csv'
            )
        """)

        count = con.execute("""
            SELECT COUNT(*)
            FROM raw_students
        """).fetchone()[0]

        print(f"Imported records: {count}")

    finally:
        con.close()
```

---

## 20.6 Cleaning

`src/cleaning.py`

```python
from database import get_connection

def clean_students():
    con = get_connection()

    try:
        con.execute("""
            CREATE OR REPLACE TABLE clean_students AS
            SELECT
                TRY_CAST(student_id AS INTEGER)
                    AS student_id,

                TRIM(name) AS name,

                TRIM(subject) AS subject,

                TRY_CAST(marks AS INTEGER)
                    AS marks,

                TRY_CAST(semester AS INTEGER)
                    AS semester

            FROM raw_students
        """)

        con.execute("""
            CREATE OR REPLACE TABLE valid_students AS
            SELECT *
            FROM clean_students
            WHERE
                student_id IS NOT NULL
                AND name IS NOT NULL
                AND marks BETWEEN 0 AND 100
                AND semester IS NOT NULL
        """)

    finally:
        con.close()
```

---

## 20.7 Analytical Queries

`src/analytics.py`

```python
from database import get_connection

def analyze_students():
    con = get_connection()

    try:
        result = con.execute("""
            SELECT
                student_id,
                name,
                AVG(marks) AS average_marks,

                RANK() OVER (
                    ORDER BY AVG(marks) DESC
                ) AS ranking

            FROM valid_students

            GROUP BY
                student_id,
                name

            ORDER BY ranking
        """)

        return result.fetchall()

    finally:
        con.close()
```

This calculates the average marks for each student and ranks them.

---

## 20.8 Export Report

Add to `analytics.py`:

```python
def export_report():
    con = get_connection()

    try:
        con.execute("""
            COPY (
                SELECT
                    student_id,
                    name,
                    AVG(marks) AS average_marks

                FROM valid_students

                GROUP BY student_id, name

                ORDER BY average_marks DESC
            )

            TO 'reports/student_report.parquet'
            (FORMAT PARQUET)
        """)

    finally:
        con.close()
```

This produces a Parquet report.

---

## 20.9 Main Application

`src/main.py`

```python
from ingestion import ingest_students
from cleaning import clean_students
from analytics import analyze_students, export_report

def main():
    print("Starting Student Analytics Platform")

    ingest_students()

    print("Cleaning data...")
    clean_students()

    print("Analyzing performance...")
    result = analyze_students()

    for row in result:
        print(row)

    print("Exporting report...")
    export_report()

    print("Pipeline completed successfully!")

if __name__ == "__main__":
    main()
```

Run:

```bash
python src/main.py
```

Make sure the required directories exist and that imports are configured for your project layout. A package-based structure with `__init__.py` files and module execution is preferable as the project grows.

---

## 20.10 Test the Application

Create:

`tests/test_analytics.py`

```python
import duckdb

def test_student_average():
    con = duckdb.connect(":memory:")

    con.execute("""
        CREATE TABLE marks (
            student_id INTEGER,
            marks INTEGER
        )
    """)

    con.execute("""
        INSERT INTO marks VALUES
        (1, 90),
        (1, 80),
        (2, 70)
    """)

    result = con.execute("""
        SELECT
            student_id,
            AVG(marks)
        FROM marks
        GROUP BY student_id
        ORDER BY student_id
    """).fetchall()

    assert result == [
        (1, 85.0),
        (2, 70.0)
    ]

    con.close()
```

Run:

```bash
pytest -v
```

If the test passes, the expected aggregation behavior is verified.

---

# 21. Industry Engineering Scenarios

## Scenario 1: E-commerce Analytics

**Problem:** An online store generates millions of transaction records.

**Requirement:** Calculate daily revenue, product rankings, and customer behavior.

**Possible solution:**

- Store analytical data in Parquet.
- Query it with DuckDB.
- Use window functions for rankings.
- Use partitioning for date-based data.
- Profile slow queries.

---

## Scenario 2: Machine Learning Dataset Preparation

**Problem:** A machine learning model needs a clean dataset assembled from multiple files.

**Requirement:** Join, filter, clean, and export features.

**Possible solution:**

- Read CSV and Parquet.
- Validate input schemas.
- Use SQL joins and transformations.
- Export the final dataset to Parquet or Arrow.
- Pass the data to the machine-learning workflow.

---

## Scenario 3: Log Analytics

**Problem:** A service produces millions of application log records.

**Requirement:** Find error frequencies and identify the most problematic services.

**Possible solution:**

- Ingest structured JSON logs.
- Extract timestamps and severity.
- Group errors by service.
- Use window functions for trends.
- Export daily summaries.

---

## Scenario 4: Financial Reporting

**Problem:** Financial transactions are stored across multiple source files.

**Requirement:** Produce monthly revenue and expense summaries.

**Possible solution:**

- Ingest transactions.
- Normalize dates and amounts.
- Validate account identifiers.
- Use conditional aggregation.
- Produce monthly analytical tables.
- Maintain traceability to source records.

Financial calculations also require careful decimal precision and explicit business rules. Do not casually replace exact monetary values with approximate floating-point calculations.

---

## Scenario 5: IoT Analytics

**Problem:** Thousands of devices generate sensor measurements.

**Requirement:** Detect unusual readings and calculate moving averages.

**Possible solution:**

- Ingest timestamped Parquet data.
- Validate sensor identifiers.
- Use window functions.
- Calculate rolling statistics.
- Identify missing measurement intervals.

---

# 22. Engineering Challenges 🧠

Try solving these without immediately checking the answers.

## Level 1 — SQL Fundamentals

1. Create a table containing product details.
2. Find products whose prices exceed the average price.
3. Use a CTE to calculate customer spending.
4. Find customers who have never purchased anything.
5. Use `CASE` to classify sales into three categories.

## Level 2 — Analytical SQL

6. Calculate a running revenue total.
7. Rank products by revenue.
8. Find the second-highest revenue product.
9. Calculate the previous month's revenue.
10. Find the top three products in every category.

## Level 3 — Data Engineering

11. Read a CSV file and create a table.
12. Read multiple Parquet files.
13. Convert invalid integer values using `TRY_CAST`.
14. Remove duplicates using `ROW_NUMBER`.
15. Export cleaned data to Parquet.

## Level 4 — Python Integration

16. Query a pandas DataFrame.
17. Use a parameterized query.
18. Insert records using `executemany`.
19. Build a Python UDF.
20. Export a query result as an Arrow table.

## Level 5 — Performance & Production

21. Compare `EXPLAIN` and `EXPLAIN ANALYZE`.
22. Find a query that benefits from projection pushdown.
23. Configure memory and temporary-directory settings.
24. Build a retry-safe ingestion pipeline.
25. Write tests that detect duplicate business identifiers.

---

# 23. Interview Questions

### Fundamentals

**Q1. What is a CTE?**

A named temporary query result that can be referenced within the SQL statement that defines it.

**Q2. What is a correlated subquery?**

A subquery that references values from an outer query.

**Q3. What is a window function?**

A function that calculates values over a related set of rows while preserving individual result rows.

**Q4. Difference between ROW_NUMBER, RANK, and DENSE_RANK?**

- ROW_NUMBER assigns unique sequential numbers.
- RANK gives equal ranks to ties and leaves gaps.
- DENSE_RANK gives equal ranks to ties without gaps.

**Q5. What is a star schema?**

An analytical data model containing a central fact table connected to dimension tables.

### Data Engineering

**Q6. What is ETL?**

Extract, Transform, Load.

**Q7. What is ELT?**

Extract, Load, Transform.

**Q8. What is idempotency?**

The property that repeating an operation produces the same intended final state.

**Q9. What is schema inference?**

Automatically estimating the structure and data types of an input dataset.

**Q10. What is deduplication?**

Identifying and removing repeated records according to a defined uniqueness rule.

### Performance

**Q11. What is predicate pushdown?**

Moving filters closer to the data source to avoid unnecessary processing or reading.

**Q12. What is projection pushdown?**

Reading only the required columns where the source and execution plan allow it.

**Q13. What is a hash join?**

A join algorithm that uses a hash table to find matching join keys.

**Q14. What is spilling?**

Writing intermediate query data to disk when it cannot all remain in memory.

**Q15. What does EXPLAIN ANALYZE do?**

Executes a query and provides profiling information about its execution.

### Production

**Q16. Why use parameterized queries?**

To separate values from SQL syntax and protect against SQL injection.

**Q17. What is an Appender?**

An API for buffering and efficiently inserting rows into a DuckDB table.

**Q18. What is a UDF?**

A User-Defined Function that adds custom logic to SQL.

**Q19. Why is concurrency important?**

It allows multiple operations to make progress without unnecessarily waiting for one another.

**Q20. Can multiple independent processes freely write to the same native DuckDB database file?**

No. The ordinary native-file deployment model does not provide unrestricted multi-process read-write access. Use a supported multi-client architecture when that requirement exists.

---

# 24. Technical Glossary

| Term | Meaning |
|---|---|
| CTE | Named temporary query result |
| Recursive CTE | CTE that refers to its own result |
| Subquery | Query inside another query |
| Correlated Subquery | Subquery referencing an outer query |
| Scalar | A single value |
| Window Function | Calculation over related rows |
| Partition | Logical group of rows |
| Window Frame | Rows considered by a window calculation |
| Cardinality | Number of rows |
| Predicate | Filtering condition |
| Projection | Selecting columns |
| Normalization | Organizing data to reduce unnecessary duplication |
| Denormalization | Deliberately introducing redundancy for a workload |
| Fact Table | Stores measurable business events |
| Dimension Table | Stores descriptive information |
| Star Schema | Fact table connected to dimensions |
| SCD | Slowly Changing Dimension |
| ETL | Extract, Transform, Load |
| ELT | Extract, Load, Transform |
| Idempotency | Safe repetition with the same intended final state |
| Watermark | Recorded data-processing progress boundary |
| Schema Inference | Estimating the structure of input data |
| Data Validation | Checking data against rules |
| Deduplication | Removing duplicate records |
| DataFrame | Labeled tabular data structure |
| Apache Arrow | Columnar in-memory data format |
| Zero-Copy | Accessing data without copying its underlying buffers |
| UDF | User-Defined Function |
| Appender | Buffered bulk-insertion API |
| Prepared Statement | Prepared SQL statement with separately supplied parameters |
| Materialization | Producing and storing an intermediate result |
| Pipelining | Passing data between execution operators |
| Blocking Operator | Operator that needs substantial input before producing its final output |
| Predicate Pushdown | Applying filters near the source |
| Projection Pushdown | Reading only required columns |
| Hash Join | Join algorithm using a hash table |
| Spilling | Writing intermediate data to disk |
| Benchmark | Repeatable performance measurement |
| Transaction | Group of database operations treated as a unit |
| Rollback | Cancelling uncommitted transaction changes |
| Concurrency | Overlapping progress of multiple operations |
| Thread | Execution path within a process |
| Process | Independently running program |
| Optimistic Concurrency | Conflict-detection-based concurrency approach |
| Extension | Component adding database functionality |
| Data Lake | Storage environment for diverse data |
| Data Warehouse | System designed for structured analytics |
| Lakehouse | Architecture combining lake and warehouse characteristics |
| Object Storage | Storage based on objects and keys |
| Snapshot | Consistent table state at a point in time |
| Regression Test | Test checking whether existing behavior remains correct |
| Integration Test | Test checking multiple components together |
| Monitoring | Observing system health and behavior |
| Least Privilege | Giving components only necessary permissions |

---

# 25. Module 02 Completion Checklist

Do not mark the module complete just because you reached the bottom of the README. 😂

You should be able to perform these tasks independently.

### SQL Engineering
- [ ] Write single and multiple CTEs.
- [ ] Construct recursive CTEs.
- [ ] Use correlated and non-correlated subqueries.
- [ ] Apply set operations.
- [ ] Use CASE, COALESCE, and NULLIF.
- [ ] Understand NULL behavior.

### Analytical SQL
- [ ] Use PARTITION BY.
- [ ] Use ROWS and RANGE frames.
- [ ] Calculate running totals.
- [ ] Calculate moving averages.
- [ ] Apply ROW_NUMBER, RANK, and DENSE_RANK.
- [ ] Use LAG and LEAD.
- [ ] Build category-wise rankings.

### Data Engineering
- [ ] Ingest CSV, JSON, and Parquet.
- [ ] Understand schema inference.
- [ ] Clean and standardize data.
- [ ] Validate records.
- [ ] Remove duplicates using business rules.
- [ ] Export partitioned Parquet datasets.
- [ ] Build an ETL or ELT pipeline.
- [ ] Design an idempotent workflow.

### Python Engineering
- [ ] Connect Python to DuckDB.
- [ ] Query pandas DataFrames.
- [ ] Understand DuckDB Relations.
- [ ] Work with Arrow.
- [ ] Use parameterized queries.
- [ ] Use prepared statements.
- [ ] Understand the Appender API.
- [ ] Create Python UDFs.

### Performance Engineering
- [ ] Read EXPLAIN output.
- [ ] Read EXPLAIN ANALYZE output.
- [ ] Understand cardinality.
- [ ] Understand predicate pushdown.
- [ ] Understand projection pushdown.
- [ ] Understand join algorithms.
- [ ] Configure memory and temporary storage.
- [ ] Benchmark queries correctly.

### Production Engineering
- [ ] Handle transaction failures.
- [ ] Understand retry safety.
- [ ] Understand connection and thread behavior.
- [ ] Understand process boundaries.
- [ ] Install and load extensions safely.
- [ ] Connect supported external databases.
- [ ] Understand DuckLake, Iceberg, and Delta Lake.
- [ ] Apply parameterization and least privilege.
- [ ] Write integration and data-quality tests.
- [ ] Implement logging and error handling.

---

# 🏁 Final Engineering Perspective

Let's connect everything we learned.

```text
                 DATA SOURCES
                      |
        ┌─────────────┼─────────────┐
        ▼             ▼             ▼
       CSV           JSON         PARQUET
        |             |             |
        └─────────────┼─────────────┘
                      |
                      ▼
               DATA INGESTION
                      |
                      ▼
               DATA VALIDATION
                      |
                      ▼
                TRANSFORMATION
                      |
             ┌────────┴────────┐
             ▼                 ▼
         SQL LOGIC         PYTHON LOGIC
             |                 |
             └────────┬────────┘
                      |
                      ▼
               DUCKDB ENGINE
                      |
             ┌────────┼────────┐
             ▼        ▼        ▼
           JOINS   WINDOWS  AGGREGATION
             |        |        |
             └────────┼────────┘
                      |
                      ▼
               ANALYTICAL DATA
                      |
        ┌─────────────┼─────────────┐
        ▼             ▼             ▼
      CSV          PARQUET        ARROW
        |             |             |
        └─────────────┼─────────────┘
                      |
                      ▼
              REPORTS / ML / APPS
```

## What should you be able to do after Module 02?

You should be able to take messy real-world data, ingest it, clean it, transform it, analyze it, optimize the queries, test the output, and publish the results in a reusable format.

That is the difference between merely knowing SQL syntax and understanding analytical data engineering.

And remember one thing:

> 🦚 A good engineer does not just make a query run. A good engineer understands why it runs, whether its result is correct, how much it costs, what happens when it fails, and whether it can be trusted when the data becomes ten times larger.

**Module 02 complete — when you can demonstrate the engineering tasks above, not merely read about them.** ❤️
