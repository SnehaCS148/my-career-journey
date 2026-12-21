# 🐯 TiDB — Module 02
## Applied & Advanced Engineering

> 🌸 **Our mission:** Move from understanding how TiDB works internally to knowing how to build, query, optimize, and integrate real applications using TiDB.
>
> Imagine Module 01 was our tour of the engine room. We met TiDB Server, TiKV, PD, TiFlash, Regions, Raft, MVCC, and transactions.
>
> Now we are going to drive the vehicle. And not just drive it — we will learn how to make it faster, safer, smarter, and ready for real-world traffic. 🚗💨

---

# 🗺️ Module 02 — Complete Learning Map

We will cover these engineering areas:

| No. | Topic | What you will learn |
|---|---|---|
| 01 | SQL Engineering with TiDB | Practical SQL, data types, constraints, joins, subqueries, CTEs, window functions |
| 02 | Database Schema Design | Tables, relationships, normalization, denormalization, keys, constraints |
| 03 | Index Engineering | Primary, secondary, composite, unique, covering, prefix, expression indexes |
| 04 | Query Optimization | Query execution plans, EXPLAIN, EXPLAIN ANALYZE, statistics, optimizer decisions |
| 05 | Advanced Query Performance | Joins, aggregation, sorting, pagination, pushdown, optimizer hints |
| 06 | Transaction Engineering | Isolation, conflicts, retry logic, deadlocks, optimistic and pessimistic transactions |
| 07 | Advanced Table Design | Partitioning, partition pruning, local indexes, global indexes |
| 08 | JSON and Semi-Structured Data | JSON operations, generated columns, indexing JSON-derived values |
| 09 | HTAP Engineering | Combining transactional and analytical workloads with TiKV and TiFlash |
| 10 | MySQL Compatibility | Compatibility, migration concerns, SQL differences, application integration |
| 11 | Change Data Capture | TiCDC, changefeeds, event streams, Kafka, downstream replication |
| 12 | Practical Application Engineering | Build an application database and optimize its workload |
| 13 | Performance Investigation | Diagnose slow queries, high latency, excessive scans, and poor execution plans |
| 14 | Engineering Project | Build a complete mini-system using the concepts from this module |

**Nothing in this map is just a heading. Every topic is explained below.** ❤️

---

# 01. 🧩 SQL Engineering with TiDB

## 1.1 What exactly is SQL?

SQL stands for **Structured Query Language**.

It is the language we use to communicate with relational databases.

Think of TiDB as a very organized digital warehouse.

- Tables are storage shelves.
- Rows are individual records.
- Columns describe the properties of those records.
- SQL is the language through which we ask the warehouse to store, find, change, or remove information.

For example, imagine an online shopping application.

It needs to store:

- Customers
- Products
- Orders
- Payments
- Delivery information

We can create tables for these entities and communicate with them using SQL.

### Your first TiDB table

```sql
CREATE DATABASE shop;

USE shop;

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    city VARCHAR(80),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Let's understand every important piece.

| Term | Meaning |
|---|---|
| `CREATE DATABASE` | Creates a database. |
| `shop` | The database name. |
| `USE shop` | Selects the database for subsequent commands. |
| `CREATE TABLE` | Creates a table. |
| `customers` | The table name. |
| `BIGINT` | An integer data type capable of storing large whole numbers. |
| `PRIMARY KEY` | Identifies each row uniquely. |
| `VARCHAR(100)` | Stores variable-length text, up to the declared character limit. |
| `NOT NULL` | Prevents a column from containing SQL `NULL`. |
| `DEFAULT` | Supplies a value automatically when one is not provided. |
| `CURRENT_TIMESTAMP` | Returns the current date and time according to the database's time handling. |

### What is a primary key?

Imagine two customers named Aman.

If we identify customers using only their names, how will we distinguish them?

We need a unique identifier.

| customer_id | full_name |
|---:|---|
| 101 | Aman |
| 102 | Aman |
| 103 | Riya |

The `customer_id` column is the primary key.

A primary key:

1. Identifies each row.
2. Cannot contain `NULL`.
3. Must be unique.
4. Gives the database an efficient way to locate a specific record.

A table has one primary-key constraint, although that key can contain multiple columns. Such a key is called a **composite primary key**.

Example:

```sql
CREATE TABLE order_items (
    order_id BIGINT,
    product_id BIGINT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
```

Here, neither `order_id` nor `product_id` must be individually unique.

Their combination must be unique.

---

## 1.2 CRUD Operations

CRUD represents four fundamental database operations:

- Create
- Read
- Update
- Delete

Almost every database-backed application performs these operations.

### A. Create — INSERT

```sql
INSERT INTO customers
(customer_id, full_name, email, city)
VALUES
(101, 'Aman Singh', 'aman@example.com', 'Varanasi');
```

This creates a new customer record.

Insert multiple records:

```sql
INSERT INTO customers
(customer_id, full_name, email, city)
VALUES
(102, 'Riya Sharma', 'riya@example.com', 'Lucknow'),
(103, 'Rahul Verma', 'rahul@example.com', 'Delhi');
```

### B. Read — SELECT

```sql
SELECT * FROM customers;
```

`SELECT` retrieves data.

The `*` means all columns.

However, professional applications should generally request only the columns they need.

```sql
SELECT customer_id, full_name
FROM customers;
```

Why?

Because unnecessary columns mean unnecessary data transfer and processing.

Imagine requesting an entire 500-page book when you only need its title. 😭

### C. Update — UPDATE

```sql
UPDATE customers
SET city = 'Kanpur'
WHERE customer_id = 101;
```

This changes the city of customer 101.

**Important:** Never casually remove the `WHERE` condition.

```sql
UPDATE customers
SET city = 'Kanpur';
```

This can update every row in the table.

One missing condition. Entire database population moved to Kanpur. 💀

### D. Delete — DELETE

```sql
DELETE FROM customers
WHERE customer_id = 103;
```

This deletes the matching record.

Compare:

```sql
DELETE FROM customers;
```

This deletes all rows but leaves the table itself.

```sql
DROP TABLE customers;
```

This removes the table definition and its data.

These operations are not interchangeable.

---

## 1.3 Filtering with WHERE

`WHERE` determines which rows should be included in a query.

```sql
SELECT *
FROM customers
WHERE city = 'Varanasi';
```

Only customers from Varanasi are returned.

### Comparison operators

| Operator | Meaning | Example |
|---|---|---|
| `=` | Equal | `city = 'Delhi'` |
| `!=` | Not equal | `city != 'Delhi'` |
| `>` | Greater than | `price > 1000` |
| `<` | Less than | `price < 1000` |
| `>=` | Greater than or equal | `age >= 18` |
| `<=` | Less than or equal | `age <= 18` |
| `BETWEEN` | Within a range | `price BETWEEN 100 AND 500` |
| `IN` | Matches any listed value | `city IN ('Delhi', 'Pune')` |
| `LIKE` | Pattern matching | `name LIKE 'Am%'` |
| `IS NULL` | Checks for NULL | `email IS NULL` |

### Understanding NULL

`NULL` means a value is missing or unknown.

It is not the same as:

- Zero
- An empty string
- The word `"NULL"`
- False

Example:

```sql
SELECT *
FROM customers
WHERE city IS NULL;
```

Why not `city = NULL`?

Because SQL uses three-valued logic.

An expression can evaluate to:

1. TRUE
2. FALSE
3. UNKNOWN

Comparing something with `NULL` generally produces UNKNOWN, not TRUE or FALSE.

Use `IS NULL` and `IS NOT NULL`.

### Logical operators

```sql
SELECT *
FROM customers
WHERE city = 'Delhi'
AND customer_id > 100;
```

`AND` requires both conditions to be true.

```sql
SELECT *
FROM customers
WHERE city = 'Delhi'
OR city = 'Lucknow';
```

`OR` requires at least one condition to be true.

```sql
SELECT *
FROM customers
WHERE NOT city = 'Delhi';
```

`NOT` reverses a logical condition, subject to SQL's NULL logic.

---

## 1.4 Sorting and Limiting Results

### ORDER BY

```sql
SELECT *
FROM customers
ORDER BY full_name ASC;
```

`ASC` means ascending order.

```sql
SELECT *
FROM customers
ORDER BY full_name DESC;
```

`DESC` means descending order.

### LIMIT

```sql
SELECT *
FROM customers
LIMIT 10;
```

Returns at most ten rows.

### OFFSET

```sql
SELECT *
FROM customers
ORDER BY customer_id
LIMIT 10 OFFSET 20;
```

Skips the first twenty rows and returns the next ten.

This is often used for pagination.

**Pagination** means dividing a large result set into smaller pages.

For example:

- Page 1: products 1–10
- Page 2: products 11–20
- Page 3: products 21–30

A practical warning: large offsets can become expensive because the database may still need to process and skip many preceding records.

For deep pagination, consider **keyset pagination**.

Keyset pagination uses the last-seen value instead of skipping a large number of rows.

```sql
SELECT *
FROM customers
WHERE customer_id > 120
ORDER BY customer_id
LIMIT 10;
```

This assumes `customer_id` is an appropriate ordered key.

---

## 1.5 Aggregate Functions

An aggregate function calculates a result from multiple rows.

Suppose we have an `orders` table.

| order_id | amount |
|---:|---:|
| 1 | 500 |
| 2 | 800 |
| 3 | 700 |

### COUNT

```sql
SELECT COUNT(*) FROM orders;
```

Counts rows.

### SUM

```sql
SELECT SUM(amount) FROM orders;
```

Calculates the total amount.

### AVG

```sql
SELECT AVG(amount) FROM orders;
```

Calculates the average.

### MIN and MAX

```sql
SELECT MIN(amount), MAX(amount)
FROM orders;
```

Finds the smallest and largest amounts.

### GROUP BY

`GROUP BY` groups rows sharing the same value.

```sql
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;
```

This tells us how many orders each customer placed.

### HAVING

`HAVING` filters groups after aggregation.

```sql
SELECT customer_id, COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 5;
```

Only customers with more than five orders appear.

Remember:

- `WHERE` filters rows before grouping.
- `HAVING` filters groups after grouping.

---

## 1.6 Joins — Connecting Tables

A relational database becomes powerful when separate tables can be connected.

Imagine these two tables.

**customers**

| customer_id | name |
|---:|---|
| 1 | Aman |
| 2 | Riya |
| 3 | Rahul |

**orders**

| order_id | customer_id | amount |
|---:|---:|---:|
| 101 | 1 | 500 |
| 102 | 1 | 800 |
| 103 | 2 | 300 |

How can we display each customer's orders?

We use a JOIN.

```sql
SELECT
    customers.name,
    orders.order_id,
    orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;
```

The `ON` condition specifies how the tables are related.

### Types of JOIN

#### INNER JOIN

Returns rows that match in both tables.

```sql
SELECT *
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;
```

Rahul will not appear because he has no matching order.

#### LEFT JOIN

Returns every row from the left table, along with matching rows from the right table.

```sql
SELECT *
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
```

Rahul appears too, but his order columns contain `NULL`.

#### RIGHT JOIN

Returns every row from the right table and matching rows from the left table.

```sql
SELECT *
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;
```

#### CROSS JOIN

Produces combinations of rows from both tables.

If table A has 3 rows and table B has 4 rows, the result contains 12 combinations.

```sql
SELECT *
FROM customers
CROSS JOIN products;
```

This is called a Cartesian product.

#### SELF JOIN

A table joins with itself.

Imagine an employee table where every employee has a manager who is also an employee.

```sql
SELECT
    e.name AS employee,
    m.name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;
```

Here, `e` and `m` are table aliases — temporary names used to refer to the same table in two different roles.

### Why JOIN performance matters in TiDB

A JOIN may involve data stored across different Regions and TiKV nodes.

The database must decide:

- Which table should be processed first?
- Which join algorithm should be used?
- Where should data be transferred?
- Can some computation happen close to the storage layer?

We will study these decisions in the query-optimization section.

---

## 1.7 Subqueries

A subquery is a query placed inside another query.

Example:

```sql
SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);
```

The inner query calculates the average price.

The outer query finds products more expensive than that average.

### IN subquery

```sql
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);
```

Finds customers who have placed orders.

### EXISTS

`EXISTS` checks whether a subquery returns at least one row.

```sql
SELECT *
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
);
```

It is often useful for existence checks.

### Correlated subquery

A correlated subquery refers to a column from the outer query.

In the previous example, `c.customer_id` comes from the outer query.

This means the inner query depends on the current outer row.

The optimizer may transform some correlated subqueries into other execution strategies, but you should not assume every correlated query has the same performance.

---

## 1.8 Common Table Expressions — CTEs

A Common Table Expression, or CTE, is a named temporary result set defined using `WITH`.

It makes complex SQL easier to understand.

```sql
WITH expensive_products AS (
    SELECT *
    FROM products
    WHERE price > 1000
)
SELECT *
FROM expensive_products;
```

Think of a CTE as giving a name to a smaller query result so you can use it in the main query.

### Multiple CTEs

```sql
WITH
high_value_orders AS (
    SELECT *
    FROM orders
    WHERE amount > 5000
),
customer_totals AS (
    SELECT customer_id, SUM(amount) AS total
    FROM high_value_orders
    GROUP BY customer_id
)
SELECT *
FROM customer_totals;
```

This divides a complicated query into understandable steps.

### Recursive CTE

A recursive CTE refers to its own result.

It is useful for hierarchical data, such as:

- Organization charts
- Category trees
- Parent-child relationships

Conceptually:

```sql
WITH RECURSIVE hierarchy AS (
    SELECT employee_id, manager_id, name
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT e.employee_id, e.manager_id, e.name
    FROM employees e
    JOIN hierarchy h
      ON e.manager_id = h.employee_id
)
SELECT *
FROM hierarchy;
```

The first query establishes the starting rows. This is called the anchor member.

The recursive part finds their children.

The process continues until no additional matching rows are found.

---

## 1.9 Window Functions

A window function calculates a value across a group of related rows without collapsing those rows into one result.

That last part is important.

Compare:

- `GROUP BY` combines rows into groups.
- Window functions preserve individual rows while calculating group-related values.

Example:

```sql
SELECT
    employee_id,
    department_id,
    salary,
    AVG(salary) OVER (
        PARTITION BY department_id
    ) AS department_average
