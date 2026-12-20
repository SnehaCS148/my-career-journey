# 🔐 Module 30 — PostgreSQL Row-Level Security and Advanced Application Security

**Subject:** Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Technology:** PostgreSQL  
**Mastery Level:** L2 — Implement  
**Suggested filename:** `30-postgresql-row-level-security-and-advanced-application-security.md`

---

# 🎯 1. Mission Brief — Protect Every User's Data

Imagine DHritii has three students:

| Student | Student ID | Private learning data |
|---|---:|---|
| Aman | 101 | Learning history A |
| Rahul | 102 | Learning history B |
| Sneha | 103 | Learning history C |

Aman logs into DHritii.

He should see:

- His profile.
- His courses.
- His learning progress.
- His private notes.

He should not automatically see Rahul's or Sneha's private information.

### The security problem

Suppose the backend executes:

```sql
SELECT *
FROM student_learning_history;
```

This query returns every row that the database role is permitted to read.

If the application forgets to filter by student ID, private records may be exposed.

A developer might try:

```sql
SELECT *
FROM student_learning_history
WHERE student_id = 101;
```

This works when the application correctly supplies the ID.

But what happens if someone changes the request to:

```text
GET /students/102/learning-history
```

Can Aman access Rahul's data?

If the backend trusts the supplied student ID without checking the authenticated identity, the application may expose another user's records.

This is an example of an **Insecure Direct Object Reference (IDOR)** vulnerability, often discussed under Broken Access Control.

We need another security layer.

## 🛡️ Our mission

By the end of this module, you should be able to:

- Understand database security boundaries.
- Understand authentication versus authorisation.
- Understand Row-Level Security.
- Enable and disable RLS.
- Create PostgreSQL security policies.
- Use `USING` and `WITH CHECK`.
- Understand permissive and restrictive policies.
- Understand policy roles.
- Build tenant isolation.
- Safely propagate application identity.
- Understand connection-pool security.
- Understand table-owner and superuser bypass behaviour.
- Implement secure database functions.
- Test RLS using multiple database roles.
- Build a DHritii multi-tenant security model.

---

# 🧠 2. First Understand — What Is Row-Level Security?

Let's imagine a school library. 📚

The library has 1,000 books.

A student can borrow only the books assigned to them.

The librarian checks the student's identity before allowing access.

Now imagine a database table containing 1,000 student records.

Without row-level restrictions, a database role with table-level `SELECT` permission may be able to read all 1,000 rows.

Row-Level Security adds another layer.

It decides which individual rows a database role can read or modify.

### Technical definition

**Row-Level Security (RLS) is a database security mechanism that restricts which rows a database role can access or modify based on defined security policies.**

PostgreSQL supports RLS through:

```sql
ALTER TABLE table_name
ENABLE ROW LEVEL SECURITY;
```

And:

```sql
CREATE POLICY policy_name
ON table_name
USING (...);
```

### Visualisation — Database security gate

```text
             DATABASE TABLE
       ┌────────────────────────┐
       │ Student 101            │
       │ Student 102            │
       │ Student 103            │
       │ Student 104            │
       │ Student 105            │
       └───────────┬────────────┘
                   |
                   v
          🔐 RLS SECURITY GATE
                   |
            Current identity
                   |
                   v
       ┌────────────────────────┐
       │ Student 101            │
       │ Student 102            │
       │ Student 103            │
       └────────────────────────┘
                   |
                   v
          POLICY EVALUATION
                   |
                   v
          AUTHORISED ROWS
```

The important idea:

**RLS controls access to individual rows, not merely access to the table.**

---

# 🧩 3. Authentication vs Authorisation

Before writing policies, understand two security concepts.

## 3.1 Authentication

Authentication answers:

> Who are you?

Examples:

- Username and password.
- Passkeys.
- Hardware security keys.
- OAuth-based identity.
- Client certificates.

A successful login establishes an authenticated identity.

## 3.2 Authorisation

Authorisation answers:

> What are you allowed to do?

Examples:

- Read your own profile.
- Update your own learning progress.
- View a course you are enrolled in.
- Manage a particular organisation.
- Access administrative reports.

### Visualisation

```text
             USER
              |
              v
        AUTHENTICATION
              |
              v
       IDENTITY VERIFIED
              |
              v
        AUTHORISATION
              |
              v
        ACCESS DECISION
              |
         ┌────┴────┐
         |         |
         v         v
       ALLOW      DENY
```

### Important distinction

A database role is not automatically the same thing as an application user.

For example:

```text
Application user: Aman
Database role: dhritii_api
```

The application may authenticate Aman, while all application requests use the same PostgreSQL role.

RLS therefore needs a trustworthy way to receive the authenticated application identity.

We will implement that carefully.

---

# 🏗️ 4. PostgreSQL Security Has Multiple Layers

RLS is not a replacement for ordinary database permissions.

PostgreSQL security is layered.

Consider these levels:

| Security layer | What it controls |
|---|---|
| Network security | Who can reach the database server |
| Authentication | Who can establish a database session |
| Database privileges | Who can connect to a database |
| Schema privileges | Who can access objects in a schema |
| Table privileges | Who can SELECT, INSERT, UPDATE or DELETE |
| Row-Level Security | Which rows can be accessed |
| Column privileges | Which columns can be accessed |
| Application authorisation | Which business operations a user may perform |

### Visualisation — Security defence tower

```text
          🏰 DATABASE SECURITY
                  |
        ┌─────────┴─────────┐
        |                   |
        v                   v
   NETWORK LAYER       APPLICATION LAYER
        |                   |
        v                   v
   AUTHENTICATION       BUSINESS RULES
        |
        v
   DATABASE PRIVILEGES
        |
        v
   TABLE PRIVILEGES
        |
        v
   ROW-LEVEL SECURITY
        |
        v
   PROTECTED DATA
```

