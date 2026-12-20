# Module 04 — Roles, Users, Privileges and Access Control 🔐

> **Subject:** 04 — Database Management Systems & Database Engineering  
> **Tier:** A — Deep Engineering  
> **Technology:** PostgreSQL  
> **Mastery Level:** L2 — Implement  
> **Phase:** A — Environment and Database Administration  
> **Module:** 04 of 36  
> **Previous Module:** 03 — Database and Schema Management  
> **Next Module:** 05 — SQL Data Definition Language (DDL) and Schema Implementation

---

# 🎯 1. Mission Briefing — Who Can Do What?

Imagine that you are building a university management system. 🎓

It contains:

- Student information.
- Teacher information.
- Examination records.
- Course information.
- Financial records.
- Administrative data.

Now imagine that every person receives the same database access. 😭

A student could modify examination results, a teacher could delete financial records, and an ordinary application account could potentially change the entire database structure.

That is a security disaster waiting to happen. 🚨

We need a system that answers three questions:

1. **Who are you?** — Identity.
2. **What are you allowed to access?** — Authorization.
3. **What operations can you perform?** — Privileges.

PostgreSQL provides roles, ownership and privileges to implement this.

Our mission is to build a secure database permission system.

---

# 🧠 2. First Understand the Difference: Authentication vs Authorization

These two terms sound similar, but they solve different problems.

## 2.1 Authentication — Prove Your Identity

Authentication answers:

**Are you really the person or application you claim to be?** 🪪

Imagine entering a university examination hall.

The invigilator checks your identity card.

If your identity is valid, you are allowed to enter the verification process.

In PostgreSQL, authentication can involve:

- Password authentication.
- SCRAM-SHA-256.
- Certificate authentication.
- Operating-system-based authentication.
- Other supported authentication methods.

For example, a client attempts to connect:

```text
Username: student_app
Password: ********
Database: university_management
```

PostgreSQL checks the configured authentication rules and credentials.

If authentication fails, the connection is rejected.

## 2.2 Authorization — What Are You Allowed to Do?

Now imagine that your identity has been verified.

Does that mean you can enter the principal's office, modify examination results and access financial records?

Obviously not. 😂

Authorization controls what an authenticated role can do.

For example:

| Role | Allowed operation |
|---|---|
| student_app | Read permitted student information |
| teacher_app | Manage permitted course information |
| examination_app | Manage examination records |
| database_admin | Perform authorised database administration |

Authentication establishes identity.

Authorization determines permissions.

## 2.3 Visual Difference

```text
             CLIENT CONNECTION
                     |
                     v
             AUTHENTICATION
                     |
              Are credentials
                  valid?
                 /     \
               NO       YES
               |         |
               v         v
            REJECT    CONNECT
                          |
                          v
                    AUTHORIZATION
                          |
                  Check privileges
                          |
                   Is operation
                    permitted?
                     /      \
                   NO        YES
                   |          |
                   v          v
                 DENY       EXECUTE
```

Remember:

**A successful login does not mean unlimited database access.** 🔐

---

# 🏗️ 3. What Is a PostgreSQL Role?

A role is a database identity that can own database objects and receive privileges.

This is the central concept of PostgreSQL access control.

A role can represent:

- A human database administrator.
- An application service.
- A reporting application.
- A read-only account.
- A group of users.
- A specialised database process.

PostgreSQL uses the same role system for users and groups.

## 3.1 The Interesting Part

PostgreSQL does not fundamentally separate users and groups into completely different object types.

Instead, it uses roles.

A role with the `LOGIN` attribute can authenticate and establish a session.

A role without `LOGIN` cannot directly log in.

This gives us flexibility.

## 3.2 Role Visualisation

Imagine a company:

```text
               POSTGRESQL ROLES
                       |
          +------------+------------+
          |            |            |
          v            v            v
       ADMIN        APPLICATION    REPORTING
          |            |            |
          v            v            v
      Full Admin    App Access    Read Access
```

These roles can receive different privileges.

## 3.3 CREATE ROLE Syntax

Basic syntax:

```sql
CREATE ROLE role_name;
```

Example:

```sql
CREATE ROLE student_app;
```

This creates a role without the `LOGIN` attribute by default.

Therefore, it cannot directly authenticate as a normal login role.

## 3.4 CREATE USER vs CREATE ROLE

PostgreSQL also supports:

```sql
CREATE USER student_app;
```

In PostgreSQL, `CREATE USER` is essentially an alternative form of `CREATE ROLE` that includes `LOGIN` by default.

Compare:

```sql
CREATE ROLE student_group;
```

```sql
CREATE USER student_app;
```

Conceptually:

| Command | LOGIN by default |
|---|---|
| `CREATE ROLE` | No |
| `CREATE USER` | Yes |

You can explicitly control this behaviour with role attributes.

---

# 🔑 4. Important Role Attributes

Roles can have different attributes that control their capabilities.

Let's explore the most important ones.

## 4.1 LOGIN

Allows a role to establish a database session.

```sql
CREATE ROLE application_user
LOGIN;
```

This role can attempt to connect, provided the connection, authentication and database permissions allow it.

## 4.2 NOLOGIN

Prevents a role from directly logging in.

```sql
CREATE ROLE application_group
NOLOGIN;
```

This is useful for creating reusable permission groups.

Other login roles can become members of this role.

## 4.3 PASSWORD

A password can be configured when creating a role:

```sql
CREATE ROLE application_user
LOGIN
PASSWORD 'replace_with_a_strong_secret';
```