FROM employees;
```

Every employee remains in the output, but each employee also receives the average salary of their department.

### ROW_NUMBER

```sql
SELECT
    employee_id,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS position
FROM employees;
```

Assigns a unique sequence number.

### RANK

```sql
SELECT
    employee_id,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS ranking
FROM employees;
```

Equal values receive the same rank, and subsequent ranks may contain gaps.

### DENSE_RANK

Works like `RANK`, but does not leave gaps after tied values.

### PARTITION BY

Divides the window into groups.

It does not physically partition the table.

For example:

```sql
RANK() OVER (
    PARTITION BY department_id
    ORDER BY salary DESC
)
```

Ranks employees separately inside each department.

### ORDER BY inside a window

Controls the order in which the window function evaluates rows.

### Frame

A window frame specifies which nearby rows are included in a calculation.

For example, a moving average may consider the current row and the previous two rows.

```sql
AVG(amount) OVER (
    ORDER BY order_date
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)
```

This is useful for running totals and moving averages.

---

# 02. 🏗️ Database Schema Design

SQL tells us how to interact with data.

Schema design tells us how to organize that data correctly.

A **database schema** is the structural definition of a database: its tables, columns, data types, constraints, indexes, and relationships.

Bad schema design creates problems that even a powerful distributed database cannot magically solve.

Let's design carefully.

## 2.1 Entity and Attribute

An entity is a real-world object or concept that we want to represent.

Examples:

- Customer
- Product
- Order
- Employee

An attribute is a property of an entity.

For a customer:

| Attribute | Example |
|---|---|
| customer_id | 101 |
| name | Aman |
| email | aman@example.com |
| city | Varanasi |

In database design, an entity commonly becomes a table and its attributes become columns.

## 2.2 Relationships

Three common relationship types:

### One-to-One

One person has one profile.

One profile belongs to one person.

### One-to-Many

One customer can place many orders.

One order belongs to one customer.

### Many-to-Many

One order can contain many products.

One product can appear in many orders.

Many-to-many relationships are commonly represented using an intermediate table.

```sql
CREATE TABLE order_items (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id)
);
```

This intermediate table connects orders and products.

## 2.3 Foreign Keys

A foreign key expresses a relationship between tables.

```sql
CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    amount DECIMAL(12,2),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);
```

The `customer_id` in `orders` references the primary key in `customers`.

A foreign-key constraint helps prevent invalid relationships.

For example, it can prevent an order from referencing a customer that does not exist.

**Important engineering distinction:** Foreign-key support and its behavior must be checked against the TiDB version and configuration being deployed. Do not assume every MySQL feature behaves identically in every TiDB release.

## 2.4 Normalization

Normalization is the process of organizing relational data to reduce unnecessary duplication and avoid data anomalies.

Let's understand the problem.

Suppose we store this:

| order_id | customer_name | customer_city | product |
|---:|---|---|---|
| 1 | Aman | Varanasi | Keyboard |
| 2 | Aman | Varanasi | Mouse |
| 3 | Riya | Delhi | Monitor |

Aman's name and city are repeated.

What if Aman moves to Lucknow?

We must update every row containing his information.

If one row is missed, the database becomes inconsistent.

Normalization helps separate logically different entities.

**customers**

| customer_id | name | city |
|---:|---|---|
| 101 | Aman | Varanasi |
| 102 | Riya | Delhi |

**orders**

| order_id | customer_id | product |
|---:|---:|---|
| 1 | 101 | Keyboard |
| 2 | 101 | Mouse |
| 3 | 102 | Monitor |

Now customer information is stored in one place.

### First Normal Form — 1NF

A table is in First Normal Form when its columns contain atomic values in the relational model being used.

Atomic means each field represents one value rather than a list of values.

Bad design:

| customer_id | phone_numbers |
|---:|---|
| 101 | 9876, 8765 |

Better design:

**customers**

| customer_id | name |
|---:|---|
| 101 | Aman |

**customer_phones**

| customer_id | phone |
|---:|---|
| 101 | 9876 |
| 101 | 8765 |

### Second Normal Form — 2NF

A table must:

1. Satisfy 1NF.
2. Have no partial dependency of a non-key attribute on part of a candidate key.

A candidate key is a minimal set of columns that uniquely identifies a row.

Suppose:

```text
(order_id, product_id) -> quantity
order_id -> customer_name
```

If the primary key is `(order_id, product_id)`, then `customer_name` depends only on `order_id`, not the complete composite key.

That is a partial dependency.

We should separate the order/customer information from order-item information.

### Third Normal Form — 3NF

A table must satisfy 2NF and avoid transitive dependencies of non-key attributes on candidate keys, under the formal 3NF conditions.

Imagine:

```text
employee_id -> department_id
department_id -> department_name
```

The department name depends on the department ID rather than directly on the employee's identity.

A separate department table can represent this relationship cleanly.

### Should every database be fully normalized?

Not necessarily.

In analytical systems, duplicated or precomputed data may improve read performance.

This is called **denormalization**.

Denormalization intentionally introduces some redundancy to reduce joins or repeated calculations.

The trade-off:

| Normalization | Denormalization |
|---|---|
| Reduces duplication | May duplicate data |
| Easier consistency management | Can simplify reads |
| Often requires more joins | Can reduce joins |
| Useful for transactional integrity | Useful for selected read-heavy workloads |
| Updates are generally more centralized | Updates may require synchronization |

Do not denormalize everything because one query looks slow. First measure the actual bottleneck.

---

# 03. 🔎 Index Engineering

This is one of the most important sections of the module.

If you understand indexes properly, you will understand a major part of database performance engineering.

## 3.1 What is an index?

Imagine a textbook with 1,000 pages.

You want to find the page discussing database indexing.

Without an index, you might inspect every page.

With an index, you can jump toward the relevant page.

A database index serves a similar purpose.

It is an additional data structure that helps locate rows without scanning the entire table.

Example:

```sql
CREATE INDEX idx_customer_email
ON customers(email);
```

This creates an index on the `email` column.

Now a query like:

```sql
SELECT *
FROM customers
WHERE email = 'aman@example.com';
```

may use that index to locate the matching row efficiently.

The optimizer decides whether using it is actually beneficial.

An index is not a command that forces the database to use it.

## 3.2 Why indexes are especially important in TiDB

Remember the architecture from Module 01:

- TiDB Server handles SQL computation.
- TiKV stores distributed data.
- TiDB and TiKV communicate through network requests.

A query that scans unnecessary data can cause:

- More storage reads.
- More KV requests.
- More network traffic.
- More CPU work.
- Higher latency.

A suitable index can reduce the amount of data that needs to be accessed.

In distributed databases, reducing unnecessary data access is particularly valuable.

## 3.3 Primary Index

The primary key defines the primary row identifier.

In TiDB's clustered-table design, a clustered primary key can also organize row storage by the primary key.

Example:

```sql
CREATE TABLE users (
    user_id BIGINT PRIMARY KEY,
    name VARCHAR(100)
);
```

A lookup by `user_id` can be very efficient.

```sql
SELECT *
FROM users
WHERE user_id = 101;
```

TiDB also supports nonclustered primary-key behavior through table configuration. Therefore, do not assume every primary key is physically organized in exactly the same way.

## 3.4 Secondary Index

A secondary index is an index separate from the primary row organization.

```sql
CREATE INDEX idx_city
ON customers(city);
```

It helps queries filtering by city.

```sql
SELECT *
FROM customers
WHERE city = 'Varanasi';
```

Conceptually, the index maps a city value to matching row identifiers.

The database can then retrieve the corresponding rows.

## 3.5 Unique Index

A unique index prevents duplicate indexed values, subject to the database's NULL semantics.

```sql
CREATE UNIQUE INDEX idx_email
ON customers(email);
```

Now duplicate email values are not allowed under the unique constraint's rules.

A unique index is useful for:

- Email addresses
- Usernames
- Product codes
- External identifiers

A unique index is not merely a speed feature. It also enforces a data-integrity rule.

## 3.6 Composite Index

A composite index contains multiple columns.

```sql
CREATE INDEX idx_city_created
ON customers(city, created_at);
```

This index has an ordered column sequence:

```text
(city, created_at)
```

That order matters.

### Leftmost-prefix principle

For a composite index:

```sql
(city, created_at, customer_id)
```

The index can generally support lookups using:

- `city`
- `city, created_at`
- `city, created_at, customer_id`

But a query using only `created_at` cannot generally use the same index as efficiently for a direct leftmost-prefix lookup.

Why?

Because entries are organized first by city, then by creation time within each city.

Imagine a phone book ordered by:

```text
City -> Name
```

Searching by city is natural.

Searching for a name across every city is not the same operation.

Example:

```sql
SELECT *
FROM customers
WHERE city = 'Delhi'
AND created_at >= '2026-01-01';
```

This is a natural candidate for `(city, created_at)`.

But:

```sql
SELECT *
FROM customers
WHERE created_at >= '2026-01-01';
```

does not constrain the leftmost column.

The optimizer must evaluate other possible access paths.

## 3.7 Covering Index

A covering index contains all the columns needed by a particular query.

Suppose:

```sql
CREATE INDEX idx_city_name
ON customers(city, full_name);
```

Now:

```sql
SELECT city, full_name
FROM customers
WHERE city = 'Delhi';
```

may be answered directly from the index.

The database may not need to retrieve the complete table row.

This reduces additional lookups.

A covering index is useful when a frequently executed query needs only a small set of columns.

But don't create an index containing every column.

That would make writes and storage more expensive.

## 3.8 Prefix Index

A prefix index indexes only the first specified number of characters of a string column.

Conceptually:

```sql
CREATE INDEX idx_name_prefix
ON customers(full_name(10));
```

This can reduce index size for suitable string workloads.

However, it does not preserve the full value in the index.

It may not uniquely identify complete strings, and it may be unsuitable for queries requiring full-value distinctions.

Check the exact supported syntax and restrictions for the TiDB version you use.

## 3.9 Expression Index

An expression index indexes the result of an expression rather than only a raw column.

Example:

```sql
CREATE INDEX idx_lower_email
ON customers((LOWER(email)));
```

A query using the same expression may benefit:

```sql
SELECT *
FROM customers
WHERE LOWER(email) = 'aman@example.com';
```

Why is this useful?

Without a suitable expression index, the database may need to calculate `LOWER(email)` for many rows.

The index stores the expression's indexed result.

Expression indexes have additional write-maintenance costs because the expression must be evaluated when relevant rows change.

## 3.10 Index Selectivity

Selectivity describes how effectively an index condition narrows down the number of matching rows.

Imagine a table with 1,000,000 customers.

An index on `customer_id` may identify one row.

An index on `country` may identify 300,000 rows.

The customer ID condition is much more selective in this example.

A highly selective condition usually reduces the number of candidate rows substantially.

But index choice also depends on:

- Query shape
- Data distribution
- Available statistics
- Other filtering conditions
- Sorting requirements
- Estimated cost

Do not choose an index based only on column names.

## 3.11 The cost of indexes

Indexes are not free.

Every additional index may introduce:

1. Storage overhead.
2. Additional write work.
3. More maintenance during updates.
4. Extra memory and I/O demand.
5. Additional complexity during schema changes.

When a row is inserted, the database may need to update several indexes.

For example:

```text
Insert customer
      |
      +--> Update table row
      |
      +--> Update email index
      |
      +--> Update city index
      |
      +--> Update composite index
