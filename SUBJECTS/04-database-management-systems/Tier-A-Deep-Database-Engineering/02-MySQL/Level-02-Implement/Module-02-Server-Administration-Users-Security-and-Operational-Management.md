# 🔐 MYSQL L2 — MODULE 02
# Server Administration, Users, Security and Operational Management

**Subject:** 04 — Database Management Systems & Database Engineering  
**Tier:** A — Deep Engineering  
**Mastery Level:** L2 — Implement  
**Module:** 02 of 05  
**Prerequisite:** Module 01 — Installation, Environment Setup and Configuration  
**Primary Technology:** MySQL Community Server  
**Primary Storage Engine:** InnoDB  
**Learning Mode:** Understand → Configure → Administer → Secure → Monitor → Troubleshoot

---

# 🧭 01. OUR MISSION — BECOME THE PERSON WHO CONTROLS THE DATABASE

Imagine that you have developed a university management application. 🎓

Your university database contains:

- Student information.
- Teacher information.
- Examination records.
- Payment information.
- Course details.
- Administrative information.

Now imagine giving every employee unrestricted access to the entire database. 😵

A student could modify examination records.  
A teacher could access payment information.  
An application developer could accidentally delete important tables.

This is not a database-design problem.

This is an **access-control and administration problem**.

That is why database servers need administration and security.

## 🎯 What will you achieve?

By completing this module, you should be able to:

1. Understand MySQL server administration.
2. Understand MySQL accounts and authentication.
3. Create and manage database users.
4. Understand the username-host account model.
5. Grant and revoke privileges.
6. Create and manage roles.
7. Apply the principle of least privilege.
8. Inspect sessions and active connections.
9. Understand global and session variables.
10. Configure basic server security.
11. Monitor server activity.
12. Troubleshoot authentication and permission failures.

Our mission:

```text
             MYSQL SERVER
                   │
                   ▼
           ADMINISTRATION
                   │
       ┌───────────┼───────────┐
       ▼           ▼           ▼
    USERS       SECURITY     MONITORING
       │           │           │
       ▼           ▼           ▼
    ACCOUNTS    PRIVILEGES   SESSIONS
       │           │           │
       └───────────┼───────────┘
                   ▼
           CONTROLLED SERVER
```

---

# 🧠 02. WHAT IS DATABASE ADMINISTRATION?

Database administration is the process of managing, securing, configuring and maintaining a database server.

The person responsible for this work is commonly called a **Database Administrator (DBA)**.

Think of a university.

A university has:

- A principal.
- Teachers.
- Students.
- Accountants.
- Administrative employees.

Each person has different responsibilities and permissions.

A database server also needs a structured access system.

## 2.1 What does a DBA actually do?

A DBA may be responsible for:

| Responsibility | Explanation |
|---|---|
| User management | Creating and managing database accounts |
| Security | Protecting database access |
| Privileges | Controlling what users can do |
| Configuration | Managing server settings |
| Monitoring | Observing server activity |
| Availability | Keeping the database accessible |
| Backup | Protecting data against loss |
| Recovery | Restoring data after failures |
| Performance | Investigating slow database operations |
| Maintenance | Maintaining the database environment |

In this module, our main focus is users, privileges, security and operational administration.

Backup, recovery and advanced performance operations will be explored further in Module 05 and later mastery levels.

## 2.2 DBA vs Database Developer

These roles overlap, but their primary responsibilities differ.

| Database Administrator | Database Developer |
|---|---|
| Manages database infrastructure | Builds database functionality |
| Manages accounts | Writes application queries |
| Configures server | Implements database logic |
| Controls access | Uses granted permissions |
| Monitors server | Investigates application queries |
| Handles operational reliability | Implements data workflows |

In smaller organisations, one engineer may perform both roles.

---

# 🏗️ 03. MYSQL SERVER ADMINISTRATION ARCHITECTURE

Before writing administration commands, understand what you are controlling.

```text
                  MYSQL SERVER
                       │
              ┌────────┴────────┐
              ▼                 ▼
        CONNECTION LAYER     SERVER ENGINE
              │                 │
              ▼                 ▼
         CLIENT SESSIONS     SQL PROCESSING
              │                 │
              ▼                 ▼
         AUTHENTICATION      PRIVILEGE CHECKS
              │                 │
              └────────┬────────┘
                       ▼
                 STORAGE ENGINE
                       │
                       ▼
                    INNODB
                       │
                       ▼
                  DATABASE DATA
```

When a client connects, MySQL must determine:

1. Who is connecting?
2. Is the account valid?
3. Can the account authenticate?
4. What privileges does the account possess?
5. Is the requested operation permitted?

These questions form the foundation of database access control.

---

# 👤 04. UNDERSTANDING MYSQL ACCOUNTS

This is one of the most important concepts in MySQL administration.

## 4.1 What is a database account?

A database account represents an identity used to connect to MySQL.

An account generally contains:

- Username.
- Host component.
- Authentication configuration.
- Account restrictions.
- Privileges.

For example:

```sql
'aman'@'localhost'
```

This means:

- Username: `aman`
- Host component: `localhost`

But wait!

Why does MySQL need a host component?

Because a database account may be permitted to connect from particular locations.

Imagine an office building.

You may have an employee named Aman.

But the security system may allow Aman to enter only through a particular entrance.

The identity and the permitted origin both matter.

MySQL uses a similar idea.

## 4.2 Understanding username and host

Consider these accounts:

```sql
'aman'@'localhost'
'aman'@'192.168.1.10'
'aman'@'%'
```