However, do not put real production passwords into:

- Git repositories.
- Public SQL files.
- Screenshots.
- Shared documentation.
- Application source code.

For interactive password changes, prefer:

```text
\password application_user
```

The psql command prompts for the password instead of requiring you to place it directly in the SQL command.

Password storage and authentication behaviour depend on PostgreSQL configuration.

SCRAM-SHA-256 is the recommended modern password authentication method for supported configurations.

## 4.4 SUPERUSER

A superuser has extremely powerful administrative privileges.

Example:

```sql
CREATE ROLE emergency_admin
LOGIN
SUPERUSER;
```

This is an illustrative administrative command, not a recommendation for ordinary application accounts.

A superuser can bypass many permission checks.

**Never give application accounts SUPERUSER just because something is returning permission denied.** 😭

Fix the actual privilege configuration instead.

## 4.5 CREATEDB

Allows a role to create databases.

```sql
CREATE ROLE database_creator
LOGIN
CREATEDB;
```

This does not automatically make the role a superuser.

## 4.6 CREATEROLE

Allows a role to create, alter and manage roles within the limits of its authority.

```sql
CREATE ROLE role_manager
LOGIN
CREATEROLE;
```

Modern PostgreSQL role-management rules include additional restrictions, particularly around which roles can be administered.

Do not treat `CREATEROLE` as equivalent to unrestricted superuser access.

## 4.7 VALID UNTIL

A role password can have an expiration time.

Example:

```sql
CREATE ROLE temporary_user
LOGIN
PASSWORD 'replace_with_a_strong_secret'
VALID UNTIL '2027-01-31 23:59:59+05:30';
```

This controls password validity.

It is not the same as automatically deleting or disabling the role at that time.

## 4.8 CONNECTION LIMIT

You can restrict the number of concurrent sessions for a role.

```sql
CREATE ROLE reporting_user
LOGIN
CONNECTION LIMIT 5;
```

This can help control how many sessions that role establishes.

It does not replace application connection pooling or server-wide connection management.

## 4.9 Inspect Role Attributes

```sql
SELECT
    rolname,
    rolsuper,
    rolinherit,
    rolcreaterole,
    rolcreatedb,
    rolcanlogin,
    rolconnlimit
FROM pg_roles
ORDER BY rolname;
```

`pg_roles` is a system view that provides information about PostgreSQL roles.

Some sensitive information is intentionally not exposed through this view.

---

# 👥 5. Group Roles — The Smart Way to Manage Permissions

Imagine that a university has 500 students.

Would you manually assign every permission to all 500 students?

That would be difficult to maintain.

Instead, create one group role.

```text
                student_permissions
                         |
          +--------------+--------------+
          |              |              |
          v              v              v
       student_1      student_2      student_3
          |              |              |
          +--------------+--------------+
                         |
                         v
                 Shared Permissions
```

PostgreSQL allows roles to be members of other roles.

## 5.1 Create a Group Role

```sql
CREATE ROLE student_permissions
NOLOGIN;
```

This role acts as a reusable permission group.

## 5.2 Create Login Roles

```sql
CREATE ROLE student_101
LOGIN;

CREATE ROLE student_102
LOGIN;
```

## 5.3 Grant Group Membership

```sql
GRANT student_permissions TO student_101;

GRANT student_permissions TO student_102;
```

Now both login roles are members of the shared group role.

We will later grant privileges to the group role itself.

This avoids duplicating permission assignments.

## 5.4 Why Is This Useful?

Suppose students need permission to read a course catalogue.

Instead of granting the same permission individually to 500 users, grant it once to the group role.

New members can then be added to the group.

This is easier to maintain.

---

# 🧬 6. Role Membership and INHERIT

Membership allows one role to become a member of another role.

But membership and automatic privilege inheritance are related concepts that should not be confused.

## 6.1 Basic Membership

```sql
GRANT student_permissions TO student_101;
```

This creates a role-membership relationship.

## 6.2 INHERIT

The `INHERIT` attribute controls whether a role automatically uses privileges inherited through applicable role memberships.

For example:

```sql
CREATE ROLE student_101
LOGIN
INHERIT;
```

With appropriate membership options, the role can use inherited privileges without explicitly switching roles.

## 6.3 NOINHERIT

```sql
CREATE ROLE controlled_user
LOGIN
NOINHERIT;
```

This prevents automatic inheritance of membership privileges.

The role may still be able to use `SET ROLE` where membership and membership options permit it.

## 6.4 SET ROLE

A role can switch its effective identity to another role when permitted.

Example:

```sql
SET ROLE student_permissions;
```

To return to the original session role:

```sql
RESET ROLE;
```

The exact role-switching behaviour depends on membership options and PostgreSQL version.

PostgreSQL 16 introduced more granular membership options, including:

- `INHERIT`.
- `SET`.
- `ADMIN`.

These determine how membership privileges are inherited, whether the member can switch into the granted role, and whether it can administer membership.

For now, remember the fundamental distinction:

- Membership defines a relationship between roles.
- Inheritance determines whether privileges flow automatically.
- `SET ROLE` changes the effective role for the session.

---

# 🏢 7. PostgreSQL Privilege Architecture

Now let's understand the permission system itself.

PostgreSQL privileges determine which operations a role can perform on an object.

Different object types have different privileges.

For example:

| Object | Important privileges |
|---|---|
| Database | CONNECT, CREATE, TEMPORARY |
| Schema | USAGE, CREATE |
| Table | SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER |
| Sequence | USAGE, SELECT, UPDATE |
| Function | EXECUTE |
| Procedure | EXECUTE |