```

So the correct strategy is:

**Create indexes for real query patterns, not because indexing every column sounds powerful.**

## 3.12 Index inspection

```sql
SHOW INDEX FROM customers;
```

This displays information about the indexes on a table.

You can also inspect schema metadata through TiDB's information schema.

Example:

```sql
SELECT *
FROM information_schema.STATISTICS
WHERE TABLE_SCHEMA = 'shop'
AND TABLE_NAME = 'customers';
```

---

# 04. ⚙️ Query Optimization

We now reach the brain of database performance.

## 4.1 What is query optimization?

Suppose you ask TiDB:

```sql
SELECT *
FROM orders
WHERE customer_id = 101;
```

There may be multiple ways to obtain the result.

**Plan A:** Scan every row in the table.

**Plan B:** Use an index to find the matching rows.

Both may return the same result.

But one can be much faster.

Query optimization is the process of selecting an efficient execution strategy for a SQL query.

The component responsible for making these decisions is the **query optimizer**.

## 4.2 Logical and Physical Plans

A logical plan describes what the query needs to do.

A physical plan describes how the database will actually perform those operations.

Imagine asking:

> Find all orders placed by Aman and calculate their total amount.

Logical operations:

1. Find Aman.
2. Find his orders.
3. Calculate the total.

Physical operations might be:

1. Use an index to locate the customer.
2. Use an index to locate orders.
3. Perform an aggregation.

The optimizer explores possible execution strategies and selects one according to its cost model and available information.

## 4.3 Cost-Based Optimization

A cost-based optimizer estimates the resources required by different execution plans.

A cost model assigns estimated costs to operations.

These estimates can involve:

- Number of rows processed.
- CPU work.
- Storage access.
- Network communication.
- Memory consumption.
- Sorting and aggregation work.

The optimizer then chooses a plan it estimates to be efficient.

Important: An estimated cost is not a promise of actual execution time.

Actual performance depends on runtime conditions too.

## 4.4 EXPLAIN

`EXPLAIN` shows the execution plan selected for a query without normally executing the query itself.

Example:

```sql
EXPLAIN
SELECT *
FROM customers
WHERE customer_id = 101;
```

The output contains operators and information about the execution plan.

Common operators include:

| Operator | Meaning |
|---|---|
| `TableFullScan` | Reads rows through a table scan. |
| `IndexRangeScan` | Reads a range of entries from an index. |
| `Point_Get` | Retrieves a row through a point lookup. |
| `IndexLookUp` | Uses an index to identify rows, then retrieves table data. |
| `HashJoin` | Joins inputs using a hash table. |
| `MergeJoin` | Joins ordered inputs by merging them. |
| `Sort` | Sorts rows. |
| `HashAgg` | Performs hash-based aggregation. |
| `StreamAgg` | Performs aggregation over appropriately ordered input. |
| `Limit` | Restricts the number of returned rows. |

Operator names and plan details can vary by TiDB version and query shape.

### TableFullScan

A table scan reads rows from a table.

It is not automatically bad.

For example:

```sql
SELECT COUNT(*)
FROM customers;
```

If the query needs information from nearly every row, scanning may be reasonable.

The problem is an unnecessary full scan when a selective index could avoid reading most rows.

### IndexRangeScan

Reads an appropriate range of index entries.

Example:

```sql
SELECT *
FROM customers
WHERE customer_id BETWEEN 100 AND 200;
```

An index can help locate the range.

### Point_Get

A point lookup retrieves a specific row through an exact key.

Example:

```sql
SELECT *
FROM customers
WHERE customer_id = 101;
```

The primary key makes this a natural point-lookup candidate.

### IndexLookUp

Sometimes an index identifies matching row handles but does not contain every requested column.

The database must retrieve the full rows afterward.

Conceptually:

```text
Query
  |
  v
Secondary Index
  |
  v
Matching Row IDs
  |
  v
Table Row Lookup
  |
  v
Final Result
```

This additional lookup can be expensive when many rows match.

A covering index may help avoid some of these lookups.

---

## 4.5 EXPLAIN ANALYZE

This is one of the most useful tools for performance investigation.

```sql
EXPLAIN ANALYZE
SELECT *
FROM customers
WHERE city = 'Delhi';
```

Unlike ordinary `EXPLAIN`, `EXPLAIN ANALYZE` actually executes the statement and reports runtime information.

It helps compare:

- Estimated rows
- Actual rows
- Estimated execution behavior
- Actual execution time
- Operator-level execution details

### Why compare estimated and actual rows?

Suppose the optimizer estimates:

```text
Estimated rows: 100
```

But execution produces:

```text
Actual rows: 500000
```

That is a major estimation error.

The optimizer may have selected a poor execution plan because it misunderstood the data distribution.

This leads us to statistics.

**Warning:** `EXPLAIN ANALYZE` executes the statement. When used with modifying statements, the data modification can actually happen. Be careful with `UPDATE`, `DELETE`, and other DML statements.

## 4.6 Table Statistics

Statistics are information about data distribution that the optimizer uses to estimate query behavior.

Examples:

- Number of rows
- Number of distinct values
- Value distribution
- Column correlations and other statistical information where supported

Imagine a table contains:

```text
1,000,000 customers
900,000 customers from Delhi
100,000 customers from other cities
```

If the optimizer knows the distribution, it can estimate how many rows a city filter may return.

Without accurate statistics, it may make poor assumptions.

### ANALYZE TABLE

```sql
ANALYZE TABLE customers;
```

This collects or refreshes table statistics.

It can help when:

- Data has changed significantly.
- Estimates look inaccurate.
- Query plans become unexpectedly poor.

Do not assume running `ANALYZE TABLE` fixes every slow query. It improves information available to the optimizer; it does not magically fix a bad schema or unsuitable index.

## 4.7 Predicate Pushdown

A predicate is a condition used to filter data.

Example:

```sql
WHERE city = 'Delhi'
```

Predicate pushdown means moving a filter closer to where the data is stored or processed.

Without effective pushdown:

```text
TiKV sends many rows
        |
        v
