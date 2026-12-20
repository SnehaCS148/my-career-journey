# 🧠 Module 15 — User-Defined Functions, Procedures and Triggers

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `15-user-defined-functions-procedures-and-triggers.md`

---

# 🎯 1. Mission Brief — Make Your Database Programmable

Imagine you're developing a university management system. 🎓

Whenever a student submits examination marks, the system needs to:

1. Validate the marks.
2. Calculate the grade.
3. Update the result record.
4. Record who modified the marks.
5. Maintain an audit history.
6. Notify another application component if necessary.

One approach is to write all these operations inside your backend application.

But what happens when three different applications modify the same database?

- Web application.
- Android application.
- Administrative dashboard.

Would you duplicate the same business logic in all three applications? 🤯

That creates inconsistency and maintenance problems.

PostgreSQL provides programmable database features that help organise and execute database-side logic.

### 🎮 What you'll master

1. Understand user-defined functions.
2. Learn SQL-language functions.
3. Learn PL/pgSQL.
4. Understand parameters and return types.
5. Use variables and control-flow statements.
6. Create functions returning scalar values and tables.
7. Understand function volatility.
8. Learn procedures and `CALL`.
9. Understand functions versus procedures.
10. Create and manage triggers.
11. Understand BEFORE, AFTER and INSTEAD OF triggers.
12. Understand row-level and statement-level triggers.
13. Use NEW and OLD records.
14. Build audit logging.
15. Understand trigger security and performance.
16. Build a practical university automation system.

---

# 🗺️ 2. Knowledge Map — How We Reached Here

Let's connect our previous modules. 🔗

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
MODULE 15 — FUNCTIONS, PROCEDURES AND TRIGGERS
          |
          v
PROGRAMMABLE DATABASE ENGINEERING
```

You already know how to write SQL queries. 🧠

Now you'll learn how to package SQL logic, execute multi-step database operations and automate actions when database events occur.

---

# 🎬 3. First Understand the Three Characters

Before writing code, meet the three main characters of this module. 😎

| Feature | Function | Procedure | Trigger |
|---|---|---|---|
| Main purpose | Reusable computation or operation | Explicitly invoked operation | Automatic event-driven execution |
| How it runs | Usually called in an SQL expression or query | Called using CALL | Fires when its configured event occurs |
| Returns | Must have a declared return type | No function-style return value | Trigger function returns a trigger result |
| Typical use | Calculations, data retrieval, reusable logic | Multi-step operations | Auditing, validation, automatic actions |

### 🧠 Think of them like this

```text
FUNCTION
   |
   v
You ask for an answer
   |
   v
Database calculates and returns it


PROCEDURE
   |
   v
You give an instruction
   |
   v
Database performs an operation


TRIGGER
   |
   v
A database event happens
   |
   v