### Golden rule

**A user generally needs the required ordinary database privileges before RLS can grant access to particular rows.**

RLS does not independently grant table-level `SELECT`, `INSERT`, `UPDATE` or `DELETE` privileges.

---

# 🧱 5. Prepare Our DHritii Learning Database

Let's create a practical environment.

We will use three main concepts:

- Organisations.
- Students.
- Learning records.

An organisation represents a tenant.

A tenant is an organisation or customer whose data should remain logically separated from other tenants.

### Example

```text
              DHritii Platform
                     |
         ┌───────────┼───────────┐
         |           |           |
         v           v           v
      TENANT A    TENANT B    TENANT C
         |           |           |
         v           v           v
      Students    Students    Students
      Courses     Courses     Courses
      Progress    Progress    Progress
```

All tenants may share the same PostgreSQL database.

But they should not automatically access one another's private data.

## 5.1 Create organisations

```sql
CREATE TABLE organisations (
    organisation_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    organisation_name TEXT NOT NULL UNIQUE
);
```

## 5.2 Create students

```sql
CREATE TABLE students (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    organisation_id BIGINT NOT NULL
        REFERENCES organisations(organisation_id),

    student_name TEXT NOT NULL,

    email TEXT NOT NULL,

    UNIQUE (organisation_id, email)
);
```

## 5.3 Create learning history

```sql
CREATE TABLE student_learning_history (
    history_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    organisation_id BIGINT NOT NULL,

    student_id BIGINT NOT NULL,

    lesson_name TEXT NOT NULL,

    completion_percentage NUMERIC(5, 2)
        NOT NULL
        CHECK (
            completion_percentage >= 0
            AND completion_percentage <= 100
        ),

    updated_at TIMESTAMPTZ DEFAULT NOW(),

    FOREIGN KEY (organisation_id, student_id)
        REFERENCES students(organisation_id, student_id)
);
```

### Why use a composite foreign key?

The foreign key ensures that the student belongs to the specified organisation.

It prevents a learning-history record from claiming that a student belongs to an unrelated tenant.

The referenced pair must have a suitable unique or primary-key constraint, which is why we added:

```sql
UNIQUE (organisation_id, student_id)
```

If your existing schema does not contain that constraint, add it before creating the composite foreign key.

---

# 🔐 6. Enable Row-Level Security

Now enable RLS on the learning-history table.

```sql
ALTER TABLE student_learning_history
ENABLE ROW LEVEL SECURITY;
```

What changes?

Before RLS:

A role with ordinary `SELECT` privilege could read all rows unless another mechanism restricted the query.

After RLS:

The table becomes subject to row-security policy evaluation for roles that do not bypass RLS.

### Important behaviour

If RLS is enabled and no applicable policy exists, PostgreSQL uses default-deny behaviour for ordinary roles.

That means rows are not accessible through RLS-protected operations unless a policy permits them.

### Visualisation

```text
          BEFORE RLS
                |
                v
        TABLE PRIVILEGES
                |
                v
          TABLE ACCESS


           AFTER RLS
                |
                v
        TABLE PRIVILEGES
                |
                v
         RLS POLICY CHECK
                |
          ┌─────┴─────┐
          |           |
          v           v
        ALLOW        DENY
```

### Verify RLS status

```sql
SELECT
    relname,
    relrowsecurity,
    relforcerowsecurity
FROM pg_class
WHERE relname = 'student_learning_history';
```

---

# 🧠 7. Create Your First RLS Policy

Suppose each database session represents one organisation.

We can use a PostgreSQL setting to store the current organisation ID.

For example:

```sql
SET app.current_organisation_id = '10';
```

We can retrieve it using:

```sql
SELECT current_setting(
    'app.current_organisation_id',
    true
);
```

Now create an RLS policy:

```sql
CREATE POLICY organisation_isolation_policy
ON student_learning_history
FOR ALL
TO PUBLIC
USING (
    organisation_id =
    current_setting(
        'app.current_organisation_id',
        true
    )::BIGINT
);
```

Let's understand the components.

| Component | Meaning |
|---|---|
| `CREATE POLICY` | Creates an RLS policy |
| Policy name | Identifies the policy |
| `ON` | Specifies the protected table |
| `FOR ALL` | Applies to all supported commands |
| `TO PUBLIC` | Applies to all database roles, subject to normal privileges and RLS bypass rules |
| `USING` | Defines which existing rows are visible or targetable |

### Important caveat

The example uses a custom PostgreSQL setting.

It is a useful way to demonstrate identity propagation, but a setting is not automatically a trusted identity.

If an untrusted client can execute arbitrary SQL using the same database role, it may be able to change that setting.

We will discuss this security boundary in detail.

---

# 🔍 8. Understand USING

The `USING` expression determines which existing rows are visible or eligible for modification.

Example:

```sql
USING (
    organisation_id = 10
)
```

This means the policy permits access only to rows whose organisation ID is 10.

Imagine the table contains:

| History ID | Organisation ID | Student |
|---:|---:|---|
| 1 | 10 | Aman |
| 2 | 10 | Rahul |
| 3 | 20 | Sneha |
| 4 | 30 | Priya |

With the policy:

```sql
USING (
    organisation_id = 10
)
```

The permitted rows are:

| History ID | Organisation ID | Student |
|---:|---:|---|
| 1 | 10 | Aman |
| 2 | 10 | Rahul |

Rows from organisations 20 and 30 are filtered.

### Important lesson

RLS can restrict the rows a query can access without requiring every application query to manually add the same tenant filter.

However, application-level filters are still useful for clarity and performance.

RLS provides an additional enforcement boundary.