TiDB filters rows
```

With pushdown:

```text
TiKV filters rows
        |
        v
Only matching rows travel to TiDB
```

This reduces unnecessary data transfer.

In TiDB, the coprocessor executes supported computation close to TiKV storage.

Not every expression can be pushed down. The optimizer must consider whether the operation is supported and whether pushing it down preserves the required semantics.

## 4.8 Projection Pushdown

Projection means selecting specific columns.

Example:

```sql
SELECT customer_id, full_name
FROM customers;
```

Projection pushdown tries to avoid retrieving columns that the query does not need.

If an application requests only two columns, retrieving twenty unnecessary columns wastes resources.

Think of it as asking for two pages instead of carrying the entire library. 📚

## 4.9 Optimizer Hints

Sometimes you want to influence the optimizer's decisions.

TiDB supports optimizer hints for supported operations.

Example:

```sql
SELECT /*+ HASH_JOIN(a, b) */
    *
FROM orders a
JOIN customers b
ON a.customer_id = b.customer_id;
```

This is an example of a hint requesting a hash join.

A hint is not a replacement for understanding the execution plan.

Forcing a strategy can make a query slower if the data distribution changes.

Use hints only after testing and measuring.

---

# 05. 🚀 Advanced Query Performance

Indexes are one part of performance engineering.

Now let's study other operations that can make a query expensive.

## 5.1 Join Algorithms

A database can use different algorithms to join tables.

### A. Hash Join

A hash join builds a hash table from one input and probes it using rows from the other input.

Conceptually:

```text
Table A
   |
   v
Build Hash Table
   |
   v
Match rows from Table B
   |
   v
Joined Result
```

A hash table is a data structure that maps keys to values using a hash function.

Hash joins are useful for many equality-join workloads.

But they consume memory, and their performance depends on input sizes and execution conditions.

### B. Merge Join

A merge join processes appropriately ordered inputs and advances through them to find matching keys.

Imagine two sorted lists:

```text
A: 1, 3, 5, 7
B: 2, 3, 5, 8
```

The algorithm advances through both lists and identifies matching values.

It can be efficient when useful ordering is already available or can be obtained economically.

### C. Index Join

An index join uses an index to look up matching rows from one side of a join.

For example:

1. Read a customer.
2. Use the customer's ID to look up matching orders.
3. Repeat for other customers.

It can be effective when the outer input is relatively small and the lookup index is suitable.

### Which join is fastest?

There is no universal winner.

The best strategy depends on:

- Table sizes
- Index availability
- Data distribution
- Ordering
- Memory
- Network costs
- Execution plan

Always inspect the plan.

## 5.2 Sorting

Sorting can be expensive when large numbers of rows must be ordered.

```sql
SELECT *
FROM orders
ORDER BY amount DESC;
```

An appropriate index may help avoid some sorting work, depending on the query and index structure.

For example:

```sql
CREATE INDEX idx_amount
ON orders(amount);
```

However, an index may not eliminate sorting in every case.

The optimizer must determine whether the index ordering matches the requested ordering.

## 5.3 Aggregation

Aggregation combines values from multiple rows.

Examples:

```sql
SELECT COUNT(*)
FROM orders;
```

```sql
SELECT customer_id, SUM(amount)
FROM orders
GROUP BY customer_id;
```

A large aggregation can consume CPU and memory.

In a distributed database, aggregation can sometimes be performed partially near storage nodes before final aggregation at the SQL layer.

This reduces the amount of data transferred.

## 5.4 Distributed Execution and Data Movement

A distributed database stores data across multiple machines.

That creates an important performance consideration: **data movement**.

Imagine a query that joins two large tables.

If the relevant data is spread across many Regions, the database may need to communicate with multiple storage nodes.

Network communication is not free.

A good execution plan tries to reduce unnecessary movement.

This is one reason TiDB's coprocessor and distributed execution capabilities matter.

## 5.5 Avoid SELECT *

```sql
SELECT *
FROM orders;
```

This requests every column.

Prefer:

```sql
SELECT order_id, customer_id, amount
FROM orders;
```

Benefits:

- Less data transfer.
- Less memory usage.
- Potentially better index coverage.
- Less unnecessary processing.

## 5.6 Avoid unnecessary functions on indexed columns

Suppose:

```sql
SELECT *
FROM customers
WHERE YEAR(created_at) = 2026;
```

Applying a function to the indexed column can make ordinary range access less straightforward.

A range condition is often better:

```sql
SELECT *
FROM customers
WHERE created_at >= '2026-01-01'
AND created_at < '2027-01-01';
```

This expresses the date interval directly.

The optimizer's ability to transform expressions varies, so verify the actual plan.

## 5.7 Avoid unnecessary wildcard searches

```sql
SELECT *
FROM customers
WHERE full_name LIKE '%man%';
```

The leading wildcard makes ordinary B-tree prefix access difficult.

A pattern such as:

```sql
WHERE full_name LIKE 'Ama%'
```

is more suitable for ordinary prefix-based index access, subject to collation and optimizer rules.

For advanced text search, evaluate specialized search capabilities rather than expecting every substring search to be efficient through a standard B-tree index.

## 5.8 N+1 Query Problem

This is a common application-level performance mistake.

Suppose an application loads 100 customers.

Then it runs another query for each customer's orders.

That creates:

```text
1 query to fetch customers
100 queries to fetch orders
---------------------------
101 queries
```

This is called the N+1 query problem.

It causes unnecessary database round trips.

A JOIN or batch query may reduce the number of requests:

```sql
SELECT
    c.customer_id,
    c.full_name,
    o.order_id,
    o.amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
```

The correct solution depends on application behavior and data volume, but avoid blindly issuing one query per row.

---

# 06. 🔐 Transaction Engineering

Module 01 introduced ACID, MVCC, timestamps, and transaction protocols.

Now let's learn how to use those concepts safely in applications.

## 6.1 What is a transaction?

A transaction is a logical unit of database work.

Imagine transferring ₹500 from account A to account B.

Two changes must happen:

1. Subtract ₹500 from A.
2. Add ₹500 to B.

Both must succeed together.

If only the first operation succeeds, money disappears from the system.

A transaction protects the logical operation.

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

`BEGIN` starts a transaction.

`COMMIT` makes its changes committed.

If something goes wrong before commit:

```sql
ROLLBACK;
```

This aborts the transaction and discards its uncommitted changes.

## 6.2 Isolation

Isolation describes how concurrent transactions interact.

Concurrent means happening at overlapping times.

Imagine two users trying to modify the same account simultaneously.

The database must control how those changes interact.

### Dirty Read

A dirty read happens when one transaction reads another transaction's uncommitted data.

Example:

- Transaction A changes balance to 100.
- Transaction B reads 100.
- Transaction A rolls back.
- Transaction B has read a value that never became committed.

### Non-repeatable Read

A transaction reads the same row twice and gets different committed values because another transaction changed it between the reads.

### Phantom Read

A transaction repeats a range query and sees additional or missing rows because another transaction inserted or deleted matching rows.

### Snapshot Isolation

A transaction reads from a consistent snapshot of database state.

MVCC makes this possible by maintaining multiple versions of data.

TiDB uses MVCC and provides transaction isolation behavior that should be understood in the context of its supported isolation levels and configuration.

Do not assume the behavior of every database's `SERIALIZABLE` or `REPEATABLE READ` implementation is identical.

## 6.3 Optimistic Transactions

An optimistic transaction assumes conflicts are relatively uncommon.

It allows work to proceed and checks for conflicts during commit processing.

Conceptually:

```text
Read data
   |
   v
Perform application logic
   |
   v
Prepare writes
   |
   v
Check conflicts
   |
   +---- No conflict ---> Commit
   |
   +---- Conflict ------> Retry or fail
```

This can work well when conflicting writes are rare.

## 6.4 Pessimistic Transactions

A pessimistic transaction obtains locks to control conflicting writes.

A lock is a mechanism that restricts conflicting operations while a transaction is active.

Example:

```sql
BEGIN;

SELECT *
FROM accounts
WHERE account_id = 1
FOR UPDATE;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

COMMIT;
```

`FOR UPDATE` requests a locking read in a transaction.

This is useful when an application must coordinate updates to specific rows.

However, locks introduce their own costs:

- Waiting
- Contention
- Deadlocks
- Longer transaction duration

## 6.5 Transaction Conflicts

A conflict occurs when concurrent transactions attempt operations that cannot all be committed under the transaction rules.

Example:

```text
Transaction A reads product stock = 5
Transaction B reads product stock = 5

A attempts to sell 4
B attempts to sell 4
```

If both proceed without proper conflict control, stock could become negative.

A safe transaction must ensure the final committed result respects the application's rules.

## 6.6 Deadlocks

A deadlock occurs when transactions wait on each other in a cycle.

Example:

```text
Transaction A locks Row 1
Transaction B locks Row 2

Transaction A waits for Row 2
Transaction B waits for Row 1
```

Neither can proceed.

A database detects deadlocks and aborts one transaction so progress can continue.

Applications must be prepared to handle transaction errors and retry when appropriate.

## 6.7 Retry Logic

Distributed applications should not assume every transaction attempt will succeed.

A robust application can retry certain transient failures.

A transient failure is a temporary condition that may disappear if the operation is attempted again.

However, retrying must be safe.

### Idempotency

An operation is idempotent if repeating it produces the same intended final effect as performing it once.

Consider:

```text
Set account status = ACTIVE
```

Repeating this operation is generally safe.

But:

```text
Add ₹500 to account
```

Repeating it twice adds ₹1,000.

That is not naturally idempotent.

A common solution is an idempotency key.

An idempotency key is a unique identifier associated with a logical request. The application stores or checks that identifier to avoid processing the same request multiple times.

This is especially important in payment and order-processing systems.

## 6.8 Transaction Design Best Practices

1. Keep transactions short.
2. Avoid unnecessary network calls while a transaction is open.
3. Access rows in a consistent order when practical.
4. Handle transaction errors explicitly.
5. Retry only errors that are safe to retry.
6. Make business operations idempotent where possible.
7. Never assume that an application-level check alone prevents concurrent conflicts.

---

# 07. 🧱 Advanced Table Design — Partitioning

Let's understand partitioning properly.

## 7.1 What is partitioning?

Partitioning divides a logical table into smaller physical or logical pieces according to a partitioning rule.

Imagine a library with 1,000,000 books.

Instead of keeping every book in one giant section, you organize books into sections based on publication year.

A database can use similar organization.

For example:

```text
orders
  |
  +-- p2024
  |
  +-- p2025
  |
  +-- p2026