Database automatically invokes logic
```

### A simple real-world analogy

- Function = Calculator 🧮
- Procedure = Employee following an assigned task 📋
- Trigger = Automatic security alarm activated by an event 🚨

They are related, but they are not interchangeable.

---

# 🧩 4. What Is a User-Defined Function?

A **user-defined function (UDF)** is a reusable database routine created by a developer to perform a specific operation.

PostgreSQL already provides built-in functions such as:

```sql
SELECT UPPER('hello');
```

```sql
SELECT LENGTH('PostgreSQL');
```

```sql
SELECT NOW();
```

But what if your application needs its own calculation?

For example:

> Convert examination marks into a letter grade.

You could write a CASE expression every time.

Or create a reusable function:

```sql
calculate_grade(89)
```

The database returns:

```text
A
```

Now the same logic can be reused in many SQL statements.

---

# 🏗️ 5. Your First PostgreSQL Function

Let's create a simple function that adds two numbers.

```sql
CREATE FUNCTION add_numbers(
    a INTEGER,
    b INTEGER
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
    SELECT a + b;
$$;
```

Execute it:

```sql
SELECT add_numbers(10, 20);
```

Expected output:

| add_numbers |
|---:|
| 30 |

Congratulations! 🎉

You've created your first user-defined PostgreSQL function.

## 🔍 Understand every component

```sql
CREATE FUNCTION add_numbers(
    a INTEGER,
    b INTEGER
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
    SELECT a + b;
$$;
```

| Component | Meaning |
|---|---|
| CREATE FUNCTION | Creates a function |
| add_numbers | Function name |
| a INTEGER | First input parameter |
| b INTEGER | Second input parameter |
| RETURNS INTEGER | Declares the return type |
| LANGUAGE SQL | Specifies SQL as the implementation language |
| AS | Introduces the function body |
| $$ | Dollar-quoted function body |

### What is dollar quoting?

PostgreSQL uses dollar-quoted strings to make it easier to write function bodies containing quotes.

For example:

```sql
AS $$
    SELECT 'Hello PostgreSQL';
$$;
```

You can also use a tagged delimiter:

```sql
AS $function$
    SELECT 'Hello PostgreSQL';
$function$;
```

The opening and closing tags must match.

---

# 🧠 6. SQL Functions vs PL/pgSQL Functions

PostgreSQL supports multiple function languages.

Two particularly important choices are:

1. SQL.
2. PL/pgSQL.

## 6.1 SQL-language function

An SQL function contains SQL statements.

Example:

```sql
CREATE FUNCTION get_student_count()
RETURNS BIGINT
LANGUAGE SQL
AS $$
    SELECT COUNT(*)
    FROM students;
$$;
```

Execute:

```sql
SELECT get_student_count();
```

This is suitable for straightforward SQL operations.

## 6.2 PL/pgSQL function

PL/pgSQL is PostgreSQL's procedural programming language.

It supports:

- Variables.
- Conditional statements.
- Loops.
- Exception handling.
- Multiple SQL statements.
- Record processing.

Think of SQL as telling the database what data operation you want.

PL/pgSQL allows you to organise multiple operations into procedural logic.

### Example

```sql
CREATE FUNCTION calculate_square(number_value INTEGER)
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN number_value * number_value;
END;
$$;
```

Execute:

```sql
SELECT calculate_square(5);
```

Output:

```text
25
```

### SQL vs PL/pgSQL

| Feature | SQL | PL/pgSQL |
|---|---|---|
| Basic SQL queries | Yes | Yes |
| Variables | No procedural variables | Yes |
| IF / ELSE | No procedural IF block | Yes |
| Loops | No procedural loops | Yes |
| Exception blocks | Not as PL/pgSQL blocks | Yes |
| Multiple procedural steps | Limited to SQL function body semantics | Yes |
| Complex database workflows | Sometimes suitable | Often suitable |

**Important:** SQL-language functions can contain multiple SQL commands in supported forms, but they do not provide PL/pgSQL's procedural control-flow language.

---

# 📦 7. Function Parameters — Give Your Function Information

A function often needs input data.

For example, calculating a grade requires marks.

PostgreSQL supports parameter modes:

- IN
- OUT
- INOUT
- VARIADIC

## 7.1 IN parameter

An IN parameter supplies an input value.

```sql
CREATE FUNCTION double_number(value INTEGER)
RETURNS INTEGER
LANGUAGE SQL
AS $$
    SELECT value * 2;
$$;
```

Execute:

```sql
SELECT double_number(25);
```

Output:

```text
50
```

IN is the default parameter mode.

## 7.2 OUT parameter

An OUT parameter provides an output value.

```sql
CREATE FUNCTION calculate_statistics(
    IN marks INTEGER,
    OUT doubled_marks INTEGER,
    OUT squared_marks INTEGER
)
LANGUAGE SQL
AS $$
    SELECT
        marks * 2,
        marks * marks;
$$;
```

Execute:

```sql
SELECT *
FROM calculate_statistics(5);
```

Expected output:

| doubled_marks | squared_marks |
|---:|---:|
| 10 | 25 |

When OUT parameters are declared, PostgreSQL uses them to define the function's output structure.

## 7.3 INOUT parameter

An INOUT parameter provides an initial value and returns an updated value.

```sql
CREATE FUNCTION increase_value(
    INOUT value INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    value := value + 10;
END;
$$;
```

Execute:

```sql
SELECT increase_value(20);
```

Output:

```text
30
```

## 7.4 VARIADIC parameter

VARIADIC allows a function to receive a variable number of arguments of a specified array element type.

```sql
CREATE FUNCTION calculate_total(
    VARIADIC numbers INTEGER[]
)
RETURNS BIGINT
LANGUAGE SQL
AS $$
    SELECT COALESCE(SUM(value), 0)
    FROM unnest(numbers) AS value;
$$;
```

Execute:

```sql
SELECT calculate_total(10, 20, 30, 40);
```

Output:

```text
100
```

This is useful when a function must accept a flexible number of values.

---

# 🔁 8. RETURN — Send a Result Back

A function must follow its declared return contract.

For a scalar function:

```sql
CREATE FUNCTION get_bonus(marks NUMERIC)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN marks * 0.10;
END;
$$;
```

Execute:

```sql
SELECT get_bonus(80);
```

Output:

```text
8.00
```

## 8.1 RETURNS TABLE

What if a function needs to return multiple rows and columns?

Use `RETURNS TABLE`.

```sql
CREATE FUNCTION get_cse_students()
RETURNS TABLE (
    student_id INTEGER,
    student_name TEXT,
    marks NUMERIC
)
LANGUAGE SQL
AS $$
    SELECT
        s.student_id,
        s.student_name,
        s.marks
    FROM students AS s
    WHERE s.department = 'CSE';
$$;
```

Execute:

```sql
SELECT *
FROM get_cse_students();
```

The function behaves like a table-producing query source.

## 8.2 RETURNS SETOF

A function can also return a set of values of a specified type.

Example:

```sql
CREATE FUNCTION get_all_marks()
RETURNS SETOF NUMERIC
LANGUAGE SQL
AS $$
    SELECT marks
    FROM students
    ORDER BY marks DESC;
$$;
```

Execute:

```sql
SELECT *
FROM get_all_marks();
```

### Important distinction

| Return declaration | Meaning |
|---|---|
| RETURNS INTEGER | One integer result |
| RETURNS TEXT | One text result |
| RETURNS TABLE(...) | A set of rows with declared columns |
| RETURNS SETOF type | A set of values or composite rows of a type |
| RETURNS VOID | No meaningful result value |

A function returning a set may produce zero, one or many rows.

---

# 🧮 9. PL/pgSQL Variables

Now let's learn how functions remember intermediate values. 🧠

A variable is a named storage location used inside procedural code.

Imagine calculating a student's final result.

You may need:

- Marks.
- Percentage.
- Grade.
- Result status.

You can store intermediate calculations in variables.

### Basic structure

```sql
CREATE FUNCTION function_name()
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
DECLARE
    variable_name INTEGER;
BEGIN
    variable_name := 100;

    RETURN variable_name;
END;
$$;
```

The PL/pgSQL block contains:

| Section | Purpose |
|---|---|
| DECLARE | Declares variables |
| BEGIN | Starts executable statements |
| Statements | Perform operations |
| END | Ends the block |

### Assignment operator

PL/pgSQL uses:

```sql
variable_name := value;
```

Example:

```sql
total_marks := 450;
```

### A practical example

```sql
CREATE FUNCTION calculate_percentage(
    obtained_marks NUMERIC,
    maximum_marks NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    percentage NUMERIC;
BEGIN
    IF maximum_marks <= 0 THEN
        RAISE EXCEPTION 'Maximum marks must be greater than zero';
    END IF;

    percentage :=
        (obtained_marks / maximum_marks) * 100;

    RETURN ROUND(percentage, 2);
END;
$$;
```

Execute:

```sql
SELECT calculate_percentage(450, 500);
```

Output:

```text
90.00
```

Notice that we validated the input before performing the calculation.

This is important engineering practice.

---

# 🔀 10. Conditional Logic — IF, ELSIF and ELSE

Programs often need to make decisions.

For example:

```text
IF marks >= 90
    Grade A
ELSE IF marks >= 80
    Grade B
ELSE
    Grade C
```

PL/pgSQL provides conditional statements.

### Syntax

```sql
IF condition THEN
    statements;

ELSIF another_condition THEN
    statements;

ELSE
    statements;

END IF;
```

### Build a grade calculator

```sql
CREATE FUNCTION calculate_grade(marks NUMERIC)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    IF marks IS NULL OR marks < 0 OR marks > 100 THEN
        RAISE EXCEPTION 'Invalid marks: %', marks;

    ELSIF marks >= 90 THEN
        RETURN 'A+';

    ELSIF marks >= 80 THEN
        RETURN 'A';

    ELSIF marks >= 70 THEN
        RETURN 'B';

    ELSIF marks >= 60 THEN
        RETURN 'C';

    ELSE
        RETURN 'F';
    END IF;
END;
$$;
```

Execute:

```sql
SELECT calculate_grade(95);
```

Output:

```text
A+
```

Try:

```sql
SELECT calculate_grade(75);
```

Output:

```text
B
```

### Why check NULL explicitly?

Because comparisons involving NULL generally produce UNKNOWN.

A condition such as:

```sql
marks < 0
```

does not become TRUE when marks is NULL.

Validation must deliberately handle NULL when it is not an acceptable input.

---

# 🔄 11. CASE Expressions Inside Functions

You already learned CASE expressions in Module 09.

They can also be used inside PL/pgSQL.

```sql
CREATE FUNCTION get_grade(marks NUMERIC)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN CASE
        WHEN marks IS NULL OR marks < 0 OR marks > 100
            THEN 'INVALID'
        WHEN marks >= 90 THEN 'A+'
        WHEN marks >= 80 THEN 'A'
        WHEN marks >= 70 THEN 'B'
        WHEN marks >= 60 THEN 'C'
        ELSE 'F'
    END;
END;
$$;
```

For simple conditional expressions, CASE can be more concise than a long IF/ELSIF chain.

---

# 🔁 12. Loops — Repeat Instructions

Sometimes a program needs to repeat an operation.

Imagine processing a list of students.

Instead of writing the same instruction 100 times, you can use a loop.

PL/pgSQL provides:

- LOOP.
- WHILE.
- FOR.
- FOREACH.

## 12.1 Basic LOOP

```sql
DO $$
DECLARE
    counter INTEGER := 1;
BEGIN
    LOOP
        RAISE NOTICE 'Counter: %', counter;

        counter := counter + 1;

        EXIT WHEN counter > 5;
    END LOOP;
END;
$$;
```

Output messages:

```text
Counter: 1
Counter: 2
Counter: 3
Counter: 4
Counter: 5
```

## 12.2 WHILE loop

```sql
DO $$
DECLARE
    counter INTEGER := 1;
BEGIN
    WHILE counter <= 5 LOOP
        RAISE NOTICE 'Counter: %', counter;

        counter := counter + 1;
    END LOOP;
END;
$$;
```

The loop executes while its condition remains TRUE.

## 12.3 FOR loop

```sql
DO $$
DECLARE
    counter INTEGER;
BEGIN
    FOR counter IN 1..5 LOOP
        RAISE NOTICE 'Counter: %', counter;
    END LOOP;
END;
$$;
```

The integer FOR loop automatically iterates through the specified range.

## 12.4 FOREACH loop

FOREACH is useful for iterating through array elements.

```sql
DO $$
DECLARE
    number_value INTEGER;
    numbers INTEGER[] := ARRAY[10, 20, 30, 40];
BEGIN
    FOREACH number_value IN ARRAY numbers LOOP
        RAISE NOTICE 'Value: %', number_value;
    END LOOP;
END;
$$;
```

### Engineering warning

Loops are not automatically the best way to process database rows.

Set-based SQL operations are often more efficient than fetching rows and processing them one by one.

Prefer:

```sql
UPDATE students
SET marks = marks + 5
WHERE department = 'CSE';
```

over a procedural loop that updates every student individually.

Use procedural loops when they genuinely solve a problem that is difficult or unsuitable to express as a set-based operation.

---

# 🔎 13. SELECT INTO — Store Query Results in Variables

PL/pgSQL supports `SELECT ... INTO` to assign query results to variables.

Example:

```sql
CREATE FUNCTION get_student_marks(
    target_student_id INTEGER
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    student_marks NUMERIC;
BEGIN
    SELECT marks
    INTO student_marks
    FROM students
    WHERE student_id = target_student_id;

    RETURN student_marks;
END;
$$;
```

Execute:

```sql
SELECT get_student_marks(1);
```

### Important behaviour

If the query returns:

- One row: its value is assigned.
- Zero rows: target variables are set to NULL.
- Multiple rows: without STRICT, one row is assigned, but which row is not guaranteed without deterministic selection.

With STRICT:

```sql
SELECT marks
INTO STRICT student_marks
FROM students
WHERE student_id = target_student_id;
```

PostgreSQL raises an error if the query returns zero rows or more than one row.

### FOUND variable

PL/pgSQL provides a special Boolean variable named `FOUND`.

Example:

```sql
CREATE FUNCTION check_student(
    target_student_id INTEGER
)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
    student_name_result TEXT;
BEGIN
    SELECT student_name
    INTO student_name_result
    FROM students
    WHERE student_id = target_student_id;

    IF FOUND THEN
        RETURN student_name_result;
    ELSE
        RETURN 'Student not found';
    END IF;
END;
$$;
```

`FOUND` is updated by certain PL/pgSQL statements, including SELECT INTO and DML statements.

---

# 🚨 14. Exception Handling

What happens when a database operation fails?

For example:

- Division by zero.
- Missing record.
- Duplicate key.
- Invalid input.
- Constraint violation.

PL/pgSQL supports exception handling.

### Basic structure

```sql
BEGIN
    -- Statements

EXCEPTION
    WHEN condition_name THEN
        -- Error-handling statements
END;
```

### Example

```sql
CREATE FUNCTION safe_division(
    numerator NUMERIC,
    denominator NUMERIC
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN numerator / denominator;

EXCEPTION
    WHEN division_by_zero THEN
        RAISE NOTICE 'Division by zero is not allowed';
        RETURN NULL;
END;
$$;
```

Execute:

```sql
SELECT safe_division(10, 0);
```

The exception handler catches the division-by-zero error.

### RAISE levels

PostgreSQL supports several message levels:

| Level | Purpose |
|---|---|
| DEBUG | Debug information |
| LOG | Server log message |
| NOTICE | Informational message |
| WARNING | Warning message |
| EXCEPTION | Raises an error by default |

Example:

```sql
RAISE NOTICE 'Student ID: %', target_student_id;
```

### RAISE EXCEPTION

```sql
RAISE EXCEPTION 'Invalid student marks';
```

This raises an error and normally aborts the current transaction unless handled by an applicable exception block.

### Important engineering lesson

Do not catch every error and silently return success.

Error handling should preserve the actual meaning of failures.

---

# 🧠 15. Function Attributes — IMMUTABLE, STABLE and VOLATILE

Now we enter an important database optimisation concept.

PostgreSQL functions can be classified by volatility.

Volatility tells PostgreSQL how the function behaves with respect to repeated evaluations and database changes.

There are three major categories:

1. IMMUTABLE.
2. STABLE.
3. VOLATILE.

## 15.1 IMMUTABLE

An immutable function always returns the same result for the same arguments.

Example:

```sql
CREATE FUNCTION square_number(value INTEGER)
RETURNS INTEGER
LANGUAGE SQL
IMMUTABLE
AS $$
    SELECT value * value;
$$;
```

For the same input, the output is always the same.

## 15.2 STABLE

A stable function returns the same result for the same arguments within a single table scan under the same calling conditions.

It can depend on database information that may change between statements.

Example:

```sql
CREATE FUNCTION current_department_count()
RETURNS BIGINT
LANGUAGE SQL
STABLE
AS $$
    SELECT COUNT(*)
    FROM departments;
$$;
```

The result can change when the department table changes.

## 15.3 VOLATILE

A volatile function can return different results even for identical arguments within one query.

Example:

```sql
CREATE FUNCTION generate_random_value()
RETURNS DOUBLE PRECISION
LANGUAGE SQL
VOLATILE
AS $$
    SELECT random();
$$;
```

### Comparison

| Category | Behaviour |
|---|---|
| IMMUTABLE | Same arguments always produce the same result |
| STABLE | Same result within the relevant statement/scan conditions |
| VOLATILE | May change between evaluations |

### Important engineering rule

Never falsely declare a function IMMUTABLE merely to encourage optimisation.

Incorrect volatility declarations can cause PostgreSQL to make invalid optimisation assumptions.

Function volatility also affects whether functions are suitable for expression indexes, generated expressions and other database features.

---

# 🏢 16. SECURITY DEFINER vs SECURITY INVOKER

Database functions can execute with different privilege contexts.

### SECURITY INVOKER

The default behaviour.

The function executes using the privileges of the calling user.

```sql
CREATE FUNCTION get_public_student_count()
RETURNS BIGINT
LANGUAGE SQL
SECURITY INVOKER
AS $$
    SELECT COUNT(*)
    FROM students;
$$;
```

### SECURITY DEFINER

The function executes using the privileges of its owner.

```sql
CREATE FUNCTION get_student_count_admin()
RETURNS BIGINT
LANGUAGE SQL
SECURITY DEFINER
AS $$
    SELECT COUNT(*)
    FROM students;
$$;
```

### Visualise the difference

```text
SECURITY INVOKER

User calls function
        |
        v
Function uses caller privileges


SECURITY DEFINER

User calls function
        |
        v
Function uses owner privileges
```

### ⚠️ Security warning

SECURITY DEFINER functions can introduce privilege-escalation vulnerabilities if designed carelessly.

Important precautions include:

- Use a controlled search_path.
- Schema-qualify sensitive objects.
- Avoid unsafe dynamic SQL.
- Restrict EXECUTE privileges.
- Avoid writable schemas in the effective search_path.
- Audit the function owner and its privileges.

Example:

```sql
CREATE FUNCTION admin_student_count()
RETURNS BIGINT
LANGUAGE SQL
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
    SELECT COUNT(*)
    FROM public.students;
$$;
```

This is an illustrative pattern; the schemas in the search_path must be trusted and the function must be designed according to the application's actual security model.

---

# ⚙️ 17. What Is a Stored Procedure?

A **stored procedure** is a named database routine invoked explicitly using the `CALL` statement.

Functions and procedures are similar in that both can contain reusable database logic.

But they have different invocation and transaction semantics.

### Basic procedure

```sql
CREATE PROCEDURE say_hello()
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE 'Hello from PostgreSQL procedure';
END;
$$;
```

Execute:

```sql
CALL say_hello();
```

### Function vs procedure

| Function | Procedure |
|---|---|
| Invoked in SQL expressions or queries, depending on its return type | Invoked using CALL |
| Must declare a return type | Does not have a function-style RETURNS clause |
| Can return scalar or set results | Can return data through OUT/INOUT parameters |
| Cannot perform transaction control that is prohibited in functions | Can perform transaction control in permitted CALL contexts |
| Commonly used for computations and query results | Commonly used for explicit operations and workflows |

### Important concept

A procedure is not simply a function that returns nothing.

Its invocation model and transaction-control capabilities are different.

---

# 🔄 18. Building a Procedure with Parameters

Suppose a university administrator needs to increase marks for all students in a selected department.

We can create a procedure.

```sql
CREATE PROCEDURE increase_department_marks(
    target_department TEXT,
    bonus_marks NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF bonus_marks < 0 OR bonus_marks > 10 THEN
        RAISE EXCEPTION 'Bonus must be between 0 and 10';
    END IF;

    UPDATE students
    SET marks = LEAST(marks + bonus_marks, 100)
    WHERE department = target_department;

    RAISE NOTICE 'Marks updated for department %',
        target_department;
END;
$$;
```

Execute:

```sql
CALL increase_department_marks('CSE', 5);
```

This procedure:

1. Receives a department name.
2. Receives bonus marks.
3. Validates the bonus.
4. Updates matching student records.
5. Prints a notice.

### Important assumptions

This example assumes a `students` table containing `department` and `marks` columns.

In a production grading system, bonus policies should be authorised, auditable and tied to the relevant examination or academic rule.

---

# 🔐 19. Transaction Control Inside Procedures

This is a significant difference between functions and procedures.

A function cannot execute transaction-control statements such as COMMIT or ROLLBACK in the same way a procedure can.

A procedure can perform transaction control in permitted invocation contexts.

Example:

```sql
CREATE PROCEDURE transaction_example()
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO operation_log(message)
    VALUES ('First operation');

    COMMIT;

    INSERT INTO operation_log(message)
    VALUES ('Second operation');

    COMMIT;
END;
$$;
```

Invoke it in an eligible top-level context:

```sql
CALL transaction_example();
```

### Important restrictions

Transaction control inside procedures is not universally available.

Among the important restrictions:

- The procedure must be invoked in a context that permits transaction control.
- A `CALL` inside an explicit transaction block cannot freely commit or roll back that caller's transaction.
- Transaction control cannot be used in functions.
- Transaction control is restricted in exception blocks and other specific contexts.
- Nested procedure invocation rules matter.

### Practical rule

Use application-managed transactions for most ordinary business operations.

Use procedure-level transaction control only when its semantics are deliberately required.

---

# 🚨 20. What Is a Trigger?

Now meet one of the most powerful features of this module. 😎

A **trigger** is a database mechanism that automatically invokes a configured trigger function when a specified database event occurs.

Imagine a student changes their marks.

You want PostgreSQL to automatically record:

- Old marks.
- New marks.
- Student ID.
- Change timestamp.
- Database user.

Should every developer remember to write an audit INSERT after every UPDATE?

That is risky.

Someone will eventually forget it. 😭

A trigger can automatically execute the audit logic when the configured event occurs.

### Visualise the trigger mechanism

```text
        APPLICATION
             |
             v
        UPDATE QUERY
             |
             v
      DATABASE EVENT
             |
             v
          TRIGGER
             |
             v
      TRIGGER FUNCTION
             |
        ┌────┴─────┐
        |          |
        v          v
   Validate     Audit Log
        |          |
        └────┬─────┘
             |
             v
       DATABASE RESULT
```

The trigger is attached to a table, view or other supported database object depending on its trigger type.

---

# 🧩 21. Trigger Architecture

PostgreSQL triggers have two major components.

### Component 1 — Trigger function

This contains the logic to execute.

### Component 2 — Trigger definition

This specifies when the function should execute.

A trigger function must be declared with:

```sql
RETURNS TRIGGER
```

Example:

```sql
CREATE FUNCTION example_trigger_function()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN NEW;
END;
$$;
```

Now attach it to a table:

```sql
CREATE TRIGGER example_trigger
BEFORE INSERT ON students
FOR EACH ROW
EXECUTE FUNCTION example_trigger_function();
```

### Important distinction

Creating a trigger function does not automatically attach it to a table.

You need a separate CREATE TRIGGER statement.

---

# ⏱️ 22. BEFORE, AFTER and INSTEAD OF Triggers

PostgreSQL supports different trigger timings.

## 22.1 BEFORE trigger

A BEFORE trigger executes before the triggering row operation is completed.

Common uses:

- Validate data.
- Modify NEW values.
- Set derived fields.
- Reject invalid operations.

Example:

```sql
CREATE FUNCTION validate_student_marks()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.marks < 0 OR NEW.marks > 100 THEN
        RAISE EXCEPTION 'Marks must be between 0 and 100';
    END IF;

    RETURN NEW;
END;
$$;
```

Attach it:

```sql
CREATE TRIGGER student_marks_validation
BEFORE INSERT OR UPDATE ON students
FOR EACH ROW
EXECUTE FUNCTION validate_student_marks();
```

Now invalid marks are rejected by the trigger.

A table-level CHECK constraint would normally be a better primary mechanism for this simple range validation.

Triggers are useful when validation or modification requires logic that cannot be expressed adequately through declarative constraints.

## 22.2 AFTER trigger

An AFTER trigger executes after the triggering operation has completed its row-level processing.

Common uses:

- Audit logging.
- Recording related events.
- Maintaining derived information.
- Enforcing application-specific side effects within the transaction.

Example:

```sql
CREATE FUNCTION log_student_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE 'New student inserted: %',
        NEW.student_name;

    RETURN NULL;
END;
$$;
```

Attach it:

```sql
CREATE TRIGGER student_insert_notice
AFTER INSERT ON students
FOR EACH ROW
EXECUTE FUNCTION log_student_insert();
```

For an AFTER trigger, the returned row value is ignored.

## 22.3 INSTEAD OF trigger

INSTEAD OF triggers are used on views.

They allow you to define what should happen when an INSERT, UPDATE or DELETE is attempted against a view.

Example:

```sql
CREATE VIEW student_public_view AS
SELECT
    student_id,
    student_name
FROM students;
```

An INSTEAD OF trigger can implement custom behaviour for modifications through this view.

This is particularly useful when a view is not automatically updatable.

### Comparison

| Trigger timing | Main purpose |
|---|---|
| BEFORE | Validate or modify a row before its operation |
| AFTER | React after the operation |
| INSTEAD OF | Replace the attempted operation on a view |

---

# 👥 23. Row-Level vs Statement-Level Triggers

This is another very important examination and engineering concept.

Suppose one UPDATE statement modifies 100 students.

How many times should a trigger execute?

It depends on its trigger level.

## 23.1 FOR EACH ROW

The trigger executes once for each affected row.

```sql
CREATE TRIGGER student_row_trigger
AFTER UPDATE ON students
FOR EACH ROW
EXECUTE FUNCTION example_trigger_function();
```

If 100 rows are updated, the trigger can execute 100 times.

## 23.2 FOR EACH STATEMENT

The trigger executes once for the SQL statement, regardless of how many rows it affects.

```sql
CREATE TRIGGER student_statement_trigger
AFTER UPDATE ON students
FOR EACH STATEMENT
EXECUTE FUNCTION example_statement_trigger();
```

If one UPDATE modifies 100 rows, this trigger executes once.

### Visualise the difference

```text
ONE UPDATE STATEMENT
        |
        v
   100 ROWS UPDATED
        |
     ┌──┴─────────────┐
     |                |
     v                v
ROW-LEVEL         STATEMENT-LEVEL
     |                |
     v                v
100 EXECUTIONS     1 EXECUTION
```

### Comparison

| Feature | Row-level | Statement-level |
|---|---|---|
| Declaration | FOR EACH ROW | FOR EACH STATEMENT |
| Execution frequency | Once per affected row | Once per triggering statement |
| OLD / NEW | Available where applicable | Not available as individual row records |
| Common use | Row audit and validation | Statement-level logging and transition-table processing |

A statement-level trigger may execute even when the statement affects zero rows.

---

# 🧠 24. Understanding NEW and OLD

Trigger functions can access special records.

Two important records are:

- NEW.
- OLD.

Their meaning depends on the event.

| Event | NEW | OLD |
|---|---|---|
| INSERT | New row | Not available |
| UPDATE | Updated row | Previous row |
| DELETE | Not available | Deleted row |

### Example — Updating marks

Suppose:

```text
OLD.marks = 75
NEW.marks = 90
```

The trigger can compare the previous and updated values.

```sql
CREATE FUNCTION track_marks_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE
        'Old marks: %, New marks: %',
        OLD.marks,
        NEW.marks;

    RETURN NEW;
END;
$$;
```

Attach:

```sql
CREATE TRIGGER marks_change_notice
BEFORE UPDATE ON students
FOR EACH ROW
EXECUTE FUNCTION track_marks_change();
```

Now update:

```sql
UPDATE students
SET marks = 90
WHERE student_id = 1;
```

The trigger can inspect the old and new marks.

### Important detail

For a BEFORE ROW trigger:

- Returning NEW allows the operation to continue with the possibly modified new row.
- Returning NULL skips the operation for that row.
- Returning OLD for an UPDATE can substitute the old row as the row to be stored.

For an AFTER trigger, the return value is ignored.

For an INSTEAD OF ROW trigger on a view, returning an appropriate row value indicates that the operation was handled.

---

# 🛡️ 25. Build an Audit Logging System

Now let's create something used in real software systems. 🚀

An audit log records important changes made to data.

Imagine a university administrator changes a student's marks.

We want to store:

- Student ID.
- Old marks.
- New marks.
- Operation.
- Changed by.
- Timestamp.

## Step 1 — Create audit table

```sql
CREATE TABLE student_marks_audit (
    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER,
    old_marks NUMERIC(5,2),
    new_marks NUMERIC(5,2),
    operation_type TEXT NOT NULL,
    changed_by TEXT NOT NULL,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT clock_timestamp()
);
```

## Step 2 — Create trigger function

```sql
CREATE FUNCTION audit_student_marks()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO student_marks_audit (
        student_id,
        old_marks,
        new_marks,
        operation_type,
        changed_by
    )
    VALUES (
        NEW.student_id,
        OLD.marks,
        NEW.marks,
        TG_OP,
        session_user
    );

    RETURN NEW;
END;
$$;
```

## Step 3 — Attach trigger

```sql
CREATE TRIGGER student_marks_audit_trigger
AFTER UPDATE OF marks ON students
FOR EACH ROW
WHEN (OLD.marks IS DISTINCT FROM NEW.marks)
EXECUTE FUNCTION audit_student_marks();
```

### Understand the important parts

`TG_OP` is a special trigger variable containing the operation name, such as INSERT, UPDATE or DELETE.

`session_user` identifies the session authorization identity.

`IS DISTINCT FROM` compares values while handling NULL safely.

The WHEN condition avoids creating audit entries when the old and new marks are equal.

## Step 4 — Test it

```sql
UPDATE students
SET marks = 95
WHERE student_id = 1;
```

Check the audit log:

```sql
SELECT *
FROM student_marks_audit
ORDER BY audit_id DESC;
```

### Visualise the audit pipeline

```text
STUDENT MARKS
      |
      v
UPDATE marks
      |
      v
AFTER UPDATE TRIGGER
      |
      v
COMPARE OLD AND NEW
      |
      v
INSERT AUDIT RECORD
      |
      v
AUDIT HISTORY STORED
```

### Important production considerations

This simple example assumes the table has a `student_id` primary key and a `marks` column.

For production auditing, also consider:

- Whether the actor should be `session_user`, `current_user` or a trusted application identity.
- Whether connection pooling changes identity semantics.
- Whether users can modify or delete audit records.
- Whether audit records must survive application-level failures.
- Whether old and new values should be stored as JSONB.
- Whether sensitive information should be excluded.
- Whether audit data requires separate retention and access policies.

An audit table alone is not a tamper-proof security system.

---

# 🔔 26. Trigger Conditions — WHEN

A trigger can include a WHEN condition.

This controls whether the trigger function executes for a qualifying event.

Example:

```sql
CREATE TRIGGER marks_increased_trigger
AFTER UPDATE OF marks ON students
FOR EACH ROW
WHEN (NEW.marks > OLD.marks)
EXECUTE FUNCTION log_marks_increase();
```

The function executes only when the new marks are greater than the old marks.

### Why is this useful?

Without WHEN, the trigger function may execute for updates that do not satisfy the business condition.

Filtering unnecessary executions can improve clarity and reduce overhead.

---

# 📦 27. Transition Tables — Understand Changes as a Set

So far, we have looked at row-level triggers.

But sometimes we need to inspect all rows changed by one statement.

PostgreSQL supports transition relations for eligible AFTER triggers.

These are declared using:

- REFERENCING OLD TABLE.
- REFERENCING NEW TABLE.

Example:

```sql
CREATE FUNCTION log_updated_student_batch()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO batch_audit (
        student_id,
        new_marks
    )
    SELECT
        student_id,
        marks
    FROM new_students;

    RETURN NULL;
END;
$$;
```

Attach it:

```sql
CREATE TRIGGER student_batch_update_trigger
AFTER UPDATE ON students
REFERENCING NEW TABLE AS new_students
FOR EACH STATEMENT
EXECUTE FUNCTION log_updated_student_batch();
```

The transition table exposes the set of new row versions produced by the statement.

### Important restrictions

Transition tables are supported for applicable AFTER triggers, not universally for every trigger type or event.

For UPDATE triggers, old and new transition relations can be declared together where permitted.

They cannot be combined arbitrarily with every trigger feature, so check PostgreSQL's trigger syntax and event restrictions when designing them.

### Why does this matter?

It allows set-based processing of changed rows rather than performing one independent operation for every row.

---

# 🧱 28. Trigger Execution Order and Multiple Triggers

A table can have multiple triggers for the same event.

For triggers of the same kind and timing, PostgreSQL fires them in alphabetical name order.

Example:

```text
BEFORE UPDATE
     |
     v
trigger_a
     |
     v
trigger_b
     |
     v
trigger_c
     |
     v
ROW OPERATION
     |
     v
AFTER UPDATE
```

The exact execution sequence depends on trigger timing, event, level and applicable rules.

### Important engineering lesson

Do not build complicated hidden workflows that depend on accidental trigger ordering.

Prefer clear function boundaries, explicit application workflows and carefully documented trigger dependencies.

---

# ⚠️ 29. Trigger Recursion and Infinite Loops

Triggers can cause other database operations.

Those operations may activate additional triggers.

Sometimes a trigger can even activate itself indirectly.

Example:

```text
UPDATE students
      |
      v
TRIGGER A
      |
      v
UPDATE students
      |
      v
TRIGGER A AGAIN
      |
      v
UPDATE students
      |
      v
RECURSION
```

This can cause unwanted repeated execution.

### Prevention strategies

- Avoid unnecessary writes inside triggers.
- Design clear conditions.
- Avoid updating the same triggering row without a reason.
- Use appropriate WHEN clauses.
- Understand nested trigger behaviour.
- Test multi-row operations.
- Inspect trigger dependencies.

PostgreSQL has safeguards against excessive trigger nesting, but those safeguards are not a substitute for correct trigger design.

---

# 🔍 30. Dynamic SQL — Construct Queries at Runtime

Sometimes the table name or other SQL structure must be determined dynamically.

PL/pgSQL supports EXECUTE.

Example:

```sql
DO $$
DECLARE
    target_table TEXT := 'students';
    row_count BIGINT;
BEGIN
    EXECUTE format(
        'SELECT COUNT(*) FROM %I',
        target_table
    )
    INTO row_count;

    RAISE NOTICE 'Total rows: %', row_count;
END;
$$;
```

### Why use format with %I?

`%I` safely quotes an SQL identifier.

For values, use parameter binding with USING:

```sql
DO $$
DECLARE
    target_department TEXT := 'CSE';
    row_count BIGINT;
BEGIN
    EXECUTE
        'SELECT COUNT(*) FROM students WHERE department = $1'
    INTO row_count
    USING target_department;

    RAISE NOTICE 'Students: %', row_count;
END;
$$;
```

### Security rule

Never concatenate untrusted user input directly into SQL text.

Use:

- `%I` for safely formatted identifiers.
- `USING` for parameterised values.

This helps prevent SQL injection.

---

# ⚙️ 31. Trigger and Function Performance Engineering

Functions and triggers execute database-side logic.

That can be useful, but it also introduces costs.

### Common performance problems

- Expensive queries inside row-level triggers.
- Repeated table scans.
- Recursive trigger chains.
- Excessive audit writes.
- Dynamic SQL executed unnecessarily.
- Network or external calls attempted inside database routines.
- Large loops where set-based SQL would be better.

### Example of a dangerous design

Imagine updating 100,000 student rows.

A row-level trigger performs a full-table query for every updated student.

That can result in a very expensive workload.

### Better engineering principles

1. Prefer declarative constraints for simple integrity rules.
2. Prefer set-based SQL over row-by-row processing.
3. Keep trigger functions focused.
4. Index appropriate lookup columns.
5. Avoid unnecessary trigger work.
6. Measure execution time.
7. Understand transaction consequences.
8. Document hidden side effects.
9. Avoid making external network calls from triggers.
10. Test bulk INSERT, UPDATE and DELETE operations.

### Important architecture warning

Triggers execute inside the transaction that caused them to fire.

If a trigger raises an uncaught error, the triggering statement fails.

If the transaction is rolled back, transactional changes made by the trigger are rolled back too.

A trigger is not an independent background job.

---

# 🧪 32. Complete Practical Lab — DHritii University Automation Engine

Now let's combine functions, procedures and triggers into one project. 🚀

Our goal is to build a small academic automation system.

## 32.1 Create the student table

```sql
CREATE TABLE students (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_name TEXT NOT NULL,
    department TEXT NOT NULL,
    marks NUMERIC(5,2) NOT NULL
        CHECK (marks BETWEEN 0 AND 100),
    grade TEXT
);
```

## 32.2 Create a reusable grade function

```sql
CREATE FUNCTION calculate_grade(marks NUMERIC)
RETURNS TEXT
LANGUAGE plpgsql
IMMUTABLE
AS $$
BEGIN
    IF marks IS NULL OR marks < 0 OR marks > 100 THEN
        RAISE EXCEPTION 'Invalid marks';
    ELSIF marks >= 90 THEN
        RETURN 'A+';
    ELSIF marks >= 80 THEN
        RETURN 'A';
    ELSIF marks >= 70 THEN
        RETURN 'B';
    ELSIF marks >= 60 THEN
        RETURN 'C';
    ELSE
        RETURN 'F';
    END IF;
END;
$$;
```

## 32.3 Create a result summary function

```sql
CREATE FUNCTION get_department_average(
    target_department TEXT
)
RETURNS NUMERIC
LANGUAGE SQL
STABLE
AS $$
    SELECT AVG(marks)
    FROM students
    WHERE department = target_department;
$$;
```

Test:

```sql
SELECT get_department_average('CSE');
```

## 32.4 Create an audit table

```sql
CREATE TABLE student_audit (
    audit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    student_id INTEGER,
    old_marks NUMERIC(5,2),
    new_marks NUMERIC(5,2),
    operation_type TEXT,
    changed_at TIMESTAMPTZ DEFAULT clock_timestamp()
);
```

## 32.5 Create an automatic grade-update trigger function

```sql
CREATE FUNCTION update_student_grade()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.grade := calculate_grade(NEW.marks);

    RETURN NEW;
END;
$$;
```

Attach it:

```sql
CREATE TRIGGER student_grade_trigger
BEFORE INSERT OR UPDATE OF marks ON students
FOR EACH ROW
EXECUTE FUNCTION update_student_grade();
```

Now insert:

```sql
INSERT INTO students (
    student_name,
    department,
    marks
)
VALUES (
    'Aman',
    'CSE',
    95
);
```

The trigger automatically calculates the grade.

Check:

```sql
SELECT *
FROM students;
```

Expected:

| student_name | department | marks | grade |
|---|---|---:|---|
| Aman | CSE | 95 | A+ |

## 32.6 Create an audit trigger function

```sql
CREATE FUNCTION audit_student_changes()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO student_audit (
        student_id,
        old_marks,
        new_marks,
        operation_type
    )
    VALUES (
        NEW.student_id,
        OLD.marks,
        NEW.marks,
        TG_OP
    );

    RETURN NEW;
END;
$$;
```

Attach:

```sql
CREATE TRIGGER student_audit_trigger
AFTER UPDATE OF marks ON students
FOR EACH ROW
WHEN (OLD.marks IS DISTINCT FROM NEW.marks)
EXECUTE FUNCTION audit_student_changes();
```

Update:

```sql
UPDATE students
SET marks = 88
WHERE student_id = 1;
```

Inspect:

```sql
SELECT *
FROM student_audit;
```

## 32.7 Create a procedure for bulk bonus marks

```sql
CREATE PROCEDURE apply_department_bonus(
    target_department TEXT,
    bonus NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF bonus < 0 OR bonus > 10 THEN
        RAISE EXCEPTION 'Bonus must be between 0 and 10';
    END IF;

    UPDATE students
    SET marks = LEAST(marks + bonus, 100)
    WHERE department = target_department;

    RAISE NOTICE 'Bonus applied to department %',
        target_department;
END;
$$;
```

Execute:

```sql
CALL apply_department_bonus('CSE', 5);
```

The UPDATE activates the grade and audit triggers for affected rows.

### Visualise the complete architecture

```text
             APPLICATION
                  |
          ┌───────┴────────┐
          |                |
          v                v
       FUNCTION         PROCEDURE
          |                |
          |                v
          |          UPDATE STUDENTS
          |                |
          |          ┌─────┴──────┐
          |          |            |
          |          v            v
          |      GRADE TRIGGER  AUDIT TRIGGER
          |          |            |
          |          v            v
          |      UPDATE GRADE   INSERT AUDIT
          |          |            |
          └──────────┴────────────┘
                     |
                     v
              DATABASE RESULT
```

You have now created a small programmable database workflow. 🎉

---

# 🏭 33. Real-World Industry Applications

| Industry | Requirement | Useful feature |
|---|---|---|
| Banking | Validate a transaction | Function / constraint |
| E-commerce | Maintain order audit history | Trigger |
| Education | Calculate academic grades | Function |
| SaaS | Execute account maintenance workflow | Procedure |
| Healthcare | Record sensitive-data changes | Audit trigger |
| Inventory | Record stock adjustments | Trigger / procedure |
| Finance | Calculate reusable financial metrics | Function |
| Logistics | Track status transitions | Trigger / procedure |
| Administration | Maintain audit history | Trigger |

### Important architecture distinction

Not every business workflow belongs inside the database.

A good engineering design decides which responsibilities belong in:

- Database constraints.
- SQL queries.
- Functions.
- Procedures.
- Triggers.
- Application services.
- Background workers.

Database-side logic should protect data integrity and provide useful reusable behaviour without making the entire system difficult to understand.

---

# 🧯 34. Troubleshooting Guide

| Problem | Possible cause | Solution |
|---|---|---|
| Function not found | Incorrect schema, name or argument types | Check function signature and search_path |
| Function return-type error | Returned value doesn't match declared type | Correct the return expression or declaration |
| SELECT INTO returns NULL | No matching row | Check FOUND or use STRICT |
| Function raises unexpected error | Invalid input or unhandled exception | Validate input and inspect error context |
| Procedure cannot COMMIT | Invocation context does not permit transaction control | Check CALL context and transaction restrictions |
| Trigger doesn't execute | Wrong event, table or trigger condition | Inspect trigger definition |
| Trigger executes multiple times | Multiple affected rows or nested operations | Check trigger level and recursion |
| Audit row missing | Trigger condition was false or operation rolled back | Inspect WHEN condition and transaction |
| Permission denied | Missing routine or underlying object privileges | Review role grants and security mode |
| Dynamic SQL injection risk | Unsafe string concatenation | Use format with `%I` and `USING` |
| Trigger causes slow updates | Expensive per-row operations | Simplify logic and prefer set-based processing |

---

# 🎓 35. AKTU Examination Preparation

## Important theory questions

### Q1. Define a user-defined function.

A user-defined function is a named database routine created by a developer to perform reusable computation or database operations and return a declared result.

### Q2. Differentiate SQL and PL/pgSQL functions.

| SQL function | PL/pgSQL function |
|---|---|
| Uses SQL-language body | Uses procedural language |
| Suitable for SQL operations | Supports variables and control flow |
| No PL/pgSQL IF or LOOP blocks | Supports IF, LOOP and exception handling |

### Q3. Differentiate functions and procedures.

| Function | Procedure |
|---|---|
| Invoked in expressions or queries | Invoked using CALL |
| Requires a return type | No function-style return type |
| Cannot perform transaction control prohibited in functions | Can perform transaction control in permitted contexts |

### Q4. What is a trigger?

A trigger is a database mechanism that automatically invokes a configured trigger function when a specified database event occurs.

### Q5. Differentiate BEFORE and AFTER triggers.

BEFORE triggers execute before the triggering row operation is completed, whereas AFTER triggers execute after the operation's row-level processing.

### Q6. Differentiate row-level and statement-level triggers.

Row-level triggers execute once per affected row, whereas statement-level triggers execute once per triggering SQL statement.

### Q7. Explain NEW and OLD.

NEW represents the new row version where applicable, while OLD represents the previous or deleted row version where applicable.

### Q8. What are function volatility categories?

IMMUTABLE, STABLE and VOLATILE describe how a function's result may change and influence PostgreSQL's optimisation decisions.

---

# 🧠 36. GATE-Style Conceptual Questions

**Q1.** Which PL/pgSQL section is used to declare variables?

**Answer:** DECLARE.

**Q2.** Which statement invokes a stored procedure?

**Answer:** CALL.

**Q3.** Which trigger level executes once per affected row?

**Answer:** FOR EACH ROW.

**Q4.** Which special trigger record represents the updated row?

**Answer:** NEW.

**Q5.** Which special trigger variable identifies the triggering operation?

**Answer:** TG_OP.

**Q6.** Which volatility category permits different results on repeated evaluations?

**Answer:** VOLATILE.

**Q7.** Can a function execute COMMIT?

**Answer:** Not through ordinary function execution; transaction-control statements are prohibited in functions.

**Q8.** Does an AFTER trigger use its returned row value to replace the stored row?

**Answer:** No, its return value is ignored.

**Q9.** Which trigger type can implement custom modification behaviour on a view?

**Answer:** INSTEAD OF.

**Q10.** What happens to transactional trigger writes if the surrounding transaction rolls back?

**Answer:** They are rolled back too.

---

# 🧠 37. Knowledge Check — Test Your Understanding

Try answering without looking at the previous explanations. 😈

### Question 1

Which command invokes a procedure?

A. EXECUTE FUNCTION  
B. CALL  
C. SELECT PROCEDURE  
D. RUN

### Question 2

Which language supports PL/pgSQL variables and loops?

A. HTML  
B. SQL only  
C. PL/pgSQL  
D. CSS

### Question 3

Which trigger level executes once for each affected row?

A. FOR EACH STATEMENT  
B. FOR EACH ROW  
C. FOR EACH TABLE  
D. FOR EACH DATABASE

### Question 4

What does NEW represent in an UPDATE row-level trigger?

A. Old row  
B. Updated row  
C. Database name  
D. Trigger name

### Question 5

Which function volatility category guarantees the same result for the same arguments?

A. VOLATILE  
B. STABLE  
C. IMMUTABLE  
D. TEMPORARY

### Question 6

What is the purpose of an AFTER trigger?

A. Execute before the row operation  
B. Execute after the triggering operation's row processing  
C. Create an index  
D. Start a new database

### Question 7

Which trigger type is associated with views for replacing attempted modifications?

A. BEFORE  
B. AFTER  
C. INSTEAD OF  
D. CONCURRENTLY

### Question 8

Are trigger operations normally part of the transaction that caused them to fire?

A. Yes  
B. No

**Answer key:** 1-B, 2-C, 3-B, 4-B, 5-C, 6-B, 7-C, 8-A.

---

# 🧪 38. Independent Engineering Challenges

Now let's test whether you can build programmable database logic independently. 💪

## Beginner Challenges

1. Create a function that adds two integers.
2. Create a function that calculates a student's percentage.
3. Create a function that returns a grade.
4. Create a function returning the average marks of a department.
5. Create a function returning all students from a department.

## Intermediate Challenges

6. Write a PL/pgSQL function using variables.
7. Implement IF/ELSIF/ELSE.
8. Implement a loop.
9. Use SELECT INTO and FOUND.
10. Add exception handling.
11. Create a procedure that updates student records.
12. Create a BEFORE trigger that validates or derives a value.

## Advanced Challenges

13. Create an AFTER trigger for audit logging.
14. Implement a statement-level trigger.
15. Create an INSTEAD OF trigger on an appropriate view.
16. Implement a function with OUT parameters.
17. Implement a function returning TABLE.
18. Demonstrate SECURITY INVOKER and SECURITY DEFINER safely.
19. Use dynamic SQL with parameter binding.
20. Test trigger behaviour during transaction rollback.

## Professional Challenge — DHritii Database Automation Engine

Build a reusable database automation system containing:

- Grade calculation functions.
- Department analytics functions.
- Student registration procedures.
- Bulk marks update procedure.
- Marks validation trigger.
- Student audit trigger.
- Examination history tracking.
- Error-handling strategy.
- Role and permission configuration.
- Automated database tests.

For each component, document:

1. Business requirement.
2. SQL definition.
3. Input and output contract.
4. Transaction behaviour.
5. Security model.
6. Error conditions.
7. Performance impact.
8. Test cases.
9. Maintenance strategy.

---

# 🏆 39. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Function fundamentals | Create and execute a function |
| SQL functions | Write SQL-language routines |
| PL/pgSQL | Use procedural blocks |
| Parameters | Implement IN, OUT and INOUT |
| Return types | Return scalar and set results |
| Variables | Declare and use variables |
| Conditions | Implement IF and CASE |
| Loops | Implement LOOP, WHILE and FOR |
| SELECT INTO | Retrieve values into variables |
| Exception handling | Handle expected errors |
| Volatility | Choose correct function attributes |
| Security | Understand invoker and definer |
| Procedures | Create and invoke procedures |
| Transactions | Understand procedure transaction restrictions |
| Triggers | Create trigger functions and definitions |
| Trigger timing | Implement BEFORE, AFTER and INSTEAD OF |
| Trigger level | Implement row and statement triggers |
| NEW / OLD | Inspect row changes |
| Audit logging | Record database modifications |
| Dynamic SQL | Use safe parameterisation |
| Performance | Measure routine and trigger overhead |

### Mastery levels

- **Level 1 — Understand:** Explain functions, procedures and triggers.
- **Level 2 — Implement:** Build working routines and triggers.
- **Level 3 — Engineer:** Debug, secure and optimise database logic.
- **Level 4 — Professional readiness:** Design reliable programmable database workflows.

---

# 🔗 40. Knowledge Bridge — Module 16

Congratulations! 🎉

You can now create reusable functions, execute stored procedures and automate database operations through triggers.

But we haven't yet explored one of the most important performance topics in database engineering.

Imagine a university has 100 million student records.

A query searches for one particular student.

Without a suitable access path, PostgreSQL may need to examine a large number of table rows.

That can become expensive. 😵

How can PostgreSQL locate relevant records efficiently?

The answer is **INDEXING**.

## Next Module 16 — PostgreSQL Indexing Fundamentals and Index Engineering

We'll explore:

- What is an index?
- Why databases need indexes.
- Sequential scans vs index scans.
- PostgreSQL B-tree indexes.
- CREATE INDEX.
- UNIQUE indexes.
- Composite indexes.
- Column order in indexes.
- Index selectivity.
- Partial indexes.
- Expression indexes.
- Covering indexes and INCLUDE.
- Index-only scans.
- GIN, GiST, SP-GiST, BRIN and Hash indexes.
- Index maintenance and bloat.
- EXPLAIN ANALYZE.
- Practical indexing laboratories.
- Real production performance investigation.

---

# ❤️ Final Engineering Reminder

A programmable database is powerful, but power comes with responsibility. 🧠

Functions should have clear contracts.

Procedures should have deliberate transaction behaviour.

Triggers should have predictable side effects.

And security must never be an afterthought. 🛡️

Remember:

**FUNCTION = Reusable computation.**

**PROCEDURE = Explicit database operation.**

**TRIGGER = Automatic event-driven execution.**

Keep building, keep testing and keep questioning your own SQL. 🚀

You're no longer just learning how to query a database — you're learning how to engineer one. 😎