They are not automatically equivalent.

| Account | Meaning |
|---|---|
| `'aman'@'localhost'` | Account matching local-host connections |
| `'aman'@'192.168.1.10'` | Account matching the specified host |
| `'aman'@'%'` | Account with a broad host pattern |

The `%` wildcard can match multiple host values.

However, wildcard host matching has security implications and should not be used casually.

### Important distinction

The account:

```sql
'aman'@'localhost'
```

is not simply another spelling of:

```sql
'aman'@'%'
```

MySQL considers both the username and host when determining the matching account.

## 4.3 Why does MySQL use host-specific accounts?

Suppose your university database is hosted on a central server.

You may want:

- Local administrator access.
- Application-server access.
- Restricted reporting access.
- No unrestricted access from unknown external hosts.

Host-specific accounts help implement these restrictions.

### Visual model

```text
                  MYSQL SERVER
                       │
             ┌─────────┼─────────┐
             ▼         ▼         ▼
         LOCAL PC   APP SERVER  ADMIN PC
             │         │         │
             ▼         ▼         ▼
         LOCAL USER  APP USER  ADMIN USER
```

Each connection can be matched against an appropriate MySQL account.

---

# 🔑 05. AUTHENTICATION — HOW MYSQL KNOWS WHO YOU ARE

Authentication answers one question:

**Are you really the account you claim to be?**

Imagine entering a college examination hall.

You say your name is Aman.

The invigilator checks your identity card.

MySQL performs an authentication process before allowing a session to proceed.

## 5.1 Authentication vs authorisation

These two concepts are different.

### Authentication

Determines identity.

Example:

"Are you Aman?"

### Authorisation

Determines permissions.

Example:

"Can Aman modify examination records?"

Visualise it:

```text
           USER CONNECTION
                  │
                  ▼
            AUTHENTICATION
                  │
          ┌───────┴───────┐
          ▼               ▼
       SUCCESS          FAILURE
          │               │
          ▼               ▼
      IDENTITY          REJECT
      VERIFIED
          │
          ▼
       AUTHORISATION
          │
          ▼
    PRIVILEGE VALIDATION
          │
          ▼
      OPERATION ALLOWED
      OR DENIED
```

A user may successfully authenticate but still lack permission to perform a particular operation.

This is extremely important.

## 5.2 MySQL authentication plugins

MySQL supports authentication through configurable authentication plugins.

Common examples include:

- `caching_sha2_password`.
- `mysql_native_password` in installations where it is available and enabled.
- Other supported authentication plugins.

The availability and default behaviour depend on the MySQL version and configuration.

For modern MySQL 8.0 and 8.4 environments, `caching_sha2_password` is commonly used.

Do not assume every MySQL version has identical authentication support.

## 5.3 Inspect authentication configuration

You can inspect account information using:

```sql
SELECT
    User,
    Host,
    plugin,
    account_locked
FROM mysql.user;
```

This accesses the system account metadata.

Administrative privileges are required.

Do not modify system tables directly to manage accounts.

Use supported account-management SQL statements instead.

## 5.4 Inspect your current account

```sql
SELECT USER();
```

And:

```sql
SELECT CURRENT_USER();
```

These functions have different meanings.

- `USER()` reports the presented connection identity.
- `CURRENT_USER()` reports the account MySQL uses for privilege checking.

They may produce different results.

---

# 🧑‍💻 06. CREATING MYSQL USERS

Now we start practical administration.

Suppose our university application needs a separate account.

We should not use the root account for ordinary application operations.

Instead, create an application-specific user.

## 6.1 CREATE USER

Basic syntax:

```sql
CREATE USER 'username'@'host'
IDENTIFIED BY 'password';
```

Example:

```sql
CREATE USER 'dhritii_app'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';
```

This creates an account.

It does not automatically grant permission to access every database.

That is good.

Account creation and privilege assignment are separate responsibilities.

## 6.2 Verify account creation

```sql
SELECT
    User,
    Host
FROM mysql.user
WHERE User = 'dhritii_app';
```

## 6.3 Display account information

```sql
SHOW CREATE USER 'dhritii_app'@'localhost';
```

This displays the account definition and relevant account properties.

Be careful when sharing output because account definitions can contain security-sensitive configuration.

## 6.4 Create a reporting account

Suppose an employee only needs to read student records.

Create:

```sql
CREATE USER 'report_user'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';
```

We will grant read-only permissions later.

## 6.5 Create an administrative account

```sql
CREATE USER 'db_operator'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';
```

Do not immediately grant all privileges.

First determine what responsibilities this account actually needs.

---

# 🔄 07. MODIFYING AND DELETING USERS

Account administration does not end after creation.

Users may change roles, leave an organisation or require account restrictions.

## 7.1 Change account password

```sql
ALTER USER 'dhritii_app'@'localhost'
IDENTIFIED BY 'Another_Strong_Unique_Password';
```

Use secure password-generation and secret-management practices.

Never reuse a real production password in documentation.

## 7.2 Lock an account

```sql
ALTER USER 'report_user'@'localhost' ACCOUNT LOCK;
```

Account locking prevents the account from establishing new authenticated connections.

It is useful when an account must be temporarily disabled.

Existing sessions should be considered separately.

## 7.3 Unlock an account

```sql
ALTER USER 'report_user'@'localhost' ACCOUNT UNLOCK;
```

## 7.4 Delete an account

```sql
DROP USER 'report_user'@'localhost';
```

This removes the account.

Before dropping an account in a real environment:

1. Verify the account identity.
2. Check application dependencies.
3. Review ownership and privileges.
4. Confirm that removal is intended.
5. Document the change.

---

# 🛡️ 08. UNDERSTANDING MYSQL PRIVILEGES

Now comes the most important security concept.

Authentication establishes identity.

Privileges determine what that identity can do.

Imagine a university.

| Person | Permission |
|---|---|
| Student | View own records |
| Teacher | View assigned courses and submit marks |
| Accountant | Manage payment records |
| Administrator | Manage the system |

Everyone may have a valid identity.

But everyone should not have the same permissions.

MySQL uses privileges to implement this control.

## 8.1 What is a privilege?

A privilege is permission to perform an operation.

Examples:

- SELECT.
- INSERT.
- UPDATE.
- DELETE.
- CREATE.
- ALTER.
- DROP.
- INDEX.
- EXECUTE.

Different privileges allow different database operations.

## 8.2 Important MySQL privileges

| Privilege | Purpose |
|---|---|
| SELECT | Read records |
| INSERT | Add records |
| UPDATE | Modify records |
| DELETE | Delete records |
| CREATE | Create database objects |
| ALTER | Modify structures |
| DROP | Remove database objects |
| INDEX | Create and remove indexes |
| EXECUTE | Execute stored routines |
| CREATE VIEW | Create views |
| SHOW VIEW | Inspect view definitions |
| TRIGGER | Create triggers |

Additional administrative and dynamic privileges exist.

The exact privilege set depends on the MySQL version.

## 8.3 Understanding privilege scope

Privileges can apply at different scopes.

### Global scope

Applies across the server.

Example:

```sql
GRANT ... ON *.* TO 'user'@'host';
```

The `*.*` notation represents all databases and all tables.

### Database scope

Applies to a particular database.

```sql
GRANT ... ON university.* TO 'user'@'host';
```

### Table scope

Applies to a particular table.

```sql
GRANT ... ON university.students TO 'user'@'host';
```

### Column scope

Some privileges can be restricted to specific columns.

For example:

```sql
GRANT SELECT (student_id, name)
ON university.students
TO 'report_user'@'localhost';
```

This allows the account to read the specified columns rather than every column in that table.

### Visual hierarchy

```text
                 MYSQL SERVER
                      │
                      ▼
                 GLOBAL SCOPE
                      │
                      ▼
                 DATABASE SCOPE
                      │
                      ▼
                  TABLE SCOPE
                      │
                      ▼
                 COLUMN SCOPE
```

The narrower the scope, the more specifically you can control access.

---

# 🎯 09. GRANT — GIVING PERMISSIONS

The `GRANT` statement assigns privileges.

General syntax:

```sql
GRANT privilege_list
ON database_name.table_name
TO 'username'@'host';
```

## 9.1 Grant read permission

Suppose the reporting user needs to read all tables in the university database.

```sql
GRANT SELECT
ON university.*
TO 'report_user'@'localhost';
```

This allows SELECT access within the specified database.

## 9.2 Grant insert permission

```sql
GRANT INSERT
ON university.registrations
TO 'dhritii_app'@'localhost';
```

The application can insert records into the specified table.

## 9.3 Grant update permission

```sql
GRANT UPDATE
ON university.students
TO 'dhritii_app'@'localhost';
```

## 9.4 Grant multiple privileges

```sql
GRANT SELECT, INSERT, UPDATE
ON university.students
TO 'dhritii_app'@'localhost';
```

## 9.5 Grant all privileges

```sql
GRANT ALL PRIVILEGES
ON university.*
TO 'db_operator'@'localhost';
```

This grants the privileges applicable to the specified scope.

It does not automatically mean the account receives every global administrative capability.

Use broad grants only when genuinely required.

---

# 🚫 10. REVOKE — REMOVING PERMISSIONS

What happens when an employee changes responsibilities?

Suppose the reporting user previously had UPDATE permission.

Now the employee should only read records.

We must remove the unnecessary privilege.

That is the purpose of `REVOKE`.

## 10.1 Basic syntax

```sql
REVOKE privilege_list
ON database_name.table_name
FROM 'username'@'host';
```

## 10.2 Remove UPDATE permission

```sql
REVOKE UPDATE
ON university.students
FROM 'dhritii_app'@'localhost';
```

## 10.3 Remove SELECT permission

```sql
REVOKE SELECT
ON university.*
FROM 'report_user'@'localhost';
```

## 10.4 Verify permissions

```sql
SHOW GRANTS FOR 'dhritii_app'@'localhost';
```

This displays the account's granted privileges and roles.

### GRANT vs REVOKE

| GRANT | REVOKE |
|---|---|
| Adds privileges | Removes privileges |
| Expands permitted operations | Reduces permitted operations |
| Used for access assignment | Used for access restriction |

### Important rule

MySQL normally updates privilege information immediately when you use account-management statements such as `GRANT`, `REVOKE`, `CREATE USER` and `ALTER USER`.

You do not normally need to execute `FLUSH PRIVILEGES` after using these supported statements.

`FLUSH PRIVILEGES` is relevant in special administrative circumstances, such as when grant tables have been modified directly.

Direct modification of grant tables is not the recommended account-management workflow.

---

# 👥 11. MYSQL ROLES — MANAGING PERMISSIONS INTELLIGENTLY

Imagine an organisation with 100 employees.

Giving each employee 15 individual permissions would be difficult to manage.

Instead, create roles.

A role is a named collection of privileges.

Then assign the role to users.

This is much easier.