Privileges are granted using `GRANT`.

They can be withdrawn using `REVOKE`.

---

# 🗂️ 8. Database-Level Privileges

Remember our database:

```text
university_management
```

Suppose a reporting application needs to connect to it.

First, create a login role:

```sql
CREATE ROLE reporting_app
LOGIN;
```

Now grant database connection permission:

```sql
GRANT CONNECT
ON DATABASE university_management
TO reporting_app;
```

This allows the role to connect, subject to authentication and other connection requirements.

## 8.1 CONNECT

Allows connection to the database.

```sql
GRANT CONNECT
ON DATABASE university_management
TO reporting_app;
```

## 8.2 CREATE

Allows creation of schemas within the database, subject to applicable restrictions.

```sql
GRANT CREATE
ON DATABASE university_management
TO reporting_app;
```

This is powerful and should not be granted casually.

An application that only reads data normally does not need this privilege.

## 8.3 TEMPORARY

Allows creation of temporary tables in the database.

```sql
GRANT TEMPORARY
ON DATABASE university_management
TO reporting_app;
```

## 8.4 Revoke Database Privileges

```sql
REVOKE CREATE
ON DATABASE university_management
FROM reporting_app;
```

This removes the specified grant where applicable.

It does not automatically remove privileges obtained through another role or another grant source.

## 8.5 Inspect Database Privileges

Inside psql:

```text
\l
```

The output includes database access privilege information.

You can also use:

```sql
SELECT
    datname,
    datacl
FROM pg_database
WHERE datname = 'university_management';
```

`datacl` stores database access-control information.

A NULL ACL can indicate that default privileges apply.

---

# 📂 9. Schema-Level Privileges

Now suppose our database contains:

```text
university_management
       |
       +-- cse
       +-- ece
       +-- administration
       +-- reporting
```

We want the reporting application to access the reporting schema.

We do not want it to create or modify random schemas.

## 9.1 USAGE

```sql
GRANT USAGE
ON SCHEMA reporting
TO reporting_app;
```

`USAGE` allows the role to look up objects within the schema, subject to privileges on those objects.

It does not automatically grant permission to read every table.

## 9.2 CREATE

```sql
GRANT CREATE
ON SCHEMA reporting
TO reporting_app;
```

This allows the role to create objects within that schema, subject to the required ownership and other rules.

A read-only reporting account generally should not receive this permission.

## 9.3 Revoke CREATE

```sql
REVOKE CREATE
ON SCHEMA reporting
FROM reporting_app;
```

## 9.4 Inspect Schema Privileges

```sql
SELECT
    nspname,
    nspacl
FROM pg_namespace
WHERE nspname = 'reporting';
```

You can also use:

```text
\dn+
```

This provides additional schema information, including access privileges where available.

---

# 📋 10. Table-Level Privileges

Now comes the part most application developers encounter frequently.

Suppose we have:

```text
students.profiles
students.records
academics.courses
examinations.results
```

A student application should not receive permission to modify every table.

Let's learn individual table privileges.

## 10.1 SELECT — Read Data

```sql
GRANT SELECT
ON TABLE students.profiles
TO student_app;
```

The role can read the permitted table, subject to other applicable security rules.

Example:

```sql
SELECT *
FROM students.profiles;
```

## 10.2 INSERT — Add Data

```sql
GRANT INSERT
ON TABLE students.profiles
TO student_app;
```

This allows insertion into the table.

## 10.3 UPDATE — Modify Data

```sql
GRANT UPDATE
ON TABLE students.profiles
TO student_app;
```

This allows permitted updates.

## 10.4 DELETE — Remove Rows

```sql
GRANT DELETE
ON TABLE students.profiles
TO student_app;
```

This allows deletion of rows from the table.

## 10.5 Other Table Privileges

PostgreSQL also supports:

- `TRUNCATE`.
- `REFERENCES`.
- `TRIGGER`.

For example:

```sql
GRANT REFERENCES
ON TABLE academics.courses
TO course_manager;
```

This permits the role to create foreign-key references to the table, subject to the relevant rules.

## 10.6 Grant Multiple Privileges Together

```sql
GRANT SELECT, INSERT, UPDATE
ON TABLE students.profiles
TO student_app;
```

This grants three privileges.

It does not grant DELETE.

## 10.7 Revoke Table Privileges

```sql
REVOKE DELETE
ON TABLE students.profiles
FROM student_app;
```

This removes the specified privilege from that grant source.

Remember: a role may still have the privilege through another membership or grant.

---

# 🧪 11. Practical Permission Test

Let's create a small table and verify actual access.

First, connect as an administrative role with the necessary authority.

```sql
CREATE SCHEMA security_lab;
```

Create a table:

```sql
CREATE TABLE security_lab.public_notes (
    note_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL
);
```

Insert a sample record:

```sql
INSERT INTO security_lab.public_notes (
    title,
    content
)
VALUES (
    'PostgreSQL Security',
    'Learning role-based access control.'
);
```

Create a login role:

```sql
CREATE ROLE notes_reader
LOGIN;
```

Grant database connection permission:

```sql
GRANT CONNECT
ON DATABASE university_management
TO notes_reader;
```

Grant schema usage:

```sql
GRANT USAGE
ON SCHEMA security_lab
TO notes_reader;
```

Grant table read permission:

```sql
GRANT SELECT
ON TABLE security_lab.public_notes
TO notes_reader;
```

Now connect as `notes_reader`.

Inside psql:

```text
\c university_management notes_reader
```

Try:

```sql
SELECT *
FROM security_lab.public_notes;
```

This should work if authentication and all other relevant access conditions are satisfied.

Now try:

```sql
DELETE FROM security_lab.public_notes;
```

This should fail because the role was not granted DELETE permission, assuming it does not obtain that permission through another path.

Congratulations! 🎉

You have implemented your first restricted database account.

---

# 🔢 12. Sequence Privileges

PostgreSQL identity columns and serial-style columns use sequence objects.

For example:

```sql
CREATE TABLE students.accounts (
    student_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL
);
```

The identity mechanism uses an associated sequence internally.

This introduces an important permission detail.

Table privileges and sequence privileges are separate.

A role may have permission to insert into a table but still encounter sequence-related permission problems in some sequence-based designs.

## 12.1 Sequence Privileges

PostgreSQL supports:

- `USAGE`.
- `SELECT`.
- `UPDATE`.

Example:

```sql
GRANT USAGE
ON SEQUENCE students.accounts_student_id_seq
TO student_app;
```

The sequence name in this example is illustrative.

Inspect the actual sequence name instead of assuming it.

You can use:

```sql
SELECT
    pg_get_serial_sequence(
        'students.accounts',
        'student_id'
    );
```

This function can identify the sequence associated with a serial or identity column.

## 12.2 Grant on All Sequences in a Schema

```sql
GRANT USAGE
ON ALL SEQUENCES IN SCHEMA students
TO student_app;
```

This applies to sequences that exist when the command runs.

It does not automatically cover future sequences.

We will address future objects using default privileges.

---

# 🔄 13. GRANT and REVOKE — The Permission Control System

These are two essential PostgreSQL commands.

## 13.1 GRANT

`GRANT` assigns privileges or role membership.

General structure:

```sql
GRANT privilege
ON object
TO role_name;
```

Example:

```sql
GRANT SELECT
ON TABLE academics.courses
TO student_app;
```

## 13.2 REVOKE

`REVOKE` removes privileges or role membership.

General structure:

```sql
REVOKE privilege
ON object
FROM role_name;
```

Example:

```sql
REVOKE SELECT
ON TABLE academics.courses
FROM student_app;
```

## 13.3 Permission Lifecycle

```text
             CREATE ROLE
                  |
                  v
             ROLE EXISTS
                  |
                  v
              GRANT
                  |
                  v
          ROLE HAS PRIVILEGE
                  |
                  v
          PERMITTED OPERATION
                  |
                  v
              REVOKE
                  |
                  v
       GRANTED PRIVILEGE REMOVED
```

Important:

`REVOKE` does not necessarily remove the privilege if it is still available through another membership, grant or ownership relationship.

---

# 🌍 14. The PUBLIC Role

PostgreSQL includes a special role named:

```text
PUBLIC
```

`PUBLIC` represents all roles.

For example:

```sql
GRANT CONNECT
ON DATABASE university_management
TO PUBLIC;
```

This grants the CONNECT privilege to all roles, subject to other access requirements.

This can be useful in some environments, but it should be deliberate.

You can revoke a privilege from PUBLIC:

```sql
REVOKE CONNECT
ON DATABASE university_management
FROM PUBLIC;
```

However, before changing PUBLIC privileges, inspect the effect on applications and users.

A permission granted to PUBLIC is broadly available.

Treat it carefully.

---

# ⚙️ 15. Ownership vs Privileges

This is an important distinction.

A role can have privileges without owning an object.

For example:

```sql
GRANT SELECT
ON TABLE academics.courses
TO reporting_app;
```

The reporting application can read the table.

But it does not own the table.

The owner normally has inherent authority over the object and can manage its permissions.

An object owner can also transfer ownership when permitted.

Example:

```sql
ALTER TABLE academics.courses
OWNER TO database_owner;
```

The executing role must have the necessary authority, and the new owner must satisfy PostgreSQL's ownership requirements.

## 15.1 Ownership Visualisation

```text
              DATABASE OBJECT
                     |
                     v
                   OWNER
                     |
          +----------+----------+
          |                     |
          v                     v
     Controls object       Grants privileges
          |                     |
          +----------+----------+
                     |
                     v
              OTHER ROLES
                     |
                     v
              Limited access
```

Ownership is not simply another ordinary privilege.

It is a distinct relationship with special authority.

---

# 🔮 16. ALTER DEFAULT PRIVILEGES

This is one of the most important features for real applications.

Suppose your application creates new tables every month.

You grant SELECT to the reporting role on every existing table.

But next month, a new table is created.

Does the reporting role automatically receive SELECT permission on that new table?

Not necessarily.

This is where default privileges help.

## 16.1 The Problem

Imagine:

```text
TODAY
  |
  +-- students
  +-- courses
  +-- results

NEXT MONTH
  |
  +-- students
  +-- courses
  +-- results
  +-- attendance
```

You granted privileges on the existing tables.

The new `attendance` table may not have the intended permissions.

## 16.2 Configure Default Privileges

Suppose the role `database_owner` creates future tables in the `academics` schema.

Execute as a role authorised to configure the relevant default privileges:

```sql
ALTER DEFAULT PRIVILEGES
FOR ROLE database_owner
IN SCHEMA academics
GRANT SELECT
ON TABLES
TO reporting_app;
```

This configures default SELECT privileges for future tables created by `database_owner` in `academics`.