---

# ✍️ 9. Understand WITH CHECK

Now we need to control inserted and updated data.

Imagine an organisation with ID 10.

Its application should not be able to insert a learning record belonging to organisation 20.

This is where `WITH CHECK` becomes important.

### Difference

| Clause | Purpose |
|---|---|
| `USING` | Checks existing rows available to an operation |
| `WITH CHECK` | Checks proposed rows created or modified by an operation |

Example:

```sql
CREATE POLICY organisation_learning_policy
ON student_learning_history
FOR ALL
TO PUBLIC
USING (
    organisation_id =
    current_setting(
        'app.current_organisation_id',
        true
    )::BIGINT
)
WITH CHECK (
    organisation_id =
    current_setting(
        'app.current_organisation_id',
        true
    )::BIGINT
);
```

### Visualisation

```text
              UPDATE REQUEST
                    |
                    v
            EXISTING ROW CHECK
                 USING
                    |
                    v
             ROW ACCESS ALLOWED?
                    |
                    v
             NEW ROW PROPOSED
                    |
                    v
             NEW ROW CHECK
               WITH CHECK
                    |
              ┌─────┴─────┐
              |           |
              v           v
            ACCEPT       REJECT
```

### Example

Current tenant:

```sql
SET app.current_organisation_id = '10';
```

This insert should succeed if the referenced student exists:

```sql
INSERT INTO student_learning_history (
    organisation_id,
    student_id,
    lesson_name,
    completion_percentage
)
VALUES (
    10,
    101,
    'SQL Fundamentals',
    75
);
```

But this should be rejected:

```sql
INSERT INTO student_learning_history (
    organisation_id,
    student_id,
    lesson_name,
    completion_percentage
)
VALUES (
    20,
    201,
    'Database Security',
    80
);
```

The policy rejects the proposed row because its organisation ID does not match the current tenant context.

---

# 🧩 10. RLS Policies for Individual Students

Tenant isolation is one level.

But imagine Aman and Rahul belong to the same organisation.

Should Aman see Rahul's private learning history?

Not necessarily.

We can restrict rows using the authenticated student identity.

First, suppose our application provides a student ID:

```sql
SET app.current_student_id = '101';
```

Create a policy:

```sql
CREATE POLICY student_own_history_policy
ON student_learning_history
FOR SELECT
TO PUBLIC
USING (
    student_id =
    current_setting(
        'app.current_student_id',
        true
    )::BIGINT
);
```

This policy restricts visible rows to the current student.

### But wait! ⚠️

PostgreSQL combines applicable permissive policies using OR.

Therefore, if our earlier tenant policy allows every row belonging to organisation 10, adding this student policy as another permissive policy does not automatically restrict access to student 101.

The student policy would allow student 101's rows, while the tenant policy could allow every row belonging to organisation 10.

The combined result could expose all tenant rows.

This is a very important RLS concept.

We must design policies with their combination rules in mind.

---

# 🧠 11. Permissive and Restrictive Policies

PostgreSQL supports two policy combination modes.

## 11.1 Permissive policies

Permissive policies are combined using OR.

Example:

```text
POLICY A: organisation_id = 10

POLICY B: student_id = 101

RESULT:

A OR B
```

A row is permitted if either applicable policy allows it.

## 11.2 Restrictive policies

Restrictive policies are combined using AND.

Example:

```text
POLICY A: organisation_id = 10

POLICY B: student_id = 101

RESULT:

A AND B
```

A row must satisfy both restrictions.

### Visualisation

```text
       PERMISSIVE POLICIES

          POLICY A
              |
              v
          POLICY B
              |
              v
             OR
              |
              v
      EITHER CAN ALLOW


       RESTRICTIVE POLICIES

          POLICY A
              |
              v
          POLICY B
              |
              v
             AND
              |
              v
       BOTH MUST ALLOW
```

### Important detail

PostgreSQL combines the results of applicable permissive policies using OR.

It combines restrictive policy results using AND.

At least one applicable permissive policy must allow the operation, and all applicable restrictive policies must allow it.

A restrictive policy does not independently grant access.

---

# 🛡️ 12. Implement Correct Tenant + Student Isolation

Let's design this properly.

We want:

1. The row must belong to the current organisation.
2. The row must belong to the current student.

First remove the earlier demonstration policies:

```sql
DROP POLICY IF EXISTS
organisation_isolation_policy
ON student_learning_history;

DROP POLICY IF EXISTS
organisation_learning_policy
ON student_learning_history;

DROP POLICY IF EXISTS
student_own_history_policy
ON student_learning_history;
```

Now create a permissive base policy:

```sql
CREATE POLICY learning_access_base
ON student_learning_history
AS PERMISSIVE
FOR ALL
TO PUBLIC
USING (true)
WITH CHECK (true);
```

Then add restrictive tenant isolation:

```sql
CREATE POLICY learning_tenant_restriction
ON student_learning_history
AS RESTRICTIVE
FOR ALL
TO PUBLIC
USING (
    organisation_id =
    NULLIF(
        current_setting(
            'app.current_organisation_id',
            true
        ),
        ''
    )::BIGINT
)
WITH CHECK (
    organisation_id =
    NULLIF(
        current_setting(
            'app.current_organisation_id',
            true
        ),
        ''
    )::BIGINT
);
```

Finally add restrictive student isolation:

```sql
CREATE POLICY learning_student_restriction
ON student_learning_history
AS RESTRICTIVE
FOR ALL
TO PUBLIC
USING (
    student_id =
    NULLIF(
        current_setting(
            'app.current_student_id',
            true
        ),
        ''
    )::BIGINT
)
WITH CHECK (
    student_id =
    NULLIF(
        current_setting(
            'app.current_student_id',
            true
        ),
        ''
    )::BIGINT
);
```

