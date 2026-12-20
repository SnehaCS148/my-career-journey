# PostgreSQL L1 — Module 29: Advanced DML, UPSERT and RETURNING 🚀

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Mastery Level:** L1 — Understand  
> **Technology:** PostgreSQL  
> **Previous Module:** 28 — SQL Functions, Expressions and Operators  
> **Next Module:** 30 — JSON and JSONB Engineering

---

# 🎯 1. Mission Briefing — From Reading Data to Changing Reality

Imagine you are building an e-commerce application. 🛒

A customer performs these actions:

1. Creates an account.
2. Places an order.
3. Changes their delivery address.
4. Adds another product.
5. Cancels an order.

Where does all this information go?

Into the database.

But there is a problem: databases must modify information without accidentally destroying existing records or creating inconsistent states.

For example:

- What happens if an order is submitted twice?
- What if two customers update the same inventory item?
- How do we know which row was actually updated?
- How can we insert a record if it does not exist, but update it if it already exists?

These are the problems this module addresses.

Our mission:

**Understand how PostgreSQL performs safe, predictable and application-friendly data modification.** 🧠

---

# 🌉 2. Knowledge Bridge — What Is DML?

Before going deeper, remember the major SQL command categories.

| Category | Full form | Purpose |
|---|---|---|
| DDL | Data Definition Language | Define database structures |
| DML | Data Manipulation Language | Insert, update and delete data |
| DQL | Data Query Language | Retrieve data |
| DCL | Data Control Language | Manage permissions |
| TCL | Transaction Control Language | Manage transactions |

Examples:

| Command | Category | Purpose |
|---|---|---|
| CREATE | DDL | Create an object |
| ALTER | DDL | Modify an object |
| INSERT | DML | Insert records |
| UPDATE | DML | Modify records |
| DELETE | DML | Delete records |
| SELECT | DQL | Retrieve records |
| GRANT | DCL | Grant privileges |
| COMMIT | TCL | Confirm transaction |

Some textbooks classify SELECT differently, and SQL command categorisation can vary by teaching convention.

For our PostgreSQL engineering journey, the important distinction is what each command actually does.

## 2.1 The Data Modification Lifecycle

```text
             APPLICATION
                  |
                  v
          DATABASE REQUEST
                  |
                  v
          +---------------+
          |   VALIDATION  |
          +---------------+
                  |
                  v
          +---------------+
          |   DML COMMAND |
          +---------------+
                  |
         +--------+--------+
         |        |        |
         v        v        v
       INSERT   UPDATE   DELETE
         |        |        |
         +--------+--------+
                  |
                  v
          RETURNING RESULT
                  |
                  v
          APPLICATION RESPONSE
```

Notice something important.

A database modification is not complete from the application's perspective merely because a SQL command was executed.

The application often needs to know what changed.

That is where RETURNING becomes extremely useful.

---

# 🧱 3. Prepare Our Engineering Database

We will use a small e-commerce database throughout this module.

Create a products table:

```sql
CREATE TABLE products (
    product_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Create an orders table:

```sql
CREATE TABLE orders (
    order_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'PENDING',
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Insert initial product data:

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Laptop', 65000, 10),
    ('Keyboard', 1500, 30),
    ('Mouse', 800, 50),
    ('Monitor', 12000, 15);
```

Inspect:

```sql
SELECT * FROM products;
```

Our database is ready. 🎉

---

# 📥 4. INSERT — Adding New Records

INSERT adds new rows to a table.

Think of a database table as a register.

When a new student joins a university, a new row is added to the student register.

Similarly, when a customer places an order, a new order record is inserted.

## 4.1 Basic INSERT Syntax

```sql
INSERT INTO table_name
    (column1, column2, column3)
VALUES
    (value1, value2, value3);
```

Example:

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Headphones', 2500, 20);
```

PostgreSQL inserts one new product.

## 4.2 Why Should We Specify Column Names?

Consider:

```sql
INSERT INTO products
VALUES (5, 'Headphones', 2500, 20, CURRENT_TIMESTAMP);
```

This depends on the exact table column order and identity configuration.

It is easier to make mistakes.

Prefer:

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Headphones', 2500, 20);
```

The identity column is generated automatically.

**Engineering rule:** Explicitly specify target columns unless there is a compelling reason not to.

## 4.3 Multi-Row INSERT

Instead of inserting records one at a time:

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Webcam', 3000, 15),
    ('Microphone', 4500, 10),
    ('USB Hub', 1200, 40);
```

This inserts multiple rows in one statement.

### Visualisation

```text
          INSERT REQUEST
                |
        +-------+-------+
        |       |       |
        v       v       v
      ROW 1   ROW 2   ROW 3
        |       |       |
        +-------+-------+
                |
                v
         DATABASE TABLE
```

This is generally more convenient and can reduce statement overhead compared with issuing separate INSERT statements.

## 4.4 INSERT with DEFAULT

You can allow PostgreSQL to use column defaults.

```sql
INSERT INTO products
    (product_name, price)
VALUES
    ('Laptop Stand', 1800);
```

The stock column receives its default value of zero.

Important distinction:

- Omitting a column can activate its DEFAULT.
- Explicitly inserting NULL does not mean DEFAULT.

For example:

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Laptop Stand', 1800, NULL);
```

This violates the NOT NULL constraint.

## 4.5 INSERT ... SELECT

What if you want to copy records from one table to another?

Use INSERT ... SELECT.

Create an archive table:

```sql
CREATE TABLE expensive_products (
    product_id INTEGER,
    product_name VARCHAR(100),
    price NUMERIC(10,2)
);
```

Insert products costing more than ₹10,000:

```sql
INSERT INTO expensive_products
    (product_id, product_name, price)
SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price > 10000;
```

This performs data insertion using the result of another query.

### Real Applications

- Copying records into archive tables.
- Importing selected records.
- Creating reporting datasets.
- Migrating data between tables.
- Building historical snapshots.

---

# 📤 5. RETURNING — Get the Modified Data Immediately

Now comes one of PostgreSQL's most useful features. ✨

Normally, after inserting a record, an application might execute another SELECT to retrieve the inserted row.

But PostgreSQL supports RETURNING.

It returns information from rows affected by an INSERT, UPDATE or DELETE.

## 5.1 INSERT ... RETURNING

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Gaming Mouse', 3500, 25)
RETURNING *;
```

PostgreSQL inserts the row and returns its resulting values.

You can return specific columns:

```sql
INSERT INTO products
    (product_name, price, stock)
VALUES
    ('Mechanical Keyboard', 5500, 12)
RETURNING
    product_id,
    product_name,
    price;
```

This is especially useful when the database generates an identity value.

The application can immediately obtain the generated product ID.

### Without RETURNING

```text
INSERT
  |
  v
SELECT AGAIN
  |
  v
FETCH INSERTED ROW
```

### With RETURNING

```text
INSERT
  |
  v
RETURNING
  |
  v
INSERTED ROW
```

One statement can perform the modification and provide its result.

---

# ✏️ 6. UPDATE — Modifying Existing Records

Imagine a product's price changes.

You do not want to create a new product.

You want to modify the existing row.

That is the purpose of UPDATE.

## 6.1 Basic UPDATE Syntax

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

Example:

```sql
UPDATE products
SET price = 70000
WHERE product_name = 'Laptop';
```

This changes the laptop price.

## 6.2 Updating Multiple Columns

```sql
UPDATE products
SET
    price = 72000,
    stock = 15,
    updated_at = CURRENT_TIMESTAMP
WHERE product_id = 1;
```

Multiple columns can be updated in one statement.

## 6.3 The Dangerous UPDATE Without WHERE

Consider:

```sql
UPDATE products
SET price = 1000;
```

What happens?

Every row in the products table receives the price 1000.

This is not a syntax error.

It is a valid SQL statement.

But it may be a disastrous business operation.

### Visualisation

Before:

```text
PRODUCT       PRICE
-------------------
Laptop        65000
Keyboard       1500
Mouse           800
Monitor       12000
```

After:

```text
PRODUCT       PRICE
-------------------
Laptop         1000
Keyboard       1000
Mouse          1000
Monitor        1000
```

**Golden rule:** Before executing an UPDATE, inspect the rows that match its WHERE condition.

For example:

```sql
SELECT *
FROM products
WHERE product_id = 1;
```

Then execute the corresponding UPDATE.

For important operations, use a transaction so that you can inspect the result before committing.

## 6.4 UPDATE with Expressions

PostgreSQL supports expressions inside UPDATE.

```sql
UPDATE products
SET price = price * 1.10
WHERE product_id = 1;
```

This increases the price by 10%.

Another example:

```sql
UPDATE products
SET stock = stock - 1
WHERE product_id = 1;
```

This decreases stock by one.

The calculation occurs inside the database.

## 6.5 UPDATE ... RETURNING

```sql
UPDATE products
SET price = 75000
WHERE product_id = 1
RETURNING *;
```

This returns the modified row.

You can also return only selected values:

```sql
UPDATE products
SET stock = stock - 2
WHERE product_id = 1
RETURNING
    product_name,
    stock;
```

---

# 🔗 7. UPDATE Using Information From Another Table

Sometimes an update depends on another table.

For example, an employee's department information may be stored separately.

PostgreSQL supports UPDATE ... FROM.

Create two tables:

```sql
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department_id INTEGER,
    department_name TEXT
);
```

Insert sample data:

```sql
INSERT INTO departments
VALUES
    (1, 'Engineering'),
    (2, 'Marketing');

INSERT INTO employees
VALUES
    (101, 'Aman', 1, NULL),
    (102, 'Riya', 2, NULL);
```

Update employee department names:

```sql
UPDATE employees e
SET department_name = d.department_name
FROM departments d
WHERE e.department_id = d.department_id;
```

The UPDATE uses the matching department row to determine the new value.

### Important Engineering Warning

The FROM relation should produce an unambiguous source row for each target row.

If multiple source rows match one target row, PostgreSQL does not guarantee which matching source row supplies the update value.

Design the join carefully.

---

# 🗑️ 8. DELETE — Removing Records

DELETE removes rows from a table.

Example:

```sql
DELETE FROM products
WHERE product_id = 4;
```

This deletes the product with ID 4.

## 8.1 DELETE with RETURNING

```sql
DELETE FROM products
WHERE product_id = 4
RETURNING *;
```

PostgreSQL returns the deleted row's values.

This is useful for:

- Auditing.
- Application responses.
- Logging.
- Understanding exactly which rows were removed.

## 8.2 DELETE Without WHERE

```sql
DELETE FROM products;
```

This removes all rows from the table.

The table structure remains.

The distinction:

| Command | Effect |
|---|---|
| DELETE | Removes selected rows |
| DELETE without WHERE | Removes all rows |
| DROP TABLE | Removes the table object and its data |
| TRUNCATE | Removes all rows using a different table-clearing mechanism |

DELETE without WHERE is not equivalent to DROP TABLE.

## 8.3 DELETE with USING

PostgreSQL supports DELETE ... USING.

Example:

```sql
DELETE FROM employees e
USING departments d
WHERE e.department_id = d.department_id
  AND d.department_name = 'Marketing'
RETURNING e.*;
```

This deletes employees belonging to Marketing.

Be extremely careful with multi-table deletion conditions.

---

# 🧹 9. DELETE vs TRUNCATE vs DROP

These commands are often confused in examinations and real development.

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Removes rows | Yes | Yes | Yes, with table |
| Removes structure | No | No | Yes |
| Supports WHERE | Yes | No | No |
| Supports RETURNING | Yes | No | No |
| Supports triggers | Row-level DELETE triggers | TRUNCATE triggers | Not ordinary row DELETE triggers |
| Typical purpose | Remove selected records | Empty a table | Remove an object |

Example:

```sql
DELETE FROM products
WHERE stock = 0;
```

```sql
TRUNCATE TABLE products;
```

```sql
DROP TABLE products;
```

### Important PostgreSQL Behaviour

TRUNCATE is transaction-safe in PostgreSQL: it can be rolled back if executed inside a transaction that is rolled back.

It also takes a strong table lock and has different trigger and foreign-key behaviour from DELETE.

TRUNCATE does not automatically reset identity sequences unless RESTART IDENTITY is specified.

---

# 🔁 10. UPSERT — INSERT or UPDATE?

Now we reach one of the most important concepts in this module. 🔥

Imagine a user has a shopping cart.

The application receives a request to add a product to the cart.

But what if the product already exists in that cart?

Should the application:

1. Insert another cart row?
2. Update the existing row?
3. Reject the operation?

Often, the desired behaviour is:

- Insert if the record does not exist.
- Update if it already exists.

This is called UPSERT.

UPSERT combines INSERT and UPDATE behaviour.

PostgreSQL implements it using:

```sql
INSERT ... ON CONFLICT
```

## 10.1 Why Do We Need UPSERT?

Consider a table:

```sql
CREATE TABLE user_settings (
    user_id INTEGER PRIMARY KEY,
    theme TEXT NOT NULL,
    language TEXT NOT NULL
);
```

Insert a user setting:

```sql
INSERT INTO user_settings
VALUES
    (101, 'dark', 'English');
```

Now try inserting the same user ID:

```sql
INSERT INTO user_settings
VALUES
    (101, 'light', 'Hindi');
```

PostgreSQL reports a unique constraint violation.

Why?

Because user_id is the primary key.

Two rows cannot have the same primary key.

But perhaps we want to update the existing setting instead.

Enter UPSERT.

## 10.2 ON CONFLICT DO NOTHING

```sql
INSERT INTO user_settings
VALUES
    (101, 'light', 'Hindi')
ON CONFLICT (user_id)
DO NOTHING;
```

If user_id 101 already exists, PostgreSQL does nothing.

The existing row remains unchanged.

If it does not exist, PostgreSQL inserts the new row.

## 10.3 ON CONFLICT DO UPDATE

```sql
INSERT INTO user_settings
VALUES
    (101, 'light', 'Hindi')
ON CONFLICT (user_id)
DO UPDATE
SET
    theme = EXCLUDED.theme,
    language = EXCLUDED.language;
```

If user_id 101 already exists, its theme and language are updated.

If it does not exist, a new row is inserted.

### What Is EXCLUDED?

EXCLUDED represents the proposed row that could not be inserted because of the conflict.

Imagine:

```text
EXISTING DATABASE ROW
---------------------
user_id = 101
theme = dark
language = English

NEW PROPOSED ROW
----------------
user_id = 101
theme = light
language = Hindi
```

The conflict occurs because both rows use user_id 101.

EXCLUDED allows us to access the proposed values.

```text
       NEW INSERT
           |
           v
     UNIQUE CONFLICT?
        /       \
      NO         YES
      |           |
      v           v
    INSERT     ON CONFLICT
                  |
                  v
              DO UPDATE
                  |
                  v
           USE EXCLUDED VALUES
```

## 10.4 Conditional UPSERT

You can update only when a condition is satisfied.

```sql
INSERT INTO user_settings
VALUES
    (101, 'light', 'Hindi')
ON CONFLICT (user_id)
DO UPDATE
SET
    theme = EXCLUDED.theme,
    language = EXCLUDED.language
WHERE user_settings.language <> EXCLUDED.language;
```

This performs the update only if the existing language differs from the proposed language.

If the WHERE condition is not satisfied, the conflicting row is not updated.

---

# 🛒 11. UPSERT in an E-Commerce Shopping Cart

Let's build a realistic shopping cart table.

```sql
CREATE TABLE cart_items (
    cart_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),

    UNIQUE (user_id, product_id)
);
```

Why is there a UNIQUE constraint on user_id and product_id?

Because one user should have only one cart row for a particular product in this design.

Now insert:

```sql
INSERT INTO cart_items
    (user_id, product_id, quantity)
VALUES
    (101, 5, 1);
```

Suppose the user adds the same product again.

We want to increase quantity rather than insert a duplicate.

```sql
INSERT INTO cart_items
    (user_id, product_id, quantity)
VALUES
    (101, 5, 1)
ON CONFLICT (user_id, product_id)
DO UPDATE
SET quantity =
    cart_items.quantity + EXCLUDED.quantity
RETURNING *;
```

Result:

- If the cart item does not exist, insert quantity 1.
- If it exists with quantity 1, increase it to 2.
- If it exists with quantity 5, increase it to 6.

This is a practical UPSERT.

### Why Is This Better Than SELECT-Then-INSERT?

A naive application might:

1. SELECT to check whether the row exists.
2. INSERT if absent.
3. UPDATE if present.

Two application requests can perform the SELECT simultaneously and both conclude that the row does not exist.

Then both try to insert.

This is a race condition.

UPSERT delegates conflict handling to PostgreSQL's unique-index and transaction machinery.

It provides an atomic conflict-handling operation.

---

# ⚔️ 12. UPSERT and Concurrency

Let's understand the race condition visually.

Two application requests arrive at almost the same time.

```text
          REQUEST A          REQUEST B
              |                  |
              v                  v
         CHECK ROW          CHECK ROW
              |                  |
              v                  v
          NOT FOUND           NOT FOUND
              |                  |
              v                  v
          INSERT             INSERT
              |                  |
              v                  v
          SUCCESS          UNIQUE CONFLICT
```

A naive SELECT-then-INSERT workflow can fail.

A database-level UPSERT is designed to handle this conflict safely.

However, UPSERT does not automatically solve every concurrency problem.

For example:

- Business rules may involve multiple rows.
- External payment processing may need idempotency.
- Inventory reservation may require additional conditions.
- Multiple independent updates may require a transaction.

**Engineering lesson:** Atomic conflict handling is powerful, but business correctness still requires careful design.

---

# 🔐 13. Atomic UPDATE — Avoiding Lost Updates

Suppose an inventory item has 10 units.

Two customers attempt to purchase 7 units each.

A naive application might:

1. Read stock = 10.
2. Calculate new stock = 3.
3. Update stock = 3.

If both requests read 10 before either updates, both may attempt to set stock to 3.

The system could accidentally accept two orders despite having only 10 units.

Instead, use a conditional atomic UPDATE:

```sql
UPDATE products
SET stock = stock - 7
WHERE product_id = 1
  AND stock >= 7
RETURNING product_id, stock;
```

PostgreSQL performs the condition check and modification as part of one statement.

If stock is sufficient, the row is updated.

If stock is insufficient, no row is returned.

### Why Is This Better?

```text
             REQUEST
                |
                v
       CHECK STOCK >= REQUEST
                |
          +-----+-----+
          |           |
         YES          NO
          |           |
          v           v
      SUBTRACT      REJECT
          |
          v
      RETURN ROW
```

Concurrent updates to the same row are coordinated by PostgreSQL's locking and MVCC mechanisms.

This makes the operation substantially safer than an application-side read-calculate-write sequence.

However, a production order system may also need:

- An order transaction.
- Payment coordination.
- Idempotency.
- Reservation expiry.
- Failure compensation.

---

# 🔄 14. Data Modification Using CTEs

Remember Module 25?

We learned about Common Table Expressions.

CTEs can also be used with data modification.

PostgreSQL supports data-modifying statements inside WITH queries.

Example:

```sql
WITH updated_product AS (
    UPDATE products
    SET price = price * 1.05
    WHERE product_id = 1
    RETURNING product_id, price
)
SELECT *
FROM updated_product;
```

The UPDATE modifies the product.

The RETURNING result becomes available to the outer SELECT.

This can make complex data workflows easier to structure.

## 14.1 DELETE and Archive Using CTE

Suppose we want to remove discontinued products while preserving their records.

Create an archive table:

```sql
CREATE TABLE archived_products (
    product_id INTEGER,
    product_name TEXT,
    price NUMERIC(10,2),
    archived_at TIMESTAMPTZ
);
```

Now:

```sql
WITH deleted_products AS (
    DELETE FROM products
    WHERE stock = 0
    RETURNING
        product_id,
        product_name,
        price
)
INSERT INTO archived_products
    (product_id, product_name, price, archived_at)
SELECT
    product_id,
    product_name,
    price,
    CURRENT_TIMESTAMP
FROM deleted_products;
```

This performs deletion and archival as part of one SQL statement.

The data-modifying CTE executes once.

Its RETURNING output is consumed by the outer INSERT.

### Important Rules

- Data-modifying CTEs execute exactly once and to completion.
- Their RETURNING output communicates modified rows to other parts of the statement.
- Do not expect execution order between sibling data-modifying CTEs to be a simple top-to-bottom sequence.
- Avoid modifying the same row twice in one statement through multiple data-modifying CTEs.

---

# 🧰 15. MERGE — A Standardised Alternative for Conditional Data Modification

PostgreSQL also supports MERGE in modern versions.

MERGE can conditionally INSERT, UPDATE or DELETE based on whether source and target rows match.

Example:

```sql
CREATE TABLE inventory_source (
    product_id INTEGER PRIMARY KEY,
    stock INTEGER NOT NULL
);
```

```sql
INSERT INTO inventory_source
VALUES
    (1, 20),
    (2, 30);
```

MERGE:

```sql
MERGE INTO products AS target
USING inventory_source AS source
ON target.product_id = source.product_id

WHEN MATCHED THEN
    UPDATE
    SET stock = source.stock

WHEN NOT MATCHED THEN
    INSERT (product_id, product_name, price, stock)
    VALUES (
        source.product_id,
        'Imported Product',
        1000,
        source.stock
    );
```

This example demonstrates conditional matching and modification.

The exact columns and identity strategy must be designed consistently for a real application.

### UPSERT vs MERGE

| UPSERT | MERGE |
|---|---|
| Uses INSERT ... ON CONFLICT | Uses MERGE |
| Focuses on insertion conflicts | Supports multiple match-based actions |
| Conflict target generally uses unique constraints/indexes | Matches source and target through ON condition |
| Excellent for simple atomic insert-or-update operations | Useful for more complex synchronisation workflows |

PostgreSQL MERGE was introduced in PostgreSQL 15.

Check your installed server version before using it.

---

# 🏢 16. Real Industry Case Study — Payment Idempotency

Imagine a payment application.

A customer clicks Pay.

The network becomes slow.

The customer clicks Pay again.

Now the server receives two requests.

Should it charge the customer twice?

Absolutely not. 😅

This problem is related to idempotency.

An idempotency key identifies a logical request so that retries can be recognised.

Create a table:

```sql
CREATE TABLE payment_requests (
    payment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    idempotency_key TEXT NOT NULL UNIQUE,
    customer_id INTEGER NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    payment_status TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
```

Insert a request:

```sql
INSERT INTO payment_requests
    (
        idempotency_key,
        customer_id,
        amount,
        payment_status
    )
VALUES
    (
        'PAYMENT-REQ-001',
        101,
        2500,
        'PENDING'
    )
ON CONFLICT (idempotency_key)
DO NOTHING
RETURNING *;
```

If the same request is submitted again, the unique key prevents duplicate creation.

The application can then retrieve the existing request and determine its status.

### Important Production Distinction

Preventing duplicate request records is not the same as guaranteeing exactly-once payment processing.

Real payment systems also need:

- Provider-side idempotency.
- Transactional state transitions.
- Reconciliation.
- Retry handling.
- Failure recovery.
- Secure payment verification.

A database UPSERT is one building block, not the complete payment architecture.

---

# 🧯 17. Production Safety — How Engineers Avoid Data Disasters

Before modifying production data, engineers should understand the consequences.

## 17.1 Use Transactions

```sql
BEGIN;

UPDATE products
SET price = 50000
WHERE product_id = 1
RETURNING *;

-- Inspect the result.

ROLLBACK;
```

This demonstrates how to test a modification and undo it.

When satisfied, use COMMIT instead of ROLLBACK.

## 17.2 Use a SELECT Preview

Before:

```sql
DELETE FROM products
WHERE stock = 0;
```

Preview:

```sql
SELECT *
FROM products
WHERE stock = 0;
```

Verify the selected rows.

Then perform the deletion.

## 17.3 Check Affected Rows

RETURNING allows the application to inspect the actual modified rows.

A command tag can also report how many rows were affected.

## 17.4 Be Careful With Triggers

Triggers may execute additional logic during INSERT, UPDATE or DELETE.

A simple-looking UPDATE can therefore cause additional database changes.

Understand relevant triggers before executing production modifications.

## 17.5 Avoid Blind Retry

Some failures are transient.

Others are permanent.

For example:

- Serialization failures may require retrying the whole transaction.
- Unique violations may require a different business action.
- Invalid data may require correction.
- Permission errors require authorisation changes.

Do not retry every SQL error indiscriminately.

---

# 🔍 18. RETURNING and Application Engineering

Consider a backend application written in Python, Java or Node.js.

The application sends:

```sql
INSERT INTO orders
    (customer_name, total_amount)
VALUES
    ('Aman Singh', 2500)
RETURNING order_id, order_status, created_at;
```

PostgreSQL returns:

```text
order_id | order_status | created_at
---------+--------------+---------------------
101      | PENDING      | 2026-12-20 ...
```

The backend now knows:

- The generated order ID.
- The current order status.
- The database-generated timestamp.

It can return a response to the frontend.

This reduces unnecessary round trips and helps avoid retrieving a row using an unreliable assumption about its generated identifier.

**Important:** Use parameterised queries in application code. Never build SQL by blindly concatenating untrusted user input.

---

# 🧪 19. Complete Practical Laboratory

We will now combine the concepts into one mini-project.

## Project: Inventory Management Engine

Create a table:

```sql
CREATE TABLE inventory (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    stock INTEGER NOT NULL CHECK (stock >= 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);
```

Insert sample data:

```sql
INSERT INTO inventory
VALUES
    (1, 'Laptop', 10, 65000),
    (2, 'Keyboard', 20, 1500),
    (3, 'Mouse', 30, 800);
```

### Lab 1 — Insert a Product

```sql
INSERT INTO inventory
VALUES
    (4, 'Monitor', 15, 12000)
RETURNING *;
```

### Lab 2 — Update Price

```sql
UPDATE inventory
SET price = price * 1.10
WHERE product_id = 1
RETURNING *;
```

### Lab 3 — Reduce Stock

```sql
UPDATE inventory
SET stock = stock - 2
WHERE product_id = 2
  AND stock >= 2
RETURNING *;
```

### Lab 4 — Delete an Item

```sql
DELETE FROM inventory
WHERE product_id = 4
RETURNING *;
```

### Lab 5 — Build UPSERT

```sql
INSERT INTO inventory
VALUES
    (1, 'Laptop', 5, 65000)
ON CONFLICT (product_id)
DO UPDATE
SET stock = inventory.stock + EXCLUDED.stock
RETURNING *;
```

This increases existing laptop stock by five, or inserts the row if it does not exist.

### Lab 6 — Build a Conditional Stock Operation

```sql
UPDATE inventory
SET stock = stock - 5
WHERE product_id = 1
  AND stock >= 5
RETURNING product_id, stock;
```

### Lab 7 — Archive Removed Records

Build an archive workflow using DELETE ... RETURNING and a data-modifying CTE.

### Lab 8 — Test Transaction Rollback

Perform an update inside BEGIN and inspect the result.

Then execute ROLLBACK.

Verify that the original data remains.

---

# 🎓 20. AKTU Examination Preparation

## Important Definitions

**1. INSERT**

INSERT is a DML command used to add new records to a database table.

**2. UPDATE**

UPDATE modifies existing records in a database table.

**3. DELETE**

DELETE removes selected records from a database table.

**4. UPSERT**

UPSERT is an operation that inserts a record when it does not exist and updates the existing record when a specified conflict occurs.

**5. RETURNING**

RETURNING is a PostgreSQL clause that returns values from rows affected by INSERT, UPDATE or DELETE.

**6. ON CONFLICT**

ON CONFLICT specifies how PostgreSQL should handle a uniqueness or exclusion conflict during insertion.

**7. EXCLUDED**

EXCLUDED refers to the proposed row that could not be inserted because of a conflict.

**8. MERGE**

MERGE conditionally performs INSERT, UPDATE or DELETE operations based on matching source and target rows.

## Important Questions

1. Explain INSERT with syntax and examples.
2. Explain multi-row INSERT.
3. What is INSERT ... SELECT?
4. Explain UPDATE with an example.
5. What happens when UPDATE is executed without WHERE?
6. Explain DELETE and its syntax.
7. Differentiate DELETE, TRUNCATE and DROP.
8. Explain RETURNING in PostgreSQL.
9. What is UPSERT?
10. Explain ON CONFLICT DO NOTHING.
11. Explain ON CONFLICT DO UPDATE.
12. What is EXCLUDED?
13. Explain conditional UPSERT.
14. Explain UPDATE ... FROM.
15. Explain data-modifying CTEs.
16. Differentiate UPSERT and MERGE.
17. Explain atomic UPDATE with an inventory example.

---

# 🧠 21. GATE-Style Conceptual Questions

### Question 1

What happens when the following command executes?

```sql
UPDATE products
SET price = 1000;
```

**Answer:** Every row in the table is updated because there is no WHERE clause.

### Question 2

Which PostgreSQL clause returns the newly inserted row?

**Answer:** RETURNING.

### Question 3

What does ON CONFLICT DO NOTHING do?

**Answer:** It skips insertion when the specified conflict occurs.

### Question 4

What does EXCLUDED represent?

**Answer:** The proposed row that encountered a conflict during insertion.

### Question 5

What is the purpose of UPSERT?

**Answer:** To insert a new row or update an existing conflicting row.

### Question 6

Why is SELECT-then-INSERT potentially unsafe under concurrency?

**Answer:** Multiple transactions can simultaneously observe that a row does not exist and then attempt to insert it.

### Question 7

Can DELETE return deleted row values in PostgreSQL?

**Answer:** Yes, using DELETE ... RETURNING.

### Question 8

Does DELETE without WHERE remove the table structure?

**Answer:** No. It removes all rows but preserves the table.

### Question 9

What is the purpose of a conditional UPDATE?

**Answer:** To apply a modification only when a required condition is satisfied, such as sufficient inventory.

### Question 10

What is the difference between UPSERT and MERGE?

**Answer:** UPSERT handles insertion conflicts, while MERGE supports multiple conditional actions based on source-target matching.

---

# 🏆 22. Independent Engineering Challenges

### Challenge A — Student Registration System

Build a registration table that:

- Inserts new students.
- Prevents duplicate registration IDs.
- Updates existing student details.
- Returns the resulting record.

### Challenge B — Shopping Cart

Build a cart that increases product quantity when the same user adds the same product again.

### Challenge C — Inventory Reservation

Implement an atomic stock decrement that refuses insufficient inventory.

### Challenge D — Employee Management

Update employee records using information from another table.

### Challenge E — Archive Engine

Move discontinued products into an archive table while deleting them from the active table.

### Challenge F — Payment Idempotency

Prevent duplicate payment-request records using a unique idempotency key.

### Challenge G — Transaction Safety

Perform multiple modifications inside one transaction and demonstrate rollback.

### Challenge H — Data Synchronisation

Compare UPSERT and MERGE for a source-to-target synchronisation workflow.

---

# 🧭 23. Mastery Checklist

| Competency | Evidence |
|---|---|
| INSERT | Insert individual records |
| Multi-row INSERT | Insert multiple records |
| INSERT ... SELECT | Insert query results |
| UPDATE | Modify existing rows |
| UPDATE ... FROM | Update using another table |
| DELETE | Remove selected records |
| RETURNING | Retrieve affected rows |
| UPSERT | Insert or update on conflict |
| DO NOTHING | Skip conflicting insertions |
| DO UPDATE | Modify conflicting records |
| EXCLUDED | Access proposed row values |
| Atomic UPDATE | Safely modify shared values |
| Data-modifying CTE | Compose modification workflows |
| MERGE | Understand conditional data synchronisation |
| Transactions | Test and control modifications |
| Production safety | Avoid accidental data loss |

**Mastery standard:** You should be able to implement safe insert, update and delete operations, explain conflict handling, and design a simple UPSERT workflow without relying on blind trial and error.

---

# 🔗 24. Knowledge Bridge — Next Module

We have now learned how PostgreSQL modifies relational records.

But modern applications frequently need to store semi-structured information.

Consider a user profile:

```json
{
  "name": "Aman",
  "skills": ["C", "C++", "Python"],
  "preferences": {
    "theme": "dark",
    "language": "English"
  }
}
```

Should every field become a separate relational column?

Not necessarily.

Sometimes flexible document structures are useful.

PostgreSQL supports JSON and JSONB for this purpose.

Our next mission:

## Module 30 — JSON and JSONB Engineering

Topics:

1. What is JSON?
2. JSON vs JSONB.
3. JSON data types.
4. Storing JSON documents.
5. JSON extraction operators.
6. JSONB containment.
7. JSONB indexing.
8. JSON modification.
9. JSON aggregation.
10. JSON functions.
11. Relational data vs document data.
12. Hybrid database design.
13. Real application APIs and configuration storage.
14. Performance and indexing considerations.

---

# ❤️ Final Engineering Thought

A beginner sees INSERT, UPDATE and DELETE as three SQL commands.

An engineer sees something much more important:

- How records enter the system.
- How existing information changes.
- How conflicts are resolved.
- How concurrent requests interact.
- How accidental data loss is prevented.
- How the application learns what actually changed.

**Remember:** A database that stores information is useful. A database that preserves correctness while information changes is engineered properly. 🚀