## 16.3 Default Sequence Privileges

```sql
ALTER DEFAULT PRIVILEGES
FOR ROLE database_owner
IN SCHEMA academics
GRANT USAGE
ON SEQUENCES
TO reporting_app;
```

## 16.4 Default Function Privileges

```sql
ALTER DEFAULT PRIVILEGES
FOR ROLE database_owner
IN SCHEMA academics
GRANT EXECUTE
ON FUNCTIONS
TO reporting_app;
```

## 16.5 Important Default Privilege Rules

Remember these points:

- Default privileges apply to future objects, not existing objects.
- They are associated with the role that creates the objects.
- They can be configured globally or for a particular schema.
- Schema-specific default privileges add to the applicable global defaults.
- A default REVOKE does not cancel a global default GRANT in every situation; understand the additive behaviour before designing a policy.
- They do not automatically apply to objects created by unrelated roles.

This feature is extremely useful in automated migration systems.

---

# 🛡️ 17. Least Privilege Principle

Now let's understand a professional security principle.

**A role should receive only the permissions required to perform its assigned job.** 🔐

This is called the Principle of Least Privilege.

Imagine a reporting application.

It only needs to read course and student reports.

Should it receive:

- SUPERUSER?
- CREATEDB?
- CREATEROLE?
- DELETE?
- TRUNCATE?
- CREATE on every schema?

No.

It needs only the permissions required for reporting.

## 17.1 Bad Design

```sql
CREATE ROLE reporting_app
LOGIN
SUPERUSER;
```

This is dangerous.

If the application is compromised, the attacker may gain extremely broad database authority.

## 17.2 Better Design

```sql
CREATE ROLE reporting_app
LOGIN;
```

Grant only the required database connection permission:

```sql
GRANT CONNECT
ON DATABASE university_management
TO reporting_app;
```

Grant access to the reporting schema:

```sql
GRANT USAGE
ON SCHEMA reporting
TO reporting_app;
```

Grant access to the required view:

```sql
GRANT SELECT
ON reporting.all_students
TO reporting_app;
```

Now the role has a limited purpose.

## 17.3 Security Layers

```text
             APPLICATION ROLE
                    |
                    v
            DATABASE CONNECT
                    |
                    v
              SCHEMA USAGE
                    |
                    v
              TABLE SELECT
                    |
                    v
             READ PERMITTED DATA
```

Each layer must allow the operation.

A missing privilege at any required layer can cause permission denial.

---

# 🏗️ 18. Build a Realistic Application Role Architecture

Let's design a role system for DHritii Learning.

We need:

1. Application read access.
2. Application write access.
3. Reporting access.
4. Database ownership.
5. Administrative management.

We will separate permission groups from login roles.

## 18.1 Architecture

```text
                  DHritii DATABASE
                         |
            +------------+------------+
            |            |            |
            v            v            v
        APP GROUP     REPORT GROUP  ADMIN GROUP
            |            |            |
            v            v            v
        READ/WRITE       READ       MANAGEMENT
            |            |            |
            v            v            v
       app_service   report_service  db_admin
```

## 18.2 Create Permission Groups

```sql
CREATE ROLE dhritii_app_rw NOLOGIN;

CREATE ROLE dhritii_app_read NOLOGIN;

CREATE ROLE dhritii_reporting NOLOGIN;
```

## 18.3 Create Login Roles

```sql
CREATE ROLE dhritii_api
LOGIN;

CREATE ROLE dhritii_report_service
LOGIN;
```

## 18.4 Grant Membership

```sql
GRANT dhritii_app_rw TO dhritii_api;

GRANT dhritii_reporting TO dhritii_report_service;
```

## 18.5 Grant Database Connection

```sql
GRANT CONNECT
ON DATABASE dhritii_learning
TO dhritii_api, dhritii_report_service;
```

## 18.6 Grant Schema Access

For the API role:

```sql
GRANT USAGE
ON SCHEMA users, courses, learning
TO dhritii_app_rw;
```

For reporting:

```sql
GRANT USAGE
ON SCHEMA analytics
TO dhritii_reporting;
```

## 18.7 Grant Application Table Privileges

```sql
GRANT SELECT, INSERT, UPDATE
ON ALL TABLES IN SCHEMA users, courses, learning
TO dhritii_app_rw;
```

For reporting:

```sql
GRANT SELECT
ON ALL TABLES IN SCHEMA analytics
TO dhritii_reporting;
```

## 18.8 Configure Future Table Privileges

For tables created by the actual object-owning role, configure appropriate default privileges.

Example:

```sql
ALTER DEFAULT PRIVILEGES
FOR ROLE postgres
IN SCHEMA analytics
GRANT SELECT
ON TABLES
TO dhritii_reporting;
```

This example assumes `postgres` is the role creating the future analytics objects.

In a production architecture, use a dedicated migration or object-owner role instead of automatically making the superuser the owner of every application object.

## 18.9 Important Design Observation

We have created permission groups and login roles.

The permission groups are reusable.

The login roles represent the identities used by applications.

This separation makes the system easier to maintain.

---

# 🔍 19. Inspect Roles and Privileges

A database engineer must know how to investigate access problems.

Let's learn the inspection commands.

## 19.1 List Roles in psql

```text
\du
```

Detailed form:

```text
\du+
```

## 19.2 Inspect Role Membership