## 11.1 What is a role?

Think of roles as job descriptions.

For example:

- Reader.
- Writer.
- Database Operator.
- Application Administrator.

Each role has a specific set of permissions.

### Visual model

```text
                  MYSQL SERVER
                       │
                       ▼
                  ROLE SYSTEM
                       │
          ┌────────────┼────────────┐
          ▼            ▼            ▼
       READER        WRITER       OPERATOR
          │            │            │
          ▼            ▼            ▼
       SELECT       SELECT        ADMIN
                    INSERT        PRIVILEGES
                    UPDATE
          │            │            │
          └────────────┼────────────┘
                       ▼
                  MYSQL USERS
```

## 11.2 Create a reader role

```sql
CREATE ROLE 'university_reader';
```

Grant permissions:

```sql
GRANT SELECT
ON university.*
TO 'university_reader';
```

## 11.3 Create a writer role

```sql
CREATE ROLE 'university_writer';
```

Grant permissions:

```sql
GRANT SELECT, INSERT, UPDATE
ON university.*
TO 'university_writer';
```

## 11.4 Assign role to user

```sql
GRANT 'university_reader'
TO 'report_user'@'localhost';
```

Now the account has been granted the reader role.

## 11.5 Set a default role

A granted role is not necessarily active automatically in every session.

Configure the default role:

```sql
SET DEFAULT ROLE 'university_reader'
TO 'report_user'@'localhost';
```

This makes the role active by default for new sessions, subject to role configuration.

## 11.6 Inspect roles

```sql
SHOW GRANTS FOR 'report_user'@'localhost';
```

## 11.7 Activate a role manually

Within an appropriate session:

```sql
SET ROLE 'university_reader';
```

## 11.8 Remove a role

```sql
REVOKE 'university_reader'
FROM 'report_user'@'localhost';
```

## 11.9 Delete a role

```sql
DROP ROLE 'university_reader';
```

Before deleting a role, check whether other accounts or roles depend on it.

### Why are roles useful?

Because they separate:

- User identity.
- Job responsibility.
- Database permissions.

A user can change responsibilities without manually rebuilding every privilege assignment.

---

# 🧩 12. THE PRINCIPLE OF LEAST PRIVILEGE

This is a fundamental security principle.

**Give every account only the permissions it needs to perform its assigned task.**

Imagine a library employee.

The employee needs permission to issue books.

Does the employee also need permission to modify student examination results?

No.

Likewise, a database application should not automatically receive administrative privileges.

## 12.1 Incorrect approach

```sql
GRANT ALL PRIVILEGES
ON *.*
TO 'dhritii_app'@'localhost';
```

This is unnecessarily broad for a normal application account.

## 12.2 Better approach

Suppose the application needs to:

- Read students.
- Insert registrations.
- Update learning progress.

Then grant only those privileges.

```sql
GRANT SELECT
ON university.students
TO 'dhritii_app'@'localhost';

GRANT INSERT
ON university.registrations
TO 'dhritii_app'@'localhost';

GRANT SELECT, UPDATE
ON university.learning_progress
TO 'dhritii_app'@'localhost';
```

This limits the damage that could occur if the application account is misused or compromised.

## 12.3 Security layers

```text
              DATABASE SECURITY
                      │
        ┌─────────────┼─────────────┐
        ▼             ▼             ▼
    IDENTITY       PERMISSIONS    NETWORK
        │             │             │
        ▼             ▼             ▼
    AUTHENTICATION  AUTHORISATION  RESTRICTION
        │             │             │
        └─────────────┼─────────────┘
                      ▼
                 PROTECTED DATA
```

No single security setting provides complete protection.

Security is a combination of controls.

---

# 🔌 13. SESSION AND CONNECTION MANAGEMENT

Now let's understand what happens after authentication.

A session is an active interaction between a client and the MySQL server.

Imagine a phone call.

- You dial a number.
- The other person answers.
- A communication session begins.
- You exchange information.
- The call ends.

A MySQL connection behaves similarly.

## 13.1 What is a session?

A session represents an active client interaction with the database server.

A session may contain:

- Connection identity.
- Session variables.
- Transaction state.
- Temporary tables.
- Current database.
- Session-level settings.

## 13.2 Inspect active connections

Execute:

```sql
SHOW PROCESSLIST;
```

This displays information about server threads and client connections.

You may observe:

- Connection ID.
- User.
- Host.
- Database.
- Command.
- Time.
- State.
- SQL information.

## 13.3 Show full process information

```sql
SHOW FULL PROCESSLIST;
```

This displays more complete statement information where available.

## 13.4 Understand connection states

Examples of observed command or state information may include:

- Sleep.
- Query.
- Connect.
- Waiting for locks.
- Sending data.

The exact states depend on what the server is doing.

### Visual model

```text
                MYSQL SERVER
                     │
           ┌─────────┼─────────┐
           ▼         ▼         ▼
        SESSION 1 SESSION 2 SESSION 3
           │         │         │
           ▼         ▼         ▼
        APPLICATION REPORTING ADMIN
```

Each session has its own execution context.

## 13.5 Connection limits

MySQL controls the number of simultaneous connections through server configuration.

Inspect:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

Inspect current connections:

```sql
SHOW STATUS LIKE 'Threads_connected';
```

Inspect maximum observed concurrent connections:

```sql
SHOW STATUS LIKE 'Max_used_connections';
```

## 13.6 What happens when connections are exhausted?

Imagine a server configured for a limited number of concurrent connections.

If all connection slots are occupied, new clients may receive a connection-limit error.