Now both restrictions must pass.

### Important note

The base permissive policy is included here to demonstrate policy composition.

A production design should use narrowly scoped policies for actual application roles and commands rather than treating a broad `PUBLIC` policy as a default design recommendation.

### Test the identity context

```sql
BEGIN;

SET LOCAL app.current_organisation_id = '10';

SET LOCAL app.current_student_id = '101';

SELECT *
FROM student_learning_history;

COMMIT;
```

`SET LOCAL` applies the setting only for the current transaction.

This is especially useful when using pooled connections.

---

# 🔄 13. RLS Policy Command Types

A policy can apply to specific SQL operations.

PostgreSQL supports:

| Command | Purpose |
|---|---|
| SELECT | Reading rows |
| INSERT | Creating rows |
| UPDATE | Modifying rows |
| DELETE | Removing rows |
| ALL | All supported commands |

Example:

```sql
CREATE POLICY student_read_policy
ON students
FOR SELECT
TO PUBLIC
USING (
    student_id = 101
);
```

Another example:

```sql
CREATE POLICY student_update_policy
ON students
FOR UPDATE
TO PUBLIC
USING (
    student_id = 101
)
WITH CHECK (
    student_id = 101
);
```

### Why separate policies?

A student may be allowed to:

- Read their own profile.
- Update their own display name.
- Not change their organisation ID.
- Not delete their account directly.

Different operations require different rules.

### Engineering principle

Grant the minimum database privileges and create the minimum RLS permissions required by each application role.

---

# 🧠 14. INSERT, UPDATE and DELETE Policy Behaviour

Let's understand the operations carefully.

## SELECT

`USING` determines which existing rows can be seen.

## DELETE

`USING` determines which existing rows can be deleted.

## UPDATE

`USING` determines which existing rows can be targeted.

`WITH CHECK` validates the resulting row.

## INSERT

`WITH CHECK` validates the proposed row.

### Visualisation

```text
SELECT
  Existing row
       |
       v
     USING
       |
       v
    Visible?


DELETE
  Existing row
       |
       v
     USING
       |
       v
    Deletable?


UPDATE
  Existing row
       |
       v
     USING
       |
       v
   Update allowed?
       |
       v
   New row proposed
       |
       v
   WITH CHECK
       |
       v
   Accept / Reject


INSERT
  New row proposed
       |
       v
   WITH CHECK
       |
       v
   Accept / Reject
```

### Important caveat

If an UPDATE changes a row so that it no longer satisfies its policy, PostgreSQL rejects the operation under the applicable `WITH CHECK` policy.

Also, UPDATE operations can require SELECT privileges and SELECT policies for the rows they access.

---

# 🔐 15. RLS Does Not Replace GRANT and REVOKE

Suppose we enable RLS:

```sql
ALTER TABLE students
ENABLE ROW LEVEL SECURITY;
```

But we never grant the application role SELECT:

```sql
GRANT SELECT
ON students
TO dhritii_api;
```

The application cannot simply rely on its RLS policy.

It still needs ordinary table privileges.

### Remember the two gates

```text
          DATABASE REQUEST
                 |
                 v
          TABLE PRIVILEGES
                 |
                 v
          RLS POLICY CHECK
                 |
                 v
          ACCESS DECISION
```

Both mechanisms matter.

### Example

```sql
GRANT SELECT, UPDATE
ON student_learning_history
TO dhritii_api;
```

Then RLS determines which rows that role can read or update.

---

# ⚠️ 16. Who Can Bypass RLS?

This is one of the most important PostgreSQL security details.

Not every database role is subject to RLS in the same way.

### Superusers

Superusers bypass RLS.

### BYPASSRLS roles

Roles with the `BYPASSRLS` attribute bypass row-level security.

### Table owners

Table owners normally bypass RLS unless RLS is forced.

To force RLS:

```sql
ALTER TABLE student_learning_history
FORCE ROW LEVEL SECURITY;
```

Now the table owner is also subject to policies during ordinary access.

However, superusers and roles with `BYPASSRLS` still bypass RLS.

### Inspect role attributes

```sql
SELECT
    rolname,
    rolsuper,
    rolbypassrls,
    rolcreaterole,
    rolcreatedb
FROM pg_roles;
```

### Inspect table ownership

```sql
SELECT
    tablename,
    tableowner
FROM pg_tables
WHERE schemaname = 'public';
```

### Critical lesson

Never assume that RLS protects data from a superuser or a role with `BYPASSRLS`.

Also, do not run the normal application using the table-owner account unless there is a carefully justified design.

---

# 🔄 17. Application Identity and Connection Pooling

Now we reach a critical production-engineering problem.

Suppose every user connects through the same application role:

```text
Aman   ─┐
Rahul  ─┼──> dhritii_api ───> PostgreSQL
Sneha  ─┘
```

PostgreSQL sees the same database role for all three users.

How does RLS know who the current student is?

The application must establish the authenticated identity context for each transaction.

One common demonstration pattern uses transaction-local PostgreSQL settings.

Example:

```sql
BEGIN;

SET LOCAL app.current_organisation_id = '10';

SET LOCAL app.current_student_id = '101';

SELECT *
FROM student_learning_history;

COMMIT;
```

### Why SET LOCAL?

Imagine a pooled connection is used like this:

```text
REQUEST A — AMAN
       |
       v
CONNECTION 1
       |
       v
SET ID = 101
       |
       v
QUERY
       |
       v
RETURN CONNECTION


REQUEST B — RAHUL
       |
       v
CONNECTION 1
       |
       v
SET ID = 102
       |
       v
QUERY
```

If the previous identity context is not safely cleared or replaced, one request could inherit another request's session state.