```sql
SELECT
    member.rolname AS member_role,
    granted.rolname AS granted_role
FROM pg_auth_members AS m
JOIN pg_roles AS member
    ON member.oid = m.member
JOIN pg_roles AS granted
    ON granted.oid = m.roleid
ORDER BY member.rolname, granted.rolname;
```

Membership option details can also be inspected in the catalogue on PostgreSQL versions that expose them.

## 19.3 Inspect Table Privileges

```sql
SELECT
    grantee,
    table_schema,
    table_name,
    privilege_type
FROM information_schema.role_table_grants
ORDER BY
    grantee,
    table_schema,
    table_name,
    privilege_type;
```

## 19.4 Check Whether a Role Has a Privilege

PostgreSQL provides privilege-checking functions.

Example:

```sql
SELECT
    has_table_privilege(
        'reporting_app',
        'reporting.all_students',
        'SELECT'
    );
```

This returns a Boolean result.

You can also check schema usage:

```sql
SELECT
    has_schema_privilege(
        'reporting_app',
        'reporting',
        'USAGE'
    );
```

And database connection:

```sql
SELECT
    has_database_privilege(
        'reporting_app',
        'university_management',
        'CONNECT'
    );
```

These functions are useful during debugging and automated permission tests.

---

# 🚨 20. Authentication Configuration Preview — pg_hba.conf

Roles and privileges control database authorisation.

But connection authentication is also controlled by PostgreSQL configuration.

One important file is:

```text
pg_hba.conf
```

HBA means Host-Based Authentication.

It defines which authentication rules apply to incoming connection attempts.

A simplified rule looks like:

```text
TYPE  DATABASE  USER  ADDRESS  METHOD
```

Example:

```text
host    university_management    reporting_app    127.0.0.1/32    scram-sha-256
```

This rule describes:

- Connection type: TCP/IP host connection.
- Database: `university_management`.
- Role: `reporting_app`.
- Client address: localhost IPv4.
- Authentication method: SCRAM-SHA-256.

Important:

The first matching HBA rule is used.

If authentication fails under that rule, PostgreSQL does not simply continue searching for another matching rule.

Also remember:

- `pg_hba.conf` controls connection authentication.
- Database privileges control access after connection.
- Schema privileges control namespace access.
- Table privileges control operations on tables.

These are different layers.

---

# 🧪 21. Complete Practical Lab — University RBAC System

Now let's implement a realistic permission architecture.

Use the database:

```text
university_management
```

Ensure that the required schemas and tables from Module 03 exist.

## Step 1 — Create Permission Groups

Execute as an authorised administrator:

```sql
CREATE ROLE university_students NOLOGIN;

CREATE ROLE university_teachers NOLOGIN;

CREATE ROLE university_reporting NOLOGIN;
```

## Step 2 — Create Application Login Roles

```sql
CREATE ROLE student_service
LOGIN;

CREATE ROLE teacher_service
LOGIN;

CREATE ROLE report_service
LOGIN;
```

Configure credentials securely using:

```text
\password student_service
\password teacher_service
\password report_service
```

## Step 3 — Add Memberships

```sql
GRANT university_students TO student_service;

GRANT university_teachers TO teacher_service;

GRANT university_reporting TO report_service;
```

## Step 4 — Grant Database Connection

```sql
GRANT CONNECT
ON DATABASE university_management
TO student_service, teacher_service, report_service;
```

## Step 5 — Grant Schema Access

Students:

```sql
GRANT USAGE
ON SCHEMA cse
TO university_students;
```

Teachers:

```sql
GRANT USAGE
ON SCHEMA cse, academics
TO university_teachers;
```

Reporting:

```sql
GRANT USAGE
ON SCHEMA reporting
TO university_reporting;
```

These commands assume the schemas exist.

## Step 6 — Grant Student Permissions

```sql
GRANT SELECT
ON TABLE cse.students
TO university_students;
```

The student group can read the table.

For a real student application, table-wide SELECT might expose information that an individual student should not see.

A production design may use carefully defined views, row-level security or application-level filtering.

We will encounter more advanced database security techniques later.

## Step 7 — Grant Teacher Permissions

```sql
GRANT SELECT
ON TABLE academics.courses
TO university_teachers;
```

```sql
GRANT INSERT, UPDATE
ON TABLE academics.courses
TO university_teachers;
```

## Step 8 — Grant Reporting Permissions

```sql
GRANT SELECT
ON TABLE reporting.all_students
TO university_reporting;
```

## Step 9 — Verify Permissions

```sql
SELECT
    has_table_privilege(
        'student_service',
        'cse.students',
        'SELECT'
    ) AS can_read_students;
```

```sql
SELECT
    has_table_privilege(
        'student_service',
        'cse.students',
        'DELETE'
    ) AS can_delete_students;
```

The expected Boolean outcomes are:

```text
can_read_students  = true
can_delete_students = false
```

These are expected results under the permissions we designed, assuming no additional grants or ownership privileges exist.

## Step 10 — Test Real Connections

Connect using the relevant login roles.

```text
\c university_management student_service
```

Try a permitted SELECT operation.

Then try a DELETE operation against the same table.

The first should succeed, while the second should be denied under our intended permission model.

Always verify the actual result in your environment.

---

# 🧯 22. Common Permission Errors and Troubleshooting

Database security errors are extremely common during application development.

Let's learn to diagnose them.

## Error 1 — Permission Denied for Database

Example:

```text
ERROR: permission denied for database university_management
```

Possible cause:

The role does not have CONNECT permission.

Inspect:

```sql
SELECT has_database_privilege(
    'student_service',
    'university_management',
    'CONNECT'
);
```