Possible causes:

- Application creates too many connections.
- Connections are not closed properly.
- Connection pooling is misconfigured.
- Long-running sessions remain open.
- Traffic unexpectedly increases.

This is why connection management matters.

## 13.7 Connection timeouts

Inspect relevant settings:

```sql
SHOW VARIABLES LIKE 'wait_timeout';
```

```sql
SHOW VARIABLES LIKE 'interactive_timeout';
```

These settings influence how long idle connections can remain open, depending on the session type and configuration.

Do not change timeout values without understanding application behaviour.

---

# ⚙️ 14. GLOBAL AND SESSION VARIABLES

MySQL behaviour can be influenced by system variables.

Think of them as configuration controls.

A game has settings for:

- Graphics.
- Sound.
- Difficulty.
- Controls.

MySQL has settings for:

- Connections.
- Memory.
- Character sets.
- Timeouts.
- Transaction behaviour.
- Logging.
- Storage engines.

## 14.1 What is a system variable?

A system variable controls some aspect of MySQL server or session behaviour.

Examples:

- `max_connections`.
- `wait_timeout`.
- `sql_mode`.
- `autocommit`.
- `default_storage_engine`.
- `character_set_server`.

## 14.2 Global variables

Global variables represent server-wide settings or defaults used by sessions.

Inspect:

```sql
SELECT @@GLOBAL.max_connections;
```

## 14.3 Session variables

Session variables affect the current connection.

Inspect:

```sql
SELECT @@SESSION.sql_mode;
```

## 14.4 Compare scopes

```sql
SELECT
    @@GLOBAL.max_connections;
```

Some variables support both global and session scopes, while others support only one.

Always consult the documentation for the specific variable.

## 14.5 Inspect variables

Show all:

```sql
SHOW VARIABLES;
```

Search for one variable:

```sql
SHOW VARIABLES LIKE 'max_connections';
```

Inspect status:

```sql
SHOW STATUS;
```

Remember:

- Variables describe configuration.
- Status values describe observed server activity.

## 14.6 Change a session variable

For a variable that supports session scope:

```sql
SET SESSION sql_mode = 'STRICT_TRANS_TABLES';
```

This affects the current session.

The example is illustrative; changing `sql_mode` should be based on the application's compatibility and data-validation requirements.

## 14.7 Change a global variable

Some variables can be changed dynamically:

```sql
SET GLOBAL max_connections = 200;
```

This requires appropriate administrative privileges.

It does not necessarily mean the value will survive a server restart.

Persistent configuration requires supported persistence mechanisms or configuration-file changes.

## 14.8 Important distinction

```text
SET SESSION
      │
      ▼
CURRENT CONNECTION

SET GLOBAL
      │
      ▼
SERVER-WIDE VARIABLE
```

Do not assume that a global change automatically updates every existing session's session-level value.

---

# 🛡️ 15. MYSQL SECURITY CONFIGURATION

Now we combine account management with broader security controls.

## 15.1 Secure administrative accounts

The administrative account should:

- Use a strong unique password.
- Be restricted to appropriate hosts.
- Be accessible only to authorised administrators.
- Avoid unnecessary application use.
- Be monitored and reviewed.

## 15.2 Application-specific accounts

Each application should ideally have its own database identity.

For example:

```text
DHritii API       → dhritii_app
Reporting service → report_user
Admin tool        → db_operator
```

This provides accountability and limits the impact of credential compromise.

## 15.3 Avoid shared accounts

If every application uses the same database account, it becomes difficult to determine which application performed an operation.

Separate identities improve:

- Auditability.
- Permission management.
- Incident investigation.
- Credential rotation.

## 15.4 Secure remote access

If remote connections are required:

1. Configure an appropriate bind address.
2. Restrict network access using firewall rules.
3. Create host-restricted accounts.
4. Use secure authentication.
5. Configure TLS where required.
6. Avoid exposing the database directly to the public internet.
7. Use private networking or controlled application access.

## 15.5 TLS

TLS protects communication between clients and servers against certain network interception and tampering risks.

A secure connection can provide:

- Encryption.
- Server identity verification.
- Optional client certificate authentication.

MySQL supports TLS configuration, but exact setup depends on server and client versions.

## 15.6 Inspect TLS-related variables

```sql
SHOW VARIABLES LIKE '%ssl%';
```

Inspect connection status:

```sql
SHOW SESSION STATUS LIKE 'Ssl_cipher';
```

A non-empty cipher value indicates TLS encryption is being used for the current connection.

An empty result may indicate that the connection is not using TLS.

## 15.7 Passwords and secrets

Never store real database passwords inside:

- Public Git repositories.
- Source-code files.
- Screenshots.
- Documentation.
- Application logs.

Prefer:

- Environment variables.
- Secret-management systems.
- Restricted configuration files.
- Credential rotation.

---

# 📊 16. SERVER MONITORING FOUNDATIONS

Administration also means observing the server.

You cannot manage what you never inspect.

## 16.1 What is monitoring?

Monitoring is the process of collecting and examining information about system behaviour.

Imagine a car dashboard.

It shows:

- Speed.
- Fuel.
- Temperature.
- Warning lights.

A database server also exposes information about its health and activity.

## 16.2 Server status

Inspect global status:

```sql
SHOW GLOBAL STATUS;
```

Useful examples:

```sql
SHOW GLOBAL STATUS LIKE 'Uptime';

SHOW GLOBAL STATUS LIKE 'Threads_connected';

SHOW GLOBAL STATUS LIKE 'Threads_running';

SHOW GLOBAL STATUS LIKE 'Questions';

SHOW GLOBAL STATUS LIKE 'Slow_queries';
```

## 16.3 Understand common status variables

| Variable | Meaning |
|---|---|
| Uptime | Server uptime in seconds |
| Threads_connected | Currently connected threads |
| Threads_running | Threads actively running rather than sleeping |
| Questions | Number of statements received from clients, subject to documented counting rules |
| Slow_queries | Count of statements classified as slow |

Do not interpret a single status counter without considering its scope and reset behaviour.

## 16.4 Performance Schema

Performance Schema is a MySQL feature used to inspect server execution and performance information.

It can expose:

- Statement activity.
- Wait events.
- Connection information.
- Lock information.
- Instrumentation data.

Check whether it is enabled:

```sql
SHOW VARIABLES LIKE 'performance_schema';
```

Performance Schema is a major tool for advanced monitoring and troubleshooting.

## 16.5 Inspect server engine status

```sql
SHOW ENGINE INNODB STATUS;
```

This provides diagnostic information about InnoDB.

It can help investigate:

- Transactions.
- Deadlocks.
- Lock waits.
- Buffer-pool information.
- Storage-engine activity.

The output is detailed, so learn to inspect relevant sections instead of trying to understand everything at once.

---

# 🧰 17. OPERATIONAL ADMINISTRATION

Operational administration means keeping the database environment manageable and reliable.

## 17.1 Server startup and shutdown

Windows examples:

```powershell
Start-Service MySQL84
```

```powershell
Stop-Service MySQL84
```

```powershell
Restart-Service MySQL84
```

Linux examples:

```bash
sudo systemctl start mysqld
```

```bash
sudo systemctl stop mysqld
```

```bash
sudo systemctl restart mysqld
```

Use the actual service name provided by your installation.

## 17.2 Safe shutdown

A controlled shutdown allows MySQL to perform its normal shutdown procedures.

Avoid terminating the server process forcefully unless there is a justified emergency and you understand the consequences.

Unexpected termination may require crash recovery during the next startup.

## 17.3 Server logs

Logs provide information about server events.

Important categories include:

- Error log.
- General query log.
- Slow query log.
- Binary log.

Each has a different purpose.

### Error log

Useful for:

- Startup failures.
- Configuration errors.
- Storage-engine problems.
- Server warnings.

### General query log

Records client connections and statements, depending on configuration.

It can be expensive and may expose sensitive information.

Use it carefully.

### Slow query log

Records statements that satisfy the configured slow-query logging criteria.

Useful for performance investigations.

### Binary log

Records database changes in a form used for replication and recovery workflows.

We will study its operational usage further in Module 05 and L5.

---

# 🚨 18. TROUBLESHOOTING MYSQL ADMINISTRATION

Let's become investigators.

Use the following framework:

```text
       INCIDENT REPORTED
               │
               ▼
        IDENTIFY SYMPTOM
               │
               ▼
        COLLECT EVIDENCE
               │
               ▼
        CHECK CONFIGURATION
               │
               ▼
        IDENTIFY ROOT CAUSE
               │
               ▼
        APPLY CORRECTION
               │
               ▼
        VERIFY THE RESULT
               │
               ▼
        DOCUMENT INCIDENT
```

## 18.1 Problem: Access denied

Possible causes:

- Wrong password.
- Incorrect username.
- Incorrect host component.
- Authentication plugin mismatch.
- Account locked.
- Account does not exist.

Investigation:

```sql
SELECT USER();

SELECT CURRENT_USER();
```

An administrator can inspect account metadata:

```sql
SELECT User, Host, account_locked
FROM mysql.user
WHERE User = 'dhritii_app';
```

## 18.2 Problem: User can connect but cannot read a table

This is an authorisation problem.

Authentication succeeded.

The account may lack SELECT permission.

Check:

```sql
SHOW GRANTS FOR 'dhritii_app'@'localhost';
```

## 18.3 Problem: User can read but cannot insert

Inspect INSERT permission.

```sql
SHOW GRANTS FOR 'dhritii_app'@'localhost';
```

If appropriate, grant the missing permission:

```sql
GRANT INSERT
ON university.registrations
TO 'dhritii_app'@'localhost';
```

## 18.4 Problem: Role was granted but permissions do not work

Possible causes:

- Role not active.
- Role not configured as default.
- Wrong role assigned.
- Privilege scope is insufficient.
- The session uses a different account.

Inspect:

```sql
SHOW GRANTS FOR 'report_user'@'localhost';
```

Activate an assigned role when appropriate:

```sql
SET ROLE 'university_reader';
```

## 18.5 Problem: Too many connections

Inspect:

```sql
SHOW GLOBAL STATUS LIKE 'Threads_connected';
```

And:

```sql
SHOW GLOBAL STATUS LIKE 'Max_used_connections';
```

Investigate:

- Connection leaks.
- Application pooling.
- Long-running sessions.
- Unexpected client activity.
- Configured connection limits.

Do not simply increase `max_connections` without checking memory and workload implications.

## 18.6 Problem: Server is slow

Investigate:

- Active sessions.
- Long-running queries.
- Lock waits.
- CPU and memory.
- Disk activity.
- Query execution plans.
- Slow-query logs.

A slow database does not necessarily mean the database server configuration is wrong.

The application, query design, data model and infrastructure can all contribute.

---

# 🧪 19. PRACTICAL LAB 01 — CREATE A USER MANAGEMENT SYSTEM