```

The application still queries the logical table:

```sql
SELECT *
FROM orders;
```

It does not need to manually query every partition.

## 7.2 Why partition?

Common reasons include:

- Managing large tables.
- Organizing time-based data.
- Removing old data efficiently.
- Restricting queries to relevant data ranges.
- Supporting selected maintenance operations.

Partitioning is not automatically a performance upgrade.

For many OLTP workloads, a well-indexed non-partitioned table can be simpler and faster.

## 7.3 Range Partitioning

Rows are assigned according to ranges of a partitioning value.

Example:

```sql
CREATE TABLE orders (
    order_id BIGINT NOT NULL,
    order_date DATE NOT NULL,
    amount DECIMAL(12,2),
    PRIMARY KEY (order_id, order_date)
)
PARTITION BY RANGE (YEAR(order_date)) (
    PARTITION p2024 VALUES LESS THAN (2025),
    PARTITION p2025 VALUES LESS THAN (2026),
    PARTITION p2026 VALUES LESS THAN (2027),
    PARTITION pmax VALUES LESS THAN MAXVALUE
);
```

Here:

- `p2024` stores rows with year values below 2025 that fall within its range.
- `p2025` covers the next range.
- `p2026` covers the following range.
- `pmax` catches values beyond those earlier boundaries.

The actual partitioning expression and boundaries determine which rows belong where.

## 7.4 List Partitioning

List partitioning assigns rows based on a set of discrete values.

For example, regions:

```text
North
South
East
West
```

A conceptual partition design might assign each region to a specific partition.

This is useful when values belong to clearly defined categories.

Check the current TiDB syntax and limitations before deploying a specific partition design.

## 7.5 Hash Partitioning

Hash partitioning uses a hash function to distribute rows among partitions.

A hash function converts an input value into a hash value.

The database uses that value to select a partition.

This can spread rows across partitions more evenly when the chosen key has a suitable distribution.

However, hash partitioning is not ideal for every range-query workload because a range of original key values may map to many partitions.

## 7.6 Partition Pruning

This is the most important performance concept in partitioning.

Partition pruning means skipping partitions that cannot contain the requested data.

Suppose:

```text
p2024 -> 2024 data
p2025 -> 2025 data
p2026 -> 2026 data
```

Query:

```sql
SELECT *
FROM orders
WHERE order_date >= '2025-01-01'
AND order_date < '2026-01-01';
```

If the optimizer can determine that only `p2025` can match, it can avoid scanning the other partitions.

That is partition pruning.

### Why is it useful?

Without pruning:

```text
Query
  |
  +--> Scan p2024
  |
  +--> Scan p2025
  |
  +--> Scan p2026
```

With pruning:

```text
Query
  |
  +--> Scan p2025 only
```

Fewer partitions can mean less work.

Whether pruning occurs depends on the query conditions and partitioning rules.

Use `EXPLAIN` to inspect the selected partitions.

## 7.7 Local Indexes

A local index belongs to an individual partition.

Conceptually:

```text
Partition p2024
   |
   +--> Local Index

Partition p2025
   |
   +--> Local Index

Partition p2026
   |
   +--> Local Index
```

If a query can prune to one partition, a local index can be effective.

But if the query needs to search every partition, it may need to access multiple local indexes.

## 7.8 Global Indexes

A global index provides an index across the partitioned table rather than maintaining only an independent index inside each partition.

This can help queries that do not include the partition key.

For example, suppose a table is partitioned by order date, but the application frequently searches by order ID.

A global index may provide a more direct lookup path.

The trade-off is additional index-maintenance and lookup complexity.

## 7.9 Partitioning vs Regions

Do not confuse these two concepts.

| Partition | Region |
|---|---|
| SQL-level table organization | TiKV storage-level key-range organization |
| Defined by table partitioning rules | Managed by TiKV and PD |
| Helps organize logical table data | Helps distribute and replicate storage |
| Visible in SQL table design | Part of distributed storage architecture |

A partition may itself span multiple Regions.

A Region is not the same thing as a SQL partition.

---

# 08. 📦 JSON and Semi-Structured Data

Real-world applications do not always store perfectly structured information.

Sometimes we receive data that has optional or changing fields.

For example, a product may have different specifications.

A phone:

```json
{
  "brand": "ExamplePhone",
  "ram": "8GB",
  "storage": "256GB"
}
```

A keyboard:

```json
{
  "brand": "ExampleKeys",
  "switch_type": "Mechanical",
  "layout": "US"
}
```

These records do not share exactly the same properties.

JSON is useful for storing such semi-structured data.

## 8.1 What is JSON?

JSON stands for JavaScript Object Notation.

It is a text-based data format that represents structured information using:

- Objects
- Arrays
- Strings
- Numbers
- Booleans
- Null values

Example:

```json
{
  "name": "Aman",
  "age": 20,
  "skills": ["C++", "Python", "SQL"],
  "active": true
}
```

JSON is widely used in APIs and application communication.

## 8.2 Creating a JSON column

```sql
CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(100),
    specifications JSON
);
```

Insert a record:

```sql
INSERT INTO products
(product_id, product_name, specifications)
VALUES
(
    1,
    'Mechanical Keyboard',
    '{"switch_type":"Red","layout":"US","wireless":true}'
);
```

## 8.3 Extracting JSON Values

TiDB supports JSON functions and operators for working with JSON values.

For example:

```sql
SELECT
    product_name,
    JSON_EXTRACT(specifications, '$.switch_type')
FROM products;
```

`JSON_EXTRACT` retrieves a value using a JSON path.

A JSON path describes where the desired value is located.

Here:

```text
$.switch_type
```

means the `switch_type` property of the root JSON object.

## 8.4 JSON Modification

JSON functions can also construct or modify JSON values.

For example, JSON modification functions can add or update properties.

Always check the exact function semantics and return types before using them in application logic.

## 8.5 The JSON Indexing Problem

Suppose we frequently run:

```sql
SELECT *
FROM products
WHERE JSON_EXTRACT(
    specifications,
    '$.switch_type'
) = 'Red';
```

We want to search by `switch_type` efficiently.

But ordinary indexing of an entire JSON document is not the same as indexing a particular extracted property.

One practical solution is a generated column.

## 8.6 Generated Columns

A generated column obtains its value from an expression rather than directly from an application-provided value.

Example:

```sql
CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(100),
    specifications JSON,

    switch_type VARCHAR(30)
        GENERATED ALWAYS AS (
            JSON_UNQUOTE(
                JSON_EXTRACT(
                    specifications,
                    '$.switch_type'
                )
            )
        ) VIRTUAL
);
```

Let's decode this.

- `GENERATED ALWAYS AS`: the database calculates the column.
- `JSON_EXTRACT`: extracts a JSON value.
- `JSON_UNQUOTE`: removes JSON string quoting.
- `VIRTUAL`: calculates the value when it is read rather than storing it as an ordinary stored generated value.

A generated column can be indexed:

```sql
CREATE INDEX idx_switch_type
ON products(switch_type);
```

Now:

```sql
SELECT *
FROM products
WHERE switch_type = 'Red';
```

can use the generated-column index when the optimizer considers it appropriate.

### Virtual vs Stored Generated Columns

| Virtual | Stored |
|---|---|
| Calculated when read | Calculated when written or updated |
| Does not occupy ordinary stored-column space | Occupies storage |
| Can save storage | Can improve read efficiency |
| May require repeated calculation | Uses stored generated values |

Both types have use cases.

The choice depends on read frequency, write frequency, storage cost, and expression complexity.

---

# 09. 📊 HTAP Engineering

Now let's revisit one of TiDB's major architectural capabilities.

## 9.1 OLTP

OLTP means Online Transaction Processing.

It describes systems that process many small operational transactions.

Examples:

- Creating orders
- Updating account balances
- Registering customers
- Processing payments
- Updating inventory

OLTP workloads usually care about:

- Low latency
- Transaction correctness
- Concurrent requests
- Fast point lookups
- Reliable updates

## 9.2 OLAP

OLAP means Online Analytical Processing.

It describes workloads that analyze large amounts of data.

Examples:

- Monthly sales reports
- Revenue analysis
- Customer behavior analysis
- Product performance
- Business intelligence

OLAP queries may scan large datasets and perform aggregations.

Example:

```sql
SELECT
    YEAR(order_date) AS sales_year,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY YEAR(order_date);
```

This query analyzes a large collection of orders.

## 9.3 Why are OLTP and OLAP different?

Consider an online shopping platform.

Customers are placing orders continuously.

At the same time, management wants a report showing sales across all regions.

The transaction workload wants quick updates.

The analytical workload wants to scan and aggregate a large amount of data.

These workloads can compete for resources.

Traditional architectures often separate transactional and analytical systems.

For example:

```text
Application
    |
    v
Transactional Database
    |
    v
Data Pipeline
    |
    v
Analytical Database
```

This creates extra infrastructure and data movement.

## 9.4 What is HTAP?

HTAP means Hybrid Transactional and Analytical Processing.

It combines transactional and analytical capabilities in a database architecture.

TiDB supports HTAP through:

- TiKV for row-oriented transactional storage.
- TiFlash for column-oriented analytical storage.

Conceptually:

```text
                  TiDB Server
                       |
              SQL Optimizer
                       |
             +---------+---------+
             |                   |
             v                   v
           TiKV               TiFlash
       Row-oriented        Column-oriented
       transactions         analytics
             |                   |
             +---------+---------+
                       |
                    Results