This is a dangerous isolation failure.

`SET LOCAL` confines the setting to the current transaction.

When the transaction ends, the local setting is automatically reverted.

### Recommended pattern

Set the identity context immediately after beginning a transaction and before executing application queries.

Use a single transaction for the protected operations.

Do not execute protected queries outside the identity-establishing transaction.

---

# 🚨 18. The Trusted Identity Problem

Now let's discuss something very important.

Suppose the backend runs:

```sql
SET LOCAL app.current_student_id = '101';
```

The RLS policy trusts that value.

But what if a malicious client can execute arbitrary SQL as the same application role?

They may attempt:

```sql
SET LOCAL app.current_student_id = '102';
```

They could impersonate another student.

Therefore, a custom PostgreSQL setting is not a cryptographically trusted identity by itself.

### What does this mean?

RLS can enforce rules based on identity context.

But the identity context must be established through a trustworthy architecture.

### Security requirements

- Authenticate users in the backend.
- Never trust a student ID supplied directly by the browser.
- Derive the student ID from the verified authentication context.
- Restrict database access to trusted backend services.
- Do not expose arbitrary SQL execution to users.
- Keep database credentials out of frontend code.
- Use separate roles for application operations and migrations.
- Consider stronger identity-binding designs where the threat model requires them.

### Important distinction

RLS is a powerful enforcement mechanism.

It does not automatically solve application authentication or identity forgery.

---

# 🧩 19. Database Role Separation

A secure system should not use one powerful role for every operation.

Consider three roles.

```sql
CREATE ROLE dhritii_runtime
LOGIN
PASSWORD 'replace_with_secure_secret';

CREATE ROLE dhritii_migrator
LOGIN
PASSWORD 'replace_with_secure_secret';

CREATE ROLE dhritii_readonly
LOGIN
PASSWORD 'replace_with_secure_secret';
```

### Their responsibilities

| Role | Responsibility |
|---|---|
| `dhritii_runtime` | Normal application operations |
| `dhritii_migrator` | Controlled schema changes |
| `dhritii_readonly` | Approved read-only operations |

The runtime role should not normally own application tables.

The migrator should have the permissions required to execute approved migrations.

The read-only role should have only the permissions required for its reporting workload.

### Visualisation

```text
              POSTGRESQL
                   |
        ┌──────────┼──────────┐
        |          |          |
        v          v          v
     RUNTIME    MIGRATOR   READ-ONLY
        |          |          |
        v          v          v
      CRUD       DDL       APPROVED
    OPERATIONS  CHANGES     QUERIES
```

This reduces the impact of a compromised application credential.

---

# 🛡️ 20. Secure Functions and SECURITY DEFINER

PostgreSQL supports functions that execute with different privilege behaviour.

Two important security modes are:

- SECURITY INVOKER.
- SECURITY DEFINER.

## SECURITY INVOKER

The function executes using the privileges of the calling user.

This is the default behaviour.

## SECURITY DEFINER

The function executes using the privileges of the function owner.

Example:

```sql
CREATE FUNCTION get_student_count()
RETURNS BIGINT
LANGUAGE SQL
SECURITY DEFINER
AS $$
    SELECT COUNT(*)
    FROM students;
$$;
```

This function may access data using the function owner's privileges.

### Why is SECURITY DEFINER powerful?

It can provide controlled access to operations that ordinary users cannot execute directly.

But it can also create privilege-escalation vulnerabilities.

### Important security precautions

1. Use a dedicated function-owner role.
2. Restrict who can execute the function.
3. Set a safe `search_path`.
4. Schema-qualify referenced objects.
5. Avoid unsafe dynamic SQL.
6. Review object ownership.
7. Test behaviour with unprivileged roles.

### Safer illustrative pattern

```sql
CREATE FUNCTION get_student_count()
RETURNS BIGINT
LANGUAGE SQL
SECURITY DEFINER
SET search_path = pg_catalog, public
AS $$
    SELECT COUNT(*)
    FROM public.students;
$$;
```

Restrict execution:

```sql
REVOKE ALL
ON FUNCTION get_student_count()
FROM PUBLIC;
```

Grant only to an intended role:

```sql
GRANT EXECUTE
ON FUNCTION get_student_count()
TO dhritii_readonly;
```

The function owner and referenced object privileges must be designed carefully.

A safe `search_path` is essential because untrusted objects can otherwise influence name resolution.

---

# 🔍 21. Inspect RLS Policies

PostgreSQL provides catalogue views for inspecting row-security policies.

Use:

```sql
SELECT
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd,
    qual,
    with_check
FROM pg_policies
WHERE schemaname = 'public';
```

### Understand the columns

| Column | Meaning |
|---|---|
| `schemaname` | Schema containing the table |
| `tablename` | Protected table |
| `policyname` | Policy name |
| `permissive` | Permissive or restrictive |
| `roles` | Applicable database roles |
| `cmd` | Command type |
| `qual` | USING expression |
| `with_check` | WITH CHECK expression |

### Why inspect policies?

Imagine a production table has 12 policies.

One policy is permissive and accidentally grants access to all tenant rows.

Another policy restricts access to individual students.

Understanding policy composition is necessary to verify the final access result.

---

# 🧪 22. Complete Practical Lab — Test RLS with Multiple Roles

Let's perform a controlled test.

Use a disposable development database.

Do not experiment with production credentials or production data.

## Step 1 — Create a test table

Run as a database administrator:

```sql
CREATE TABLE rls_demo_students (
    student_id BIGINT PRIMARY KEY,
    student_name TEXT NOT NULL,
    organisation_id BIGINT NOT NULL
);
```

## Step 2 — Insert sample records