## Objective

Create separate database accounts for different responsibilities.

Use a local learning database.

First, create a database:

```sql
CREATE DATABASE university;
```

Create three users:

```sql
CREATE USER 'dhritii_app'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';

CREATE USER 'report_user'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';

CREATE USER 'db_operator'@'localhost'
IDENTIFIED BY 'Replace_With_A_Strong_Unique_Password';
```

Inspect the accounts:

```sql
SELECT User, Host
FROM mysql.user
WHERE User IN (
    'dhritii_app',
    'report_user',
    'db_operator'
);
```

Verify:

- All three accounts exist.
- Each account has the expected host component.
- No real credentials have been written into your repository.

**Deliverable:** Account-management SQL file and verification output.

---

# 🧪 20. PRACTICAL LAB 02 — IMPLEMENT LEAST PRIVILEGE

## Objective

Create different access levels.

First, create a simple table:

```sql
USE university;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    branch VARCHAR(50) NOT NULL
);
```

Insert a record:

```sql
INSERT INTO students
VALUES (101, 'Aman', 'CSE');
```

Grant read-only permission:

```sql
GRANT SELECT
ON university.students
TO 'report_user'@'localhost';
```

Grant application permissions:

```sql
GRANT SELECT, INSERT, UPDATE
ON university.students
TO 'dhritii_app'@'localhost';
```

Now connect using the reporting account.

```bash
mysql -u report_user -p
```

Execute:

```sql
SELECT * FROM university.students;
```

This should succeed if the account and privileges are configured correctly.

Try:

```sql
UPDATE university.students
SET branch = 'IT'
WHERE student_id = 101;
```

The update should be denied because the account does not have UPDATE permission.

**Deliverable:** Demonstrate one successful and one denied operation.

---

# 🧪 21. PRACTICAL LAB 03 — ROLE-BASED ACCESS CONTROL

## Objective

Replace repeated individual privilege assignments with roles.

Create a role:

```sql
CREATE ROLE 'student_reader';
```

Grant SELECT:

```sql
GRANT SELECT
ON university.students
TO 'student_reader';
```

Assign the role:

```sql
GRANT 'student_reader'
TO 'report_user'@'localhost';
```

Set the default role:

```sql
SET DEFAULT ROLE 'student_reader'
TO 'report_user'@'localhost';
```

Inspect grants:

```sql
SHOW GRANTS FOR 'report_user'@'localhost';
```

Reconnect as `report_user` and test SELECT.

Then inspect the active role:

```sql
SELECT CURRENT_ROLE();
```

**Deliverable:** A role-based access-control configuration.

---

# 🧪 22. PRACTICAL LAB 04 — SESSION AND SERVER MONITORING

## Objective

Understand server activity.

Open two MySQL client sessions.

### Session A

Connect to MySQL and leave the session open.

### Session B

Connect using an administrative account.

Execute:

```sql
SHOW FULL PROCESSLIST;
```

Identify:

- Your own connection.
- The other client connection.
- The database name, if selected.
- The command state.
- The connection ID.

Now inspect:

```sql
SHOW GLOBAL STATUS LIKE 'Threads_connected';

SHOW GLOBAL STATUS LIKE 'Threads_running';

SHOW GLOBAL STATUS LIKE 'Uptime';
```

Observe how the counters behave.

Remember that server activity can change between observations.

**Deliverable:** A short monitoring report.

---

# 🧪 23. PRACTICAL LAB 05 — SECURITY FAILURE INVESTIGATION

## Objective

Understand the difference between authentication and authorisation.

Create a user with limited permissions.

Try the following:

1. Connect using the account.
2. Execute SELECT on an authorised table.
3. Execute UPDATE on a table without UPDATE permission.
4. Inspect the error.
5. Inspect the account's grants.
6. Explain why the operation failed.

Your incident report must distinguish:

- Identity verification.
- Privilege checking.
- Actual cause of failure.

**Deliverable:** A documented access-control investigation.

---

# 🏗️ 24. MINI PROJECT — DHRITII UNIVERSITY ACCESS CONTROL SYSTEM

Build an access-control model for a university database.

## Required roles

| Role | Responsibilities |
|---|---|
| student_reader | Read permitted student information |
| teacher_writer | Read and update permitted academic records |
| finance_reader | Read permitted financial records |
| db_operator | Perform approved operational administration |

## Required accounts

- `dhritii_app`
- `report_user`
- `teacher_user`
- `finance_user`

## Required database structure

```text
UNIVERSITY
    │
    ├── students
    ├── teachers
    ├── courses
    ├── registrations
    ├── results
    └── payments
```

## Required implementation

- Create users.
- Create roles.
- Grant privileges.
- Assign roles.
- Configure default roles.
- Verify grants.
- Test permitted operations.
- Test denied operations.
- Document account restrictions.

## Security requirements

- No shared root account for application access.
- No unrestricted global privileges for ordinary application users.
- No plaintext real credentials in source files.
- Host restrictions wherever practical.
- Separate accounts for separate responsibilities.

## Final deliverable

A working role-based access-control system with a documented permission matrix.

---

# 🎓 25. AKTU EXAMINATION PREPARATION

## Short-answer questions

1. Define database administration.
2. What is a database administrator?
3. Define authentication.
4. Define authorisation.
5. What is a MySQL account?
6. What is the purpose of the GRANT statement?
7. What is the purpose of the REVOKE statement?
8. Define database privileges.
9. What is a database role?
10. Explain the principle of least privilege.

## Long-answer questions