```

## 9.5 Row Storage vs Column Storage

### Row-oriented storage

A row-oriented format stores values belonging to a record together.

Conceptually:

```text
Customer 1: ID, Name, City, Age
Customer 2: ID, Name, City, Age
Customer 3: ID, Name, City, Age
```

This is suitable for many transactional operations because applications frequently access or modify complete records.

### Column-oriented storage

A column-oriented format stores values of the same column together.

Conceptually:

```text
IDs:   1, 2, 3
Names: Aman, Riya, Rahul
Cities: Varanasi, Delhi, Lucknow
Ages: 20, 21, 19
```

This can be efficient for analytical queries that read a few columns from many rows.

For example:

```sql
SELECT AVG(age)
FROM customers;
```

The query only needs the age column.

A column-oriented representation can avoid reading unrelated columns.

## 9.6 TiFlash Replicas

TiFlash is a columnar analytical storage engine integrated with TiDB.

It maintains data through an asynchronous learner-replica mechanism associated with TiKV's Raft replication.

A learner replica receives replicated data but does not participate in voting as a normal Raft voter.

Because replication is asynchronous, TiFlash may temporarily lag behind TiKV.

TiDB must consider consistency requirements when selecting TiFlash for a query.

## 9.7 Enabling a TiFlash Replica

For example:

```sql
ALTER TABLE orders SET TIFLASH REPLICA 1;
```

This requests one TiFlash replica for the table.

The replica is not necessarily ready immediately.

You must check its status before expecting analytical queries to use it.

Example:

```sql
SELECT *
FROM information_schema.tiflash_replica
WHERE TABLE_SCHEMA = 'shop'
AND TABLE_NAME = 'orders';
```

The exact metadata columns should be checked for your TiDB release.

## 9.8 How does the optimizer choose TiKV or TiFlash?

Suppose:

```sql
SELECT *
FROM orders
WHERE order_id = 101;
```

This is a small point lookup.

TiKV is usually the natural storage choice.

Now:

```sql
SELECT
    customer_id,
    SUM(amount)
FROM orders
GROUP BY customer_id;
```

This may scan and aggregate a large number of rows.

TiFlash may be more suitable.

The optimizer considers the query plan, statistics, available replicas, and consistency requirements.

**Important:** Creating a TiFlash replica does not guarantee that every analytical query will automatically use it.

Inspect the execution plan.

## 9.9 When HTAP is useful

Imagine a shopping platform.

Transactional operations:

- Place an order.
- Reduce inventory.
- Update payment status.

Analytical operations:

- Calculate daily revenue.
- Identify popular products.
- Compare regional sales.
- Analyze customer activity.

HTAP can allow these workloads to coexist within one database architecture.

However, workload isolation, resource sizing, and analytical query design still matter.

---

# 10. 🔄 MySQL Compatibility and Application Integration

TiDB supports the MySQL protocol and a broad range of MySQL-compatible SQL behavior.

This makes it easier for many existing MySQL applications to connect to TiDB.

But compatibility does not mean complete equivalence.

## 10.1 What is the MySQL protocol?

The MySQL protocol is a communication protocol used by clients and database servers.

A protocol defines how two systems exchange information.

A MySQL-compatible client driver can communicate with TiDB using the supported protocol.

For example, applications may use:

- MySQL command-line clients
- JDBC drivers
- Go MySQL drivers
- Python MySQL drivers
- Node.js MySQL libraries

The exact supported versions and behavior should be checked against the current TiDB compatibility documentation.

## 10.2 Why compatibility matters

Suppose an application already uses MySQL.

Moving to TiDB may allow it to reuse:

- Existing SQL patterns
- Application drivers
- Database connection libraries
- Many schema definitions
- Much of its application logic

This can reduce migration effort.

## 10.3 Compatibility is not identical behavior

Potential differences may involve:

- SQL syntax
- Data types
- System variables
- Stored-program features
- DDL behavior
- Transaction behavior
- Collations
- Unsupported or partially supported features

A **collation** defines rules for comparing and sorting text, including case sensitivity and character ordering.

For example, whether `Aman` and `aman` compare as equal can depend on the collation.

Do not assume that a query working on MySQL will always behave identically on every TiDB version.

## 10.4 Application Connection

A database connection is a communication session between an application and a database server.

Example using Python and a MySQL-compatible driver:

```python
import mysql.connector

connection = mysql.connector.connect(
    host="127.0.0.1",
    port=4000,
    user="root",
    password="",
    database="shop"
)

cursor = connection.cursor()

cursor.execute(
    "SELECT customer_id, full_name FROM customers"
)

for row in cursor.fetchall():
    print(row)

cursor.close()
connection.close()
```

The example assumes a local TiDB instance listening on port `4000` and an appropriately configured account.

Production applications must use secure credentials and appropriate connection settings.

## 10.5 Connection Pooling

A database connection takes resources to establish and maintain.

If every application request creates a brand-new connection, the application may waste time and resources.

Connection pooling maintains a reusable collection of database connections.

Conceptually:

```text
Application Requests
       |
       v
Connection Pool
       |
       +--> Connection 1
       |
       +--> Connection 2
       |
       +--> Connection 3
       |
       v
      TiDB
```

When a request finishes, the connection can return to the pool for reuse.

Important pool settings include:

- Maximum connections
- Minimum idle connections
- Connection timeout
- Idle timeout
- Maximum connection lifetime

Too few connections can create application-side waiting.

Too many connections can overload the database.

Connection pooling must be sized according to the workload and cluster capacity.

## 10.6 Parameterized Queries

Never build SQL by blindly joining user input into query strings.

Unsafe pattern:

```python
query = (
    "SELECT * FROM customers "
    "WHERE email = '" + user_email + "'"
)
```

This can create SQL injection vulnerabilities.

SQL injection occurs when malicious input changes the meaning of an SQL statement.

Use parameterized queries:

```python
cursor.execute(
    "SELECT * FROM customers WHERE email = %s",
    (user_email,)
)
```

The driver handles parameter binding.

This separates SQL structure from user-provided values.

---

# 11. 📡 Change Data Capture — TiCDC

Now we enter a very important integration topic.

Imagine your application stores orders in TiDB.

But another system needs to receive every new order:

- A search engine
- An analytics platform
- A message queue
- Another database
- A reporting service

How can we send changes continuously without repeatedly copying the entire database?

This is where Change Data Capture becomes useful.

## 11.1 What is CDC?

CDC stands for Change Data Capture.

It is a technique for detecting and delivering changes made to a database.

Changes can include:

- INSERT
- UPDATE
- DELETE

For example:

```sql
INSERT INTO orders
(order_id, customer_id, amount)
VALUES
(101, 1, 500);
```

A CDC system captures the resulting change and makes it available to another system.

## 11.2 What is TiCDC?

TiCDC is TiDB's change-data-capture component.

It captures incremental data changes from TiKV change logs, processes them, and sends them to downstream systems.

A downstream system is the destination that receives the replicated changes.

Examples include:

- Another TiDB cluster
- MySQL-compatible databases
- Kafka
- Supported object-storage destinations

## 11.3 TiCDC Architecture

Conceptually:

```text
                  TiDB Cluster
                       |
                       v
                     TiKV
                       |
                 Change Logs
                       |
                       v
                     TiCDC
                       |
              Sort and Process
                       |
                       v
                    Sink
                       |
          +------------+------------+
          |            |            |
          v            v            v
        MySQL         Kafka       TiDB
```

Let's understand the important terms.

### Change Log

A change log records changes that have occurred.

TiCDC uses TiKV's change-log mechanisms to capture data modifications.

### Capture

A Capture is a TiCDC process that participates in processing change data.

Multiple TiCDC nodes can be deployed for availability and workload distribution.

### Changefeed

A changefeed is a replication task describing which changes should be delivered and where they should go.

Imagine a changefeed as an instruction:

```text
Capture changes from:
    shop.orders

Send them to:
    Kafka
```

A changefeed has configuration such as:

- Source filtering
- Starting timestamp
- Sink destination
- Protocol
- Replication options

### Sink

A sink is the destination interface through which TiCDC writes changes.

For example, a MySQL sink writes changes into a MySQL-compatible database.

A Kafka sink publishes events to Kafka.

## 11.4 What is Kafka?

Apache Kafka is a distributed event-streaming platform.

It allows systems to publish, store, and consume streams of events.

An event is a record describing something that happened.

Example:

```json
{
  "event_type": "ORDER_CREATED",
  "order_id": 101,
  "customer_id": 1,
  "amount": 500
}
```

A producer publishes events.

A consumer reads events.

A topic is a named stream in Kafka to which related events are published.

A partition is a subdivision of a Kafka topic used to distribute storage and processing.

Kafka is useful when many independent systems need to receive data changes.

## 11.5 TiCDC and Kafka Integration

Conceptually:

```text
Application
    |
    v
   TiDB
    |
    v
  TiKV
    |
    v
  TiCDC
    |
    v
  Kafka Topic
    |
    +--> Analytics Consumer
    |
    +--> Search Consumer
    |
    +--> Notification Consumer
```

One database change can be consumed by multiple independent applications.

This reduces tight coupling between systems.

**Loose coupling** means systems communicate through a defined interface without requiring each one to know the internal implementation of the others.

## 11.6 Exactly-once vs At-least-once

This distinction is critical.

### At-least-once delivery

An event is delivered one or more times.

A duplicate can occur if the sender retries after a failure.

### At-most-once delivery

An event is delivered zero or one time.

A failure may cause an event to be lost.

### Exactly-once processing

The system aims to ensure that each logical event has one effective result.

This requires more than simply sending each message once.

It involves coordination, deduplication, transactional behavior, and application design.

TiCDC documentation describes delivery and consistency guarantees that depend on the sink and configuration.

Do not assume every destination receives exactly-once end-to-end processing automatically.

Design consumers to handle duplicate events safely.

## 11.7 Idempotent Consumers

A consumer is the application that receives and processes events.

An idempotent consumer can safely process the same logical event more than once without causing duplicate business effects.

Example:

An order event has ID `ORDER-101`.

Before processing it, the consumer checks whether that event ID has already been applied.

If it has, the consumer skips duplicate processing.

This is especially important for:

- Payment systems
- Inventory updates
- Notification delivery
- Financial records

## 11.8 TiCDC Replication Ordering

Distributed changes may be captured from multiple storage nodes.

TiCDC must process and order these changes appropriately.

A **resolved timestamp** represents a progress boundary indicating that changes before a particular timestamp have been resolved according to the replication protocol.

It helps consumers understand how far replication has progressed.

However, replication ordering and transaction guarantees depend on the sink and configuration.

For example, TiCDC's documented MySQL sink behavior does not guarantee that all downstream transactions execute in exactly the same order as upstream transactions.

Understand the destination's guarantees before building business logic around them.

## 11.9 Practical TiCDC Use Cases

### Use case 1: Real-time analytics

```text
TiDB -> TiCDC -> Kafka -> Analytics Application
```

The analytics application receives ongoing changes.

### Use case 2: Search indexing

```text
TiDB -> TiCDC -> Kafka -> Search Indexer
```

The search indexer updates searchable documents when database records change.

### Use case 3: Database replication

```text
Primary TiDB -> TiCDC -> Secondary TiDB
```

A secondary cluster receives incremental changes.

This can support disaster-recovery architectures, subject to the required consistency and recovery design.

### Use case 4: Cache updates

```text
TiDB -> TiCDC -> Cache Consumer -> Redis
```

A consumer updates or invalidates cache entries when relevant records change.

A cache is a faster-access data store used to avoid repeatedly reading the primary database for the same information.

## 11.10 TiCDC Limitations to Understand

TiCDC is powerful, but it is not a magical copy-everything button.

Important considerations include:

- Replication lag
- Downstream availability
- Duplicate delivery
- DDL compatibility
- Table-key requirements
- Sink-specific transaction guarantees
- Filtering rules
- Changefeed errors
- Resource consumption

TiCDC generally requires tables to have a valid index for replication, subject to documented exceptions and configuration such as forced replication.

Read the current TiCDC restrictions before designing a production pipeline.

---

# 12. 🧪 Practical Engineering Workshop

Enough theory. Let's build something.

We will create a small shopping database and apply the concepts we just learned.

## 12.1 Project Scenario

We are building a mini online shopping backend.

It needs to support:

- Customers
- Products
- Orders
- Order items
- Product searches
- Customer order history
- Revenue reports

## 12.2 Create the Database

```sql
CREATE DATABASE ecommerce;