```sql
INSERT INTO rls_demo_students
VALUES
    (101, 'Aman', 10),
    (102, 'Rahul', 10),
    (201, 'Sneha', 20);
```

## Step 3 — Create an application role

```sql
CREATE ROLE rls_demo_app
LOGIN
PASSWORD 'replace_with_local_secret';
```

Grant access:

```sql
GRANT SELECT
ON rls_demo_students
TO rls_demo_app;
```

## Step 4 — Enable RLS

```sql
ALTER TABLE rls_demo_students
ENABLE ROW LEVEL SECURITY;
```

## Step 5 — Create a policy

```sql
CREATE POLICY rls_demo_tenant_policy
ON rls_demo_students
FOR SELECT
TO rls_demo_app
USING (
    organisation_id =
    NULLIF(
        current_setting(
            'app.current_organisation_id',
            true
        ),
        ''
    )::BIGINT
);
```

## Step 6 — Test as the application role

Connect as `rls_demo_app`.

Begin a transaction:

```sql
BEGIN;

SET LOCAL app.current_organisation_id = '10';

SELECT *
FROM rls_demo_students;

COMMIT;
```

Expected visible records:

```text
101 | Aman  | 10
102 | Rahul | 10
```

The record belonging to organisation 20 should not be visible.

## Step 7 — Change tenant context

```sql
BEGIN;

SET LOCAL app.current_organisation_id = '20';

SELECT *
FROM rls_demo_students;

COMMIT;
```

Expected visible record:

```text
201 | Sneha | 20
```

## Step 8 — Test missing context

```sql
BEGIN;

SELECT *
FROM rls_demo_students;

COMMIT;
```

Because the policy expression does not match any organisation when the setting is missing, the application should see no rows.

### Important test conditions

Ensure:

- The test connection is not a superuser.
- The test role does not have `BYPASSRLS`.
- The test role does not own the table.
- The role has the necessary table privilege.
- RLS is enabled.
- The policy applies to that role.

Otherwise, the experiment may produce misleading results.

---

# 🧠 23. Multi-Tenant Security Architecture

Let's connect this concept to DHritii.

Imagine DHritii supports:

- Individual learners.
- Colleges.
- Coaching institutes.
- Corporate training organisations.

Each organisation has multiple students.

### Example

```text
                 DHRITII
                    |
       ┌────────────┼────────────┐
       |            |            |
       v            v            v
   COLLEGE A     COLLEGE B    COMPANY C
       |            |            |
       v            v            v
   STUDENTS      STUDENTS     EMPLOYEES
       |            |            |
       v            v            v
    COURSES       COURSES      TRAINING
       |            |            |
       v            v            v
    PROGRESS      PROGRESS     PROGRESS
```

### Possible data model

| Table | Tenant-specific? |
|---|---|
| Organisations | Organisation records |
| Students | Yes |
| Courses | Depends on ownership model |
| Enrolments | Yes |
| Learning history | Yes |
| Personal notes | Yes |
| Global course catalogue | Possibly shared |
| Platform configuration | Depends on design |

Not every table needs the same policy.

For example, a public course catalogue might intentionally be shared.

Private student notes should have stricter access.

### Engineering principle

Do not apply one generic RLS policy to every table without understanding its ownership and sharing rules.

---

# ⚡ 24. RLS Performance Considerations

Security policies are evaluated as part of query execution.

A poorly designed policy can affect performance.

Example:

```sql
USING (
    organisation_id =
    current_setting(
        'app.current_organisation_id',
        true
    )::BIGINT
)
```

If the query also filters by organisation ID, a suitable index may help.

Example:

```sql
CREATE INDEX idx_learning_organisation_student
ON student_learning_history (
    organisation_id,
    student_id
);
```

### Performance considerations

- Index columns used frequently in policy predicates.
- Avoid unnecessarily complex policy expressions.
- Keep identity lookup efficient.
- Avoid repeated expensive subqueries.
- Check execution plans under realistic roles.
- Test queries with RLS enabled.
- Monitor row estimates and execution times.

### Important lesson

RLS correctness comes first.

Optimise the policy only after confirming that the security semantics remain correct.

---

# ⚠️ 25. Common RLS Security Mistakes

| Mistake | Risk | Better approach |
|---|---|---|
| Trusting a browser-supplied student ID | Identity spoofing | Derive identity from authenticated backend context |
| Using a superuser application role | RLS bypass | Use restricted runtime roles |
| Forgetting table privileges | Queries fail despite policies | Configure GRANT separately |
| Assuming multiple permissive policies use AND | Unintended data exposure | Understand OR/AND combination |
| Forgetting WITH CHECK | Unauthorised row creation or modification | Validate proposed rows |
| Reusing session identity settings | Cross-request leakage | Use transaction-local context |
| Ignoring table ownership | Owner bypasses RLS by default | Use separate owner and runtime roles |
| Using BYPASSRLS casually | Security policies bypassed | Restrict the attribute |
| Using unsafe SECURITY DEFINER functions | Privilege escalation | Safe search_path and least privilege |
| Testing only as an administrator | False confidence | Test with actual runtime roles |
| Applying identical policies everywhere | Incorrect sharing rules | Model ownership per table |
| Ignoring policy performance | Slow application queries | Inspect plans and indexes |

---

# 🏭 26. Industry Case Study — Protect DHritii Learning Records

Let's design a realistic security requirement.

### Requirement

A student may:

- View their own learning history.
- Update permitted learning-progress fields.
- Not change their student ID.
- Not change their organisation ID.
- Not access another student's private records.

An organisation administrator may:

- View learning history for their organisation.
- Access approved organisation reports.
- Not access unrelated organisations.

A platform administrator may:

- Perform approved cross-tenant operational tasks.
- Access sensitive information only through controlled and audited processes.

### Security architecture