1. Explain MySQL user management with suitable SQL examples.
2. Describe MySQL privilege management.
3. Explain the difference between authentication and authorisation.
4. Explain role-based access control with a suitable diagram.
5. Describe global, database, table and column privilege scopes.
6. Explain MySQL session and connection management.
7. Discuss the importance of database security.

## Practical questions

1. Write SQL statements to create a user.
2. Write SQL statements to grant SELECT permission.
3. Write SQL statements to revoke UPDATE permission.
4. Explain how to inspect user privileges.
5. Write commands to display active MySQL sessions.
6. Explain how to create and assign a role.

---

# 🧠 26. GATE-STYLE CONCEPTUAL QUESTIONS

### Question 1

Which process verifies the identity of a database user?

A. Authorisation  
B. Authentication  
C. Query optimisation  
D. Transaction processing  

**Answer:** B — Authentication.

### Question 2

A user can connect successfully but cannot update a table.

What is the most likely issue?

A. Server installation failure  
B. Missing UPDATE privilege  
C. Incorrect server port  
D. Missing SQL client  

**Answer:** B — Missing UPDATE privilege.

### Question 3

Which MySQL statement removes a privilege?

A. CREATE  
B. ALTER  
C. REVOKE  
D. SELECT  

**Answer:** C — REVOKE.

### Question 4

What is the primary advantage of database roles?

A. They eliminate authentication.  
B. They organise privileges for easier assignment.  
C. They replace SQL.  
D. They automatically encrypt every table.  

**Answer:** B.

### Question 5

Which security principle recommends granting only the permissions necessary for a task?

A. Data redundancy  
B. Least privilege  
C. Normalisation  
D. Denormalisation  

**Answer:** B — Least privilege.

---

# 🧩 27. KNOWLEDGE CHECK — EXPLAIN WITHOUT MEMORISING

Answer these questions in your own words.

1. Why does MySQL identify an account using both username and host?
2. Why are authentication and authorisation different?
3. Can a user authenticate successfully but still fail to execute SQL?
4. Why should applications avoid root credentials?
5. How does a role simplify privilege management?
6. Why is global permission more powerful than table-level permission?
7. Why can connection leaks cause application failures?
8. What is the difference between a global variable and a session variable?
9. Why is monitoring necessary?
10. Why should database access be restricted by network and account configuration?

## Brain challenge

Explain this scenario:

A reporting application connects successfully to MySQL but receives an error when trying to modify student records.

Your explanation should identify:

- Authentication status.
- Authorisation status.
- Relevant privileges.
- Diagnostic commands.
- Appropriate correction.

---

# 🏆 28. MODULE 02 MASTERY CHECKLIST

## Account management

- [ ] I understand the username-host model.
- [ ] I can create users.
- [ ] I can modify accounts.
- [ ] I can lock and unlock accounts.
- [ ] I can remove accounts.
- [ ] I can inspect account information.

## Authentication and authorisation

- [ ] I understand authentication.
- [ ] I understand authorisation.
- [ ] I can distinguish authentication failure from permission failure.
- [ ] I understand authentication plugins.
- [ ] I understand account restrictions.

## Privileges

- [ ] I can grant SELECT.
- [ ] I can grant INSERT.
- [ ] I can grant UPDATE.
- [ ] I can revoke privileges.
- [ ] I understand privilege scopes.
- [ ] I can inspect grants.

## Roles

- [ ] I can create roles.
- [ ] I can grant privileges to roles.
- [ ] I can assign roles.
- [ ] I can configure default roles.
- [ ] I can activate roles.
- [ ] I can remove roles.

## Server administration

- [ ] I can inspect active sessions.
- [ ] I can inspect connection limits.
- [ ] I understand global and session variables.
- [ ] I can inspect server status.
- [ ] I understand basic server logs.
- [ ] I can investigate common administrative failures.

## Security

- [ ] I understand least privilege.
- [ ] I can design application-specific accounts.
- [ ] I understand secure remote access.
- [ ] I understand TLS basics.
- [ ] I know how to protect database credentials.

---

# 🔗 29. KNOWLEDGE BRIDGE — MODULE 03

We have installed MySQL.

We have configured the server.

We have created accounts.

We have assigned privileges.

Now we need something for those accounts to manage.

A database must contain properly designed structures.

That brings us to the next module.

## NEXT MODULE

**Module 03 — Database, Schema, Table and Data Structure Implementation**

We will implement:

- Databases.
- Schemas.
- Tables.
- Data types.
- Primary keys.
- Foreign keys.
- Constraints.
- Indexes.
- Character sets.
- Collations.
- Relational structures.
- Schema evolution.

The next step is where our university database begins taking its actual shape.

---

# ❤️ FINAL MESSAGE — THINK LIKE A DATABASE ENGINEER

Bhai, aaj tumne database security ka ek important lesson seekha. 😎

**A successful database connection does not mean unlimited database access.**

Authentication tells MySQL who you are.

Authorisation tells MySQL what you are allowed to do.

Roles organise permissions.

Privileges enforce access boundaries.

Monitoring helps administrators understand what the server is doing.

And least privilege limits unnecessary access.

Remember this golden principle:

> A secure database is not one where everyone is trusted. It is one where every account receives exactly the access it needs.

Ab tum sirf MySQL user nahi bana rahe — tum ek proper access-control system design kar rahe ho. 🫡

**MYSQL L2 — MODULE 02: SERVER ADMINISTRATION, USERS, SECURITY AND OPERATIONAL MANAGEMENT.** 🔐