USE ecommerce;
```

## 12.3 Create Customers

```sql
CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    city VARCHAR(80),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uk_email (email)
);
```

Why a unique email index?

Because two customer accounts should not accidentally share the same email address if that is the application's identity rule.

## 12.4 Create Products

```sql
CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(80),
    price DECIMAL(12,2) NOT NULL,
    specifications JSON
);
```

Why `DECIMAL` for money?

Because decimal types represent fixed-precision decimal values.

Floating-point types can introduce representation and rounding surprises.

For monetary amounts, choose an appropriate decimal precision and scale.

## 12.5 Create Orders

```sql
CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL
);
```

## 12.6 Create Order Items

```sql
CREATE TABLE order_items (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,

    PRIMARY KEY (order_id, product_id)
);
```

This table connects orders and products.

## 12.7 Insert Sample Data

```sql
INSERT INTO customers
(customer_id, full_name, email, city)
VALUES
(1, 'Aman Singh', 'aman@example.com', 'Varanasi'),
(2, 'Riya Sharma', 'riya@example.com', 'Delhi'),
(3, 'Rahul Verma', 'rahul@example.com', 'Lucknow');
```

```sql
INSERT INTO products
(product_id, product_name, category, price, specifications)
VALUES
(101, 'Mechanical Keyboard', 'Accessories', 2500,
 '{"switch":"Red","wireless":true}'),

(102, 'Gaming Mouse', 'Accessories', 1500,
 '{"dpi":16000,"wireless":false}'),

(103, 'Monitor', 'Display', 12000,
 '{"size":"27 inch","refresh_rate":"144Hz"}');
```

```sql
INSERT INTO orders
(order_id, customer_id, status, total_amount)
VALUES
(1001, 1, 'PAID', 4000),
(1002, 2, 'PAID', 12000),
(1003, 1, 'PENDING', 1500);
```

```sql
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1001, 101, 1, 2500),
(1001, 102, 1, 1500),
(1002, 103, 1, 12000),
(1003, 102, 1, 1500);
```

## 12.8 Query 1 — Customer Order History

```sql
SELECT
    c.customer_id,
    c.full_name,
    o.order_id,
    o.status,
    o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.customer_id = 1;
```

Concepts used:

- JOIN
- WHERE
- Table aliases
- Primary-key relationship

## 12.9 Query 2 — Customer Spending

```sql
SELECT
    c.customer_id,
    c.full_name,
    SUM(o.total_amount) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.status = 'PAID'
GROUP BY
    c.customer_id,
    c.full_name;
```

Concepts used:

- JOIN
- Filtering
- GROUP BY
- SUM

## 12.10 Query 3 — Best-Selling Products

```sql
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;
```

Concepts used:

- Multi-table JOIN
- Aggregation
- Sorting

## 12.11 Query 4 — Create an Index

Suppose customer order history is frequently requested.

```sql
CREATE INDEX idx_orders_customer
ON orders(customer_id);
```

Now inspect:

```sql
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;
```

Ask yourself:

- Is the index used?
- How many rows are estimated?
- Is a table scan selected?
- Does the query return a large percentage of the table?

Do not assume the index must be used. The optimizer may choose a different plan if it estimates that plan to be cheaper.

## 12.12 Query 5 — Investigate Actual Performance

```sql
EXPLAIN ANALYZE
SELECT
    customer_id,
    SUM(total_amount)