```text
                DHRITII API
                     |
                     v
              AUTHENTICATED USER
                     |
                     v
             BACKEND AUTHORISATION
                     |
                     v
              DATABASE CONTEXT
                     |
                     v
              POSTGRESQL ROLE
                     |
                     v
               RLS POLICIES
                     |
          ┌──────────┼──────────┐
          |          |          |
          v          v          v
       STUDENT   ORG ADMIN   PLATFORM ADMIN
       OWN DATA  TENANT DATA CONTROLLED ACCESS
```

### Important architecture decisions

1. Authentication happens before database access.
2. The backend derives the identity from a verified authentication context.
3. The database role is restricted.
4. RLS enforces row-level boundaries.
5. Administrative operations use separate permissions.
6. Sensitive access is logged and reviewed.
7. Cross-tenant operations require explicit authorisation.
8. Connection-pool identity context is transaction-scoped.

### Important warning

A platform administrator should not automatically use a superuser database connection for ordinary application requests.

Administrative capabilities should be narrowly scoped and auditable.

---

# 🔐 27. Security Testing Checklist

Before deploying RLS, test the following.

| Test | Expected result |
|---|---|
| Student A reads own data | Allowed |
| Student A reads Student B data | Denied |
| Tenant A reads Tenant B records | Denied |
| Tenant A inserts a Tenant B record | Denied |
| Tenant A changes a row to Tenant B | Denied |
| Missing tenant context | Denied or no visible rows |
| Unauthorised database role | Denied |
| Table owner behaviour | Verified explicitly |
| Superuser behaviour | Known RLS bypass |
| Connection reuse | No identity leakage |
| Administrative access | Explicitly authorised |
| SECURITY DEFINER functions | Reviewed and tested |

### Important distinction

A query returning zero rows is not always proof that every security boundary works correctly.

Test:

- SELECT.
- INSERT.
- UPDATE.
- DELETE.
- Bulk operations.
- Views.
- Functions.
- Application connection reuse.

---

# 📝 28. AKTU Examination Preparation

## Important theory questions

**Q1. Define Row-Level Security.**

Row-Level Security is a database mechanism that restricts access to individual rows according to defined security policies.

**Q2. What is the purpose of `ENABLE ROW LEVEL SECURITY`?**

It enables row-security enforcement for the specified table.

**Q3. What is a PostgreSQL RLS policy?**

A policy defines conditions that determine which rows a database role may access or modify.

**Q4. Explain USING.**

`USING` defines which existing rows are visible or eligible for an operation.

**Q5. Explain WITH CHECK.**

`WITH CHECK` validates proposed rows created or modified by an operation.

**Q6. What is the difference between permissive and restrictive policies?**

Permissive policies combine using OR, while restrictive policies combine using AND.

**Q7. What is multi-tenancy?**

Multi-tenancy is an architecture in which one application or platform serves multiple organisations or customers while maintaining appropriate data isolation.

**Q8. Does RLS replace GRANT and REVOKE?**

No. RLS controls row access, while ordinary privileges control permission to perform database operations.

**Q9. Which roles bypass RLS?**

Superusers and roles with `BYPASSRLS` bypass RLS; table owners normally bypass it unless `FORCE ROW LEVEL SECURITY` is enabled.

**Q10. What is `SET LOCAL`?**

It sets a PostgreSQL configuration value for the current transaction only.

**Q11. Why is connection-pool identity handling important?**

Because pooled connections are reused, and incorrect session-state handling can expose one user's context to another request.

**Q12. What is SECURITY DEFINER?**

It is a function security mode in which the function executes with the privileges of its owner.

---

# 🧠 29. GATE-Style Conceptual Questions

**Q1.** What is the main purpose of RLS?

Answer: Restrict access to individual database rows.

**Q2.** Which clause controls visibility of existing rows?

Answer: `USING`.

**Q3.** Which clause validates proposed inserted or updated rows?

Answer: `WITH CHECK`.

**Q4.** How are permissive policies combined?

Answer: OR.

**Q5.** How are restrictive policies combined?

Answer: AND.

**Q6.** Does RLS automatically grant SELECT privileges?

Answer: No.

**Q7.** Does a superuser bypass RLS?

Answer: Yes.

**Q8.** What does FORCE ROW LEVEL SECURITY change?

Answer: It subjects the table owner to RLS during ordinary access, but not superusers or `BYPASSRLS` roles.

**Q9.** What is the purpose of `SET LOCAL`?

Answer: Set a configuration value for the current transaction.

**Q10.** Can a custom PostgreSQL setting independently prove a user's identity?

Answer: No.

**Q11.** Why is RLS useful for multi-tenant systems?

Answer: It can enforce tenant-specific row access at the database layer.

**Q12.** Why must RLS be tested using an ordinary application role?

Answer: Administrative and owner roles may bypass RLS, producing misleading test results.

---

# 🧪 30. Knowledge Check

### Question 1

What does RLS stand for?

A. Row-Level Security  
B. Role-Level Storage  
C. Record Loading System  
D. Runtime Lock Service

### Question 2

Which command enables RLS?

A. `CREATE ROLE`  
B. `ALTER TABLE ... ENABLE ROW LEVEL SECURITY`  
C. `GRANT ALL`  
D. `CREATE INDEX`

### Question 3

Which clause controls access to existing rows?

A. WITH CHECK  
B. USING  
C. RETURNING  
D. DEFAULT

### Question 4

Which clause validates proposed rows?

A. USING  
B. WITH CHECK  
C. ORDER BY  
D. GROUP BY

### Question 5

How are permissive policies combined?

A. AND  
B. OR  
C. XOR  
D. NOT

### Question 6

How are restrictive policies combined?