Possible correction:

```sql
GRANT CONNECT
ON DATABASE university_management
TO student_service;
```

## Error 2 — Permission Denied for Schema

Example:

```text
ERROR: permission denied for schema cse
```

Possible cause:

The role lacks schema USAGE.

Correction:

```sql
GRANT USAGE
ON SCHEMA cse
TO student_service;
```

## Error 3 — Permission Denied for Table

Example:

```text
ERROR: permission denied for table students
```

Possible cause:

The role lacks SELECT, INSERT or another required table privilege.

Inspect:

```sql
SELECT has_table_privilege(
    'student_service',
    'cse.students',
    'SELECT'
);
```

Correction:

```sql
GRANT SELECT
ON TABLE cse.students
TO student_service;
```

## Error 4 — Permission Denied for Sequence

Possible cause:

The role lacks the necessary sequence privilege.

Inspect the sequence:

```sql
SELECT pg_get_serial_sequence(
    'cse.students',
    'student_id'
);
```

Then grant the required sequence privilege if applicable.

## Error 5 — Role Does Not Exist

Example:

```text
ERROR: role "student_service" does not exist
```

Inspect:

```text
\du
```

Create the role if appropriate.

## Error 6 — Password Authentication Failed

Possible causes:

- Incorrect password.
- Wrong username.
- Incorrect authentication configuration.
- Password authentication method mismatch.
- The role is not permitted by the matching HBA rule.

Inspect role existence and connection configuration.

Do not solve this by enabling unrestricted `trust` authentication.

## Error 7 — User Can Still Access Data After REVOKE

Possible causes:

- The privilege was granted through another role.
- The role owns the object.
- The role is a superuser.
- PUBLIC has the privilege.
- Another grant path still provides access.

Inspect all applicable privilege sources.

A single REVOKE command does not necessarily remove every possible route to a privilege.

---

# 🧠 23. Industry Security Principles

A production database requires more than a collection of GRANT statements.

Let's understand the principles that guide real database security.

## 23.1 Least Privilege

Give each role only the privileges needed for its responsibility.

## 23.2 Separation of Duties

Do not combine unrelated responsibilities into one powerful account.

For example:

- Application execution.
- Database migration.
- Reporting.
- Database administration.

These may use separate roles.

## 23.3 Avoid Shared Human Accounts

Individual human administrators should have individually attributable accounts where possible.

Shared accounts make auditing and accountability harder.

## 23.4 Separate Development and Production

Do not use the same credentials and unrestricted permissions across every environment.

## 23.5 Protect Secrets

Store credentials using an appropriate secrets-management mechanism.

Never hardcode production passwords into Git-tracked source files.

## 23.6 Audit Access

Monitor important operations and investigate unexpected permission changes.

## 23.7 Use TLS Where Required

Protect database connections when communicating over networks.

Authentication does not automatically encrypt the connection.

## 23.8 Use Row-Level Security When Necessary

Ordinary table-level SELECT permission may expose every row in a table.

Sometimes a student should only see their own records.

PostgreSQL supports Row-Level Security (RLS), which can restrict which rows a role may access.

Example concept:

```text
STUDENT A
    |
    v
Can access records belonging to Student A

STUDENT B
    |
    v
Can access records belonging to Student B
```

RLS is a separate feature involving policies and table configuration.

We will study it in an appropriate later security module rather than pretending that ordinary SELECT grants solve row-level isolation.

---

# 🎓 24. AKTU and GATE Preparation

## Short Answer Questions

1. Define a PostgreSQL role.
2. Differentiate authentication and authorization.
3. Differentiate CREATE USER and CREATE ROLE.
4. What is the LOGIN attribute?
5. What is a NOLOGIN role?
6. Define role membership.
7. What is the purpose of GRANT?
8. What is the purpose of REVOKE?
9. What is the PUBLIC role?
10. Define the Principle of Least Privilege.
11. What is the purpose of ALTER DEFAULT PRIVILEGES?
12. Differentiate schema USAGE and CREATE privileges.

## Long Answer Questions

1. Explain the PostgreSQL role system.
2. Explain database, schema and table privileges.
3. Explain role membership and inheritance.
4. Explain GRANT and REVOKE with examples.
5. Explain database security using the least-privilege principle.
6. Explain the purpose of default privileges.
7. Explain the difference between object ownership and object privileges.
8. Explain PostgreSQL authentication using pg_hba.conf.

## Practical SQL Questions

**Question 1:** Create a role named `student_user` that can log in.

**Question 2:** Create a role named `student_group` without login permission.

**Question 3:** Grant membership in `student_group` to `student_user`.

**Question 4:** Grant CONNECT on `college_db` to `student_user`.

**Question 5:** Grant USAGE on the `students` schema.

**Question 6:** Grant SELECT on `students.profiles`.

**Question 7:** Revoke DELETE permission from a role.

**Question 8:** Grant default SELECT privileges on future tables in a schema.

**Question 9:** Explain why a role may still access a table after one privilege has been revoked.

**Question 10:** Explain why a login role should not automatically receive SUPERUSER privileges.

---

# 🧩 25. Knowledge Mastery Quiz

### Q1. Is a PostgreSQL role always a login account?

**Answer:** No. A role requires LOGIN to establish a normal database session.

### Q2. Are CREATE USER and CREATE ROLE fundamentally separate object systems?

**Answer:** No. PostgreSQL implements users and groups through the role system.

### Q3. Does CONNECT grant permission to read every table?