FROM orders
WHERE status = 'PAID'
GROUP BY customer_id;
```

Inspect:

- Actual rows
- Estimated rows
- Execution time
- Scan operators
- Aggregation operators
- Whether filters were pushed down

This is how engineers investigate performance instead of guessing.

---

# 13. 🩺 Performance Investigation — Think Like a Database Engineer

A production query becomes slow.

What do you do?

Not this:

> Add five random indexes and pray to the database gods. 😭

Instead, follow a repeatable process.

## 13.1 Step 1 — Reproduce the Problem

Find:

- The exact SQL statement.
- Its parameters.
- The table sizes.
- The relevant schema.
- The time period when it became slow.
- Whether the problem affects one query or many queries.

A query without its real parameters may behave very differently.

## 13.2 Step 2 — Inspect the Execution Plan

```sql
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 101;
```

Look for:

- Table scans
- Index scans
- Estimated rows
- Join strategy
- Sort operators
- Aggregation operators

## 13.3 Step 3 — Compare Estimates with Actual Results

```sql
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 101;
```

If estimates are very different from actual row counts, investigate statistics and data distribution.

## 13.4 Step 4 — Check Index Design

Ask:

- Is there an index on the filtering column?
- Is the composite index ordered correctly?
- Is the query using the leftmost prefix?
- Could a covering index help?
- Is the index selective enough?
- Are too many rows being fetched after an index scan?

## 13.5 Step 5 — Check Data Movement

In TiDB, remote storage requests and distributed execution matter.

Ask:

- Is the query accessing many Regions?
- Is too much data being transferred?
- Can filters be pushed down?
- Is the query scanning unnecessary columns?
- Is a large join moving substantial data?

## 13.6 Step 6 — Check Application Behavior

The database may not be the only source of the problem.

Check:

- N+1 queries
- Connection-pool configuration
- Repeated identical requests
- Excessively long transactions
- Large result sets
- Unnecessary application-side processing

## 13.7 Step 7 — Change One Thing and Measure

Example:

1. Record the original plan.
2. Add one suitable index.
3. Execute the same query.
4. Compare actual execution information.
5. Measure write overhead.
6. Keep or remove the change based on evidence.

This is controlled performance engineering.

---

# 14. 🧠 Engineering Design Decisions

Knowing syntax is not enough.

A good engineer understands trade-offs.

Let's examine some real decisions.

## 14.1 Should we index every column?

No.

More indexes can improve selected reads but increase write costs and storage.

Create indexes based on measured query patterns.

## 14.2 Should we partition every large table?

No.

Partitioning adds management and execution complexity.

A large table with good indexing may work perfectly without partitioning.

Partition when it solves a specific data-management or query-access problem.

## 14.3 Should we store everything in JSON?

No.

Use ordinary columns for stable, frequently queried, strongly structured properties.

Use JSON when flexible or semi-structured attributes are genuinely useful.

Frequently queried JSON properties may deserve generated columns and indexes.

## 14.4 Should we send every database change to Kafka?

Not necessarily.

CDC introduces additional infrastructure, operational responsibilities, and consistency considerations.

Use it when downstream systems actually need ongoing change events.

## 14.5 Should analytical queries always use TiFlash?

No.

A point lookup may be better served by TiKV.

An analytical scan may benefit from TiFlash.

The optimizer, query shape, replica availability, and consistency requirements all matter.

## 14.6 Should we always force a query plan?

No.

Hints can become harmful when data distribution or workload characteristics change.

Measure before forcing a plan.

---

# 15. 🎯 Module 02 Engineering Challenge

Now you are the database engineer.

Your task is to build and optimize a small e-commerce database.

## Challenge A — Schema Design

Create:

- Customers
- Products
- Orders
- Order Items

Requirements:

1. Choose appropriate data types.
2. Define primary keys.
3. Define suitable unique constraints.
4. Represent relationships.
5. Explain why you chose each key.

## Challenge B — SQL Engineering

Write queries to:

1. Find all customers from Delhi.
2. Find products priced above ₹5,000.
3. Find the total number of orders per customer.
4. Find customers who have never placed an order.
5. Calculate total revenue.
6. Find the three best-selling products.
7. Rank customers by total spending.
8. Find each customer's latest order.

## Challenge C — Index Engineering

Create suitable indexes for:

1. Searching customers by email.
2. Finding orders by customer ID.
3. Filtering orders by status and date.
4. Searching products by category and price.

For each index, explain:

- Which query benefits?
- Why is the column order appropriate?
- What write overhead does the index introduce?

## Challenge D — Query Optimization

For at least three queries:

1. Run `EXPLAIN`.
2. Record the selected operators.
3. Run `EXPLAIN ANALYZE`.
4. Compare estimated and actual rows.
5. Identify an improvement.
6. Measure again.

## Challenge E — Advanced Data Design

1. Add a JSON specifications column.
2. Create a generated column from one JSON property.
3. Index that generated column.
4. Create a partitioned order table in a separate experiment.
5. Compare queries with and without effective partition pruning.

## Challenge F — HTAP

If your TiDB deployment includes TiFlash:

1. Add a TiFlash replica to an analytical table.
2. Check replica availability.
3. Run a point lookup.
4. Run a large aggregation.
5. Inspect the execution plans.
6. Explain why different storage engines may be selected.

If TiFlash is unavailable in your local environment, document the expected architecture and perform this lab when you have an appropriate cluster.

## Challenge G — CDC

In a suitable TiDB environment:

1. Understand the TiCDC deployment requirements.
2. Create a changefeed.
3. Choose a downstream destination.
4. Insert a new record.
5. Observe the resulting change.
6. Investigate replication progress.
7. Explain how your consumer would handle duplicate events.

Do not run production replication commands against an environment containing important data without understanding the configuration and destination first.

---

# 16. 🎤 Interview Preparation

These questions test whether you understand the engineering decisions behind TiDB.

### SQL and Schema Design

**Q1. What is the difference between a primary key and a unique index?**

A primary key identifies each row and cannot contain NULL. A unique index enforces uniqueness according to its NULL semantics. A table has one primary-key constraint but can have multiple unique indexes.

**Q2. What is normalization?**

Normalization organizes relational data to reduce unnecessary duplication and prevent insertion, update, and deletion anomalies.

**Q3. What is denormalization?**

Denormalization intentionally introduces redundancy or precomputed information to improve selected read workloads.

**Q4. What is the difference between WHERE and HAVING?**

WHERE filters rows before grouping. HAVING filters groups after aggregation.

**Q5. What is a CTE?**

A Common Table Expression is a named query result defined using `WITH`.

### Indexing

**Q6. What is an index?**

An additional data structure that helps locate records efficiently.

**Q7. What is a composite index?**

An index containing multiple columns in a defined order.

**Q8. Explain the leftmost-prefix principle.**

A composite index is generally most useful when a query constrains its leading columns in index order.

**Q9. What is a covering index?**

An index that contains all columns needed by a particular query, potentially avoiding additional table-row lookups.

**Q10. Why not index every column?**

Indexes consume storage and add work to inserts, updates, and deletes.

### Query Optimization

**Q11. What is query optimization?**

Selecting an efficient execution strategy for a SQL query.

**Q12. What is a cost-based optimizer?**

An optimizer that estimates the cost of candidate plans and selects one based on those estimates.

**Q13. Difference between EXPLAIN and EXPLAIN ANALYZE?**

EXPLAIN displays the planned execution strategy. EXPLAIN ANALYZE executes the statement and provides actual runtime information.

**Q14. What are statistics?**

Information about table and column data distributions used by the optimizer to estimate query behavior.

**Q15. What is predicate pushdown?**

Moving filters closer to the data source to reduce unnecessary processing and data transfer.

### Transactions

**Q16. What is a deadlock?**

A circular waiting condition where transactions wait for locks held by one another.

**Q17. What is an idempotent operation?**

An operation whose repeated execution produces the same intended final effect as one execution.

**Q18. Optimistic vs pessimistic transactions?**

Optimistic transactions check for conflicts during commit processing, while pessimistic transactions use locks to control conflicting access.

### Partitioning

**Q19. What is partition pruning?**

Skipping partitions that cannot contain rows matching the query.

**Q20. Difference between local and global indexes?**

Local indexes belong to individual partitions. Global indexes provide indexing across the partitioned table.

### HTAP and CDC

**Q21. What is HTAP?**

Hybrid Transactional and Analytical Processing combines transactional and analytical workloads.

**Q22. Why does TiDB use TiFlash?**

TiFlash provides columnar analytical storage that can efficiently process suitable analytical queries.

**Q23. What is CDC?**

Change Data Capture detects and delivers database changes to other systems.

**Q24. What is TiCDC?**

TiDB's incremental data replication and change-data-capture component.

**Q25. Does CDC automatically guarantee exactly-once business processing?**

No. Delivery guarantees depend on the source, sink, and configuration. Consumers should be designed to handle duplicates safely.

---

# 17. 📚 Complete Technical Glossary

A quick reference for the technical terms introduced in this module.

| Term | Simple meaning |
|---|---|
| SQL | Language used to communicate with relational databases |
| CRUD | Create, Read, Update, Delete |
| Primary Key | Unique identifier for a row |
| Foreign Key | Constraint connecting related tables |
| Composite Key | Key containing multiple columns |
| Candidate Key | Minimal set of columns that uniquely identifies a row |
| Constraint | Rule applied to database values |
| NULL | Missing or unknown value |
| Aggregate | Calculation over multiple rows |
| JOIN | Operation connecting data from tables |
| Subquery | Query nested inside another query |
| CTE | Named temporary query result |
| Window Function | Calculation over related rows without collapsing them |
| Schema | Structural definition of a database |
| Normalization | Organizing data to reduce duplication and anomalies |
| Denormalization | Introducing redundancy for selected performance benefits |
| Index | Data structure for faster data lookup |
| Secondary Index | Index separate from primary row organization |
| Composite Index | Index containing multiple columns |
| Covering Index | Index containing all columns needed by a query |
| Selectivity | How effectively a condition narrows matching rows |
| Query Optimizer | Component choosing an execution strategy |
| Logical Plan | Description of required query operations |
| Physical Plan | Actual strategy for performing those operations |
| Cost Model | Method for estimating execution cost |
| EXPLAIN | Displays the execution plan |
| EXPLAIN ANALYZE | Executes a statement and reports runtime information |
| Statistics | Information describing data distribution |
| Predicate | Filtering condition |
| Predicate Pushdown | Executing a filter closer to data storage |
| Projection | Selecting particular columns |
| Hash Join | Join using a hash table |
| Merge Join | Join using ordered inputs |
| Index Join | Join using indexed lookups |
| Aggregation | Combining multiple rows into calculated results |
| Transaction | Logical unit of database work |
| Isolation | Rules controlling concurrent transaction visibility |
| Dirty Read | Reading uncommitted data |
| Non-repeatable Read | Repeated row reads returning different values |
| Phantom Read | Repeated range queries returning different matching rows |
| Lock | Mechanism controlling conflicting access |
| Deadlock | Circular transaction waiting |
| Idempotency | Repeating an operation without duplicating its intended effect |
| Partitioning | Dividing a logical table into partitions |
| Partition Pruning | Skipping irrelevant partitions |
| Local Index | Index associated with an individual partition |
| Global Index | Index covering a partitioned table globally |
| JSON | Structured text-based data format |
| Generated Column | Column calculated from an expression |
| Virtual Column | Generated value calculated when read |
| Stored Column | Generated value physically stored |
| OLTP | Online Transaction Processing |
| OLAP | Online Analytical Processing |
| HTAP | Hybrid Transactional and Analytical Processing |
| Columnar Storage | Storage organized by columns |
| Row-oriented Storage | Storage organized by rows |
| TiFlash | TiDB's columnar analytical storage engine |
| MySQL Protocol | Client-server communication protocol supported by TiDB |
| Connection Pool | Reusable collection of database connections |
| SQL Injection | Attack that manipulates SQL through unsafe input |
| CDC | Change Data Capture |
| TiCDC | TiDB's change-data-capture component |
| Changefeed | Configured incremental replication task |
| Capture | TiCDC process participating in change processing |
| Sink | Destination interface for replicated changes |
| Kafka | Distributed event-streaming platform |
| Topic | Named stream in Kafka |
| Partition (Kafka) | Subdivision of a Kafka topic |
| Producer | Application that publishes events |
| Consumer | Application that reads events |
| Event | Record describing something that happened |
| At-least-once | Delivery may happen more than once |
| At-most-once | Delivery happens zero or one time |
| Resolved Timestamp | Replication progress boundary |
| Downstream | Destination receiving replicated changes |
| Upstream | Source producing changes |
| Replication Lag | Delay between source changes and downstream availability |

---

# 18. ✅ Module 02 Completion Checklist

You should be able to explain and demonstrate every item below.

## SQL Engineering
- [ ] Create databases and tables.
- [ ] Insert, retrieve, update, and delete records.
- [ ] Filter, sort, and limit results.
- [ ] Use aggregate functions.
- [ ] Understand JOIN types.
- [ ] Write subqueries.
- [ ] Use CTEs and recursive CTEs.
- [ ] Use window functions.

## Schema Design
- [ ] Design entities and relationships.
- [ ] Choose primary and foreign keys.
- [ ] Understand composite keys.
- [ ] Explain 1NF, 2NF, and 3NF.
- [ ] Explain normalization and denormalization.

## Index Engineering
- [ ] Create primary and secondary indexes.
- [ ] Create unique indexes.
- [ ] Design composite indexes.
- [ ] Understand the leftmost-prefix principle.
- [ ] Explain covering indexes.
- [ ] Understand index selectivity.
- [ ] Explain index-maintenance costs.
- [ ] Inspect indexes.

## Query Optimization
- [ ] Understand logical and physical plans.
- [ ] Explain cost-based optimization.
- [ ] Read EXPLAIN output.
- [ ] Use EXPLAIN ANALYZE safely.
- [ ] Understand statistics.
- [ ] Run ANALYZE TABLE.
- [ ] Understand predicate pushdown.
- [ ] Understand projection pushdown.
- [ ] Explain common join algorithms.
- [ ] Investigate slow queries.

## Transactions
- [ ] Write transactions.
- [ ] Understand isolation.
- [ ] Explain optimistic transactions.
- [ ] Explain pessimistic transactions.
- [ ] Understand transaction conflicts.
- [ ] Explain deadlocks.
- [ ] Design safe retry logic.
- [ ] Understand idempotency.

## Advanced Table Design
- [ ] Understand partitioning.
- [ ] Explain range, list, and hash partitioning.
- [ ] Understand partition pruning.
- [ ] Distinguish local and global indexes.
- [ ] Distinguish partitions from Regions.

## JSON
- [ ] Store JSON values.
- [ ] Extract JSON properties.
- [ ] Understand JSON paths.
- [ ] Create generated columns.
- [ ] Index generated columns.
- [ ] Compare virtual and stored generated columns.

## HTAP
- [ ] Explain OLTP and OLAP.
- [ ] Explain HTAP.
- [ ] Distinguish row and column storage.
- [ ] Explain TiFlash.
- [ ] Understand asynchronous learner replication.
- [ ] Enable and inspect a TiFlash replica.
- [ ] Inspect storage-engine selection.

## Integration
- [ ] Understand MySQL protocol compatibility.
- [ ] Connect an application to TiDB.
- [ ] Use parameterized SQL.
- [ ] Understand connection pooling.
- [ ] Explain CDC.
- [ ] Understand TiCDC architecture.
- [ ] Explain changefeeds and sinks.
- [ ] Understand Kafka topics and consumers.
- [ ] Design idempotent event consumers.

---

# 🌸 Final Words — From Learning SQL to Thinking Like an Engineer

Listen, my friend. ❤️

A database engineer is not someone who simply memorizes:

```sql
CREATE INDEX ...
```

A database engineer asks:

- Why is this query slow?
- Which part of the execution plan is expensive?
- Is the index appropriate?
- Is the optimizer receiving accurate statistics?
- Are we transferring unnecessary data across the network?
- Is the transaction safe under concurrent requests?
- Will this design remain manageable when the table grows?
- Can another system receive these changes reliably?
- What happens if a consumer processes the same event twice?

That is the difference between **knowing database commands** and **understanding database engineering**.

Remember one principle:

> First understand the problem. Then understand the data. Then choose the design. Finally, measure whether your solution actually works.

Don't rush just to finish a module. Build the habit of asking *why*.

And whenever a query behaves strangely, don't panic. Sit with the execution plan, inspect the evidence, and solve the problem one step at a time. 🪷

**Module 02 is complete when you can build, explain, measure, and improve a working TiDB application — not merely when you have read every heading.**