A. OR  
B. AND  
C. UNION  
D. JOIN

### Question 7

Does RLS grant table-level privileges?

A. Yes  
B. No

### Question 8

Which role type bypasses RLS?

A. Ordinary login role  
B. Superuser  
C. Read-only role  
D. Application role

### Question 9

What is the purpose of SET LOCAL?

A. Create a new table  
B. Set a value for the current transaction  
C. Enable replication  
D. Delete a policy

### Question 10

Is a browser-supplied student ID automatically a trustworthy RLS identity?

A. Yes  
B. No

**Answer key:** 1-A, 2-B, 3-B, 4-B, 5-B, 6-B, 7-B, 8-B, 9-B, 10-B.

---

# 🏆 31. Independent Engineering Challenges

## Beginner Challenges

1. Create a test student table.
2. Insert records for multiple organisations.
3. Create an application database role.
4. Grant SELECT privileges.
5. Enable RLS.
6. Create a SELECT policy.
7. Test tenant filtering.
8. Create an INSERT policy.
9. Test WITH CHECK.
10. Inspect policies using `pg_policies`.

## Intermediate Challenges

11. Implement individual student isolation.
12. Implement organisation-level isolation.
13. Combine permissive and restrictive policies.
14. Create separate SELECT and UPDATE policies.
15. Test DELETE restrictions.
16. Test missing identity context.
17. Test connection reuse.
18. Separate migration and runtime roles.
19. Inspect `BYPASSRLS` and table ownership.
20. Test RLS with multiple application roles.

## Advanced Challenges

21. Build a multi-tenant learning database.
22. Implement transaction-local identity propagation.
23. Implement secure SECURITY DEFINER functions.
24. Design administrative access policies.
25. Test concurrent requests using a connection pool.
26. Perform an RLS performance benchmark.
27. Review RLS policy composition.
28. Create a cross-tenant security test suite.
29. Document your threat model.
30. Perform a security review of the complete application.

## Professional Challenge — DHritii Multi-Tenant Security System

Build a working database security architecture.

### Required features

- Multiple organisations.
- Multiple students per organisation.
- Tenant-specific learning history.
- RLS enabled.
- Student-level access restrictions.
- Organisation-level access restrictions.
- Separate application roles.
- Transaction-local identity context.
- Secure connection-pool behaviour.
- Administrative access strategy.
- RLS policy tests.
- Security documentation.

### Required evidence

- Database schema.
- RLS policies.
- Role definitions.
- Permission grants.
- Identity propagation implementation.
- Application integration tests.
- Cross-tenant isolation tests.
- Connection-pool tests.
- Administrative access tests.
- Performance report.
- Threat model.
- Security architecture diagram.

---

# 📋 32. Module Mastery Checklist

| Skill | Required evidence |
|---|---|
| Security fundamentals | Explain authentication and authorisation |
| RLS fundamentals | Explain row-level access restrictions |
| Enable RLS | Configure protected tables |
| USING | Restrict existing rows |
| WITH CHECK | Validate proposed rows |
| Policy composition | Understand OR and AND behaviour |
| Command policies | Configure SELECT, INSERT, UPDATE and DELETE |
| Role privileges | Combine GRANT with RLS |
| Bypass behaviour | Identify privileged roles |
| Identity context | Establish authenticated application context |
| Connection pooling | Prevent identity leakage |
| Tenant isolation | Protect organisation data |
| Secure functions | Review SECURITY DEFINER behaviour |
| Policy inspection | Use `pg_policies` |
| Security testing | Verify allowed and denied operations |

### L2 completion standard

You should be able to build a multi-tenant PostgreSQL application where ordinary application roles access only the rows permitted by correctly designed RLS policies.

---

# 🔗 33. Knowledge Bridge — Module 31

Congratulations! 🎉

You now understand how PostgreSQL can enforce row-level access restrictions even when application queries do not manually include every security condition. 🔐

But security is much bigger than row filtering.

Imagine DHritii is now storing:

- Password-related authentication data.
- Private learning records.
- API credentials.
- Payment references.
- Organisation information.
- Sensitive audit records.

We must protect information at multiple levels.

Our next engineering challenge is to understand database encryption, secure credentials, auditing and security operations.

## 🚀 Next Module 31 — PostgreSQL Encryption, Credential Security and Database Auditing

We will explore:

- Data encryption at rest.
- TLS encryption in transit.
- PostgreSQL password authentication.
- SCRAM-SHA-256.
- Password hashing fundamentals.
- Application secrets.
- `pgcrypto`.
- Sensitive-data protection.
- Audit logging.
- PostgreSQL logging configuration.
- Access monitoring.
- Security incident investigation.
- Backup encryption.
- Key-management principles.
- Practical DHritii database security lab.

---

# ❤️ Final Engineering Reminder

RLS is not simply a SQL feature. It is a database-enforced security boundary. 🛡️

Remember these principles:

1. **Authentication identifies the user.** 🪪
2. **Authorisation decides what the user can do.** 🔐
3. **RLS restricts access to individual rows.** 🧱
4. **USING checks existing rows.** 🔍
5. **WITH CHECK validates proposed rows.** ✍️
6. **Permissive policies combine with OR.** ➕
7. **Restrictive policies combine with AND.** 🔗
8. **RLS does not replace GRANT and REVOKE.** ⚖️
9. **Superusers and BYPASSRLS roles bypass RLS.** ⚠️
10. **Connection-pool identity must be transaction-safe.** 🔄
11. **Application-supplied identity must be trustworthy.** 🧠
12. **Security policies must be tested using real application roles.** 🧪

The real engineering milestone is not merely hiding another student's records from the frontend. 😄

It is making sure the database itself refuses unauthorised access, even when an application developer accidentally forgets a filter. ❤️