**Answer:** No. It only provides the database connection privilege.

### Q4. Does schema USAGE automatically grant SELECT on every table?

**Answer:** No. Object-level privileges are separate.

### Q5. Can multiple login roles share a permission group?

**Answer:** Yes. Roles can be members of other roles.

### Q6. Does REVOKE always remove every possible source of a privilege?

**Answer:** No. Other grants, ownership, membership or superuser authority may still provide access.

### Q7. Do default privileges automatically affect existing tables?

**Answer:** No. They configure privileges for future objects created by the relevant role.

### Q8. What does the PUBLIC role represent?

**Answer:** All database roles.

### Q9. What is the least-privilege principle?

**Answer:** Grant only the permissions necessary for a role's responsibilities.

### Q10. Does authentication guarantee authorisation?

**Answer:** No. Authentication and authorisation are separate security stages.

---

# 🧪 26. Independent Engineering Challenge

Build your own secure university database permission system.

## Challenge A — Roles

Create:

- `university_admin_group`.
- `teacher_group`.
- `student_group`.
- `reporting_group`.

Make them NOLOGIN roles.

## Challenge B — Login Accounts

Create:

- `teacher_service`.
- `student_service`.
- `report_service`.

Assign appropriate group memberships.

## Challenge C — Database Permissions

Give each login role the necessary CONNECT permission.

## Challenge D — Schema Permissions

Give each group USAGE on only the required schemas.

## Challenge E — Table Permissions

Design the following access rules:

| Role | Students | Courses | Results | Reports |
|---|---|---|---|---|
| Student | Limited read | Read | Restricted access | Read |
| Teacher | Limited read | Manage permitted data | Manage permitted data | Read |
| Reporting | Read permitted views | Read permitted views | Read permitted views | Read |
| Administrator | Administrative control | Administrative control | Administrative control | Administrative control |

For this challenge, ordinary table grants can demonstrate basic access control.

For genuine per-student and per-teacher row restrictions, investigate PostgreSQL Row-Level Security separately.

## Challenge F — Default Privileges

Configure appropriate default privileges for future reporting objects.

## Challenge G — Permission Investigation

Use:

- `\du`.
- `\l`.
- `\dp`.
- `has_table_privilege`.
- `has_schema_privilege`.
- `has_database_privilege`.

## Challenge H — Security Review

Explain why your application roles do not need SUPERUSER, CREATEDB or CREATEROLE.

---

# 📊 27. Module 04 Mastery Rubric

| Competency | Evidence |
|---|---|
| Role fundamentals | Explain roles, users and groups |
| Role creation | Create login and no-login roles |
| Role attributes | Configure relevant attributes |
| Membership | Grant and inspect role membership |
| Database privileges | Configure CONNECT, CREATE and TEMPORARY |
| Schema privileges | Configure USAGE and CREATE |
| Table privileges | Configure CRUD and other permissions |
| Sequence privileges | Understand sequence access |
| GRANT and REVOKE | Implement and troubleshoot permission changes |
| Default privileges | Configure privileges for future objects |
| Least privilege | Design restricted application accounts |
| Troubleshooting | Diagnose authentication and authorisation failures |

## Completion Criteria

Mark this module complete when you can independently:

- Create PostgreSQL roles.
- Explain login and no-login roles.
- Create permission groups.
- Configure role membership.
- Grant database privileges.
- Grant schema privileges.
- Grant table privileges.
- Configure sequence access.
- Revoke permissions safely.
- Configure default privileges.
- Inspect effective access.
- Diagnose permission errors.
- Build a practical least-privilege architecture.

Reading alone does not establish mastery.

You must execute the SQL, inspect the results and test the permissions using different roles.

---

# 🔗 28. Knowledge Bridge — Module 05

Our database now has:

- A server.
- Databases.
- Schemas.
- Roles.
- Permissions.
- An access-control architecture.

But we still need to understand how database structures are created and maintained systematically.

For example:

- How do we create tables?
- How do we define columns?
- How do we choose data types?
- How do we add constraints?
- How do we modify table structures?
- How do we remove database objects safely?

That takes us to the next module.

## Next Module — Module 05: SQL Data Definition Language (DDL) and Schema Implementation

We will explore:

1. SQL language categories.
2. DDL fundamentals.
3. CREATE TABLE.
4. Data type selection.
5. Column definitions.
6. Primary keys.
7. Foreign keys.
8. UNIQUE constraints.
9. CHECK constraints.
10. NOT NULL.
11. DEFAULT.
12. ALTER TABLE.
13. DROP TABLE.
14. TRUNCATE.
15. Constraints and dependencies.
16. Practical schema implementation.
17. Migration-friendly database design.

We will begin building real database structures instead of only configuring the environment.

---

# ❤️ 29. Final Engineering Lesson

Remember these three concepts:

```text
AUTHENTICATION
      |
      v
WHO ARE YOU?
      |
      v
AUTHORIZATION
      |
      v
WHAT CAN YOU ACCESS?
      |
      v
PRIVILEGES
      |
      v
WHAT CAN YOU DO?
```

And remember the most important security principle:

**Never give an application more database authority than it actually needs.** 🔐

A beginner asks:

"How do I make this permission error disappear?"

A database engineer asks:

"Which exact privilege is missing, why is it missing, and what is the smallest safe permission change that fixes it?"

That difference is what we are training for. 🚀

**Module 04 — Roles, Users, Privileges and Access Control: Give every identity the access it needs, and nothing more.** ❤️
